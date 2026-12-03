import 'package:flutter/material.dart';

import '../data/catalog_preview_data.dart';
import '../l10n/catalog_labels.dart';
import '../l10n/costume_labels.dart';
import '../l10n/generated/app_localizations.dart';
import '../l10n/room_labels.dart';
import '../models/catalog_entry.dart';
import '../models/room_design.dart';
import '../models/room_time_of_day.dart';
import '../state/sobra_store.dart';
import 'collection_screen.dart';
import '../theme/app_theme.dart';
import '../widgets/cat_sprite.dart';
import '../widgets/character_costume_picker.dart';
import '../widgets/pixel_ui.dart';
import '../widgets/room_scene.dart';

class RoomDecorateScreen extends StatefulWidget {
  const RoomDecorateScreen({
    super.key,
    this.previewTimeOfDay,
    this.initialCategory = RoomDecorCategory.furniture,
  });

  final RoomDecorCategory initialCategory;

  /// Debug preview follows the source room's selected time when supplied.
  final RoomTimeOfDay? previewTimeOfDay;

  @override
  State<RoomDecorateScreen> createState() => _RoomDecorateScreenState();
}

class _RoomDecorateScreenState extends State<RoomDecorateScreen>
    with WidgetsBindingObserver {
  RoomDecorCategory _category = RoomDecorCategory.furniture;
  DateTime? _localTime;

  @override
  void initState() {
    super.initState();
    _category = widget.initialCategory;
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      setState(() => _localTime = SobraScope.of(context).currentMoment);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Nothing to begin with: a preselected item lit its places before the
  /// user had chosen anything, and the room opened looking mid-edit.
  String? _selectedItemId;
  final Map<String, Map<RoomSlot, String>> _draftRooms = {};
  String? _draftRoomId;
  Map<RoomSlot, String> get _draft => _draftRooms[_draftRoomId]!;

  /// The character the room will keep, once Done is pressed.
  ///
  /// Staged like the placements rather than written on the tap. This screen
  /// promises Undo and Done, and a choice that took effect immediately would
  /// sit outside both — the user would press Undo, watch the lamp go back and
  /// the cat stay, and be right to call that broken.
  String? _draftCharacterId;
  final Map<String, String?> _draftCostumes = {};
  bool _costumesInitialized = false;

  final List<_DecorSnapshot> _history = [];
  bool _saving = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final store = SobraScope.of(context);
    _draftRoomId ??= store.equippedRoomId;
    _draftRooms.putIfAbsent(
      _draftRoomId!,
      () => Map.of(store.roomDecorationsFor(_draftRoomId!)),
    );
    _draftCharacterId ??= store.characterId;
    if (!_costumesInitialized) {
      _draftCostumes.addAll(store.costumeSelections);
      _costumesInitialized = true;
    }
  }

  void _pushHistory() => _history.add(
    _DecorSnapshot(
      placementsByRoom: {
        for (final room in _draftRooms.entries) room.key: Map.of(room.value),
      },
      roomId: _draftRoomId!,
      characterId: _draftCharacterId!,
      costumeSelections: Map.of(_draftCostumes),
    ),
  );

  Future<void> _finish() async {
    if (_saving) return;
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final l10n = AppLocalizations.of(context);
    final store = SobraScope.of(context);
    final saved = await guardStoreWrite(messenger, l10n, () async {
      await store.saveRoomSelection(
        roomId: _draftRoomId!,
        placementsByRoom: _draftRooms,
        selectedCharacterId: _draftCharacterId,
        costumeChanges: {
          for (final entry in _draftCostumes.entries)
            if (entry.value != store.costumeSelections[entry.key])
              entry.key: entry.value,
        },
      );
    });
    if (!mounted) return;
    setState(() => _saving = false);
    if (!saved) return;
    navigator.pop();
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.roomSaved)));
  }

  void _undo() {
    if (_history.isEmpty) return;
    final previous = _history.removeLast();
    setState(() {
      _draftRooms
        ..clear()
        ..addAll({
          for (final room in previous.placementsByRoom.entries)
            room.key: Map.of(room.value),
        });
      _draftRoomId = previous.roomId;
      _draftCharacterId = previous.characterId;
      _draftCostumes
        ..clear()
        ..addAll(previous.costumeSelections);
      _selectedItemId = null;
    });
  }

  Future<void> _selectChoice(_RoomChoice choice) async {
    if (choice.isLink) {
      final outfit = await Navigator.of(context).push(
        MaterialPageRoute<({String characterId, String? costumeId})>(
          builder: (_) => CollectionScreen(
            origin: CollectionOrigin.decorate,
            draftCostumeSelections: _draftCostumes,
            initialKind: switch (_category) {
              RoomDecorCategory.rooms => CatalogKind.room,
              RoomDecorCategory.characters => CatalogKind.character,
              _ => CatalogKind.item,
            },
          ),
        ),
      );
      if (outfit != null && mounted) {
        setState(() {
          _pushHistory();
          _draftCharacterId = outfit.characterId;
          _draftCostumes[outfit.characterId] = outfit.costumeId;
          _category = RoomDecorCategory.characters;
        });
      }
      return;
    }
    final roomId = choice.roomId;
    if (roomId != null) {
      if (roomId == _draftRoomId) return;
      final store = SobraScope.of(context);
      setState(() {
        _pushHistory();
        _draftRoomId = roomId;
        _draftRooms.putIfAbsent(
          roomId,
          () => Map.of(store.roomDecorationsFor(roomId)),
        );
        _selectedItemId = null;
      });
      return;
    }
    final characterId = choice.characterId;
    if (characterId != null) {
      if (characterId == _draftCharacterId) return;
      setState(() {
        _pushHistory();
        _draftCharacterId = characterId;
      });
      return;
    }
    if (choice.surfaces.isEmpty) return;
    setState(() => _selectedItemId = choice.id);
  }

  Future<void> _changeCostume() async {
    final id = _draftCharacterId!;
    final choice = await showCharacterCostumePicker(
      context,
      characterId: id,
      selectedCostumeId: _draftCostumes[id],
    );
    if (!mounted || choice == null) return;
    final costumeId = choice.isEmpty ? null : choice;
    if (costumeId == _draftCostumes[id]) return;
    setState(() {
      _pushHistory();
      _draftCostumes[id] = costumeId;
    });
  }

  /// Puts the selected item in [slot], or takes it out if it is already there.
  ///
  /// An item is in one place at a time, so placing it somewhere new moves it.
  /// Whatever [slot] held goes back to the drawer. The scene only offers
  /// slots of the item's surfaces; the check here is for a stale tap.
  void _place(RoomSlot slot) {
    final itemId = _selectedItemId;
    if (itemId == null ||
        !RoomThemes.byId(
          _draftRoomId!,
        ).slotsForItem(itemId, placements: _draft).contains(slot)) {
      return;
    }
    setState(() {
      _pushHistory();
      void clearUnsupportedWallShelfProps() {
        if (_draft[RoomSlot.wallLeft] == RoomDecorAssets.wallShelfId ||
            _draft[RoomSlot.wallCenter] == RoomDecorAssets.wallShelfId) {
          return;
        }
        _draft.remove(RoomSlot.wallShelfTopLeft);
        _draft.remove(RoomSlot.wallShelfTopRight);
      }

      if (slot == RoomSlot.floorCabinet) {
        final supportsProps =
            itemId == RoomDecorAssets.lowCabinetId ||
            itemId == RoomDecorAssets.slimBookcaseId;
        final replacingSupport = supportsProps && _draft[slot] != itemId;
        if (!replacingSupport) {
          _draft.remove(RoomSlot.cabinetTop);
          _draft.remove(RoomSlot.cabinetTopRight);
        }
      }
      if (slot == RoomSlot.floorRight) {
        _draft.remove(RoomSlot.sideTableTop);
      }
      if (_draft[slot] == itemId) {
        _draft.remove(slot);
        clearUnsupportedWallShelfProps();
        return;
      }
      _draft.removeWhere((_, placed) => placed == itemId);
      _draft[slot] = itemId;
      clearUnsupportedWallShelfProps();
    });
  }

  String _hint(AppLocalizations l10n, RoomTheme room) {
    if (_category == RoomDecorCategory.rooms) return l10n.roomChooseTheme;
    if (_category == RoomDecorCategory.characters) {
      return l10n.roomCharacterInstruction;
    }
    final itemId = _selectedItemId;
    final surfaces = itemId == null
        ? const <RoomSurface>[]
        : RoomDecorAssets.surfacesFor(itemId);
    if (surfaces.isEmpty) return l10n.roomInstruction;
    final count = room.slotsForItem(itemId!, placements: _draft).length;
    if (_draft.containsValue(itemId)) {
      return count > 1 ? l10n.roomMoveOrRemove : l10n.roomTapToRemove;
    }
    final suggestedHint = switch (itemId) {
      RoomDecorAssets.lowCabinetId => l10n.roomSuggestCabinet,
      RoomDecorAssets.petBedId => l10n.roomSuggestPetBed,
      RoomDecorAssets.savingsJarId => l10n.roomSuggestSavingsJar,
      RoomDecorAssets.defaultTablePlantId => l10n.roomSuggestTablePlant,
      RoomDecorAssets.shelfBooksId ||
      RoomDecorAssets.trailingPlantId => l10n.roomSuggestShelfProps,
      // With no cabinet, side table or wall shelf the generic count would
      // read "0 places" with nothing to tap. Once one is there, the count
      // says where to tap.
      'item-01' when count == 0 => l10n.roomSuggestDeskLamp,
      RoomDecorAssets.wallShelfId => l10n.roomSuggestWallShelf,
      RoomDecorAssets.terracottaPoufId => l10n.roomSuggestPouf,
      RoomDecorAssets.blueCreamRugId => l10n.roomSuggestBlueRug,
      _ => null,
    };
    if (suggestedHint != null) return suggestedHint;
    if (surfaces.length > 1) return l10n.roomPickAny(count);
    return switch (surfaces.single) {
      RoomSurface.wall => l10n.roomPickWall(count),
      RoomSurface.floor => l10n.roomPickFloor(count),
      RoomSurface.tabletop => l10n.roomPickTabletop(count),
      RoomSurface.rug => l10n.roomPickRug(count),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final store = SobraScope.of(context);
    final room = RoomThemes.byId(_draftRoomId!);
    final choices = _choicesFor(
      _category,
      l10n,
      store,
      _draftRoomId!,
      _draftCharacterId,
      _draft,
      costumeSelections: _draftCostumes,
    );
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final drawerHeight = (constraints.maxHeight * .43).clamp(
                  286.0,
                  370.0,
                );
                return Column(
                  children: [
                    _DecorateTopBar(
                      title: l10n.roomDecorateTitle,
                      backLabel: l10n.back,
                      undoLabel: l10n.undo,
                      doneLabel: l10n.roomDone,
                      canUndo: _history.isNotEmpty,
                      saving: _saving,
                      onBack: () => Navigator.of(context).pop(),
                      onUndo: _undo,
                      onDone: _finish,
                    ),
                    Expanded(
                      child: RoomScene(
                        variant: RoomSceneVariant.immersive,
                        roomId: room.id,
                        timeOfDay:
                            widget.previewTimeOfDay ??
                            RoomTimeOfDay.fromLocal(
                              _localTime ?? store.currentMoment,
                            ),
                        placements: _draft,
                        message: l10n.homeGoingWell,
                        showSlots: true,
                        selectedItemId: _selectedItemId,
                        characterId: _draftCharacterId,
                        costumeId: store.ownsCharacter(_draftCharacterId!)
                            ? _draftCostumes[_draftCharacterId]
                            : null,
                        useEquippedCostume: false,
                        onSlotTap: _place,
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      color: AppColors.tealSoft,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.info_outline,
                            size: 20,
                            color: AppColors.tealInk,
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              _hint(l10n, room),
                              textAlign: TextAlign.center,
                              style: pixelText(
                                size: 13,
                                bold: true,
                                color: AppColors.tealInk,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: drawerHeight,
                      child: _DecorDrawer(
                        category: _category,
                        choices: choices,
                        selectedItemId: _selectedItemId,
                        selectedRoomId: _draftRoomId!,
                        selectedCharacterId: _draftCharacterId,
                        costumeControl:
                            store.ownsCharacter(_draftCharacterId!) &&
                                store
                                    .ownedCostumesFor(_draftCharacterId!)
                                    .isNotEmpty
                            ? Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          CharacterCatalog.resolve(
                                            _draftCharacterId!,
                                          ).displayName,
                                          style: pixelText(
                                            size: 17,
                                            bold: true,
                                          ),
                                        ),
                                        Text(
                                          l10n.costumeCurrent(
                                            costumeDisplayName(
                                              l10n,
                                              _draftCostumes[_draftCharacterId],
                                            ),
                                          ),
                                          maxLines: 2,
                                          style: pixelText(
                                            size: 12,
                                            color: AppColors.tealInk,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  TextButton.icon(
                                    key: const ValueKey(
                                      'change-character-costume',
                                    ),
                                    onPressed: _changeCostume,
                                    style: TextButton.styleFrom(
                                      side: const BorderSide(
                                        color: AppColors.tealInk,
                                        width: 2,
                                      ),
                                      shape: const RoundedRectangleBorder(),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 8,
                                      ),
                                    ),
                                    icon: const Icon(
                                      Icons.checkroom_outlined,
                                      size: 20,
                                    ),
                                    label: Text(
                                      l10n.costumeChange,
                                      style: pixelText(
                                        size: 13,
                                        bold: true,
                                        color: AppColors.tealInk,
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : null,
                        onCategoryChanged: (category) {
                          setState(() {
                            _category = category;
                            _selectedItemId = null;
                          });
                        },
                        onChoiceTap: _selectChoice,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _DecorateTopBar extends StatelessWidget {
  const _DecorateTopBar({
    required this.title,
    required this.backLabel,
    required this.undoLabel,
    required this.doneLabel,
    required this.canUndo,
    required this.saving,
    required this.onBack,
    required this.onUndo,
    required this.onDone,
  });

  final String title;
  final String backLabel;
  final String undoLabel;
  final String doneLabel;
  final bool canUndo;
  final bool saving;
  final VoidCallback onBack;
  final VoidCallback onUndo;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(8, 8, 12, 10),
    child: Row(
      children: [
        IconButton(
          tooltip: backLabel,
          onPressed: onBack,
          icon: const Icon(Icons.arrow_back, size: 28),
          color: AppColors.ink,
        ),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 1,
            style: pixelText(size: 20, bold: true),
          ),
        ),
        IconButton(
          tooltip: undoLabel,
          onPressed: canUndo ? onUndo : null,
          icon: const Icon(Icons.undo, size: 24),
          color: AppColors.ink,
        ),
        PixelButton(
          label: doneLabel,
          expand: false,
          onPressed: saving ? null : onDone,
        ),
      ],
    ),
  );
}

class _DecorDrawer extends StatelessWidget {
  const _DecorDrawer({
    required this.category,
    required this.choices,
    required this.selectedItemId,
    required this.selectedRoomId,
    required this.selectedCharacterId,
    required this.onCategoryChanged,
    required this.onChoiceTap,
    this.costumeControl,
  });

  final RoomDecorCategory category;
  final List<_RoomChoice> choices;
  final String? selectedItemId;
  final String selectedRoomId;
  final String? selectedCharacterId;
  final ValueChanged<RoomDecorCategory> onCategoryChanged;
  final ValueChanged<_RoomChoice> onChoiceTap;
  final Widget? costumeControl;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      decoration: const BoxDecoration(
        color: AppColors.paperLight,
        border: Border(top: BorderSide(color: AppColors.ink, width: 3)),
      ),
      child: Column(
        children: [
          _DecorCategoryTabs(category: category, onChanged: onCategoryChanged),
          const SizedBox(height: 12),
          if (category == RoomDecorCategory.characters &&
              costumeControl != null) ...[
            costumeControl!,
            const SizedBox(height: 8),
          ],
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.only(bottom: 14),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: .82,
              ),
              itemCount: choices.length,
              itemBuilder: (context, index) {
                final choice = choices[index];
                return _RoomChoiceTile(
                  choice: choice,
                  selected: choice.roomId != null
                      ? choice.roomId == selectedRoomId
                      : choice.characterId != null
                      ? choice.characterId == selectedCharacterId
                      : selectedItemId == choice.id,
                  onTap: () => onChoiceTap(choice),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryButton extends StatelessWidget {
  const _CategoryButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: selected,
    label: label,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minWidth: 76, minHeight: 44),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.teal : AppColors.surface,
          border: Border.all(color: AppColors.ink, width: 2.5),
        ),
        child: Text(
          label,
          style: pixelText(
            size: 13,
            bold: true,
            color: selected ? Colors.white : AppColors.ink,
          ),
        ),
      ),
    ),
  );
}

/// A gift can open directly on Characters, beyond the initial tab viewport.
/// Keep the selected tab visible when opening or changing the category.
class _DecorCategoryTabs extends StatefulWidget {
  const _DecorCategoryTabs({required this.category, required this.onChanged});

  final RoomDecorCategory category;
  final ValueChanged<RoomDecorCategory> onChanged;

  @override
  State<_DecorCategoryTabs> createState() => _DecorCategoryTabsState();
}

class _DecorCategoryTabsState extends State<_DecorCategoryTabs> {
  final _selectedKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _revealSelected();
  }

  @override
  void didUpdateWidget(covariant _DecorCategoryTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.category != widget.category) _revealSelected();
  }

  void _revealSelected() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final target = _selectedKey.currentContext;
      if (mounted && target != null) {
        Scrollable.ensureVisible(
          target,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final item in RoomDecorCategory.values) ...[
            _CategoryButton(
              key: item == widget.category ? _selectedKey : null,
              label: _categoryLabel(l10n, item),
              selected: item == widget.category,
              onTap: () => widget.onChanged(item),
            ),
            if (item != RoomDecorCategory.values.last) const SizedBox(width: 6),
          ],
        ],
      ),
    );
  }
}

class _RoomChoiceTile extends StatelessWidget {
  const _RoomChoiceTile({
    required this.choice,
    required this.selected,
    required this.onTap,
  });

  final _RoomChoice choice;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (choice.isLink) return _link(context);
    return Semantics(
      button: true,
      selected: selected,
      label: '${choice.label}, ${choice.status}',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: selected ? AppColors.tealSoft : AppColors.surface,
            border: Border.all(
              color: selected ? AppColors.teal : AppColors.line,
              width: selected ? 3 : 2,
            ),
          ),
          child: Column(
            children: [
              Expanded(child: choice.preview),
              const SizedBox(height: 4),
              Text(
                choice.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: pixelText(size: 12, bold: true),
              ),
              const SizedBox(height: 3),
              Text(
                choice.status,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: pixelText(
                  size: 12,
                  bold: true,
                  color: AppColors.tealInk,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _link(BuildContext context) => Semantics(
    button: true,
    label: choice.label,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: AppColors.paperLight,
          border: Border.all(color: AppColors.line, width: 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            choice.preview,
            const SizedBox(height: 6),
            Text(
              choice.label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: pixelText(size: 11, bold: true, color: AppColors.muted),
            ),
          ],
        ),
      ),
    ),
  );
}

/// One step of the decorate screen's Undo stack.
///
/// Room, character and placements are staged together until Done.
class _DecorSnapshot {
  const _DecorSnapshot({
    required this.placementsByRoom,
    required this.roomId,
    required this.characterId,
    required this.costumeSelections,
  });

  final Map<String, Map<RoomSlot, String>> placementsByRoom;
  final String roomId;
  final String characterId;
  final Map<String, String?> costumeSelections;
}

class _RoomChoice {
  const _RoomChoice({
    required this.id,
    required this.label,
    required this.status,
    required this.preview,
    this.surfaces = const [],
    this.roomId,
    this.characterId,
  }) : isLink = false;

  /// The tile that leaves for the collection.
  ///
  /// The drawer shows only what the user already owns, so nothing in it can be
  /// bought or unlocked. This is the one door out, sitting last in the
  /// category rather than appearing as a price on something they cannot have.
  const _RoomChoice.link({required this.label})
    : id = linkId,
      status = '',
      preview = const Icon(Icons.add, size: 26, color: AppColors.muted),
      surfaces = const [],
      roomId = null,
      characterId = null,
      isLink = true;

  static const linkId = '__collection__';

  final String id;
  final String label;
  final String status;
  final Widget preview;

  /// Where a decoration can go; empty for rooms, characters and the link.
  final List<RoomSurface> surfaces;

  /// Set on a theme tile; themes are staged rather than placed in a slot.
  final String? roomId;

  /// Set on character tiles, which are equipped rather than put in a slot.
  final String? characterId;

  final bool isLink;
}

/// What the drawer offers for [category]: owned things, and a way to get more.
///
/// Nothing locked appears here. The drawer used to list what the user did not
/// have under a label reading "buy" or "watch an ad" — neither of which this
/// screen can do. Tapping one repeated the label in a snackbar and stopped, so
/// it read as a broken button. Acquiring belongs to the collection, and the
/// last tile goes there.
List<_RoomChoice> _choicesFor(
  RoomDecorCategory category,
  AppLocalizations l10n,
  SobraStore store,
  String chosenRoomId,
  String? chosenCharacterId,
  Map<RoomSlot, String> placements, {
  Map<String, String?> costumeSelections = const {},
}) {
  final choices = <_RoomChoice>[];
  final room = RoomThemes.byId(chosenRoomId);
  String decorStatus(String id) =>
      placements.containsValue(id) ? l10n.roomPlaced : l10n.collectionOwned;

  if (category == RoomDecorCategory.rooms) {
    // Each theme has its own saved
    // arrangement, so switching the draft room does not move its furniture.
    // Locked rooms stay out like everything else here; the last tile goes to
    // the collection, where they are earned or bought.
    return [
      for (final room in RoomThemes.all)
        if (store.ownsRoom(room.id))
          _RoomChoice(
            id: room.id,
            roomId: room.id,
            label: roomThemeDisplayName(l10n, room.id),
            status: room.id == chosenRoomId
                ? l10n.collectionEquipped
                : l10n.collectionOwned,
            preview: Image.asset(
              room.previewAsset,
              fit: BoxFit.cover,
              excludeFromSemantics: true,
            ),
          ),
      _RoomChoice.link(label: l10n.roomMoreInCollection),
    ];
  }

  if (category == RoomDecorCategory.characters) {
    for (final entry in CatalogPreviewData.characters) {
      if (!store.ownsCatalogEntry(entry)) continue;
      choices.add(
        _RoomChoice(
          id: entry.id,
          characterId: entry.id,
          label: catalogEntryDisplayName(l10n, entry),
          status: entry.id == chosenCharacterId
              ? l10n.collectionEquipped
              : l10n.collectionOwned,
          preview: _characterPreview(
            entry,
            costumeId: costumeSelections.containsKey(entry.id)
                ? costumeSelections[entry.id]
                : store.equippedCostumeFor(entry.id),
          ),
        ),
      );
    }
    return choices..add(_RoomChoice.link(label: l10n.roomMoreInCollection));
  }

  if (category == RoomDecorCategory.wallAndFloor) {
    choices.add(
      _assetChoice(
        id: RoomDecorAssets.defaultRugId,
        label: l10n.roomDefaultRug,
        asset: RoomDecorAssets.rug,
        status: decorStatus(RoomDecorAssets.defaultRugId),
      ),
    );
  }
  // Everybody's, like the rug, though no room places it to start with.
  if (category == RoomDecorCategory.props &&
      !RoomDecorAssets.withheldIds.contains(
        RoomDecorAssets.defaultTablePlantId,
      )) {
    choices.add(
      _assetChoice(
        id: RoomDecorAssets.defaultTablePlantId,
        label: l10n.roomTablePlant,
        asset: RoomDecorAssets.tablePlant,
        status: decorStatus(RoomDecorAssets.defaultTablePlantId),
      ),
    );
  }

  for (final entry in CatalogPreviewData.items) {
    if (RoomDecorAssets.assetFor(entry.id) == null ||
        RoomDecorAssets.categoryForItemId(entry.id) != category ||
        room.slotsForItem(entry.id).isEmpty ||
        !store.ownsCatalogEntry(entry)) {
      continue;
    }
    choices.add(
      _assetChoice(
        id: entry.id,
        label: catalogEntryDisplayName(l10n, entry),
        asset: RoomDecorAssets.assetFor(entry.id)!,
        status: decorStatus(entry.id),
      ),
    );
  }
  return choices..add(_RoomChoice.link(label: l10n.roomMoreInCollection));
}

/// Final character packs render their own art; the rest stay placeholders.
///
/// The character registry is the source of truth for whether final sprite art
/// exists, so placeholder catalog entries remain cheap icons.
Widget _characterPreview(CatalogEntry entry, {String? costumeId}) => Center(
  child: CharacterCatalog.all.containsKey(entry.id)
      ? Transform.scale(
          key: ValueKey('decorate-character-scale-${entry.id}'),
          scale: CharacterCatalog.require(entry.id).roomDisplayScale,
          alignment: const Alignment(0, 2 * 344 / 360 - 1),
          child: CharacterSprite(
            characterId: entry.id,
            costumeId: costumeId,
            role: CharacterMotionRole.idle,
            width: 72,
            animate: false,
            semanticLabel: entry.name,
          ),
        )
      : const Icon(Icons.pets_outlined, size: 34, color: AppColors.muted),
);

_RoomChoice _assetChoice({
  required String id,
  required String label,
  required String asset,
  required String status,
}) => _RoomChoice(
  id: id,
  label: label,
  status: status,
  surfaces: RoomDecorAssets.surfacesFor(id),
  preview: Padding(
    padding: const EdgeInsets.all(4),
    child: Image.asset(asset, fit: BoxFit.contain, excludeFromSemantics: true),
  ),
);

String _categoryLabel(AppLocalizations l10n, RoomDecorCategory category) =>
    switch (category) {
      RoomDecorCategory.rooms => l10n.roomCategoryRooms,
      RoomDecorCategory.furniture => l10n.roomCategoryFurniture,
      RoomDecorCategory.wallAndFloor => l10n.roomCategoryWallFloor,
      RoomDecorCategory.props => l10n.roomCategoryProps,
      RoomDecorCategory.characters => l10n.roomCategoryCharacters,
    };

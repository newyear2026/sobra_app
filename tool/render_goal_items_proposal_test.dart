import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sobra_app/l10n/generated/app_localizations.dart';
import 'package:sobra_app/models/pay_schedule.dart';
import 'package:sobra_app/models/room_design.dart';
import 'package:sobra_app/models/room_time_of_day.dart';
import 'package:sobra_app/state/sobra_store.dart';
import 'package:sobra_app/theme/app_theme.dart';
import 'package:sobra_app/widgets/cat_sprite.dart';
import 'package:sobra_app/widgets/pixel_ui.dart';
import 'package:sobra_app/widgets/room_scene.dart';

/// Design proposal only: one goal holding several things (shop links or plain
/// amounts). The target is their sum; saved money fills them top to bottom.
/// Asked for in a Play review (2026-11-15): "una meta para un viaje, otra para
/// comprar ropa… al mismo tiempo".
///
/// Run with:
///   flutter test tool/render_goal_items_proposal_test.dart --update-goldens
/// Writes PNGs under `design/savings-goal/multi-item/`. Every figure is fixed.
const _out = '../design/savings-goal/multi-item';
const _phone = Size(390, 844);

Future<void> _loadFonts() async {
  for (final (family, paths) in [
    ('PixelifySans', ['assets/fonts/PixelifySans.ttf']),
    (
      'SobraHangul',
      ['assets/fonts/SobraHangul.ttf', 'assets/fonts/SobraHangul-Bold.ttf'],
    ),
    ('MaterialIcons', ['fonts/MaterialIcons-Regular.otf']),
  ]) {
    final font = FontLoader(family);
    for (final path in paths) {
      font.addFont(rootBundle.load(path));
    }
    await font.load();
  }
}

class _Item {
  const _Item(this.name, this.shop, this.price, this.icon, this.tint, this.ink);

  final String name;

  /// Null for a plain amount added without a link.
  final String? shop;
  final int price;
  final IconData icon;
  final Color tint;
  final Color ink;
}

const _jacket = _Item(
  'Chamarra de mezclilla',
  'mercadolibre.com.mx',
  1200,
  Icons.checkroom,
  AppColors.violetSoft,
  AppColors.violet,
);
const _flight = _Item(
  'Vuelo CDMX – Oaxaca',
  'vivaaerobus.com',
  3800,
  Icons.flight,
  AppColors.blueSoft,
  AppColors.blue,
);
const _hotel = _Item(
  'Hotel 3 noches',
  null,
  4500,
  Icons.hotel,
  AppColors.cashSoft,
  AppColors.cashInk,
);
const _sneakers = _Item(
  'Tenis blancos',
  'liverpool.com.mx',
  1499,
  Icons.shopping_bag_outlined,
  AppColors.dangerSoft,
  AppColors.dangerInk,
);

String _m(int pesos) {
  final digits = pesos.toString();
  final out = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) out.write(',');
    out.write(digits[i]);
  }
  return '\$$out';
}

/// Saved money fills the first thing, then the next.
List<double> _fills(List<int> prices, int saved) {
  var left = saved;
  return [
    for (final price in prices)
      () {
        final fill = (left / price).clamp(0.0, 1.0);
        left = math.max(0, left - price);
        return fill;
      }(),
  ];
}

TextStyle _caption() => const TextStyle(
  fontFamily: 'PixelifySans',
  fontFamilyFallback: ['SobraHangul'],
  fontSize: 15,
  fontWeight: FontWeight.w700,
  color: AppColors.ink,
);

/// One bar cut into the things, each segment as wide as its price.
class _ItemBar extends StatelessWidget {
  const _ItemBar({required this.prices, required this.fills, this.height = 14});

  final List<int> prices;
  final List<double> fills;
  final double height;

  @override
  Widget build(BuildContext context) => Container(
    height: height,
    decoration: BoxDecoration(
      color: AppColors.surface,
      border: Border.all(color: AppColors.ink, width: 2.5),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < prices.length; i++)
          Expanded(
            flex: prices[i],
            child: DecoratedBox(
              position: DecorationPosition.foreground,
              decoration: BoxDecoration(
                border: i == 0
                    ? null
                    : const Border(
                        left: BorderSide(color: AppColors.ink, width: 2),
                      ),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: fills[i],
                  heightFactor: 1,
                  child: ColoredBox(
                    color: fills[i] >= 1 ? AppColors.tealInk : AppColors.teal,
                  ),
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

/// Stand-in for the shop photo (or the icon of a plain amount).
class _Tile extends StatelessWidget {
  const _Tile(this.item, {this.size = 44, this.dim = false});

  final _Item item;
  final double size;
  final bool dim;

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: dim ? .45 : 1,
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: item.tint,
        border: Border.all(color: AppColors.ink, width: 2),
      ),
      child: Icon(item.icon, color: item.ink, size: size * .56),
    ),
  );
}

class _GoalCard extends StatelessWidget {
  const _GoalCard();

  @override
  Widget build(BuildContext context) {
    const items = [_jacket, _flight, _hotel];
    final prices = [for (final item in items) item.price];
    return PixelCard(
      elevation: PixelElevation.none,
      color: AppColors.tealSoft,
      padding: const EdgeInsets.fromLTRB(10, 10, 8, 10),
      onTap: () {},
      child: Row(
        children: [
          SizedBox(
            width: 58,
            height: 48,
            child: Stack(
              children: [
                for (var i = 0; i < items.length; i++)
                  Positioned(
                    left: i * 14.0,
                    top: i.isEven ? 4 : 12,
                    child: _Tile(items[i], size: 30),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mi meta · Viaje a Oaxaca',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: pixelText(size: 14, bold: true),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${_m(4200)} / ${_m(9500)} MXN · 3 cosas',
                        style: pixelText(
                          size: 12,
                          bold: true,
                          color: AppColors.inkSoft,
                        ),
                      ),
                    ),
                    Text(
                      '44%',
                      style: pixelText(
                        size: 12,
                        bold: true,
                        color: AppColors.tealInk,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                _ItemBar(prices: prices, fills: _fills(prices, 4200)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      color: AppColors.tealInk,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.check,
                            size: 13,
                            color: AppColors.surface,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            'Ya alcanza',
                            style: pixelText(
                              size: 12,
                              bold: true,
                              color: AppColors.surface,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Chamarra de mezclilla',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: pixelText(
                          size: 12,
                          bold: true,
                          color: AppColors.tealInk,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Hasta el 15 mar: ${_m(663)} por ciclo',
                  style: pixelText(size: 12, color: AppColors.inkSoft),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right, size: 20),
        ],
      ),
    );
  }
}

const _placements = <RoomSlot, String>{
  RoomSlot.rug: RoomDecorAssets.defaultRugId,
  RoomSlot.floorRight: RoomDecorAssets.roundSideTableId,
  RoomSlot.sideTableTop: RoomDecorAssets.savingsJarId,
};

class _HomeMock extends StatelessWidget {
  const _HomeMock();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Sobrita', style: pixelText(size: 19, bold: true)),
              ),
              const Icon(Icons.settings, size: 28, color: AppColors.ink),
            ],
          ),
          const SizedBox(height: 18),
          Text('Hoy te queda', style: textTheme.titleSmall),
          const SizedBox(height: 4),
          Text(
            '\$412.50 MXN',
            style: textTheme.displayLarge?.copyWith(color: AppColors.teal),
          ),
          const SizedBox(height: 6),
          Text(
            'Límite de hoy \$450 · Quedan \$3,650 en el ciclo',
            style: textTheme.bodySmall?.copyWith(color: AppColors.muted),
          ),
          const SizedBox(height: 14),
          PixelCard(
            padding: EdgeInsets.zero,
            elevation: PixelElevation.none,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 9,
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.home, color: AppColors.ink, size: 24),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Mi casa',
                          style: pixelText(size: 16, bold: true),
                        ),
                      ),
                      Text(
                        'Decorar',
                        style: pixelText(
                          size: 13,
                          bold: true,
                          color: AppColors.tealInk,
                        ),
                      ),
                      const Icon(Icons.chevron_right, color: AppColors.ink),
                    ],
                  ),
                ),
                const Divider(
                  height: 2.5,
                  thickness: 2.5,
                  color: AppColors.ink,
                ),
                const AspectRatio(
                  aspectRatio: 1.1,
                  child: RoomScene(
                    variant: RoomSceneVariant.preview,
                    animateItems: false,
                    placements: _placements,
                    message: 'Ya llevas 44%',
                    catMotion: CatMotion.idle,
                    catLoop: false,
                    timeOfDay: RoomTimeOfDay.day,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const _GoalCard(),
        ],
      ),
    );
  }
}

enum _RowState { ready, saving, waiting, bought }

class _ItemRow extends StatelessWidget {
  const _ItemRow({
    required this.item,
    required this.state,
    this.fill = 0,
    this.saved = 0,
    this.paid,
  });

  final _Item item;
  final _RowState state;
  final double fill;
  final int saved;
  final int? paid;

  @override
  Widget build(BuildContext context) {
    final bought = state == _RowState.bought;
    final Widget status = switch (state) {
      _RowState.ready => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.teal,
          border: Border.all(color: AppColors.ink, width: 2),
        ),
        child: Text(
          'Ya lo compré',
          style: pixelText(size: 12, bold: true, color: AppColors.surface),
        ),
      ),
      _RowState.saving => Text(
        '${_m(saved)} · ${(fill * 100).floor()}%',
        style: pixelText(size: 12, bold: true, color: AppColors.tealInk),
      ),
      _RowState.waiting => Text(
        'En fila',
        style: pixelText(size: 12, color: AppColors.muted),
      ),
      _RowState.bought => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle, size: 15, color: AppColors.tealInk),
          const SizedBox(width: 3),
          Text(
            'Comprada',
            style: pixelText(size: 12, bold: true, color: AppColors.tealInk),
          ),
        ],
      ),
    };
    return PixelCard(
      elevation: PixelElevation.none,
      color: switch (state) {
        _RowState.ready => AppColors.tealSoft,
        _RowState.bought => AppColors.paper,
        _ => AppColors.surface,
      },
      padding: const EdgeInsets.fromLTRB(6, 10, 10, 10),
      child: Row(
        children: [
          Icon(
            bought ? Icons.lock_outline : Icons.drag_indicator,
            size: 20,
            color: AppColors.muted,
          ),
          const SizedBox(width: 4),
          _Tile(item, dim: bought),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: pixelText(
                    size: 14,
                    bold: true,
                    color: bought ? AppColors.muted : AppColors.ink,
                  ).copyWith(
                    decoration: bought ? TextDecoration.lineThrough : null,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Icon(
                      item.shop == null ? Icons.edit_note : Icons.link,
                      size: 14,
                      color: AppColors.muted,
                    ),
                    const SizedBox(width: 3),
                    Flexible(
                      child: Text(
                        bought
                            ? 'Comprada el 16 nov'
                            : (item.shop ?? 'Monto propio'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: pixelText(size: 12, color: AppColors.muted),
                      ),
                    ),
                  ],
                ),
                if (!bought) ...[
                  const SizedBox(height: 6),
                  LinearProgressIndicator(
                    value: fill,
                    minHeight: 5,
                    color: fill >= 1 ? AppColors.tealInk : AppColors.teal,
                    backgroundColor: AppColors.line,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _m(paid ?? item.price),
                style: pixelText(
                  size: 14,
                  bold: true,
                  color: bought ? AppColors.muted : AppColors.ink,
                ),
              ),
              const SizedBox(height: 5),
              status,
            ],
          ),
        ],
      ),
    );
  }
}

class _OutlineAction extends StatelessWidget {
  const _OutlineAction(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Container(
    height: 44,
    decoration: BoxDecoration(
      color: AppColors.surface,
      border: Border.all(color: AppColors.ink, width: 2.5),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 20, color: AppColors.tealInk),
        const SizedBox(width: 6),
        Text(
          label,
          style: pixelText(size: 14, bold: true, color: AppColors.tealInk),
        ),
      ],
    ),
  );
}

class _DetailMock extends StatelessWidget {
  const _DetailMock({this.bought = false});

  /// After "Ya lo compré" on the jacket, paid $50 under its listed price.
  final bool bought;

  @override
  Widget build(BuildContext context) {
    final prices = bought ? [1150, 3800, 4500] : [1200, 3800, 4500];
    final fills = bought
        ? [1.0, 3050 / 3800, 0.0]
        : _fills(prices, 4200);
    final target = prices.reduce((a, b) => a + b);
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
        children: [
          Row(
            children: [
              const Icon(Icons.arrow_back, color: AppColors.ink),
              const SizedBox(width: 14),
              Expanded(
                child: Text('Mi meta', style: pixelText(size: 17, bold: true)),
              ),
              const Icon(Icons.history, color: AppColors.ink),
              const SizedBox(width: 16),
              const Icon(Icons.edit_outlined, color: AppColors.ink),
            ],
          ),
          const SizedBox(height: 14),
          if (bought) ...[
            PixelCard(
              elevation: PixelElevation.none,
              color: AppColors.cashSoft,
              borderColor: AppColors.cashInk,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  const Icon(Icons.celebration, color: AppColors.cashInk),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '¡Compraste la chamarra por ${_m(1150)}! '
                      'Te sobraron ${_m(50)} y ya van para el vuelo.',
                      style: pixelText(
                        size: 12,
                        bold: true,
                        color: AppColors.cashInk,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          PixelCard(
            color: AppColors.tealSoft,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Viaje a Oaxaca', style: pixelText(size: 20, bold: true)),
                const SizedBox(height: 6),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: _m(4200),
                              style: pixelText(size: 16, bold: true),
                            ),
                            TextSpan(
                              text: ' de ${_m(target)} MXN',
                              style: pixelText(
                                size: 13,
                                color: AppColors.inkSoft,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Text(
                      '44%',
                      style: pixelText(
                        size: 16,
                        bold: true,
                        color: AppColors.tealInk,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _ItemBar(prices: prices, fills: fills, height: 20),
                const SizedBox(height: 8),
                Text(
                  bought
                      ? '1 de 3 comprada · Hasta el 15 mar: ${_m(657)} por ciclo'
                      : '1 de 3 lista · Hasta el 15 mar: ${_m(663)} por ciclo',
                  style: pixelText(
                    size: 12,
                    bold: true,
                    color: AppColors.tealInk,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Lo que vas a comprar',
                  style: pixelText(size: 15, bold: true),
                ),
              ),
              Text(
                'Se llena en orden',
                style: pixelText(size: 12, color: AppColors.muted),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (bought)
            const _ItemRow(item: _jacket, state: _RowState.bought, paid: 1150)
          else
            const _ItemRow(item: _jacket, state: _RowState.ready, fill: 1),
          const SizedBox(height: 8),
          _ItemRow(
            item: _flight,
            state: _RowState.saving,
            fill: fills[1],
            saved: bought ? 3050 : 3000,
          ),
          const SizedBox(height: 8),
          const _ItemRow(item: _hotel, state: _RowState.waiting),
          const SizedBox(height: 12),
          const Row(
            children: [
              Expanded(child: _OutlineAction(Icons.link, 'Pegar link')),
              SizedBox(width: 10),
              Expanded(child: _OutlineAction(Icons.add, 'Solo monto')),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            color: AppColors.paperLight,
            child: Row(
              children: [
                const Icon(Icons.swap_vert, color: AppColors.inkSoft),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Lo que guardas llena primero lo de arriba. '
                    'Arrastra una cosa para cambiar el orden.',
                    style: pixelText(
                      size: 12,
                      color: AppColors.inkSoft,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget _field(String label, String value, {IconData? trailing}) => Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(label, style: pixelText(size: 12, bold: true, color: AppColors.inkSoft)),
    const SizedBox(height: 4),
    Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.ink, width: 2.5),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: pixelText(size: 14),
            ),
          ),
          if (trailing != null) Icon(trailing, size: 20, color: AppColors.ink),
        ],
      ),
    ),
  ],
);

class _AddSheetMock extends StatelessWidget {
  const _AddSheetMock();

  @override
  Widget build(BuildContext context) {
    Widget tab(IconData icon, String label, {required bool on}) => Expanded(
      child: Container(
        height: 38,
        color: on ? AppColors.ink : AppColors.surface,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: on ? AppColors.surface : AppColors.ink,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: pixelText(
                size: 13,
                bold: true,
                color: on ? AppColors.surface : AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
    return Stack(
      children: [
        const _DetailMock(),
        Positioned.fill(
          child: ColoredBox(color: AppColors.ink.withValues(alpha: .5)),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Material(
            color: AppColors.surface,
            child: Container(
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppColors.ink, width: 2.5),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Agregar a tu meta',
                          style: pixelText(size: 17, bold: true),
                        ),
                      ),
                      const Icon(Icons.close, color: AppColors.ink),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Viaje a Oaxaca · 3 cosas · ${_m(9500)}',
                    style: pixelText(size: 12, color: AppColors.muted),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.ink, width: 2.5),
                    ),
                    child: Row(
                      children: [
                        tab(Icons.link, 'Con link', on: true),
                        tab(Icons.add, 'Solo monto', on: false),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  _field(
                    'Link de la tienda',
                    'liverpool.com.mx/tienda/pdp/tenis-blancos-1149…',
                    trailing: Icons.content_paste,
                  ),
                  const SizedBox(height: 10),
                  PixelCard(
                    elevation: PixelElevation.none,
                    color: AppColors.paperLight,
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        const _Tile(_sneakers, size: 48),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Tenis blancos',
                                style: pixelText(size: 14, bold: true),
                              ),
                              const SizedBox(height: 2),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.link,
                                    size: 14,
                                    color: AppColors.muted,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    'liverpool.com.mx',
                                    style: pixelText(
                                      size: 12,
                                      color: AppColors.muted,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Text(_m(1499), style: pixelText(size: 15, bold: true)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Revisa el precio: en la tienda puede cambiar.',
                    style: pixelText(size: 12, color: AppColors.cashInk),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: _field('Nombre', 'Tenis blancos')),
                      const SizedBox(width: 10),
                      SizedBox(width: 120, child: _field('Precio', _m(1499))),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.tealSoft,
                      border: Border.all(color: AppColors.teal, width: 2),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.flag_outlined,
                          color: AppColors.tealInk,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Nuevo total ${_m(10999)}. '
                            'Hasta el 15 mar: ${_m(850)} por ciclo.',
                            style: pixelText(
                              size: 12,
                              bold: true,
                              color: AppColors.tealInk,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  PixelButton(label: 'Agregar a la meta', onPressed: () {}),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

const _screens = <(String, String, Widget)>[
  ('01-inicio-card', '① 홈 카드: 물건 여러 개, 합계가 목표', _HomeMock()),
  ('02-goal-items', '② 목표 화면: 위에서부터 차오름', _DetailMock()),
  ('03-add-item', '③ 물건 추가: 링크 또는 금액만', _AddSheetMock()),
  ('04-after-purchase', '④ 하나 산 뒤: 남은 돈은 다음으로', _DetailMock(bought: true)),
];

void main() {
  late SobraStore store;

  Future<void> render(WidgetTester tester, Size size, Widget child) async {
    tester.view.physicalSize = size * 2;
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await _loadFonts();
    SharedPreferences.setMockInitialValues({});
    store = await SobraStore.load(now: () => DateTime(2026, 11, 16, 10));
    await store.configureOnboarding(
      budgetCentavos: 600000,
      schedule: const PaySchedule.semiMonthly(),
    );
    await store.completeOnboarding();
    await store.setReducedMotion(true);
    await tester.pumpWidget(
      SobraScope(
        store: store,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: buildSobraTheme(),
          locale: const Locale('es', 'MX'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: RepaintBoundary(key: const ValueKey('frame'), child: child),
        ),
      ),
    );
    await tester.pump();
    final context = tester.element(find.byKey(const ValueKey('frame')));
    await tester.runAsync(
      () => Future.wait([
        precacheImage(
          AssetImage(RoomThemes.casaClara.sceneAssetFor(RoomTimeOfDay.day)),
          context,
        ),
        for (final id in _placements.values)
          if (RoomDecorAssets.assetFor(id) case final asset?)
            precacheImage(AssetImage(asset), context),
        precacheImage(AssetImage(CatMotion.idle.asset), context),
      ]),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
  }

  for (final (file, _, screen) in _screens) {
    testWidgets(file, (tester) async {
      await render(tester, _phone, screen);
      await expectLater(
        find.byKey(const ValueKey('frame')),
        matchesGoldenFile('$_out/$file.png'),
      );
    });
  }

  testWidgets('overview', (tester) async {
    const gap = 24.0;
    final size = Size(
      gap + _screens.length * (_phone.width + gap),
      gap + 34 + _phone.height + gap,
    );
    await render(
      tester,
      size,
      ColoredBox(
        color: AppColors.beige,
        child: Padding(
          padding: const EdgeInsets.all(gap),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (i, (_, caption, screen)) in _screens.indexed) ...[
                if (i > 0) const SizedBox(width: gap),
                SizedBox(
                  width: _phone.width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 34,
                        child: Text(caption, style: _caption()),
                      ),
                      SizedBox.fromSize(
                        size: _phone,
                        child: ClipRect(child: screen),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
    await expectLater(
      find.byKey(const ValueKey('frame')),
      matchesGoldenFile('$_out/00-overview.png'),
    );
  });
}

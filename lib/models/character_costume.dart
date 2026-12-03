/// Costumes are appearances of an existing companion, never catalog characters.
enum CostumeTheme {
  dracula,
  frankenstein,
  werewolf,
  pumpkin,
  mummy,
  catrina,
  ghostPirate,
  swampMonster,
  moonWitch,
  calaveraMusician,
  scarecrow,
  littleGhost,
  santa,
  hollyBeret,
  nutcracker,
  christmasPresent,
  reindeer,
  christmasTree,
  giftElf,
  christmasPost,
  snowFairy,
  caroler,
  cocoaSweater,
  snowman,
  starlight,
}

enum CostumeCampaign {
  autumn('autumn-2026', 'autumn_2026/motion_v2', 10, 23, 11, 3),
  christmas('christmas-2026', 'christmas_2026', 11, 30, 12, 31);

  const CostumeCampaign(
    this.id,
    this.folder,
    this.startMonth,
    this.startDay,
    this.endMonth,
    this.endDay,
  );
  final String id;
  final String folder;
  final int startMonth, startDay, endMonth, endDay;

  DateTime get startsAt => DateTime(2026, startMonth, startDay);
  DateTime get lastClaimDay => DateTime(2026, endMonth, endDay);
  DateTime get endsAt => DateTime(2026, endMonth, endDay + 1);
  DateTime get lastDayReminderAt => DateTime(2026, endMonth, endDay, 10);
  bool includes(DateTime moment) =>
      !moment.isBefore(startsAt) && moment.isBefore(endsAt);
  Iterable<CharacterCostume> get costumes =>
      CharacterCostumes.all.where((c) => c.campaign == this);
  static CostumeCampaign? activeOn(DateTime now) =>
      values.where((c) => c.includes(now)).firstOrNull;
}

class CharacterCostume {
  const CharacterCostume(
    this.characterId,
    this.theme, [
    this.campaign = CostumeCampaign.autumn,
  ]);

  final String characterId;
  final CostumeTheme theme;
  final CostumeCampaign campaign;

  String get id => '${campaign.id}-$characterId';
  String get asset => motionAsset('idle');

  /// Every role has its own sequential, individually drawn animation atlas.
  /// Idle/warning have eight frames; the other roles have twelve.
  String motionAsset(String role) =>
      'assets/costumes/${campaign.folder}/$characterId/'
      '$role-${role == 'idle' || role == 'warning' ? 8 : 12}.webp';
}

abstract final class CharacterCostumes {
  static bool canClaimOn(DateTime moment) =>
      CostumeCampaign.activeOn(moment) != null;

  static const all = <CharacterCostume>[
    CharacterCostume('michi', CostumeTheme.dracula),
    CharacterCostume('poodle', CostumeTheme.frankenstein),
    CharacterCostume('schnauzer', CostumeTheme.werewolf),
    CharacterCostume('guinea-pig', CostumeTheme.pumpkin),
    CharacterCostume('capybara', CostumeTheme.mummy),
    CharacterCostume('alpaca', CostumeTheme.catrina),
    CharacterCostume('raccoon', CostumeTheme.ghostPirate),
    CharacterCostume('platypus', CostumeTheme.swampMonster),
    CharacterCostume('rabbit', CostumeTheme.moonWitch),
    CharacterCostume('penguin', CostumeTheme.calaveraMusician),
    CharacterCostume('quokka', CostumeTheme.scarecrow),
    CharacterCostume('maltese', CostumeTheme.littleGhost),
    CharacterCostume('michi', CostumeTheme.santa, CostumeCampaign.christmas),
    CharacterCostume(
      'poodle',
      CostumeTheme.hollyBeret,
      CostumeCampaign.christmas,
    ),
    CharacterCostume(
      'schnauzer',
      CostumeTheme.nutcracker,
      CostumeCampaign.christmas,
    ),
    CharacterCostume(
      'guinea-pig',
      CostumeTheme.christmasPresent,
      CostumeCampaign.christmas,
    ),
    CharacterCostume(
      'capybara',
      CostumeTheme.reindeer,
      CostumeCampaign.christmas,
    ),
    CharacterCostume(
      'alpaca',
      CostumeTheme.christmasTree,
      CostumeCampaign.christmas,
    ),
    CharacterCostume(
      'raccoon',
      CostumeTheme.giftElf,
      CostumeCampaign.christmas,
    ),
    CharacterCostume(
      'platypus',
      CostumeTheme.christmasPost,
      CostumeCampaign.christmas,
    ),
    CharacterCostume(
      'rabbit',
      CostumeTheme.snowFairy,
      CostumeCampaign.christmas,
    ),
    CharacterCostume(
      'penguin',
      CostumeTheme.caroler,
      CostumeCampaign.christmas,
    ),
    CharacterCostume(
      'quokka',
      CostumeTheme.cocoaSweater,
      CostumeCampaign.christmas,
    ),
    CharacterCostume(
      'maltese',
      CostumeTheme.snowman,
      CostumeCampaign.christmas,
    ),
    CharacterCostume(
      'axolotl',
      CostumeTheme.starlight,
      CostumeCampaign.christmas,
    ),
  ];

  static CharacterCostume? byId(String? id) =>
      all.where((costume) => costume.id == id).firstOrNull;

  static Iterable<CharacterCostume> forCharacter(String id) =>
      all.where((costume) => costume.characterId == id);
}

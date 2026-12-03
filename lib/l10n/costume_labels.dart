import '../models/character_costume.dart';
import 'generated/app_localizations.dart';

String costumeDisplayName(AppLocalizations l10n, String? id) {
  final costume = CharacterCostumes.byId(id);
  if (costume == null) return l10n.costumeDefault;
  return switch (costume.theme) {
    CostumeTheme.dracula => l10n.costumeDracula,
    CostumeTheme.frankenstein => l10n.costumeFrankenstein,
    CostumeTheme.werewolf => l10n.costumeWerewolf,
    CostumeTheme.pumpkin => l10n.costumePumpkin,
    CostumeTheme.mummy => l10n.costumeMummy,
    CostumeTheme.catrina => l10n.costumeCatrina,
    CostumeTheme.ghostPirate => l10n.costumeGhostPirate,
    CostumeTheme.swampMonster => l10n.costumeSwampMonster,
    CostumeTheme.moonWitch => l10n.costumeMoonWitch,
    CostumeTheme.calaveraMusician => l10n.costumeCalaveraMusician,
    CostumeTheme.scarecrow => l10n.costumeScarecrow,
    CostumeTheme.littleGhost => l10n.costumeLittleGhost,
    CostumeTheme.santa => l10n.costumeSanta,
    CostumeTheme.hollyBeret => l10n.costumeHollyBeret,
    CostumeTheme.nutcracker => l10n.costumeNutcracker,
    CostumeTheme.christmasPresent => l10n.costumeChristmasPresent,
    CostumeTheme.reindeer => l10n.costumeReindeer,
    CostumeTheme.christmasTree => l10n.costumeChristmasTree,
    CostumeTheme.giftElf => l10n.costumeGiftElf,
    CostumeTheme.christmasPost => l10n.costumeChristmasPost,
    CostumeTheme.snowFairy => l10n.costumeSnowFairy,
    CostumeTheme.caroler => l10n.costumeCaroler,
    CostumeTheme.cocoaSweater => l10n.costumeCocoaSweater,
    CostumeTheme.snowman => l10n.costumeSnowman,
    CostumeTheme.starlight => l10n.costumeStarlight,
  };
}

String costumeGiftTitle(AppLocalizations l10n, CostumeCampaign campaign) =>
    campaign == CostumeCampaign.christmas
    ? l10n.christmasGiftTitle
    : l10n.seasonalGiftTitle;

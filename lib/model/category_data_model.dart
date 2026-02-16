import 'package:news/core/gen/assets.gen.dart';
import 'package:news/core/l10n/app_localizations.dart';

class CategoryDataModel {
  final String id;
  final String Function(AppLocalizations) title;
  final String imageLightPath;
  final String imageDarkPath;

  CategoryDataModel({
    required this.id,
    required this.title,
    required this.imageLightPath,
    required this.imageDarkPath,
  });

  static List<CategoryDataModel> categoryDataList = [
    CategoryDataModel(
      id: "general",
      title: (appLocalization) => appLocalization.general,
      imageLightPath: Assets.images.generalLightBackgroundImg.path,
      imageDarkPath: Assets.images.generalDarkBackgroundImg.path,
    ),
    CategoryDataModel(
      id: "business",
      title: (appLocalization) => appLocalization.business,
      imageLightPath: Assets.images.businessLightBackgroundImg.path,
      imageDarkPath: Assets.images.businessDarkBackgroundImg.path,
    ),
    CategoryDataModel(
      id: "sports",
      title: (l10n) => l10n.sport,
      imageLightPath: Assets.images.sportLightBackgroundImg.path,
      imageDarkPath: Assets.images.sportDarkBackgroundImg.path,
    ),
    CategoryDataModel(
      id: "technology",
      title: (appLocalization) => appLocalization.technology,
      imageLightPath: Assets.images.technologyLightBackgroundImg.path,
      imageDarkPath: Assets.images.technologyDarkBackgroundImg.path,
    ),
    CategoryDataModel(
      id: "entertainment",
      title: (appLocalization) => appLocalization.entertainment,
      imageLightPath: Assets.images.entertainmentLightBackgroundImg.path,
      imageDarkPath: Assets.images.entertainmentDarkBackgroundImg.path,
    ),
    CategoryDataModel(
      id: "health",
      title: (appLocalization) => appLocalization.health,
      imageLightPath: Assets.images.healthLightBackgroundImg.path,
      imageDarkPath: Assets.images.healthDarkBackgroundImg.path,
    ),
    CategoryDataModel(
      id: "science",
      title: (appLocalization) => appLocalization.science,
      imageLightPath: Assets.images.scienceLightBackgroundImg.path,
      imageDarkPath: Assets.images.scienceDarkBackgroundImg.path,
    ),
  ];
}

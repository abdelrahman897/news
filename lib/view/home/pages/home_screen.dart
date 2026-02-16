import 'package:flutter/material.dart';
import 'package:news/core/l10n/app_localizations.dart';
import 'package:news/core/provider/app_provider/app_settings_provider.dart';
import 'package:news/core/widget/custom_button_widget.dart';
import 'package:news/view/home/widget/custom_container_widget.dart';
import 'package:news/model/category_data_model.dart';
import 'package:news/view_model/home_view_model.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final categoryList = CategoryDataModel.categoryDataList;
    final appLocalization = AppLocalizations.of(context)!;
    final homeViewModel = Provider.of<HomeViewModel>(context);
    final appSettingsProvider = Provider.of<AppSettingsProvider>(context);
    final isDarkMode = appSettingsProvider.currentThemeMode == ThemeMode.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            appLocalization.welcomeMessage,
            style: theme.textTheme.headlineSmall,
          ),
          SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              physics: BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                final category = categoryList[index];
                return CustomContainerWidget(
                  imagePath:
                      isDarkMode
                          ? category.imageLightPath
                          : category.imageDarkPath,
                  customChildWidget: CustomButtonWidget(
                    categoryDataModel: category,
                    onTap: () => homeViewModel.onCategorySelected(category, language: appSettingsProvider.currentLanguage),
                    onPressed:
                        (category) =>
                            homeViewModel.onCategorySelected(category, language: appSettingsProvider.currentLanguage),
                  ),
                  text: category.title(appLocalization),
                  isLeft: index % 2 == 0,
                );
              },
              itemCount: categoryList.length,
              separatorBuilder: (context, index) => SizedBox(height: 8),
            ),
          ),
        ],
      ),
    );
  }
}

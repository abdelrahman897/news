import 'package:flutter/material.dart';
import 'package:news/core/gen/assets.gen.dart';
import 'package:news/core/l10n/app_localizations.dart';
import 'package:news/core/provider/app_provider/app_settings_provider.dart';
import 'package:news/core/routes/pages_route_name.dart';
import 'package:news/core/widget/custom_app_bar_widget.dart';
import 'package:news/core/widget/custom_drawer_widget.dart';
import 'package:news/core/widget/custom_tab_bar_widget.dart';
import 'package:news/model/source_data_model.dart';
import 'package:news/view/home/pages/home_screen.dart';
import 'package:news/view/home/pages/loaded_data_news_view.dart';
import 'package:news/view_model/home_view_model.dart';
import 'package:provider/provider.dart';

class HomeLayout extends StatefulWidget {
  const HomeLayout({super.key});

  @override
  State<HomeLayout> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeLayout> {
  late final HomeViewModel homeViewModel;

  @override
  void initState() {
    super.initState();
    homeViewModel = Provider.of<HomeViewModel>(context, listen: false);

    final settings = Provider.of<AppSettingsProvider>(context, listen: false);
    homeViewModel.setInitialLanguage(settings.currentLanguage);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (homeViewModel.selectedCategory != null) {
        homeViewModel.getAllSources(
          homeViewModel.selectedCategory!.id,
          language: homeViewModel.currentLanguage,
        ).then((_) {
          homeViewModel.getAllArticales(
            isRefresh: true,
            language: homeViewModel.currentLanguage,
          );
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appLocalization = AppLocalizations.of(context)!;
    final appSettingsProvider = Provider.of<AppSettingsProvider>(context);
    bool isDarkMode = appSettingsProvider.currentThemeMode == ThemeMode.dark;
    String themeText =
        isDarkMode ? appLocalization.darkText : appLocalization.lightText;
    List<String> themes = [appLocalization.darkText, appLocalization.lightText];
    String currentLangCode = appSettingsProvider.currentLanguage;

    return Consumer<HomeViewModel>(
      builder: (context, viewModel, _) {
        final String appBarTitle =
            homeViewModel.selectedCategory?.title(appLocalization) ??
            appLocalization.homeText;
        List<SourceData> sourcesList = viewModel.sourcesList;
        return DefaultTabController(
          key: ValueKey(sourcesList.length),
          length: sourcesList.length,
          initialIndex: viewModel.selectedTapIndex,
          child: PopScope(
            canPop:viewModel.selectedCategory == null ,
             onPopInvokedWithResult: (didPop, result) {
               if (didPop) return;
               if (viewModel.selectedCategory != null) {
                 viewModel.onTapGoHome();
               }
             },
            child: Scaffold(
              appBar: CustomAppBarWidget(
                title: appBarTitle,
                bottomTabBarWidget:
                    viewModel.selectedCategory != null
                        ? CustomTabBarWidget(
                          sources: sourcesList,
                          onTap: (index) {
                            viewModel.setSelectedTapIndex(index, language: appSettingsProvider.currentLanguage);
                          },
                        )
                        : null,
                onSearchPressed:
                    () => Navigator.pushNamed(context, PagesRouteName.searchView),
              ),
              drawer: CustomDrawerWidget(
                headerText: appLocalization.newsAppTitle,
                titleText: appLocalization.backToHome,
                iconWidget: Assets.icons.homeIcn.svg(
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    theme.canvasColor,
                    BlendMode.srcIn,
                  ),
                ),
                onTap: () {
                  viewModel.onTapGoHome();
                  Navigator.pop(context);
                },
                themeHeadText: appLocalization.themeText,
                themeText: themeText,
                themeItems:
                    themes.map((String item) {
                      return DropdownMenuItem<String>(
                        value: item,
                        child: Text(item),
                      );
                    }).toList(),
                onChangedTheme:
                    (value) => viewModel.onThemeChanged(
                      value,
                      appLocalization,
                      appSettingsProvider,
                    ),
                languageHeadText: appLocalization.language,
                languageText: currentLangCode,
                languageItems: [
                  DropdownMenuItem(
                    value: 'en',
                    child: Text(appLocalization.englishText),
                  ),
                  DropdownMenuItem(
                    value: 'ar',
                    child: Text(appLocalization.arabicText),
                  ),
                ],
                onChangedLanguage:
                    (value) =>
                        viewModel.onLanguageChanged(value, appSettingsProvider),
              ),
              body: _handlerBodyWidget(viewModel),
            ),
          ),
        );
      },
    );
  }

  Widget _handlerBodyWidget(HomeViewModel viewModel) {
    if (viewModel.selectedCategory == null) {
      return HomeScreen();
    } else if (viewModel.sourcesList.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    } else {
      return LoadedDataNewsView(
        sourceData: viewModel.sourcesList[viewModel.selectedTapIndex],
      );
    }
  }
}

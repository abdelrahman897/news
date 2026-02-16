import 'package:flutter/material.dart';
import 'package:news/core/l10n/app_localizations.dart';
import 'package:news/core/provider/app_provider/app_settings_provider.dart';
import 'package:news/core/widget/custom_text_field_widget.dart';
import 'package:news/model/artical_data_model.dart';
import 'package:news/view/home/widget/custom_artical_card_widget.dart';
import 'package:news/view/home/widget/custom_card_bottom_sheet_widget.dart';
import 'package:news/view_model/artical_bottom_sheet_view_model.dart';
import 'package:news/view_model/search_view_model.dart';
import 'package:provider/provider.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  late TextEditingController searchController;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    final viewModel = Provider.of<SearchViewModel>(context, listen: false);
    final settingsProvider = Provider.of<AppSettingsProvider>(
      context,
      listen: false,
    );
    final currentLang = settingsProvider.currentLanguage;
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        !viewModel.isLoading &&
        searchController.text.isNotEmpty) {
      viewModel.onSearchArticales(
        isRefresh: false,
        searchText: searchController.text,
        language: currentLang,
      );
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appLocalization = AppLocalizations.of(context)!;
    final articalBottomSheetViewModel =
        Provider.of<ArticalBottomSheetViewModel>(context, listen: false);
    final settingsProvider = Provider.of<AppSettingsProvider>(
      context,
      listen: false,
    );
    final currentLang = settingsProvider.currentLanguage;
    return ChangeNotifierProvider(
      create: (context) => SearchViewModel(),
      builder:
          (context, snapshot) => SafeArea(
            child: Scaffold(
              body: Consumer<SearchViewModel>(
                builder: (context, viewModel, _) {
                  List<ArticalDataModel> articals = viewModel.articalFilttering;
                  return CustomScrollView(
                    controller: _scrollController,
                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.only(
                          top: 16,
                          right: 16,
                          left: 16,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: CustomTextFieldWidget(
                            controller: searchController,
                            onChanged: (value) {
                              viewModel.onSearchTextChanged(
                                value,
                                language: currentLang,
                              );
                            },
                            hintTitleSearch:
                                appLocalization.enterSearchHintText,
                            prefixIconWidget: Icon(
                              Icons.search_outlined,
                              color: theme.iconTheme.color,
                              size: 24,
                            ),
                            suffixIconWidget:
                                searchController.text.isNotEmpty
                                    ? IconButton(
                                      onPressed: () {
                                        viewModel.clearSearch();
                                        searchController.text = '';
                                      },
                                      icon: Icon(
                                        Icons.close_sharp,
                                        color: theme.iconTheme.color,
                                      ),
                                    )
                                    : null,
                          ),
                        ),
                      ),
                      if (viewModel.articalFilttering.isEmpty)
                        SliverFillRemaining(
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),

                      SliverToBoxAdapter(child: SizedBox(height: 16)),
                      if (viewModel.isLoading &&
                          viewModel.articalFilttering.isEmpty)
                        const SliverFillRemaining(
                          child: Center(child: CircularProgressIndicator()),
                        )
                      else if (viewModel.articalFilttering.isEmpty)
                        SliverFillRemaining(
                          child: Center(
                            child: Text(
                              searchController.text.isEmpty
                                  ? "Start searching..."
                                  : "No results found",
                            ),
                          ),
                        )
                      else
                        SliverPadding(
                          padding: const EdgeInsets.only(
                            left: 16,
                            right: 16,
                            bottom: 16,
                          ),
                          sliver: SliverList.separated(
                            itemBuilder: (context, index) {
                              final artical = articals[index];
                              return CustomArticalCardWidget(
                                onTap: () {
                                  articalBottomSheetViewModel.onSelectedArtical(
                                    artical,
                                  );
                                  _showBottomSheetArticalDetails(
                                    context,
                                    artical,
                                  ).then((value) {
                                    articalBottomSheetViewModel
                                        .clearBottomSheet();
                                  });
                                },
                                articalTitle: artical.title,
                                authorName:
                                    artical.author ?? appLocalization.unknown,
                                imageArticalPath: artical.urlToImage ?? "",
                                timePuplished: artical.publishedAt,
                              );
                            },
                            itemCount: articals.length,
                            separatorBuilder:
                                (context, index) => const SizedBox(height: 16),
                          ),
                        ),
                      if (viewModel.isLoading &&
                          viewModel.articalFilttering.isNotEmpty)
                        const SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Center(child: CircularProgressIndicator()),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ),
    );
  }

  Future<void> _showBottomSheetArticalDetails(
    BuildContext context,
    ArticalDataModel artical,
  ) async {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => CustomCardBottomSheetWidget(artical: artical),
    );
  }
}

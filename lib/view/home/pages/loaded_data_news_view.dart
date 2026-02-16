import 'package:flutter/material.dart';
import 'package:news/core/constant/app_strings.dart';
import 'package:news/core/provider/app_provider/app_settings_provider.dart';
import 'package:news/model/artical_data_model.dart';
import 'package:news/model/source_data_model.dart';
import 'package:news/view/home/widget/custom_artical_card_widget.dart';
import 'package:news/view/home/widget/custom_card_bottom_sheet_widget.dart';
import 'package:news/view_model/artical_bottom_sheet_view_model.dart';
import 'package:news/view_model/home_view_model.dart';
import 'package:provider/provider.dart';

class LoadedDataNewsView extends StatefulWidget {
  final SourceData sourceData;
  const LoadedDataNewsView({super.key, required this.sourceData});

  @override
  State<LoadedDataNewsView> createState() => _LoadedDataNewsViewState();
}

class _LoadedDataNewsViewState extends State<LoadedDataNewsView> {
  late final HomeViewModel homeViewModel;
  late final ArticalBottomSheetViewModel articalBottomSheetViewModel;
  final ScrollController _scrollController = ScrollController();

 @override
  void initState() {
    super.initState();
    homeViewModel = Provider.of<HomeViewModel>(context, listen: false);
    articalBottomSheetViewModel = Provider.of<ArticalBottomSheetViewModel>(context, listen: false);

    _scrollController.addListener(_scrollListener);
  }

 void _scrollListener() {
   final settings = Provider.of<AppSettingsProvider>(context, listen: false);
   final currentLanguage = settings.currentLanguage;

   if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 100 &&
       !homeViewModel.isLoading) {
     homeViewModel.getAllArticales(
       language: currentLanguage,
     );
   }
  }
  
  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeViewModel>(
      builder: (context, viewModel, _) {
        if (viewModel.isLoading && viewModel.articalesList.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (viewModel.articalesList.isEmpty) {
          return const Center(child: Text("No Articles Found"));
        }
        return CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.only(top: 16, right: 16, left: 16),
              sliver: SliverList.separated(
                itemBuilder: (context, index) {
                  final artical = viewModel.articalesList[index];
                  return CustomArticalCardWidget(
                    onTap: () {
                      articalBottomSheetViewModel.onSelectedArtical(artical);
                      _showBottomSheetArticalDetails(context, artical).then((
                        value,
                      ) {
                        articalBottomSheetViewModel.clearBottomSheet();
                      });
                    },
                    imageArticalPath: artical.urlToImage ?? "",
                    articalTitle: artical.title,
                    authorName: artical.author ?? AppStrings.unknown,
                    timePuplished: artical.publishedAt,
                  );
                },
                itemCount: viewModel.articalesList.length,
                separatorBuilder: (context, index) => SizedBox(height: 16),
              ),
            ),
            if (viewModel.isLoading && viewModel.articalesList.isNotEmpty)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 32),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
          ],
        );
      },
    );
  }

  Future<void> _showBottomSheetArticalDetails(
    BuildContext context,
    ArticalDataModel artical,
  ) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => CustomCardBottomSheetWidget(artical: artical),
    );
  }
}

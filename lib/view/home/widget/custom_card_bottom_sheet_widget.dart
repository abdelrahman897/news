import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news/core/extension/padding_extension.dart';
import 'package:news/core/l10n/app_localizations.dart';
import 'package:news/core/widget/custom_elevated_button_widget.dart';
import 'package:news/model/artical_data_model.dart';
import 'package:news/view_model/artical_bottom_sheet_view_model.dart';
import 'package:provider/provider.dart';

class CustomCardBottomSheetWidget extends StatelessWidget {
  final ArticalDataModel artical;
  const CustomCardBottomSheetWidget({super.key, required this.artical});

  @override
  Widget build(BuildContext context) {
    final appLocalization = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final articalBottomSheetViewModel = Provider.of<ArticalBottomSheetViewModel>(context, listen: false);
    return Container(
      width: double.infinity,
      height: 413,
      decoration: BoxDecoration(
        color: theme.canvasColor,
        
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: artical.urlToImage??"",
                imageBuilder:
                    (context, imageProvider) => Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                placeholder:
                    (context, url) => SizedBox(
                      height: 220,
                      width: double.infinity,
                      child: Center(child: CircularProgressIndicator()),
                    ),
                errorWidget:
                    (context, url, error) => SizedBox(
                      height: 220,
                      width: double.infinity,
                      child: Center(child: Icon(Icons.error)),
                    ),
              ),
            ),
          ),
          SizedBox(height: 8),
          Text(
            artical.title,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.primaryColor,
            ),
            maxLines: 5,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: CustomElevatedButtonWidget(
                  text: appLocalization.viewAll,
                  onPressed: (){
                    articalBottomSheetViewModel.goToArticalDetails(artical.url);
                  },
                ),
              ),
            ],
          ),
        ],
      ).setHorizontalAndVerticalPadding(context, 16, 16, enableMediaQuery: false),
    );
  }
}

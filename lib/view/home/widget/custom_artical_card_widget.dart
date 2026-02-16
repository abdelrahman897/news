import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:news/core/extension/date_formatter.dart';
import 'package:news/core/extension/padding_extension.dart';

class CustomArticalCardWidget extends StatelessWidget {
  final String articalTitle;
  final String imageArticalPath;
  final String authorName;
  final String timePuplished;
  final void Function()? onTap;

  const CustomArticalCardWidget({
    super.key,
    required this.articalTitle,
    required this.authorName,
    required this.timePuplished,
    required this.imageArticalPath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final String languageCode = Localizations.localeOf(context).languageCode;
    return Bounceable(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 322,
        decoration: BoxDecoration(
          color: theme.primaryColor,
          border: Border.all(color: theme.dividerColor, width: 1),
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CachedNetworkImage(
                      imageUrl: imageArticalPath,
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
              ),
              SizedBox(height: 10),
              Text(
                articalTitle,
                style: theme.textTheme.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 10),

              Row(
              crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      "By: $authorName",
                      style: theme.textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    timePuplished.convertTimeToAgo(languageCode),
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ).setHorizontalAndVerticalPadding(
            context,
            10,
            10,
            enableMediaQuery: false,
          ),
        ),
      ),
    );
  }
}

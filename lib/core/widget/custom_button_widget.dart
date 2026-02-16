import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:news/core/l10n/app_localizations.dart';
import 'package:news/core/theme/app_colors.dart';
import 'package:news/model/category_data_model.dart';

class CustomButtonWidget extends StatelessWidget {
  final Function(CategoryDataModel) onPressed;
  final void Function()? onTap;
  final CategoryDataModel categoryDataModel;
  const CustomButtonWidget({
    super.key,
    required this.onPressed,
    required this.categoryDataModel,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appLocalization = AppLocalizations.of(context)!;

    return Bounceable(
      onTap: onTap,
      child: Container(
        width: 169,
        height: 54,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(84),
          color: AppColors.grey,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: theme.scaffoldBackgroundColor,
              child: Icon(
                Icons.arrow_back_ios_new_outlined,
                size: 24,
                color: theme.iconTheme.color,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                appLocalization.viewAll,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

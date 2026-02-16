import 'package:flutter/material.dart';
import 'package:news/core/gen/assets.gen.dart';
import 'package:news/core/widget/custom_drop_down_button_widget.dart';

class CustomDrawerWidget extends StatelessWidget {
  final String headerText;
  final String titleText;
  final Widget? iconWidget;
  final void Function()? onTap;
  final String? themeText;
  final List<DropdownMenuItem<String>> themeItems;
  final void Function(String?)? onChangedTheme;
  final String themeHeadText;
  final String languageHeadText;
  final String? languageText;
  final void Function(String?)? onChangedLanguage;
  final List<DropdownMenuItem<String>> languageItems;

  const CustomDrawerWidget({
    super.key,
    required this.headerText,
    required this.titleText,
    this.iconWidget,
    this.onTap,
    this.themeText,
    required this.themeHeadText,
    required this.themeItems,
    this.onChangedTheme,
    required this.languageHeadText,
    this.languageText,
    this.onChangedLanguage,
    required this.languageItems,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final drawerWidth = MediaQuery.of(context).size.width;
    return Drawer(
      backgroundColor: theme.primaryColor,
      width: drawerWidth * 0.7,
      child: Padding(
        padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DrawerHeader(
              child: Center(
                child: Text(headerText, style: theme.textTheme.headlineSmall),
              ),
            ),
            SizedBox(height: 24),
            ListTile(
              leading: iconWidget,
              title: Text(
                titleText,
                style: theme.textTheme.bodyMedium,
              ),
              onTap: onTap,
            ),
            SizedBox(height: 24),
            Divider(endIndent: 16, indent: 16),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Assets.icons.themeIcn.svg(
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    theme.canvasColor,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: 3),
                Text(themeHeadText, style: theme.textTheme.bodyMedium),
              ],
            ),
            SizedBox(height: 8),
            CustomDropDownButtonWidget(
              selectedItem: themeText,
              items: themeItems,
              onChanged: onChangedTheme,
            ),
            SizedBox(height: 24),
            Divider(endIndent: 16, indent: 16),
            SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Assets.icons.worldIcn.svg(
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    theme.canvasColor,
                    BlendMode.srcIn,
                  ),
                ),
                SizedBox(width: 3),
                Text(languageHeadText, style: theme.textTheme.bodyMedium),
              ],
            ),
            SizedBox(height: 8),
            CustomDropDownButtonWidget(
              selectedItem: languageText,
              items: languageItems,
              onChanged: onChangedLanguage,
            ),
          ],
        ),
      ),
    );
  }
}

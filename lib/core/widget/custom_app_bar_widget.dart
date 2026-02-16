import 'package:flutter/material.dart';
import 'package:news/core/gen/assets.gen.dart';

class CustomAppBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final void Function()? onSearchPressed;
  final PreferredSizeWidget? bottomTabBarWidget;

  const CustomAppBarWidget({
    super.key,
    this.onSearchPressed,
    required this.title,
    this.bottomTabBarWidget,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppBar(
      elevation: 0,
      title: Text(
        title,
        style: theme.textTheme.titleLarge?.copyWith(
          color: theme.canvasColor,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        IconButton(
          onPressed: onSearchPressed,
          icon: Assets.icons.searchIcn.svg(
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(
              theme.iconTheme.color!,
              BlendMode.srcIn,
            ),
          ),
        ),
      ],
      bottom: bottomTabBarWidget,
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(bottomTabBarWidget != null ? 130 : 70);
}

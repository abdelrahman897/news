import 'package:flutter/material.dart';
import 'package:news/model/source_data_model.dart';

class CustomTabBarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final void Function(int)? onTap;
  final List<SourceData> sources;

  const CustomTabBarWidget({super.key, this.onTap, required this.sources});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      onTap: onTap,
      isScrollable: true,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      tabs:
          sources
              .map(
                (element) => Tab(
                  child: Text(element.name),
                ),
              )
              .toList(),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60);
}

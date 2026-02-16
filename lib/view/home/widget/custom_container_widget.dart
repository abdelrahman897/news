import 'package:flutter/material.dart';

class CustomContainerWidget extends StatelessWidget {
  final String imagePath;
  final Widget customChildWidget;
  final String text;
  final bool isLeft;
  const CustomContainerWidget({
    super.key,
    required this.customChildWidget,
    required this.text,
    required this.isLeft,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      height: 198.04,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
      ),
      child: Directionality(
        textDirection: isLeft ? TextDirection.rtl : TextDirection.ltr,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 50,
            children: [
              Text(
                text,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: theme.primaryColor,
                ),
              ),
              customChildWidget,
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:flutter/material.dart';

class RowContentWidget extends StatelessWidget {
  final String content;
  const RowContentWidget({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        content,
        style: AppTextStyles.body,
        textAlign: TextAlign.center,
      ),
    );
  }
}

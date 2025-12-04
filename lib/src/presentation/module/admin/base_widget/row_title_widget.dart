import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:flutter/material.dart';

class RowTitleWidget extends StatelessWidget {
  final String title;
  const RowTitleWidget({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        textAlign: TextAlign.center,
        title,
        style: AppTextStyles.tableHeader,
        maxLines: 2,
      ),
    );
  }
}

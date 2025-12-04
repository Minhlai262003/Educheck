import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:flutter/material.dart';

class TitlePageWidget extends StatelessWidget {
  final String nameTitle;
  final double sizeWidth;
  const TitlePageWidget({
    super.key,
    required this.nameTitle,
    required this.sizeWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.card,
      child: Container(
        margin: EdgeInsets.all(10),
        width: sizeWidth,
        child: Text(nameTitle, style: AppTextStyles.title),
      ),
    );
  }
}

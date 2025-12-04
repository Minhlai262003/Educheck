import 'package:educheck_web/src/presentation/services/responsive_utils.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class WeekNavigator extends StatelessWidget {
  final DateTime currentWeekStart;
  final DateTime currentWeekEnd;
  final VoidCallback onPreviousWeek;
  final VoidCallback onNextWeek;

  const WeekNavigator({
    Key? key,
    required this.currentWeekStart,
    required this.currentWeekEnd,
    required this.onPreviousWeek,
    required this.onNextWeek,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final dateFormat = DateFormat('dd/MM/yyyy');
    final weekRangeText =
        '${dateFormat.format(currentWeekStart)} - ${dateFormat.format(currentWeekEnd)}';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, size: 20),
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            padding: EdgeInsets.zero,
            onPressed: onPreviousWeek,
          ),
          Expanded(
            child: Text(
              'Week: $weekRangeText',
              style: TextStyle(
                fontSize: ResponsiveUtils.getResponsiveFontSize(
                  screenWidth,
                  16,
                  13,
                ),
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, size: 20),
            constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
            padding: EdgeInsets.zero,
            onPressed: onNextWeek,
          ),
        ],
      ),
    );
  }
}

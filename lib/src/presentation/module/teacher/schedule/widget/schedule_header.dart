import 'package:educheck_web/src/presentation/services/responsive_utils.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ScheduleHeader extends StatelessWidget {
  final DateTime currentWeekStart;

  const ScheduleHeader({super.key, required this.currentWeekStart});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final headerStyle = TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: ResponsiveUtils.getResponsiveFontSize(screenWidth, 14, 12),
      color: Colors.grey[800],
    );

    final dateFormat = DateFormat('dd/MM');
    final List<String> daysOfWeek = [
      'Mon',
      'Tue',
      'Wed',
      'Thu',
      'Fri',
      'Sat',
      'Sun',
    ];

    return Row(
      children: List.generate(7, (i) {
        final date = currentWeekStart.add(Duration(days: i));
        return Expanded(
          child: Container(
            height: 60,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              border: Border.all(color: Colors.grey[400]!),
            ),
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(daysOfWeek[i], style: headerStyle),
                ),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    dateFormat.format(date),
                    style: TextStyle(
                      fontSize: ResponsiveUtils.getResponsiveFontSize(
                        screenWidth,
                        12,
                        10,
                      ),
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

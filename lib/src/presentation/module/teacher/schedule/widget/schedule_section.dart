import 'package:educheck_web/src/domain/entities/schedule_entity.dart';
import 'package:educheck_web/src/presentation/module/teacher/home/home_bloc.dart';
import 'package:flutter/material.dart';
import 'schedule_cell.dart';

class ScheduleSection extends StatelessWidget {
  final List<ScheduleEntity> schedules;
  final DateTime currentWeekStart;
  final HomeBlocTeacher homeBloc;

  const ScheduleSection({
    super.key,
    required this.schedules,
    required this.currentWeekStart,
    required this.homeBloc,
  });

  @override
  Widget build(BuildContext context) {
    // Create a 2D array representing days (columns) of the week
    List<List<ScheduleEntity?>> weekSchedule = List.generate(
      7,
      (_) => [null], // Each day starts with null (no schedule)
    );

    // Place each schedule in the correct day column
    for (var schedule in schedules) {
      // Parse the date and adjust for Monday as first day (1)
      final scheduleDate = DateTime.parse(schedule.date);
      // Convert weekday (1-7, with 1=Monday) to index (0-6)
      final dayOfWeek = scheduleDate.weekday - 1;

      if (dayOfWeek >= 0 && dayOfWeek < 7) {
        if (weekSchedule[dayOfWeek][0] == null) {
          weekSchedule[dayOfWeek][0] = schedule;
        } else {
          weekSchedule[dayOfWeek].add(schedule);
        }
      }
    }

    // Find the maximum number of schedules in any day
    int maxSchedulesInDay = 0;
    for (var daySchedules in weekSchedule) {
      if (daySchedules.length > maxSchedulesInDay) {
        maxSchedulesInDay = daySchedules.length;
      }
    }

    // Even if there are no schedules, we still need one row of empty cells
    maxSchedulesInDay = maxSchedulesInDay > 0 ? maxSchedulesInDay : 1;

    // Normalize all days to have the same number of slots (null if no schedule)
    for (int i = 0; i < weekSchedule.length; i++) {
      while (weekSchedule[i].length < maxSchedulesInDay) {
        weekSchedule[i].add(null);
      }
    }

    // Build rows for each schedule slot
    List<Widget> rows = [];
    for (int slotIndex = 0; slotIndex < maxSchedulesInDay; slotIndex++) {
      List<Widget> cells = [];

      // Create cells for each day of the week
      for (int dayIndex = 0; dayIndex < 7; dayIndex++) {
        final schedule = weekSchedule[dayIndex][slotIndex];
        final screenWidth = MediaQuery.of(context).size.width;

        // Adjust cell height based on screen size
        final cellHeight =
            screenWidth < 400 ? 100.0 : (screenWidth < 600 ? 120.0 : 150.0);

        cells.add(
          Expanded(
            child: Container(
              height: cellHeight,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                color: schedule != null ? Colors.white : Colors.grey[100],
              ),
              padding: EdgeInsets.all(screenWidth < 600 ? 3 : 4),
              child:
                  schedule != null
                      ? ScheduleCell(schedule: schedule, homeBloc: homeBloc)
                      : const SizedBox(),
            ),
          ),
        );
      }

      rows.add(Row(children: cells));
    }

    return Column(children: rows);
  }
}

import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/schedule/widget/update_schedule_widget.dart';
import 'package:flutter/material.dart';
import 'package:educheck_web/src/domain/entities/schedule_subject_offer_entity.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/schedule/schedule_bloc.dart';

class TimetablePage extends StatelessWidget {
  final ScheduleBloc scheduleBloc;
  final int subjectOfferID;
  const TimetablePage({
    super.key,
    required this.scheduleBloc,
    required this.subjectOfferID,
  });

  final List<String> days = const [
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
    "Sunday",
  ];

  int getWeekNumber(DateTime date) {
    final jan4 = DateTime(date.year, 1, 4);
    final jan4Weekday = jan4.weekday;
    final startOfFirstWeek = jan4.subtract(Duration(days: jan4Weekday - 1));
    final difference = date.difference(startOfFirstWeek);
    return (difference.inDays / 7).floor() + 1;
  }

  String getWeekday(String date) {
    final weekday = DateTime.tryParse(date)?.weekday ?? 0;
    return weekday > 0 && weekday <= 7 ? days[weekday - 1] : '';
  }

  String getWeekRange(String weekKey) {
    final parts = weekKey.split('-W');
    if (parts.length != 2) return weekKey;
    final year = int.tryParse(parts[0]);
    final week = int.tryParse(parts[1]);
    if (year == null || week == null) return weekKey;

    final jan4 = DateTime(year, 1, 4);
    final jan4Weekday = jan4.weekday;
    final startOfFirstWeek = jan4.subtract(Duration(days: jan4Weekday - 1));
    final startOfWeek = startOfFirstWeek.add(Duration(days: (week - 1) * 7));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));

    return "Week: ${_formatDate(startOfWeek)} - ${_formatDate(endOfWeek)}";
  }

  String _formatDate(DateTime date) =>
      "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}";

  Map<String, List<ScheduleSubjectOfferEntity>> groupByWeek(
    List<ScheduleSubjectOfferEntity> list,
  ) {
    final Map<String, List<ScheduleSubjectOfferEntity>> map = {};
    for (var item in list) {
      if (item.date == null) continue;
      final date = DateTime.parse(item.date!);
      final key = "${date.year}-W${getWeekNumber(date)}";
      map.putIfAbsent(key, () => []).add(item);
    }
    return map;
  }

  Map<String, List<ScheduleSubjectOfferEntity>> groupByDayOfWeek(
    List<ScheduleSubjectOfferEntity> list,
  ) {
    final Map<String, List<ScheduleSubjectOfferEntity>> result = {
      for (var day in days) day: [],
    };

    for (final item in list) {
      final day = getWeekday(item.date ?? '');
      if (day.isNotEmpty) {
        result[day]?.add(item);
      }
    }

    // Sắp xếp theo startTime
    for (final day in result.keys) {
      result[day]?.sort((a, b) {
        final aTime = a.startTime ?? '';
        final bTime = b.startTime ?? '';
        return aTime.compareTo(bTime);
      });
    }

    return result;
  }

  Widget buildScheduleTable(
    Map<String, List<ScheduleSubjectOfferEntity>> dayMap,
    double widthPerColumn,
    BuildContext context,
  ) {
    return Table(
      border: TableBorder.all(color: Colors.grey.shade300),
      defaultColumnWidth: FixedColumnWidth(widthPerColumn),
      children: [
        // Header Row
        TableRow(
          decoration: BoxDecoration(color: Colors.blue.shade100),
          children:
              days
                  .map(
                    (day) => Padding(
                      padding: const EdgeInsets.all(8),
                      child: Center(
                        child: Text(
                          day,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  )
                  .toList(),
        ),
        // Content Row
        TableRow(
          children:
              days.map((day) {
                final items = dayMap[day] ?? [];
                return Padding(
                  padding: const EdgeInsets.all(8),
                  child:
                      items.isEmpty
                          ? const SizedBox()
                          : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children:
                                items.map((e) {
                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 6),
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade100,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: Colors.grey.shade300,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                "Room: ${e.room?.name ?? 'N/A'}",
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                            Row(
                                              children: [
                                                IconButton(
                                                  icon: const Icon(
                                                    Icons.edit,
                                                    color: Colors.blue,
                                                    size: 18,
                                                  ),
                                                  tooltip: 'Edit',
                                                  onPressed: () async {
                                                    await scheduleBloc
                                                        .fetchRoomData();
                                                    showDialog(
                                                      context: context,
                                                      builder:
                                                          (
                                                            context,
                                                          ) => UpdateScheduleWidget(
                                                            scheduleBloc:
                                                                scheduleBloc,
                                                            scheduleSubjectOfferEntity:
                                                                e,
                                                          ),
                                                    ).then((value) {
                                                      if (value == true) {
                                                        scheduleBloc
                                                            .fetchScheduleData(
                                                              subjectOfferID,
                                                            );
                                                      }
                                                    });
                                                  },
                                                ),
                                                IconButton(
                                                  icon: const Icon(
                                                    Icons.delete,
                                                    color: Colors.red,
                                                    size: 18,
                                                  ),
                                                  tooltip: 'Delete',
                                                  onPressed: () async {
                                                    await scheduleBloc
                                                        .deleteSchedule(e.id!);
                                                    await Future.delayed(
                                                      Duration(
                                                        milliseconds: 1000,
                                                      ),
                                                    );
                                                    await scheduleBloc
                                                        .fetchScheduleData(
                                                          subjectOfferID,
                                                        );
                                                  },
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        Text(
                                          "Time: ${DateFormatter.formatTime(e.startTime ?? '')} - ${DateFormatter.formatTime(e.endTime ?? '')}",
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  );
                                }).toList(),
                          ),
                );
              }).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: StreamBuilder<BaseEntity<List<ScheduleSubjectOfferEntity>>>(
            stream: scheduleBloc.listScheduleStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(
                  child: Text("An error occurred: ${snapshot.error}"),
                );
              }

              final data = snapshot.data?.data;
              if (data == null || data.isEmpty) {
                return const Center(child: Text("No schedule data available"));
              }

              final grouped = groupByWeek(data);

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:
                    grouped.entries.map((entry) {
                      final weekKey = entry.key;
                      final list = entry.value;
                      final dayMap = groupByDayOfWeek(list);

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            getWeekRange(weekKey),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          LayoutBuilder(
                            builder: (context, constraints) {
                              final widthPerColumn =
                                  constraints.maxWidth / days.length;
                              return buildScheduleTable(
                                dayMap,
                                widthPerColumn,
                                context,
                              );
                            },
                          ),
                          const SizedBox(height: 32),
                        ],
                      );
                    }).toList(),
              );
            },
          ),
        ),
        NotificationListenerWidget(
          notificationStream: scheduleBloc.notificationDeleteStream,
          onNotificationShown: scheduleBloc.cleanNotificationStream,
        ),
      ],
    );
  }
}

import 'package:educheck_web/src/core/ui_helpers/dialog_helper.dart';
import 'package:educheck_web/src/domain/entities/schedule_entity.dart';
import 'package:educheck_web/src/presentation/module/teacher/base_widget/title_page_widget.dart';
import 'package:educheck_web/src/presentation/module/teacher/home/home_bloc.dart';
import 'package:educheck_web/src/presentation/module/teacher/schedule/schedule_bloc.dart';
import 'package:educheck_web/src/presentation/module/teacher/schedule/widget/schedule_header.dart';
import 'package:educheck_web/src/presentation/module/teacher/schedule/widget/schedule_section.dart';
import 'package:educheck_web/src/presentation/module/teacher/schedule/widget/section_header.dart';
import 'package:educheck_web/src/presentation/module/teacher/schedule/widget/week_navigator.dart';
import 'package:educheck_web/src/setup_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';

class SchedulePage extends StatefulWidget {
  final HomeBlocTeacher bloc;
  const SchedulePage({super.key, required this.bloc});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  final ScheduleBloc _bloc = ScheduleBloc(serviceLocator());
  DateTime _currentWeekStart = DateTime.now().subtract(
    Duration(days: DateTime.now().weekday - 1),
  );
  late DateTime _currentWeekEnd;

  @override
  void initState() {
    super.initState();
    _currentWeekEnd = _currentWeekStart.add(const Duration(days: 6));
    _fetchSchedules();
  }

  void _fetchSchedules() {
    final fromDate = DateFormat('yyyy-MM-dd').format(_currentWeekStart);
    final toDate = DateFormat('yyyy-MM-dd').format(_currentWeekEnd);
    _bloc.fetchSchedules(fromDate: fromDate, toDate: toDate);
  }

  void _previousWeek() {
    setState(() {
      _currentWeekStart = _currentWeekStart.subtract(const Duration(days: 7));
      _currentWeekEnd = _currentWeekEnd.subtract(const Duration(days: 7));
    });
    _fetchSchedules();
  }

  void _nextWeek() {
    setState(() {
      _currentWeekStart = _currentWeekStart.add(const Duration(days: 7));
      _currentWeekEnd = _currentWeekEnd.add(const Duration(days: 7));
    });
    _fetchSchedules();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 15, 15, 15),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final sizeWidth = constraints.maxWidth;
          return Stack(
            children: [
              Column(
                children: [
                  TitlePageWidget(nameTitle: "Schedule", sizeWidth: sizeWidth),
                  Expanded(
                    child: Card(
                      color: Colors.white,
                      margin: const EdgeInsets.only(top: 8, left: 7),
                      child: Column(
                        children: [
                          // Week navigation
                          WeekNavigator(
                            currentWeekStart: _currentWeekStart,
                            currentWeekEnd: _currentWeekEnd,
                            onPreviousWeek: _previousWeek,
                            onNextWeek: _nextWeek,
                          ),
                          ScheduleHeader(currentWeekStart: _currentWeekStart),
                          // Schedule content
                          Expanded(
                            child: StreamBuilder<List<ScheduleEntity>>(
                              stream: _bloc.scheduleStream,
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.waiting) {
                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                                }

                                if (snapshot.hasError) {
                                  return Center(
                                    child: Text(
                                      'Error: ${snapshot.error}',
                                      style: const TextStyle(color: Colors.red),
                                    ),
                                  );
                                }

                                if (!snapshot.hasData ||
                                    snapshot.data!.isEmpty) {
                                  return const Center(
                                    child: Text(
                                      'No schedule found for this week',
                                    ),
                                  );
                                }

                                return _buildScheduleContent(snapshot.data!);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // Add notification listener here
              StreamBuilder<String?>(
                stream: _bloc.notificationStream,
                builder: (context, snapshot) {
                  if (snapshot.hasData && snapshot.data != null) {
                    SchedulerBinding.instance.addPostFrameCallback((_) {
                      DialogHelper.showNotification(snapshot.data).then((_) {
                        // Reset state and clean notification after dialog is dismissed
                        _bloc.cleanNotificationStream();
                      });
                    });
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildScheduleContent(List<ScheduleEntity> schedules) {
    final morningSchedules = filterSchedulesByTimeOfDay(schedules, 'morning');
    final afternoonSchedules = filterSchedulesByTimeOfDay(
      schedules,
      'afternoon',
    );
    final eveningSchedules = filterSchedulesByTimeOfDay(schedules, 'evening');

    return SingleChildScrollView(
      child: Column(
        children: [
          // Morning section
          SectionHeader(title: 'Morning'),
          ScheduleSection(
            schedules: morningSchedules,
            currentWeekStart: _currentWeekStart,
            homeBloc: widget.bloc,
          ),

          // Afternoon section
          SectionHeader(title: 'Afternoon'),
          ScheduleSection(
            schedules: afternoonSchedules,
            currentWeekStart: _currentWeekStart,
            homeBloc: widget.bloc,
          ),

          // Evening section
          SectionHeader(title: 'Evening'),
          ScheduleSection(
            schedules: eveningSchedules,
            currentWeekStart: _currentWeekStart,
            homeBloc: widget.bloc,
          ),
        ],
      ),
    );
  }

  // Utility functions
  static List<ScheduleEntity> filterSchedulesByTimeOfDay(
    List<ScheduleEntity> schedules,
    String timeOfDay,
  ) {
    return schedules.where((schedule) {
      final hour = int.tryParse(schedule.startTime.split(':')[0]) ?? 0;

      switch (timeOfDay) {
        case 'morning':
          return hour >= 7 && hour < 12;
        case 'afternoon':
          return hour >= 12 && hour < 18;
        case 'evening':
          return hour >= 18;
        default:
          return false;
      }
    }).toList();
  }
}

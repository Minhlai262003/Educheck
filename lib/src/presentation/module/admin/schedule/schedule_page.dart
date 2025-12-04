import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/presentation/module/admin/home/home_bloc.dart';
import 'package:educheck_web/src/presentation/module/admin/schedule/schedule_bloc.dart';
import 'package:educheck_web/src/presentation/module/admin/schedule/widget/create_schedule_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/schedule/widget/time_table_page.dart';
import 'package:educheck_web/src/setup_locator.dart';
import 'package:flutter/material.dart';

class SchedulePage extends StatefulWidget {
  final int subjectOfferID;
  final String subjectName;
  final String className;
  const SchedulePage({
    super.key,
    required this.subjectOfferID,
    required this.subjectName,
    required this.className,
  });

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  late ScheduleBloc scheduleBloc;
  late HomeBloc homeBloc;
  final ScrollController _controller = ScrollController();
  
  @override
  void initState() {
    super.initState();
    scheduleBloc = ScheduleBloc(
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
    );
    scheduleBloc.fetchScheduleData(widget.subjectOfferID);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background, // ← Admin background color
      body: Container(
        margin: EdgeInsets.fromLTRB(15, 15, 15, 15), // ← Admin margin pattern
        child: LayoutBuilder(
          builder: (context, constraints) => RawScrollbar(
            controller: _controller,
            thumbVisibility: true,
            thickness: 5,
            radius: Radius.circular(8),
            thumbColor: Colors.grey[400],
            child: SingleChildScrollView(
              controller: _controller,
              child: Column(
                children: [
                  Card(
                    color: AppColors.card,
                    margin: const EdgeInsets.only(bottom: 15),
                    child: Container(
                      margin: const EdgeInsets.fromLTRB(15, 15, 15, 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buttonExit(context),
                          Expanded(
                            child: Text(
                              '${widget.subjectName} - ${widget.className}',
                              style: AppTextStyles.title.copyWith( 
                                fontSize: 24,
                                color: Colors.black87,
                              ),
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          _buttonCreateSchedule(context),
                        ],
                      ),
                    ),
                  ),
                  
                  Card(
                    color: AppColors.card,
                    child: TimetablePage(
                      scheduleBloc: scheduleBloc,
                      subjectOfferID: widget.subjectOfferID,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buttonCreateSchedule(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary, 
        borderRadius: BorderRadius.circular(12),
      ),
      width: 200,
      child: ListTile(
        leading: const Icon(Icons.add, color: AppColors.card),
        title: Text(
          "Create Schedule",
          style: AppTextStyles.button,
        ),
        onTap: () async {
          await scheduleBloc.fetchRoomData();
          showDialog(
            context: context,
            builder: (context) {
              return CreateScheduleWidget(
                scheduleBloc: scheduleBloc,
                subjectOfferID: widget.subjectOfferID,
              );
            },
          ).then((value) async {
            if (value == true) {
              await Future.delayed(Duration(milliseconds: 1000));
              await scheduleBloc.fetchScheduleData(widget.subjectOfferID);
            }
          });
        },
        mouseCursor: SystemMouseCursors.click,
      ),
    );
  }

  Widget _buttonExit(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.red[600],
        borderRadius: BorderRadius.circular(12),
      ),
      width: 120,
      child: ListTile(
        leading: const Icon(Icons.arrow_back_ios, color: Colors.white),
        title: Text(
          "Exit",
          style: AppTextStyles.button.copyWith(color: Colors.white), // ← Admin button text style
        ),
        onTap: () => Navigator.pop(context),
        mouseCursor: SystemMouseCursors.click,
      ),
    );
  }
}

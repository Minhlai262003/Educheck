import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/room_entity.dart';
import 'package:educheck_web/src/domain/entities/schedule_subject_offer_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';

import 'package:educheck_web/src/presentation/module/admin/schedule/schedule_bloc.dart';
import 'package:educheck_web/src/presentation/module/admin/schedule/widget/draggable_period_selector.dart';
import 'package:flutter/material.dart';

class UpdateScheduleWidget extends StatefulWidget {
  final ScheduleBloc scheduleBloc;
  final ScheduleSubjectOfferEntity scheduleSubjectOfferEntity;
  const UpdateScheduleWidget({
    super.key,
    required this.scheduleBloc,
    required this.scheduleSubjectOfferEntity,
  });

  @override
  State<UpdateScheduleWidget> createState() => _UpdateScheduleWidgetState();
}

class _UpdateScheduleWidgetState extends State<UpdateScheduleWidget> {
  Widget _titleWidget(String title) {
    return Text('$title:', style: TextStyle(color: Colors.black, fontSize: 20));
  }

  Widget _showBugWidget(String nameBug) {
    return Text(nameBug, style: TextStyle(color: Colors.red, fontSize: 12));
  }

  int? valueRoom;
  DateTime? dateSchedule;
  int? fromPeriod;
  int? toPeriod;
  String? bugPeriod;
  final Map<int, List<String>> periodTimeRanges = {
    1: ['07:00:00', '07:45:00'],
    2: ['07:55:00', '08:40:00'],
    3: ['08:55:00', '09:40:00'],
    4: ['09:50:00', '10:35:00'],
    5: ['10:45:00', '11:30:00'],
    6: ['13:00:00', '13:45:00'],
    7: ['14:00:00', '14:45:00'],
    8: ['14:55:00', '15:40:00'],
    9: ['15:50:00', '16:35:00'],
    10: ['16:45:00', '17:30:00'],
    11: ['18:00:00', '18:45:00'],
    12: ['19:00:00', '19:45:00'],
    13: ['19:55:00', '20:40:00'],
    14: ['20:50:00', '21:35:00'],
    15: ['21:45:00', '22:30:00'],
  };
  Map<String, int?> getPeriodRange(String startTime, String endTime) {
    int? fromPeriod;
    int? toPeriod;

    periodTimeRanges.forEach((period, times) {
      if (times[0] == startTime) {
        fromPeriod = period;
      }
      if (times[1] == endTime) {
        toPeriod = period;
      }
    });

    return {'fromPeriod': fromPeriod, 'toPeriod': toPeriod};
  }

  @override
  void initState() {
    super.initState();
    dateSchedule = DateTime.parse(widget.scheduleSubjectOfferEntity.date ?? "");
    valueRoom = widget.scheduleSubjectOfferEntity.room?.id;
    final result = getPeriodRange(
      widget.scheduleSubjectOfferEntity.startTime!,
      widget.scheduleSubjectOfferEntity.endTime!,
    );
    fromPeriod = result['fromPeriod'];
    toPeriod = result['toPeriod'];
    widget.scheduleBloc.getAvailablePeriods(
      valueRoom!,
      DateFormatter.formatDate(dateSchedule!),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AlertDialog(
          title: Center(
            child: Text(
              "Update Schedule",
              style: TextStyle(color: Colors.black, fontSize: 24),
            ),
          ),
          content: SingleChildScrollView(
            child: SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.6,
              height: MediaQuery.sizeOf(context).height * 0.6,
              child: Form(
                // key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Column(
                      children: [
                        SizedBox(height: 20),
                        Row(
                          children: [
                            _titleWidget('Room Name'),
                            SizedBox(width: 10),
                            Expanded(
                              child: LayoutBuilder(
                                builder:
                                    (context, constraints) => StreamBuilder<
                                      BaseEntity<PaginatedEntity<RoomEntity>>
                                    >(
                                      stream:
                                          widget.scheduleBloc.listRoomStream,
                                      builder: (context, snapshot) {
                                        if (snapshot.connectionState ==
                                            ConnectionState.waiting) {
                                          return const CircularProgressIndicator();
                                        }

                                        if (snapshot.hasError) {
                                          return Text(
                                            "Error: ${snapshot.error}",
                                          );
                                        }

                                        final rooms =
                                            snapshot.data?.data?.data ?? [];

                                        if (rooms.isEmpty) {
                                          return const Text(
                                            "No rooms available.",
                                          );
                                        }
                                        valueRoom ??= rooms.first.id!;
                                        widget.scheduleBloc.updateValueRoom(
                                          valueRoom!,
                                        );
                                        return DropdownMenu<int>(
                                          menuHeight: 400,
                                          width: constraints.maxWidth,
                                          initialSelection: valueRoom,
                                          dropdownMenuEntries:
                                              rooms
                                                  .map(
                                                    (room) =>
                                                        DropdownMenuEntry<int>(
                                                          value: room.id!,
                                                          label:
                                                              room.name ??
                                                              'Unnamed Room',
                                                        ),
                                                  )
                                                  .toList(),
                                          onSelected: (value) async {
                                            final selectedRoom = rooms
                                                .firstWhere(
                                                  (room) => room.id == value,
                                                  orElse: () => RoomEntity(),
                                                );
                                            widget.scheduleBloc.updateValueRoom(
                                              selectedRoom.id!,
                                            );
                                            await widget.scheduleBloc
                                                .getAvailablePeriods(
                                                  selectedRoom.id!,
                                                  DateFormatter.formatDate(
                                                    dateSchedule!,
                                                  ),
                                                );
                                          },
                                        );
                                      },
                                    ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 30),
                        Row(
                          children: [
                            _titleWidget('Date'),
                            const SizedBox(width: 16),
                            SizedBox(width: 65),
                            Text(
                              DateFormatter.formatDateTimeVN(dateSchedule!),
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                              ),
                            ),

                            IconButton(
                              onPressed: () async {
                                final selectedDate = await showDatePicker(
                                  context: context,
                                  initialDate: dateSchedule,
                                  firstDate: DateTime(1999),
                                  lastDate: DateTime(2030),
                                );

                                if (selectedDate != null) {
                                  setState(() async {
                                    dateSchedule = selectedDate;
                                    await widget.scheduleBloc
                                        .getAvailablePeriods(
                                          valueRoom!,
                                          DateFormatter.formatDate(
                                            dateSchedule!,
                                          ),
                                        );
                                  });
                                }
                              },
                              icon: const Icon(Icons.edit_calendar_outlined),
                            ),
                          ],
                        ),
                        SizedBox(height: 30),
                        Row(
                          children: [
                            _titleWidget('Period'),
                            SizedBox(width: 60),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                DraggablePeriodSelector(
                                  onChanged: (from, to) {
                                    print('Chọn từ tiết $from đến $to');
                                    fromPeriod = from;
                                    toPeriod = to;
                                  },
                                  fromPeriod: fromPeriod,
                                  toPeriod: toPeriod,
                                  scheduleBloc: widget.scheduleBloc,
                                ),
                                bugPeriod != null
                                    ? _showBugWidget(bugPeriod!)
                                    : SizedBox.shrink(),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                if (fromPeriod == null || toPeriod == null) {
                  bugPeriod = 'The field not null';
                  setState(() {});
                } else {
                  bugPeriod = null;
                }
                if (bugPeriod == null) {
                  final result = await widget.scheduleBloc.updateSchedule(
                    widget.scheduleSubjectOfferEntity.id!,
                    fromPeriod!,
                    toPeriod!,
                    DateFormatter.formatDate(dateSchedule!),
                  );
                  if (result.success == true) {
                    Navigator.pop(context, true);
                  }
                }
              },
              child: Text('Update'),
            ),
            NotificationListenerWidget(
              notificationStream: widget.scheduleBloc.notificationStream,
              onNotificationShown: widget.scheduleBloc.cleanNotificationStream,
            ),
          ],
        ),
      ],
    );
  }
}

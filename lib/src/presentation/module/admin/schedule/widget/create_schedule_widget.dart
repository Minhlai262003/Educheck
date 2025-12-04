import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/paginated_entity.dart';
import 'package:educheck_web/src/domain/entities/room_entity.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/notification_listener_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/schedule/schedule_bloc.dart';
import 'package:educheck_web/src/presentation/module/admin/schedule/widget/daraggable_period_selector_multiple_days_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/schedule/widget/draggable_period_selector.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CreateScheduleWidget extends StatefulWidget {
  final ScheduleBloc scheduleBloc;
  final int subjectOfferID;
  const CreateScheduleWidget({
    super.key,
    required this.scheduleBloc,
    required this.subjectOfferID,
  });

  @override
  State<CreateScheduleWidget> createState() => _CreateScheduleWidgetState();
}

class _CreateScheduleWidgetState extends State<CreateScheduleWidget> {
  DateTime dateSchedule = DateTime.now();
  DateTime dateStartSchedule = DateTime.now();
  String dateStartScheduleStr = DateFormatter.formatDateTimeVN(DateTime.now());
  DateTime dateEndSchedule = DateTime.now();
  String dateEndScheduleStr = DateFormatter.formatDateTimeVN(DateTime.now());
  String selectedMode = 'single';
  int? fromPeriod;
  int? toPeriod;
  String? bugPeriod;
  String? bugEndDatePeriod;
  int? valueRoom;
  int? valueWeekDay;
  final _formKey = GlobalKey<FormState>();
  int compareDateStrings(String dateStr1, String dateStr2) {
    final format = DateFormat("dd-MM-yyyy");

    try {
      DateTime date1 = format.parse(dateStr1);
      DateTime date2 = format.parse(dateStr2);

      if (date1.isBefore(date2)) return -1;
      if (date1.isAfter(date2)) return 1;
      return 0;
    } catch (e) {
      throw FormatException("Invalid date format: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    widget.scheduleBloc.updateValueWeekDay(1);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AlertDialog(
          title: Center(
            child: Text(
              'Create Schedule',
              style: TextStyle(color: Colors.black, fontSize: 24),
            ),
          ),
          content: SingleChildScrollView(
            child: SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.6,
              height: MediaQuery.sizeOf(context).height * 0.6,
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              selectedMode = 'single';
                              bugPeriod = null;
                              bugEndDatePeriod = null;
                              fromPeriod = null;
                              toPeriod = null;
                              valueRoom = null;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                selectedMode == 'single'
                                    ? Colors.green
                                    : Colors.grey,
                          ),
                          child: const Text(
                            'Single day',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              selectedMode = 'multiple';
                              bugPeriod = null;
                              toPeriod = null;
                              fromPeriod = null;
                              valueRoom = null;
                              valueWeekDay = null;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                selectedMode == 'multiple'
                                    ? Colors.green
                                    : Colors.grey,
                          ),
                          child: const Text(
                            'Multiple days',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ],
                    ),
                    selectedMode == 'single'
                        ? _formSigleDayWidget(context)
                        : _formMultipleDaysWidget(context),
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
                if (selectedMode == 'single') {
                  if (fromPeriod == null || toPeriod == null) {
                    bugPeriod = 'The field not null';
                    setState(() {});
                  } else {
                    bugPeriod = null;
                  }
                  if (bugPeriod == null) {
                    final result = await widget.scheduleBloc
                        .createScheduleSingleDay(
                          widget.subjectOfferID,
                          fromPeriod!,
                          toPeriod!,
                          DateFormatter.formatDate(dateSchedule),
                        );
                    if (result.success == true) {
                      Navigator.pop(context, true);
                    }
                  }
                } else {
                  if (fromPeriod == null || toPeriod == null) {
                    bugPeriod = 'The field not null';
                  } else {
                    bugPeriod = null;
                  }
                  if (compareDateStrings(
                            dateStartScheduleStr,
                            dateEndScheduleStr,
                          ) ==
                          1 ||
                      compareDateStrings(
                            dateStartScheduleStr,
                            dateEndScheduleStr,
                          ) ==
                          0) {
                    bugEndDatePeriod =
                        "End date must be later than start date.";
                  } else {
                    bugEndDatePeriod = null;
                  }
                  if (_formKey.currentState!.validate() &&
                      bugEndDatePeriod == null &&
                      bugPeriod == null) {
                    final result = await widget.scheduleBloc
                        .createScheduleMultipleDays(
                          widget.subjectOfferID,
                          fromPeriod!,
                          toPeriod!,
                          DateFormatter.formatDate(dateStartSchedule),
                          DateFormatter.formatDate(dateEndSchedule),
                        );
                    if (result.success == true) {
                      Navigator.pop(context, true);
                    }
                  }
                  setState(() {});
                }
              },
              child: Text('Create'),
            ),
          ],
        ),
        NotificationListenerWidget(
          notificationStream: widget.scheduleBloc.notificationStream,
          onNotificationShown: widget.scheduleBloc.cleanNotificationStream,
        ),
      ],
    );
  }

  Widget _formSigleDayWidget(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20),
        Row(
          children: [
            _titleWidget('Room Name'),
            SizedBox(width: 10),
            Expanded(
              child: LayoutBuilder(
                builder:
                    (context, constraints) =>
                        StreamBuilder<BaseEntity<PaginatedEntity<RoomEntity>>>(
                          stream: widget.scheduleBloc.listRoomStream,
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const CircularProgressIndicator();
                            }

                            if (snapshot.hasError) {
                              return Text("Error: ${snapshot.error}");
                            }

                            final rooms = snapshot.data?.data?.data ?? [];

                            if (rooms.isEmpty) {
                              return const Text("No rooms available.");
                            }
                            valueRoom ??= rooms.first.id!;
                            widget.scheduleBloc.updateValueRoom(valueRoom!);
                            widget.scheduleBloc.getAvailablePeriods(
                              valueRoom!,
                              DateFormatter.formatDate(dateSchedule),
                            );
                            return DropdownMenu<int>(
                              menuHeight: 400,
                              width: constraints.maxWidth,
                              initialSelection: valueRoom,
                              dropdownMenuEntries:
                                  rooms
                                      .map(
                                        (room) => DropdownMenuEntry<int>(
                                          value: room.id!,
                                          label: room.name ?? 'Unnamed Room',
                                        ),
                                      )
                                      .toList(),
                              onSelected: (value) async {
                                final selectedRoom = rooms.firstWhere(
                                  (room) => room.id == value,
                                  orElse: () => RoomEntity(),
                                );
                                valueRoom = selectedRoom.id;
                                widget.scheduleBloc.updateValueRoom(
                                  selectedRoom.id!,
                                );
                                await widget.scheduleBloc.getAvailablePeriods(
                                  selectedRoom.id!,
                                  DateFormatter.formatDate(dateSchedule),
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
              DateFormatter.formatDateTimeVN(dateSchedule),
              style: TextStyle(color: Colors.black, fontSize: 18),
            ),

            IconButton(
              onPressed: () async {
                final selectedDate = await showDatePicker(
                  context: context,
                  initialDate: dateSchedule,
                  firstDate: DateTime(1999),
                  lastDate: DateTime(2030),
                );
                await widget.scheduleBloc.getAvailablePeriods(
                  valueRoom!,
                  DateFormatter.formatDate(selectedDate ?? dateSchedule),
                );
                if (selectedDate != null) {
                  setState(() {
                    dateSchedule = selectedDate;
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
    );
  }

  Widget _showBugWidget(String nameBug) {
    return Text(nameBug, style: TextStyle(color: Colors.red, fontSize: 12));
  }

  Widget _formMultipleDaysWidget(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20),
        Row(
          children: [
            _titleWidget('Room Name'),
            SizedBox(width: 10),
            Expanded(
              child: LayoutBuilder(
                builder:
                    (context, constraints) =>
                        StreamBuilder<BaseEntity<PaginatedEntity<RoomEntity>>>(
                          stream: widget.scheduleBloc.listRoomStream,
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const CircularProgressIndicator();
                            }

                            if (snapshot.hasError) {
                              return Text("Error: ${snapshot.error}");
                            }

                            final rooms = snapshot.data?.data?.data ?? [];

                            if (rooms.isEmpty) {
                              return const Text("No rooms available.");
                            }
                            valueRoom ??= rooms.first.id!;
                            widget.scheduleBloc.updateValueRoom(valueRoom!);
                            return DropdownMenu<int>(
                              menuHeight: 400,
                              width: constraints.maxWidth,
                              initialSelection: valueRoom,
                              dropdownMenuEntries:
                                  rooms
                                      .map(
                                        (room) => DropdownMenuEntry<int>(
                                          value: room.id!,
                                          label: room.name ?? 'Unnamed Room',
                                        ),
                                      )
                                      .toList(),
                              onSelected: (value) {
                                final selectedRoom = rooms.firstWhere(
                                  (room) => room.id == value,
                                  orElse: () => RoomEntity(),
                                );
                                valueRoom = selectedRoom.id;

                                widget.scheduleBloc.updateValueRoom(
                                  selectedRoom.id!,
                                );
                              },
                            );
                          },
                        ),
              ),
            ),
          ],
        ),
        SizedBox(height: 20),
        Row(
          children: [
            _titleWidget('Start Date'),
            SizedBox(width: 28),
            Text(
              dateStartScheduleStr,
              style: TextStyle(color: Colors.black, fontSize: 18),
            ),

            IconButton(
              onPressed: () async {
                final selectedDate = await showDatePicker(
                  context: context,
                  initialDate: dateStartSchedule,
                  firstDate: DateTime(1999),
                  lastDate: DateTime(2030),
                );

                if (selectedDate != null) {
                  setState(() {
                    dateStartSchedule = selectedDate;
                    dateStartScheduleStr = DateFormatter.formatDateTimeVN(
                      dateStartSchedule,
                    );
                  });
                }
              },
              icon: const Icon(Icons.edit_calendar_outlined),
            ),
          ],
        ),
        SizedBox(height: 20),
        Row(
          children: [
            _titleWidget('End Date'),
            SizedBox(width: 37),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      dateEndScheduleStr,
                      style: TextStyle(color: Colors.black, fontSize: 18),
                    ),
                    IconButton(
                      onPressed: () async {
                        final selectedDate = await showDatePicker(
                          context: context,
                          initialDate: dateEndSchedule,
                          firstDate: DateTime(1999),
                          lastDate: DateTime(2030),
                        );

                        if (selectedDate != null) {
                          setState(() {
                            dateEndSchedule = selectedDate;
                            dateEndScheduleStr = DateFormatter.formatDateTimeVN(
                              dateEndSchedule,
                            );
                          });
                        }
                      },
                      icon: const Icon(Icons.edit_calendar_outlined),
                    ),
                  ],
                ),
                bugEndDatePeriod != null
                    ? _showBugWidget(bugEndDatePeriod!)
                    : SizedBox.shrink(),
              ],
            ),
          ],
        ),
        SizedBox(height: 20),
        Row(
          children: [
            _titleWidget('Period'),
            SizedBox(width: 60),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DaraggablePeriodSelectorMultipleDaysWidget(
                  onChanged: (from, to) {
                    print('Chọn từ tiết $from đến $to');
                    fromPeriod = from;
                    toPeriod = to;
                  },
                ),
                bugPeriod != null
                    ? Text(
                      bugPeriod!,
                      style: TextStyle(color: Colors.red, fontSize: 12),
                    )
                    : SizedBox.shrink(),
              ],
            ),
          ],
        ),
        SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _titleWidget('Week day'),
            const SizedBox(width: 30),
            Expanded(
              child: LayoutBuilder(
                builder:
                    (context, constraints) => DropdownMenu<int>(
                      initialSelection: 1,
                      width: constraints.maxWidth,
                      dropdownMenuEntries: const [
                        DropdownMenuEntry(value: 1, label: 'Monday'),
                        DropdownMenuEntry(value: 2, label: 'Tuesday'),
                        DropdownMenuEntry(value: 3, label: 'Wednesday'),
                        DropdownMenuEntry(value: 4, label: 'Thursday'),
                        DropdownMenuEntry(value: 5, label: 'Friday'),
                        DropdownMenuEntry(value: 6, label: 'Saturday'),
                      ],
                      onSelected: (value) {
                        print('Selected weekday: $value');
                        widget.scheduleBloc.updateValueWeekDay(value!);
                      },
                    ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Text _titleWidget(String title) {
    return Text('$title:', style: TextStyle(color: Colors.black, fontSize: 20));
  }
}

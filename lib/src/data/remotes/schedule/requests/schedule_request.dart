class ScheduleRequest {
  int? roomId;
  int? fromPeriod;
  int? toPeriod;
  String? startDate;
  String? endDate;
  int? weekday;
  int? repeat;
  String? date;

  ScheduleRequest({
    this.roomId,
    this.fromPeriod,
    this.toPeriod,
    this.startDate,
    this.endDate,
    this.weekday,
    this.repeat,
    this.date,
  });

  factory ScheduleRequest.fromJson(Map<String, dynamic> json) {
    return ScheduleRequest(
      roomId: json['room_id'] as int?,
      fromPeriod: json['from_period'] as int?,
      toPeriod: json['to_period'] as int?,
      startDate: json['start_date'] as String?,
      endDate: json['end_date'] as String?,
      weekday: json['weekday'] as int?,
      repeat: json['repeat'] as int?,
      date: json['date'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'room_id': roomId,
      'from_period': fromPeriod,
      'to_period': toPeriod,
      'start_date': startDate,
      'end_date': endDate,
      'weekday': weekday,
      'repeat': repeat,
      'date': date,
    };
  }
}

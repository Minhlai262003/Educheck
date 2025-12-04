import 'package:educheck_web/src/domain/repositories/schedule_repository.dart';

class UpdateScheduleUsecase {
  final ScheduleRepository _scheduleRepository;
  UpdateScheduleUsecase(this._scheduleRepository);

  Future execute(
    int scheduleID,
    int? roomID,
    int? fromPeriod,
    int? toPeriod,
    String? date,
  ) {
    return _scheduleRepository.updateSchedule(
      scheduleID,
      roomID,
      fromPeriod,
      toPeriod,
      date,
    );
  }
}

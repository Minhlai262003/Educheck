import 'package:educheck_web/src/domain/repositories/schedule_repository.dart';

class CreateScheduleSingleDayUsecase {
  final ScheduleRepository _scheduleRepository;
  CreateScheduleSingleDayUsecase(this._scheduleRepository);
  Future execute(
    int subjectOfferID,
    int? roomID,
    int? fromPeriod,
    int? toPeriod,
    String? date,
  ) {
    return _scheduleRepository.createScheduleSingleDay(
      subjectOfferID,
      roomID,
      fromPeriod,
      toPeriod,
      date,
    );
  }
}

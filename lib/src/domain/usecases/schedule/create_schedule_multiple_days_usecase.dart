import 'package:educheck_web/src/domain/repositories/schedule_repository.dart';

class CreateScheduleMultipleDaysUsecase {
  final ScheduleRepository _scheduleRepository;
  CreateScheduleMultipleDaysUsecase(this._scheduleRepository);
  Future execute(
    int subjectOfferID,
    int? roomID,
    int? fromPeriod,
    int? toPeriod,
    String? startDate,
    String? endDate,
    int? weekday,
  ) {
    return _scheduleRepository.createScheduleMultipleDays(
      subjectOfferID,
      roomID,
      fromPeriod,
      toPeriod,
      startDate,
      endDate,
      weekday,
    );
  }
}

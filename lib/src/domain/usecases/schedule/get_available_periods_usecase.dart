import 'package:educheck_web/src/domain/repositories/schedule_repository.dart';

class GetAvailablePeriodsUsecase {
  final ScheduleRepository _scheduleRepository;
  GetAvailablePeriodsUsecase(this._scheduleRepository);

  Future execute(int roomId, String date) {
    return _scheduleRepository.getAvailablePeriods(roomId, date);
  }
}

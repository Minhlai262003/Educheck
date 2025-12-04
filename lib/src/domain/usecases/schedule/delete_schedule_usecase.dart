import 'package:educheck_web/src/domain/repositories/schedule_repository.dart';

class DeleteScheduleUsecase {
  final ScheduleRepository _scheduleRepository;
  DeleteScheduleUsecase(this._scheduleRepository);

  Future execute(int id) {
    return _scheduleRepository.deleteSchedule(id);
  }
}

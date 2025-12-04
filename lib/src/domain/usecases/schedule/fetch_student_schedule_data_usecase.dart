import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/student_schedule_entity.dart';
import 'package:educheck_web/src/domain/repositories/schedule_repository.dart';

class FetchStudentScheduleDataUsecase {
  final ScheduleRepository _scheduleRepository;

  FetchStudentScheduleDataUsecase(this._scheduleRepository);

  Future<BaseEntity<List<StudentScheduleEntity>>> execute(int scheduleId) {
    return _scheduleRepository.fetchStudentScheduleData(scheduleId);
  }
}

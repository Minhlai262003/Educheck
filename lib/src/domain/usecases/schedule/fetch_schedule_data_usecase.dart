import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/schedule_entity.dart';
import 'package:educheck_web/src/domain/repositories/schedule_repository.dart';

class FetchScheduleDataUsecase {
  final ScheduleRepository _scheduleRepository;
  FetchScheduleDataUsecase(this._scheduleRepository);

  Future<BaseEntity<List<ScheduleEntity>>> execute({
    String? fromDate,
    String? toDate,
  }) {
    return _scheduleRepository.fetchSchedulesData(
      fromDate: fromDate,
      toDate: toDate,
    );
  }
}

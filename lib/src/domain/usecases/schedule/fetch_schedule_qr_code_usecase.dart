import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/schedule_repository.dart';

class FetchScheduleQrCodeUsecase {
  final ScheduleRepository _scheduleRepository;
  
  FetchScheduleQrCodeUsecase(this._scheduleRepository);
  
  Future<BaseEntity<String>> execute(int scheduleId) {
    return _scheduleRepository.fetchScheduleQrCode(scheduleId);
  }
}
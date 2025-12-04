import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/usecases/schedule/fetch_schedule_qr_code_usecase.dart';
import 'package:rxdart/rxdart.dart';

class GenerateQrCodeBloc {
  final FetchScheduleQrCodeUsecase _fetchScheduleQrCodeUsecase;

  GenerateQrCodeBloc(this._fetchScheduleQrCodeUsecase);

  final _qrCodeBehaviorSubject = BehaviorSubject<BaseEntity<String>>();
  Stream<BaseEntity<String>> get qrCodeStream => _qrCodeBehaviorSubject.stream;
  final _notificationBehaviorSubject = BehaviorSubject<String?>.seeded(null);
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;
  Future<void> generateQrCode(int scheduleId) async {
    final result = await _fetchScheduleQrCodeUsecase.execute(scheduleId);
    if (result.success == true) {
      _qrCodeBehaviorSubject.add(result);
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
  }

  void dispose() {
    _qrCodeBehaviorSubject.close();
    _notificationBehaviorSubject.close();
  }
}

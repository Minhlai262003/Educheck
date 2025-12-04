import 'package:educheck_web/src/domain/repositories/subject_offers_repository.dart';

class FetchScheduleSubjectOfferUsecase {
  final SubjectOffersRepository _subjectOffersRepository;
  FetchScheduleSubjectOfferUsecase(this._subjectOffersRepository);
  Future execute(int id) {
    return _subjectOffersRepository.fetchScheduleSubjectOffersData(id);
  }
}

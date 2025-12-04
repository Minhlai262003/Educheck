import 'package:educheck_web/src/domain/repositories/subject_offers_repository.dart';

class FetchTeacherSubjectOffersUseCase {
  final SubjectOffersRepository _subjectOffersRepository;
  FetchTeacherSubjectOffersUseCase(this._subjectOffersRepository);

  Future execute() {
    return _subjectOffersRepository.fetchTeacherSubjectOffers();
  }
}
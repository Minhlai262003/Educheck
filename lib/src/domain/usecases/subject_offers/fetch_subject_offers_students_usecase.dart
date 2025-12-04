import 'package:educheck_web/src/domain/repositories/subject_offers_repository.dart';

class FetchSubjectOfferStudentsUseCase {
  final SubjectOffersRepository _subjectOffersRepository;
  FetchSubjectOfferStudentsUseCase(this._subjectOffersRepository);

  Future execute(int id) {
    return _subjectOffersRepository.fetchSubjectOfferStudents(id);
  }
}
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/repositories/subject_offers_repository.dart';

class DeleteSubjectOfferUseCase {
  final SubjectOffersRepository _subjectOffersRepository;
  DeleteSubjectOfferUseCase(this._subjectOffersRepository);

  Future<BaseEntity> execute(int id) {
    return _subjectOffersRepository.deleteSubjectOffer(id);
  }
}

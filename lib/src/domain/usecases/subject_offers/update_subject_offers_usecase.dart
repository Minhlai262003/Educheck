import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_offers_entity.dart';
import 'package:educheck_web/src/domain/repositories/subject_offers_repository.dart';

class UpdateSubjectOfferUseCase {
  final SubjectOffersRepository _subjectOffersRepository;
  UpdateSubjectOfferUseCase(this._subjectOffersRepository);

  Future<BaseEntity> execute(SubjectOffersEntity entity) {
    return _subjectOffersRepository.updateSubjectOffer(entity);
  }
}

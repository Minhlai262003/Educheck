import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_offers_entity.dart';
import 'package:educheck_web/src/domain/repositories/subject_offers_repository.dart';

class CreateSubjectOfferUseCase {
  final SubjectOffersRepository _subjectOffersRepository;
  CreateSubjectOfferUseCase(this._subjectOffersRepository);

  Future<BaseEntity<SubjectOffersEntity>> execute(SubjectOffersEntity entity) {
    return _subjectOffersRepository.createSubjectOffer(entity);
  }
}


import 'package:educheck_web/src/domain/entities/search_params_entity.dart';
import 'package:educheck_web/src/domain/repositories/class_repository.dart';

class FetchClassDataUsecase {
  final ClassRepository _classRepository;

  FetchClassDataUsecase(this._classRepository);

  Future execute(SearchParamsEntity searchParams) {
    return _classRepository.fetchClassData(searchParams);
  }
}

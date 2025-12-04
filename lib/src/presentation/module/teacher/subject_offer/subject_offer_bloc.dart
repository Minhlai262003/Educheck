import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/subject_offers_entity.dart';
import 'package:educheck_web/src/domain/usecases/subject_offers/fetch_teacher_subject_offers_usecase.dart';
import 'package:rxdart/rxdart.dart';

class SubjectOfferBloc {
  final FetchTeacherSubjectOffersUseCase _fetchTeacherSubjectOffersUseCase;
  SubjectOfferBloc(this._fetchTeacherSubjectOffersUseCase);

  final _listSubjectOfferBehaviorSubject =
      BehaviorSubject<BaseEntity<List<SubjectOffersEntity>>>();
  Stream<BaseEntity<List<SubjectOffersEntity>>> get listSubjectOfferStream =>
      _listSubjectOfferBehaviorSubject.stream;
  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;

  void initBloc() async {
    await fetchSubjectOfferData();
  }

  Future<void> fetchSubjectOfferData() async {
    final subjectOffers = await _fetchTeacherSubjectOffersUseCase.execute();

    if (subjectOffers.success == false) {
      _notificationBehaviorSubject.add(subjectOffers.message);
    } else {
      _listSubjectOfferBehaviorSubject.add(subjectOffers);
    }
  }

  void dispose() {
    _listSubjectOfferBehaviorSubject.close();
    _notificationBehaviorSubject.close();
  }
}

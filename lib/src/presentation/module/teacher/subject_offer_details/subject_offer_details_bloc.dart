import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/student_subject_offer_entity.dart';
import 'package:educheck_web/src/domain/usecases/subject_offers/fetch_subject_offers_students_usecase.dart';
import 'package:educheck_web/src/domain/usecases/teacher/update_student_grade_usecase.dart';
import 'package:rxdart/rxdart.dart';

class SubjectOfferDetailsBloc {
  final FetchSubjectOfferStudentsUseCase _fetchSubjectOfferStudentsUseCase;
  final UpdateStudentGradeUsecase _updateStudentGradeUsecase;
  SubjectOfferDetailsBloc(
    this._fetchSubjectOfferStudentsUseCase,
    this._updateStudentGradeUsecase,
  );

  final _listStudentBehaviorSubject =
      BehaviorSubject<BaseEntity<List<StudentSubjectOfferEntity>>>();
  Stream<BaseEntity<List<StudentSubjectOfferEntity>>> get listStudentStream =>
      _listStudentBehaviorSubject.stream;

  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;
  void initBloc(int id) async {
    await fetchStudentData(id);
  }

  Future<void> fetchStudentData(int id) async {
    final data = await _fetchSubjectOfferStudentsUseCase.execute(id);
    if (data.success == false) {
      _notificationBehaviorSubject.add(data.message);
    } else {
      _listStudentBehaviorSubject.add(data);
    }
  }

  Future<BaseEntity> updateStudentGrade(
    int subjectOfferId,
    int studentId,
    double? attendance,
    double? checkpoint,
    double? finalExam,
  ) async {
    final result = await _updateStudentGradeUsecase.execute(
      subjectOfferId,
      studentId,
      attendance,
      checkpoint,
      finalExam,
    );
    if (result.success == true) {
      _notificationBehaviorSubject.add("Save successful");
    } else {
      _notificationBehaviorSubject.add(result.message);
    }
    return result;
  }

  void cleanNotification() {
    _notificationBehaviorSubject.add(null);
  }
}

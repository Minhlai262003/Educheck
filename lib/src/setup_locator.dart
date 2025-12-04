import 'package:dio/dio.dart';
import 'package:educheck_web/src/core/network/token_interceptor.dart';
import 'package:educheck_web/src/core/token_manager.dart';
//remote
import 'package:educheck_web/src/data/remotes/batch/batch_remote.dart';
import 'package:educheck_web/src/data/remotes/department/department_remote.dart';
import 'package:educheck_web/src/data/remotes/major/major_remote.dart';
import 'package:educheck_web/src/data/remotes/class/class_remote.dart';
import 'package:educheck_web/src/data/remotes/login/login_remote.dart';
import 'package:educheck_web/src/data/remotes/room/room_remote.dart';
import 'package:educheck_web/src/data/remotes/schedule/schedule_remote.dart';
import 'package:educheck_web/src/data/remotes/student/student_api_helper.dart';
import 'package:educheck_web/src/data/remotes/student/student_remote.dart';
import 'package:educheck_web/src/data/remotes/subject/subject_remote.dart';
import 'package:educheck_web/src/data/remotes/teacher/teacher_remote.dart';
import 'package:educheck_web/src/data/remotes/semester/semester_remote.dart';
import 'package:educheck_web/src/data/remotes/subject_offers/subject_offers_remote.dart';
import 'package:educheck_web/src/data/remotes/profile/profile_remote.dart';
//repositories_impl
import 'package:educheck_web/src/data/repositories/batch_repository_impl.dart';
import 'package:educheck_web/src/data/repositories/department_repository_impl.dart';
import 'package:educheck_web/src/data/repositories/major_repository_impl.dart';
import 'package:educheck_web/src/data/repositories/login_repository_impl.dart';
import 'package:educheck_web/src/data/repositories/class_repository_impl.dart';
import 'package:educheck_web/src/data/repositories/room_repository_impl.dart';
import 'package:educheck_web/src/data/repositories/schedule_repository_impl.dart';
import 'package:educheck_web/src/data/repositories/teacher_repository_impl.dart';
import 'package:educheck_web/src/data/repositories/student_repository_impl.dart';
import 'package:educheck_web/src/data/repositories/subject_repository_impl.dart';
import 'package:educheck_web/src/data/repositories/semester_repository_impl.dart';
import 'package:educheck_web/src/data/repositories/subject_offers_repository_impl.dart';
import 'package:educheck_web/src/data/repositories/profile_repository_impl.dart';
import 'package:educheck_web/src/domain/manager/key_word_search_management.dart';
//repositories
import 'package:educheck_web/src/domain/repositories/login_repository.dart';
import 'package:educheck_web/src/domain/repositories/batch_repository.dart';
import 'package:educheck_web/src/domain/repositories/department_repository.dart';
import 'package:educheck_web/src/domain/repositories/major_repository.dart';
import 'package:educheck_web/src/domain/repositories/room_repository.dart';
import 'package:educheck_web/src/domain/repositories/schedule_repository.dart';
import 'package:educheck_web/src/domain/repositories/student_repository.dart';
import 'package:educheck_web/src/domain/repositories/class_repository.dart';
import 'package:educheck_web/src/domain/repositories/subject_repository.dart';
import 'package:educheck_web/src/domain/repositories/teacher_repository.dart';
import 'package:educheck_web/src/domain/repositories/semester_repository.dart';
import 'package:educheck_web/src/domain/repositories/subject_offers_repository.dart';
import 'package:educheck_web/src/domain/repositories/profile_repository.dart';
//usecases
import 'package:educheck_web/src/domain/usecases/batch/create_batch_usecase.dart';
import 'package:educheck_web/src/domain/usecases/batch/delete_batch_usecase.dart';
import 'package:educheck_web/src/domain/usecases/batch/fetch_batch_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/batch/update_batch_usecase.dart';
import 'package:educheck_web/src/domain/usecases/department/fetch_department_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/department/create_department_usecase.dart';
import 'package:educheck_web/src/domain/usecases/department/update_department_usecase.dart';
import 'package:educheck_web/src/domain/usecases/department/delete_department_usecase.dart';
import 'package:educheck_web/src/domain/usecases/class/create_class_usecase.dart';
import 'package:educheck_web/src/domain/usecases/class/delete_class_usecase.dart';
import 'package:educheck_web/src/domain/usecases/class/fetch_class_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/class/update_class_usecase.dart';
import 'package:educheck_web/src/domain/usecases/major/create_major_usecase.dart';
import 'package:educheck_web/src/domain/usecases/major/delete_major_usecase.dart';
import 'package:educheck_web/src/domain/usecases/major/fetch_major_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/major/update_major_usecase.dart';
import 'package:educheck_web/src/domain/usecases/login/login_usecase.dart';
import 'package:educheck_web/src/domain/usecases/login/logout_usecase.dart';
import 'package:educheck_web/src/domain/usecases/room/fetch_room_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/schedule/create_schedule_multiple_days_usecase.dart';
import 'package:educheck_web/src/domain/usecases/schedule/create_schedule_single_day_usecase.dart';
import 'package:educheck_web/src/domain/usecases/schedule/delete_schedule_usecase.dart';
import 'package:educheck_web/src/domain/usecases/schedule/fetch_schedule_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/schedule/get_available_periods_usecase.dart';
import 'package:educheck_web/src/domain/usecases/schedule/update_schedule_usecase.dart';
import 'package:educheck_web/src/domain/usecases/schedule/fetch_schedule_qr_code_usecase.dart';
import 'package:educheck_web/src/domain/usecases/schedule/fetch_student_schedule_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/student/create_student_usecase.dart';
import 'package:educheck_web/src/domain/usecases/student/delete_student_usecase.dart';
import 'package:educheck_web/src/domain/usecases/student/fetch_student_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/student/import_file_list_students_usecase.dart';
import 'package:educheck_web/src/domain/usecases/student/update_student_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject/create_subject_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject/delete_subject_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject/fetch_subject_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject/update_subject_usecase.dart';
import 'package:educheck_web/src/domain/usecases/teacher/create_teacher_usecase.dart';
import 'package:educheck_web/src/domain/usecases/teacher/delete_teacher_usecase.dart';
import 'package:educheck_web/src/domain/usecases/teacher/fetch_teacher_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/teacher/mark_attendance_student_usecase.dart';
import 'package:educheck_web/src/domain/usecases/teacher/update_student_grade_usecase.dart';
import 'package:educheck_web/src/domain/usecases/teacher/update_teacher_usecase.dart';
import 'package:educheck_web/src/domain/usecases/semester/create_semester_usecase.dart';
import 'package:educheck_web/src/domain/usecases/semester/delete_semester_usecase.dart';
import 'package:educheck_web/src/domain/usecases/semester/fetch_semester_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/semester/update_semester_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject_offers/fetch_schedule_subject_offer_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject_offers/create_subject_offers_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject_offers/delete_subject_offers_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject_offers/fetch_subject_offers_data_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject_offers/update_subject_offers_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject_offers/fetch_teacher_subject_offers_usecase.dart';
import 'package:educheck_web/src/domain/usecases/subject_offers/fetch_subject_offers_students_usecase.dart';
import 'package:educheck_web/src/domain/usecases/profile/fetch_profile_usecase.dart';
import 'package:educheck_web/src/domain/usecases/profile/change_password_usecase.dart';
//bloc
import 'package:educheck_web/src/presentation/module/admin/home/home_bloc.dart';
import 'package:educheck_web/src/presentation/module/login/login_bloc.dart';
import 'package:educheck_web/src/presentation/module/teacher/home/home_bloc.dart';
import 'package:educheck_web/src/presentation/services/navigation_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

GetIt serviceLocator = GetIt.instance;
Future<void> setupLocator() async {
  await dotenv.load(fileName: "assets/.env.dev");
  serviceLocator.registerSingleton<TokenManager>(TokenManagerImpl());
  final dio = Dio();
  serviceLocator.registerSingleton<Dio>(dio);
  //services
  serviceLocator.registerSingleton<NavigationService>(NavigationService());
  //data
  serviceLocator.registerFactory(() => BatchRemote(serviceLocator()));
  serviceLocator.registerFactory(() => LoginRemote(serviceLocator()));
  serviceLocator.registerFactory(() => ClassRemote(serviceLocator()));
  serviceLocator.registerFactory(() => MajorRemote(serviceLocator()));
  serviceLocator.registerFactory(() => DepartmentRemote(serviceLocator()));
  serviceLocator.registerFactory(() => SubjectRemote(serviceLocator()));
  serviceLocator.registerFactory(() => StudentRemote(serviceLocator()));
  serviceLocator.registerFactory(() => StudentApiHelper(serviceLocator()));
  serviceLocator.registerFactory(() => TeacherRemote(serviceLocator()));
  serviceLocator.registerFactory(() => SemesterRemote(serviceLocator()));
  serviceLocator.registerFactory(() => SubjectOffersRemote(serviceLocator()));
  serviceLocator.registerFactory(() => RoomRemote(serviceLocator()));
  serviceLocator.registerFactory(() => ScheduleRemote(serviceLocator()));
  serviceLocator.registerFactory(() => ProfileRemote(serviceLocator()));
  //repositories
  serviceLocator.registerFactory<BatchRepository>(
    () => BatchRepositoryImpl(serviceLocator()),
  );
  serviceLocator.registerFactory<LoginRepository>(
    () => LoginRepositoryImpl(
      serviceLocator<LoginRemote>(),
      serviceLocator<TokenManager>(),
    ),
  );
  serviceLocator.registerFactory<MajorRepository>(
    () => MajorRepositoryImpl(serviceLocator()),
  );
  serviceLocator.registerFactory<DepartmentRepository>(
    () => DepartmentRepositoryImpl(serviceLocator()),
  );
  serviceLocator.registerFactory<ClassRepository>(
    () => ClassRepositoryImpl(serviceLocator()),
  );
  serviceLocator.registerFactory<SubjectRepository>(
    () => SubjectRepositoryImpl(serviceLocator()),
  );
  serviceLocator.registerFactory<StudentRepository>(
    () => StudentRepositoryImpl(serviceLocator(), serviceLocator()),
  );
  serviceLocator.registerFactory<TeacherRepository>(
    () => TeacherRepositoryImpl(serviceLocator()),
  );
  serviceLocator.registerFactory<SemesterRepository>(
    () => SemesterRepositoryImpl(serviceLocator()),
  );
  serviceLocator.registerFactory<SubjectOffersRepository>(
    () => SubjectOffersRepositoryImpl(serviceLocator()),
  );
  serviceLocator.registerFactory<RoomRepository>(
    () => RoomRepositoryImpl(serviceLocator()),
  );
  serviceLocator.registerFactory<ScheduleRepository>(
    () => ScheduleRepositoryImpl(serviceLocator()),
  );
  serviceLocator.registerFactory<ProfileRepository>(
    () => ProfileRepositoryImpl(serviceLocator()),
  );
  //interceptor
  dio.interceptors.add(
    TokenInterceptor(
      serviceLocator<TokenManager>(),
      serviceLocator<LoginRepository>(),
      serviceLocator<NavigationService>(),
    ),
  );
  dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  //manager
  //Key word search
  SharedPreferences preferences = await SharedPreferences.getInstance();
  serviceLocator.registerFactory<KeyWordSearchManagement>(
    () => KeyWordSearchManagementImpl(preferences),
  );

  //usecase
  serviceLocator.registerFactory(() => LoginUseCase(serviceLocator()));
  serviceLocator.registerFactory(
    () => LogoutUseCase(serviceLocator(), serviceLocator()),
  );
  //batch
  serviceLocator.registerFactory(() => FetchBatchDataUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => CreateBatchUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => DeleteBatchUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => UpdateBatchUsecase(serviceLocator()));
  //department
  serviceLocator.registerFactory(
    () => FetchDepartmentDataUsecase(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => CreateDepartmentUsecase(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => DeleteDepartmentUsecase(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => UpdateDepartmentUsecase(serviceLocator()),
  );
  //major
  serviceLocator.registerFactory(() => FetchMajorDataUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => CreateMajorUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => DeleteMajorUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => UpdateMajorUsecase(serviceLocator()));
  //class
  serviceLocator.registerFactory(() => FetchClassDataUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => CreateClassUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => DeleteClassUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => UpdateClassUsecase(serviceLocator()));
  //subject
  serviceLocator.registerFactory(
    () => FetchSubjectDataUsecase(serviceLocator()),
  );
  serviceLocator.registerFactory(() => CreateSubjectUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => UpdateSubjectUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => DeleteSubjectUsecase(serviceLocator()));
  //student
  serviceLocator.registerFactory(
    () => FetchStudentDataUsecase(serviceLocator()),
  );
  serviceLocator.registerFactory(() => CreateStudentUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => UpdateStudentUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => DeleteStudentUsecase(serviceLocator()));
  serviceLocator.registerFactory(
    () => ImportFileListStudentsUsecase(serviceLocator()),
  );
  //teacher
  serviceLocator.registerFactory(
    () => FetchTeacherDataUsecase(serviceLocator()),
  );
  serviceLocator.registerFactory(() => CreateTeacherUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => DeleteTeacherUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => UpdateTeacherUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => MarkAttendanceStudentUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => UpdateStudentGradeUsecase(serviceLocator()));
  //subject offers
  serviceLocator.registerFactory(
    () => FetchSubjectOffersDataUseCase(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => CreateSubjectOfferUseCase(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => UpdateSubjectOfferUseCase(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => DeleteSubjectOfferUseCase(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => FetchScheduleSubjectOfferUsecase(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => FetchTeacherSubjectOffersUseCase(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => FetchSubjectOfferStudentsUseCase(serviceLocator()),
  );
  //semester
  serviceLocator.registerFactory(
    () => FetchSemesterDataUsecase(serviceLocator()),
  );
  serviceLocator.registerFactory(() => CreateSemesterUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => UpdateSemesterUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => DeleteSemesterUsecase(serviceLocator()));
  //room
  serviceLocator.registerFactory(() => FetchRoomDataUsecase(serviceLocator()));
  //schedule
  serviceLocator.registerFactory(
    () => CreateScheduleSingleDayUsecase(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => CreateScheduleMultipleDaysUsecase(serviceLocator()),
  );
  serviceLocator.registerFactory(() => DeleteScheduleUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => UpdateScheduleUsecase(serviceLocator()));
  serviceLocator.registerFactory(
    () => GetAvailablePeriodsUsecase(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => FetchScheduleDataUsecase(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => FetchScheduleQrCodeUsecase(serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => FetchStudentScheduleDataUsecase(serviceLocator()),
  );
  //profile
  serviceLocator.registerFactory(() => FetchProfileUsecase(serviceLocator()));
  serviceLocator.registerFactory(() => ChangePasswordUsecase(serviceLocator()));
  //Bloc
  serviceLocator.registerSingleton<LoginBloc>(LoginBloc(serviceLocator()));
  serviceLocator.registerSingleton<HomeBloc>(
    HomeBloc(serviceLocator(), serviceLocator(), serviceLocator()),
  );
  serviceLocator.registerSingleton<HomeBlocTeacher>(
    HomeBlocTeacher(serviceLocator(), serviceLocator(), serviceLocator()),
  );
}

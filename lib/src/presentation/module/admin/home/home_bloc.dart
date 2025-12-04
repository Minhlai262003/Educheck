import 'package:educheck_web/src/domain/entities/page_item_entity.dart';
import 'package:educheck_web/src/domain/manager/key_word_search_management.dart';
import 'package:educheck_web/src/domain/usecases/login/logout_usecase.dart';
import 'package:educheck_web/src/presentation/services/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

class HomeBloc {
  final LogoutUseCase _logoutUseCase;
  final NavigationService _navigationService;
  final KeyWordSearchManagement _keyWordSearchManagement;
  HomeBloc(
    this._logoutUseCase,
    this._navigationService,
    this._keyWordSearchManagement,
  );

  final _statusSideBarBehaviorSubject = BehaviorSubject<bool>.seeded(false);
  Stream<bool> get statusSideBarStream => _statusSideBarBehaviorSubject.stream;
  final _pageIndexBehaviorSubject = BehaviorSubject<int>.seeded(0);
  Stream<int> get pageIndexStream => _pageIndexBehaviorSubject.stream;

  final _notificationBehaviorSubject = BehaviorSubject<String?>();
  Stream<String?> get notificationStream => _notificationBehaviorSubject.stream;

  //list page
  final List<PageItemEntity> pageItemEntitys = [
    PageItemEntity(title: 'Introduction', icon: Icons.dashboard),
    PageItemEntity(title: 'Batches management', icon: Icons.group),
    PageItemEntity(title: 'Departments management', icon: Icons.apartment),
    PageItemEntity(title: 'Majors management', icon: Icons.school),
    PageItemEntity(title: 'Teachers management', icon: Icons.person),
    PageItemEntity(title: 'Students management', icon: Icons.people),
    PageItemEntity(title: 'Classes management', icon: Icons.home),
    PageItemEntity(title: 'Subjects management', icon: Icons.book),
    PageItemEntity(title: 'Subject offers management', icon: Icons.schedule),
    PageItemEntity(title: 'Semesters management', icon: Icons.calendar_month),
  ];
  final _listPageBehaviorSubject = BehaviorSubject<List<PageItemEntity>>.seeded(
    [],
  );
  Stream<List<PageItemEntity>> get listPageStream =>
      _listPageBehaviorSubject.stream;
  //Navigation page index
  void navigateToPage(int index) {
    if (index >= 0 && index < pageItemEntitys.length) {
      _pageIndexBehaviorSubject.add(index);
    }
  }

  initHomeBloc() {
    _listPageBehaviorSubject.add(pageItemEntitys);
  }

  void updatePageIndex(int pageIndex) {
    _pageIndexBehaviorSubject.add(pageIndex);
  }

  void navigateToProfilePage() {
    _pageIndexBehaviorSubject.add(10);
  }

  void changeStatusSideBar() {
    final current = _statusSideBarBehaviorSubject.value;
    _statusSideBarBehaviorSubject.add(!current);
    print(current);
  }

  Future<void> logout() async {
    final result = await _logoutUseCase.execute();

    if (result.success == true) {
      // Navigate to login page on successful logout
      await _navigationService.navigateToLoginPage();
    } else {
      // Show error notification if logout fails
      _notificationBehaviorSubject.add(result.message);
    }
  }

  void cleanNotificationStream() {
    _notificationBehaviorSubject.add(null);
  }

  Future<void> cleanKeyWord() async {
    await _keyWordSearchManagement.cleanKeyWord();
  }

  void dispose() async {
    await cleanKeyWord();
  }
}

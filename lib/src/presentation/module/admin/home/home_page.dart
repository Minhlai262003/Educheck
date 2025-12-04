// ignore_for_file: unused_element_parameter

import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/ui_helpers/dialog_helper.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/app_bar_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/home/home_bloc.dart';
import 'package:educheck_web/src/presentation/module/admin/base_widget/side_bar_widget.dart';
import 'package:educheck_web/src/presentation/module/admin/batch_management/batch_management_page.dart';
import 'package:educheck_web/src/presentation/module/admin/dashboard/dashboard_page.dart';
import 'package:educheck_web/src/presentation/module/admin/major_management/major_management_page.dart';
import 'package:educheck_web/src/presentation/module/admin/class_management/class_management_page.dart';
import 'package:educheck_web/src/presentation/module/admin/student_management/student_management_page.dart';
import 'package:educheck_web/src/presentation/module/admin/subject_management/subject_management_page.dart';
import 'package:educheck_web/src/presentation/module/admin/teacher_management/teacher_management_page.dart';
import 'package:educheck_web/src/presentation/module/admin/department_management/department_management_page.dart';
import 'package:educheck_web/src/presentation/module/admin/semester_management/semester_management_page.dart';
import 'package:educheck_web/src/presentation/module/admin/subject_offers_management/subject_offers_management_page.dart';
import 'package:educheck_web/src/presentation/module/admin/profile/profile_page.dart';
import 'package:educheck_web/src/setup_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeBloc bloc = serviceLocator<HomeBloc>();
  @override
  void initState() {
    super.initState();
    bloc.initHomeBloc();
  }

  @override
  void dispose() {
    super.dispose();
    bloc.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBarWidget(bloc: bloc),
      body: Row(
        children: [
          SideBarWidget(bloc: bloc),
          StreamBuilder<int>(
            stream: bloc.pageIndexStream,
            builder: (context, snapshot) {
              final pageIndex = snapshot.data;
              if (snapshot.connectionState == ConnectionState.active) {
                return Expanded(child: _buildPage(pageIndex ?? 0));
              }
              return SizedBox.shrink();
            },
          ),
          StreamBuilder<String?>(
            stream: bloc.notificationStream,
            builder: (context, snapshot) {
              if (snapshot.hasData &&
                  snapshot.data != null &&
                  snapshot.data!.isNotEmpty) {
                SchedulerBinding.instance.addPostFrameCallback((_) {
                  DialogHelper.showNotification(snapshot.data);
                  bloc.cleanNotificationStream();
                });
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPage(int index) {
    switch (index) {
      case 0:
        return DashboardPage();
      case 1:
        return BatchManagementPage();
      case 2:
        return DepartmentManagementPage();
      case 3:
        return MajorManagementPage();
      case 4:
        return TeacherManagementPage();
      case 5:
        return StudentManagementPage();
      case 6:
        return ClassManagementPage();
      case 7:
        return SubjectManagementPage();
      case 8:
        return SubjectOffersManagementPage();
      case 9:
        return SemesterManagementPage();
      case 10:
        return ProfilePage();
      default:
        return DashboardPage(); // fallback
    }
  }
}

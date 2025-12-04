import 'package:educheck_web/src/core/ui_helpers/dialog_helper.dart';
import 'package:educheck_web/src/presentation/module/teacher/base_widget/app_bar_widget.dart';
import 'package:educheck_web/src/presentation/module/teacher/generate_qr_code/generate_qr_code_page.dart';
import 'package:educheck_web/src/presentation/module/teacher/home/home_bloc.dart';
import 'package:educheck_web/src/presentation/module/teacher/base_widget/side_bar_widget.dart';
import 'package:educheck_web/src/presentation/module/teacher/dashboard/dashboard_page.dart';
import 'package:educheck_web/src/presentation/module/teacher/roll_call/roll_call_page.dart';
import 'package:educheck_web/src/presentation/module/teacher/schedule/schedule_page.dart';
import 'package:educheck_web/src/presentation/module/teacher/schedule_detail/schedule_detail_page.dart';
import 'package:educheck_web/src/presentation/module/teacher/profile/profile_page.dart';
import 'package:educheck_web/src/presentation/module/teacher/subject_offer/subject_offer_page.dart';
import 'package:educheck_web/src/setup_locator.dart';
import 'package:flutter/material.dart';
import 'package:educheck_web/src/presentation/services/navigation_service.dart';
import 'package:flutter/scheduler.dart';

class HomePageTeacher extends StatefulWidget {
  const HomePageTeacher({super.key});

  @override
  State<HomePageTeacher> createState() => _HomePageTeacherState();
}

class _HomePageTeacherState extends State<HomePageTeacher> {
  final HomeBlocTeacher bloc = serviceLocator<HomeBlocTeacher>();
  @override
  void initState() {
    super.initState();
    bloc.initHomeBloc();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyan[50],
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
              if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                SchedulerBinding.instance.addPostFrameCallback((_) {
                  final navigator =
                      serviceLocator<NavigationService>().navigatorKey;
                  if (navigator.currentContext == null ||
                      ModalRoute.of(navigator.currentContext!)?.settings.name ==
                          '/login_page') {
                    bloc.cleanNotificationStream();
                    return;
                  }
                  if (Navigator.of(
                    navigator.currentContext!,
                    rootNavigator: true,
                  ).canPop()) {
                    Navigator.of(
                      navigator.currentContext!,
                      rootNavigator: true,
                    ).pop();
                  }
                  DialogHelper.showNotification(snapshot.data);
                  bloc.cleanNotificationStream();
                });
              }
              return const SizedBox.shrink(); // Không render gì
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
        return SchedulePage(bloc: bloc);
      case 2:
        return SubjectOfferPage(homeBloc: bloc);
      case 3:
        return ScheduleDetailPage(homeBloc: bloc);
      case 4:
        return GenerateQrCodePage(homeBloc: bloc);
      case 5:
        return RollCallPage(homeBloc: bloc);
      case 6:
        return ProfilePage();
      default:
        return DashboardPage(); // fallback
    }
  }
}

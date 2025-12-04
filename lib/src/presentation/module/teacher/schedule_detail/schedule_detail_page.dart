import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/schedule_entity.dart';
import 'package:educheck_web/src/presentation/module/teacher/base_widget/waiting_data_widget.dart';
import 'package:educheck_web/src/presentation/module/teacher/generate_qr_code/generate_qr_code_page.dart';
import 'package:educheck_web/src/presentation/module/teacher/home/home_bloc.dart';
import 'package:educheck_web/src/presentation/module/teacher/roll_call/roll_call_page.dart';
import 'package:educheck_web/src/presentation/services/responsive_utils.dart';
import 'package:flutter/material.dart';

class ScheduleDetailPage extends StatelessWidget {
  final HomeBlocTeacher homeBloc;

  const ScheduleDetailPage({super.key, required this.homeBloc});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.cyan[50],
      body: StreamBuilder<ScheduleEntity?>(
        stream: homeBloc.currentScheduleStream,
        builder: (context, snapshot) {
          final schedule = snapshot.data;
          return Padding(
            padding: const EdgeInsets.fromLTRB(0, 15, 15, 15),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final sizeWidth = constraints.maxWidth;
                final nameTitle = "Schedule Detail";
                return Column(
                  children: [
                    _titleWidget(sizeWidth, nameTitle),
                    Expanded(
                      child:
                          schedule != null
                              ? Card(
                                color: Colors.white,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 16,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      /// Subject name
                                      Text(
                                        schedule.subject.name ?? "No Subject",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize:
                                              ResponsiveUtils.getResponsiveFontSize(
                                                screenWidth,
                                                20,
                                                18,
                                              ),
                                          color: Colors.indigo,
                                        ),
                                      ),

                                      const SizedBox(height: 16),
                                      const Divider(),

                                      /// Detail rows
                                      _buildInfoTile(
                                        icon: Icons.access_time,
                                        title: 'Time',
                                        subtitle:
                                            '${DateFormatter.formatTime(schedule.startTime)} - ${DateFormatter.formatTime(schedule.endTime)}',
                                      ),
                                      _buildInfoTile(
                                        icon: Icons.location_on,
                                        title: 'Room',
                                        subtitle:
                                            schedule.room.name ?? "No room",
                                      ),
                                      _buildInfoTile(
                                        icon: Icons.person,
                                        title: 'Teacher',
                                        subtitle:
                                            schedule.teacher.fullName ??
                                            "Unknown",
                                      ),

                                      const Spacer(),
                                      Wrap(
                                        spacing: 16,
                                        runSpacing: 10,
                                        children: [
                                          ElevatedButton.icon(
                                            onPressed: () {
                                              // homeBloc.navigateToGeneratePage();
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder:
                                                      (context) =>
                                                          GenerateQrCodePage(
                                                            homeBloc: homeBloc,
                                                          ),
                                                ),
                                              );
                                            },
                                            icon: const Icon(
                                              Icons.qr_code,
                                              color: Colors.black,
                                            ),
                                            label: const Text(
                                              'Generate QR',
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  Colors.green[600],
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 24,
                                                    vertical: 12,
                                                  ),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                            ),
                                          ),
                                          ElevatedButton.icon(
                                            onPressed: () {
                                              // homeBloc.navigateToRollCallPage();
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder:
                                                      (context) => RollCallPage(
                                                        homeBloc: homeBloc,
                                                      ),
                                                ),
                                              );
                                            },
                                            icon: const Icon(
                                              Icons.how_to_reg,
                                              color: Colors.black,
                                            ),
                                            label: const Text(
                                              'Roll Call',
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.blue[600],
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 24,
                                                    vertical: 12,
                                                  ),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              : WaitingDataWidget(),
                    ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }

  Card _titleWidget(double sizeWidth, String nameTitle) {
    return Card(
      color: Colors.white,
      child: Container(
        margin: EdgeInsets.all(10),
        width: sizeWidth,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton.icon(
              onPressed: () {
                homeBloc.navigateToSchedulePage();
              },
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.red),
              label: const Text(
                'Back',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
              ),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
            ),

            /// Title ở giữa
            Expanded(
              child: Center(child: Text(nameTitle, style: AppTextStyles.title)),
            ),
            const SizedBox(width: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
      leading: Icon(icon, color: Colors.blueGrey),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.black54)),
    );
  }
}

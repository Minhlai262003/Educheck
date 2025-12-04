import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/schedule_entity.dart';
import 'package:educheck_web/src/presentation/module/teacher/home/home_bloc.dart';
import 'package:educheck_web/src/presentation/services/responsive_utils.dart';
import 'package:flutter/material.dart';

class ScheduleCell extends StatelessWidget {
  final ScheduleEntity schedule;
  final HomeBlocTeacher homeBloc;
  const ScheduleCell({
    super.key,
    required this.schedule,
    required this.homeBloc,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final regularStyle = TextStyle(
      fontSize: ResponsiveUtils.getResponsiveFontSize(screenWidth, 13, 11),
      color: Colors.grey[800],
    );

    final boldStyle = TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: ResponsiveUtils.getResponsiveFontSize(screenWidth, 13, 11),
      color: Colors.black,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableHeight = constraints.maxHeight;
        return Container(
          color: Colors.white,
          padding: const EdgeInsets.all(8.0),
          child: Stack(
            children: [
              SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Subject title
                    TextButton(
                      onPressed:
                          () => homeBloc.navigateToScheduleDetail(schedule),
                      child: Text(
                        schedule.subject.name ?? "No Subject",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: ResponsiveUtils.getResponsiveFontSize(
                            screenWidth,
                            15,
                            13,
                          ),
                          color: Colors.blueAccent,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    _buildRowInfo(
                      Icons.access_time,
                      'Time',
                      '${DateFormatter.formatTime(schedule.startTime)} - ${DateFormatter.formatTime(schedule.endTime)}',
                      regularStyle,
                      boldStyle,
                    ),
                    const SizedBox(height: 10),
                    _buildRowInfo(
                      Icons.location_on,
                      'Room',
                      schedule.room.name ?? "",
                      regularStyle,
                      boldStyle,
                    ),
                  ],
                ),
              ),

              // Scroll indicator
              if (availableHeight < 120)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 14,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.white.withOpacity(0.7),
                        ],
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      size: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRowInfo(
    IconData icon,
    String label,
    String value,
    TextStyle labelStyle,
    TextStyle valueStyle,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.blueGrey),
          const SizedBox(width: 20),
          Text('$label: ', style: labelStyle),
          Expanded(
            child: Text(
              value,
              style: valueStyle,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

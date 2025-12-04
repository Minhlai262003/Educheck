import 'package:educheck_web/src/core/ui_helpers/dialog_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class NotificationListenerWidget extends StatelessWidget {
  final Stream<String?> notificationStream;
  final VoidCallback onNotificationShown;

  const NotificationListenerWidget({
    super.key,
    required this.notificationStream,
    required this.onNotificationShown,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String?>(
      stream: notificationStream,
      builder: (context, snapshot) {
        if (snapshot.hasData && snapshot.data!.isNotEmpty) {
          SchedulerBinding.instance.addPostFrameCallback((_) {
            DialogHelper.showNotification(snapshot.data);
            onNotificationShown();
          });
        }
        return const SizedBox.shrink(); // Không hiển thị gì
      },
    );
  }
}

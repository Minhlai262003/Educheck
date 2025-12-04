import 'dart:async';

import 'package:educheck_web/src/core/theme/app_colors.dart';
import 'package:educheck_web/src/core/theme/app_text_style.dart';
import 'package:educheck_web/src/core/utils/date_formatter.dart';
import 'package:educheck_web/src/domain/entities/base_entity.dart';
import 'package:educheck_web/src/domain/entities/schedule_entity.dart';
import 'package:educheck_web/src/presentation/module/teacher/generate_qr_code/generate_qr_code_bloc.dart';
import 'package:educheck_web/src/presentation/module/teacher/home/home_bloc.dart';
import 'package:educheck_web/src/setup_locator.dart';
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class GenerateQrCodePage extends StatefulWidget {
  final HomeBlocTeacher homeBloc;
  const GenerateQrCodePage({super.key, required this.homeBloc});

  @override
  State<GenerateQrCodePage> createState() => _GenerateQrCodePageState();
}

class _GenerateQrCodePageState extends State<GenerateQrCodePage> {
  late GenerateQrCodeBloc generateQrCodeBloc;
  int? _currentScheduleId;
  late StreamSubscription<ScheduleEntity?> _subscription;
  Timer? _timer;
  int remainingSeconds = 10;
  @override
  void initState() {
    super.initState();
    generateQrCodeBloc = GenerateQrCodeBloc(serviceLocator());
    _subscription = widget.homeBloc.currentScheduleStream.listen((schedule) {
      if (schedule != null && schedule.id != _currentScheduleId) {
        _currentScheduleId = schedule.id;
        _startAutoFetch(_currentScheduleId!);
        print('hehe $_currentScheduleId');
      }
    });
  }

  void _startAutoFetch(int id) {
    _timer?.cancel();
    remainingSeconds = 10;
    generateQrCodeBloc.generateQrCode(id);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        remainingSeconds--;
      });

      if (remainingSeconds == 0) {
        generateQrCodeBloc.generateQrCode(id);
        setState(() {
          remainingSeconds = 10;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _subscription.cancel();
    generateQrCodeBloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyan[50],
      body: StreamBuilder<ScheduleEntity?>(
        stream: widget.homeBloc.currentScheduleStream,
        builder: (context, snapshot) {
          final schedule = snapshot.data;
          return Padding(
            padding: const EdgeInsets.fromLTRB(0, 15, 15, 15),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final sizeWidth = constraints.maxWidth;
                final sizeHeight = constraints.maxHeight;
                final nameTitle =
                    '${schedule?.subject.name ?? "No Subject"} ${DateFormatter.formatStringDateTimeVN(schedule?.date ?? DateTime.now().toString())}';
                return Column(
                  children: [
                    _titleWidget(sizeWidth, schedule, nameTitle),
                    Expanded(
                      child: Card(
                        color: Colors.white,
                        child: Container(
                          width: sizeWidth,
                          height: sizeHeight,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 16,
                          ),
                          child: Stack(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  '$remainingSeconds',
                                  style: const TextStyle(
                                    fontSize: 50,
                                    color: AppColors.accent,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              Center(
                                child: StreamBuilder<BaseEntity<String>>(
                                  stream: generateQrCodeBloc.qrCodeStream,
                                  builder: (context, snapshot) {
                                    if (snapshot.hasError) {
                                      return Text(
                                        'Error: ${snapshot.error}',
                                        style: const TextStyle(
                                          color: Colors.red,
                                        ),
                                      );
                                    }
                                    if (!snapshot.hasData) {
                                      return const SizedBox.shrink();
                                    }
                                    return QrImageView(
                                      data: snapshot.data!.data!,
                                      version: QrVersions.auto,
                                      size: 500.0,
                                      gapless: false,
                                      embeddedImageStyle: QrEmbeddedImageStyle(
                                        size: const Size(50, 50),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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

  Card _titleWidget(
    double sizeWidth,
    ScheduleEntity? schedule,
    String nameTitle,
  ) {
    return Card(
      color: Colors.white,
      child: Container(
        margin: EdgeInsets.all(10),
        width: sizeWidth,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// Back button
            TextButton.icon(
              onPressed: () {
                Navigator.pop(context);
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

            /// Placeholder bên phải để cân đối
            const SizedBox(width: 100), // Độ rộng gần bằng với nút Back
          ],
        ),
      ),
    );
  }
}

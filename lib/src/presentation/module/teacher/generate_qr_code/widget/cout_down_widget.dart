import 'dart:async';
import 'package:flutter/material.dart';

class CountdownWidget extends StatefulWidget {
  final int seconds;

  const CountdownWidget({super.key, required this.seconds});

  @override
  State<CountdownWidget> createState() => _CountdownWidgetState();
}

class _CountdownWidgetState extends State<CountdownWidget> {
  late int remainingSeconds;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    remainingSeconds = widget.seconds;
    startTimer();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (remainingSeconds == 0) {
        t.cancel();
        setState(() {
          remainingSeconds--;
        });
      } else {
        remainingSeconds = widget.seconds - t.tick;
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '$remainingSeconds',
      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }
}

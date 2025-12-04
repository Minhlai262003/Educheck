import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class WaitingDataWidget extends StatelessWidget {
  const WaitingDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: Container(
        height: 40,
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: Text('Loading...'),
      ),
    );
  }
}

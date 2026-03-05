import 'package:flutter/material.dart';

class LoadingBar extends StatelessWidget {
  final double progress;
  const LoadingBar({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return progress < 1
        ? LinearProgressIndicator(value: progress)
        : const SizedBox();
  }
}

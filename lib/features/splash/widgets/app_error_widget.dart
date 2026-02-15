import 'package:flutter/material.dart';
import '../../../constants/app_icons.dart';

class AppErrorWidget extends StatelessWidget {
  final String errorText;
  final Function retryFunction;

  const AppErrorWidget({
    super.key,
    required this.errorText,
    required this.retryFunction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
           Icon(
            AppIcons.errorIcon,
            size: 50,
            color: Colors.red,
          ),
          const SizedBox(height: 20),
          Text('Error: $errorText',
              style: const TextStyle(color: Colors.red, fontSize: 16)),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              retryFunction();
            },
            child: const Text(
              'Retry',
              style: TextStyle(color: Colors.white),
            ),
          )
        ],
      ),
    );
  }
}

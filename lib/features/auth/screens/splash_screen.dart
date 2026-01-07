import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.shopping_bag, size: 64, color: Color(0xFF2C5EFF)),
            SizedBox(height: 12),
            Text(
              AppConstants.appName,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Loading your dashboard...'),
          ],
        ),
      ),
    );
  }
}

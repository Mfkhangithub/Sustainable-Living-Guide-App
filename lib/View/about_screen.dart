/* ===================================================================
   FILE: lib/views/about_screen.dart
=================================================================== */

import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  static const routeName = '/about';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('About Us')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Text(
          'Sustainable Living Guide is an educational app to help users adopt eco-friendly practices.\n\nWe provide trackers, challenges, product recommendations, and community support to help users reduce their environmental impact.',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}

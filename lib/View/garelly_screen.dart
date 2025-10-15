/* ===================================================================
   FILE: lib/views/gallery_screen.dart
=================================================================== */

import 'package:flutter/material.dart';

class GalleryScreen extends StatelessWidget {
  static const routeName = '/gallery';
  final List<String> images = List.generate(
    6,
    (i) => 'assets/images/placeholder.png',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Image Gallery')),
      body: GridView.builder(
        padding: const EdgeInsets.all(12.0),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: images.length,
        itemBuilder: (ctx, i) => GestureDetector(
          onTap: () {},
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Icon(Icons.image, size: 48, color: Colors.grey),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* ===================================================================
   FILE: lib/views/eco_travel_screen.dart
=================================================================== */

import 'package:flutter/material.dart';

class EcoTravelScreen extends StatelessWidget {
  static const routeName = '/eco-travel';
  final List<Map<String, String>> travelSuggestions = [
    {
      'title': 'Public Transport',
      'desc': 'Use buses and trains wherever possible.',
    },
    {'title': 'Carpooling', 'desc': 'Share rides to reduce emissions.'},
    {
      'title': 'Eco Hotels',
      'desc': 'Choose hotels with sustainability practices.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Eco Travel Suggestions')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12.0),
        itemCount: travelSuggestions.length,
        itemBuilder: (ctx, i) {
          final t = travelSuggestions[i];
          return Card(
            child: ListTile(
              title: Text(t['title']!),
              subtitle: Text(t['desc']!),
            ),
          );
        },
      ),
    );
  }
}

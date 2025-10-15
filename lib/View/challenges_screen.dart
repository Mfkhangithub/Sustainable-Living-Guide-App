/* ===================================================================
   FILE: lib/views/challenges_screen.dart
=================================================================== */

import 'package:flutter/material.dart';

class ChallengesScreen extends StatelessWidget {
  static const routeName = '/challenges';
  final List<Map<String, String>> challenges = [
    {
      'title': 'Plastic-Free Week',
      'desc': 'Avoid single-use plastics for 7 days.',
    },
    {
      'title': 'Meatless Monday',
      'desc': 'Have a plant-based day every Monday.',
    },
    {'title': 'Energy Saver Month', 'desc': 'Reduce energy usage at home.'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Challenges')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12.0),
        itemCount: challenges.length,
        itemBuilder: (ctx, i) {
          final c = challenges[i];
          return Card(
            child: ListTile(
              title: Text(c['title']!),
              subtitle: Text(c['desc']!),
              trailing: ElevatedButton(
                child: Text('Join'),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Joined "${c['title']}" challenge')),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

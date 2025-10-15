/* ===================================================================
   FILE: lib/views/energy_tips_screen.dart
=================================================================== */

import 'package:flutter/material.dart';

class EnergyTipsScreen extends StatelessWidget {
  static const routeName = '/energy-tips';
  final List<String> tips = [
    'Turn off lights when not in use.',
    'Use LED bulbs and energy-efficient appliances.',
    'Unplug chargers when not in use.',
    'Consider solar panels if feasible.',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Energy Conservation Tips')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12.0),
        itemCount: tips.length,
        itemBuilder: (ctx, i) => Card(child: ListTile(title: Text(tips[i]))),
      ),
    );
  }
}

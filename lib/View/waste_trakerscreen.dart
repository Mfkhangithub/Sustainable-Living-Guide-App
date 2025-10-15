/* ===================================================================
   FILE: lib/views/waste_tracker_screen.dart
=================================================================== */

import 'package:eproject/ViewModels/dashboard_viewm.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WasteTrackerScreen extends StatefulWidget {
  static const routeName = '/waste-tracker';

  @override
  _WasteTrackerScreenState createState() => _WasteTrackerScreenState();
}

class _WasteTrackerScreenState extends State<WasteTrackerScreen> {
  final _kgCtl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final dash = Provider.of<DashboardViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Waste Reduction Tracker')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _kgCtl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Waste reduced (kg) today',
              ),
            ),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                final kg = int.tryParse(_kgCtl.text) ?? 0;
                dash.incrementWaste(kg);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Recorded $kg kg waste reduction')),
                );
                _kgCtl.clear();
              },
              child: Text('Record'),
            ),
            SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text('Total waste reduced: ${dash.wasteSavedKg} kg'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

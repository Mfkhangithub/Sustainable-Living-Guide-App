/* ===================================================================
   FILE: lib/views/carbon_tracker_screen.dart
=================================================================== */

import 'package:eproject/ViewModels/dashboard_viewm.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CarbonTrackerScreen extends StatefulWidget {
  static const routeName = '/carbon-tracker';

  @override
  _CarbonTrackerScreenState createState() => _CarbonTrackerScreenState();
}

class _CarbonTrackerScreenState extends State<CarbonTrackerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _milesCtl = TextEditingController();
  final _energyCtl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final dash = Provider.of<DashboardViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Carbon Footprint Tracker')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _milesCtl,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Miles traveled by car (per day)',
                    ),
                    validator: (v) =>
                        v != null && v.isNotEmpty ? null : 'Enter miles',
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    controller: _energyCtl,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Electricity used (kWh per day)',
                    ),
                    validator: (v) =>
                        v != null && v.isNotEmpty ? null : 'Enter kWh',
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final miles = double.tryParse(_milesCtl.text) ?? 0.0;
                        final kwh = double.tryParse(_energyCtl.text) ?? 0.0;
                        final score =
                            (miles * 0.411) + (kwh * 0.92); // simplified
                        dash.updateCarbon(score);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Carbon score updated')),
                        );
                      }
                    },
                    child: Text('Calculate'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Today\'s Carbon Score: ${dash.carbonScore.toStringAsFixed(2)} kg CO2e',
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Tips: Reduce car mileage, use energy-efficient appliances, switch to public transport.',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

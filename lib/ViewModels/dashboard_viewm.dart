/* ===================================================================
   FILE: lib/viewmodels/dashboard_viewmodel.dart
=================================================================== */

import 'package:flutter/material.dart';

class DashboardViewModel extends ChangeNotifier {
  double carbonScore = 0.0;
  int wasteSavedKg = 0;

  void updateCarbon(double value) {
    carbonScore = value;
    notifyListeners();
  }

  void incrementWaste(int kg) {
    wasteSavedKg += kg;
    notifyListeners();
  }
}

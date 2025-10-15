/* ===================================================================
   FILE: lib/views/home_screen.dart
=================================================================== */

import 'package:eproject/View/carbontrakerscreen.dart';
import 'package:eproject/View/eco_pscreen.dart';
import 'package:eproject/View/eco_travelscree.dart';
import 'package:eproject/View/energy_tipssreec.dart';
import 'package:eproject/View/garelly_screen.dart';
import 'package:eproject/View/recipe_screen.dart';
import 'package:eproject/View/waste_trakerscreen.dart';
import 'package:eproject/ViewModels/auth_viewm.dart';
import 'package:eproject/ViewModels/dashboard_viewm.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'challenges_screen.dart';
import 'forum_screen.dart';
import 'about_screen.dart';
import 'contact_screen.dart';

class HomeScreen extends StatelessWidget {
  static const routeName = '/home';

  Widget _menuTile(
    BuildContext context,
    IconData icon,
    String title,
    String route,
  ) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.green),
        title: Text(title),
        trailing: Icon(Icons.chevron_right),
        onTap: () => Navigator.of(context).pushNamed(route),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthViewModel>(context);
    final dash = Provider.of<DashboardViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              auth.logout();
              Navigator.of(context).pushReplacementNamed('/login');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome, ${auth.user?.name ?? 'Guest'}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Carbon Score: ${dash.carbonScore.toStringAsFixed(1)} kg CO2e',
                    ),
                    SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: (dash.carbonScore / 100).clamp(0.0, 1.0),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 12),
            _menuTile(
              context,
              Icons.thermostat,
              'Carbon Footprint Tracker',
              CarbonTrackerScreen.routeName,
            ),
            _menuTile(
              context,
              Icons.local_florist,
              'Eco-Friendly Products',
              EcoProductsScreen.routeName,
            ),
            _menuTile(
              context,
              Icons.emoji_events,
              'Challenges',
              ChallengesScreen.routeName,
            ),
            _menuTile(
              context,
              Icons.recycling,
              'Waste Reduction Tracker',
              WasteTrackerScreen.routeName,
            ),
            _menuTile(
              context,
              Icons.restaurant_menu,
              'Sustainable Recipes',
              RecipesScreen.routeName,
            ),
            _menuTile(
              context,
              Icons.bolt,
              'Energy Conservation Tips',
              EnergyTipsScreen.routeName,
            ),
            _menuTile(
              context,
              Icons.airplanemode_active,
              'Eco Travel Suggestions',
              EcoTravelScreen.routeName,
            ),
            _menuTile(
              context,
              Icons.forum,
              'Community Forum',
              ForumScreen.routeName,
            ),
            _menuTile(context, Icons.info, 'About Us', AboutScreen.routeName),
            _menuTile(
              context,
              Icons.photo_library,
              'Gallery',
              GalleryScreen.routeName,
            ),
            _menuTile(
              context,
              Icons.contact_mail,
              'Contact Us',
              ContactScreen.routeName,
            ),
          ],
        ),
      ),
    );
  }
}

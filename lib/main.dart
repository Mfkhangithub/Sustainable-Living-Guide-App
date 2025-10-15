import 'package:eproject/View/Loginscreen.dart';
import 'package:eproject/View/Splashscreen.dart';
import 'package:eproject/View/about_screen.dart';
import 'package:eproject/View/carbontrakerscreen.dart';
import 'package:eproject/View/challenges_screen.dart';
import 'package:eproject/View/contact_screen.dart';
import 'package:eproject/View/eco_pscreen.dart';
import 'package:eproject/View/eco_travelscree.dart';
import 'package:eproject/View/energy_tipssreec.dart';
import 'package:eproject/View/forum_screen.dart';
import 'package:eproject/View/garelly_screen.dart';
import 'package:eproject/View/homescreen.dart';
import 'package:eproject/View/recipe_screen.dart';
import 'package:eproject/View/waste_trakerscreen.dart';
import 'package:eproject/ViewModels/auth_viewm.dart';
import 'package:eproject/ViewModels/dashboard_viewm.dart';
import 'package:eproject/ViewModels/product_viewm.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthViewModel()),
        ChangeNotifierProvider(create: (_) => DashboardViewModel()),
        ChangeNotifierProvider(create: (_) => ProductsViewModel()),
      ],
      child: MaterialApp(
        title: 'Sustainable Living Guide',
        theme: ThemeData(
          primarySwatch: Colors.green,
          scaffoldBackgroundColor: Color(0xFFF6F6F6),
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        initialRoute: SplashScreen.routeName,
        routes: {
          SplashScreen.routeName: (_) => SplashScreen(),
          LoginScreen.routeName: (_) => LoginScreen(),
          HomeScreen.routeName: (_) => HomeScreen(),
          CarbonTrackerScreen.routeName: (_) => CarbonTrackerScreen(),
          EcoProductsScreen.routeName: (_) => EcoProductsScreen(),
          ChallengesScreen.routeName: (_) => ChallengesScreen(),
          WasteTrackerScreen.routeName: (_) => WasteTrackerScreen(),
          RecipesScreen.routeName: (_) => RecipesScreen(),
          EnergyTipsScreen.routeName: (_) => EnergyTipsScreen(),
          EcoTravelScreen.routeName: (_) => EcoTravelScreen(),
          ForumScreen.routeName: (_) => ForumScreen(),
          AboutScreen.routeName: (_) => AboutScreen(),
          GalleryScreen.routeName: (_) => GalleryScreen(),
          ContactScreen.routeName: (_) => ContactScreen(),
        },
      ),
    );
  }
}

/* ===================================================================
   FILE: lib/views/recipes_screen.dart
=================================================================== */

import 'package:flutter/material.dart';

class RecipesScreen extends StatelessWidget {
  static const routeName = '/recipes';
  final List<Map<String, String>> recipes = [
    {
      'title': 'Veggie Stir Fry',
      'desc': 'Quick, local vegetables and minimal waste.',
    },
    {'title': 'Lentil Soup', 'desc': 'High protein and low carbon footprint.'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sustainable Recipes')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12.0),
        itemCount: recipes.length,
        itemBuilder: (ctx, i) {
          final r = recipes[i];
          return Card(
            child: ListTile(
              title: Text(r['title']!),
              subtitle: Text(r['desc']!),
              trailing: Icon(Icons.chevron_right),
            ),
          );
        },
      ),
    );
  }
}

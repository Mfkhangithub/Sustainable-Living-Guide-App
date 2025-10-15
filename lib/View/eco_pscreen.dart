/* ===================================================================
   FILE: lib/views/eco_products_screen.dart
=================================================================== */

import 'package:eproject/ViewModels/product_viewm.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EcoProductsScreen extends StatelessWidget {
  static const routeName = '/eco-products';

  @override
  Widget build(BuildContext context) {
    final productsVM = Provider.of<ProductsViewModel>(context);
    final items = productsVM.items;

    return Scaffold(
      appBar: AppBar(title: Text('Eco-Friendly Products')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12.0),
        itemCount: items.length,
        itemBuilder: (ctx, i) {
          final p = items[i];
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text(p.label[0])),
              title: Text(p.title),
              subtitle: Text(p.description),
              trailing: Text('\$${p.price.toStringAsFixed(2)}'),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text(p.title),
                    content: Text('${p.description}\n\nLabel: ${p.label}'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Close'),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

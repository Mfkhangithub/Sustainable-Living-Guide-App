/* ===================================================================
   FILE: lib/viewmodels/products_viewmodel.dart
=================================================================== */

import 'package:flutter/material.dart';

class Product {
  final String id;
  final String title;
  final String description;
  final double price;
  final String label;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.label,
  });
}

class ProductsViewModel extends ChangeNotifier {
  final List<Product> _items = [
    Product(
      id: 'p1',
      title: 'Reusable Bottle',
      description: 'Stainless steel bottle',
      price: 15.0,
      label: 'Eco',
    ),
    Product(
      id: 'p2',
      title: 'Organic Soap',
      description: 'Chemical-free soap',
      price: 5.0,
      label: 'Organic',
    ),
    Product(
      id: 'p3',
      title: 'Bamboo Toothbrush',
      description: 'Biodegradable',
      price: 3.5,
      label: 'Biodegradable',
    ),
  ];

  List<Product> get items => List.unmodifiable(_items);

  Product findById(String id) => _items.firstWhere((p) => p.id == id);
}

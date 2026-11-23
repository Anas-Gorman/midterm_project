import 'package:flutter/material.dart';

class Product {
  final String name;
  final double price;
  final String description;
  final IconData icon;
  final Color color;

  const Product({
    required this.name,
    required this.price,
    required this.description,
    required this.icon,
    required this.color,
  });
}

// Fake data, no server needed.
const List<Product> products = [
  Product(
    name: 'Headphones',
    price: 59.99,
    description: 'Wireless headphones with clear sound and 20 hours of battery.',
    icon: Icons.headphones,
    color: Colors.orange,
  ),
  Product(
    name: 'Smart Watch',
    price: 89.50,
    description: 'Track your steps, sleep and notifications on your wrist.',
    icon: Icons.watch,
    color: Colors.blue,
  ),
  Product(
    name: 'Camera',
    price: 249.00,
    description: 'A compact camera for sharp photos and full HD video.',
    icon: Icons.photo_camera,
    color: Colors.teal,
  ),
  Product(
    name: 'Backpack',
    price: 34.90,
    description: 'Strong, light and water resistant. Fits a 15 inch laptop.',
    icon: Icons.backpack,
    color: Colors.purple,
  ),
  Product(
    name: 'Sneakers',
    price: 74.00,
    description: 'Comfortable shoes for running and for every day.',
    icon: Icons.directions_run,
    color: Colors.red,
  ),
  Product(
    name: 'Speaker',
    price: 45.00,
    description: 'Small bluetooth speaker with deep bass.',
    icon: Icons.speaker,
    color: Colors.green,
  ),

];

import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final int? index;
  final String? name;

  const ProductCard({super.key, this.index,this.name});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      borderOnForeground: true,
      child: InkWell(
        onTap: () {
          // Product tap logic goes here
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Image.asset(
                  'assets/f${index! + 1}.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                'Product ${index! + 1}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('\$${(index! + 1) * 50}'),
            ],
          ),
        ),
      ),
    );
  }
}
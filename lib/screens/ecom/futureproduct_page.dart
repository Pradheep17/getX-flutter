import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

class FeaturedProductCard extends StatelessWidget {
  final int index;

  const FeaturedProductCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      borderOnForeground: true,
      child: InkWell(
        onTap: () {
          // Featured product tap logic goes here
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Image.asset(
                  'assets/c${index + 1}.jpg',
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 8.0),
              Text(
                'Featured Product ${index + 1}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('\$${(index + 1) * 100}'),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:getxflutter/screens/ecom/productcart_page.dart';

class CategoryCard extends StatelessWidget {
  final IconData icon;
  final String label;

  const CategoryCard({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      borderOnForeground: true,
      child: InkWell(
        onTap: () {
          // Category tap logic goes here
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // IconButton(icon: Widget.icon, onPressed: () {  },),
              const SizedBox(height: 8.0),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'category_page.dart';
import 'futureproduct_page.dart';
import 'productcart_page.dart';

class Ecommerce extends StatelessWidget {
  List<dynamic> Types=[];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F4F4),
      appBar: AppBar(
        title: const Text('E-commerce App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              // Open shopping cart logic goes here
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Category section
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Categories',
                style: TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 80.0,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    CategoryCard(icon: Icons.phone_android, label: 'America'),
                    CategoryCard(icon: Icons.laptop, label: 'India'),
                    CategoryCard(icon: Icons.watch, label: 'SouthAfrica'),
                    CategoryCard(icon: Icons.headset, label: 'Koriea'),
                    CategoryCard(icon: Icons.bike_scooter, label: 'Pakistan'),
                    CategoryCard(icon: Icons.minor_crash_outlined, label: 'USA'),
                    // Add more categories here...
                  ],
                ),
              ),
            ),

            // Featured products section
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Featured Products',
                style: TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 200.0,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return FeaturedProductCard(index: index);
                  },
                ),
              ),
            ),

            // Product grid section
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'All Products',
                style: TextStyle(
                  fontSize: 24.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                ),
                itemCount: 5,
                itemBuilder: (context, index) {
                  return ProductCard(index: index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

void phoneList(index,name){
 ProductCard(index: index,name: "a",); 
}
void watchList(){
  
}
void mobileList(){
  
}
void carList(){
  
}
void bikeList(){
  
}
void laptopList(){
  
}
void headsetList(){
  
}
}
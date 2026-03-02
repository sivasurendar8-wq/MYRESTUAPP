import 'package:flutter/material.dart';
import 'widgets/menu_card.dart';

// ✅ Menu Screen (secondary screen)
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> restaurantMenu = [
      {
        "title": "Chicken Noodles",
        "description": "Delicious chicken noodles with spices",
        "price": "110.00",
        "imageUrl":
        "https://images.unsplash.com/photo-1585032226651-759b368d7246?auto=format&fit=crop&w=800&q=80",
      },
      {
        "title": "Fried Rice",
        "description": "Tasty vegetable fried rice",
        "price": "90.00",
        "imageUrl":
        "https://images.unsplash.com/photo-1603133872878-684f208fb84b?auto=format&fit=crop&w=800&q=80",
      },
      {
        "title": "Spicy Chicken Wings",
        "description": "Hot and crispy wings",
        "price": "150.00",
        "imageUrl":
        "https://images.unsplash.com/photo-1562967916-eb82221dfb92?auto=format&fit=crop&w=800&q=80",
      },
      {
        "title": "Burger",
        "description": "Cheesy chicken burger",
        "price": "120.00",
        "imageUrl":
        "https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=800&q=80",
      },
      {
        "title": "Grilled Chicken",
        "description": "Spicy grilled chicken",
        "price": "300.00",
        "imageUrl":
        "https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=800&q=80",
      },
      {
        "title": "Chicken Briyani",
        "description": "Delicious chicken Briyani with chicken65",
        "price": "110.00",
        "imageUrl":
        "https://images.unsplash.com/photo-1627308595229-7830a5c91f9f?auto=format&fit=crop&w=800&q=80",
      },
      {
        "title": "Veg Noodles",
        "description": "Delicious Veg Noodles with spices",
        "price": "110.00",
        "imageUrl":
        "https://images.unsplash.com/photo-1612929633738-8fe44f7ec841?auto=format&fit=crop&w=800&q=80",
      },
    ];
    // final List<List<Color>> gradients = [
    //   [Colors.white, Colors.pinkAccent],
    //   [Colors.orange, Colors.yellow],
    //   [Colors.blue, Colors.green],
    //   [Colors.purple, Colors.red],
    //   [Colors.teal, Colors.cyan],
    //   [Colors.brown, Colors.amber],
    //   [Colors.indigo, Colors.lime],
    // ];
    return Scaffold(
      backgroundColor: Colors.black26,

      appBar: AppBar(
        leading: IconButton(icon:const Icon(Icons.arrow_back,color: Colors.white,),
          onPressed:() {
            Navigator.pop(context);
          },),
        backgroundColor: Colors.black,
        title: const Text(
          'Restaurant Menu',
          style: TextStyle(color: Colors.white60, fontWeight: FontWeight.bold, fontSize: 28),
        ),

      ),

      body: SizedBox(
        height: 200, // IMPORTANT: height kudu
        child: ListView.builder(
          scrollDirection: Axis.horizontal, // Horizontal scroll
          reverse: true, // Right → Left scroll
          itemCount: restaurantMenu.length,
          itemBuilder: (context, index) {
            final item = restaurantMenu[index];
            return SizedBox(
              width: 300, // card width fix pannanum
              child: MenuCard(
                title: item["title"]!,
                description: item["description"]!,
                price: item["price"]!,

                imageUrl: item["imageUrl"]!, gradientColors: [],


              ),
            );
          },
        ),
      ),
    );
  }
}
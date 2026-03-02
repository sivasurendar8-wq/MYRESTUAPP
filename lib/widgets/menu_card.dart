import 'package:flutter/material.dart';
import '../image_view_screen.dart';

class MenuCard extends StatefulWidget {
  final String title;
  final String description;
  final String price;
  final List<Color> gradientColors;
  final String imageUrl;
  const MenuCard({
    super.key,
    required this.title,
    required this.description,
    required this.price,
    required this.gradientColors,
    required this.imageUrl,
  });

  @override
  State<MenuCard> createState() => _MenuCardState();
}

class _MenuCardState extends State<MenuCard> {
  bool isFavorite = false;


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {                        //tap panna image pass pandran
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ImageViewScreen(
                imageUrl: widget.imageUrl,
              ),
            ),
          );
        },
        child:Container(
      height: 110,
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [
            Colors.pink,
            Colors.white,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10), //  thickness of border
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(
            children: [
              Positioned.fill(
                child: Hero(           //  Hero add pannura line
                  tag: widget.imageUrl, // Must be unique
                  child: Image.network(
                    widget.imageUrl,
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),

              // 🔥 Content
              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            widget.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            widget.description,
                            style: const TextStyle(color: Colors.white70),
                          ),
                          Text(
                            "₹${widget.price}",
                            style: const TextStyle(
                              color: Colors.yellow,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
        ),
    );
  }
}
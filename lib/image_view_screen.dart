import 'package:flutter/material.dart';

class ImageViewScreen extends StatelessWidget {
  final String imageUrl;

  const ImageViewScreen({
    super.key,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Hero(
        tag: imageUrl,  // same tag as MenuCard
        child: Container(
          width: double.infinity,
          height: double.infinity, // full screen
          color: Colors.black,      // background black
          child: Image.network(
            imageUrl,
            fit: BoxFit.contain,    // full screen, scale down if needed
          ),
        ),
      ),



    );
  }
}
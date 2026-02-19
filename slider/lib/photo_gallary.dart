import 'package:flutter/material.dart';

class PhotoGallary extends StatelessWidget {
  const PhotoGallary({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> images = [
    'assets/0001.jpg', 
    'assets/0002.jpg', 
    'assets/0003.jpg',
    'assets/0004.jpg',
    'assets/0005.jpg',
    'assets/0006.jpg',
    'assets/0007.jpg',
    'assets/0008.jpg',
    'assets/0009.jpg',
    'assets/0010.jpg',
    'assets/0011.jpg',
    'assets/0012.jpg',
    'assets/0013.jpg',
    'assets/0014.jpg',
    'assets/0015.jpg',
    'assets/0016.jpg',
    'assets/0017.jpg',
    'assets/0018.jpg',
    'assets/0019.jpg',
    'assets/0020.jpg',
    'assets/0021.jpg',
    'assets/0022.jpg',
    'assets/0023.jpg',
    'assets/0024.jpg',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Photo Gallery"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 3 images per row
            crossAxisSpacing: 8, // Space between columns
            mainAxisSpacing: 8, // Space between rows
          ),
          itemCount: images.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                // Show a full-screen view when tapped
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FullScreenImage(imagePath: images[index]),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: AssetImage(images[index]),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class FullScreenImage extends StatelessWidget {
  final String imagePath;
  const FullScreenImage({required this.imagePath, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Photo"),
      ),
      body: Center(
        child: Image.asset(imagePath),
      ),
    );
  }
}

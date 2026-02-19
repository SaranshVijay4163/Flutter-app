import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class SlideScreen extends StatelessWidget {
  final List<String> imagePaths = [
    'assets/banner.jpg',
    'assets/slider-01.jpg',
    'assets/map_right_pic.jpg',
    'assets/slider-02.jpg',
    'assets/slider-04.jpg',
    'assets/slider-07.jpg',
    'assets/slider-08.jpg',
  ];

  SlideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 200, // Adjust height as needed
        autoPlay: true,
        enlargeCenterPage: true,
        aspectRatio: 16 / 9,
        enableInfiniteScroll: true,
      ),
      items: imagePaths.map((path) {
        return Builder(
          builder: (BuildContext context) {
            return Image.asset(
              path,
              fit: BoxFit.cover,
              width: MediaQuery.of(context).size.width,
            );
          },
        );
      }).toList(),
    );
  }
}

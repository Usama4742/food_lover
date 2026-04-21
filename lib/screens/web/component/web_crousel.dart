import 'dart:math';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:food_lover/screens/web/responsive.dart';

class WebCarousel extends StatefulWidget {
  const WebCarousel({super.key});

  @override
  State<WebCarousel> createState() => _WebCarouselState();
}

class _WebCarouselState extends State<WebCarousel> {
  final List<Image> carouselImages = [
    Image.asset('assets/images/bannerImage1.jpeg'),
    Image.asset('assets/images/bannerImage2.jpeg'),
    Image.asset('assets/images/bannerImage3.jpeg'),
  ];
  @override
  Widget build(BuildContext context) {
    CarouselSliderController carouselButtonController =
        CarouselSliderController();
    final screenHeight = Responsive.screenHeight(context);
    return Stack(
      children: [
        SizedBox(
          width: Responsive.screenWidth(context) * 0.5,
          child: Container(
            child: CarouselSlider(
              carouselController: carouselButtonController,
              options: CarouselOptions(
                height: screenHeight * 0.5,
                // aspectRatio: 10,
                viewportFraction: 0.9,
                enlargeCenterPage: true,
                enableInfiniteScroll: true,
                initialPage: 1,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
                autoPlayAnimationDuration: Duration(milliseconds: 1500),
                autoPlayCurve: Curves.fastOutSlowIn,
                enlargeFactor: 0.3,
                scrollDirection: Axis.horizontal,
              ),
              items: carouselImages,
            ),
          ),
        ),
        Positioned(
          top: screenHeight * 0.2,
          left: 30,
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.rotationY(pi),
            child: IconButton.filled(
              onPressed: () {
                carouselButtonController.nextPage(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.linear,
                );
              },
              icon: Icon(
                Icons.arrow_forward_ios,
              ),
            ),
          ),
        ),
        Positioned(
          top: screenHeight * 0.2,
          left: Responsive.screenWidth(context) * 0.45,
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.rotationY(pi),
            child: IconButton.filled(
              onPressed: () {
                carouselButtonController.previousPage(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.linear,
                );
              },
              icon: Icon(Icons.arrow_back_ios_new),
            ),
          ),
        ),
      ],
    );
  }
}

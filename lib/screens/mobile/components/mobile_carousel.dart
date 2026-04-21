import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class MobileCarousel extends StatefulWidget {
  const MobileCarousel({super.key});

  @override
  State<MobileCarousel> createState() => _MobileCarouselState();
}

class _MobileCarouselState extends State<MobileCarousel> {
  final List<Image> carouselImages = [
    Image.asset('assets/images/bannerImage1.jpeg'),
    Image.asset('assets/images/bannerImage2.jpeg'),
    Image.asset('assets/images/bannerImage3.jpeg'),
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
        child: CarouselSlider(
      options: CarouselOptions(
        aspectRatio: 2.0,
        viewportFraction: 0.75,
        enlargeCenterPage: true,
        enableInfiniteScroll: true,
        initialPage: 1,
        autoPlay: true,
        autoPlayInterval: const Duration(seconds: 3),
        // autoPlayAnimationDuration: Duration(microseconds: 2000),
        autoPlayCurve: Curves.fastOutSlowIn,
        enlargeFactor: 0.35,
        scrollDirection: Axis.horizontal,
      ),
      items: carouselImages,
    ));
  }
}

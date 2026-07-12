import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:shopwave/constants/global_variables.dart';

class CarouselImage extends StatelessWidget {
  const CarouselImage({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      items: GlobalVariables.carouselImages.map(
        (i) {
          return Builder(
            builder: (BuildContext context) => Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: GlobalVariables.spaceXS,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(GlobalVariables.radiusM),
                child: Image.asset(
                  i,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: GlobalVariables.fieldFillColor,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.image_outlined,
                      color: GlobalVariables.textSecondary,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ).toList(),
      options: CarouselOptions(
        viewportFraction: 0.92,
        height: 170,
        autoPlay: true,
        enlargeCenterPage: true,
        autoPlayInterval: const Duration(seconds: 4),
      ),
    );
  }
}
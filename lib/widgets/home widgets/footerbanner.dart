import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class BottomCarouselBanner extends StatelessWidget {
  final List<String> imagePaths;
  final void Function(int index) onBannerTap;
  final double height;

  const BottomCarouselBanner({
    Key? key,
    required this.imagePaths,
    required this.onBannerTap,
    this.height = 90,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: SizedBox(
        height: height, 
        child: CarouselSlider.builder(
          itemCount: imagePaths.length,
          itemBuilder: (context, index, realIdx) {
            final path = imagePaths[index];
            final image = path.startsWith('http')
                ? Image.network(path, fit: BoxFit.cover, width: double.infinity)
                : Image.asset(path, fit: BoxFit.cover, width: double.infinity);

            return GestureDetector(
              onTap: () => onBannerTap(index),
              child: ClipRRect(
                borderRadius: BorderRadius.zero,
                child: image,
              ),
            );
          },
          options: CarouselOptions(
            height: height,
            autoPlay: true,
            viewportFraction: 1.0,
            enlargeCenterPage: false,
          ),
        ),
      ),
    );
  }
}

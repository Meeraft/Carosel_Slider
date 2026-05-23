import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyImageSlider(),
  ));
}

class MyImageSlider extends StatefulWidget {
  const MyImageSlider({super.key});

  @override
  State<MyImageSlider> createState() => _MyImageSliderState();
}

class _MyImageSliderState extends State<MyImageSlider> {
  final List<String> imgList = [
    'images/b 2024.jpg',
    'images/uicideboy.jpg',
    'images/G59 B Wallpaper.jpg',
    'images/lookin’ like a waffle feeling fuckin’ awful.jpg',
    'images/SCRIM & RUBY.jpg',
    'images/GHOSTEMANE.jpg',
    'images/g59.jpg',
    'https://i.pinimg.com/736x/ac/ae/1b/acae1b2f7d285e37b04bdb4bd175dd56.jpg',
    'https://i.pinimg.com/736x/8e/81/b7/8e81b7073dc9e1770b1fa8033ae79b33.jpg',
    'https://i.pinimg.com/736x/57/85/e7/5785e7a0c806eccace3e64bcc3b8254f.jpg',
    'https://i.pinimg.com/736x/12/d8/bf/12d8bf8da04fd40cc6bd9029315abaac.jpg',
    'https://i.pinimg.com/736x/f4/b4/30/f4b4309234a8f47fe1c1b197e4f33578.jpg',
    'https://i.pinimg.com/736x/1b/35/a8/1b35a8682c87c77c6a652ffb9262ef9c.jpg',
  ];

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red[900],
        title: const Text(
          "13 Image Of ??????",
          style: TextStyle(color: Colors.white),
        ),
      ),
      backgroundColor: Colors.grey,
      body: Column(
        children: [
          const SizedBox(height: 50),
          CarouselSlider(
            options: CarouselOptions(
              height: 250.0,
              autoPlay: true,
              enlargeCenterPage: true,
              aspectRatio: 16 / 9,
              autoPlayCurve: Curves.fastOutSlowIn,
              enableInfiniteScroll: true,
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              viewportFraction: 0.8,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentIndex = index;
                });
              },
            ),
            items: imgList.map((item) => Container(
              margin: const EdgeInsets.all(5.0),
              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                child: item.startsWith('http')
                    ? Image.network(item, fit: BoxFit.cover, width: 1000)
                    : Image.asset(item, fit: BoxFit.cover, width: 1000),
              ),
            )).toList(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: imgList.asMap().entries.map((entry) {
              return Container(
                width: 20.0,
                height: 80.0,
                margin: const EdgeInsets.symmetric(vertical: 30.0, horizontal: 4.0),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black.withOpacity(_currentIndex == entry.key ? 0.9 : 0.4),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

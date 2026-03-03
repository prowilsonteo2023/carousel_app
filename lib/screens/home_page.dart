import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  final List<Map<String, String>> carouselItems = [
    {
      "image": "assets/images/app_step1.png",
      "title": "Title 1",
      "description": "Description for image 1",
    },
    {
      "image": "assets/images/app_step2.png",
      "title": "Title 2",
      "description": "Description for image 2",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/flutter-seeklogo.png',
                  width: 100,
                  height: 100,
                  fit: BoxFit.contain, // Adjust how the image fills the space
                ),
                // SvgPicture.asset(
                //   'assets/images/flutter.svg',
                //   height: 100.0,
                //   width: 100.0,
                //   semanticsLabel: 'Company Logo', // For accessibility\
                //   colorFilter: null,
                // )
                SizedBox(height: 20),
                CarouselSlider(
                  options: CarouselOptions(
                    height: 300.0,
                    autoPlay: true,
                    enlargeCenterPage: true,
                    onPageChanged: (index, reason) {
                      // This callback updates the index
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                  ),
                  items: carouselItems.map<Widget>((item) {
                    return Builder(
                      builder: (BuildContext context) {
                        return Container(
                          width: MediaQuery.of(context).size.width,
                          margin: EdgeInsets.symmetric(horizontal: 5.0),
                          decoration: BoxDecoration(color: Colors.white),
                          child: Column(
                            children: [
                              Image.network(
                                item["image"]!,
                                fit: BoxFit.contain,
                                height: 180,
                                width: double.infinity,
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  item["title"]!,
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Text(
                                item["description"]!,
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }).toList(),
                ),
                SizedBox(height: 5), // Add some space
                DotsIndicator(
                  dotsCount: carouselItems.length, // Total number of dots
                  position: _currentIndex, // Current active dot position
                  decorator: DotsDecorator(
                    size: const Size.square(8.0),
                    activeSize: const Size(20.0, 8.0),
                    activeShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    color: Colors.grey, // Inactive dot color
                    activeColor: Colors.red, // Active dot color
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size.fromHeight(
                      40,
                    ), // Sets the button's height to 40 pixels
                    backgroundColor:
                        Colors.red, // Sets the button's background color to red
                    foregroundColor:
                        Colors.white, // Sets the text/icon color for contrast
                    padding: const EdgeInsets.symmetric(vertical: 15.0),
                  ),
                  onPressed: () {
                    // Handle button press
                  },
                  child: const Text(
                    'Register',
                    style: TextStyle(fontSize: 14.0),
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      // Add your button press logic here
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Button Pressed!')),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red, // Sets the text color to red
                      side: const BorderSide(
                        color: Colors.red, // Sets the border color to red
                        width: 2.0, // Sets the border width
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 15.0,
                      ), // Adds vertical padding
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          20.0,
                        ), // Optional: adds rounded corners
                      ),
                    ),
                    child: const Text(
                      'Sign in',
                      style: TextStyle(fontSize: 14.0),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text('Explore as guest'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

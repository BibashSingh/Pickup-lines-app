import 'package:flutter/material.dart';
import 'package:pickupline/feature/All/Screen/demo.dart';

class Category extends StatefulWidget {
  const Category({super.key});

  @override
  State<Category> createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  final List<Map<String, dynamic>> categories = [
    {
      'title': 'Romantic',
      'color': Colors.pink[100],
      'image': 'assets/2.png',
      'height': 180.0,
    },
    {
      'title': 'Funny',
      'color': Colors.yellow[300],
      'image': 'assets/3.png',
      'height': 200.0,
    },
    {
      'title': 'Hook up',
      'color': Colors.red[200],
      'image': 'assets/4.png',
      'height': 180.0,
    },
    {
      'title': 'Nerd',
      'color': Colors.green[300],
      'image': 'assets/5.png',
      'height': 200.0,
    },
    {
      'title': 'Dirty',
      'color': Colors.orange[400],
      'image': 'assets/6.png',
      'height': 180.0,
    },
    {
      'title': 'Clever',
      'color': Colors.blue[300],
      'image': 'assets/7.png',
      'height': 200.0,
    },
  ];

  // List to store favorite items
  List<String> favoriteItems = [];

  // Function to add/remove items from favorites
  void toggleFavorite(String item) {
    setState(() {
      if (favoriteItems.contains(item)) {
        favoriteItems.remove(item); // Remove from favorites
      } else {
        favoriteItems.add(item); // Add to favorites
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.pinkAccent,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Line of the Day",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Is your name gravy?",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "Because I'd pour you hot.",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Staggered Grid View
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                itemCount: 6,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  mainAxisSpacing: 20,
                  crossAxisCount: 2,
                  crossAxisSpacing: 20
                ),
                itemBuilder: (context, index) {
                  var item=categories[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (_) => Demopage(
                                // color: categories[0]['color'],
                                // title: categories[0]['title'],
                                // textToCopy: 'hellow how are you',
                                // isFavorite: favoriteItems.contains(
                                //   categories[0]['title'],
                                // ),
                                // onToggleFavorite:
                                //     () =>
                                //         toggleFavorite(categories[0]['title']),
                              ),
                        ),
                      );
                    },
                    child: Container(
                      // height: item['height'],
                      decoration: BoxDecoration(
                        color: item['color'],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 6),
                          Text(
                            item['title'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Pick up Lines',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Spacer(),
                          Image.asset(item['image'], height: 80, width: 100),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

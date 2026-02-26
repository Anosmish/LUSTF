import 'package:flutter/material.dart';
import '../data/data.dart';
import '../widgets/food_card.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  List<Widget> get pages => [
        ListView.builder(
          itemCount: foodList.length,
          itemBuilder: (context, index) {
            return FoodCard(
              food: foodList[index],
              isPremium: index % 3 == 0,
              hasDiscount: index % 4 == 0, // some items have discount
            );
          },
        ),
        const FavoritesScreen(),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Explore Lucknow",
          style: TextStyle(
            color: Colors.white,
            backgroundColor: Color(0xFF7B1E1E),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color(0xFF7B1E1E),
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorites"),
        ],
      ),
    );
  }
}
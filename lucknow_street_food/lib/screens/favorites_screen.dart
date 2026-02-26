import 'package:flutter/material.dart';
import '../data/data.dart';
import '../services/favorite_service.dart';
import '../widgets/food_card.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {

  List favoriteFoods = [];

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  void loadFavorites() async {
    List<String> favIds = await FavoriteService.getFavorites();

    setState(() {
      favoriteFoods =
          foodList.where((food) => favIds.contains(food.id)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return favoriteFoods.isEmpty
        ? const Center(
            child: Text("No Favorites Yet ❤️"),
          )
        : ListView.builder(
            itemCount: favoriteFoods.length,
            itemBuilder: (context, index) {
              return FoodCard(food: favoriteFoods[index]);
            },
          );
  }
}
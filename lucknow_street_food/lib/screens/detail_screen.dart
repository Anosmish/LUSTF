import 'package:flutter/material.dart';
import '../models/food_model.dart';

class DetailScreen extends StatelessWidget {
  final FoodModel food;

  const DetailScreen({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Image.asset(
                food.image,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 40,
                left: 10,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back,
                      color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              )
            ],
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFFF8EFE3),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(food.price,
                      style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 5),
                  Text(food.rating,
                      style: const TextStyle(
                          fontSize: 18,
                          color: Color(0xFFD4AF37))),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          const Color(0xFF7B1E1E),
                      shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(15)),
                      minimumSize:
                          const Size(double.infinity, 50),
                    ),
                    onPressed: () {},
                    child: const Text("Write a Review"),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
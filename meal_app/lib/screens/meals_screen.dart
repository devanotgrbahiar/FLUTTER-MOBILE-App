import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/meal.dart';
import '../data/dummy_data.dart';
import 'meal_detail_screen.dart';

class MealsScreen extends StatelessWidget {
  final Category category;

  const MealsScreen(this.category, {super.key});

  @override
  Widget build(BuildContext context) {
    final categoryMeals = dummyMeals.where((meal) {
      return meal.categories.contains(category.id);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category.title),
        backgroundColor: category.color,
      ),
      body: ListView.builder(
        itemCount: categoryMeals.length,
        itemBuilder: (ctx, index) {
          final meal = categoryMeals[index];

          return GestureDetector(
            onTap: () {
              Navigator.of(context).pushNamed(
                MealDetailScreen.routeName,
                arguments: meal.id, // ⬅ FIX TERPENTING
              );
            },
            child: Card(
              margin: const EdgeInsets.all(12),
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(18),
                      bottomLeft: Radius.circular(18),
                    ),
                    child: Image.network(
                      meal.imageUrl,
                      height: 120,
                      width: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            meal.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text("${meal.duration} minutes"),
                          Text(
                            meal.complexity.name.toUpperCase(),
                            style: const TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

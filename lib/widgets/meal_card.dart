import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mealrecipies/models/category_meal.dart';

class MealCard extends StatelessWidget{
  final CategoryMeal meal;
  const MealCard({super.key, required this.meal});


  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: Colors.white70,  border: Border.all()),
      padding: EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(meal.strMealThumb, width: 80, height: 80,),
          const SizedBox(height: 10),
          Text(meal.strMeal, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold), textAlign: TextAlign.center, ),
        ],
      )
    );
  }


}
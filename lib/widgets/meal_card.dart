import 'package:flutter/widgets.dart';
import 'package:mealrecipies/models/category_meal.dart';

class MealCard extends StatelessWidget{
  final CategoryMeal meal;
  const MealCard({super.key, required this.meal});


  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          Image.network(meal.strMealThumb, width: 80, height: 80,),
          Text(meal.strMeal),
        ],
      )
    );
  }


}
import 'package:mealrecipies/models/category_meal.dart';

class MealDetail {
  final String idMeal;
  final String strMeal;
  final String strMealThumb;
  final String strInstructions;
  final String? strYoutube;
  final List<String> strIngredient;
  final List<String> strMeasure;


  MealDetail({required this.idMeal, required this.strIngredient, required this.strMeal, required this.strInstructions,
    required this.strMeasure, required this.strYoutube, required this.strMealThumb});

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    final ingredients = <String>[];
    final measures = <String>[];

    for (int i = 1; i <= 20; i++) {
      final ingredient = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ingredient != null && ingredient.toString().trim().isNotEmpty) {
        ingredients.add(ingredient.toString().trim());
        measures.add((measure ?? '').toString().trim());
      }
    }

    return MealDetail(
      idMeal: json['idMeal'],
      strMeal: json['strMeal'],
      strMealThumb: json['strMealThumb'],
      strInstructions: json['strInstructions'],
      strYoutube: json['strYoutube'],
      strIngredient: ingredients,
      strMeasure: measures,
    );
  }
}
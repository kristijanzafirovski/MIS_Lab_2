import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mealrecipies/models/category.dart';
import 'package:mealrecipies/models/category_meal.dart';

class ApiService {

  Future<List<MealCategory>> getAllCategories() async {
    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'),
    );
    final data = json.decode(response.body);
    final List categoriesJson = data['categories'];

    return categoriesJson.map((item) => MealCategory.fromJson(item)).toList();
  }
  
  Future<List<CategoryMeal>> getMealsFromCategory(String cat) async{
    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?c=$cat'),
    );
    final data = json.decode(response.body);
    final List mealsJson = data['meals'];
    return mealsJson.map((item) => CategoryMeal.fromJson(item)).toList();
  }

  Future<List<CategoryMeal>> searchMeals(String query) async{
    final res = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/search.php?s=$query'),);
    final data = json.decode(res.body);
    final List queriedMealsJson = data['meals'];
  }

}
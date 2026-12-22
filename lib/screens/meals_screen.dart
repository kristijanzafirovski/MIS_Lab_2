
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mealrecipies/models/category_meal.dart';
import 'package:mealrecipies/services/api_service.dart';
import 'package:mealrecipies/widgets/meal_card.dart';

class MealsScreen extends StatefulWidget {
  final String strCategory;

  const MealsScreen({super.key, required this.strCategory});

  @override
  State<StatefulWidget> createState() => _MealScreenState();

}

class _MealScreenState extends State<MealsScreen> {

  List<CategoryMeal> meals = [];
  List<CategoryMeal> filteredMeals = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadMeals();
  }


  Future<void> loadMeals() async {
    final res = await ApiService().getMealsFromCategory(widget.strCategory);
    setState(() {
      meals = res;
      filteredMeals = res;
      isLoading = false;
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.strCategory)),
      body: Column(
        children: [
          TextField(decoration: const InputDecoration(hintText: 'Search', prefixIcon: Icon(Icons.search),),
            onChanged: (text) {
              setState(() {
                filteredMeals = meals.where((c) => c.strMeal.toLowerCase().contains(text.toLowerCase())).toList();
              });
            },
          ),
          Expanded(child:
          isLoading ? const Center(child: CircularProgressIndicator()) :
          GridView.builder(
            itemCount: filteredMeals.length,
            itemBuilder: (context,i) => GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => MealsScreen(strCategory: filteredMeals[i].strMeal),
                ));
              },
              child: MealCard(meal: filteredMeals[i]),
            ), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
          )
          )],
    ));
  }


}
import 'package:material_ui/material_ui.dart';
import 'package:mealrecipies/models/category.dart';
import 'package:mealrecipies/screens/meal_detail.dart';
import 'package:mealrecipies/screens/meals_screen.dart';
import 'package:mealrecipies/services/api_service.dart';
import 'package:mealrecipies/widgets/category_card.dart';

class CategoryScreen extends StatefulWidget {

  const CategoryScreen({super.key});

  @override
  State<StatefulWidget> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen>{
  List<MealCategory> categories = [];
  List<MealCategory> filteredCategories = [];
  bool isLoading = true;


  Future<void> loadCategories() async {
    final res = await ApiService().getAllCategories();
    setState(() {
      categories = res;
      filteredCategories = res;
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meals API'), actions: [
        IconButton(onPressed: () async {
          final random = await ApiService().getRandomMeal();
          Navigator.push(context, MaterialPageRoute(
            builder: (context) => MealDetailScreen(idMeal: random.idMeal),
          ));
        }
          , icon: Icon(Icons.shuffle), tooltip: 'Random Recipe',)
      ],),
      body:
      Column(
      children: [
        TextField(decoration: const InputDecoration(hintText: 'Search', prefixIcon: Icon(Icons.search),),
          onChanged: (text) {
            setState(() {
              filteredCategories = categories.where((c) => c.strCategory.toLowerCase().contains(text.toLowerCase())).toList();
            });
          },
        ),
      Expanded(child:
      isLoading ? const Center(child: CircularProgressIndicator()) :
          ListView.builder(
            itemCount: filteredCategories.length,
            itemBuilder: (context,i) => GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(
                  builder: (context) => MealsScreen(strCategory: filteredCategories[i].strCategory),
                ));
              },
              child: CategoryCard(category: filteredCategories[i]),
            ),
          )
      )]));
  }
}

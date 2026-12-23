import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mealrecipies/models/category_meal.dart';
import 'package:mealrecipies/models/meal_detail.dart';
import 'package:mealrecipies/services/api_service.dart';
import 'package:url_launcher/url_launcher.dart';

class MealDetailScreen extends StatefulWidget{
  final String idMeal;

  const MealDetailScreen({super.key, required this.idMeal});

  @override
  State<StatefulWidget> createState() => _MealDetailState();


}
class _MealDetailState extends State<MealDetailScreen>{

  MealDetail? meal;
  bool isLoading = true;

  @override
  void initState(){
    super.initState();
    loadMealDetails();
  }


  Future<void> loadMealDetails() async{
    final details = await ApiService().getMealDetails(widget.idMeal);
    setState(() {
      meal = details;
      isLoading = false;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(meal?.strMeal ?? 'Recipe')),
      body: isLoading ?
          const Center(child: CircularProgressIndicator(),) :
          SingleChildScrollView(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                Image.network(meal!.strMealThumb),
                const SizedBox(height: 20,),
                Text(meal!.strMeal, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
                const SizedBox(height: 20,),
                Text(meal!.strInstructions, style: TextStyle(fontSize: 15),),
                const SizedBox(height: 20,),
                Text('Instructions', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                const SizedBox(height: 20,),

                Table(
                  columnWidths: const {0: FlexColumnWidth(2), 1: FlexColumnWidth(1)},
                  children: [
                    for (int i = 0; i < meal!.strIngredient.length; i++)
                      TableRow(children: [
                        Text(meal!.strIngredient[i]),
                        Text(meal!.strMeasure[i]),
                      ]),
                  ],
                ),
                const SizedBox(height: 20,),

                if(meal!.strYoutube != null && meal!.strYoutube!.isNotEmpty)
                  ElevatedButton.icon(
                      icon: const Icon(Icons.play_circle_fill),

                      onPressed: () async {
                        await launchUrl(
                          Uri.parse(meal!.strYoutube!),
                          mode: LaunchMode.externalApplication
                        );
                      },
                      label: const Text('Watch on YT')),


              ],
            ),
          )
    );
  }

}
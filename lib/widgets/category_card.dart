import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mealrecipies/models/category.dart';

class CategoryCard extends StatelessWidget {

  final MealCategory category;
  const CategoryCard({super.key, required this.category});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white60,
        border: Border.all(),
      ),
      child: Row(
        children: [
          Image.network(category.strCategoryThumb, width: 80, height: 80,),
          const SizedBox(width: 15,),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(category.strCategory, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
              Text(category.strCategoryDescription, maxLines: 2,),
            ],
          )),
        ],
      )
    );
  }
}
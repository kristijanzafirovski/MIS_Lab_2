class CategoryMeal {
  final String strMeal;
  final String strMealThumb;
  final String idMeal;
  final String? strArea;
  final String? strCountry;

  CategoryMeal({required this.strMeal, required this.idMeal,
    required this.strArea, required this.strCountry, required this.strMealThumb});

  factory CategoryMeal.fromJson(Map<String, dynamic> json){
    return CategoryMeal(strMeal: json['strMeal'], idMeal: json['idMeal'],
        strArea: json['strArea'], strCountry: json['strCountry'],
        strMealThumb: json['strMealThumb']);
  }
}
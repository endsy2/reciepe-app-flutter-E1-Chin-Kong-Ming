class Meal {
  final String idMeal;
  final String strMeal;
  final String? strCategory;
  final String? strArea;
  final String? strInstructions;
  final String? strMealThumb;
  final String? strTags;
  final String? strYoutube;
  final String? strSource;
  final Map<String, String> ingredients;

  Meal({
    required this.idMeal,
    required this.strMeal,
    this.strCategory,
    this.strArea,
    this.strInstructions,
    this.strMealThumb,
    this.strTags,
    this.strYoutube,
    this.strSource,
    required this.ingredients,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    Map<String, String> ingredients = {};
    
    // Handle ingredients array format (new API)
    if (json['ingredients'] != null && json['ingredients'] is List) {
      for (var item in json['ingredients']) {
        String? ingredient = item['ingredient'];
        String? measure = item['measure'];
        if (ingredient != null && ingredient.isNotEmpty) {
          ingredients[ingredient] = measure ?? '';
        }
      }
    } else {
      // Handle old format with strIngredient1, strIngredient2, etc.
      for (int i = 1; i <= 20; i++) {
        String? ingredient = json['strIngredient$i'];
        String? measure = json['strMeasure$i'];
        if (ingredient != null && ingredient.isNotEmpty) {
          ingredients[ingredient] = measure ?? '';
        }
      }
    }

    return Meal(
      idMeal: json['idMeal'] ?? json['id']?.toString() ?? '',
      strMeal: json['strMeal'] ?? json['meal'] ?? '',
      strCategory: json['strCategory'] ?? json['category'],
      strArea: json['strArea'] ?? json['area'],
      strInstructions: json['strInstructions'] ?? json['instructions'],
      strMealThumb: json['strMealThumb'] ?? json['mealThumb'],
      strTags: json['strTags'] ?? json['tags'],
      strYoutube: json['strYoutube'] ?? json['youtube'],
      strSource: json['strSource'] ?? json['source'],
      ingredients: ingredients,
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {
      'idMeal': idMeal,
      'strMeal': strMeal,
      'strCategory': strCategory,
      'strArea': strArea,
      'strInstructions': strInstructions,
      'strMealThumb': strMealThumb,
      'strTags': strTags,
      'strYoutube': strYoutube,
      'strSource': strSource,
    };

    int index = 1;
    ingredients.forEach((ingredient, measure) {
      json['strIngredient$index'] = ingredient;
      json['strMeasure$index'] = measure;
      index++;
    });

    return json;
  }
}

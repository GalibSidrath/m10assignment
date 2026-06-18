import 'dart:convert';

import '../models/model.dart';
import '../util/json_data.dart';

class RecipesController {
  late List<Recipes> allRecipes = [];

  void loadAllRecipies() {
    final Map<String, dynamic> data = jsonDecode(jsonData);

    RecipeModel recipeModel = RecipeModel.fromJson(data);

    allRecipes = recipeModel.recipes ?? [];
  }

  List<Recipes> getAllRecipies() {
    return allRecipes;
  }
}

import 'package:flutter/material.dart';
import 'package:m10assignment/controllers/controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final RecipesController recipesController = RecipesController();
  @override
  void initState() {
    recipesController.loadAllRecipies();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('M10-Assignment'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: ListView.separated(
            separatorBuilder: (_, __) => Divider(),
            itemCount: recipesController.allRecipes.length,
            itemBuilder: (_, index) {
              final recipe = recipesController.getAllRecipies();
              return ListTile(
                leading: Icon(Icons.wind_power),
                title: Text(recipe[index].title.toString()),
                subtitle: Text(recipe[index].description.toString()),
              );
            },
          ),
        ),
      ),
    );
  }
}

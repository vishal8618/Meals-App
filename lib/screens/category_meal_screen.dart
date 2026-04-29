import '../models/meal.dart';
import 'package:flutter/material.dart';

import '../widgets/meal_item.dart';

class CategoryMealsScreen extends StatefulWidget {
  static const routeName = '/category-meals';
  final List<Meal> avialableMeals;
  CategoryMealsScreen(this.avialableMeals);

  @override
  _CategoryMealsScreenState createState() => _CategoryMealsScreenState();
}

class _CategoryMealsScreenState extends State<CategoryMealsScreen> {
  String categoryTitle;
  List<Meal>  displayMeals;
  var loadedinitData=false;
  @override
  void initState() {
   
    super.initState();
  }
@override
  void didChangeDependencies() {
    if(!loadedinitData)
    {
 final routeArgs =
        ModalRoute.of(context).settings.arguments as Map<String, String>;
     categoryTitle = routeArgs['title'];
    final categoryId = routeArgs['id'];
    displayMeals = widget.avialableMeals.where((meal) {
      return meal.categories.contains(categoryId);
    }).toList();
    loadedinitData=true;
    }
    
   
    super.didChangeDependencies();
  }

  void _removeMeal(String mealId)
  {
setState(() {
  displayMeals.removeWhere((meal) => meal.id==mealId);
});
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryTitle),
      ),
      body: ListView.builder(
        itemBuilder: (ctx, index) {
          return MealItem(
            id: displayMeals[index].id,
            title: displayMeals[index].title,
            imageUrl: displayMeals[index].imageUrl,
            duration: displayMeals[index].duration,
            affordability: displayMeals[index].affordability,
            complexity: displayMeals[index].complexity,
          
          );
        },
        itemCount:displayMeals.length,
      ),
    );
  }
}

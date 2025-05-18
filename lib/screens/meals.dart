import 'package:flutter/material.dart';
import 'package:meals/widgets/meal.dart';
import 'package:meals/widgets/meal_item.dart';
import 'package:meals/screens/info.dart';
import 'package:meals/src/dummy_data.dart';

class MealsScreen extends StatelessWidget {
  const MealsScreen({
    super.key,
    this.title,
    required this.meals,
    // required void Function(Meal meal) onToggleFavorite,
    //required this.onToggleFavorite
  });

  final String? title;
  final List<Meal> meals;
  // final void Function(Meal meal) onToggleFavorite;

  void selectMeal(BuildContext context, Meal meal) {
    final meals =
        dummyMeals.where((meal) => meal.categories.contains(meal.id)).toList();
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => InfoScreen(
                  meal: meal,
                  //  onToggleFavorite: onToggleFavorite,
                )));
  }

  @override
  Widget build(BuildContext context) {
    Widget content = ListView.builder(
      itemCount: meals.length,
      itemBuilder: (context, index) => MealItem(
          meal: meals[index],
          onSelectMeal: (meal) {
            selectMeal(context, meal);
          }),
    );

    if (meals.isEmpty) {
      content = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Nothing available at the moment!',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
            const SizedBox(
              height: 16,
            ),
            Text(
              'Development in progress!',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            )
          ],
        ),
      );
    }

    if (title == null) {
      return content;
    }

    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 244, 183, 1),
      appBar: AppBar(
        title: Text(
          title!,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromRGBO(0, 11, 88, 1),
        iconTheme: const IconThemeData(
          color: Color.fromARGB(255, 248, 197, 31),
        ),
      ),
      body: content,
      //
      // Column(
      //   children: [
      //     for (final Meal in meals) MealsScreen(title: title, meals: meals)
      //   ],
      // ),
    );
  }
}

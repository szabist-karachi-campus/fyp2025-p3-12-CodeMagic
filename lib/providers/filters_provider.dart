// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:meals/providers/meals_provider.dart';

// enum Filter {
//   glutenFree,
//   lactoseFree,
//   vegan,
//   vegeterian,
// }

// class FiltersNotifier extends StateNotifier<Map<Filter, bool>> {
//   FiltersNotifier()
//       : super({
//           Filter.glutenFree: false,
//           Filter.vegan: false,
//           Filter.vegeterian: false,
//           Filter.lactoseFree: false,
//         });

//   void setFilters(Map<Filter, bool> chosenFilters) {
//     state = chosenFilters;
//   }

//   void setFilter(Filter filter, bool isActive) {
//     state = {
//       ...state,
//       filter: isActive,
//     };
//   }
// }

// final filtersProvider =
//     StateNotifierProvider<FiltersNotifier, Map<Filter, bool>>(
//   (ref) => FiltersNotifier(),
// );

// final filteredMealsProvider = Provider((ref) {
//   final meals = ref.watch(mealsProvider);
//   final activeFilters = ref.watch(filtersProvider);
//   meals.where((meal) {
//     if (activeFilters[Filter.glutenFree]! && !meal.isGlutenFree) {
//       return false;
//     }
//     if (activeFilters[Filter.lactoseFree]! && !meal.isLactoseFree) {
//       return false;
//     }
//     if (activeFilters[Filter.vegan]! && !meal.isVegan) {
//       return false;
//     }
//     if (activeFilters[Filter.vegeterian]! && !meal.isVegetarian) {
//       return false;
//     }
//     return true;
//   }).toList();
// });

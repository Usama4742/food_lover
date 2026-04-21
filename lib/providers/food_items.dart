import 'package:food_lover/models/food_items.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FoodItemsNotifiers extends StateNotifier<List<FoodItem>> {
  FoodItemsNotifiers() : super(allFoodItems);

  selectFoodItemCategories(String title) {
    if (title == 'All') {
      state = allFoodItems;
    } else {
      state = allFoodItems;
      state =
          allFoodItems.where((element) => element.category == title).toList();
    }
  }
}

final FoodItemProvider =
    StateNotifierProvider<FoodItemsNotifiers, List<FoodItem>>(
        (ref) => FoodItemsNotifiers());

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_lover/models/food_items.dart';

class CartItemNotifier extends StateNotifier<List<FoodItem>> {
  CartItemNotifier() : super([]);

  bool toggleItemsInCartStatus(FoodItem item, int cartQuantity) {
    final itemIsInCart = state.where((element) => element.id == item.id);

    final updateState = List.of(state);

    if (itemIsInCart.isEmpty) {
      FoodItem itemUpd = FoodItem(
        id: item.id,
        title: item.title,
        description: item.description,
        imagePath: item.imagePath,
        price: item.price,
        category: item.category,
        cartQuantity: cartQuantity,
        addOn: item.addOn,
      );

      state = [...updateState, itemUpd];
      return true;
    } else {
      return false;
    }
  }

  void updateItemCartQuantity(FoodItem item, int cartQuantity) {
    final itemIsInCart = state.where((element) => element.id == item.id);

    final updatedState = List.of(state);

    if (itemIsInCart.isNotEmpty) {
      int itemIndex = updatedState.indexOf(item);
      updatedState.remove(item);

      FoodItem itemUpd = FoodItem(
        id: item.id,
        title: item.title,
        description: item.description,
        imagePath: item.imagePath,
        price: item.price,
        category: item.category,
        cartQuantity: cartQuantity,
        addOn: item.addOn,
      );

      updatedState.insert(itemIndex, itemUpd);

      state = [...updatedState];
    }
  }

  bool removeitemFromCart(FoodItem item) {
    final updatedState = List.of(state);

    final itemIsInCart = updatedState.remove(item);

    state = updatedState;

    return itemIsInCart;
  }
}

final cartItemProvider =
    StateNotifierProvider<CartItemNotifier, List<FoodItem>>(
        (ref) => CartItemNotifier());

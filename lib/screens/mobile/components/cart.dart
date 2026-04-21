import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_lover/models/food_items.dart';
import 'package:food_lover/providers/cart_item_provider.dart';
import 'package:food_lover/screens/mobile/components/cart_card.dart';
import 'package:food_lover/screens/mobile/components/check_out_card.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  @override
  Widget build(BuildContext context) {
    List<FoodItem> cartItems = ref.watch(cartItemProvider);
    double totalPrice = 0;

    for (FoodItem item in cartItems) {
      double itemPrice = item.cartQuantity * item.price;

      totalPrice = totalPrice + itemPrice;
    }

    var theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        centerTitle: true,
        title: Column(
          children: [
            SizedBox(height: 10),
            Text(
              'My Cart',
              style: theme.textTheme.titleLarge,
            ),
            Text(
              '${cartItems.length} Items',
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
        leading: Column(
          children: [
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back_ios_new,
              ),
            ),
          ],
        ),
        shadowColor: Colors.black,
        // elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Cart Items',
              style: theme.textTheme.titleLarge,
            ),
            SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: cartItems.length,
                itemBuilder: (context, index) => Padding(
                  padding: EdgeInsets.symmetric(vertical: 15),
                  child: Dismissible(
                    onDismissed: (direction) {
                      ref
                          .read(cartItemProvider.notifier)
                          .removeitemFromCart(cartItems[index]);
                      ScaffoldMessenger.of(context).clearSnackBars();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: Theme.of(context).primaryColor,
                          content: Text('Removed from Cart!.',
                              style: theme.textTheme.bodyLarge!.copyWith(
                                color: theme.colorScheme.onSurface,
                              )),
                        ),
                      );
                    },
                    key: Key(
                      cartItems[index].id.toString(),
                    ),
                    background: Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.error,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          Spacer(),
                          Icon(Icons.delete),
                        ],
                      ),
                    ),
                    child: CartCard(
                      item: cartItems[index],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CheckOutCard(
        totalPrice: totalPrice,
        screen: 'cart',
      ),
    );
  }
}

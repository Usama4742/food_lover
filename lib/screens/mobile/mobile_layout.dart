import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_lover/providers/food_items.dart';
import 'package:food_lover/screens/mobile/components/cart.dart';
import 'package:food_lover/screens/mobile/components/category_text.dart';
import 'package:food_lover/screens/mobile/components/header.dart';
import 'package:food_lover/screens/mobile/components/item_card.dart';
import 'package:food_lover/screens/mobile/components/mobile_carousel.dart';

class MobileLayout extends ConsumerStatefulWidget {
  const MobileLayout({super.key});

  @override
  ConsumerState<MobileLayout> createState() => _MobileLayoutState();
}

class _MobileLayoutState extends ConsumerState<MobileLayout> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    var selectedCategory = '';
    var recievedCategory = '';

    final foodItemsCategory = ref.watch(FoodItemProvider);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size(screenWidth, screenHeight * 0.08),
        child: AppBar(
          backgroundColor: Theme.of(context).primaryColor,
          flexibleSpace: Column(
            children: [
              SizedBox(
                height: screenHeight * 0.030,
              ),
              Padding(
                padding: EdgeInsets.only(
                  right: 105,
                  top: 18,
                ),
                child: MobileHeader(),
              )
            ],
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(
                top: screenHeight * 0.001,
                right: 8,
              ),
              child: IconButton(
                onPressed: () {},
                icon: Icon(Icons.search_rounded),
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                top: screenHeight * 0.001,
                right: 8,
              ),
              child: IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CartScreen(),
                    ),
                  );
                },
                icon: Icon(Icons.shopping_cart_checkout),
                color: Theme.of(context).colorScheme.onSurface,
              ),
            )
          ],
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 5),
          MobileCarousel(),
          CategoryText(
            onSelectedCategory: (selectedCategory) {
              recievedCategory = selectedCategory;

              ref
                  .read(FoodItemProvider.notifier)
                  .selectFoodItemCategories(recievedCategory);
            },
          ),
          Expanded(
            child: ItemCard(
              fooditems: foodItemsCategory,
            ),
          ),
        ],
      ),
    );
  }
}

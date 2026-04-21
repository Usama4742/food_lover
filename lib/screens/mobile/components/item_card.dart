import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_lover/models/food_items.dart';
import 'package:food_lover/providers/cart_item_provider.dart';
import 'package:food_lover/screens/mobile/product_detail.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({
    super.key,
    required this.fooditems,
  });

  final List<FoodItem> fooditems;
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return SizedBox(
      height: screenHeight * 0.53,
      width: screenWidth,
      child: ListView.builder(
        itemCount: fooditems.length,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(
            left: 10,
            right: 10,
          ),
          child: InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(
                      item: fooditems[index],
                    ),
                  ));
            },
            child: Card(
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Hero(
                      tag: fooditems[index].id,
                      child: Image.asset(
                        fooditems[index].imagePath,
                        width: screenWidth * 0.3,
                        height: screenHeight * 0.12,
                      ),
                    ),
                  ),
                  SizedBox(width: 6),
                  Expanded(
                    child: Column(
                      children: [
                        SizedBox(height: 13),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              fooditems[index].title,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 20),
                              child: Text(
                                fooditems[index].price.toString(),
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                            // Column(
                            //   children: [],
                            // ),
                          ],
                        ),
                        // SizedBox(height: 5),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: screenWidth * 0.40,
                              height: 80,
                              child: Text(
                                fooditems[index].description,
                                overflow: TextOverflow.ellipsis,
                                maxLines: 4,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(height: 15),
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 10,
                                    top: 10,
                                  ),
                                  child: Consumer(
                                    builder: (context, ref, child) {
                                      return IconButton(
                                        onPressed: () {
                                          bool isAdded = ref
                                              .read(cartItemProvider.notifier)
                                              .toggleItemsInCartStatus(
                                                  fooditems[index], 1);
                                          ScaffoldMessenger.of(context)
                                              .clearSnackBars();
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              backgroundColor: Theme.of(context)
                                                  .primaryColor,
                                              content: Text(
                                                'Item added to the Cart...!!',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge!
                                                    .copyWith(
                                                      color: Theme.of(context)
                                                          .colorScheme
                                                          .secondary,
                                                    ),
                                              ),
                                            ),
                                          );
                                        },
                                        icon: Icon(
                                          Icons.add,
                                          color: Theme.of(context)
                                              .primaryColorLight,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:food_lover/models/food_items.dart';
import 'package:food_lover/providers/cart_item_provider.dart';
import 'package:food_lover/screens/mobile/components/cart.dart';
import 'package:food_lover/screens/mobile/components/details_product_header.dart';
import 'package:food_lover/screens/mobile/components/product_description.dart';

class ProductDetailScreen extends ConsumerStatefulWidget {
  const ProductDetailScreen({
    super.key,
    required this.item,
  });

  final FoodItem item;

  @override
  ConsumerState<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailScreen> {
  int counter = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        centerTitle: true,
        title: Text(
          widget.item.title,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CartScreen(),
                  ),
                );
              },
              icon: Icon(Icons.shopping_cart_checkout_outlined))
        ],
        leading: Padding(
          padding: EdgeInsets.all(8),
          child: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back_ios_new,
              size: 20,
            ),
          ),
        ),
        shadowColor: Colors.black,
        elevation: 1,
      ),
      body: ListView(
        children: [
          DetailsProductHeader(
            item: widget.item,
          ),
          ProductDescriptionScreen(
            item: widget.item,
            updateCounter: (count) {
              counter = count;
            },
          ),
          Padding(
            padding: EdgeInsets.only(left: 20),
            child: Text(
              'Add Ons',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
            ),
          ),
          SizedBox(
            height: 46,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 8,
              itemBuilder: (context, index) => Padding(
                padding: EdgeInsets.all(8),
                child: SizedBox(
                  width: 105,
                  height: 40,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context)
                          .scaffoldBackgroundColor
                          .withOpacity(0.25),
                    ),
                    onPressed: () {},
                    label: Text('Coke'),
                    icon: Icon(Icons.add),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 15,
              left: 20,
              right: 20,
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(vertical: 15),
            backgroundColor:
                Theme.of(context).scaffoldBackgroundColor.withOpacity(0.25),
          ),
          onPressed: () {
            final wasAdded = ref
                .read(cartItemProvider.notifier)
                .toggleItemsInCartStatus(widget.item, counter);

            if (!wasAdded) {
              ref
                  .read(cartItemProvider.notifier)
                  .updateItemCartQuantity(widget.item, counter);
            }

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CartScreen(),
              ),
            );
          },
          child: Text(
            'Check Out',
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSecondaryContainer,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:food_lover/models/food_items.dart';

class ProductDescriptionScreen extends StatefulWidget {
  const ProductDescriptionScreen({
    super.key,
    required this.item,
    required this.updateCounter,
  });
  final FoodItem item;
  final void Function(int) updateCounter;
  @override
  State<ProductDescriptionScreen> createState() =>
      _ProductDescriptionScreenState();
}

class _ProductDescriptionScreenState extends State<ProductDescriptionScreen> {
  int _counter = 1;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: EdgeInsets.only(
                left: 15,
                // top: 20,
              ),
              child: Text(
                widget.item.title,
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      color: Theme.of(context).colorScheme.onSecondaryContainer,
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                    ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                // top: 5,
                right: 5,
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  color: Theme.of(context)
                      .colorScheme
                      .onSecondaryContainer
                      .withOpacity(0.35),
                ),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Theme.of(context)
                            .colorScheme
                            .primaryFixed
                            .withOpacity(0.40),
                      ),
                      child: IconButton(
                        onPressed: () {
                          if (_counter > 0) {
                            setState(() {
                              _counter--;
                            });
                          }
                          widget.updateCounter(_counter);
                        },
                        icon: Icon(
                          Icons.remove,
                          size: 15,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Center(
                      child: Text(
                        '$_counter',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium!
                            .copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onPrimaryContainer,
                                fontSize: 20),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: Theme.of(context)
                            .colorScheme
                            .onSecondaryFixed
                            .withOpacity(0.65),
                      ),
                      child: IconButton(
                        onPressed: () {
                          setState(() {
                            _counter++;
                          });

                          widget.updateCounter(_counter);
                        },
                        icon: Icon(
                          Icons.add,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Container(
          padding: EdgeInsets.only(
            top: 15,
            left: 25,
          ),
          width: MediaQuery.of(context).size.width * 0.8,
          height: 250,
          child: Column(
            children: [
              Text(
                widget.item.description,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: Theme.of(context).colorScheme.onSecondaryContainer),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

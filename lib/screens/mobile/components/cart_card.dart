import 'package:flutter/material.dart';
import 'package:food_lover/models/food_items.dart';

class CartCard extends StatelessWidget {
  const CartCard({
    super.key,
    required this.item,
  });

  final FoodItem item;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.28,
          height: MediaQuery.of(context).size.height * 0.11,
          child: AspectRatio(
            aspectRatio: 1,
            child: Container(
              padding: EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 12,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Image.asset(
                item.imagePath,
              ),
            ),
          ),
        ),
        SizedBox(width: 17),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Text(
              item.title,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    overflow: TextOverflow.ellipsis,
                  ),
            ),
            SizedBox(height: 3),
            Text(
              item.category,
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                    overflow: TextOverflow.ellipsis,
                  ),
              maxLines: 2,
            ),
            Text.rich(
              TextSpan(
                text: 'Rs. ${item.price}',
                children: [
                  TextSpan(text: " x ${item.cartQuantity}"),
                ],
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
              ),
            ),
          ],
        )
      ],
    );
  }
}

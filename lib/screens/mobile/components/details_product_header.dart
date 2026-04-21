import 'package:flutter/material.dart';
import 'package:food_lover/models/food_items.dart';

class DetailsProductHeader extends StatelessWidget {
  const DetailsProductHeader({
    super.key,
    required this.item,
  });

  final FoodItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(6),
      padding: EdgeInsets.only(
        top: 10,
        right: 10,
      ),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Theme.of(context).primaryColor.withOpacity(0.4)),
      height: MediaQuery.of(context).size.height * 0.3,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: 185,
                    left: 4,
                  ),
                  child: Text(
                    'Rs. ${item.price}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.52,
            child: AspectRatio(
              aspectRatio: 1,
              child: Hero(
                tag: item.id,
                child: Image.asset(item.imagePath),
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.all(2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.star,
                  color: Colors.amber,
                  size: 22,
                ),
                SizedBox(width: 8),
                Padding(
                  padding: EdgeInsets.only(
                    right: 5,
                    top: 2,
                  ),
                  child: Text(
                    '4.5',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

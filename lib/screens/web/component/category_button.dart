import 'package:flutter/material.dart';
import 'package:food_lover/screens/web/responsive.dart';

class CategoryButton extends StatelessWidget {
  CategoryButton({
    super.key,
  });

  List<String> categories = [
    'Pizza',
    'Burgers',
    'Starters',
    'Chinese',
    'Bowl',
    'Hosomaki',
    'Salad',
    'Momos',
    'Rice',
    'Beverage',
    'Drinks',
  ];

  List<String> row1 = [];
  List<String> row2 = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(
            left: Responsive.screenWidth(context) * 0.17,
            top: 20,
            right: Responsive.screenWidth(context) * 0.17,
          ),
          width: Responsive.screenWidth(context),
          height: Responsive.screenHeight(context) * 0.053,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) => Container(
              margin: EdgeInsets.only(left: 10),
              alignment: Alignment.center,
              width: Responsive.screenWidth(context) * 0.073,
              height: Responsive.screenHeight(context) * 0.053,
              decoration: BoxDecoration(
                color: Theme.of(context).disabledColor.withOpacity(0.3),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                categories[index],
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontSize: 18,
                    ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

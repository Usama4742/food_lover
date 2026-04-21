import 'package:flutter/material.dart';

class CategoryText extends StatefulWidget {
  const CategoryText({
    super.key,
    required this.onSelectedCategory,
  });

  final Function(String) onSelectedCategory;

  @override
  State<CategoryText> createState() => _CategoryTextState();
}

int selectedCategory = 0;

class _CategoryTextState extends State<CategoryText> {
  List<String> categories = [
    'All',
    'Starters',
    'Burgers',
    'Pizza',
    'Chinese',
    'Bowl',
    'Hosomaki',
    'Salad',
    'Rice',
    'Drinks',
    'Sauces',
  ];

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15),
      height: screenHeight * 0.08,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        padding: EdgeInsets.all(4),
        itemBuilder: (context, index) {
          bool isSelected = selectedCategory == index;
          return Row(
            children: [
              InkWell(
                onTap: () {
                  setState(() {
                    selectedCategory = index;
                  });
                  widget.onSelectedCategory(categories[index]);
                },
                child: Text(
                  categories[index],
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: isSelected
                            ? Theme.of(context).colorScheme.primary
                            : Colors.grey,
                      ),
                ),
              ),
              SizedBox(width: 20),
            ],
          );
        },
      ),
    );
  }
}

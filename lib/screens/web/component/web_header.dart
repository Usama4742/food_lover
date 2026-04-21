import 'package:flutter/material.dart';

class WebHeader extends StatelessWidget {
  const WebHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return AppBar(
      titleSpacing: 10,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      // elevation: 2,
      // shadowColor: Colors.black.withOpacity(0.7),
      title: Row(
        children: [
          Image.asset(
            'assets/images/web_logo.png',
            height: 90,
          ),
          SizedBox(
            width: 200,
          ),
          Expanded(
            child: Container(
              width: screenWidth * 0.55,
              height: screenHeight * 0.0675,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  width: 1.5,
                  color: Theme.of(context).disabledColor,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8),
                child: TextField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(8),
                    suffixIcon: Icon(
                      Icons.location_on_outlined,
                      size: 23,
                    ),
                    hintText: 'Goal Masjid Sadiq Haveli, Punjab Pakistan',
                    hintMaxLines: 1,
                    hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .secondary
                            .withOpacity(0.99)),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 200,
          ),
          TextButton.icon(
            onPressed: () {},
            label: Text(
              'Add To Cart',
              style: TextStyle(
                color: Theme.of(context).colorScheme.secondary,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            icon: Icon(
              Icons.shopping_cart_outlined,
              size: 35,
              color: Theme.of(context).colorScheme.secondary,
            ),
          )
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class OrderPlacedScreen extends StatelessWidget {
  const OrderPlacedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Thanks for Placing Order!',
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
            SizedBox(height: 20),
            Lottie.asset(
              'assets/images/success.json',
              height: 350,
              fit: BoxFit.fill,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:food_lover/screens/web/component/category_button.dart';
import 'package:food_lover/screens/web/component/web_crousel.dart';
import 'package:food_lover/screens/web/component/web_header.dart';

class WebLayoutScreen extends StatefulWidget {
  const WebLayoutScreen({super.key});

  @override
  State<WebLayoutScreen> createState() => _WebLayoutState();
}

class _WebLayoutState extends State<WebLayoutScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            WebHeader(),
            SizedBox(height: 20),
            WebCarousel(),
            SizedBox(height: 20),
            CategoryButton(),
          ],
        ),
      ),
    );
  }
}

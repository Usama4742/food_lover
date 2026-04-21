import 'package:flutter/material.dart';

class PaymentCard extends StatelessWidget {
  const PaymentCard({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Card(
      color: theme.primaryColor.withOpacity(0.7),
      margin: EdgeInsets.symmetric(horizontal: 10),
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.only(
          left: 18,
          right: 18,
          top: 10,
          bottom: 10,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  color: Colors.amber,
                  height: 34,
                  width: 50,
                  child: Icon(
                    Icons.credit_card,
                    size: 34,
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(8),
                  child: Text(
                    '1234567890',
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                'Add Card',
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

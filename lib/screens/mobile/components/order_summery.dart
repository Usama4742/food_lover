import 'package:flutter/material.dart';

class OrderSummery extends StatelessWidget {
  const OrderSummery({
    super.key,
    required this.totalPrice,
  });

  final double totalPrice;

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Order:',
              style: theme.textTheme.titleMedium!.copyWith(
                color: theme.disabledColor,
              ),
            ),
            Text(
              ' Rs. $totalPrice',
              style: theme.textTheme.titleMedium!.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
        Divider(
          color: Theme.of(context).colorScheme.primary,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Delivery:',
              style: theme.textTheme.titleMedium!.copyWith(
                color: theme.disabledColor,
              ),
            ),
            Text(
              ' Rs. 500',
              style: theme.textTheme.titleMedium!.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
        Divider(
          color: Theme.of(context).colorScheme.primary,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Summary:',
              style: theme.textTheme.titleMedium!.copyWith(
                color: theme.disabledColor,
              ),
            ),
            Text(
              ' Rs. ${totalPrice + 500}',
              style: theme.textTheme.titleMedium!.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

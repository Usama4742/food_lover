import 'package:flutter/material.dart';
import 'package:food_lover/screens/mobile/components/address_card.dart';
import 'package:food_lover/screens/mobile/components/check_out_card.dart';
import 'package:food_lover/screens/mobile/components/order_summery.dart';
import 'package:food_lover/screens/mobile/components/payment_card.dart';

class CheckOutScreen extends StatefulWidget {
  const CheckOutScreen({
    super.key,
    required this.totalPrice,
  });

  final double totalPrice;

  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen> {
  double grandTotal = 0;
  @override
  void initState() {
    super.initState();
    grandTotal = widget.totalPrice;
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        centerTitle: true,
        title: Text(
          'Checkout',
          style: theme.textTheme.titleLarge,
        ),
        leading: Padding(
          padding: EdgeInsets.all(8),
          child: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back_ios_new,
              size: 20,
            ),
          ),
        ),
        shadowColor: Colors.black,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Shipping address',
                style: theme.textTheme.titleLarge!.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 7),
              AddressCard(),
              SizedBox(height: 17),
              Text(
                'Payment Method',
                style: theme.textTheme.titleLarge!.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 7),
              PaymentCard(),
              SizedBox(height: 17),
              Text(
                'Delivery Method',
                style: theme.textTheme.titleLarge!.copyWith(
                  color: theme.colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 7),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Card(
                    color: theme.primaryColor.withOpacity(0.7),
                    elevation: 5,
                    child: Padding(
                      padding: EdgeInsets.all(15),
                      child: Column(
                        children: [
                          Image.asset('assets/images/delivery.jpeg',
                              height: 45),
                          SizedBox(height: 10),
                          Text(
                            '2 - 3 hours',
                          ),
                        ],
                      ),
                    ),
                  ),
                  Card(
                    color: theme.primaryColor.withOpacity(0.7),
                    elevation: 5,
                    child: Padding(
                      padding: EdgeInsets.all(15),
                      child: Column(
                        children: [
                          Image.asset('assets/images/express.jpg', height: 45),
                          SizedBox(height: 10),
                          Text(
                            '1 - 1: 30 hours',
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: OrderSummery(
                  totalPrice: widget.totalPrice,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CheckOutCard(
        totalPrice: grandTotal,
        screen: 'checkout',
      ),
    );
  }
}

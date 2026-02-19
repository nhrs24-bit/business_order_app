
import 'package:flutter/material.dart';
import '../db/db_helper.dart';
import '../models/order_model.dart';

class AddOrderScreen extends StatefulWidget {
  @override
  _AddOrderScreenState createState() => _AddOrderScreenState();
}

class _AddOrderScreenState extends State<AddOrderScreen> {

  final name = TextEditingController();
  final phone = TextEditingController();
  final shirt = TextEditingController();
  final pant = TextEditingController();
  final advance = TextEditingController();

  double total = 0;
  double balance = 0;

  void calculate() {
    int s = int.tryParse(shirt.text) ?? 0;
    int p = int.tryParse(pant.text) ?? 0;
    double adv = double.tryParse(advance.text) ?? 0;

    total = s * 400 + p * 600;
    balance = total - adv;

    setState(() {});
  }

  void saveOrder() async {
    final order = Order(
      customerName: name.text,
      phone: phone.text,
      shirtQty: int.tryParse(shirt.text) ?? 0,
      pantQty: int.tryParse(pant.text) ?? 0,
      total: total,
      advance: double.tryParse(advance.text) ?? 0,
      balance: balance,
      status: "Booked",
    );

    await DBHelper.instance.insertOrder(order);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Order")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(controller: name, decoration: InputDecoration(labelText: "Customer Name")),
            TextField(controller: phone, decoration: InputDecoration(labelText: "Phone")),

            TextField(
              controller: shirt,
              decoration: InputDecoration(labelText: "Shirt Qty"),
              keyboardType: TextInputType.number,
              onChanged: (_) => calculate(),
            ),

            TextField(
              controller: pant,
              decoration: InputDecoration(labelText: "Pant Qty"),
              keyboardType: TextInputType.number,
              onChanged: (_) => calculate(),
            ),

            TextField(
              controller: advance,
              decoration: InputDecoration(labelText: "Advance"),
              keyboardType: TextInputType.number,
              onChanged: (_) => calculate(),
            ),

            SizedBox(height: 20),

            Text("Total ₹$total"),
            Text("Balance ₹$balance"),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: saveOrder,
              child: Text("Save Order"),
            )
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_apps/success.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'cart.dart';

class checkoutPage extends StatefulWidget {
  final double totalAmount;

  const checkoutPage({super.key, required this.totalAmount});

  @override
  State<checkoutPage> createState() => _checkoutPageState();
}

class _checkoutPageState extends State<checkoutPage> {
  String paymentMethod = "Card";

  final cardHolderController = TextEditingController();
  final cardNumberController = TextEditingController();
  final expiryController = TextEditingController();
  final cvvController = TextEditingController();
  String selectedCardType = "Credit Card";

  final upiIdController = TextEditingController();
  String selectedBank = "HDFC Bank";

  Future<void> _submitPayment() async {
    if (paymentMethod == "Card") {
      String cardNumber = cardNumberController.text.replaceAll(" ", "");
      if (cardHolderController.text.isEmpty ||
          cardNumber.length != 16 ||
          !RegExp(r'^\d{2}/\d{2}$').hasMatch(expiryController.text) ||
          !isFutureExpiry(expiryController.text) ||
          cvvController.text.length != 3) {
        Fluttertoast.showToast(msg: "Please fill valid card details.");
        return;
      }
    } else if (paymentMethod == "Upi" && upiIdController.text.isEmpty) {
      Fluttertoast.showToast(msg: "Please enter UPI ID.");
      return;
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('cart'); // or prefs.setString('cart', '[]');

    cartItems.clear(); // if you use a global cart list
    Fluttertoast.showToast(msg: "Payment Successful via $paymentMethod");

    Future.delayed(Duration(seconds: 1), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const successPage()),
      );
    });
  }

  bool isFutureExpiry(String expiry) {
    try {
      var parts = expiry.split('/');
      int month = int.parse(parts[0]);
      int year = int.parse('20${parts[1]}');

      if (month < 1 || month > 12) return false;
      DateTime now = DateTime.now();
      DateTime expDate = DateTime(year, month + 1);
      return expDate.isAfter(now);
    } catch (_) {
      return false;
    }
  }

  Widget _buildPaymentFields() {
    switch (paymentMethod) {
      case "Card":
        return Column(
          children: [
            DropdownButtonFormField<String>(
              value: selectedCardType,
              onChanged: (value) => setState(() => selectedCardType = value!),
              items: ["Credit Card", "Debit Card"]
                  .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                  .toList(),
              decoration: InputDecoration(labelText: "Card Type"),
            ),
            TextField(
              controller: cardHolderController,
              decoration: InputDecoration(labelText: "Card Holder Name"),
            ),
            TextField(
              controller: cardNumberController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(19),
                CardNumberFormatter()
              ],
              decoration: InputDecoration(labelText: "Card Number"),
            ),
            TextField(
              controller: expiryController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(4),
                ExpiryDateFormatter()
              ],
              decoration: InputDecoration(labelText: "Expiry (MM/YY)"),
            ),
            TextField(
              controller: cvvController,
              obscureText: true,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(3)
              ],
              decoration: InputDecoration(labelText: "CVV"),
            ),
          ],
        );
      case "Upi":
        return TextField(
          controller: upiIdController,
          decoration: InputDecoration(labelText: "UPI ID"),
        );
      case "Net Banking":
        return DropdownButtonFormField<String>(
          value: selectedBank,
          onChanged: (val) => setState(() => selectedBank = val!),
          items: ["HDFC Bank", "SBI", "ICICI", "Axis Bank", "Kotak"]
              .map((bank) => DropdownMenuItem(value: bank, child: Text(bank)))
              .toList(),
          decoration: InputDecoration(labelText: "Select Bank"),
        );
      case "Cash on Delivery":
        return Text("Your order will be shipped soon.\nNo UPI/card at the time of delivery.\nOnly cash is accepted.\nExpected delivery in 3–5 days.");
      default:
        return Container();
    }
  }

  Widget _buildPaymentOption(String title, String iconUrl, String value) {
    return RadioListTile<String>(
      title: Row(
        children: [
          Text(title),
          SizedBox(width: 10),
          Image.network(iconUrl, width: 30, height: 30),
        ],
      ),
      value: value,
      groupValue: paymentMethod,
      onChanged: (val) => setState(() => paymentMethod = val!),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE1F5FE),
      appBar: AppBar(
        title: Text('Payment', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: BackButton(color: Colors.white),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.indigo],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Total Amount: ₹${widget.totalAmount.toStringAsFixed(2)}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Divider(),
            _buildPaymentOption("Card", "https://cdn-icons-png.flaticon.com/512/9964/9964145.png", "Card"),
            _buildPaymentOption("Upi", "https://img.icons8.com/skeuomorphism/200/bhim.png", "Upi"),
            _buildPaymentOption("Net Banking", "https://cdn-icons-png.flaticon.com/512/4335/4335342.png", "Net Banking"),
            _buildPaymentOption("Cash on Delivery", "https://cdn-icons-png.flaticon.com/512/4290/4290854.png", "Cash on Delivery"),
            SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black54),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: _buildPaymentFields(),
                ),
              ),
            ),
            SizedBox(height: 12),
            InkWell(
              onTap: _submitPayment,
              borderRadius: BorderRadius.circular(100),
              child: Container(
                height: 45,
                width: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  gradient: LinearGradient(
                    colors: [Colors.blue, Colors.indigo],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Text('Pay', style: TextStyle(color: Colors.white, fontSize: 18)),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// Formatters
class CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    var digits = newValue.text.replaceAll(RegExp(r'\\D'), '');
    var buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      buffer.write(digits[i]);
      if ((i + 1) % 4 == 0 && i != digits.length - 1) buffer.write(' ');
    }
    return TextEditingValue(
      text: buffer.toString(),
      selection: TextSelection.collapsed(offset: buffer.length),
    );
  }
}

class ExpiryDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    var digits = newValue.text.replaceAll(RegExp(r'\\D'), '');
    var text = digits;
    if (digits.length >= 3) {
      text = '${digits.substring(0, 2)}/${digits.substring(2)}';
    }
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

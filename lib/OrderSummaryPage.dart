import 'package:flutter/material.dart';
import 'package:flutter_apps/cart.dart';
import 'package:flutter_apps/checkout.dart';

class OrderSummaryPage extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;
  final Map<String, String> shippingAddress;

  const OrderSummaryPage({
    super.key,
    required this.cartItems,
    required this.shippingAddress,
  });

  double calculateTotal() {
    double total = 0;
    for (var item in cartItems) {
      total += (item['price'] as num) * item['quantity'];
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    double total = calculateTotal();

    return Scaffold(
      backgroundColor: Color(0xFFE1F5FE),
      appBar: AppBar(
        leading: InkWell(
            onTap: () {
              // await saveCartToStorage();
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back,color: Colors.white)),
        title: Text('Order Summary',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 25),),
        flexibleSpace: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [Colors.blue, Colors.indigo],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight
              )
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              color: Color(0xFFE1F5FE),
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Address Section
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Shipping Address',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue[900],
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          shippingAddress['name'] ?? '',
                          style: const TextStyle(fontSize: 14),
                        ),
                        Text(
                          shippingAddress['address'] ?? '',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ),

                  // Change Button
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                      showAddressFormDialog(context);
                    },
                    child: Text(
                      'Change',
                      style: TextStyle(
                        color: Colors.blue[900],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

            ),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(item['image'], width: 50, height: 50, fit: BoxFit.contain),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item['name'], style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blue[900])),
                            Text('₹${item['price']} × ${item['quantity']}'),
                          ],
                        ),
                      ),
                      Text('₹${(item['price'] * item['quantity']).toStringAsFixed(2)}',style: TextStyle(fontWeight: FontWeight.bold,) ),
                    ],
                  ),
                );
              },
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16,color: Colors.blue[900])),
                Text('₹${total.toStringAsFixed(2)}', style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Container(
            color: Color(0xFFE1F5FE),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => checkoutPage(totalAmount: calculateTotal()),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.blue, Colors.indigo],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                    child: const Text(
                      "Place Order",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                )

              ],
            ),
          )
        ],
      ),
    );
  }
}

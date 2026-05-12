import 'package:flutter/material.dart';
import 'package:flutter_apps/HarryPotter.dart';
import 'package:flutter_apps/checkout.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'OrderSummaryPage.dart';

List<Map<String, dynamic>> cartItems = [];

Future<void> saveCartToStorage() async {
  final prefs = await SharedPreferences.getInstance();

  try {
    final encoded = jsonEncode(cartItems);
    print("Saving Cart JSON: $encoded");
    await prefs.setString('cart', encoded);
  } catch (e) {
    print("Error saving cart: $e");
  }
}


Future<void> loadCartFromStorage() async {
  final prefs = await SharedPreferences.getInstance();
  final data = prefs.getString('cart');
  debugPrint('RAW JSON from storage: $data');

  if (data != null) {
    try {
      final List decoded = jsonDecode(data);
      cartItems = List<Map<String, dynamic>>.from(decoded);

      for (var item in cartItems) {
        if (!item.containsKey('quantity') || item['quantity'] == null) {
          item['quantity'] = 1;
        }
      }
    } catch (e) {
      debugPrint('Error decoding cart: $e');
     cartItems = [];
    }
  }
}

double getTotal() {
  double total = 0;
  for (var item in cartItems) {
    total += (item['price'] as num ) * item['quantity'];
  }
  return total;
}

num getTotalItems() {
  num totalItems = 0;
  for (var item in cartItems) {
    totalItems += item['quantity'] ?? 1;
  }
  return totalItems;
}



void debugCartStorage() async {
  final prefs = await SharedPreferences.getInstance();
  print("Stored Cart JSON: ${prefs.getString('cart')}");
}


class cartPage extends StatefulWidget {
  cartPage({super.key});

  @override
  State<cartPage> createState() => _cartPageState();
}

class _cartPageState extends State<cartPage> {

  @override
  void initState() {
    super.initState();
    loadCartFromStorage().then((_) {
      debugCartStorage();
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFFE1F5FE),
      appBar: AppBar(
        leading: InkWell(
            onTap: () {
             // await saveCartToStorage();
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back,color: Colors.white)),
        title: Text('Cart',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 25),),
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
      body: cartItems.isEmpty
        ? const Center(
        child: Text(" Your cart is Empty"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                      itemCount: cartItems.length,
                      itemBuilder: (context,index){
                        final item = cartItems[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6
                          ),
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(10),
                                        child: Image.network(
                                          item['image'],
                                          width: 80,
                                          height: 80
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                item['name'],
                                                style: TextStyle(fontSize: 16, color: Colors.blue[900], fontWeight: FontWeight.bold),
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                '₹${(item['price'] as num).toStringAsFixed(2)}',
                                                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                              ),
                                              const SizedBox(height: 8),
                                              Row(
                                                children: [
                                                  _qtyButton((){
                                                    setState(() {
                                                      if(item['quantity']>1){
                                                        item['quantity']--;
                                                        saveCartToStorage();
                                                      }
                                                    });
                                                  },
                                                  Icons.remove),
                                                  Padding(
                                                      padding: const EdgeInsets.symmetric(horizontal: 12),
                                                    child: Text(item['quantity'].toString(),style: const TextStyle(fontSize: 16
                                                    ),
                                                    ),
                                                  ),
                                                  _qtyButton((){
                                                    setState(() {
                                                      item['quantity']++;
                                                      saveCartToStorage();
                                                    });
                                                  },
                                                  Icons.add),
                                                ],
                                              )
                                            ],
                                          )
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete_outline),
                                        onPressed: (){
                                          setState(() {
                                            cartItems.removeAt(index);
                                            saveCartToStorage();
                                          });
                                        },
                                      )
                                    ],
                                  )
                                ],
                              )
                            ),
                          ),
                        );
                      },
                  ),
                ),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16,vertical: 12),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      top: BorderSide(color: Colors.grey),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                       Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(2.0),
                                child: Text(
                                  '₹${(getTotal()).toStringAsFixed(2)}',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue[900],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${getTotalItems()} item(s)',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                          InkWell(
                            onTap: () {
                              showShippingDialog(context);
                            },
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 24),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(colors: [Colors.blue, Colors.indigo]),
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: const Text(
                                'Checkout',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.normal,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                ),
              ],
          )
    );
  }
  Widget _qtyButton(VoidCallback onPressed, IconData icon){
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap: onPressed,
        child: Padding(
            padding: const EdgeInsets.all(6),
          child: Icon(icon,size: 18),
        ),
      ),
    );
  }
}

// Add below your _cartPageState or at bottom of cart.dart
void showShippingDialog(BuildContext context) async {
  final prefs = await SharedPreferences.getInstance();
  final name = prefs.getString('shipping_name');
  final address = prefs.getString('shipping_address');

  if (name != null && address != null) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Use saved address?"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: $name"),
            SizedBox(height: 4),
            Text("Address: $address"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context, rootNavigator: true).pop(); // close dialog
              Future.microtask(() {
                Navigator.push(context, MaterialPageRoute(builder: (context) => OrderSummaryPage(cartItems: cartItems, shippingAddress: {'name':name,'address': address} )));
              });
            },
            child: Text("Yes"),
          ),

          TextButton(
            onPressed: () {
              Navigator.pop(context);
              showAddressFormDialog(context);
            },
            child: Text("Enter new address"),
          ),
        ],
      ),
    );
  } else {
    showAddressFormDialog(context);
  }
}

void showAddressFormDialog(BuildContext context) {

  TextEditingController nameController = TextEditingController();
  TextEditingController addressController = TextEditingController();

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text("Enter Shipping Address"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: nameController,
            decoration: InputDecoration(labelText: "Name"),
          ),
          TextField(
            controller: addressController,
            decoration: InputDecoration(labelText: "Address"),
            maxLines: 3,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () async {
            if (nameController.text.trim().isEmpty || addressController.text.trim().isEmpty) {
              Fluttertoast.showToast(msg: 'Please enter all fields!');
              return;
            }

            final prefs = await SharedPreferences.getInstance();
            await prefs.setString('shipping_name', nameController.text.trim());
            await prefs.setString('shipping_address', addressController.text.trim());

            Navigator.of(context, rootNavigator: true).pop(); // close dialog

            Fluttertoast.showToast(msg: 'Address Saved Successfully !');

              Navigator.of(context).push(MaterialPageRoute(builder: (context) => OrderSummaryPage(cartItems: cartItems, shippingAddress: {'name': nameController.text.trim(),'address': addressController.text.trim()} )));

          },

          child: Text("Submit"),
        ),
      ],
    ),
  );
}


import 'package:flutter/material.dart';
import 'package:flutter_apps/cart.dart';

class HarrypotterPage extends StatefulWidget {
  final String? name;
  final double? price;
  final String? image;
  final String? desc;
  final String? rating;
  final String? des;

  const HarrypotterPage({
    super.key,
    this.name,
    this.price,
    this.image,
    this.desc,
    this.rating,
    this.des
  });

  @override
  State<HarrypotterPage> createState() => _HarrypotterPageState();
}

class _HarrypotterPageState extends State<HarrypotterPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(color: Colors.white),
        title: Text(
          widget.name ?? 'Book Detail',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 25),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.indigo],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        color: const Color(0xFFE1F5FE),
        width: double.infinity,
        height: MediaQuery.of(context).size.height,
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: IntrinsicHeight(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    if (widget.image != null)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          widget.image!,
                          height: 450,
                          width: double.infinity,
                          errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 100),
                        ),
                      ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            widget.desc ?? '',
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const Icon(Icons.favorite, color: Colors.pinkAccent),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('₹${widget.price?.toStringAsFixed(2) ?? '0.00'}',
                            style: const TextStyle(color: Colors.pinkAccent, fontSize: 22)),
                        Row(
                          children: List.generate(
                            int.tryParse(widget.rating ?? '0') ?? 0,
                                (index) => const Icon(Icons.star_rounded, color: Color(0xFFFBC02D)),
                          ) +
                              List.generate(
                                5 - (int.tryParse(widget.rating ?? '0') ?? 0),
                                    (index) => const Icon(Icons.star_border_rounded, color: Colors.grey),
                              ),
                        ),
                      ],
                    ),
                    if (widget.des != null && widget.des!.isNotEmpty) ...[
                      const SizedBox(height: 30),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Description",
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.des!,
                        style: TextStyle(fontSize: 20, color: Colors.black87),
                        textAlign: TextAlign.justify,
                      ),
                    ],

                    const Spacer(),
                    Container(
                      height: 45,
                      width: 180,
                      margin: const EdgeInsets.only(top: 30, bottom: 20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Colors.blue, Colors.indigo]),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Center(
                        child: InkWell(
                          onTap: () async {
                            await loadCartFromStorage();

                            bool found = false;
                            for (var item in cartItems) {
                              if (item['name'] == widget.name) {
                                item['quantity'] += 1;
                                found = true;
                                break;
                              }
                            }
                            if (!found) {
                              cartItems.add({
                                "name": widget.name,
                                "price": widget.price,
                                "image": widget.image,
                                "quantity": 1,
                              });
                            }

                            await saveCartToStorage();
                            debugCartStorage();
                            Navigator.push(context, MaterialPageRoute(builder: (context) => cartPage()));
                          },
                          child: const Text(
                            'Add to Cart',
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

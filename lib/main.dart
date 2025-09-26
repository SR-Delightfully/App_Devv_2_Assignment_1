import 'package:flutter/material.dart';

void main() {
  // runApp(const Assignment1());
  // runApp(const Assignment2());
  // runApp(const Assignment3());
}

// Code relating to Assignment 1: Question 1
class Assignment1 extends StatelessWidget {
  const Assignment1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // debugShowCheckedModeBanner: false,
      home: Center(
        child: SizedBox(
          width: 524,
          child: MyCart(),
        ),
      ),
    );
  }
}

class MyCart extends StatefulWidget {
  const MyCart({super.key});

  @override
  State<MyCart> createState() => _MyCartState();
}

class _MyCartState extends State<MyCart> {
  final List<CartItemData> items = [
    CartItemData(name: "orange", desc: "XX Traders", price: 4.99),
    CartItemData(name: "raspberry", desc: "WXY Traders", price: 9.99),
    CartItemData(name: "grapes", desc: "AGR Traders", price: 11.99),
    CartItemData(name: "carrots", desc: "GAD Traders", price: 2.50),
  ];

  double get subtotal =>
      items.fold(0, (sum, i) => sum + i.price * i.qty);

  int get totalItems =>
      items.fold(0, (sum, i) => sum + i.qty);

  double get tax => subtotal * 0.14975;
  double get total => subtotal + tax;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text(
            "My Cart",
            style: TextStyle(
              color: Colors.deepOrangeAccent,
              fontWeight: FontWeight.bold,
              fontSize: 24.0,
            ),
          ),
        ),
      ),
      backgroundColor: Color(0xFFE2E2E2),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: items.map((item) {
                  return CartItem(
                    item: item,
                    onChanged: () => setState(() {}),
                  );
                }).toList(),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(42),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Subtotal ($totalItems items): ",
                      style: const TextStyle(color: Colors.black54, fontSize: 16),
                    ),
                    const SizedBox(width: 18),
                    Text(
                      "\$${subtotal.toStringAsFixed(2)}",
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ],
                ), //Sub Total
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text("Tax (15%): ", style: TextStyle(color: Colors.black54, fontSize: 16),),
                    const SizedBox(width: 18),
                    Text(
                      "\$${tax.toStringAsFixed(2)}",
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ],
                ), //Tax (13%)
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text(
                      "Cart Total: ",
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "\$${total.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ), //Cart Total
              ],
            ),
          ),
          Container(
            width: 225,
            height: 100,
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: totalItems == 0 ? null : () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                disabledBackgroundColor: Colors.redAccent,
                padding: const EdgeInsets.symmetric(vertical: 14),
                elevation: 6,
                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
              ),
              child: const Text(
                "Secure Checkout",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CartItem extends StatefulWidget {
  final CartItemData item;
  final VoidCallback onChanged;

  const CartItem({
    super.key,
    required this.item,
    required this.onChanged,
  });

  @override
  State<CartItem> createState() => _CartItemState();
}

class CartItemData {
  final String name;
  final String desc;
  final double price;
  int qty;

  CartItemData({
    required this.name,
    required this.desc,
    required this.price,
    this.qty = 0,
  });
}

class _CartItemState extends State<CartItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 450.0,
      margin: const EdgeInsets.all(10.0),
      padding: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 140,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(20.0),
                bottomLeft: Radius.circular(20.0),
              ),
              child: Image.asset(
                'assets/${widget.item.name}.jpg',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "${widget.item.name[0].toUpperCase()}${widget.item.name.substring(1)} - ${widget.item.desc}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "\$CAD ${widget.item.price}/2KG",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.remove_circle_outline,
                        color: Colors.redAccent,
                      ),
                      onPressed: () {
                        setState(() {
                          if (widget.item.qty > 0) widget.item.qty--;
                        });
                        widget.onChanged();
                      },
                    ),
                    Text(
                      widget.item.qty.toString(),
                      style: const TextStyle(fontSize: 16),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.add_circle_outline,
                        color: Colors.redAccent,
                      ),
                      onPressed: () {
                        setState(() {
                          widget.item.qty++;
                        });
                        widget.onChanged();
                      },
                    ),
                  ],
                )
              ],
            ),
          ),
          const SizedBox(width: 80),

        ],
      ),
    );
  }
}
// Code relating to Assignment 1: Question 2
class Assignment2 extends StatelessWidget {
  const Assignment2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // debugShowCheckedModeBanner: false,
      home: Center(
        child: SizedBox(
          width: 524,
          child: MyApartment(),
        ),
      ),
    );
  }
}

class MyApartment extends StatelessWidget {
  final List<ApartmentData> apartments = [
    ApartmentData(title: "Comfy Apartment", location: "Katowice", price: 350, rating: 4.0),
    ApartmentData(title: "Apartment with Study", location: "Katowice", price: 799, rating: 4.5),
    ApartmentData(title: "Luxurious Apartment", location: "Lachine", price: 1250, rating: 2.7),
    ApartmentData(title: "Homey Apartment", location: "Iles des Soeurs", price: 999, rating: 5.0),
  ];

  MyApartment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 4,
        title: const Center(
          child: Text(
            "Browse Apartments",
            style: TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.bold,
              fontSize: 24.0,
            ),
          ),
        ),
      ),
      backgroundColor: Colors.black54,
      body: SingleChildScrollView(
        child: Column(
          children: apartments.asMap().entries.map((entry) {
            int i = entry.key;
            ApartmentData apartment = entry.value;
            return _Apartment(
              apartment: apartment,
              imagePath: 'assets/apartment${i + 1}.jpg',
            );
          }).toList(),
        ),
      ),
    );
  }
}

class ApartmentData {
  final String title;
  final String location;
  final double price;
  final double rating;

  ApartmentData({
    required this.title,
    required this.location,
    required this.price,
    required this.rating,
  });
}

// Updated _Apartment widget
class _Apartment extends StatelessWidget {
  final ApartmentData apartment;
  final String imagePath;

  const _Apartment({super.key, required this.apartment, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              imagePath,
              height: 300,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      apartment.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      apartment.location,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),
                const Divider(color: Colors.white24, thickness: 1),
                const SizedBox(height: 8),

                // Bottom row: Price (left) and Rating (right)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "${apartment.price} \$",
                            style: const TextStyle(
                              color: Colors.deepPurple,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const TextSpan(
                            text: " per night",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          "${apartment.rating} / 5",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.star,
                          color: Colors.white,
                          size: 18,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


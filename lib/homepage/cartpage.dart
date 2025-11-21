import 'package:flutter/material.dart';
import 'package:signin_signup/homepage/payment.dart';
import 'package:signin_signup/homepage/menupage.dart'; // <-- replace with your actual MenuPage import

class CartPage extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;
  const CartPage({super.key, required this.cartItems});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // Helper to ensure every item has a 'quantity' key
  void _ensureQuantities() {
    for (var item in widget.cartItems) {
      if (item['quantity'] == null) item['quantity'] = 1;
    }
  }

  double _computeTotal() {
    double total = 0;
    for (var item in widget.cartItems) {
      final price = (item['price'] ?? 0).toDouble();
      final qty = (item['quantity'] ?? 1).toInt();
      total += price * qty;
    }
    return total;
  }

  @override
  void initState() {
    super.initState();
    _ensureQuantities();
  }

  @override
  Widget build(BuildContext context) {
    _ensureQuantities();
    final total = _computeTotal();

    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        elevation: 0,
        title: Text(
          "My Cart",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.add_shopping_cart, color: Colors.deepPurple,size:30,),
            onPressed: _showAddMorePopup,
            tooltip: "Add More",
          ),
        ],
      ),
      body: widget.cartItems.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_bag_outlined,
                size: 100, color: Colors.grey.shade400),
            SizedBox(height: 10),
            Text("Your cart is empty",
                style: TextStyle(fontSize: 18, color: Colors.grey.shade600)),
            SizedBox(height: 14),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => MenuPage()),
                );
              },
              icon: Icon(Icons.restaurant_menu),
              label: Text("Browse Menu"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orangeAccent,
              ),
            ),
          ],
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(12),
              itemCount: widget.cartItems.length,
              itemBuilder: (context, index) {
                final item = widget.cartItems[index];
                final name = (item['name'] ?? 'Item').toString();
                final image = (item['image'] ??
                    'https://via.placeholder.com/150')
                    .toString();
                final category = (item['category'] ?? '').toString();
                final price = (item['price'] ?? 0).toDouble();
                int quantity = (item['quantity'] ?? 1).toInt();

                return AnimatedContainer(
                  duration: Duration(milliseconds: 250),
                  margin: EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black12, blurRadius: 8, offset: Offset(0, 4))
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            image,
                            width: 88,
                            height: 88,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 88,
                              height: 88,
                              color: Colors.grey.shade200,
                              child: Icon(Icons.image_not_supported),
                            ),
                          ),
                        ),
                        SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(name,
                                  style: TextStyle(
                                      fontSize: 16, fontWeight: FontWeight.bold)),
                              SizedBox(height: 6),
                              Text(category,
                                  style: TextStyle(fontSize: 12, color: Colors.grey)),
                              SizedBox(height: 8),
                              Text("₹${price.toStringAsFixed(2)}  ×  $quantity",
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.green.shade700)),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            // quantity pill
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.orange.shade50,
                                borderRadius: BorderRadius.circular(25),
                                boxShadow: [
                                  BoxShadow(color: Colors.black12, blurRadius: 4)
                                ],
                              ),
                              child: Row(
                                children: [
                                  // MINUS
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        if (quantity > 1) {
                                          quantity -= 1;
                                          item['quantity'] = quantity;
                                        } else {
                                        }
                                      });
                                    },
                                    child: Icon(Icons.remove, size: 20, color: Colors.orange),
                                  ),
                                  SizedBox(width: 10),
                                  Text("$quantity",
                                      style: TextStyle(fontWeight: FontWeight.bold)),
                                  SizedBox(width: 10),
                                  // PLUS
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        quantity += 1;
                                        item['quantity'] = quantity;
                                      });
                                    },
                                    child: Icon(Icons.add, size: 20, color: Colors.green),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: Icon(Icons.delete_outline, color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  widget.cartItems.removeAt(index);
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 12, offset: Offset(0, -4))],
            ),
            child: Row(
              children: [
                // Total display
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Total Amount", style: TextStyle(color: Colors.grey.shade600)),
                      SizedBox(height: 6),
                      Text("₹${total.toStringAsFixed(2)}",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green)),
                    ],
                  ),
                ),
                TextButton.icon(
                  onPressed: _showAddMorePopup,
                  icon: Icon(Icons.add, color: Colors.orangeAccent),
                  label: Text("Add More", style: TextStyle(color: Colors.orangeAccent)),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    backgroundColor: Colors.orange.shade50,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),

                SizedBox(width: 12),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => PayMentPage()),
                    ).then((value) {
                      if (value == true) {
                        setState(() {
                          widget.cartItems.clear();
                        });
                      }
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      gradient: LinearGradient(colors: [Colors.orangeAccent, Colors.deepOrange]),
                      boxShadow: [BoxShadow(color: Colors.orange.withOpacity(0.3), blurRadius: 8, offset: Offset(0, 4))],
                    ),
                    child: Text("PAY", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  void _showAddMorePopup() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add More Items?", style: TextStyle(fontWeight: FontWeight.bold)),
          content: Text("Would you like to go to the menu and add more items to your cart?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent),
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => MenuPage()));
              },
              child: Text("Go to Menu"),
            )
          ],
        );
      },
    );
  }
}

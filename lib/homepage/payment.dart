import 'package:flutter/material.dart';
import 'package:signin_signup/homepage/apphomepage.dart';

class PayMentPage extends StatefulWidget {
  const PayMentPage({super.key});

  @override
  State<PayMentPage> createState() => _PayMentPageState();
}

class _PayMentPageState extends State<PayMentPage> {

  void _showSuccessPopup() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text("Order Placed!",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)),
          content: Text("Your order has been placed successfully 🎉"),
        );
      },
    );

    Future.delayed(Duration(seconds: 2), () {
      Navigator.pop(context);          // close popup
      Navigator.pop(context, true);    // return TRUE to CartPage → clear cart
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomePage()),
      );
    });
  }

  Widget paymentTile(String img, String title) {
    return GestureDetector(
      onTap: _showSuccessPopup,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 25, vertical: 12),
        padding: EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
                color: Colors.black12, blurRadius: 10, offset: Offset(0, 4))
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage(img),
              backgroundColor: Colors.transparent,
            ),
            SizedBox(width: 20),
            Text(title,
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
            Spacer(),
            Icon(Icons.arrow_forward_ios_rounded, size: 18),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.orangeAccent,
        title: Text("Payment Options",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        centerTitle: true,
      ),

      body: Column(
        children: [
          SizedBox(height: 40),
          Text("Preferred Payments",
              style: TextStyle(
                  fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black87)),
          SizedBox(height: 30),

          paymentTile(
              "https://img.icons8.com/?size=100&id=SZ8HYUgmLcNc&format=png",
              "Pay with GPay"),
          paymentTile(
              "https://img.icons8.com/?size=100&id=OYtBxIlJwMGA&format=png",
              "Pay with PhonePe"),
          paymentTile(
              "https://img.icons8.com/?size=100&id=ZNrFUmW32Syc&format=png",
              "Cash on Delivery"),

          Spacer(),

          Padding(
            padding: const EdgeInsets.only(bottom: 25),
            child: Text("Secure Payments • Fast Checkout",
                style: TextStyle(color: Colors.grey.shade700)),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'cartpage.dart';

List<Map<String, dynamic>> cartItems = [];

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  TextEditingController searchController = TextEditingController();
  String searchQuery = '';
  String selectedCategory = "All";

  final List<Map<String, dynamic>> allMenuItems = [
    {
      "name": "Chicken Noodles",
      "price": 100,
      "desc": "Life is better with a bowl of noodles.",
      "category": "Non-Veg",
      "rating": 5.0,
      "image": "https://images.pexels.com/photos/4223914/pexels-photo-4223914.jpeg"
    },
    {
      "name": "Chicken Biriyani",
      "price": 150,
      "desc": "Happiness is… a plate full of biryani",
      "category": "Non-Veg",
      "rating": 4.8,
      "image": "https://images.pexels.com/photos/6260921/pexels-photo-6260921.jpeg"
    },
    {
      "name": "Pizza",
      "price": 120,
      "desc": "Pizza: the circle of happiness",
      "category": "Veg",
      "rating": 4.4,
      "image": "https://images.pexels.com/photos/845812/pexels-photo-845812.jpeg"
    },
    {
      "name": "Burger",
      "price": 90,
      "desc": "Cheese, patty, perfection — repeat",
      "category": "Veg",
      "rating": 4.2,
      "image": "https://images.pexels.com/photos/1633578/pexels-photo-1633578.jpeg"
    },
    {
      "name": "Veg Sandwich",
      "price": 75,
      "desc": "Love layered with veggies",
      "category": "Veg",
      "rating": 4.1,
      "image": "https://images.pexels.com/photos/1600711/pexels-photo-1600711.jpeg"
    },
    {
      "name": "Butter Chicken",
      "price": 175,
      "desc": "Smooth, creamy, and irresistibly dreamy",
      "category": "Non-Veg",
      "rating": 4.9,
      "image": "https://media.istockphoto.com/id/1578992893/photo/butter-chicken-gravy-top-view.jpg?s=1024x1024&w=is&k=20&c=nUMd1p5uZ000DtZBIuyv-sDrzumodyzdvQH_D-xXGgE="
    },
    {
      "name": "Fish Fingers",
      "price": 175,
      "desc": "Crispy outside, tender inside",
      "category": "Non-Veg",
      "rating": 4.3,
      "image": "https://field-fare.com/wp-content/uploads/2021/08/Jumbo_Fish_Finger_hero-1-1024x683.jpg"
    },
    {
      "name": "Paneer Butter Masala",
      "price": 160,
      "desc": "Rich and creamy paneer delight",
      "category": "Veg",
      "rating": 4.7,
      "image": "https://images.unsplash.com/photo-1690401767645-595de0e0e5f8?q=80&w=1013&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
    },
    {
      "name": "Veg Fried Rice",
      "price": 90,
      "desc": "Flavorful rice tossed with veggies",
      "category": "Veg",
      "rating": 4.5,
      "image": "https://images.pexels.com/photos/3727196/pexels-photo-3727196.jpeg"
    },
    {
      "name": "Pasta",
      "price": 70,
      "desc": "From Italy, with love",
      "category": "Veg",
      "rating": 4.0,
      "image": "https://images.pexels.com/photos/1437267/pexels-photo-1437267.jpeg"
    },
    {
      "name": "Blue Mint Mojito",
      "price": 70,
      "desc": "Refreshing & cool",
      "category": "Beverage",
      "rating": 4.3,
      "image": "https://images.pexels.com/photos/30839489/pexels-photo-30839489.jpeg"
    },
    {
      "name": "Rose Milk",
      "price": 60,
      "desc": "Sweetness with a rosy twist",
      "category": "Beverage",
      "rating": 4.4,
      "image": "https://as2.ftcdn.net/v2/jpg/15/92/87/09/1000_F_1592870997_mUlc1wZyhSo3Mt2A6yG1heYI4alOW6Yv.jpg"
    },
    {
      "name": "Veg Momos",
      "price": 75,
      "desc": "Soft dumplings with veggie filling",
      "category": "Veg",
      "rating": 4.6,
      "image": "https://media.istockphoto.com/id/1748107051/photo/veg-steamed-momo-nepalese-traditional-dish-momo-stuffed-with-vegetables-and-then-cooked-and.jpg?s=1024x1024&w=is&k=20&c=MmDIim7rExiEFwXHt-pHK2XBN3rHJ1g98R4xiHuWaWo="
    },
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredItems = allMenuItems.where((item) {
      bool matchesSearch =
      item["name"].toLowerCase().contains(searchQuery.toLowerCase());
      bool matchesCategory =
          selectedCategory == "All" || item["category"] == selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: Color(0xFFFFF8E1),
      appBar: AppBar(
        backgroundColor: Colors.orange,
        elevation: 0,
        title:Text("Menu", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(22)),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding:EdgeInsets.all(12),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(2, 3))
                  ],
                ),
                child: TextField(
                  controller: searchController,
                  onChanged: (value) => setState(() => searchQuery = value),
                  decoration:InputDecoration(
                    border: InputBorder.none,
                    hintText: "Search delicious dishes...",
                    icon: Icon(Icons.search),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding:EdgeInsets.only(left: 12),
                children: ["All", "Veg", "Non-Veg", "Beverage"].map((cat) {
                  bool isSelected = selectedCategory == cat;

                  return GestureDetector(
                    onTap: () => setState(() => selectedCategory = cat),
                    child: Container(
                      margin:  EdgeInsets.only(right: 12),
                      padding: EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.orange : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(2, 2))
                        ],
                      ),
                      child: Text(
                        cat,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isSelected ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding:  EdgeInsets.only(bottom: 20),
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                final item = filteredItems[index];

                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(2, 3))
                    ],
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          item['image'],
                          width: 85,
                          height: 85,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item['name'],
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold)),
                            SizedBox(height: 4),
                            Text(
                              item['desc'],
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 6),
                            Row(
                              children: [
                                Icon(Icons.star, color: Colors.orange, size: 16),
                                SizedBox(width: 4),
                                Text(
                                  item['rating'].toString(),
                                  style: TextStyle(
                                      color: Colors.orange,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            SizedBox(height: 6),
                            Text(
                              "₹${item['price']}",
                              style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16),
                            ),
                          ],
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          cartItems.add(item);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  CartPage(cartItems: cartItems),
                            ),
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(12)),
                          child: Icon(Icons.add, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

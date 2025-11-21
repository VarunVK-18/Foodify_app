import 'dart:ui';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:signin_signup/homepage/AccountPage.dart';
import 'package:signin_signup/homepage/cartpage.dart';
import 'package:signin_signup/homepage/menupage.dart';
import 'package:signin_signup/homepage/settings.dart';
import 'package:signin_signup/screen/signin.dart';

List<Map<String, dynamic>> cartItemsList = [];

int getCartCount() {
  return cartItemsList.fold<int>(0, (sum, item) {
    final q = item['quantity'];
    final qi = (q is int) ? q : int.tryParse(q?.toString() ?? '') ?? 1;
    return sum + qi;
  });
}

void addToCart(Map<String, dynamic> newItem, BuildContext context) {
  final idx = cartItemsList.indexWhere((it) => it['name'] == newItem['name']);
  if (idx != -1) {
    cartItemsList[idx]['quantity'] =
        (cartItemsList[idx]['quantity'] ?? 1) + 1;
  } else {
    final copy = Map<String, dynamic>.from(newItem);
    copy['quantity'] = 1;
    cartItemsList.add(copy);
  }

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text("${newItem['name']} added to cart"),
      behavior: SnackBarBehavior.floating,
      duration: Duration(seconds: 1),
    ),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  int _selectedCategory = 0;
  int _activeBanner = 0;

  final List<String> _banners = [
    'https://images.pexels.com/photos/70497/pexels-photo-70497.jpeg',
    'https://images.pexels.com/photos/1437267/pexels-photo-1437267.jpeg',
    'https://images.pexels.com/photos/1640770/pexels-photo-1640770.jpeg',
  ];

  final List<Map<String, dynamic>> _categories = [
    {'name': 'All', 'icon': Icons.grid_view},
    {'name': 'Pizza', 'icon': Icons.local_pizza},
    {'name': 'Burger', 'icon': Icons.fastfood},
    {'name': 'Biryani', 'icon': Icons.rice_bowl},
    {'name': 'Drinks', 'icon': Icons.local_drink},
    {'name': 'Dessert', 'icon': Icons.icecream},
  ];

  final List<Map<String, dynamic>> _popular = [
    {
      'name': 'Chicken Biriyani',
      'image':
      'https://cdn.pixabay.com/photo/2022/11/18/05/40/biriyani-7599454_1280.jpg',
      'price': 150,
      'restaurant': 'Hot And Spice'
    },
    {
      'name': 'Cheese Pizza',
      'image':
      'https://images.pexels.com/photos/825661/pexels-photo-825661.jpeg',
      'price': 199,
      'restaurant': 'Casa Italiano'
    },
    {
      'name': 'Crispy Burger',
      'image':
      'https://images.pexels.com/photos/1639562/pexels-photo-1639562.jpeg',
      'price': 149,
      'restaurant': 'Burger Hub'
    },
    {
      'name': 'Paneer Wrap',
      'image':
      'https://images.pexels.com/photos/461198/pexels-photo-461198.jpeg',
      'price': 129,
      'restaurant': 'Veggie Delight'
    },
  ];

  final List<Map<String, dynamic>> _restaurants = [
    {
      'name': 'Spice Villa',
      'cuisine': 'Indian • North Indian',
      'rating': 4.5,
      'eta': '25 min',
      'fee': '₹40',
      'image':
      'https://cdn.pixabay.com/photo/2019/11/04/07/54/eat-4600446_1280.jpg'
    },
    {
      'name': 'Pizza Palace',
      'cuisine': 'Italian • Pizza',
      'rating': 4.6,
      'eta': '20 min',
      'fee': '₹30',
      'image':
      'https://cdn.pixabay.com/photo/2012/07/19/02/31/pizza-maker-52557_1280.jpg'
    },
    {
      'name': 'Burger Point',
      'cuisine': 'Fast Food',
      'rating': 4.3,
      'eta': '18 min',
      'fee': '₹25',
      'image':
      'https://images.pexels.com/photos/1633578/pexels-photo-1633578.jpeg'
    },
  ];

  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: Colors.white,
      child: ListView(
        padding: EdgeInsets.only(top: 10),
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepOrange.shade200, Colors.orange.shade100],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundImage: NetworkImage(
                      "https://cdn-icons-png.flaticon.com/512/2922/2922510.png"),
                ),
                SizedBox(height: 12),
                Text("Welcome to Foodify",
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text("Hungry? Let's eat!",
                    style: TextStyle(color: Colors.black54)),
              ],
            ),
          ),
          ListTile(
              leading: Icon(Icons.account_circle_outlined),
              title: Text("Account"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) =>
                          EditProfilePage(currentName: '', currentEmail: '')),
                );
              }),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("Settings"),
            onTap: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => SettingsPage())),
          ),
          ListTile(
              leading: Icon(Icons.logout),
              title: Text("Logout"),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => AppSignInScreeen()))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final cartCount = getCartCount();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        elevation: 4,
        title: Text(
          "Foodify",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
            color: Colors.white,
          ),
        ),centerTitle: true,
        actions: [
          Builder(builder: (context) {
            return IconButton(
              icon: Icon(Icons.menu, color: Colors.white),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            );
          }),
        ],
      ),
      endDrawer: _buildDrawer(),
      backgroundColor: isDark ? Colors.black : Colors.yellow.shade50,

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => CartPage(cartItems: cartItemsList)),
          ).then((_) => setState(() {}));
        },
        backgroundColor: Colors.orangeAccent,
        label: Text("Cart"),
        icon: Stack(
          children: [
            Icon(Icons.shopping_cart),
            if (cartCount > 0)
              Positioned(
                right: -6,
                top: -6,
                child: CircleAvatar(
                  radius: 9,
                  backgroundColor: Colors.white,
                  child: Text(
                    "$cartCount",
                    style: TextStyle(
                        fontSize: 11,
                        color: Colors.orangeAccent,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              )
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.orangeAccent,
        onTap: (i) {
          setState(() => _selectedIndex = i);
          if (i == 1) {
            Navigator.push(
                context, MaterialPageRoute(builder: (_) => MenuPage()));
          } else if (i == 2) {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => CartPage(cartItems: cartItemsList)));
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: "Menu"),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: "Cart"),
        ],
      ),

      body: _buildBody(isDark),
    );
  }

  Widget _buildBody(bool isDark) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _buildCategories(isDark)),
        SliverToBoxAdapter(child: _buildBanner()),
        SliverToBoxAdapter(child: _buildHotDeal()),
        SliverToBoxAdapter(child: Padding(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Text("Popular",
                    style:
                    TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Spacer(),
                TextButton(
                    onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => MenuPage()));
                    },
                    child: Text("View all"))
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(child: _buildPopularList(isDark)),
        SliverToBoxAdapter(child: Padding(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            child: Text("Restaurants Near You",style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          ),
        ),
        SliverList(delegate: SliverChildBuilderDelegate((context, index) =>
            Padding(
                    padding:
                    EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: _restaurantCard(_restaurants[index], isDark)),
            childCount: _restaurants.length,
          ),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 80)),
      ],
    );
  }

  Widget _buildCategories(bool isDark) {
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: _categories.length,
        itemBuilder: (context, i) {
          final cat = _categories[i];
          final selected = _selectedCategory == i;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = i),
            child: AnimatedContainer(
              duration: Duration(milliseconds: 300),
              margin: EdgeInsets.only(right: 12),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: selected
                    ? Colors.orangeAccent
                    : (isDark ? Colors.white10 : Colors.white),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 4))
                ],
              ),
              child: Row(
                children: [
                  Icon(cat['icon'],
                      color: selected ? Colors.white : Colors.deepOrange),
                  SizedBox(width: 8),
                  Text(
                    cat['name'],
                    style: TextStyle(
                      color:
                      selected ? Colors.white : (isDark ? Colors.white : Colors.black),
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBanner() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          CarouselSlider(
            items: _banners
                .map((b) => ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network(b,
                  width: double.infinity,
                  height: 150,
                  fit: BoxFit.cover),
            ))
                .toList(),
            options: CarouselOptions(
                height: 170,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.92,
                onPageChanged: (i, _) => setState(() => _activeBanner = i)),
          ),
          SizedBox(height: 10),
          Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                  _banners.length,
                      (i) => AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    width: _activeBanner == i ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color:
                      _activeBanner == i ? Colors.deepOrange : Colors.grey,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  )))
        ],
      ),
    );
  }

  Widget _buildHotDeal() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: _buildGlassCard(
        child: Row(
          children: [
            Icon(Icons.local_offer, size: 30, color: Colors.deepOrange),
            SizedBox(width: 12),
            Expanded(
                child: Text("🔥 Today's Special: 30% OFF on selected items",
                    style: TextStyle(
                        fontSize: 15, fontWeight: FontWeight.bold))),
            ElevatedButton(
              onPressed: () =>
                  Navigator.push(
                      context, MaterialPageRoute(builder: (_) => MenuPage())),
              style:
              ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent),
              child: Text("Order Now"),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildGlassCard({required Widget child}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(16),
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _buildPopularList(bool isDark) {
    return Container(
      height: 210,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: _popular.length,
        separatorBuilder: (_, __) => SizedBox(width: 12),
        itemBuilder: (context, i) => _popularCard(_popular[i], isDark),
      ),
    );
  }

  Widget _popularCard(Map<String, dynamic> item, bool isDark) {
    return Container(
      width: 170,
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[850] : Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 6))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Hero(
            tag: item['name'],
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
              child: Image.network(item['image'],
                  width: double.infinity, height: 110, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['name'], style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 6),
                Text(item['restaurant'],
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
                SizedBox(height: 8),
                Row(
                  children: [
                    Text("₹${item['price']}",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.green)),
                    Spacer(),
                    InkWell(
                      onTap: () {
                        addToCart(item, context);
                        setState(() {});
                      },
                      child: Container(
                        padding:
                        EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade400,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.add, color: Colors.white, size: 18),
                      ),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _restaurantCard(Map<String, dynamic> r, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[850] : Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.horizontal(left: Radius.circular(14)),
            child: Image.network(r['image'],
                width: 110, height: 110, fit: BoxFit.cover),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(r['name'],
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    SizedBox(height: 6),
                    Text(r['cuisine'],
                        style: TextStyle(color: Colors.grey, fontSize: 13)),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          padding:
                          EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                              color: Colors.green.shade700,
                              borderRadius: BorderRadius.circular(6)),
                          child: Row(children: [
                            Icon(Icons.star, size: 14, color: Colors.white),
                            SizedBox(width: 4),
                            Text("${r['rating']}",
                                style: TextStyle(color: Colors.white))
                          ]),
                        ),
                        SizedBox(width: 10),
                        Text(r['eta'], style: TextStyle(color: Colors.black54)),
                        SizedBox(width: 10),
                        Text(r['fee'], style: TextStyle(color: Colors.black54)),
                      ],
                    )
                  ]),
            ),
          )
        ],
      ),
    );
  }
}

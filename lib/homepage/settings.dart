import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:signin_signup/homepage/AccountPage.dart';
import 'package:signin_signup/homepage/payment.dart';
import 'package:signin_signup/screen/signin.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notificationsEnabled = true;
  File? userImageFile;
  String? userImagePath;
  String userName = "Varun Vk";
  String userEmail = "varun@email.com";

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userImagePath = prefs.getString('userImagePath');
      userName = prefs.getString('userName') ?? userName;
      userEmail = prefs.getString('userEmail') ?? userEmail;
      if (userImagePath != null) {
        userImageFile = File(userImagePath!);
      }
    });
  }

  Future<void> _saveImagePath(String path) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userImagePath', path);
  }

  Future<void> _pickImage() async {
    try {
      final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (picked != null) {
        setState(() {
          userImageFile = File(picked.path);
          userImagePath = picked.path;
        });
        await _saveImagePath(picked.path);
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  /// Save name/email changes
  Future<void> _saveProfileData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', userName);
    await prefs.setString('userEmail', userEmail);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
        backgroundColor: Colors.orangeAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(15),
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 30,
                  backgroundImage: userImageFile != null
                      ? FileImage(userImageFile!)
                      : NetworkImage(
                      'https://wallpapers.com/images/high/virat-kohli-in-sunglasses-yc8dfpcjssp3s4se.webp')
                  as ImageProvider,
                  child: Align(
                    alignment: Alignment.bottomRight,
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                          color: Colors.orange, shape: BoxShape.circle),
                      child: Icon(Icons.edit,
                          size: 18, color: Colors.white),
                    ),
                  ),
                ),
              ),
              title: Text(userName,
                  style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(userEmail),
              trailing: IconButton(
                icon: Icon(Icons.edit),
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditProfilePage(
                          currentName: userName, currentEmail: userEmail),
                    ),
                  );
                  if (result != null) {
                    setState(() {
                      userName = result['name'];
                      userEmail = result['email'];
                    });
                    await _saveProfileData();
                  }
                },
              ),
            ),
          ),
          SizedBox(height: 20),
          Text("General",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          SwitchListTile(
            value: notificationsEnabled,
            title: Text("Notifications"),
            secondary: Icon(Icons.notifications),
            onChanged: (val) => setState(() => notificationsEnabled = val),
          ),
          ListTile(
            leading: Icon(Icons.dark_mode),
            title: Text("Dark Mode"),
            trailing: Switch(value: false, onChanged: (val) {}),
          ),
          Divider(),
          Text("Account",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ListTile(
            leading: Icon(Icons.payment),
            title: Text("Payment Methods"),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => PayMentPage()));
            },
          ),
          ListTile(
            leading: Icon(Icons.history),
            title:  Text("Order History"),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.help_outline),
            title:  Text("Help & Support"),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text("Logout",
                style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => AppSignInScreeen()));
            },
          ),
        ],
      ),
    );
  }
}

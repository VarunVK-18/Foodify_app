import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:signin_signup/homepage/apphomepage.dart';
import 'package:signin_signup/screen/forgetpass.dart';
import 'package:signin_signup/screen/signup.dart';

class AppSignInScreeen extends StatefulWidget {
  const AppSignInScreeen({super.key});

  @override
  State<AppSignInScreeen> createState() => _AppSignInScreeenState();
}

class _AppSignInScreeenState extends State<AppSignInScreeen> {
  bool textVisible = true;
  final _signInFormKey = GlobalKey<FormState>();
  final TextEditingController userName = TextEditingController();
  final TextEditingController userPass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _signInFormKey,
          child: ListView(
            children: [
              SizedBox(
                height: 300,
                child: Image.asset("assets/png_images/login.png"),
              ),
              Padding(
                padding: EdgeInsets.all(20.0),
                child: Text(
                  "Sign In",
                  style: TextStyle(fontSize: 25.0, color: Colors.grey),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(18.0),
                child: TextFormField(
                  validator: (username) {
                    if (username == null || username.isEmpty) {
                      return "Enter Your Email";
                    }
                    return null;
                  },
                  controller: userName,
                  cursorColor: Colors.blueAccent,
                  decoration: InputDecoration(
                    hintText: "Enter Your Username",
                    labelText: "Username",
                    labelStyle: TextStyle(color: Colors.blueAccent),
                    prefixIcon:
                    Icon(Icons.account_circle, color: Colors.grey),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(18.0),
                child: TextFormField(
                  validator: (userpass) {
                    if (userpass == null || userpass.isEmpty) {
                      return "Enter The Password";
                    }
                    return null;
                  },
                  controller: userPass,
                  obscureText: textVisible,
                  cursorColor: Colors.blueAccent,
                  decoration: InputDecoration(
                    labelText: "Password",
                    labelStyle: TextStyle(color: Colors.blueAccent),
                    hintText: "Enter Your Password",
                    prefixIcon:
                    Icon(Icons.password_rounded, color: Colors.grey),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          textVisible = !textVisible;
                        });
                      },
                      icon: textVisible
                          ? Icon(Icons.visibility, color: Colors.grey)
                          : Icon(Icons.visibility_off,
                          color: Colors.grey),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20.0),
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(
                    top: 10, left: 20, right: 20, bottom: 10),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                  onPressed: () async {
                    if (_signInFormKey.currentState!.validate()) {
                      String email = userName.text.trim();
                      String password = userPass.text.trim();
                      try {
                        await FirebaseAuth.instance
                            .signInWithEmailAndPassword(
                          email: email,
                          password: password,
                        );
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>  HomePage()),
                        );
                      } on FirebaseAuthException catch (e) {
                        String message;
                        if (e.code == 'user-not-found') {
                          message = "No user found with this email.";
                        } else if (e.code == 'wrong-password') {
                          message = "Wrong password.";
                        } else {
                          message = "Login failed. Try again.";
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(message)),
                        );
                      }
                    }
                  },
                  child: Text(
                    "LOGIN",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 20, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AppForgetPass(),
                          ),
                        );
                      },
                      child: Text(
                        "Forget Password",
                        style: TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("New User?"),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AppSignUpScreen(),
                        ),
                      );
                    },
                    child: Text(
                      "Sign Up",
                      style: TextStyle(color: Colors.orange),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

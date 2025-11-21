import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:signin_signup/screen/signin.dart';
import 'package:signin_signup/homepage/apphomepage.dart';

class AppSignUpScreen extends StatefulWidget {
  const AppSignUpScreen({super.key});

  @override
  State<AppSignUpScreen> createState() => _AppSignUpScreenState();
}

class _AppSignUpScreenState extends State<AppSignUpScreen> {
  final _AppSignUpScreen = GlobalKey<FormState>();
  final TextEditingController username = TextEditingController();
  final TextEditingController mobno = TextEditingController();
  final TextEditingController userpass = TextEditingController();
  final TextEditingController Confpass = TextEditingController();
  bool Passtext = true;
  bool loading = false;

  Future<void> _signUp() async {
    if (_AppSignUpScreen.currentState!.validate()) {
      if (userpass.text.trim() != Confpass.text.trim()) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Passwords do not match")),
        );
        return;
      }

      setState(() => loading = true);

      try {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: username.text.trim(),
          password: userpass.text.trim(),
        );
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomePage()),
          );
        }
      } on FirebaseAuthException catch (e) {
        String message;
        if (e.code == 'weak-password') {
          message = "Password should be at least 6 characters.";
        } else if (e.code == 'email-already-in-use') {
          message = "Account already exists with this email.";
        } else if (e.code == 'invalid-email') {
          message = "Invalid email format.";
        } else {
          message = "Signup failed. Try again.";
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      } finally {
        setState(() => loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        backgroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: _AppSignUpScreen,
          child: ListView(
            children: [
              SizedBox(
                height: 250,
                child: Image.asset("assets/png_images/signup.png"),
              ),
              Padding(
                padding: EdgeInsets.only(left: 30, right: 30, bottom: 20),
                child: TextFormField(
                  controller: username,
                  validator: (username) {
                    if (username == null || username.isEmpty) {
                      return "Enter your Email ID";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: "Email",
                    labelText: "Enter Email",
                    labelStyle:  TextStyle(color: Colors.deepPurple),
                    contentPadding: EdgeInsets.symmetric(
                        vertical: 15.0, horizontal: 10.0),
                    prefixIcon:
                     Icon(Icons.mail_outline, color: Colors.grey),
                    focusedBorder: OutlineInputBorder(
                        borderSide:  BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(20.0)),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                ),
              ),
              Padding(
                padding:  EdgeInsets.only(left: 30, right: 30, bottom: 20),
                child: TextFormField(
                  keyboardType: TextInputType.number,
                  maxLength: 10,
                  controller: mobno,
                  validator: (mobno) {
                    if (mobno == null || mobno.isEmpty) {
                      return "Enter your 10-digit mobile number";
                    }
                    if (mobno.length != 10) {
                      return "Mobile number must be 10 digits";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: "Mobile Number",
                    labelText: "Enter Mobile Number",
                    labelStyle:  TextStyle(color: Colors.deepPurple),
                    contentPadding: EdgeInsets.symmetric(
                        vertical: 15.0, horizontal: 10.0),
                    prefixIcon: Icon(Icons.phone_android_rounded, color: Colors.grey),
                    focusedBorder: OutlineInputBorder(
                        borderSide:  BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(20.0)),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 30, right: 30, bottom: 10),
                child: TextFormField(
                  obscureText: Passtext,
                  maxLength: 8,
                  controller: userpass,
                  validator: (pass) {
                    if (pass == null || pass.isEmpty) {
                      return "Enter your password";
                    }
                    if (pass.length < 6) {
                      return "Password too short";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            Passtext = !Passtext;
                          });
                        },
                        icon: Passtext
                            ? Icon(Icons.visibility, color: Colors.grey)
                            : Icon(Icons.visibility_off,
                            color: Colors.grey)),
                    hintText: "Password",
                    labelText: "Enter Password",
                    labelStyle: TextStyle(color: Colors.deepPurple),
                    contentPadding: EdgeInsets.symmetric(
                        vertical: 15.0, horizontal: 10.0),
                    prefixIcon:
                    Icon(Icons.password_rounded, color: Colors.grey),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(20.0)),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 30, right: 30, bottom: 10),
                child: TextFormField(
                  obscureText: Passtext,
                  maxLength: 8,
                  controller: Confpass,
                  validator: (confirm) {
                    if (confirm == null || confirm.isEmpty) {
                      return "Re-enter your password";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            Passtext = !Passtext;
                          });
                        },
                        icon: Passtext
                            ? Icon(Icons.visibility, color: Colors.grey)
                            : Icon(Icons.visibility_off,
                            color: Colors.grey)),
                    hintText: "Confirm Password",
                    labelText: "Confirm Password",
                    labelStyle: TextStyle(color: Colors.deepPurple),
                    contentPadding: EdgeInsets.symmetric(
                        vertical: 15.0, horizontal: 10.0),
                    prefixIcon:
                    Icon(Icons.password_rounded, color: Colors.grey),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(20.0)),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 30, right: 30, top: 10),
                child: SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.0))),
                    onPressed: loading ? null : _signUp,
                    child: loading
                        ?  CircularProgressIndicator(color: Colors.white)
                        :  Text(
                      "Sign Up",
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already Have An Account"),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => AppSignInScreeen()),
                      );
                    },
                    child: Text(
                      "Sign In",
                      style: TextStyle(color: Colors.orange),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

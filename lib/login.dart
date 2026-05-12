import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'categories.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  bool obscurePassword = true;

  TextEditingController emailId = TextEditingController();
  TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Bookly",
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 30),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
                colors: [Colors.blue, Colors.indigo],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight),
          ),
        ),
        centerTitle: true,
        leading: InkWell(
            onTap: () => Navigator.pop(context),
            child: Icon(Icons.arrow_back, color: Colors.white)),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.menu_book_sharp, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          color: Color(0xFFE1F5FE),
          height: MediaQuery.of(context).size.height,
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 350),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    buildLabel("Email"),
                    buildInputField(emailId, "email/phone", Icons.person),
                    buildLabel("Password"),
                    buildInputField(password, "password", Icons.password_sharp, isPassword: true),
                    SizedBox(height: 30),
                    buildLoginButton(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Text(
        text,
        style: TextStyle(
            color: Colors.blue[900], fontWeight: FontWeight.w500, fontSize: 25),
      ),
    );
  }

  Widget buildInputField(
      TextEditingController controller,
      String hint,
      IconData icon, {
        bool isPassword = false,
      }) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Container(
        height: 40,
        width: 250,
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xFF000080)),
          borderRadius: BorderRadius.circular(15),
        ),
        child: TextField(
          controller: controller,
          obscureText: isPassword ? obscurePassword : false,
          obscuringCharacter: '*',
          style: TextStyle(fontSize: 14),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: Colors.blue[900]),
            suffixIcon: isPassword
                ? IconButton(
              icon: Icon(
                obscurePassword
                    ? Icons.visibility_off
                    : Icons.visibility,
                size: 20,
              ),
              onPressed: () {
                setState(() {
                  obscurePassword = !obscurePassword;
                });
              },
            )
                : null,
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          ),
        ),
      ),
    );
  }

  Widget buildLoginButton() {
    return InkWell(
      onTap: () async {
        final prefs = await SharedPreferences.getInstance();
        String? storedEmail = prefs.getString('email');
        String? storedPassword = prefs.getString('password');

        if (emailId.text.trim() == storedEmail &&
            password.text == storedPassword) {
          Fluttertoast.showToast(msg: 'Login Successful !');
          Future.delayed(Duration(seconds: 1), () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => CategoryScreen()),
            );
          });
        } else {
          Fluttertoast.showToast(msg: 'Login Failed !');
        }
      },
      child: Container(
        height: 50,
        width: 130,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          gradient: LinearGradient(colors: [Colors.blue, Colors.indigo]),
        ),
        child: Center(
          child: Text(
            'Login',
            style: TextStyle(
                color: Colors.white, fontWeight: FontWeight.normal, fontSize: 25),
          ),
        ),
      ),
    );
  }
}

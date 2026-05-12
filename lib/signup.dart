import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'categories.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final nameController = TextEditingController();
  final dobController = TextEditingController();
  final emailController = TextEditingController();
  final contactController = TextEditingController();

  String gender = '';
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  void _signUp() async {
    if (usernameController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty ||
        nameController.text.isEmpty ||
        dobController.text.isEmpty ||
        emailController.text.isEmpty ||
        contactController.text.isEmpty ||
        gender.isEmpty) {
      Fluttertoast.showToast(msg: 'Please fill in all fields !');
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      Fluttertoast.showToast(msg: 'Passwords do not match !');
      return;
    }

    // Save email and password
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('email', emailController.text.trim());
    await prefs.setString('password', passwordController.text);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => CategoryScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE1F5FE),
      appBar: AppBar(
        title: Text('Sign Up', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        leading: BackButton(color: Colors.white),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.indigo],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            padding: EdgeInsets.all(70),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                buildInputField("Username", usernameController),
                buildPasswordField("Password", passwordController, obscurePassword, () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                }),
                buildPasswordField("Confirm Password", confirmPasswordController, obscureConfirmPassword, () {
                  setState(() {
                    obscureConfirmPassword = !obscureConfirmPassword;
                  });
                }),
                buildInputField("Name", nameController),
                Row(
                  children: [
                    Text("Gender", style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blue[900]),),
                    Radio(
                      value: "M",
                      groupValue: gender,
                      onChanged: (val) {
                        setState(() {
                          gender = val!;
                        });
                      },
                    ),
                    Text("M",style: TextStyle(color: Colors.blue[900]),),
                    Radio(
                      value: "F",
                      groupValue: gender,
                      onChanged: (val) {
                        setState(() {
                          gender = val!;
                        });
                      },
                    ),
                    Text("F",style: TextStyle(color: Colors.blue[900]),),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6.0),
                  child: TextField(
                    controller: dobController,
                    readOnly: true,
                    style: TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      labelText: "DOB",
                      labelStyle: TextStyle(color: Colors.blue[900]),
                      contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.calendar_today),
                        onPressed: _selectDate,
                      ),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                buildInputField("Email ID", emailController),
                buildInputField("Contact", contactController),
                SizedBox(height: 20),
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.blue, Colors.indigo],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: ElevatedButton(
                    onPressed: _signUp,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                      shape: const StadiumBorder(),

                    ),
                    child: Text(
                      'Sign Up',
                      style: TextStyle(fontSize: 25, color: Colors.white, fontWeight: FontWeight.normal),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildInputField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextField(
        controller: controller,
        style: TextStyle(fontSize: 14),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.blue[900]),
          contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          border: OutlineInputBorder(),
        ),
      ),
    );
  }

  Widget buildPasswordField(String label, TextEditingController controller, bool isObscure, VoidCallback toggle) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextField(
        controller: controller,
        obscureText: isObscure,
        style: TextStyle(fontSize: 14),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.blue[900]),
          contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          border: OutlineInputBorder(),
          suffixIcon: IconButton(
            icon: Icon(isObscure ? Icons.visibility_off : Icons.visibility, size: 20),
            onPressed: toggle,
          ),
        ),
      ),
    );
  }
}

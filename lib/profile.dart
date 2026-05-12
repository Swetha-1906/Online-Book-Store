import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:typed_data';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Uint8List? _profileImageBytes;
  final ImagePicker _picker = ImagePicker();
  bool isEditing = false;
  bool _isLoading = true;

  final nameController = TextEditingController();
  final birthdayController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      setState(() {
        _profileImageBytes = bytes;
      });
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String encodedImage = base64Encode(bytes);
      await prefs.setString("profileImage", encodedImage);
    }
  }

  Future<void> saveProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("name", nameController.text);
    await prefs.setString("birthday", birthdayController.text);
    await prefs.setString("phone", phoneController.text);
    await prefs.setString("email", emailController.text);
    await prefs.setString("password", passwordController.text);

    setState(() {
      isEditing = false;
    });
  }

  Future<void> loadProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    final loadedName = prefs.getString("name") ?? "";
    final loadedBirthday = prefs.getString("birthday") ?? "";
    final loadedPhone = prefs.getString("phone") ?? "";
    final loadedEmail = prefs.getString("email") ?? "";
    final loadedPassword = prefs.getString("password") ?? "";
    final encodedImage = prefs.getString("profileImage");

    setState(() {
      nameController.text = loadedName;
      birthdayController.text = loadedBirthday;
      phoneController.text = loadedPhone;
      emailController.text = loadedEmail;
      passwordController.text = loadedPassword;

      if (encodedImage != null) {
        _profileImageBytes = base64Decode(encodedImage);
      }

      isEditing = false;
      _isLoading = false;
    });
  }
  Future<void> _selectBirthday() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.tryParse(_convertToDate(birthdayController.text)) ?? DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        birthdayController.text = "${picked.day.toString().padLeft(2, '0')}/"
            "${picked.month.toString().padLeft(2, '0')}/"
            "${picked.year}";
      });
    }
  }

  String _convertToDate(String birthday) {
    try {
      final parts = birthday.split('/');
      if (parts.length == 3) {
        final day = int.parse(parts[0]);
        final month = int.parse(parts[1]);
        final year = int.parse(parts[2]);
        return DateTime(year, month, day).toIso8601String();
      }
      return DateTime(2000).toIso8601String();
    } catch (e) {
      return DateTime(2000).toIso8601String();
    }
  }

  void editProfile() {
    setState(() {
      isEditing = true;
    });
  }

  Widget buildTextField(String label, IconData icon, TextEditingController controller,
      {bool obscure = false}) {
    bool isBirthdayField = label == "Birthday";

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 20.0),
      child: TextField(
        controller: controller,
        readOnly: !isEditing || isBirthdayField,
        obscureText: obscure,
        obscuringCharacter: '*',
        onTap: isEditing && isBirthdayField ? _selectBirthday : null,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.blue[900]),
          labelText: label,
          labelStyle: TextStyle(color: Colors.blue[900]),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Color(0xFFE1F5FE),
      body: Stack(
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.blue, Colors.indigo],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(260)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 100.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text(
                    nameController.text.isEmpty ? "Your Name" : nameController.text,
                    style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 120),
                  buildTextField("Name", Icons.person, nameController),
                  buildTextField("Birthday", Icons.calendar_today, birthdayController),
                  buildTextField("Phone", Icons.phone, phoneController),
                  buildTextField("Email", Icons.email, emailController),
                  buildTextField("Password", Icons.visibility, passwordController, obscure: true),
                  const SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.blue, Colors.indigo],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: ElevatedButton(
                      onPressed: isEditing ? saveProfile : editProfile,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: const StadiumBorder(),
                      ),
                      child: Text(
                        isEditing ? "Save" : "Edit Profile",
                        style: const TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
          Positioned(
            top: 130,
            left: MediaQuery.of(context).size.width / 2 - 50,
            child: Stack(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.indigo, width: 2.0),
                  ),
                  child: ClipOval(
                    child: _profileImageBytes != null
                        ? Image.memory(
                      _profileImageBytes!,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    )
                        : CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, size: 50, color: Colors.blue[900]),
                    ),
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.indigo, width: 1.5),
                      ),
                      child: const Icon(Icons.edit, size: 14, color: Colors.indigo),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

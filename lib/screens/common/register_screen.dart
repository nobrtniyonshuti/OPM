import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  String _selectedRole = "Farmer";
  bool _obscurePassword = true;

  // Colors
  final Color primaryGreen = const Color(0xFF2E7D32);
  final Color lightGreen = const Color(0xFFA5D6A7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              "Create Account",
              style: TextStyle(
                color: primaryGreen,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "Register to get started",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 30),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  // 1. Full Name
                  _buildTextField(Icons.person, "Full Name"),
                  const SizedBox(height: 20),

                  // 2. Email
                  _buildTextField(Icons.email, "Email"),
                  const SizedBox(height: 20),

                  // 3. Password
                  TextFormField(
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: "Password",
                      prefixIcon: Icon(Icons.lock, color: primaryGreen),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: primaryGreen,
                        ),
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                      ),
                      filled: true,
                      fillColor: lightGreen.withOpacity(0.25),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 4. Phone Number
                  _buildTextField(Icons.phone, "Phone Number"),
                  const SizedBox(height: 20),

                  // 5. Address
                  _buildTextField(Icons.location_on, "Address"),
                  const SizedBox(height: 20),

                  // 6. District
                  _buildTextField(Icons.map, "District"),
                  const SizedBox(height: 20),

                  // 7. Farm Size
                  _buildTextField(Icons.landscape, "Farm Size (in acres)"),
                  const SizedBox(height: 20),

                  // 8. Preferred Crop
                  _buildTextField(Icons.agriculture, "Preferred Crop"),
                  const SizedBox(height: 20),

                  // 9. Experience (years)
                  _buildTextField(Icons.school, "Farming Experience (years)"),
                  const SizedBox(height: 20),

                  // Role Selection
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: lightGreen.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: primaryGreen, width: 1),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedRole,
                        items: const [
                          DropdownMenuItem(
                            value: "Farmer",
                            child: Text("Farmer"),
                          ),
                          DropdownMenuItem(
                            value: "Extension Officer",
                            child: Text("Extension Officer"),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() => _selectedRole = value!);
                        },
                        icon: const Icon(Icons.arrow_drop_down),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Register Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () {
                        // Handle registration logic
                      },
                      child: const Text(
                        "REGISTER",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Login redirect
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Already have an account? "),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          "Login",
                          style: TextStyle(
                            color: primaryGreen,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to create TextFields
  Widget _buildTextField(IconData icon, String label) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: primaryGreen),
        filled: true,
        // ignore: deprecated_member_use
        fillColor: lightGreen.withOpacity(0.25),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}

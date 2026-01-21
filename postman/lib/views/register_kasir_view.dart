import 'package:flutter/material.dart';
import '../services/user.dart';
import '../widgets/alert.dart';

class RegisterKasirView extends StatefulWidget {
  const RegisterKasirView({super.key});

  @override
  State<RegisterKasirView> createState() => _RegisterKasirViewState();
}

class _RegisterKasirViewState extends State<RegisterKasirView> {
  final Color primaryPurple = const Color(0xFF7E57C2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        iconTheme: IconThemeData(color: primaryPurple),
        title: Text(
          "Register",
          style: TextStyle(
            color: primaryPurple,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF7E57C2), Color(0xFFEC407A)],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: const [
                  Icon(Icons.person_add_alt_1, color: Colors.white, size: 60),
                  SizedBox(height: 10),
                  Text(
                    "Tambahkan Pengguna",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    _input(name, "Nama", Icons.person),
                    _input(email, "Email", Icons.email),
                    _dropdownRole(),
                    _input(password, "Password", Icons.lock, obscure: true),

                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.save, color: Colors.white),
                        label: const Text(
                          "DAFTAR",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryPurple,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          elevation: 5,
                        ),
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            var data = {
                              "name": name.text,
                              "email": email.text,
                              "password": password.text,
                              "role": role,
                            };

                            var result = await user.registerUser(data);

                            bool success = result.status == true;

                            
                            AlertMessage().showAlert(
                              context,
                              success ? "Register berhasil 🎉" : result.message,
                              success,
                            );

                            if (success) {
                              
                              Future.delayed(const Duration(seconds: 2), () {
                                Navigator.pushReplacementNamed(
                                  context,
                                  '/login',
                                );
                              });
                            }
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _input(
    TextEditingController c,
    String label,
    IconData icon, {
    bool obscure = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: c,
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: primaryPurple),
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
        validator: (v) => v!.isEmpty ? "$label wajib diisi" : null,
      ),
    );
  }

  Widget _dropdownRole() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        value: role,
        decoration: InputDecoration(
          labelText: "Role",
          prefixIcon: Icon(Icons.badge, color: primaryPurple),
          filled: true,
          fillColor: Colors.grey.shade100,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
        items: roleChoice
            .map(
              (e) => DropdownMenuItem<String>(
                value: e,
                child: Row(
                  children: [
                    Icon(
                      e == "admin" ? Icons.admin_panel_settings : Icons.store,
                      size: 18,
                      color: primaryPurple,
                    ),
                    const SizedBox(width: 8),
                    Text(e),
                  ],
                ),
              ),
            )
            .toList(),
        onChanged: (String? v) {
          setState(() => role = v);
        },
        validator: (v) => v == null ? "Role wajib dipilih" : null,
      ),
    );
  }
}

UserService user = UserService();
final formKey = GlobalKey<FormState>();
TextEditingController name = TextEditingController();
TextEditingController email = TextEditingController();
TextEditingController password = TextEditingController();
List roleChoice = ["admin", "User"];
String? role;

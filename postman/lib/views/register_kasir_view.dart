import 'package:flutter/material.dart';
import '../services/user.dart';
import '../widgets/alert.dart';

class RegisterKasirView extends StatefulWidget {
  const RegisterKasirView({super.key});

  @override
  State<RegisterKasirView> createState() => _RegisterKasirViewState();
}

class _RegisterKasirViewState extends State<RegisterKasirView> {
  
  final Color bgDark = const Color(0xFF0F0F0F);
  final Color cardDark = const Color(0xFF1C1C1C);
  final Color brownAccent = const Color(0xFF9C5B2A);
  final Color textLight = Colors.white;
  final Color textSoft = Colors.white60;

  final _formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();

  final List<String> roleChoice = ["admin", "user"];
  String? role;

  final UserService user = UserService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgDark,
      appBar: AppBar(
        backgroundColor: bgDark,
        elevation: 0,
        centerTitle: true,
        title: Text("Register", style: TextStyle(color: textLight)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 26),
              decoration: BoxDecoration(
                color: cardDark,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  Icon(Icons.person_add, color: brownAccent, size: 60),
                  const SizedBox(height: 10),
                  Text(
                    "Tambahkan Pengguna",
                    style: TextStyle(
                      color: textLight,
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
                color: cardDark,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Form(
                key: _formKey,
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
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: brownAccent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        onPressed: _register,
                        child: const Text(
                          "DAFTAR",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Sudah punya akun? ",
                          style: TextStyle(color: textSoft),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacementNamed(
                                context, '/login');
                          },
                          child: Text(
                            "Login",
                            style: TextStyle(
                              color: brownAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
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
        style: TextStyle(color: textLight),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: textSoft),
          prefixIcon: Icon(icon, color: brownAccent),
          filled: true,
          fillColor: const Color(0xFF2A2A2A),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
        validator: (v) =>
            v == null || v.isEmpty ? "$label wajib diisi" : null,
      ),
    );
  }

  
  Widget _dropdownRole() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        value: role,
        dropdownColor: cardDark,
        style: TextStyle(color: textLight),
        decoration: InputDecoration(
          labelText: "Role",
          labelStyle: TextStyle(color: textSoft),
          prefixIcon: Icon(Icons.badge, color: brownAccent),
          filled: true,
          fillColor: const Color(0xFF2A2A2A),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
        items: roleChoice
            .map(
              (e) => DropdownMenuItem<String>(
                value: e,
                child: Text(
                  e,
                  style: TextStyle(color: textLight),
                ),
              ),
            )
            .toList(),
        onChanged: (v) => setState(() => role = v),
        validator: (v) => v == null ? "Role wajib dipilih" : null,
      ),
    );
  }

  
  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    final result = await user.registerUser({
      "name": name.text,
      "email": email.text,
      "password": password.text,
      "role": role,
    });

    AlertMessage().showAlert(
      context,
      result.message,
      result.status,
    );

    if (result.status == true) {
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pushReplacementNamed(context, "/login");
      });
    }
  }
}

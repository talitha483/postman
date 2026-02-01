import 'package:flutter/material.dart';
import 'package:postman/services/user.dart';
import 'package:postman/widgets/alert.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final UserService user = UserService();
  final formKey = GlobalKey<FormState>();

  final email = TextEditingController();
  final password = TextEditingController();

  bool loading = false;
  bool showPass = true;

  final Color bg = const Color(0xFF121212);
  final Color card = const Color(0xFF1E1E1E);
  final Color field = const Color(0xFF2A2A2A);
  final Color accent = const Color(0xFF9C5B2A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SingleChildScrollView(
        child: Column(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              child: Stack(
                children: [
                  Image.asset(
                    "assets/rotii.jpg",
                    height: 260,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    height: 260,
                    color: Colors.black.withOpacity(0.5),
                  ),
                  const Positioned.fill(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Welcome Back",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          "Login to your account",
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: card,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Form(
                key: formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: email,
                      style: const TextStyle(color: Colors.white),
                      decoration: _input("Email", Icons.email),
                      validator: (v) =>
                          v == null || v.isEmpty ? "Email wajib diisi" : null,
                    ),
                    const SizedBox(height: 15),

                    TextFormField(
                      controller: password,
                      obscureText: showPass,
                      style: const TextStyle(color: Colors.white),
                      decoration: _input(
                        "Password",
                        Icons.lock,
                        suffix: IconButton(
                          icon: Icon(
                            showPass
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Colors.white70,
                          ),
                          onPressed: () =>
                              setState(() => showPass = !showPass),
                        ),
                      ),
                      validator: (v) =>
                          v == null || v.isEmpty ? "Password wajib diisi" : null,
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: loading ? null : login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: accent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: loading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text(
                                "LOGIN",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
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

  InputDecoration _input(String hint, IconData icon, {Widget? suffix}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.white54),
      prefixIcon: Icon(icon, color: accent),
      suffixIcon: suffix,
      filled: true,
      fillColor: field,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
    );
  }

  /// ======================
  /// LOGIN LOGIC (FIXED)
  /// ======================
  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => loading = true);

    final result = await user.loginUser({
      "email": email.text,
      "password": password.text,
    });

    if (!mounted) return;
    setState(() => loading = false);

    if (result.status == true) {
      final prefs = await SharedPreferences.getInstance();

      final userData = result.data?["user"];

      prefs.setString(
        "user_name",
        userData?["nama_user"]?.toString() ?? "",
      );

      prefs.setString(
        "user_role",
        (userData?["role"] ?? "user").toString().toLowerCase(),
      );

      Navigator.pushReplacementNamed(context, "/dashboard");
    } else {
      AlertMessage().showAlert(
        context,
        result.message,
        false,
      );
    }
  }
}

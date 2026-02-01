import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:postman/widgets/bottom_nav.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({Key? key}) : super(key: key);

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  String name = "";
  String role = "user";

  static const Color orange = Color(0xFFB86A2A);
  static const Color dark = Color(0xFF0F0F0F);
  static const Color card = Color(0xFF1C1C1C);

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      name = prefs.getString("user_name") ?? "";
      role = prefs.getString("user_role") ?? "user";
    });
  }

  @override
  Widget build(BuildContext context) {
    final roleText = role.toLowerCase() == "admin" ? "admin" : "user";

    return Scaffold(
      backgroundColor: dark,
      body: SafeArea(
        child: Column(
          children: [
            _header(roleText),
            Expanded(child: _content()),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(0),
    );
  }

  
  Widget _header(String roleText) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: orange,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on, color: Colors.white, size: 18),
              const SizedBox(width: 6),
              const Text(
                "Jakarta, Indonesia",
                style: TextStyle(color: Colors.white),
              ),
              const Spacer(),
              _headerIcon(Icons.shopping_cart),
              const SizedBox(width: 8),
              _headerIcon(Icons.notifications),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            "Halo $name 👋",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            "Selamat anda terdaftar sebagai $roleText",
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 12),

          Container(
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: Colors.grey),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Cari kue favoritmu",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                Icon(Icons.tune, color: Colors.grey),
              ],
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _content() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Promo Spesial"),
          const SizedBox(height: 12),
          _promoCard(),
          const SizedBox(height: 24),
          _sectionTitle("Kategori"),
          const SizedBox(height: 12),
          _categories(),
          const SizedBox(height: 24),
          _sectionTitle("Kue Unggulan"),
          const SizedBox(height: 12),
          _featuredRow(),
        ],
      ),
    );
  }

  
  Widget _promoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Waktu terbatas!",
                    style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 6),
                const Text(
                  "Diskon kue pilihan",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text("Hingga 40%",
                    style: TextStyle(color: Colors.orange)),
                const SizedBox(height: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: orange,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text("Belanja sekarang",
                      style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              "assets/bakery.jpg",
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _categories() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _categoryItem("Cupcake", "assets/cupcake.jpg"),
        _categoryItem("Kue kering", "assets/cookies.jpg"),
        _categoryItem("Donat", "assets/dount.jpg"),
        _categoryItem("Roti", "assets/bread.jpg"),
      ],
    );
  }

  Widget _categoryItem(String title, String asset) {
    return Column(
      children: [
        ClipOval(
          child: Image.asset(
            asset,
            width: 56,
            height: 56,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 6),
        Text(title,
            style:
                const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }

  
  Widget _featuredRow() {
    return Row(
      children: [
        _productCard("Lapis legit", "assets/lapislegitt.jpg"),
        const SizedBox(width: 12),
        _productCard("Brownies coklat", "assets/brownies.jpg"),
      ],
    );
  }

  Widget _productCard(String title, String asset) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: card,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                asset,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),
            Text(title,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Row(
              children: [
                Icon(Icons.star, size: 14, color: Colors.orange),
                SizedBox(width: 4),
                Text("4.8",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  
  static Widget _headerIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }

  Widget _sectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
        const Text("Lihat semua",
            style: TextStyle(color: Colors.white54)),
      ],
    );
  }
}

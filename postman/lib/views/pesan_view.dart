import 'package:flutter/material.dart';
import 'package:postman/widgets/bottom_nav.dart';

class PesanView extends StatefulWidget {
  const PesanView({super.key});

  @override
  State<PesanView> createState() => _PesanViewState();
}

class _PesanViewState extends State<PesanView> {
  
  final Color bgDark = const Color(0xFF0F0F0F);
  final Color cardDark = const Color(0xFF1C1C1C);
  final Color brownAccent = const Color(0xFF9C5B2A);
  final Color textLight = Colors.white;
  final Color textSoft = Colors.white60;


  String formatRupiah(int value) {
    return "Rp${value.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    )}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgDark,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: bgDark,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          "Orders",
          style: TextStyle(
            color: textLight,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
            fontSize: 18,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _orderCard(
            status: "Completed",
            statusColor: Colors.green,
            namaProduk: "Chocolate Croissant",
            toko: "Sweet Oven Bakery",
            jumlah: 2,
            total: formatRupiah(18000),
            asset: "assets/croissant.jpg",
          ),
          _orderCard(
            status: "On Delivery",
            statusColor: Colors.orange,
            namaProduk: "Red Velvet Cake",
            toko: "Sweet Oven Bakery",
            jumlah: 1,
            total: formatRupiah(25000),
            asset: "assets/cake.jpg",
          ),
          _orderCard(
            status: "Preparing",
            statusColor: Colors.blueAccent,
            namaProduk: "Sourdough Bread",
            toko: "Sweet Oven Bakery",
            jumlah: 3,
            total: formatRupiah(32000),
            asset: "assets/sourdough.jpg",
          ),
        ],
      ),

      bottomNavigationBar: BottomNav(1),
    );
  }

  Widget _orderCard({
    required String status,
    required Color statusColor,
    required String namaProduk,
    required String toko,
    required int jumlah,
    required String total,
    required String asset,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardDark,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                toko,
                style: TextStyle(
                  color: textLight,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

        
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  asset,
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Icon(
                    Icons.cake,
                    color: brownAccent,
                    size: 42,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      namaProduk,
                      style: TextStyle(
                        color: textLight,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "$jumlah item",
                      style: TextStyle(
                        color: textSoft,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                total,
                style: TextStyle(
                  color: brownAccent,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: brownAccent,
                ),
                child: const Text(
                  "View Detail",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:postman/controllers/cartProvider.dart';
import 'package:postman/models/cart.dart';
import 'package:postman/models/movie_model.dart';
import 'package:postman/services/DBHelper.dart';
import 'package:postman/services/movie.dart';
import 'package:postman/widgets/bottom_nav.dart';
import 'package:badges/badges.dart' as badges;

class PesanView extends StatefulWidget {
  const PesanView({super.key});

  @override
  State<PesanView> createState() => _PesanViewState();
}

class _PesanViewState extends State<PesanView> {
  final DBHelper dBHelper = DBHelper();
  final CartProvider cartProvider = CartProvider();
  final ProdukServices produkServices = ProdukServices();

  List? produk;

  @override
  void initState() {
    super.initState();
    getProduk();
    updateCount();
  }

  void getProduk() async {
    var result = await produkServices.getBarangUser();
    setState(() {
      produk = result.data;
    });
  }

  void updateCount() async {
    await cartProvider.getData();
    setState(() {
      cartProvider.counter = cartProvider.cart.length;
    });
  }

  void saveData(int index) async {
    if (produk == null) return;

    var detail = await dBHelper.getCartListDetail(index);
    var qty = 0;

    if (detail.isNotEmpty) {
      qty = detail[0].quantity;
    }

    var item = produk![index] as BarangModel;

    dBHelper
        .insert(
          Cart(
            id: index,
            id_barang: item.id.toString(),
            title: item.namaBarang,
            voteaverage: 0,
            overview: item.deskripsi,
            quantity: qty + 1,
            posterpath: item.image ?? "",
          ),
        )
        .then((value) {
          updateCount();
          debugPrint('Product Added to cart');
        });
  }

  final Color bgDark = const Color(0xFF0F0F0F);
  final Color cardDark = const Color(0xFF1C1C1C);
  final Color brownAccent = const Color(0xFF9C5B2A);
  final Color textLight = Colors.white;
  final Color textSoft = Colors.white60;

  String formatRupiah(num value) {
    return "Rp${value.toStringAsFixed(0).replaceAllMapped(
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
          ),
        ),

        actions: [
          badges.Badge(
            badgeContent: ListenableBuilder(
              listenable: cartProvider,
              builder: (context, child) {
                return Text(
                  cartProvider.cart.isEmpty ? '0' : '${cartProvider.counter}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
            position: badges.BadgePosition.topEnd(top: 0, end: 2),
            child: IconButton(
              onPressed: () {
                Navigator.pushNamed(context, "/cartScreen");
              },
              icon: const Icon(Icons.shopping_cart, color: Colors.white),
            ),
          ),
          const SizedBox(width: 20.0),
        ],
      ),

      body: produk == null
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: produk!.length,
              itemBuilder: (context, index) {
                var item = produk![index] as BarangModel;

                return _orderCard(
                  index: index,
                  status: "Available",
                  statusColor: Colors.green,
                  namaProduk: item.namaBarang ?? "-",
                  toko: "My Store",
                  jumlah: item.stok ?? 0,
                  total: formatRupiah(item.harga ?? 0),
                  imageUrl: item.image ?? "",
                );
              },
            ),

      bottomNavigationBar: BottomNav(1),
    );
  }

  Widget _orderCard({
    required int index,
    required String status,
    required Color statusColor,
    required String namaProduk,
    required String toko,
    required int jumlah,
    required String total,
    required String imageUrl,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardDark,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(toko, style: TextStyle(color: textLight)),
              Text(status, style: TextStyle(color: statusColor)),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  imageUrl,
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 70,
                    height: 70,
                    color: cardDark,
                    child: const Icon(
                      Icons.image_not_supported,
                      color: Colors.white38,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      namaProduk,
                      style: TextStyle(
                        color: textLight,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Stok: $jumlah",
                      style: TextStyle(color: textSoft, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // ✅ DIPERBAIKI: bungkus Flexible agar tidak overflow
              Flexible(
                child: Text(
                  total,
                  style: TextStyle(color: brownAccent),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),

              Row(
                mainAxisSize: MainAxisSize.min, // ✅ agar Row tombol tidak melebar
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: brownAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      saveData(index);
                    },
                    child: const Text("Add to Cart"),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Detail"),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
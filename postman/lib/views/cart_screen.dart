import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:postman/controllers/cartProvider.dart';
import 'package:postman/services/DBHelper.dart';
import 'package:postman/services/transaksi_service.dart';
import 'package:postman/widgets/alert.dart';
import 'package:postman/widgets/tombol_plus_minus.dart';

class CartScreenView extends StatefulWidget {
  const CartScreenView({super.key});

  @override
  State<CartScreenView> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreenView> {
  var dBHelper = DBHelper();
  final cartProvider = CartProvider();

  // ✅ Tema gelap sesuai PesanView
  final Color bgDark = const Color(0xFF0F0F0F);
  final Color cardDark = const Color(0xFF1C1C1C);
  final Color brownAccent = const Color(0xFF9C5B2A);
  final Color textLight = Colors.white;
  final Color textSoft = Colors.white60;

  void updateCount() async {
    await cartProvider.getData();
    setState(() {
      cartProvider.counter = cartProvider.cart.length;
    });
  }

  @override
  void initState() {
    super.initState();
    updateCount();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgDark,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: bgDark,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          "Cart",
          style: TextStyle(color: textLight, fontWeight: FontWeight.w600),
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
              onPressed: () {},
              icon: const Icon(Icons.shopping_cart, color: Colors.white),
            ),
          ),
          const SizedBox(width: 20.0),
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: ListenableBuilder(
              listenable: cartProvider,
              builder: (context, child) {
                if (cartProvider.cart.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_cart_outlined,
                            size: 80, color: textSoft),
                        const SizedBox(height: 16),
                        Text(
                          'Cart masih kosong',
                          style: TextStyle(
                            color: textSoft,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  shrinkWrap: true,
                  itemCount: cartProvider.cart.length,
                  itemBuilder: (context, index) {
                    var item = cartProvider.cart[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: cardDark,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          // Gambar produk
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              item.posterpath ?? "",
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                width: 70,
                                height: 70,
                                color: const Color(0xFF2C2C2C),
                                child: const Icon(
                                  Icons.image_not_supported,
                                  color: Colors.white38,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          // Nama produk
                          Expanded(
                            child: Text(
                              item.title ?? "-",
                              style: TextStyle(
                                color: textLight,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),

                          const SizedBox(width: 8),

                          // Tombol +/-
                          Column(
                            children: [
                              PlusMinusButtons(
                                addQuantity: () {
                                  cartProvider.addQuantity(item.id!);
                                },
                                deleteQuantity: () {
                                  cartProvider.deleteQuantity(item.id!);
                                },
                                text: item.quantity.toString(),
                              ),
                              // Tombol hapus
                              GestureDetector(
                                onTap: () {
                                  dBHelper.deleteCartItem(item.id!);
                                  cartProvider.removeItem(item.id!);
                                  cartProvider.removeCounter();
                                },
                                child: Icon(
                                  Icons.delete_outline,
                                  color: Colors.red.shade400,
                                  size: 22,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        tooltip: "Checkout",
        backgroundColor: brownAccent,
        foregroundColor: Colors.white,
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        onPressed: () async {
          if (cartProvider.cart.isEmpty) {
            AlertMessage().showAlert(context, "Cart masih kosong!", false);
            return;
          }
          print("heloooo ${ cartProvider.cart[0].id_barang}");

          List dataList = cartProvider.cart.map((i) {
            return {
              "barang_id": int.tryParse(i.id_barang ?? "0") ?? 0,
              "qty": i.quantity,
            };
          }).toList();

          var data = {"pesan": dataList};

          print("=== CHECKOUT DATA: $data ==="); // debug

          var result = await TransaksiService().saveToDB(data);

          if (result.status == true) {
            AlertMessage().showAlert(context, "Berhasil checkout!", true);
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/history',
              (Route<dynamic> route) => false,
            );
          } else {
            AlertMessage().showAlert(context, result.message, false);
          }
        },
        icon: const Icon(Icons.shopping_cart_checkout_rounded),
        label: const Text("Checkout"),
      ),
    );
  }
}
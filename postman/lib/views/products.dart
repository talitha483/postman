import 'package:flutter/material.dart';
import 'package:postman/models/response_data_list.dart';
import 'package:postman/services/movie.dart';
import 'package:postman/views/tambah_movie_view.dart';
import 'package:postman/widgets/bottom_nav.dart';

class ProductsView extends StatefulWidget {
  const ProductsView({super.key});

  @override
  State<ProductsView> createState() => _ProductsViewState();

  static const Color bgBlack = Color(0xFF0F0F0F);
  static const Color cardDark = Color(0xFF1C1C1C);
  static const Color orange = Color(0xFFF48632);
}

class _ProductsViewState extends State<ProductsView> {
  ProdukServices movie = ProdukServices();
  List? film;

  @override
  void initState() {
    super.initState();
    getFilm();
  }

  Future<void> getFilm() async {
    try {
      ResponseDataList res = await movie.getbarang();

      if (res.status == true) {
        setState(() {
          film = res.data;
        });
      } else {
        setState(() {
          film = [];
        });
      }
    } catch (e) {
      print("Error ambil data: $e");
      setState(() {
        film = [];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ProductsView.bgBlack,

      appBar: AppBar(
        title: const Text(
          "Bakery",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: ProductsView.bgBlack,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      TambahMovieView(title: "Tambah Produk", item: null),
                ),
              );
              getFilm();
            },
            icon: const Icon(Icons.add, color: ProductsView.orange),
          ),
        ],
      ),

      body: film == null
          ? const Center(child: CircularProgressIndicator())
          : film!.isEmpty
              ? const Center(
                  child: Text(
                    "Belum ada produk",
                    style: TextStyle(color: Colors.white54),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: film!.length,
                  itemBuilder: (context, index) {
                    final item = film![index];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: ProductsView.cardDark,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [

                          /// IMAGE
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              item.image ?? "",
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 70,
                                height: 70,
                                color: Colors.black26,
                                child: const Icon(Icons.image, color: Colors.white),
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          /// TEXT
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.namaBarang ?? "",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 15,
                                  ),
                                ),

                                const SizedBox(height: 6),

                                Text(
                                  "Rp ${item.harga ?? 0}",
                                  style: const TextStyle(
                                    color: ProductsView.orange,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          /// MENU
                          PopupMenuButton(
                            color: Colors.white, // 🔥 FIX BIAR KELIHATAN
                            icon: const Icon(Icons.more_vert, color: Colors.white70),
                            onSelected: (value) {
                              if (value == "Update") {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => TambahMovieView(
                                      title: "Edit Produk",
                                      item: item,
                                    ),
                                  ),
                                ).then((_) => getFilm());
                              }

                              if (value == "Hapus") {
                                showDialog(
                                  context: context,
                                  builder: (_) => AlertDialog(
                                    backgroundColor: const Color(0xFF1C1C1C),
                                    title: const Text(
                                      "Konfirmasi",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    content: const Text(
                                      "Yakin ingin menghapus produk ini?",
                                      style: TextStyle(color: Colors.white70),
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text(
                                          "Batal",
                                          style: TextStyle(color: Colors.grey),
                                        ),
                                      ),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: ProductsView.orange,
                                          foregroundColor: Colors.black,
                                        ),
                                        onPressed: () async {
                                          await movie.deleteBarang(item.id!);
                                          Navigator.pop(context);
                                          getFilm();
                                        },
                                        child: const Text("Hapus"),
                                      ),
                                    ],
                                  ),
                                );
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: "Update",
                                child: Text(
                                  "Update",
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                              const PopupMenuItem(
                                value: "Hapus",
                                child: Text(
                                  "Hapus",
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),

      bottomNavigationBar: BottomNav(1),
    );
  }
}
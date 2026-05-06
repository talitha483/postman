import 'package:flutter/material.dart';
import 'package:postman/services/transaksi_service.dart';
import 'package:postman/widgets/bottom_nav.dart';
import 'package:postman/models/response_data_list.dart';

class HistoryView extends StatefulWidget {
  const HistoryView({super.key});

  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> {
  final TransaksiService transaksiService = TransaksiService();
  List? historyData;
  bool isLoading = true;

  // Tema sesuai desain aplikasi
  final Color bgDark = const Color(0xFF0F0F0F);
  final Color cardDark = const Color(0xFF1C1C1C);
  final Color textLight = Colors.white;
  final Color textSoft = Colors.white60;
  final Color brownAccent = const Color(0xFF9C5B2A);

  @override
  void initState() {
    super.initState();
    fetchHistory();
  }

  void fetchHistory() async {
    ResponseDataList res = await transaksiService.getHistory();
    if (res.status == true) {
      setState(() {
        historyData = res.data;
        isLoading = false;
      });
    } else {
      setState(() {
        historyData = [];
        isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(res.message)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgDark,
      appBar: AppBar(
        title: Text(
          "History Transaksi",
          style: TextStyle(color: textLight, fontWeight: FontWeight.w600),
        ),
        backgroundColor: bgDark,
        elevation: 0,
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : (historyData == null || historyData!.isEmpty)
              ? Center(
                  child: Text(
                    "Belum ada transaksi",
                    style: TextStyle(color: textSoft, fontSize: 16),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: historyData!.length,
                  itemBuilder: (context, index) {
                    var item = historyData![index];
                    List detail = item["detail"] ?? [];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: cardDark,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Order #${item["id_transaksi"]}",
                                style: TextStyle(
                                  color: textLight,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                item["tgl_transaksi"] ?? "",
                                style: TextStyle(color: textSoft, fontSize: 12),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Nama: ${item["nama_user"]}",
                            style: TextStyle(color: textSoft),
                          ),
                          const Divider(color: Colors.white24, height: 24),
                          if (detail.isEmpty)
                            Text(
                              "Tidak ada detail barang",
                              style: TextStyle(color: textSoft, fontStyle: FontStyle.italic),
                            )
                          else
                            ...detail.map((d) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        "${d["quantity"]}x ${d["nama_barang"]}",
                                        style: TextStyle(color: textLight),
                                      ),
                                    ),
                                    Text(
                                      "Rp ${d["harga_beli"]}",
                                      style: TextStyle(color: brownAccent, fontWeight: FontWeight.w600),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                        ],
                      ),
                    );
                  },
                ),
      bottomNavigationBar: BottomNav(2),
    );
  }
}
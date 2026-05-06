import 'package:flutter/material.dart';
import 'package:postman/models/user_login.dart';

class BottomNav extends StatefulWidget {
  int activePage;
  BottomNav(this.activePage, {super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  UserLogin userLogin = UserLogin();
  String? role;

  final Color bgDark = const Color(0xFF0F0F0F);
  final Color brownAccent = const Color(0xFF9C5B2A);
  final Color iconInactive = Colors.white54;
  final Color iconActive = const Color(0xFF9C5B2A);

  getDataLogin() async {
    var user = await userLogin.getUserLogin();
    if (user!.status != false) {
      setState(() {
        role = user.role;
      });
    } else {
      Navigator.popAndPushNamed(context, '/login');
    }
  }

  @override
  void initState() {
    super.initState();
    getDataLogin();
  }

  void getLink(int index) {
    if (role == "admin") {
      if (index == 0) {
        Navigator.pushReplacementNamed(context, '/dashboard');
      } else if (index == 1) {
        Navigator.pushReplacementNamed(context, '/products');
      }
    } else if (role == "user") {
      if (index == 0) {
        Navigator.pushReplacementNamed(context, '/dashboard');
      } else if (index == 1) {
        Navigator.pushReplacementNamed(context, '/pesan');
      } else if (index == 2) {
        Navigator.pushReplacementNamed(context, '/history');
      }
    }
  }

  BottomNavigationBar _buildNav(List<BottomNavigationBarItem> items) {
    return BottomNavigationBar(
      backgroundColor: bgDark,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
      currentIndex: widget.activePage,
      selectedItemColor: iconActive,
      unselectedItemColor: iconInactive,
      selectedFontSize: 12,
      unselectedFontSize: 12,
      onTap: getLink,
      items: items,
    );
  }

  @override
  Widget build(BuildContext context) {
    return role == "admin"
        ? _buildNav([
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Beranda',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.file_copy_rounded),
              label: 'Products',
            ),
          ])
        : role == "user"
        ? _buildNav([                          // ✅ diganti pakai _buildNav
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.card_giftcard_rounded),
              label: 'Pesan',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.history_rounded),
              label: 'History',
            ),
          ])
        : const SizedBox();
  }
}
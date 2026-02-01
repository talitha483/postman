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

  // 🎨 DARK BAKERY COLOR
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
        Navigator.pushReplacementNamed(context, '/movie');
      }
    } else if (role == "User") {
      if (index == 0) {
        Navigator.pushReplacementNamed(context, '/dashboard');
      } else if (index == 1) {
        Navigator.pushReplacementNamed(context, '/pesan');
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
    if (role == "admin") {
      return _buildNav([
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.file_copy_rounded),
          label: 'Product',
        ),
      ]);
    } else if (role == "User") {
      return _buildNav([
        const BottomNavigationBarItem(
          icon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.shopping_bag_rounded),
          label: 'Pesanan',
        ),
      ]);
    } else {
      return const SizedBox();
    }
  }
}

import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final String currentPage;

  const AppDrawer({Key? key, required this.currentPage}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.grey[300],
        child: Column(
          children: [
            // Header Drawer
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.grey[400]),
              child: SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 38,
                        backgroundImage: NetworkImage(
                          'https://i.pravatar.cc/150?img=33',
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'PENDAKI',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Let's Explore Together",
                      style: TextStyle(fontSize: 14, color: Colors.grey[100]),
                    ),
                  ],
                ),
              ),
            ),

            // Menu Items
            const SizedBox(height: 10),
            DrawerMenuItem(
              icon: Icons.home,
              title: 'Home',
              isSelected: currentPage == 'home',
              onTap: () {
                Navigator.pop(context); // Tutup drawer dulu
                if (currentPage != 'home') {
                  // Tunggu drawer tutup, baru navigate
                  Future.delayed(const Duration(milliseconds: 250), () {
                    Navigator.pushReplacementNamed(context, '/');
                  });
                }
              },
            ),
            DrawerMenuItem(
              icon: Icons.search,
              title: 'Search',
              isSelected: currentPage == 'search',
              onTap: () {
                Navigator.pop(context); // Tutup drawer dulu
                if (currentPage != 'search') {
                  // Tunggu drawer tutup, baru navigate
                  Future.delayed(const Duration(milliseconds: 250), () {
                    Navigator.pushReplacementNamed(context, '/search');
                  });
                }
              },
            ),
            const Divider(height: 30, thickness: 1),
            DrawerMenuItem(
              icon: Icons.info_outline,
              title: 'About',
              isSelected: false,
              onTap: () {
                Navigator.pop(context);
                _showAboutDialog(context);
              },
            ),
            const Spacer(),
            // Footer
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                'Version 1.0.0',
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Tentang PENDAKI'),
        content: const Text(
          'PENDAKI adalah aplikasi untuk mengeksplorasi gunung-gunung di Indonesia, khususnya di wilayah Malang dan sekitarnya.\n\nVersi 1.0.0',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }
}

class DrawerMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const DrawerMenuItem({
    Key? key,
    required this.icon,
    required this.title,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: isSelected ? Colors.grey[400] : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? Colors.white : Colors.black87,
          size: 26,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            fontSize: 16,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}

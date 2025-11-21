import 'package:flutter/material.dart';

class Berita extends StatefulWidget {
  const Berita({super.key});

  @override
  State<Berita> createState() => _BeritaState();
}

class _BeritaState extends State<Berita> {
  int currentIndex = 1; // karena halaman News

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      // ================= BODY =====================
      body: Column(
        children: [
          // ================= HEADER =====================
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFB47979), Color(0xFFF0B3B3)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Image.asset(
                'assets/logoo1.png',
                height: 45,
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.only(left: 20, top: 20, bottom: 10),
            child: Row(
              children: [
                Text(
                  "Hot News!!",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          // ================== LIST BERITA ===================
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 20),
              children: [
                beritaFullCard('assets/berita1.png'),
                beritaFullCard('assets/berita2.png'),
                beritaFullCard('assets/berita3.png'),
              ],
            ),
          ),
        ],
      ),

      // ======================= NAVBAR ===========================
      bottomNavigationBar: Container(
        height: 60,
        margin: const EdgeInsets.symmetric(horizontal: 25, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          gradient: const LinearGradient(
            colors: [Color(0xFFB47979), Color(0xFFF0B3B3)],
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            navButton(
              context: context,
              icon: Icons.home,
              label: "Home",
              active: currentIndex == 0,
              route: '/home',
            ),
            navButton(
              context: context,
              icon: Icons.article,
              label: "News",
              active: currentIndex == 1,
              route: '/news',
            ),
            navButton(
              context: context,
              icon: Icons.person,
              label: "Profile",
              active: currentIndex == 2,
              route: '/profile',
            ),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////////////
//                       NAV BUTTON                                
//////////////////////////////////////////////////////////////////////

Widget navButton({
  required BuildContext context,
  required IconData icon,
  required String label,
  required bool active,
  required String route,
}) {
  return GestureDetector(
    onTap: () {
      Navigator.pushReplacementNamed(context, route);
    },
    child: Container(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 6),
      margin: const EdgeInsets.symmetric(horizontal: 15),
      decoration: active
          ? BoxDecoration(
              color: const Color(0xFF3E4A48),
              borderRadius: BorderRadius.circular(100),
            )
          : null,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: active ? Colors.white : Colors.white70, size: 22),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              color: active ? Colors.white : Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
  );
}

//////////////////////////////////////////////////////////////////////
//                       CARD GAMBAR FULL                          
//////////////////////////////////////////////////////////////////////

Widget beritaFullCard(String imagePath) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 6,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.asset(
        imagePath,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    ),
  );
}
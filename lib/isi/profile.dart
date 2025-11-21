import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int currentIndex = 2; // Profile aktif

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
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

          const SizedBox(height: 20),

          // ============== FOTO BULAT ==============
          Center(
            child: profileBox(
              imagePath: "assets/foto.jpeg",
              boxWidth: 140,
              boxHeight: 140,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Owner Profile",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          // ============== LIST PROFILE ==============
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                profileCard(title: "Name: Shifa Zahra Novrisha"),
                profileCard(title: "Class: XI RPL 7"),
                profileCard(title: "School: SMK Telkom Malang"),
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
//                       FOTO BULAT                                
//////////////////////////////////////////////////////////////////////

Widget profileBox({
  required String imagePath,
  double boxWidth = 200,
  double boxHeight = 200,
}) {
  return Container(
    width: boxWidth,
    height: boxHeight,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 6,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: ClipOval(
      child: Image.asset(
        imagePath,
        fit: BoxFit.cover,
      ),
    ),
  );
}

//////////////////////////////////////////////////////////////////////
//                       PROFILE CARD                              
//////////////////////////////////////////////////////////////////////

Widget profileCard({required String title}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 5,
          offset: Offset(0, 3),
        ),
      ],
    ),
    child: Text(
      title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
    ),
  );
}
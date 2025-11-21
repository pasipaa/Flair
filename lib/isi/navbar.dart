import 'package:flutter/material.dart';

class AppNavbar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onChange;

  const AppNavbar({
    super.key,
    required this.currentIndex,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
          NavButton(
            icon: Icons.home,
            label: "Home",
            active: currentIndex == 0,
            route: '/home',
            onTap: () {
              onChange(0);
              Navigator.pushReplacementNamed(context, '/home');
            },
          ),
          NavButton(
            icon: Icons.article,
            label: "News",
            active: currentIndex == 1,
            route: '/news',
            onTap: () {
              onChange(1);
              Navigator.pushReplacementNamed(context, '/news');
            },
          ),
          NavButton(
            icon: Icons.person,
            label: "Profile",
            active: currentIndex == 2,
            route: '/profile',
            onTap: () {
              onChange(2);
              Navigator.pushReplacementNamed(context, '/profile');
            },
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////////////////////
//                       NAV BUTTON                                 //
//////////////////////////////////////////////////////////////////////

class NavButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final String route;
  final VoidCallback onTap;

  const NavButton({
    super.key,
    required this.icon,
    required this.label,
    required this.active,
    required this.route,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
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
}
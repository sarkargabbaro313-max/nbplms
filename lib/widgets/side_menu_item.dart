import 'package:flutter/material.dart';

class SideMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool active;
  final bool arrow;
  final VoidCallback? onTap;

  const SideMenuItem({
    super.key,
    required this.icon,
    required this.title,
    this.active = false,
    this.arrow = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: active
              ? const Color.fromRGBO(255, 255, 255, 0.08)
              : Colors.transparent,

          border: Border(
            bottom: const BorderSide(color: Color.fromRGBO(255, 255, 255, 0.1)),
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),

          child: Row(
            children: [
              Icon(icon, color: const Color(0xffd8b16d), size: 20),

              const SizedBox(width: 18),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ),

              if (arrow) const Icon(Icons.chevron_right, color: Colors.white70),
            ],
          ),
        ),
      ),
    );
  }
}

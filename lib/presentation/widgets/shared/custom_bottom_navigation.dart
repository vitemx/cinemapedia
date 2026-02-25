import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomBottomNavigation extends StatelessWidget {
  final int currentIndex;

  const CustomBottomNavigation({super.key, required this.currentIndex});

  void onTap(BuildContext context, int index) {
    if (index == currentIndex) return;

    context.go('/home/$index');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      margin: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.45),
        borderRadius: BorderRadius.circular(25),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final itemWidth = constraints.maxWidth / 3;

          return Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutBack,
                left: currentIndex * itemWidth,
                child: SizedBox(
                  width: itemWidth,
                  height: 70,
                  child: Center(
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: const BoxDecoration(
                        color: Color(0xFF1F0E46),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildItem(context, Icons.home, 0),
                  _buildItem(context, Icons.live_tv, 1),
                  _buildItem(context, Icons.favorite_outline, 2),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildItem(BuildContext context, IconData icon, int index) {
    final isActive = index == currentIndex;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(context, index),
        child: Center(
          child: AnimatedScale(
            duration: const Duration(milliseconds: 200),
            scale: isActive ? 1.2 : 1.0,
            child: Icon(icon, color: isActive ? Colors.white : Colors.white70),
          ),
        ),
      ),
    );
  }
}

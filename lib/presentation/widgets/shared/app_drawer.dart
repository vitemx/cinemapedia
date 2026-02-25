import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;

    return Drawer(
      child: Column(
        children: [
          Container(
            height: 200,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1F0E46), Color(0xFF1F0E46)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Center(
                child: Image.asset('assets/logo.png', height: 200, width: 200),
              ),
            ),
          ),
          //* Items
          _DrawerItem(
            icon: Icons.home_outlined,
            label: 'Inicio',
            onTap: () {
              context.go('/home/0');
            },
          ),

          _DrawerItem(
            icon: Icons.favorite_border,
            label: 'Favoritos',
            onTap: () {
              context.push('/favorites');
            },
          ),

          _DrawerItem(
            icon: Icons.person_outline,
            label: 'Perfil',
            onTap: () {
              context.push('/profile');
            },
          ),

          const Spacer(),

          const Divider(),

          _DrawerItem(
            icon: Icons.logout,
            label: 'Cerrar sesión',
            isDestructive: true,
            onTap: () {
              // logout logic
            },
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? Colors.red : Colors.white;

    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(label, style: TextStyle(color: color)),
      onTap: () {
        Navigator.pop(context); // cerrar drawer
        onTap();
      },
    );
  }
}

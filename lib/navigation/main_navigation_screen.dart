import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import '../config/theme/app_colors.dart';
import '../config/theme/app_dimensions.dart';

class MainNavigationScreen extends StatefulWidget {
  final bool isAdmin;
  final Widget child;

  const MainNavigationScreen({
    super.key,
    required this.isAdmin,
    required this.child,
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  List<_NavItem> get _navItems => widget.isAdmin
      ? [
    _NavItem(icon: Iconsax.home, label: 'Home', path: '/admin'),
    _NavItem(icon: Iconsax.people, label: 'Patients', path: '/patients'),
    _NavItem(icon: Iconsax.calendar, label: 'Schedule', path: '/appointments'),
    _NavItem(icon: Iconsax.receipt, label: 'Invoices', path: '/invoices'),
    _NavItem(icon: Iconsax.user, label: 'Profile', path: '/admin-profile'),
  ]
      : [
    _NavItem(icon: Iconsax.home, label: 'Home', path: '/patient'),
    _NavItem(icon: Iconsax.health, label: 'Dental', path: '/my-dental-chart'),
    _NavItem(icon: Iconsax.calendar, label: 'Schedule', path: '/my-appointments'),
    _NavItem(icon: Iconsax.user, label: 'Profile', path: '/patient-profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.primaryMedium,
          border: Border(
            top: BorderSide(
              color: AppColors.textTertiary.withOpacity(0.1),
            ),
          ),
        ),
        child: SafeArea(
          child: Container(
            height: AppDimensions.bottomNavHeight,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(
                _navItems.length,
                    (index) => _buildNavItem(index),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index) {
    final item = _navItems[index];
    final isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() => _selectedIndex = index);
        context.go(item.path);
      },
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.accentBlue.withOpacity(0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              item.icon,
              size: 24,
              color: isSelected ? AppColors.accentBlue : AppColors.textTertiary,
            ),
            const SizedBox(height: 4),
            Text(
              item.label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? AppColors.accentBlue : AppColors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  final String path;

  _NavItem({required this.icon, required this.label, required this.path});
}
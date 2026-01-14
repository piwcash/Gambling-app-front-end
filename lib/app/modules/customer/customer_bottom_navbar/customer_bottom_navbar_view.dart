import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'customer_bottom_navbar_controller.dart';

class CustomerBottomNavbarView extends GetView<CustomerBottomNavbarController> {
  const CustomerBottomNavbarView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CustomerBottomNavbarController());

    final pages = [
      const Center(child: Text('Home')),
      const Center(child: Text('Bids')),
      const Center(child: Text('Inbox')),
      const Center(child: Text('More')),
    ];

    return Obx(
      () => Scaffold(
        body: pages[controller.currentIndex.value],

        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTab,
          onAddTap: controller.onAddTap,
        ),
      ),
    );
  }
}

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback onAddTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 10,
            offset: Offset(0, -4),
          ),
        ],
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(icon: Icons.home_outlined, label: 'Home', index: 0),
              _navItem(icon: Icons.gavel_outlined, label: 'Bids', index: 1),

              const SizedBox(width: 48), // space for center button

              _navItem(
                icon: Icons.chat_bubble_outline,
                label: 'Inbox',
                index: 2,
              ),
              _navItem(icon: Icons.menu, label: 'More', index: 3),
            ],
          ),

          /// Center Add Button
          Positioned(
            top: -24,
            child: GestureDetector(
              onTap: onAddTap,
              child: Container(
                height: 56,
                width: 56,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFF5D547),
                ),
                child: const Icon(Icons.add, size: 28, color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final bool isActive = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 22,
            color: isActive ? const Color(0xFFF5A623) : Colors.grey,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: isActive ? const Color(0xFFF5A623) : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

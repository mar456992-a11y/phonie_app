import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showCart;
  final bool showBack;
  final TabController? tabController; // ✅ add this

  const CustomAppBar({
    super.key,
    required this.title,
    this.showCart = true,
    this.showBack = false,
    this.tabController, // ✅ add this
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: showBack,
      title: Row(
        children: [
          // Logo / icon
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.storefront, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ],
      ),
      actions: [
        if (showCart)
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black),
          ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_outlined, color: Colors.black),
        ),
        const SizedBox(width: 4),
      ],

      // ✅ add this bottom section
      bottom: tabController != null
          ? TabBar(
              controller: tabController,
              labelColor: Colors.blue,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.blue,
              tabs: const [
                Tab(icon: Icon(Icons.smartphone), text: "Phones"),
                Tab(icon: Icon(Icons.laptop), text: "Laptops"),
                Tab(icon: Icon(Icons.tablet), text: "Tablets"),
              ],
            )
          : null,
    );
  }

  // ✅ update this to handle TabBar height
  @override
  Size get preferredSize => Size.fromHeight(
        tabController != null
            ? kToolbarHeight + kTextTabBarHeight
            : kToolbarHeight,
      );
}
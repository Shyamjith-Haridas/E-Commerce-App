import 'package:ecom/core/constants/app_colors.dart';
import 'package:ecom/features/cart/presentation/pages/cart_screen.dart';
import 'package:ecom/features/home/presentation/pages/home_screen.dart';
import 'package:ecom/features/profile/presentation/pages/profile_screen.dart';
import 'package:ecom/features/store/presentation/pages/store_screen.dart';
import 'package:ecom/features/wishlist/presentation/pages/wishlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class AppNavigation extends StatelessWidget {
  AppNavigation({super.key, required this.navController});

  final AppnavController navController;

  final List<Widget> screens = [
    HomeScreen(),
    StoreScreen(),
    CartScreen(),
    WishlistScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: navController,
      builder: (context, child) => Scaffold(
        body: IndexedStack(
          index: navController.currentIndex,
          children: screens,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: navController.currentIndex,
          indicatorColor: Colors.transparent,
          onDestinationSelected: navController.onPageChanged,
          backgroundColor: AppColors.white,
          destinations: [
            NavigationDestination(icon: Icon(Iconsax.home), label: "Home"),
            NavigationDestination(
              icon: Icon(Iconsax.search_status),
              label: "Store",
            ),
            NavigationDestination(
              icon: Icon(Iconsax.shopping_cart),
              label: "Cart",
            ),
            NavigationDestination(icon: Icon(Iconsax.heart), label: "Wishlist"),
            NavigationDestination(icon: Icon(Iconsax.user), label: "Profile"),
          ],
        ),
      ),
    );
  }
}

class AppnavController extends ChangeNotifier {
  int _currentIndex = 0;
  int get currentIndex => _currentIndex;
  final int _totalPages = 5;

  void onPageChanged(int newIndex) {
    if (_currentIndex >= 0 && _currentIndex < _totalPages) {
      _currentIndex = newIndex;
      notifyListeners();
    }
  }
}

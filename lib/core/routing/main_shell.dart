import 'package:ecommerce_app/core/imports/core_imports.dart';
import 'package:ecommerce_app/core/imports/packages_imports.dart';
import 'package:ecommerce_app/features/account/presentation/pages/account_page.dart';
import 'package:ecommerce_app/features/cart/presentation/pages/cart_page.dart';
import 'package:ecommerce_app/features/home/presentation/pages/home_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final cs = context.theme.colorScheme;

    final screens = [
      const HomePage(),
      const CartPage(),
      const AccountPage(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() => currentIndex = index);
          if (index == 1) {
            // Refresh cart when navigating to cart tab
          }
        },
        backgroundColor: cs.surface,
        indicatorColor: cs.primary.withValues(alpha: 0.1),
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined, size: 28.r),
            selectedIcon: Icon(Icons.home, size: 28.r, color: cs.primary),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.credit_card_outlined, size: 28.r),
            selectedIcon: Icon(Icons.credit_card, size: 28.r, color: cs.primary),
            label: 'Cart',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outlined, size: 28.r),
            selectedIcon: Icon(Icons.person, size: 28.r, color: cs.primary),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}

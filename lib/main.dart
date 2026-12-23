import 'package:flutter/material.dart';
import 'adaptive_scaffold_plus.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'adaptive_scaffold_plus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const AdaptiveDemo(),
    );
  }
}

class AdaptiveDemo extends StatelessWidget {
  const AdaptiveDemo({super.key});

  static const List<AdaptiveDestination> _destinations = [
    AdaptiveDestination(
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      label: 'Home',
    ),
    AdaptiveDestination(
      icon: Icons.play_circle_outline,
      selectedIcon: Icons.play_circle,
      label: 'Reels',
    ),
    AdaptiveDestination(
      icon: Icons.send_outlined,
      selectedIcon: Icons.send,
      label: 'Create',
    ),
    AdaptiveDestination(
      icon: Icons.search,
      selectedIcon: Icons.search,
      label: 'Search',
    ),
    AdaptiveDestination(
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
      label: 'Profile',
    ),
  ];

  static const List<_PageContent> _pages = [
    _PageContent(title: 'Home', color: Color(0xFFE8F5E9), icon: Icons.home),
    _PageContent(
        title: 'Reels', color: Color(0xFFE3F2FD), icon: Icons.play_circle),
    _PageContent(title: 'Create', color: Color(0xFFFFF3E0), icon: Icons.send),
    _PageContent(title: 'Search', color: Color(0xFFFCE4EC), icon: Icons.search),
    _PageContent(
        title: 'Profile', color: Color(0xFFF3E5F5), icon: Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffoldPlus(
      destinations: _destinations,
      // Frosted-glass, pill-shaped bar that floats above the body content
      // instead of the standard docked, opaque NavigationBar.
      navigationStyle: AdaptiveNavigationStyle.floating,
      body: (index) => _pages[index].build(context),
    );
  }
}

class _PageContent {
  final String title;
  final Color color;
  final IconData icon;

  const _PageContent({
    required this.title,
    required this.color,
    required this.icon,
  });

  Widget build(BuildContext context) {
    return Container(
      color: color,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 80, color: Colors.black38),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
    );
  }
}

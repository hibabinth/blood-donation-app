import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/theme_controller.dart';
import '../../controllers/search_controller.dart' as custom;

class DonorSearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DonorSearchAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = context.watch<ThemeController>();
    final searchController = context.watch<custom.SearchController>();

    return AppBar(
      backgroundColor: Colors.red,
      title: searchController.isSearching
          ? TextField(
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Search Blood Group',
                border: InputBorder.none,
                hintStyle: TextStyle(color: Colors.white70),
              ),
              style: const TextStyle(color: Colors.white),
              onChanged: searchController.updateSearchQuery,
            )
          : const Text(
              "Blood Donation App",
              style: TextStyle(color: Colors.white),
            ),
      actions: [
        IconButton(
          icon: Icon(
            themeController.isDark ? Icons.light_mode : Icons.dark_mode,
          ),
          color: Colors.white,
          onPressed: themeController.toggleTheme,
        ),
        IconButton(
          icon: Icon(searchController.isSearching ? Icons.close : Icons.search),
          color: Colors.white,
          onPressed: searchController.toggleSearch,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

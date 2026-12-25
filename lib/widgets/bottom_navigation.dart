import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppBottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;
  const AppBottomNavigation({super.key, required this.selectedIndex, required this.onItemSelected});

  static const items = [
    (Icons.home_rounded, 'Home'),
    (Icons.people_alt_rounded, 'Matches'),
    (Icons.favorite_rounded, 'Interests'),
    (Icons.chat_bubble_rounded, 'Messages'),
    (Icons.search_rounded, 'Search'),
    (Icons.workspace_premium_rounded, 'Upgrade'),
  ];

  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(
      color: Colors.white,
      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -3))],
    ),
    child: SafeArea(
      top: false,
      child: SizedBox(
        height: 66,
        child: Row(
          children: List.generate(items.length, (i) {
            final selected = selectedIndex == i;
            return Expanded(
              child: InkWell(
                onTap: () => onItemSelected(i),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      items[i].$1,
                      size: 23,
                      color: selected ? AppTheme.purple : AppTheme.muted,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      items[i].$2,
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: 10,
                        color: selected ? AppTheme.purple : AppTheme.ink,
                        fontWeight: selected ? FontWeight.w700 : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    ),
  );
}

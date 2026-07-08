import 'package:flutter/material.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({required this.onSelectScreen, super.key});

  final void Function(String identifier) onSelectScreen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  colorScheme.primaryContainer,
                  colorScheme.primaryContainer.withValues(alpha: 0.8),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.fastfood,
                  size: 48,
                  color: colorScheme.primary,
                ),
                const SizedBox(width: 18),
                Text(
                  'Cooking up!',
                  style: textTheme.titleLarge!.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            onTap: () {
              onSelectScreen('meals');
            },
            leading: Icon(
              Icons.restaurant,
              size: 26,
              color: colorScheme.onSurface,
            ),
            title: Text(
              'Meals',
              style: textTheme.titleSmall!.copyWith(
                color: colorScheme.onSurface,
                fontSize: 24,
              ),
            ),
          ),
          ListTile(
            onTap: () {
              onSelectScreen('filters');
            },
            leading: Icon(
              Icons.settings,
              size: 26,
              color: colorScheme.onSurface,
            ),
            title: Text(
              'Filters',
              style: textTheme.titleSmall!.copyWith(
                color: colorScheme.onSurface,
                fontSize: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

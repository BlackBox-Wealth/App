import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/app/navigation/navigation_state.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/design_system.dart';

/// Structured Navigation Drawer with sections
class AppNavigationDrawer extends ConsumerWidget {
  final String currentRoute;
  final VoidCallback? onNavigate;

  const AppNavigationDrawer({
    required this.currentRoute,
    this.onNavigate,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sections = ref.watch(drawerSectionsProvider);

    return Drawer(
      child: Material(
        color: AppTheme.grey50,
        child: SafeArea(
          child: Column(
            children: [
              // Drawer Header
              _buildDrawerHeader(context),

              // Navigation Sections
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: sections
                        .map((section) => _buildDrawerSection(
                              context,
                              ref,
                              section,
                            ))
                        .toList(),
                  ),
                ),
              ),

              // Drawer Footer - Logout
              _buildDrawerFooter(context),
            ],
          ),
        ),
      ),
    );
  }

  /// Drawer header with user info
  Widget _buildDrawerHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(DesignSystem.spacing16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor,
            AppTheme.primaryColor.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: 2,
              ),
            ),
            child: const Center(
              child: Text(
                '👤',
                style: TextStyle(fontSize: 24),
              ),
            ),
          ),
          const SizedBox(height: DesignSystem.spacing12),
          Text(
            'Ajay Kumar',
            style: DesignSystem.heading2.copyWith(
              color: Colors.white,
            ),
          ),
          const SizedBox(height: DesignSystem.spacing4),
          Text(
            'Premium Account',
            style: DesignSystem.bodySmall.copyWith(
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: DesignSystem.spacing8),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: DesignSystem.spacing8,
              vertical: DesignSystem.spacing4,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(DesignSystem.radiusSmall),
            ),
            child: Text(
              'Net Worth: ₹45.67L',
              style: DesignSystem.bodySmall.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Drawer section with items
  Widget _buildDrawerSection(
    BuildContext context,
    WidgetRef ref,
    DrawerSection section,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(
        vertical: DesignSystem.spacing4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: DesignSystem.spacing16,
              vertical: DesignSystem.spacing12,
            ),
            child: Row(
              children: [
                if (section.sectionIcon != null) ...[
                  Icon(
                    section.sectionIcon,
                    size: 18,
                    color: AppTheme.primaryColor.withOpacity(0.7),
                  ),
                  const SizedBox(width: DesignSystem.spacing8),
                ],
                Text(
                  section.title,
                  style: DesignSystem.subtitle.copyWith(
                    color: AppTheme.grey700,
                  ),
                ),
              ],
            ),
          ),

          // Section Items
          ...section.items.map((item) {
            final isSelected = currentRoute.startsWith(item.route);

            return GestureDetector(
              onTap: isSelected
                  ? null
                  : () {
                      Future.microtask(() {
                        ref.read(currentNavTabProvider.notifier).state =
                            item.route;
                      });
                      context.go(item.route);
                      Navigator.pop(context); // Close drawer
                      onNavigate?.call();
                    },
              child: Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: DesignSystem.spacing8,
                  vertical: DesignSystem.spacing2,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppTheme.primaryColor.withOpacity(0.1)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(DesignSystem.radiusSmall),
                  border: isSelected
                      ? Border.all(
                          color: AppTheme.primaryColor.withOpacity(0.3),
                        )
                      : null,
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: DesignSystem.spacing12,
                    vertical: DesignSystem.spacing4,
                  ),
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppTheme.primaryColor.withOpacity(0.15)
                          : AppTheme.grey200,
                      borderRadius:
                          BorderRadius.circular(DesignSystem.radiusSmall),
                    ),
                    child: Center(
                      child: Icon(
                        item.icon,
                        size: 20,
                        color: isSelected
                            ? AppTheme.primaryColor
                            : Colors.grey[600],
                      ),
                    ),
                  ),
                  title: Text(
                    item.label,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                      color:
                          isSelected ? AppTheme.primaryColor : AppTheme.grey700,
                    ),
                  ),
                  trailing: isSelected
                      ? Container(
                          width: 4,
                          height: 20,
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        )
                      : (item.isBadged
                          ? Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: DesignSystem.spacing8,
                                vertical: DesignSystem.spacing2,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(
                                  DesignSystem.radiusSmall,
                                ),
                              ),
                              child: Text(
                                item.badgeCount > 9
                                    ? '9+'
                                    : '${item.badgeCount}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          : null),
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  /// Drawer footer with logout
  Widget _buildDrawerFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(DesignSystem.spacing16),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: AppTheme.grey200,
            width: DesignSystem.borderThin,
          ),
        ),
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red.withOpacity(0.1),
            foregroundColor: Colors.red,
            elevation: 0,
            padding: const EdgeInsets.symmetric(
              horizontal: DesignSystem.spacing12,
              vertical: DesignSystem.spacing12,
            ),
          ),
          onPressed: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Logout successful')),
            );
          },
          icon: const Icon(CupertinoIcons.xmark),
          label: const Text('Logout'),
        ),
      ),
    );
  }
}

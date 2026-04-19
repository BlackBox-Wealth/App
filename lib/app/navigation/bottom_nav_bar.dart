import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:secure_wealth_guardian/app/navigation/navigation_state.dart';
import 'package:secure_wealth_guardian/app/theme/app_theme.dart';
import 'package:secure_wealth_guardian/core/constants/design_system.dart';

/// Custom Bottom Navigation Bar with state persistence
class AppBottomNavigationBar extends ConsumerWidget {
  final String currentRoute;

  const AppBottomNavigationBar({
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final navItems = ref.watch(bottomNavItemsProvider);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: AppTheme.grey200,
            width: DesignSystem.borderThin,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: DesignSystem.spacing8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: navItems.map((item) {
              final isSelected = currentRoute.startsWith(item.route);

              return Expanded(
                child: GestureDetector(
                  onTap: isSelected
                      ? null
                      : () {
                          Future.microtask(() {
                            ref.read(currentNavTabProvider.notifier).state =
                                item.route;
                          });
                          context.go(item.route);
                        },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Stack(
                        alignment: Alignment.topRight,
                        children: [
                          Container(
                            padding:
                                const EdgeInsets.all(DesignSystem.spacing8),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppTheme.primaryColor.withOpacity(0.15)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(
                                DesignSystem.radiusMedium,
                              ),
                            ),
                            child: Icon(
                              item.icon,
                              size: 20,
                            ),
                          ),
                          if (item.isBadged)
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                width: 18,
                                height: 18,
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 1,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    item.badgeCount > 9
                                        ? '9+'
                                        : '${item.badgeCount}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: DesignSystem.spacing4),
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                          color: isSelected
                              ? AppTheme.primaryColor
                              : AppTheme.grey600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (isSelected)
                        Padding(
                          padding:
                              const EdgeInsets.only(top: DesignSystem.spacing2),
                          child: Container(
                            width: 4,
                            height: 4,
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

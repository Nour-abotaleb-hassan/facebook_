import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';

class FacebookTabBar extends StatelessWidget {
  const FacebookTabBar({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _icons = <IconData>[
    Icons.home_outlined,
    Icons.ondemand_video_outlined,
    Icons.storefront_outlined,
    Icons.people_outline,
    Icons.notifications_none,
    Icons.menu,
  ];

  static const _labels = <String>[
    AppStrings.tabHome,
    AppStrings.tabVideo,
    AppStrings.tabMarketplace,
    AppStrings.tabGroups,
    AppStrings.tabNotifications,
    AppStrings.tabMenu,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      color: AppColors.white,
      child: Row(
        children: List.generate(_icons.length, (index) {
          final selected = selectedIndex == index;
          return Expanded(
            child: Tooltip(
              message: _labels[index],
              child: InkWell(
                onTap: () => onSelected(index),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: selected
                            ? AppColors.facebookBlue
                            : AppColors.white,
                        width: 2,
                      ),
                    ),
                  ),
                  child: Icon(
                    _icons[index],
                    color: selected
                        ? AppColors.facebookBlue
                        : AppColors.secondaryText,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

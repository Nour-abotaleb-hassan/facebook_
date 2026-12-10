import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../data/feed_data.dart';
import '../widgets/facebook_tab_bar.dart';
import '../widgets/feed_post_card.dart';
import '../widgets/post_composer.dart';
import '../widgets/story_strip.dart';

class FacebookHomeScreen extends StatefulWidget {
  const FacebookHomeScreen({super.key});

  @override
  State<FacebookHomeScreen> createState() => _FacebookHomeScreenState();
}

class _FacebookHomeScreenState extends State<FacebookHomeScreen> {
  int _selectedTab = 0;

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageBackground,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 54,
              color: AppColors.white,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      AppStrings.brandName,
                      style: TextStyle(
                        color: AppColors.facebookBlue,
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: AppStrings.add,
                    onPressed: () => _showMessage(AppStrings.add),
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                  IconButton(
                    tooltip: AppStrings.search,
                    onPressed: () => _showMessage(AppStrings.search),
                    icon: const Icon(Icons.search),
                  ),
                  IconButton(
                    tooltip: AppStrings.messages,
                    onPressed: () => _showMessage(AppStrings.messages),
                    icon: const Icon(Icons.chat_bubble_outline),
                  ),
                ],
              ),
            ),
            FacebookTabBar(
              selectedIndex: _selectedTab,
              onSelected: (index) => setState(() => _selectedTab = index),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(top: 8, bottom: 12),
                children: [
                  const PostComposer(profileAsset: AppAssets.profile),
                  const SizedBox(height: 8),
                  const StoryStrip(),
                  const SizedBox(height: 8),
                  for (final post in FeedData.posts)
                    FeedPostCard(post: post),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

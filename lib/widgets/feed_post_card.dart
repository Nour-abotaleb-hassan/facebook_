import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../data/feed_data.dart';

class FeedPostCard extends StatefulWidget {
  const FeedPostCard({super.key, required this.post});

  final FeedPost post;

  @override
  State<FeedPostCard> createState() => _FeedPostCardState();
}

class _FeedPostCardState extends State<FeedPostCard> {
  bool _liked = false;

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    final likes = post.likes + (_liked ? 1 : 0);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(post.avatarAsset),
            ),
            title: Text(
              post.author,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text(post.time + ' · ' + AppStrings.publicPost),
            trailing: IconButton(
              tooltip: AppStrings.moreOptions,
              onPressed: () => _showMessage(AppStrings.moreOptions),
              icon: const Icon(Icons.more_horiz),
            ),
          ),
          if (post.message.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
              child: Text(post.message),
            ),
          Image.asset(
            post.imageAsset,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 9, 12, 4),
            child: Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  size: 17,
                  color: AppColors.facebookBlue,
                ),
                const SizedBox(width: 5),
                Text(likes.toString()),
                const Spacer(),
                Text(post.comments.toString() + ' ' + AppStrings.commentsLabel),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.divider),
          Row(
            children: [
              _PostAction(
                icon: _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                label: AppStrings.like,
                selected: _liked,
                onPressed: () => setState(() => _liked = !_liked),
              ),
              _PostAction(
                icon: Icons.chat_bubble_outline,
                label: AppStrings.comment,
                onPressed: () => _showMessage(AppStrings.commentMessage),
              ),
              _PostAction(
                icon: Icons.share_outlined,
                label: AppStrings.share,
                onPressed: () => _showMessage(AppStrings.shareMessage),
              ),
              IconButton(
                tooltip: AppStrings.bookmark,
                onPressed: () => _showMessage(AppStrings.bookmark),
                icon: const Icon(Icons.bookmark_border),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PostAction extends StatelessWidget {
  const _PostAction({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.selected = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextButton.icon(
        onPressed: onPressed,
        icon: Icon(
          icon,
          size: 18,
          color: selected ? AppColors.facebookBlue : AppColors.secondaryText,
        ),
        label: Text(
          label,
          style: TextStyle(
            color: selected ? AppColors.facebookBlue : AppColors.secondaryText,
          ),
        ),
      ),
    );
  }
}

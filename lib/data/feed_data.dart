import '../constants/app_assets.dart';
import '../constants/app_strings.dart';

class FeedStory {
  const FeedStory({required this.name, required this.imageAsset});

  final String name;
  final String imageAsset;
}

class FeedPost {
  const FeedPost({
    required this.author,
    required this.time,
    required this.message,
    required this.imageAsset,
    required this.likes,
    required this.comments,
    required this.avatarAsset,
  });

  final String author;
  final String time;
  final String message;
  final String imageAsset;
  final String avatarAsset;
  final int likes;
  final int comments;
}

class FeedData {
  static const stories = <FeedStory>[
    FeedStory(name: AppStrings.storyMariam, imageAsset: AppAssets.storyMariam),
    FeedStory(name: AppStrings.storyAhmed, imageAsset: AppAssets.storyAhmed),
    FeedStory(name: AppStrings.storyNour, imageAsset: AppAssets.storyNour),
    FeedStory(name: AppStrings.storyBuddy, imageAsset: AppAssets.storyBuddy),
  ];

  static const posts = <FeedPost>[
    FeedPost(
      author: AppStrings.route,
      time: AppStrings.postRouteTime,
      message: AppStrings.routePostText,
      imageAsset: AppAssets.routePost,
      avatarAsset: AppAssets.routeAvatar,
      likes: 120,
      comments: 40,
    ),
    FeedPost(
      author: AppStrings.postMariam,
      time: AppStrings.postMariamTime,
      message: AppStrings.postMariamText,
      imageAsset: AppAssets.secondPost,
      avatarAsset: AppAssets.storyMariam,
      likes: 86,
      comments: 12,
    ),
  ];
}

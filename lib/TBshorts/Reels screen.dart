import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// ------------------- MODEL -------------------
class ReelData {
  final String videoUrl;
  final String username;
  final String description;
  final int likes;
  final int comments;
  final String shareableLink;

  ReelData({
    required this.videoUrl,
    required this.username,
    required this.description,
    required this.likes,
    required this.comments,
    required this.shareableLink,
  });
}

/// ------------------- MAIN FEED -------------------
class TBReelsFeed extends StatefulWidget {
  const TBReelsFeed({super.key});
  @override
  State<TBReelsFeed> createState() => _TBReelsFeedState();
}

class _TBReelsFeedState extends State<TBReelsFeed> {
  List<ReelData> reels = [
    ReelData(
      videoUrl: "https://www.youtube.com/shorts/VgwYQPmRND4",
      username: "@TB_Official_1",
      description: "🔥 First reel showcase!",
      likes: 2100,
      comments: 456,
      shareableLink: "https://www.youtube.com/shorts/VgwYQPmRND4",
    ),
    ReelData(
      videoUrl: "https://www.youtube.com/shorts/KIUx_2E2ZIc",
      username: "@MusicWorld",
      description: "🎶 Trending song of the week!",
      likes: 5200,
      comments: 301,
      shareableLink: "https://www.youtube.com/shorts/KIUx_2E2ZIc",
    ),
    ReelData(
      videoUrl: "https://www.youtube.com/shorts/8kZ5ZWkFvTM",
      username: "@ComedyHub",
      description: "😂 Try not to laugh!",
      likes: 9400,
      comments: 800,
      shareableLink: "https://www.youtube.com/shorts/8kZ5ZWkFvTM",
    ),
    ReelData(
      videoUrl: "https://www.youtube.com/shorts/MeXN_onCd7A",
      username: "@FitnessWorld",
      description: "💪 Be stronger everyday!",
      likes: 3100,
      comments: 221,
      shareableLink: "https://www.youtube.com/shorts/MeXN_onCd7A",
    ),
  ];

  late PageController pageController;
  final List<YoutubePlayerController> controllers = [];
  bool isLoadingMore = false;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    pageController = PageController();

    for (var item in reels) {
      controllers.add(
        YoutubePlayerController(
          initialVideoId: YoutubePlayer.convertUrlToId(item.videoUrl)!,
          flags: const YoutubePlayerFlags(
            autoPlay: false,
            loop: true,
            forceHD: true,
            enableCaption: false,
            useHybridComposition: true,
          ),
        ),
      );
    }
  }

  /// 🔥 Auto Load More Reels
  Future<void> loadMore() async {
    if (isLoadingMore) return;

    setState(() => isLoadingMore = true);

    await Future.delayed(const Duration(seconds: 2));

    List<ReelData> moreReels = [
      ReelData(
        videoUrl: "https://www.youtube.com/shorts/dQw4w9WgXcQ",
        username: "@NewCreator_1",
        description: "🔥 New content loaded!",
        likes: 1200,
        comments: 50,
        shareableLink: "https://www.youtube.com/shorts/dQw4w9WgXcQ",
      ),
      ReelData(
        videoUrl: "https://www.youtube.com/shorts/AqEBhDigw1k",
        username: "@NewCreator_2",
        description: "😂 Fresh funny one!",
        likes: 2300,
        comments: 120,
        shareableLink: "https://www.youtube.com/shorts/AqEBhDigw1k",
      ),
    ];

    reels.addAll(moreReels);

    for (var item in moreReels) {
      controllers.add(
        YoutubePlayerController(
          initialVideoId: YoutubePlayer.convertUrlToId(item.videoUrl)!,
          flags: const YoutubePlayerFlags(
            autoPlay: false,
            loop: true,
            forceHD: true,
            enableCaption: false,
          ),
        ),
      );
    }

    setState(() => isLoadingMore = false);
  }

  @override
  void dispose() {
    for (var c in controllers) {
      c.dispose();
    }
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PageView.builder(
            controller: pageController,
            scrollDirection: Axis.vertical,
            itemCount: reels.length,
            onPageChanged: (i) async {
              controllers[currentIndex].pause();
              currentIndex = i;

              /// autoplay next
              controllers[currentIndex].play();

              /// load more if last
              if (i == reels.length - 1) {
                await loadMore();
              }
            },
            itemBuilder: (context, index) {
              return ReelItem(
                reel: reels[index],
                controller: controllers[index],
                isVisible: index == currentIndex,
              );
            },
          ),

          /// Loader Indicator
          if (isLoadingMore)
            const Positioned(
              bottom: 30,
              left: 0,
              right: 0,
              child: Center(child: CircularProgressIndicator(color: Colors.white)),
            )
        ],
      ),
    );
  }
}

/// ------------------- SINGLE REEL UI -------------------
class ReelItem extends StatefulWidget {
  final ReelData reel;
  final YoutubePlayerController controller;
  final bool isVisible;

  const ReelItem({
    super.key,
    required this.reel,
    required this.controller,
    required this.isVisible,
  });

  @override
  State<ReelItem> createState() => _ReelItemState();
}

class _ReelItemState extends State<ReelItem> {
  bool isPlaying = false;
  bool isLiked = false;
  late int likeCount;
  List<String> comments = [];

  @override
  void initState() {
    super.initState();
    likeCount = widget.reel.likes;
    loadData();
  }

  Future<void> loadData() async {
    final prefs = await SharedPreferences.getInstance();
    isLiked = prefs.getBool("liked_${widget.reel.videoUrl}") ?? false;
    likeCount = prefs.getInt("likes_${widget.reel.videoUrl}") ?? widget.reel.likes;
    comments = prefs.getStringList("comments_${widget.reel.videoUrl}") ?? [];
    setState(() {});
  }

  Future<void> toggleLike() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      isLiked = !isLiked;
      likeCount += isLiked ? 1 : -1;
    });
    await prefs.setBool("liked_${widget.reel.videoUrl}", isLiked);
    await prefs.setInt("likes_${widget.reel.videoUrl}", likeCount);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: YoutubePlayer(
            controller: widget.controller,
            showVideoProgressIndicator: true,
          ),
        ),

        /// tap to play/pause
        GestureDetector(
          onTap: () {
            setState(() {
              isPlaying = !isPlaying;
              isPlaying ? widget.controller.play() : widget.controller.pause();
            });
          },
          child: Center(
            child: AnimatedOpacity(
              opacity: isPlaying ? 0 : 1,
              duration: const Duration(milliseconds: 200),
              child: const Icon(Icons.play_circle_outline, color: Colors.white, size: 90),
            ),
          ),
        ),

        /// Buttons
        Positioned(
          bottom: 40,
          right: 20,
          child: Column(
            children: [
              IconButton(
                icon: Icon(isLiked ? Icons.favorite : Icons.favorite_border,
                    color: isLiked ? Colors.red : Colors.white, size: 32),
                onPressed: toggleLike,
              ),
              Text("$likeCount", style: const TextStyle(color: Colors.white)),
              const SizedBox(height: 15),
              IconButton(
                icon: const Icon(Icons.comment_outlined, color: Colors.white, size: 32),
                onPressed: () {},
              ),
              const SizedBox(height: 15),
              IconButton(
                icon: const Icon(Icons.share, color: Colors.white, size: 32),
                onPressed: () => Share.share(widget.reel.shareableLink),
              ),
            ],
          ),
        ),

        /// Description
        Positioned(
          bottom: 30,
          left: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.reel.username, style: const TextStyle(color: Colors.white, fontSize: 18)),
              const SizedBox(height: 5),
              Text(widget.reel.description, style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ),
      ],
    );
  }
}

/// ------------------- RUN APP -------------------
void main() {
  runApp(const MaterialApp(home: TBReelsFeed(), debugShowCheckedModeBanner: false));
}
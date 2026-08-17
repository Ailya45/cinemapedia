import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import '../../../domain/entities/entities.dart';
import '../../providers/providers.dart';

final FutureProviderFamily<List<Video>, int> videoProvider =
    FutureProvider.family((ref, int movieId) {
      final movieRepository = ref.watch(movieRepositoryProvider);
      return movieRepository.getYoutubeVideosbyId(movieId);
    });

class VideoFromMovie extends ConsumerWidget {
  const VideoFromMovie({super.key, required this.movieId});

  final int movieId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videos = ref.watch(videoProvider(movieId));

    return videos.when(
      data: (videos) => _VideoList(videos: videos),
      error: (_, _) => const Text('Error al cargar videos'),
      loading: () => const CircularProgressIndicator(strokeWidth: 2),
    );
  }
}

class _VideoList extends StatelessWidget {
  final List<Video> videos;
  const _VideoList({required this.videos});

  @override
  Widget build(BuildContext context) {
    if (videos.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            'Videos',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),

        _YoutubeVideoPlayer(
          youtubeId: videos.first.youtubeKey,
          name: videos.first.name,
        ),
      ],
    );
  }
}

class _YoutubeVideoPlayer extends StatefulWidget {
  final String youtubeId;
  final String name;
  const _YoutubeVideoPlayer({required this.youtubeId, required this.name});

  @override
  State<_YoutubeVideoPlayer> createState() => _YoutubeVideoPlayerState();
}

class _YoutubeVideoPlayerState extends State<_YoutubeVideoPlayer> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    final cleanId =
        YoutubePlayerController.convertUrlToId(widget.youtubeId) ??
        widget.youtubeId;
    _controller = YoutubePlayerController.fromVideoId(
      videoId: cleanId,
      autoPlay: false,
      params: const YoutubePlayerParams(
        mute: false,
        loop: false,
        enableCaption: false,
        showFullscreenButton: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.name),
          YoutubePlayer(controller: _controller),
        ],
      ),
    );
  }
}

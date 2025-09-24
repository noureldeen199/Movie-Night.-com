import 'package:flutter/material.dart';
import 'package:better_player/better_player.dart';

class PlayerScreen extends StatefulWidget {
  static const routeName = '/player';
  @override
  _PlayerScreenState createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  BetterPlayerController? _controller;
  String? _title;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments as Map<String,dynamic>?;
    final url = args?['url'] ?? '';
    _title = args?['title'] ?? 'Player';
    if (_controller == null) {
      BetterPlayerDataSource dataSource = BetterPlayerDataSource(
        BetterPlayerDataSourceType.network,
        url,
        useAsmsSubtitles: false,
      );
      _controller = BetterPlayerController(
        BetterPlayerConfiguration(
          autoPlay: true,
          aspectRatio: 16/9,
          allowedScreenSleep: false,
        ),
        betterPlayerDataSource: dataSource,
      );
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_title ?? 'Player'),
      ),
      body: Center(
        child: AspectRatio(
          aspectRatio: 16/9,
          child: _controller == null ? CircularProgressIndicator() : BetterPlayer(controller: _controller!),
        ),
      ),
    );
  }
}

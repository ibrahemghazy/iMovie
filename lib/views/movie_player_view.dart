import 'package:flutter/material.dart';
import 'package:iMovie/constant.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MoviePlayerView extends StatefulWidget {
  final String imdbId;

  const MoviePlayerView({
    super.key,
    required this.imdbId,
  });

  @override
  State<MoviePlayerView> createState() =>
      _MoviePlayerViewState();
}

class _MoviePlayerViewState
    extends State<MoviePlayerView> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(
        JavaScriptMode.unrestricted,
      )
      ..loadRequest(
        Uri.parse(
          'https://vaplayer.ru/embed/movie/${widget.imdbId}',
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141218),
      appBar: AppBar(
        backgroundColor: const Color(0xFF141218),
        title: Text(
          'Watch Movie',
          style: TextStyle(color: kColor),
        ),
      ),
      body: WebViewWidget(controller: controller),
    );
  }
}

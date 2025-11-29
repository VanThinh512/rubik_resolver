import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: RubikViewerPage(),
    );
  }
}

class RubikViewerPage extends StatefulWidget {
  const RubikViewerPage({super.key});

  @override
  State<RubikViewerPage> createState() => _RubikViewerPageState();
}

class _RubikViewerPageState extends State<RubikViewerPage> {
  late final WebViewController _controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WebViewWidget(controller: _controller),
    );
  }
  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFF202025))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {},
          onPageFinished: (url) {},
          onWebResourceError: (error) {
            debugPrint('WebView error: ${error.errorCode} ${error.description}');
          },
        ),
      )
      ..loadFlutterAsset('assets/rubik/index.html');
  }
}


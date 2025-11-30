import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'dart:io';
import 'package:flutter/services.dart' as services;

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
  HttpServer? _server;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WebViewWidget(controller: _controller),
    );
  }
  @override
  void initState() {
    super.initState();
    _startAssetServer();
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

  Future<void> _startAssetServer() async {
    try {
      _server = await HttpServer.bind(InternetAddress.loopbackIPv4, 33033);
      _server!.listen((HttpRequest req) async {
        final p = req.uri.path;
        if (p.startsWith('/assets/models/cubelets/')) {
          final name = p.split('/').last;
          final assetPath = 'assets/models/cubelets/$name';
          try {
            final data = await services.rootBundle.load(assetPath);
            req.response.headers.set('Access-Control-Allow-Origin', '*');
            req.response.headers.contentType = ContentType('model', 'gltf-binary');
            req.response.add(data.buffer.asUint8List());
          } catch (_) {
            req.response.statusCode = 404;
          } finally {
            await req.response.close();
          }
        } else {
          req.response.statusCode = 404;
          await req.response.close();
        }
      });
    } catch (e) {
      debugPrint('Asset server error: $e');
    }
  }
}


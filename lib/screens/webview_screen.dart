import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../controllers/webview_controller.dart';
import '../widgets/loading_bar.dart';

class WebViewScreen extends StatefulWidget {
  const WebViewScreen({super.key});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {

  @override
  void initState() {
    super.initState();
    context.read<WebViewAppController>().initController();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<WebViewAppController>();

    return WillPopScope(
      onWillPop: () => controller.goBack(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("WebView App"),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () async {
              if (await controller.goBack()) {
                Navigator.pop(context);
              }
            },
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () {
                controller.webController.reload();
              },
            )
          ],
        ),
        body: Column(
          children: [
            LoadingBar(progress: controller.progress),
            Expanded(
              child: WebViewWidget(
                controller: controller.webController,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

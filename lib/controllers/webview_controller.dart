import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewAppController extends ChangeNotifier {
  late final WebViewController webController;
  double progress = 0.0;

  void initController() {
    webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (value) {
            progress = value / 100;
            notifyListeners();
          },
        ),
      )
      ..loadRequest(Uri.parse("https://www.prothomalo.com/"));
  }

  Future<bool> goBack() async {
    if (await webController.canGoBack()) {
      await webController.goBack();
      return false;
    }
    return true;
  }
}

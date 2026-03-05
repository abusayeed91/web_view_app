import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/webview_controller.dart';
import 'screens/webview_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WebViewAppController(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'WebView Portfolio App',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const WebViewScreen(),
      ),
    );
  }
}

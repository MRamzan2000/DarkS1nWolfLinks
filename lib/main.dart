import 'dart:math' as math;
import 'package:app/pages/splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const DarkS1nWolfApp());
}

class DarkS1nWolfApp extends StatelessWidget {
  const DarkS1nWolfApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DarkS1nWolf Links',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: SplashScreen(),
    );
  }
}

class DarkS1nWolfHome extends StatefulWidget {
  const DarkS1nWolfHome({super.key});

  @override
  State<DarkS1nWolfHome> createState() => _DarkS1nWolfHomeState();
}

class _DarkS1nWolfHomeState extends State<DarkS1nWolfHome>
    with SingleTickerProviderStateMixin {
  late AnimationController _moonController;

  @override
  void initState() {
    super.initState();
    _moonController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _moonController.dispose();
    super.dispose();
  }

  Future<void> _openInApp(String url) async {
    final Uri uri = Uri.parse(url);
    if (url.contains("tiktok") || url.contains("discord")) {
      try {
        bool launched = await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );
        if (!launched) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => InAppBrowserScreen(url: url)),
          );
        }
      } catch (e) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => InAppBrowserScreen(url: url)),
        );
      }
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => InAppBrowserScreen(url: url)),
      );
    }
  }

  Widget _buildGlowingButton(String text, String url) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: GestureDetector(
        onTap: () => _openInApp(url),
        child: Container(
          width: 240,
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xffb56eff)),
            gradient: const LinearGradient(
              colors: [Color(0xff190032), Color(0xff2b0060)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0xff8e44ff),
                blurRadius: 20,
                spreadRadius: 2,
              ),
              BoxShadow(
                color: Color(0xff00aaff),
                blurRadius: 40,
                spreadRadius: -5,
              ),
            ],
          ),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                fontSize: 16,
                shadows: [
                  Shadow(blurRadius: 10, color: Colors.white),
                  Shadow(blurRadius: 25, color: Color(0xff8e44ff)),
                  Shadow(blurRadius: 40, color: Color(0xff00aaff)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        height: MediaQuery.sizeOf(context).height,
        width: MediaQuery.sizeOf(context).width,
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Color.fromRGBO(100, 90, 255, 0.25),
              blurRadius: 100,
              spreadRadius: 30,
            ),
          ],
        ),
        child: Stack(
          children: [
            // Moving purple background
            AnimatedContainer(
              height: MediaQuery.sizeOf(context).height,
              width: MediaQuery.sizeOf(context).width,
              duration: const Duration(seconds: 15),
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(-0.2, -0.3),
                  radius: 1.2,
                  colors: [
                    Color.fromRGBO(160, 60, 255, 0.15),
                    Colors.transparent,
                  ],
                ),
              ),
            ),

            // Wolf image background
            Align(
              alignment: Alignment.bottomCenter,
              child: Opacity(
                opacity: 0.6,
                child: Image.network(
                  "https://i.pinimg.com/474x/2a/c5/64/2ac564490d49af58bb3fecca644af5ec.jpg",
                  width: size.width,
                  height: size.height,
                  fit: BoxFit.contain,
                  colorBlendMode: BlendMode.plus,
                ),
              ),
            ),

            // Glowing moon
            AnimatedBuilder(
              animation: _moonController,
              builder: (context, _) {
                final scale =
                    1.0 + 0.1 * math.sin(_moonController.value * math.pi);
                return Align(
                  alignment: const Alignment(0, -0.6),
                  child: Container(
                    width: 300 * scale,
                    height: 300 * scale,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          Color(0xffe3c4ff),
                          Color(0xff8e44ff),
                          Color(0xff3c0060),
                        ],
                        radius: 1.0,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color.fromRGBO(142, 68, 255, 0.8),
                          blurRadius: 100,
                          spreadRadius: 30,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            // Content
            Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo
                    AnimatedBuilder(
                      animation: _moonController,
                      builder: (context, _) {
                        final shake =
                            math.sin(_moonController.value * 2 * math.pi) * 2;
                        return Transform.translate(
                          offset: Offset(shake, -shake),
                          child: Image.asset("assets/applogo.png", width: 160),
                        );
                      },
                    ),
                    const SizedBox(height: 20),

                    const Text(
                      "Darks1nWolf",
                      style: TextStyle(
                        fontSize: 36,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(blurRadius: 15, color: Colors.white),
                          Shadow(blurRadius: 30, color: Color(0xffb56eff)),
                          Shadow(blurRadius: 50, color: Color(0xff00aaff)),
                          Shadow(blurRadius: 80, color: Color(0xff8e44ff)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),

                    // Buttons
                    _buildGlowingButton(
                      "Watch on Twitch",
                      "https://m.twitch.tv/darks1nwolf",
                    ),
                    _buildGlowingButton(
                      "Watch on YouTube",
                      "https://m.youtube.com/@DarkEternalS1nWolf",
                    ),
                    _buildGlowingButton(
                      "Watch on Kick",
                      "https://kick.com/darks1nwolf",
                    ),
                    _buildGlowingButton(
                      "Visit the Shop",
                      "https://darks1nwolf.myshopify.com",
                    ),
                    _buildGlowingButton(
                      "Watch on TikTok",
                      "https://www.tiktok.com/@darks1nwolf?_r=1&_t=ZS-91GaqphzNHp",
                    ),
                    _buildGlowingButton(
                      "Join the Pack Discord",
                      "https://discord.gg/2KwntP6sxK",
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InAppBrowserScreen extends StatefulWidget {
  final String url;
  const InAppBrowserScreen({super.key, required this.url});

  @override
  State<InAppBrowserScreen> createState() => _InAppBrowserScreenState();
}

class _InAppBrowserScreenState extends State<InAppBrowserScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setNavigationDelegate(
            NavigationDelegate(
              onPageStarted: (_) => setState(() => _isLoading = true),
              onPageFinished: (_) => setState(() => _isLoading = false),
            ),
          )
          ..loadRequest(Uri.parse(widget.url));
  }

  Future<bool> _onWillPop() async {
    if (await _controller.canGoBack()) {
      _controller.goBack();
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Back to Home"),
          backgroundColor: Colors.black,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () async {
              if (await _controller.canGoBack()) {
                _controller.goBack();
              } else {
                Navigator.pop(context);
              }
            },
          ),
        ),
        body: Stack(
          children: [
            WebViewWidget(controller: _controller),
            if (_isLoading)
              const Center(
                child: CircularProgressIndicator(color: Colors.purpleAccent),
              ),
          ],
        ),
      ),
    );
  }
}

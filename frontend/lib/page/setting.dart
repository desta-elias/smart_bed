import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:frontend/themes/themeprovider.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({Key? key}) : super(key: key);

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage>
    with TickerProviderStateMixin {
  late AnimationController _shimmerController;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);
    _shimmerAnimation =
        Tween<double>(begin: 0, end: 1).animate(_shimmerController);
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<Themeprovider>(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: AnimatedBuilder(
        animation: _shimmerAnimation,
        builder: (context, child) {
          final isDarkMode = themeProvider.isdarkmode;
          return ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              begin: Alignment(-1.0 + 2 * _shimmerAnimation.value, 0),
              end: Alignment(1.0 + 2 * _shimmerAnimation.value, 0),
              colors: isDarkMode
                  ? [
                      Colors.cyan
                          .withOpacity(0.1 + 0.2 * _shimmerAnimation.value),
                      Colors.pink.withOpacity(0.3),
                      Colors.cyan
                          .withOpacity(0.1 + 0.2 * _shimmerAnimation.value),
                    ]
                  : [
                      Colors.white.withOpacity(0.1),
                      Colors.white.withOpacity(0.3),
                      Colors.white.withOpacity(0.1),
                    ],
            ).createShader(bounds),
            blendMode: BlendMode.srcATop,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: isDarkMode
                      ? [
                          const Color(0xFF0F0F0F), // Black
                          const Color(0xFF1A1A2E), // Midnight blue
                          const Color(0xFF16213E), // Dark purple
                        ]
                      : [
                          const Color(0xFFE8F5E8),
                          const Color(0xFFF3E5F5),
                          const Color(0xFFB3E5FC),
                        ],
                ),
              ),
              child: ListView(
                children: [
                  ListTile(
                    title: const Text('Dark Mode'),
                    trailing: Switch(
                      value: themeProvider.isdarkmode,
                      onChanged: (_) => themeProvider.toggleMethod(),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

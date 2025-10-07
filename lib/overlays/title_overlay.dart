import 'package:flutter/material.dart';
import 'package:sentient_space_shooter/components/my_profile_link.dart';
import '../my_game.dart';

class TitleOverlay extends StatefulWidget {
  final MyGame game;

  const TitleOverlay({super.key, required this.game});

  @override
  State<TitleOverlay> createState() => _TitleOverlayState();
}

class _TitleOverlayState extends State<TitleOverlay> {
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        _opacity = 1.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      onEnd: () {
        if (_opacity == 0.0) {
          widget.game.overlays.remove('Title');
        }
      },
      opacity: _opacity,
      duration: const Duration(milliseconds: 600),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = constraints.maxWidth;
          final screenHeight = constraints.maxHeight;
          final isMobile = screenWidth < 600;
          final isTablet = screenWidth >= 600 && screenWidth < 1100;

          double imageWidth = isMobile
              ? screenWidth * 0.7
              : isTablet
              ? screenWidth * 0.5
              : screenWidth * 0.35;

          double titleFontSize = isMobile ? 16 : isTablet ? 20 : 24;

          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF000000), Color(0xFF0A0A2A)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: screenHeight * 0.05),
                    // Game Logo
                    SizedBox(
                      width: imageWidth,
                      child: Image.asset('assets/images/cosmic_havoc.png'),
                    ),

                    const SizedBox(height: 30),

                    // Arrows + Center Title
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: () {},
                          child: Transform.flip(
                            flipX: true,
                            child: SizedBox(
                              width: isMobile ? 25 : 35,
                              child: Image.asset('assets/images/arrow_button.png'),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: SizedBox(
                            width: isMobile ? 90 : 120,
                            child: Image.asset(
                              'assets/images/sentient_shooter.png',
                              gaplessPlayback: true,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {},
                          child: SizedBox(
                            width: isMobile ? 25 : 35,
                            child: Image.asset('assets/images/arrow_button.png'),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // Start Button
                    GestureDetector(
                      onTap: () {
                        widget.game.audioManager.playMusic();
                        widget.game.startGame();
                        setState(() {
                          _opacity = 0.0;
                        });
                      },
                      child: SizedBox(
                        width: isMobile ? 160 : 220,
                        child: Image.asset('assets/images/start_button.png'),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Built by text
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Built By ',
                            style: TextStyle(
                              fontSize: titleFontSize,
                              color: Colors.white,
                              decoration: TextDecoration.none,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          MyProfileLink(),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Sound control icon
                    IconButton(
                      onPressed: () {
                        setState(() {
                          // toggle sound
                        });
                      },
                      icon: Icon(
                        widget.game.audioManager.soundsEnabled
                            ? Icons.volume_up_rounded
                            : Icons.volume_off_rounded,
                        color: widget.game.audioManager.soundsEnabled
                            ? Colors.white
                            : Colors.grey,
                        size: isMobile ? 28 : 34,
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.05),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

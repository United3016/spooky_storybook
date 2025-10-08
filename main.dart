import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const HalloweenApp());
}

class HalloweenApp extends StatelessWidget {
  const HalloweenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Halloween App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const HalloweenHome(),
    );
  }
}

class HalloweenHome extends StatefulWidget {
  const HalloweenHome({super.key});

  @override
  State<HalloweenHome> createState() => _HalloweenHomeState();
}

class _HalloweenHomeState extends State<HalloweenHome> {
  final AudioPlayer _bgPlayer = AudioPlayer();
  final AudioPlayer _effectPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _playBackgroundMusic();
  }

  Future<void> _playBackgroundMusic() async {
    await _bgPlayer.setReleaseMode(ReleaseMode.loop); // Loop forever
    await _bgPlayer.play(AssetSource('sounds/bg_loop.mp3'));
  }

  Future<void> _playJumpscare() async {
    await _effectPlayer.play(AssetSource('sounds/jumpscare.mp3'));
  }

  Future<void> _playSuccess() async {
    await _effectPlayer.play(AssetSource('sounds/success.mp3'));
  }

  @override
  void dispose() {
    _bgPlayer.dispose();
    _effectPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.asset(
            'assets/images/background.png',
            fit: BoxFit.cover,
          ),

          // Content on top
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '🎃 Welcome to Halloween App 👻',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                  shadows: [
                    Shadow(
                      blurRadius: 10,
                      color: Colors.black,
                      offset: Offset(2, 2),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Row of images
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/pumpkin.png', width: 80),
                  const SizedBox(width: 10),
                  Image.asset('assets/images/ghost.png', width: 80),
                  const SizedBox(width: 10),
                  Image.asset('assets/images/bat.png', width: 80),
                  const SizedBox(width: 10),
                  Image.asset('assets/images/witch_hat.png', width: 80),
                ],
              ),

              const SizedBox(height: 40),

              // Buttons for sounds
              ElevatedButton.icon(
                onPressed: _playJumpscare,
                icon: const Icon(Icons.warning),
                label: const Text('Play Jumpscare'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: _playSuccess,
                icon: const Icon(Icons.check_circle),
                label: const Text('Play Success'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

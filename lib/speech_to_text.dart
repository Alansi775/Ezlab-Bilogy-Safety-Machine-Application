import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class SpeechToTextControl extends StatefulWidget {
  final Function(String) onCommandRecognized;

  const SpeechToTextControl({Key? key, required this.onCommandRecognized}) : super(key: key);

  @override
  _SpeechToTextControlState createState() => _SpeechToTextControlState();
}

class _SpeechToTextControlState extends State<SpeechToTextControl> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late stt.SpeechToText _speech;
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _speech = stt.SpeechToText();
  }

  void _startListening() async {
    _isListening = true;
    bool available = await _speech.initialize();
    if (available) {
      setState(() => _isListening = true);
      _controller.repeat(reverse: true);
      await _speech.listen(onResult: (result) {
        if (result.hasConfidenceRating && result.confidence > 0.5) {
          // Print only the latest command received
          widget.onCommandRecognized(result.recognizedWords);
        }
      });
    } else {
      // Retry if initialization fails
      _startListening();
    }
  }

  void _stopListening() async {
    _isListening = false;
    await _speech.stop();
    setState(() => _isListening = false);
  }

  @override
  void dispose() {
    _controller.dispose();
    _speech.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: GestureDetector(
        onTap: () {
          if (_isListening) {
            _stopListening(); // Stop listening on tap
          } else {
            _startListening(); // Start listening on tap
          }
        },
        child: AnimatedBuilder(
          animation: _scaleAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _isListening ? _scaleAnimation.value : 1.0,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: isDarkMode
                      ? const Color(0xFFFFFFFF) // Dark mode container (white)
                      : const Color(0xFF202C33), // Light mode container (dark teal)
                  shape: BoxShape.circle,
                  boxShadow: _isListening
                      ? [
                    BoxShadow(
                      color: isDarkMode
                          ? Colors.white.withOpacity(0.5) // White shadow for dark mode
                          : const Color(0xFF202C33).withOpacity(0.5), // Dark shadow for light mode
                      blurRadius: 10,
                      spreadRadius: 5,
                    ),
                  ]
                      : [],
                ),
                child: Icon(
                  _isListening ? Icons.circle_outlined : Icons.circle_rounded,
                  color: isDarkMode
                      ? const Color(0xFF202C33) // Dark mode icon (dark teal)
                      : const Color(0xFFFFFFFF), // Light mode icon (white)
                  size: 40,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

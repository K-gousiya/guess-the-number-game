import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const GuessGameApp());
}

class GuessGameApp extends StatelessWidget {
  const GuessGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Guess the Number',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7657F6),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const GuessGameScreen(),
    );
  }
}

class GuessGameScreen extends StatefulWidget {
  const GuessGameScreen({super.key});

  @override
  State<GuessGameScreen> createState() => _GuessGameScreenState();
}

class _GuessGameScreenState extends State<GuessGameScreen> {
  static const int _maxAttempts = 10;

  final TextEditingController _controller = TextEditingController();
  final Random _random = Random();

  int _target = 0;
  int _attempts = 0;
  String _message = 'Enter a number between 1 and 100';

  bool _won = false;
  bool _gameOver = false;

  @override
  void initState() {
    super.initState();
    _startGame();
  }

  void _startGame() {
    setState(() {
      _target = _random.nextInt(100) + 1;
      _attempts = 0;
      _message = 'Enter a number between 1 and 100';
      _won = false;
      _gameOver = false;
      _controller.clear();
    });
  }

  void _checkGuess() {
    if (_gameOver || _won) return;

    final guess = int.tryParse(_controller.text.trim());

    if (guess == null || guess < 1 || guess > 100) {
      setState(() {
        _message = 'Please enter a valid number (1–100).';
      });
      return;
    }

    setState(() {
      _attempts++;

      if (guess == _target) {
        _won = true;
        _message = '🎉 Correct! You guessed it!';
      } else if (_attempts >= _maxAttempts) {
        _gameOver = true;
        _message = 'Game over! The number was $_target.';
      } else if (guess < _target) {
        _message = 'Too low! Try a higher number.';
      } else {
        _message = 'Too high! Try a lower number.';
      }

      _controller.clear();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool gameFinished = _won || _gameOver;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF17152F), Color(0xFF30215B)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Icon(
                    Icons.psychology_alt_rounded,
                    size: 64,
                    color: Color(0xFFB9A7FF),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'GUESS THE NUMBER',
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Can you find the secret number?',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.09),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'YOUR ATTEMPTS',
                          style: TextStyle(
                            color: Colors.white70,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$_attempts / $_maxAttempts',
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFB9A7FF),
                          ),
                        ),
                        const SizedBox(height: 24),
                        TextField(
                          controller: _controller,
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          enabled: !gameFinished,
                          style: const TextStyle(
                            fontSize: 24,
                            color: Colors.black,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Enter your guess',
                            filled: true,
                            fillColor: Colors.white,
                            hintStyle: const TextStyle(color: Colors.black45),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onSubmitted: (_) => _checkGuess(),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: gameFinished ? null : _checkGuess,
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFF7657F6),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            child: const Text(
                              'CHECK MY GUESS',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          _message,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 24),
                        OutlinedButton.icon(
                          onPressed: _startGame,
                          icon: const Icon(Icons.refresh),
                          label: const Text('NEW GAME'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(RockPaperScissorsApp());

class RockPaperScissorsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rock Paper Scissors',
      home: GamePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class GamePage extends StatefulWidget {
  @override
  _GamePageState createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final List<String> _choices = ['Rock', 'Paper', 'Scissors'];
  final Map<String, String> _emoji = {
    'Rock': '🪨',
    'Paper': '📄',
    'Scissors': '✂️',
  };

  String? _userChoice;
  String? _computerChoice;
  String _result = '';

  void _play(String userChoice) {
    final random = Random();
    String computerChoice = _choices[random.nextInt(3)];

    String result;
    if (userChoice == computerChoice) {
      result = "It's a Draw!";
    } else if (
      (userChoice == 'Rock' && computerChoice == 'Scissors') ||
      (userChoice == 'Paper' && computerChoice == 'Rock') ||
      (userChoice == 'Scissors' && computerChoice == 'Paper')
    ) {
      result = "You Win!";
    } else {
      result = "You Lose!";
    }

    setState(() {
      _userChoice = userChoice;
      _computerChoice = computerChoice;
      _result = result;
    });
  }

  Widget _buildChoiceButton(String choice) {
    return ElevatedButton(
      onPressed: () => _play(choice),
      child: Text('${_emoji[choice]} $choice'),
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        textStyle: TextStyle(fontSize: 18),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Rock Paper Scissors')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Choose your move:', style: TextStyle(fontSize: 22)),
            SizedBox(height: 20),
            Wrap(
              spacing: 16,
              children: _choices.map(_buildChoiceButton).toList(),
            ),
            SizedBox(height: 40),
            if (_userChoice != null && _computerChoice != null) ...[
              Text('Your Choice: ${_emoji[_userChoice!]} $_userChoice',
                  style: TextStyle(fontSize: 20)),
              Text('Computer: ${_emoji[_computerChoice!]} $_computerChoice',
                  style: TextStyle(fontSize: 20)),
              SizedBox(height: 20),
              Text(_result,
                  style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue)),
            ]
          ],
        ),
      ),
    );
  }
}

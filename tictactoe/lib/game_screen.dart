import 'dart:math' as math;

// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import 'game_logic.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  List<Player?> _board = List<Player?>.filled(9, null);
  Player _currentPlayer = Player.x;
  List<int>? _winningLine;
  bool _isDraw = false;
  GameMode _mode = GameMode.twoPlayers;
  int _xWins = 0;
  int _oWins = 0;
  int _draws = 0;

  bool get _gameOver => _winningLine != null || _isDraw;

  String get _status {
    if (_winningLine != null) {
      final winner = _board[_winningLine!.first];
      return '${winner == Player.x ? 'X' : 'O'} wins!';
    }
    if (_isDraw) return 'It\'s a draw!';
    if (_mode == GameMode.computer && _currentPlayer == Player.o) {
      return 'Computer is thinking...';
    }
    return '${_currentPlayer == Player.x ? 'X' : 'O'}\'s turn';
  }

  void _newGame() {
    setState(() {
      _board = List<Player?>.filled(9, null);
      _currentPlayer = Player.x;
      _winningLine = null;
      _isDraw = false;
    });
  }

  void _changeMode(GameMode mode) {
    if (_mode == mode) return;
    setState(() => _mode = mode);
    _newGame();
  }

  void _playAt(int index) {
    if (_gameOver ||
        _board[index] != null ||
        (_mode == GameMode.computer && _currentPlayer == Player.o)) {
      return;
    }
    _makeMove(index);
    if (_mode == GameMode.computer &&
        !_gameOver &&
        _currentPlayer == Player.o) {
      _makeMove(chooseComputerMove(_board));
    }
  }

  void _makeMove(int index) {
    setState(() {
      _board[index] = _currentPlayer;
      _winningLine = findWinningLine(_board);
      _isDraw = !_gameOver && isDraw(_board);
      if (_winningLine != null) {
        if (_currentPlayer == Player.x) {
          _xWins++;
        } else {
          _oWins++;
        }
      } else if (_isDraw) {
        _draws++;
      } else {
        _currentPlayer = _currentPlayer == Player.x ? Player.o : Player.x;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Tic-Tac-Toe'), centerTitle: true),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final boardSize = math.min(constraints.maxWidth - 32, 420.0);
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    children: [
                      SegmentedButton<GameMode>(
                        segments: const [
                          ButtonSegment(
                            value: GameMode.twoPlayers,
                            label: Text('Two players'),
                            icon: Icon(Icons.people_outline),
                          ),
                          ButtonSegment(
                            value: GameMode.computer,
                            label: Text('Vs computer'),
                            icon: Icon(Icons.smart_toy_outlined),
                          ),
                        ],
                        selected: {_mode},
                        onSelectionChanged: (selection) =>
                            _changeMode(selection.first),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        _status,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: boardSize,
                        height: boardSize,
                        child: GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: 9,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                              ),
                          itemBuilder: (context, index) => _Cell(
                            player: _board[index],
                            isWinning: _winningLine?.contains(index) ?? false,
                            onTap: () => _playAt(index),
                            colorScheme: colors,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 14,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _Score(label: 'X wins', value: _xWins),
                              _Score(label: 'Draws', value: _draws),
                              _Score(label: 'O wins', value: _oWins),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      FilledButton.icon(
                        onPressed: _newGame,
                        icon: const Icon(Icons.refresh),
                        label: const Text('New Game'),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({
    required this.player,
    required this.isWinning,
    required this.onTap,
    required this.colorScheme,
  });
  final Player? player;
  final bool isWinning;
  final VoidCallback onTap;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isWinning
          ? colorScheme.primaryContainer
          : colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: player == null ? onTap : null,
        borderRadius: BorderRadius.circular(16),
        child: Center(
          child: Text(
            player == null ? '' : (player == Player.x ? 'X' : 'O'),
            style: TextStyle(
              fontSize: 56,
              fontWeight: FontWeight.bold,
              color: player == Player.x
                  ? colorScheme.primary
                  : colorScheme.tertiary,
            ),
          ),
        ),
      ),
    );
  }
}

class _Score extends StatelessWidget {
  const _Score({required this.label, required this.value});
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text('$value', style: Theme.of(context).textTheme.titleLarge),
      Text(label),
    ],
  );
}

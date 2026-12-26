import 'dart:math';

enum Player { x, o }

enum GameMode { twoPlayers, computer }

const List<List<int>> winningCombinations = <List<int>>[
  <int>[0, 1, 2],
  <int>[3, 4, 5],
  <int>[6, 7, 8],
  <int>[0, 3, 6],
  <int>[1, 4, 7],
  <int>[2, 5, 8],
  <int>[0, 4, 8],
  <int>[2, 4, 6],
];

/// Returns the winning cells, or null when nobody has won yet.
List<int>? findWinningLine(List<Player?> board) {
  for (final combination in winningCombinations) {
    final first = board[combination[0]];
    if (first != null &&
        board[combination[1]] == first &&
        board[combination[2]] == first) {
      return combination;
    }
  }
  return null;
}

bool isDraw(List<Player?> board) {
  return findWinningLine(board) == null && board.every((cell) => cell != null);
}

/// The computer wins if possible, blocks X next, otherwise chooses randomly.
int chooseComputerMove(List<Player?> board, {Random? random}) {
  final freeCells = <int>[
    for (var index = 0; index < board.length; index++)
      if (board[index] == null) index,
  ];

  int? winningMove(Player player) {
    for (final index in freeCells) {
      final candidate = List<Player?>.from(board)..[index] = player;
      if (findWinningLine(candidate) != null) return index;
    }
    return null;
  }

  return winningMove(Player.o) ??
      winningMove(Player.x) ??
      freeCells[(random ?? Random()).nextInt(freeCells.length)];
}

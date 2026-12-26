import 'package:flutter_test/flutter_test.dart';

import 'package:tictactoe/game_logic.dart';

void main() {
  test('finds a horizontal winning line', () {
    final board = <Player?>[Player.x, Player.x, Player.x, null, Player.o, null, null, null, Player.o];
    expect(findWinningLine(board), equals(<int>[0, 1, 2]));
  });

  test('finds a diagonal winning line', () {
    final board = <Player?>[Player.o, Player.x, null, null, Player.o, Player.x, Player.x, null, Player.o];
    expect(findWinningLine(board), equals(<int>[0, 4, 8]));
  });

  test('detects a full board without a winner as a draw', () {
    final board = <Player?>[Player.x, Player.o, Player.x, Player.x, Player.o, Player.o, Player.o, Player.x, Player.x];
    expect(findWinningLine(board), isNull);
    expect(isDraw(board), isTrue);
  });
}

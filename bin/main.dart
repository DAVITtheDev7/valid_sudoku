bool rowHasDublicate(List<List<String>> board) {
  for (int i = 0; i < board.length; i++) {
    Set<String> seen = {};

    for (var r in board[i]) {
      if (r != '.') {
        if (seen.contains(r)) {
          return true;
        } else {
          seen.add(r);
        }
      }
    }
  }
  return false;
}

bool columnHasDuplicate(List<List<String>> board) {
  for (int col = 0; col < board[0].length; col++) {
    Set<String> seen = {};

    for (int row = 0; row < board.length; row++) {
      String cell = board[row][col];

      if (cell == ".") continue;

      if (seen.contains(cell)) {
        return true;
      }

      seen.add(cell);
    }
  }

  return false;
}

bool subBoxHasDublicate(List<List<String>> board) {
  for (int boxRow = 0; boxRow < 9; boxRow += 3) {
    for (int boxCol = 0; boxCol < 9; boxCol += 3) {
      Set<String> seen = {};
      for (int i = boxRow; i < boxRow + 3; i++) {
        for (int j = boxCol; j < boxCol + 3; j++) {
          if (board[i][j] != ".") {
            if (seen.contains(board[i][j])) {
              return true;
            } else {
              seen.add(board[i][j]);
            }
          }
        }
      }
    }
  }

  return false;
}

void main() {
  final board = [
    ["5", "3", ".", ".", "7", ".", ".", ".", "6"],
    ["6", ".", ".", "1", "9", "5", ".", ".", "."],
    [".", "9", "8", ".", ".", ".", ".", "8", "."],
    ["8", ".", ".", ".", "6", ".", ".", ".", "3"],
    ["4", ".", ".", "8", ".", "3", ".", ".", "1"],
    ["7", ".", ".", ".", "2", ".", ".", ".", "."],
    [".", "6", ".", ".", ".", ".", "2", "8", "5"],
    [".", ".", ".", "7", "1", "9", ".", ".", "."],
    [".", ".", ".", ".", ".", "8", ".", ".", "9"],
  ];

  bool isValid =
      (rowHasDublicate(board) ||
      columnHasDuplicate(board) ||
      subBoxHasDublicate(board));
  print(isValid);
}

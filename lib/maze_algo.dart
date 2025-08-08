import 'dart:io';

List<List<String>> createMaze(String id) {
  List<List<String>> maze = [
    ['-', '-', '-'],
    ['-', '*', '-'],
    ['-', '-', 'x']
  ];

  List<List<String>> maze2 = [
    ['-', '*', '*', '-', 'x'],
    ['-', '-', '-', '-', '-'],
    ['*', '*', '*', '*', '*']
  ];

  List<List<String>> maze3 = [
    ['-', '-', '-', '-', '-', '-'],
    ['-', '*', '*', '*', '*', '-'],
    ['-', '*', 'x', '-', '-', '-'],
    ['-', '*', '*', '*', '*', '-'],
    ['-', '-', '-', '-', '-', '-']
  ];

  if (id == '2') return maze2;
  if (id == '3') return maze3;

  return maze;
}

bool isOutOfBound(List<List<String>> maze, int row, int col) {
  // check bounds
  bool isColOutside = col < 0 || col == maze[0].length;
  bool isRowOutside = row < 0 || row == maze.length;

  return isColOutside || isRowOutside;
}

bool isWall(maze, int row, int col) {
  // check values
  return maze[row][col] == '*';
}

bool isExit(maze, int row, int col) {
  return maze[row][col] == 'x';
}

void markCell(List<List<String>> maze, int row, int col) {
  maze[row][col] = 'o';
}

bool isMarked(List<List<String>> maze, int row, int col) {
  return maze[row][col] == 'o';
}

void log(String str) {
  stdout.write(str);
}

List<String> moves = [];

void find(List<List<String>> maze, int row, int col, String move) {
  // assert
  if (isOutOfBound(maze, row, col)) return;
  if (isMarked(maze, row, col)) return;
  if (isWall(maze, row, col)) return;

  moves.add(move);

  if (isExit(maze, row, col)) {
    print('solution: $moves');
    moves.removeLast();

    for (var arr in maze) {
      print(arr);
    }

    return;
  }

  markCell(maze, row, col);

  // check nearby
  find(maze, row, col + 1, 'R');
  find(maze, row, col - 1, 'L');
  find(maze, row + 1, col, 'D');
  find(maze, row - 1, col, 'U');

  moves.removeLast();
}

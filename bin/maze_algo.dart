import 'dart:io';

import 'package:maze_algo/maze_algo.dart';

void main(List<String> arguments) {
  int row = 0;
  int col = 0;
  String move = '';

  print('Enter Maze ID: ');
  String? id = stdin.readLineSync();
  if (id == null) return;

  final maze = createMaze(id);

  print('row: ${maze.length} col: ${maze[0].length}');

  for (var arr in maze) {
    print(arr);
  }

  print('========================');

  find(maze, row, col, move);
}

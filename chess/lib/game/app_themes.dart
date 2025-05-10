import 'package:flutter/material.dart';

class AppTheme {
  String name;
  LinearGradient background;
  Color lightTile;
  Color darkTile;
  Color moveHint;
  Color checkHint;
  Color latestMove;
  Color border;

  AppTheme({
    this.name,
    this.background,
    this.lightTile = const Color(0xFFC9B28F),
    this.darkTile = const Color(0xFF69493b),
    this.moveHint = const Color(0xdd5c81c4),
    this.latestMove = const Color(0xccc47937),
    this.checkHint = const Color(0x88ff0000),
    this.border = const Color(0xffffffff),
  });
}

List<AppTheme> get themeList {
  var themeList = <AppTheme>[
    AppTheme(
      name: 'brown',
      background: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [],
      ),
      lightTile: const Color(0xFFC9B28F),
      darkTile: const Color(0xFF69493b),
      moveHint: Colors.green,
      latestMove: const Color(0xccc47937),
      checkHint: const Color(0x88ff0000),
      border: const Color(0xffffffff),
    ),
    AppTheme(
      name: 'blue',
      background: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [],
      ),
      lightTile: Colors.white,
      darkTile: const Color.fromARGB(255, 103, 201, 246),
      moveHint: Colors.brown,
      latestMove: const Color(0xccc47937),
      checkHint: const Color(0x88ff0000),
      border: const Color(0xffffffff),
    ),
    AppTheme(
      name: 'green',
      background: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [],
      ),
      lightTile: Colors.white,
      darkTile: const Color.fromARGB(255, 112, 199, 12),
      moveHint: Colors.orange,
      latestMove: const Color(0xccc47937),
      checkHint: const Color(0x88ff0000),
      border: const Color(0xffffffff),
    ),
    AppTheme(
      name: 'black',
      background: const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [],
      ),
      lightTile: Colors.white,
      darkTile: Colors.grey[500],
      moveHint: Colors.orange,
      latestMove: const Color(0xccc47937),
      checkHint: const Color(0x88ff0000),
      border: const Color(0xffffffff),
    ),
  ];
  themeList.sort((a, b) => a.name.compareTo(b.name));
  return themeList;
}

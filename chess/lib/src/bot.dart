import 'package:chess/game/side_picker.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:chess/game/app_model.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:flutter/cupertino.dart';
import 'promotion_dialog.dart';

class GamePage extends StatefulWidget {
  final AppModel appModel;
  const GamePage(this.appModel, {Key key}) : super(key: key);

  @override
  // ignore: no_logic_in_create_state
  State<GamePage> createState() => _GamePageState(appModel);
}

class _GamePageState extends State<GamePage> {
  AppModel appModel;
  String side;
  String by;
  _GamePageState(this.appModel);

  bool get undoEnabled {
    return widget.appModel.game.board.moveStack.length > 1 &&
        !widget.appModel.isAIsTurn;
  }

  void undo() {
    if (widget.appModel.playingWithAI) {
      widget.appModel.game.undoTwoMoves();
    }
  }

  back() {
    return showDialog(
        context: context,
        barrierDismissible: false, // user must tap button for close dialog!
        builder: (BuildContext context) {
          return AlertDialog(
            content: const Text(
              'Are you sure you want to exit?',
              style: TextStyle(fontWeight: FontWeight.normal, fontSize: 20),
            ),
            title: const Text(
              'Exit',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            actions: <Widget>[
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.black,
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  'Cancel',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                ),
                child: const Text(
                  'Exit',
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
                onPressed: () {
                  navigator.pop(context);
                  navigator.pop(context);
                },
              )
            ],
          );
        });
  }

  gameOver(AppModel appModel) {
    if (appModel.stalemate == false) {
      by = "by checkmate";
      if (appModel.turn == Player.player1) {
        side = "Black Wins";
      } else {
        side = "White Wins";
      }
    } else if (appModel.stalemate == true) {
      side = "   Draw";
      by = "by stalemate";
    }
    return _showAlert(context);
  }

  Widget thinking() {
    if (appModel.isAIsTurn && !appModel.gameOver) {
      return const SizedBox(
        height: 30.0,
        width: 30.0,
        child: CircularProgressIndicator(
          color: Colors.white,
        ),
      );
    }
    return const Text(
      '',
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }

  _showAlert(BuildContext context) async {
    await showDialog(
        context: context,
        builder: (context) => Dialog(
              child: SizedBox(
                  width: 80,
                  height: 300,
                  child: Column(
                    children: [
                      const SizedBox(
                        height: 5,
                      ),
                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          onPressed: () {
                            navigator.pop(context);
                          },
                          icon: const Icon(Icons.close),
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: const [
                          SizedBox(
                            width: 30,
                          ),
                          Text(
                            "Game Over !",
                            style: TextStyle(
                                fontSize: 38, fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 40,
                      ),
                      Row(
                        children: [
                          const SizedBox(
                            width: 60,
                          ),
                          Text(
                            side,
                            style: const TextStyle(
                                fontSize: 30, fontWeight: FontWeight.normal),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          const SizedBox(
                            width: 80,
                          ),
                          Text(
                            by,
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.normal),
                          )
                        ],
                      ),
                    ],
                  )),
            ));
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppModel>(
      builder: (context, appModel, child) {
        if (appModel.promotionRequested) {
          appModel.promotionRequested = false;
          WidgetsBinding.instance
              .addPostFrameCallback((_) => _showPromotionDialog(appModel));
        }
        if (widget.appModel.gameOver == true) {
          WidgetsBinding.instance
              .addPostFrameCallback((_) => gameOver(appModel));
        }
        return WillPopScope(
            onWillPop: _willPopCallback,
            child: SafeArea(
              child: Scaffold(
                  appBar: AppBar(
                    backgroundColor: Colors.black,
                    leading: BackButton(
                        color: Colors.white,
                        onPressed: () {
                          back();
                        }),
                    title: const Text(
                      "Play with Bot",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                    ),
                    titleSpacing: 80,
                  ),
                  body: Container(
                      constraints: const BoxConstraints.expand(),
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage("assets/images/backg.jpg"),
                              fit: BoxFit.cover)),
                      child: Column(children: [
                        const SizedBox(
                          height: 25,
                        ),
                        Container(
                          width: MediaQuery.of(context).size.width - 10,
                          height: 100,
                          decoration: BoxDecoration(
                              color: Colors.black,
                              border: Border.all(
                                color: Colors.white,
                                width: 5,
                              )),
                          child: Row(
                            children: [
                              const SizedBox(
                                width: 10,
                              ),
                              const CircleAvatar(
                                minRadius: 35,
                                maxRadius: 35,
                                backgroundImage:
                                    AssetImage("assets/images/1.png"),
                              ),
                              const SizedBox(
                                width: 30,
                              ),
                              const Text(
                                "Bot",
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              Text(
                                '(Level ${appModel.aiDifficulty})',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              thinking()
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            const SizedBox(
                              width: 5,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: const [
                                SizedBox(
                                  height: 25,
                                ),
                                Text(
                                  "8",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 30,
                                ),
                                Text(
                                  "7",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 35,
                                ),
                                Text(
                                  "6",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 35,
                                ),
                                Text(
                                  "5",
                                  style: TextStyle(
                                      color: Color.fromRGBO(255, 255, 255, 1),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 30,
                                ),
                                Text(
                                  "4",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 35,
                                ),
                                Text(
                                  "3",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 40,
                                ),
                                Text(
                                  "2",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 40,
                                ),
                                Text(
                                  "1",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  width: MediaQuery.of(context).size.width - 14,
                                  height:
                                      MediaQuery.of(context).size.width - 14,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                  ),
                                  child: GameWidget(game: widget.appModel.game),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          children: const [
                            SizedBox(
                              width: 30,
                            ),
                            Text(
                              "a",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              width: 50,
                            ),
                            Text(
                              "b",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              width: 35,
                            ),
                            Text(
                              "c",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              width: 35,
                            ),
                            Text(
                              "d",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              width: 40,
                            ),
                            Text(
                              "e",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              width: 45,
                            ),
                            Text(
                              "f",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              width: 40,
                            ),
                            Text(
                              "g",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(
                              width: 40,
                            ),
                            Text(
                              "h",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Container(
                          width: MediaQuery.of(context).size.width - 10,
                          height: 100,
                          decoration: BoxDecoration(
                              color: Colors.black,
                              border: Border.all(
                                color: Colors.white,
                                width: 5,
                              )),
                          child: Row(
                            children: const [
                              SizedBox(
                                width: 10,
                              ),
                              CircleAvatar(
                                  minRadius: 35,
                                  maxRadius: 35,
                                  backgroundImage:
                                      AssetImage("assets/images/man.png")),
                              SizedBox(
                                width: 30,
                              ),
                              Text(
                                "You",
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              )
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        // ignore: sized_box_for_whitespace
                        Container(
                          width: MediaQuery.of(context).size.width - 10,
                          height: 40,
                          child: Row(
                            children: [
                              const SizedBox(
                                width: 80,
                              ),
                              ElevatedButton.icon(
                                onPressed: () {
                                  setState(() {
                                    widget.appModel.newGame(context);
                                  });
                                },
                                label: const Text("Restart"),
                                icon: const Icon(Icons.restart_alt_rounded),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.black,
                                  foregroundColor: Colors.white,
                                  shadowColor: Colors.white,
                                  shape: const StadiumBorder(),
                                ),
                              ),
                              const SizedBox(
                                width: 30,
                              ),
                              ElevatedButton.icon(
                                onPressed: () {
                                  undoEnabled ? undo() : null;
                                },
                                label: const Text("Undo"),
                                icon: const Icon(Icons.undo_rounded),
                                style: ElevatedButton.styleFrom(
                                    shape: const StadiumBorder(),
                                    backgroundColor: Colors.black,
                                    foregroundColor: Colors.white,
                                    shadowColor: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ]))),
            ));
      },
    );
  }

  void _showPromotionDialog(AppModel appModel) {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return PromotionDialog(appModel);
      },
    );
  }

  Future<bool> _willPopCallback() async {
    if (appModel != null) {
      appModel.exitChessView();
    }
    return true;
  }
}

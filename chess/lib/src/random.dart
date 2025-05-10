import 'package:chess/src/timer_widget.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:chess/game/app_model.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:flutter/cupertino.dart';
import 'promotion_dialog.dart';

class Random extends StatefulWidget {
  final AppModel appModel;
  const Random(this.appModel, {Key key}) : super(key: key);

  @override
  // ignore: no_logic_in_create_state
  State<Random> createState() => _RandomState(appModel);
}

class _RandomState extends State<Random> {
  AppModel appModel;
  _RandomState(this.appModel);

  void change() {
    widget.appModel.playerCount = 2;
  }

  @override
  void initState() {
    change();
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
        if (appModel.gameOver) {
          WidgetsBinding.instance
              .addPostFrameCallback((_) => _gameOverDialog());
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
                          Navigator.pop(context);
                        }),
                    title: const Text(
                      "Random match",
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
                          width: 380,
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
                                "Player 2",
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(
                                width: 50,
                              ),
                              Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(
                                      color: Colors.black,
                                      width: 5,
                                    )),
                                child: Row(
                                  children: [
                                    TimerWidget(
                                      timeLeft: appModel.player2TimeLeft,
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                              )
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
                                  width: MediaQuery.of(context).size.width - 16,
                                  height:
                                      MediaQuery.of(context).size.width - 16,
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
                          width: 380,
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
                                      AssetImage("assets/images/man.png")),
                              const SizedBox(
                                width: 30,
                              ),
                              const Text(
                                "Player 1",
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(
                                width: 50,
                              ),
                              Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                        color: Colors.black,
                                        width: 5,
                                      )),
                                  child: Row(
                                    children: [
                                      TimerWidget(
                                        timeLeft: appModel.player1TimeLeft,
                                        color: Colors.white,
                                      ),
                                    ],
                                  ))
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        // ignore: sized_box_for_whitespace
                        Container(
                          width: 380,
                          height: 60,
                          child: Row(
                            children: [
                              const SizedBox(
                                width: 80,
                              ),
                              ElevatedButton.icon(
                                onPressed: () {},
                                label: const Text("Resign"),
                                icon: const Icon(Icons.flag),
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
                                  _gameOverDialog();
                                },
                                label: const Text("Draw"),
                                icon: const Icon(Icons.handshake),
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

  _gameOverDialog() {
    return showCupertinoDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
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
                    children: const [
                      SizedBox(
                        width: 60,
                      ),
                      Text(
                        "White Wins",
                        style: TextStyle(
                            fontSize: 30, fontWeight: FontWeight.normal),
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: const [
                      SizedBox(
                        width: 80,
                      ),
                      Text(
                        "By Checkmate",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.normal),
                      )
                    ],
                  ),
                ],
              )),
        );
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

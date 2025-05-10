import 'package:chess/src/buffering.dart';
import 'package:chess/src/friend.dart';
import 'package:chess/src/leaderboard.dart';
import 'package:chess/src/random.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:chess/game/app_model.dart';

class Online extends StatefulWidget {
  final AppModel appmodel;
  const Online(this.appmodel, {Key key}) : super(key: key);

  @override
  State<Online> createState() => _OnlineState();
}

class _OnlineState extends State<Online> {
  AppModel appModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          leading: BackButton(
              color: Colors.white,
              onPressed: () {
                navigator.pop(context);
              }),
          title: const Text(
            "Play Online",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
          ),
          titleSpacing: 80,
        ),
        body: Container(
          constraints: const BoxConstraints.expand(),
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/backg.jpg"),
                  fit: BoxFit.cover)),
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 50,
                ),
                Row(children: [
                  const SizedBox(
                    width: 40,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(Buffer.route());
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: Colors.black,
                          border: Border.all(
                            color: Colors.white,
                            width: 3,
                          )),
                      width: 320,
                      height: 160,
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 20,
                          ),
                          Row(
                            children: const [
                              SizedBox(
                                width: 60,
                              ),
                              Text(
                                "Random",
                                style: TextStyle(
                                  fontSize: 30,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: const [
                              SizedBox(
                                width: 60,
                              ),
                              Text(
                                "Match",
                                style: TextStyle(
                                  fontSize: 30,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: const [
                              Icon(
                                Icons.online_prediction,
                                color: Colors.white,
                                size: 30,
                              ),
                              SizedBox(width: 80),
                              Icon(
                                Icons.arrow_forward_sharp,
                                color: Colors.white,
                                size: 30,
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ]),
                const SizedBox(
                  height: 20,
                ),
                Row(children: [
                  const SizedBox(
                    width: 40,
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        widget.appmodel.setTimeLimit(10);
                      });
                      Navigator.push(context,
                          CupertinoPageRoute(builder: (context) {
                        widget.appmodel.newGame(context, notify: false);
                        return Random(widget.appmodel);
                      }));
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: Colors.black,
                          border: Border.all(
                            color: Colors.white,
                            width: 3,
                          )),
                      width: 320,
                      height: 160,
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 20,
                          ),
                          Row(
                            children: const [
                              SizedBox(
                                width: 60,
                              ),
                              Text(
                                "Rewarded",
                                style: TextStyle(
                                  fontSize: 30,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: const [
                              SizedBox(
                                width: 60,
                              ),
                              Text(
                                "Match",
                                style: TextStyle(
                                  fontSize: 30,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: const [
                              Icon(
                                Icons.monetization_on,
                                color: Colors.white,
                                size: 30,
                              ),
                              SizedBox(width: 80),
                              Icon(
                                Icons.arrow_forward_sharp,
                                color: Colors.white,
                                size: 30,
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ]),
                const SizedBox(
                  height: 20,
                ),
                Row(children: [
                  const SizedBox(
                    width: 40,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(Friend.route());
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: Colors.black,
                          border: Border.all(
                            color: Colors.white,
                            width: 3,
                          )),
                      width: 320,
                      height: 160,
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 20,
                          ),
                          Row(
                            children: const [
                              SizedBox(
                                width: 60,
                              ),
                              Text(
                                "Play with a",
                                style: TextStyle(
                                  fontSize: 30,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: const [
                              SizedBox(
                                width: 60,
                              ),
                              Text(
                                "Friend",
                                style: TextStyle(
                                  fontSize: 30,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: const [
                              Icon(
                                Icons.people,
                                color: Colors.white,
                                size: 30,
                              ),
                              SizedBox(width: 80),
                              Icon(
                                Icons.arrow_forward_sharp,
                                color: Colors.white,
                                size: 30,
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ]),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    const SizedBox(
                      width: 100,
                    ),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.leaderboard),
                      label: const Text("Leaderboard"),
                      onPressed: () {
                        Navigator.of(context).push(Leaderboard.route());
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(20),
                        fixedSize: const Size(190, 60),
                        textStyle: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.normal),
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.black,
                        elevation: 15,
                        shadowColor: Colors.white,
                        side: const BorderSide(color: Colors.white, width: 2),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ));
  }
}

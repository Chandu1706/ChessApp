import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';

class Create extends StatefulWidget {
  const Create({Key key}) : super(key: key);
  static Route<dynamic> route() {
    return CupertinoPageRoute(
      builder: (BuildContext context) {
        return const Create();
      },
    );
  }

  @override
  State<Create> createState() => _CreateState();
}

class _CreateState extends State<Create> {
  @override
  void initState() {
    super.initState();
  }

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
            "Create Room",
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
            child: Builder(builder: (context) {
              return SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    const SizedBox(
                      height: 50,
                    ),
                    Container(
                      height: 620,
                      width: 320,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.black, width: 6),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(20))),
                      child: Column(children: const [
                        SizedBox(
                          height: 100,
                        ),
                        Text(
                          "Room created:",
                          style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              decoration: TextDecoration.none),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Text(
                          "Nickname:Chandu",
                          style: TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                              decoration: TextDecoration.none),
                        ),
                        Text(
                          "Room ID:78936632",
                          style: TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                              decoration: TextDecoration.none),
                        ),
                      ]),
                    )
                  ],
                ),
              );
            })));
  }
}

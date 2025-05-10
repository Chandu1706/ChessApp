import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Help extends StatefulWidget {
  const Help({Key key}) : super(key: key);
  static Route<dynamic> route() {
    return CupertinoPageRoute(
      builder: (BuildContext context) {
        return const Help();
      },
    );
  }

  @override
  State<Help> createState() => _HelpState();
}

class _HelpState extends State<Help> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          backgroundColor: Colors.black,
          leading: BackButton(
              color: Colors.white,
              onPressed: () {
                Navigator.pop(context);
              }),
          title: const Text(
            "About",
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
            child: Column(children: <Widget>[
              const SizedBox(
                height: 80,
              ),
              Container(
                height: 600,
                width: 320,
                decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black, width: 6),
                    borderRadius: const BorderRadius.all(Radius.circular(20))),
                child: SingleChildScrollView(
                    child: Column(
                  children: const [Text("Hello")],
                )),
              ),
            ])));
  }
}

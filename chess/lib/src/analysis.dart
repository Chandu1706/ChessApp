import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Analysis extends StatefulWidget {
  const Analysis({Key key}) : super(key: key);

  static Route<dynamic> route() {
    return CupertinoPageRoute(
      builder: (BuildContext context) {
        return const Analysis();
      },
    );
  }

  @override
  State<Analysis> createState() => _AnalysisState();
}

class _AnalysisState extends State<Analysis> {
  static const String a = '0';
  static const String b = '0';
  static const String c = '0';
  static const String d = '0';
  String calculate(a, b, c, d) {
    double k;
    k = ((int.parse(c) / (int.parse(a) - int.parse(b))) * 100);
    return k.toStringAsFixed(2);
  }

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
                Navigator.pop(context);
              }),
          title: const Text(
            "Analysis",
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
          child: Column(
            children: [
              const SizedBox(
                height: 50,
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 20,
                  ),
                  Material(
                    elevation: 50,
                    borderRadius: const BorderRadius.all(Radius.circular(50)),
                    child: Container(
                        width: 160,
                        height: 200,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.black, width: 6),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(20))),
                        child: Column(
                          children: const [
                            Padding(
                              padding: EdgeInsets.all(15),
                              child: Text(
                                "Matches \n played",
                                style: TextStyle(
                                    fontSize: 23, fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10),
                              child: Text(
                                a,
                                style: TextStyle(
                                    fontSize: 35,
                                    fontWeight: FontWeight.normal),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        )),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  Material(
                    elevation: 50,
                    borderRadius: const BorderRadius.all(Radius.circular(50)),
                    child: Container(
                        width: 160,
                        height: 200,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.black, width: 6),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(20))),
                        child: Column(
                          children: const [
                            Padding(
                              padding: EdgeInsets.all(25),
                              child: Text(
                                "Draw",
                                style: TextStyle(
                                    fontSize: 26, fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(0),
                              child: Text(
                                b,
                                style: TextStyle(
                                    fontSize: 35,
                                    fontWeight: FontWeight.normal),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        )),
                  )
                ],
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 20,
                  ),
                  Material(
                    elevation: 50,
                    borderRadius: const BorderRadius.all(Radius.circular(50)),
                    child: Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.black, width: 6),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(20))),
                      child: Column(
                        children: const [
                          Padding(
                            padding: EdgeInsets.all(25),
                            child: Text(
                              "Won",
                              style: TextStyle(
                                  fontSize: 26, fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(0),
                            child: Text(
                              c,
                              style: TextStyle(
                                  fontSize: 35, fontWeight: FontWeight.normal),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  Material(
                    elevation: 50,
                    borderRadius: const BorderRadius.all(Radius.circular(50)),
                    child: Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.black, width: 6),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(20))),
                      child: Column(
                        children: const [
                          Padding(
                            padding: EdgeInsets.all(25),
                            child: Text(
                              "Lost",
                              style: TextStyle(
                                  fontSize: 26, fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(0),
                            child: Text(
                              d,
                              style: TextStyle(
                                  fontSize: 35, fontWeight: FontWeight.normal),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                children: [
                  const SizedBox(
                    width: 80,
                  ),
                  Material(
                    elevation: 50,
                    borderRadius: const BorderRadius.all(Radius.circular(50)),
                    child: Container(
                      width: 200,
                      height: 180,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.black, width: 6),
                          borderRadius:
                              const BorderRadius.all(Radius.circular(20))),
                      child: Column(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(25),
                            child: Text(
                              "Win Percent",
                              style: TextStyle(
                                  fontSize: 26, fontWeight: FontWeight.bold),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(0),
                            child: Text(
                              "${calculate(a, b, c, d)}%",
                              style: const TextStyle(
                                  fontSize: 35, fontWeight: FontWeight.normal),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                ],
              ),
            ],
          ),
        ));
  }
}

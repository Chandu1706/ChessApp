import 'package:chess/src/game_screen.dart';
import 'package:chess/src/premium.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Learn extends StatelessWidget {
  const Learn({Key key}) : super(key: key);

  static Route<dynamic> route() {
    return CupertinoPageRoute(
      builder: (BuildContext context) {
        return const Learn();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Learn"),
      ),
      body: const News(),
    );
  }
}

class News extends StatefulWidget {
  const News({Key key}) : super(key: key);

  @override
  State<News> createState() => _NewsState();
}

class _NewsState extends State<News> {
  ned() {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) => Dialog(
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(32.0))),
        // ignore: sized_box_for_whitespace
        child: Container(
          height: 520,
          width: 500,
          child: Column(children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                  visualDensity: VisualDensity.comfortable,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(
                    Icons.close_sharp,
                    size: 30,
                  )),
            ),
            const SizedBox(
              height: 10,
            ),
            const Icon(
              Icons.diamond,
              size: 50,
            ),
            const SizedBox(
              height: 15,
            ),
            const Text(
              "Premium",
              style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.normal),
            ),
            const SizedBox(
              height: 15,
            ),
            Wrap(
              children: const [
                Text(
                  "  Switch to Premium to access:",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 30,
            ),
            Wrap(
              children: const [
                Icon(Icons.check_circle_outline_rounded),
                Text(
                  "  Rewarded leagues",
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            Wrap(
              children: const [
                Icon(Icons.check_circle_outline_rounded),
                Text(
                  "  No display of Ads",
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            Wrap(
              children: const [
                Icon(Icons.check_circle_outline_rounded),
                Text(
                  "  Complete lessons",
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            const Premium(),
            const SizedBox(
              height: 20,
            ),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    fixedSize: const Size(115, 14)),
                onPressed: () {},
                child: const Text(
                  "Buy",
                  style: TextStyle(fontSize: 18),
                )),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage("assets/images/backg.jpg"),
                fit: BoxFit.cover)),
        // ignore: sized_box_for_whitespace
        child: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 80,
                ),
                Row(children: [
                  const SizedBox(
                    width: 40,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(GameScreen.route());
                    },
                    child: Container(
                      padding: const EdgeInsets.all(60),
                      decoration: BoxDecoration(
                          color: Colors.black,
                          border: Border.all(
                            color: Colors.white,
                            width: 3,
                          )),
                      width: 320,
                      height: 160,
                      child: Row(
                        children: const [
                          Text(
                            "Beginner",
                            style: TextStyle(
                              fontSize: 30,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Icon(
                            Icons.arrow_forward_sharp,
                            color: Colors.white,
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
                    onTap: ned,
                    child: Container(
                      padding: const EdgeInsets.all(60),
                      decoration: BoxDecoration(
                          color: Colors.black,
                          border: Border.all(
                            color: Colors.white,
                            width: 3,
                          )),
                      width: 320,
                      height: 160,
                      child: Row(
                        children: const [
                          Text(
                            "Intermediate",
                            style: TextStyle(
                              fontSize: 30,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Icon(
                            Icons.arrow_forward_sharp,
                            color: Colors.white,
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
                    onTap: ned,
                    child: Container(
                      padding: const EdgeInsets.all(60),
                      decoration: BoxDecoration(
                          color: Colors.black,
                          border: Border.all(
                            color: Colors.white,
                            width: 3,
                          )),
                      width: 320,
                      height: 160,
                      child: Row(
                        children: const [
                          Text(
                            "Advanced",
                            style: TextStyle(
                              fontSize: 30,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Icon(
                            Icons.arrow_forward_sharp,
                            color: Colors.white,
                          )
                        ],
                      ),
                    ),
                  ),
                ]),
              ],
            )));
  }
}

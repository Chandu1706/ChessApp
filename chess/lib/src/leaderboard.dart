import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Leaderboard extends StatefulWidget {
  const Leaderboard({Key key}) : super(key: key);
  static Route<dynamic> route() {
    return CupertinoPageRoute(
      builder: (BuildContext context) {
        return const Leaderboard();
      },
    );
  }

  @override
  State<Leaderboard> createState() => _LeaderboardState();
}

class _LeaderboardState extends State<Leaderboard> {
  List<List<String>> plist = [
    ["1", "chandu", "100"],
    ["1", "chandu", "100"],
    ["1", "chandu", "100"],
  ];
  Widget getListViewWidgets(List<List<String>> plist) {
    List<Widget> list = <Widget>[];
    for (var i = 0; i < plist.length; i++) {
      list.add(
        ListView(padding: const EdgeInsets.all(8), children: <Widget>[
          ListTile(
            leading: Text(plist[i][0]),
            title: Text(plist[i][1]),
            trailing: Text(plist[i][2]),
          ),
        ]),
      );
    }
    return Row(children: list);
  }

  PageController controller = PageController();
  List<bool> isSelected = [true, false];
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
            "Leaderboard",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
          ),
          titleSpacing: 70,
        ),
        body: Container(
            constraints: const BoxConstraints.expand(),
            decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage("assets/images/backg.jpg"),
                    fit: BoxFit.cover)),
            child: Column(children: <Widget>[
              const SizedBox(
                height: 40,
              ),
              Container(
                height: 650,
                width: 320,
                decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black, width: 6),
                    borderRadius: const BorderRadius.all(Radius.circular(20))),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    const Text(
                      "Leaderboard",
                      style:
                          TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(
                      height: 25,
                    ),
                    Center(
                      child: ToggleButtons(
                        constraints: const BoxConstraints(
                            maxWidth: 147,
                            minWidth: 147,
                            minHeight: 50,
                            maxHeight: 50),
                        fillColor: Colors.blue.shade200,
                        selectedColor: Colors.black,
                        onPressed: (int index) {
                          setState(() {
                            if (index == 1) {
                              controller.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut);
                            } else {
                              controller.previousPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeInOut);
                            }
                            for (int i = 0; i < isSelected.length; i++) {
                              isSelected[i] = i == index;
                            }
                          });
                        },
                        isSelected: isSelected,
                        children: const <Widget>[
                          Padding(
                            padding: EdgeInsets.all(10.0),
                            child: Text(
                              'Random',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w500),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Rewarded',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w500),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: PageView(
                        physics: const NeverScrollableScrollPhysics(),
                        controller: controller,
                        children: [
                          Container(
                            color: Colors.red,
                          ),
                          Container(
                            color: Colors.yellow,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            ])));
  }
}

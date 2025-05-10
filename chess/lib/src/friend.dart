import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:chess/res/socket_methods.dart';

class Friend extends StatefulWidget {
  const Friend({Key key}) : super(key: key);
  static Route<dynamic> route() {
    return CupertinoPageRoute(
      builder: (BuildContext context) {
        return const Friend();
      },
    );
  }

  @override
  State<Friend> createState() => _FriendState();
}

class _FriendState extends State<Friend> {
  PageController controller = PageController();
  final TextEditingController _nameController = TextEditingController();
  final SocketMethods _socketMethods = SocketMethods();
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
            "Play with a friend",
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
                      height: 30,
                    ),
                    const Text(
                      "Room",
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
                        fillColor: Colors.blue.shade100,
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
                              'Create',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w500),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Join',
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
                          Column(children: [
                            const SizedBox(
                              height: 50,
                            ),
                            const Text(
                              "Create Room",
                              style: TextStyle(
                                  fontSize: 30, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(
                              height: 40,
                            ),
                            Row(
                              children: const [
                                SizedBox(
                                  width: 30,
                                ),
                                Text(
                                  "Enter a nickname to create a room",
                                  style: TextStyle(
                                      fontStyle: FontStyle.italic,
                                      fontSize: 16),
                                )
                              ],
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 0),
                              child: SizedBox(
                                width: 260,
                                height: 60,
                                child: TextField(
                                  controller: _nameController,
                                  decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(20),
                                        borderSide: const BorderSide(
                                            color: Colors.black),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(20),
                                        borderSide: BorderSide(
                                            color: Colors.blue.shade400),
                                      ),
                                      fillColor: Colors.grey[50],
                                      filled: true,
                                      hintText: 'Enter some nickname',
                                      hintStyle:
                                          TextStyle(color: Colors.grey[500])),
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black,
                                    fixedSize: const Size(115, 14)),
                                onPressed: () {
                                  _socketMethods
                                      .createRoom(_nameController.text);
                                },
                                child: const Text(
                                  "Create",
                                  style: TextStyle(fontSize: 18),
                                )),
                          ]),
                          Column(
                            children: [
                              const SizedBox(
                                height: 50,
                              ),
                              const Text(
                                "Join Room",
                                style: TextStyle(
                                    fontSize: 30, fontWeight: FontWeight.bold),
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
                                    "Enter room ID to join a room",
                                    style: TextStyle(
                                        fontStyle: FontStyle.italic,
                                        fontSize: 16),
                                  )
                                ],
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 0),
                                child: SizedBox(
                                  width: 260,
                                  height: 60,
                                  child: TextField(
                                    decoration: InputDecoration(
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          borderSide: const BorderSide(
                                              color: Colors.black),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          borderSide: BorderSide(
                                              color: Colors.blue.shade400),
                                        ),
                                        fillColor: Colors.grey[50],
                                        filled: true,
                                        hintText: 'Enter Room ID',
                                        hintStyle:
                                            TextStyle(color: Colors.grey[500])),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.black,
                                      fixedSize: const Size(115, 14)),
                                  onPressed: () {},
                                  child: const Text(
                                    "Join",
                                    style: TextStyle(fontSize: 18),
                                  )),
                            ],
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              )
            ])));
  }
}

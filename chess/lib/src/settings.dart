import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:chess/game/app_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:chess/login_register/login_or_register.dart';
import 'package:chess/login_register/login.dart';

class Settings extends StatefulWidget {
  final AppModel appModel;
  const Settings(this.appModel, {Key key}) : super(key: key);

  @override
  // ignore: no_logic_in_create_state
  State<Settings> createState() => _SettingsState(appModel);
}

class _SettingsState extends State<Settings> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  AppModel appModel;
  _SettingsState(this.appModel);

  List<bool> isSelected1 = [true, false, false, false];
  List<bool> isSelected4 = [true, false, false];
  bool forAndroid = true;
  bool forAndroid1 = true;
  bool forAndroid2 = true;
  final user = FirebaseAuth.instance.currentUser;
  int boardtheme = 0;
  int piecetheme = 0;

  Future<void> _displayDialog(BuildContext context, bool isSuccess) async {
    return showDialog(
      context: context,
      barrierDismissible: false, // user must tap button for close dialog!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(isSuccess ? 'Success' : 'Error'),
          content: Text(isSuccess
              ? 'Your account has been successfully deleted.'
              : 'There was an error deleting your account. Please try again.'),
          actions: <Widget>[
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
                if (isSuccess) {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                        builder: (context) => const LoginOrRegister()),
                  ); // Navigate to login page
                }
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> delete(BuildContext context) async {
    return showDialog(
      context: context,
      barrierDismissible: false, // user must tap button for close dialog!
      builder: (BuildContext context) {
        return AlertDialog(
          content: const Text(
            'Are you sure you want to delete?',
            style: TextStyle(fontWeight: FontWeight.normal, fontSize: 20),
          ),
          title: const Text(
            'Delete',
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
                'Confirm',
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
              onPressed: () async {
                Navigator.pop(context); // Close the confirmation dialog
                bool deletionSuccessful = await _deleteAccount();
                await _displayDialog(_scaffoldKey.currentContext,
                    deletionSuccessful); // Show result dialog
              },
            ),
          ],
        );
      },
    );
  }

  Future<bool> _deleteAccount() async {
    try {
      if (user != null && user.isAnonymous) {
        await user.delete();

        return true;
      } else if (user != null) {
        await user.delete();

        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  void loaditToggle() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      forAndroid = (prefs.getBool('forAndroid') ?? true);
      forAndroid1 = (prefs.getBool('forAndroid1') ?? true);
      forAndroid2 = (prefs.getBool('forAndroid2') ?? true);
      isSelected1 = (prefs.getStringList("board") ??
              <String>['true', 'false', 'false', 'false'])
          .map((value) => value == 'true')
          .toList();
      isSelected4 =
          (prefs.getStringList("piece") ?? <String>['true', 'false', 'false'])
              .map((value) => value == 'true')
              .toList();
    });
  }

  setHints(value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    appModel.setShowHints(value);
    prefs.setBool('forAndroid', value);
  }

  setMoves(value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    appModel.setShowMoveHistory(value);
    prefs.setBool('forAndroid1', value);
  }

  setSound(value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    appModel.setSoundEnabled(value);
    prefs.setBool('forAndroid2', value);
  }

  setBoardTheme(value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    appModel.setTheme(value);
    await prefs.setStringList(
        "board", isSelected1.map((value) => value.toString()).toList());
  }

  setPieceTheme(value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    appModel.setPieceTheme(value);
    await prefs.setStringList(
        "piece", isSelected4.map((value) => value.toString()).toList());
  }

  @override
  void initState() {
    super.initState();
    loaditToggle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: BackButton(
            color: Colors.white,
            onPressed: () {
              Navigator.pop(context);
            }),
        title: const Text(
          "Settings",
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
                height: 10,
              ),
              Container(
                height: 710,
                width: 360,
                decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black, width: 6),
                    borderRadius: const BorderRadius.all(Radius.circular(20))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 40,
                    ),
                    Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(20),
                          child: Text(
                            "Move Hints",
                            style: TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(
                          width: 95,
                        ),
                        Switch(
                          activeColor: Colors.green,
                          activeTrackColor: Colors.black,
                          inactiveThumbColor: Colors.blueGrey,
                          inactiveTrackColor: Colors.grey,
                          splashRadius: 50.0,
                          value: forAndroid,
                          onChanged: ((value) {
                            setState(() {
                              setHints(value);
                              forAndroid = value;
                            });
                          }),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(20),
                          child: Text(
                            "Previous Moves",
                            style: TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(
                          width: 50,
                        ),
                        Switch(
                          activeColor: Colors.green,
                          activeTrackColor: Colors.black,
                          inactiveThumbColor: Colors.blueGrey,
                          inactiveTrackColor: Colors.grey,
                          splashRadius: 50.0,
                          value: forAndroid1,
                          onChanged: ((value) {
                            setState(() {
                              setMoves(value);
                              forAndroid1 = value;
                            });
                          }),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.all(20),
                          child: Text(
                            "Sound",
                            style: TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(
                          width: 143,
                        ),
                        Switch(
                          activeColor: Colors.green,
                          activeTrackColor: Colors.black,
                          inactiveThumbColor: Colors.blueGrey,
                          inactiveTrackColor: Colors.grey,
                          splashRadius: 50.0,
                          value: forAndroid2,
                          onChanged: ((value) {
                            setState(() {
                              setSound(value);
                              forAndroid2 = value;
                            });
                          }),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                    Row(
                      children: const [
                        Padding(
                          padding: EdgeInsets.all(20),
                          child: Text(
                            "Board Themes",
                            style: TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        ToggleButtons(
                            isSelected: isSelected1,
                            selectedColor: Colors.white,
                            color: Colors.blue,
                            fillColor: Colors.grey[400],
                            splashColor: Colors.greenAccent,
                            highlightColor: Colors.orange,
                            textStyle:
                                const TextStyle(fontWeight: FontWeight.bold),
                            renderBorder: true,
                            borderColor: Colors.white,
                            borderWidth: 1.5,
                            borderRadius: BorderRadius.circular(0),
                            selectedBorderColor: Colors.black,
                            children: const [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 5),
                                child: Image(
                                  image: AssetImage('assets/images/black.jpeg'),
                                  width: 70,
                                  height: 100,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 5),
                                child: Image(
                                  image: AssetImage('assets/images/blue.jpeg'),
                                  width: 70,
                                  height: 100,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 5),
                                child: Image(
                                  image: AssetImage(
                                    'assets/images/brown.jpeg',
                                  ),
                                  width: 70,
                                  height: 100,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 5),
                                child: Image(
                                  image: AssetImage('assets/images/green.jpeg'),
                                  width: 70,
                                  height: 100,
                                ),
                              ),
                            ],
                            onPressed: (int newIndex) {
                              setState(() {
                                for (int index = 0;
                                    index < isSelected1.length;
                                    index++) {
                                  if (index == newIndex) {
                                    isSelected1[index] = true;
                                    setBoardTheme(index);
                                    boardtheme = index;
                                  } else {
                                    isSelected1[index] = false;
                                  }
                                }
                              });
                            })
                      ],
                    ),
                    Row(children: const [
                      Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(
                          "Piece Themes",
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ]),
                    Row(
                      children: [
                        ToggleButtons(
                            isSelected: isSelected4,
                            selectedColor: Colors.white,
                            color: Colors.blue,
                            fillColor: Colors.grey[400],
                            splashColor: Colors.greenAccent,
                            highlightColor: Colors.orange,
                            textStyle:
                                const TextStyle(fontWeight: FontWeight.bold),
                            renderBorder: true,
                            borderColor: Colors.white,
                            borderWidth: 1.5,
                            borderRadius: BorderRadius.circular(0),
                            selectedBorderColor: Colors.black,
                            children: const [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                child: Image(
                                  image: AssetImage(
                                      'assets/images/pieces/iconic/queenblack.png'),
                                  width: 60,
                                  height: 60,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                child: Image(
                                  image: AssetImage(
                                    'assets/images/pieces/classic/queenblack.png',
                                  ),
                                  width: 60,
                                  height: 60,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                child: Image(
                                  image: AssetImage(
                                    'assets/images/pieces/3d/queenblack.png',
                                  ),
                                  width: 60,
                                  height: 60,
                                ),
                              ),
                            ],
                            onPressed: (int newIndex) {
                              setState(() {
                                for (int index = 0;
                                    index < isSelected4.length;
                                    index++) {
                                  if (index == newIndex) {
                                    isSelected4[index] = true;
                                    setPieceTheme(index);
                                    piecetheme = index;
                                  } else {
                                    isSelected4[index] = false;
                                  }
                                }
                              });
                            })
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(children: [
                      const SizedBox(width: 15),
                      if (!isGuestSignIn)
                        MaterialButton(
                            minWidth: 300,
                            onPressed: () {
                              delete(_scaffoldKey.currentContext);
                            },
                            color: Colors.black,
                            child: Row(
                              children: const [
                                Text(
                                  "Delete Account",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                  ),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Icon(
                                  Icons.delete,
                                  color: Colors.white,
                                )
                              ],
                            ))
                    ])
                  ],
                ),
              ),
            ],
          )),
    );
  }
}

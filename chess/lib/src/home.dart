import 'package:chess/game/app_model.dart';
import 'package:chess/src/bot_ui.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:chess/src/players.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'rate.dart';
//import 'premium.dart';
import 'package:chess/src/settings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// ignore: depend_on_referenced_packages
import 'package:path_provider/path_provider.dart';
// ignore: depend_on_referenced_packages
import 'package:path/path.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
//import 'package:chess/login_register/login.dart'; // Import to access isAnonymous

class Home extends StatefulWidget {
  const Home({Key key}) : super(key: key);

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Consumer<AppModel>(builder: (context, appModel, child) {
      return AppBarExample(appModel);
    });
  }
}

class AppBarExample extends StatefulWidget {
  final AppModel appModel;
  const AppBarExample(this.appModel, {Key key}) : super(key: key);

  @override
  State<AppBarExample> createState() => _AppBarExampleState();
}

class _AppBarExampleState extends State<AppBarExample> {
  AppModel appModel;
  final user = FirebaseAuth.instance.currentUser;
  String uname = 'Name';
  File image;
  bool isEditingText = false;
  TextEditingController editingController;
  static const SystemUiOverlayStyle overlayStyle = SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
      systemNavigationBarDividerColor: Colors.black);

  @override
  void initState() {
    super.initState();
    loadAssets();
    widget.appModel.load();
    editingController = TextEditingController(text: uname);

    // Check if user is anonymous and update username accordingly
    if (user?.isAnonymous ?? false) {
      setState(() {
        uname = '';
        setName('');
      });
    } else {
      loadUsername();
    }
  }

  Future<void> loadAssets() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      uname = (prefs.getString('uname_${user?.email}') ?? 'Name');
    });
  }

  Future<void> setName(String value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (user?.email != null) {
      prefs.setString('uname_${user?.email}', value);
    }
  }

  Future<bool> requestPermissions(Permission permission) async {
    final status = await permission.request();
    return status == PermissionStatus.granted;
  }

  void loadUsername() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      uname = (prefs.getString('uname_${user?.email}') ?? 'Name');
    });
  }

  signout() {
    return showDialog(
        context: this.context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            content: const Text(
              'Are you sure you want to sign out?',
              style: TextStyle(fontWeight: FontWeight.normal, fontSize: 20),
            ),
            title: const Text(
              'Sign out',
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
                  'Sign out',
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
                onPressed: () {
                  FirebaseAuth.instance.signOut();
                  Navigator.pop(context);
                },
              )
            ],
          );
        });
  }

  void imagePickerOption() {
    Get.bottomSheet(SingleChildScrollView(
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
        child: Container(
          margin: const EdgeInsets.all(0),
          height: 250,
          child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "   Pick Image from",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  ElevatedButton.icon(
                    onPressed: () async {
                      if (await requestPermissions(Permission.camera)) {
                        pickImage(ImageSource.camera);
                      }
                    },
                    icon: const Icon(
                      Icons.camera,
                      color: Colors.black,
                    ),
                    label: const Text(
                      "Camera",
                      style: TextStyle(color: Colors.black),
                    ),
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.white),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  ElevatedButton.icon(
                    onPressed: () async {
                      if (await requestPermissions(Permission.photos)) {
                        pickImage(ImageSource.gallery);
                      }
                    },
                    icon: const Icon(
                      Icons.image,
                      color: Colors.black,
                    ),
                    label: const Text(
                      "Gallery",
                      style: TextStyle(color: Colors.black),
                    ),
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.white),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      Get.back();
                    },
                    icon: const Icon(
                      Icons.close,
                      color: Colors.black,
                    ),
                    label: const Text(
                      "Close",
                      style: TextStyle(color: Colors.black),
                    ),
                    style:
                        ElevatedButton.styleFrom(backgroundColor: Colors.white),
                  )
                ],
              )),
        ),
      ),
    ));
  }

  Future<void> pickImage(ImageSource imageType) async {
    try {
      final image = await ImagePicker().pickImage(source: imageType);
      if (image == null) {
        return;
      }
      final imagePermanant = await saveImagePermanently(image.path);
      setState(() {
        this.image = imagePermanant;
      });
      Get.back();
    } catch (error) {
      debugPrint(error.toString());
    }
  }

  Future<File> saveImagePermanently(String imagePath) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final directory = await getApplicationDocumentsDirectory();
    final name = basename(imagePath);
    final image = File('${directory.path}/$name');
    prefs.setString('image', image.path);
    return File(imagePath).copy(image.path);
  }

  Future<void> _displayTextInputDialog(BuildContext context) async {
    final TextEditingController textController = TextEditingController();
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Enter your Username:'),
          content: TextField(
            controller: textController,
            decoration: const InputDecoration(hintText: "username"),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  uname = textController.text;
                  setName(uname);
                });
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  username() {
    return GestureDetector(
      onTap: () {
        _displayTextInputDialog(this.context);
      },
      child: Row(
        children: [
          Text(
            uname,
            style: const TextStyle(fontSize: 18),
          ),
          const Icon(
            Icons.edit,
            color: Colors.white,
            size: 20,
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppModel>(builder: (context, appModel, child) {
      return AnnotatedRegion<SystemUiOverlayStyle>(
        value: overlayStyle,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          resizeToAvoidBottomInset: false,
          drawerEnableOpenDragGesture: true,
          drawer: Drawer(
            child: ListView(
              padding: const EdgeInsets.all(0),
              children: [
                UserAccountsDrawerHeader(
                  accountName: username(),
                  accountEmail: Text(user?.email ?? 'Signed in as guest'),
                  currentAccountPicture: GestureDetector(
                    onTap: (() {
                      imagePickerOption();
                    }),
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.white,
                          ),
                          borderRadius: BorderRadius.circular(40)),
                      // Replace ClipOval with the following:
                      child: ClipOval(
                        child: image == null
                            ? Image.asset(
                                "assets/images/1.png", // Default placeholder image
                                width: 70,
                                height: 72,
                                fit: BoxFit.cover,
                              )
                            : Image.file(
                                image,
                                width: 70,
                                height: 72,
                                fit: BoxFit.cover,
                              ),
                      ),
                    ),
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.black,
                  ),
                ),
                const SizedBox(
                  height: 80,
                ),
                ListTile(
                  leading: const Icon(Icons.star),
                  iconColor: Colors.black,
                  title: const Text('Rate', style: TextStyle(fontSize: 18)),
                  onTap: () {
                    showDialog(
                      context: context,
                      barrierDismissible: true,
                      builder: (context) => dialog,
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.settings),
                  iconColor: Colors.black,
                  title: const Text('Settings', style: TextStyle(fontSize: 18)),
                  onTap: () {
                    Navigator.push(context,
                        CupertinoPageRoute(builder: (context) {
                      appModel.newGame(context, notify: false);
                      return Settings(appModel);
                    }));
                  },
                ),
                ListTile(
                    leading: const Icon(Icons.logout),
                    iconColor: Colors.black,
                    title: const Text('Logout', style: TextStyle(fontSize: 18)),
                    onTap: () {
                      signout();
                    }),
                const SizedBox(
                  height: 280,
                ),
                const ListTile(
                  title: Text(
                    "Version - 1.0.0+1",
                    textAlign: TextAlign.center,
                  ),
                )
              ],
            ),
          ),
          appBar: AppBar(
            backgroundColor: Colors.black,
            toolbarOpacity: 0.9,
            toolbarHeight: 70,
            leadingWidth: 56.0,
            title: Row(
              children: const [
                Image(
                  image: AssetImage("assets/images/crown.png"),
                  height: 30,
                  color: Colors.white,
                ),
                SizedBox(width: 10),
                Text("Chess"),
              ],
            ),
            titleSpacing: 90.0,
          ),
          body: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage("assets/images/backg.jpg"),
                    fit: BoxFit.cover)),
            child: Buttons(appModel),
          ),
        ),
      );
    });
  }
}

class Buttons extends StatelessWidget {
  final AppModel appModel;

  const Buttons(this.appModel, {Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Column(
          children: <Widget>[
            const SizedBox(
              height: 130,
            ),
            const SizedBox(
              height: 100,
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.people),
              label: const Text("2 Players"),
              onPressed: () {
                appModel.setPlayerCount(2);
                Navigator.push(context, CupertinoPageRoute(builder: (context) {
                  appModel.newGame(context, notify: false);
                  return Players(appModel);
                }));
              },
              style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(20),
                  fixedSize: const Size(280, 80),
                  textStyle: const TextStyle(
                      fontSize: 25, fontWeight: FontWeight.normal),
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                  elevation: 15,
                  shadowColor: Colors.white,
                  side: const BorderSide(color: Colors.white, width: 2),
                  shape: const StadiumBorder()),
            ),
            const SizedBox(
              height: 60,
            ),
            ElevatedButton.icon(
              icon: const Icon(Icons.computer),
              label: const Text("Play Bot"),
              onPressed: () {
                appModel.setPlayerCount(1);
                Navigator.push(context, CupertinoPageRoute(builder: (context) {
                  appModel.newGame(context, notify: false);
                  return BotUi(appModel);
                }));
              },
              style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(20),
                  fixedSize: const Size(280, 80),
                  textStyle: const TextStyle(
                      fontSize: 25, fontWeight: FontWeight.normal),
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                  elevation: 15,
                  shadowColor: Colors.white,
                  side: const BorderSide(color: Colors.white, width: 2),
                  shape: const StadiumBorder()),
            ),
            const SizedBox(
              height: 30,
            ),
          ],
        ),
      ),
    );
  }
}

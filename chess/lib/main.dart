import 'package:chess/auth/auth_page.dart';
import 'package:chess/game/app_model.dart';
import 'package:chess/game/shared_functions.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:chess/auth/firebase_options.dart';
import 'package:flame/flame.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(
    ChangeNotifierProvider(
        create: (context) => AppModel(), child: const MyApp()),
  );
  loadFlameAssets();
}

Future<void> loadFlameAssets() async {
  List<String> pieceImages = [];
  for (var theme in pieceThemes) {
    for (var color in ['black', 'white']) {
      for (var piece in ['king', 'queen', 'rook', 'bishop', 'knight', 'pawn']) {
        pieceImages.add('pieces/${formatPieceTheme(theme)}/$piece$color.png');
      }
    }
  }
  await Flame.images.loadAll(pieceImages);
}

class MyApp extends StatefulWidget {
  const MyApp({Key key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScopeNode currentFocus = FocusScope.of(context);
        if (currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
        }
      },
      child: const GetMaterialApp(
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.dark,
        home: AuthPage(),
      ),
    );
  }
}

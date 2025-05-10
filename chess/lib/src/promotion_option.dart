import 'package:chess/game/chess_piece.dart';
import '/game/shared_functions.dart';
import '/game/app_model.dart';
import '/game/side_picker.dart';
import 'package:flutter/cupertino.dart';

class PromotionOption extends StatelessWidget {
  final AppModel appModel;
  final ChessPieceType promotionType;

  const PromotionOption(this.appModel, this.promotionType, {Key key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      child: Image(
        image: AssetImage(
          'assets/images/pieces/${formatPieceTheme(appModel.pieceTheme)}'
          '/${pieceTypeToString(promotionType)}${playerColor()}.png',
        ),
      ),
      onPressed: () {
        appModel.game.promote(promotionType);
        appModel.update();
        Navigator.pop(context);
      },
    );
  }

  String playerColor() {
    return appModel.turn == Player.player1 ? 'white' : 'black';
  }
}

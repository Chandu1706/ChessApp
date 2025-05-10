import 'package:flutter/material.dart';

class Premium extends StatefulWidget {
  const Premium({Key key}) : super(key: key);

  @override
  State<Premium> createState() => _PremiumState();
}

class _PremiumState extends State<Premium> {
  List<bool> isSelected = [
    true,
    false,
  ];
  @override
  Widget build(BuildContext context) {
    return ToggleButtons(
      renderBorder: true,
      selectedBorderColor: Colors.blue[900],
      borderColor: Colors.black,
      fillColor: Colors.blue[200],
      color: Colors.black,
      selectedColor: Colors.black,
      borderWidth: 1.5,
      isSelected: isSelected,
      children: const [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text('Monthly \$10',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text('Yearly \$100',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
        ),
      ],
      onPressed: (int newIndex) {
        setState(() {
          // looping through the list of booleans values
          for (int index = 0; index < isSelected.length; index++) {
            // checking for the index value
            if (index == newIndex) {
              // one button is always set to true
              isSelected[index] = true;
            } else {
              // other two will be set to false and not selected
              isSelected[index] = false;
            }
          }
        });
      },
    );
  }
}

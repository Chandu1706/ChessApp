import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Beginner extends StatefulWidget {
  const Beginner({Key key}) : super(key: key);
  static Route<dynamic> route() {
    return CupertinoPageRoute(
      builder: (BuildContext context) {
        return const Beginner();
      },
    );
  }

  @override
  State<Beginner> createState() => _BeginnerState();
}

class _BeginnerState extends State<Beginner> {
  double _value = 3;
  List<bool> isSelected = [
    true,
    false,
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: const Text("Beginner Lessons"),
        ),
        body: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage("assets/images/backg.jpg"),
                  fit: BoxFit.cover)),
          child: Column(
            children: [
              const SizedBox(
                height: 80,
              ),
              Container(
                height: 520,
                width: 320,
                decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.black, width: 6),
                    borderRadius: const BorderRadius.all(Radius.circular(20))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 50,
                    ),
                    Row(
                      children: const [
                        SizedBox(
                          width: 20,
                        ),
                        Padding(
                          padding: EdgeInsets.all(10),
                          child: Text(
                            "Select Bot Difficulty",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 30, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const SizedBox(
                          width: 50,
                        ),
                        Slider(
                          min: 1,
                          max: 6,
                          value: _value,
                          divisions: 5,
                          label: '${_value.round()}',
                          onChanged: (value) {
                            setState(() {
                              _value = value;
                            });
                          },
                        )
                      ],
                    ),
                    Row(
                      children: [
                        const SizedBox(
                          width: 100,
                        ),
                        const Text(
                          "Level ",
                          style: TextStyle(
                              fontSize: 26, fontWeight: FontWeight.w500),
                        ),
                        Text(
                          _value.toStringAsPrecision(1),
                          style: const TextStyle(
                              fontSize: 26, fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Row(
                      children: const [
                        SizedBox(
                          width: 60,
                        ),
                        Padding(
                          padding: EdgeInsets.all(10),
                          child: Text(
                            "Choose Side",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 30, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        const SizedBox(
                          width: 85,
                        ),
                        ToggleButtons(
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
                              child: Text('White',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500)),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text('Black',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500)),
                            ),
                          ],
                          onPressed: (int newIndex) {
                            setState(() {
                              // looping through the list of booleans values
                              for (int index = 0;
                                  index < isSelected.length;
                                  index++) {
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
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Row(
                      children: [
                        const SizedBox(
                          width: 95,
                        ),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.all(0),
                              fixedSize: const Size(120, 60),
                              textStyle: const TextStyle(
                                  fontSize: 25, fontWeight: FontWeight.normal),
                              foregroundColor: Colors.white,
                              backgroundColor: Colors.black,
                              elevation: 15,
                              shadowColor: Colors.white,
                              side: const BorderSide(
                                  color: Colors.white, width: 2),
                              shape: const StadiumBorder()),
                          child: const Text("Play "),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
// ignore: library_prefixes
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Buffer extends StatefulWidget {
  const Buffer({Key key}) : super(key: key);
  static Route<dynamic> route() {
    return CupertinoPageRoute(
      builder: (BuildContext context) {
        return const Buffer();
      },
    );
  }

  @override
  State<Buffer> createState() => _BufferState();
}

class _BufferState extends State<Buffer> {
  IO.Socket _socket;
  connectSocket() {
    _socket.onConnect((data) => (data));
    _socket.onConnectError((data) => (data));
    _socket.onDisconnect((data) => (data));
  }

  @override
  void initState() {
    super.initState();
    _socket = IO.io('http://192.168.94.111:3000',
        IO.OptionBuilder().setTransports(['websocket']).build());
    connectSocket();
  }

  String buffer = "Finding for a match...";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          leading: BackButton(
              color: Colors.white,
              onPressed: () {
                setState(() {
                  _socket.disconnect();
                });
                navigator.pop(context);
              }),
          title: const Text(
            "Random match",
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
              children: <Widget>[
                const SizedBox(
                  height: 50,
                ),
                Container(
                  height: 620,
                  width: 320,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.black, width: 6),
                      borderRadius:
                          const BorderRadius.all(Radius.circular(20))),
                  child: Column(children: [
                    const SizedBox(
                      height: 100,
                    ),
                    const CircularProgressIndicator(),
                    const SizedBox(
                      height: 40,
                    ),
                    Text(
                      buffer,
                      style: const TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          decoration: TextDecoration.none),
                    ),
                  ]),
                )
              ],
            )));
  }
}

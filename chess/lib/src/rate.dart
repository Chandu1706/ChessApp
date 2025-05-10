import 'package:flutter/material.dart';
import 'package:rating_dialog/rating_dialog.dart';
import 'package:url_launcher/url_launcher.dart';

final dialog = RatingDialog(
  initialRating: 5.0,
  title: const Text(
    'Rate Me',
    textAlign: TextAlign.center,
    style: TextStyle(
      fontSize: 25,
      fontWeight: FontWeight.bold,
    ),
  ),
  message: const Text(
    'Tap a star to rate!\nYour feedback is valuable.',
    textAlign: TextAlign.center,
    style: TextStyle(fontSize: 15),
  ),
  image: const Image(
    image: AssetImage("assets/images/crown.png"),
    height: 60,
    width: 50,
  ),
  submitButtonText: "Submit",
  submitButtonTextStyle: const TextStyle(
    fontSize: 20,
    color: Colors.black,
  ),
  showCloseButton: true,
  enableComment: false,
  onCancelled: () => (null),
  onSubmitted: (response) {
    if (response.rating >= 3.0) {
      launchPlayStore();
    }
  },
);
Future<void> launchPlayStore() async {
  final Uri url = Uri.parse(
      'https://play.google.com/store/apps/details?id=com.example.chess'); // Replace with your app's Play Store URL
  if (await canLaunchUrl(url)) {
    await launchUrl(url);
  } else {
    throw 'Could not launch $url';
  }
}

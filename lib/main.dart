import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MoodApp());
}

class MoodApp extends StatelessWidget {
  const MoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MoodHome(),
    );
  }
}

class MoodHome extends StatefulWidget {
  const MoodHome({super.key});

  @override
  State<MoodHome> createState() => _MoodHomeState();
}

class _MoodHomeState extends State<MoodHome> {

  String mood = "No mood selected";

  @override
  void initState() {
    super.initState();
    loadMood();
  }

  Future<void> saveMood(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("mood", value);
    setState(() => mood = value);
  }

  Future<void> loadMood() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      mood = prefs.getString("mood") ?? "No mood selected";
    });
  }

  Widget moodButton(String text, String emoji) {
    return ElevatedButton(
      onPressed: () => saveMood("$emoji  $text"),
      child: Text("$emoji  $text", style: const TextStyle(fontSize: 18)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daily Mood Tracker")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Today's Mood:",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(mood, style: const TextStyle(fontSize: 24)),

          const SizedBox(height: 40),

          moodButton("Happy", "😊"),
          moodButton("Sad", "😢"),
          moodButton("Angry", "😡"),
          moodButton("Sleepy", "😴"),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Buttons of Logic',
      home: const LogicPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LogicPage extends StatefulWidget {
  const LogicPage({super.key});

  @override
  State<LogicPage> createState() => _LogicPageState();
}

class _LogicPageState extends State<LogicPage> {
  int value = 0;
  List<int> history = [];
  int zeroStreak = 0;
  bool disabled = false;

  void updateValue(int newValue, {bool isReset = false}) {
    setState(() {
      value = newValue;

      history.insert(0, value);
      if (history.length > 5) {
        history.removeLast();
      }

      if (isReset) {
        zeroStreak = 0;
        disabled = false;
      } else {
        if (value == 0) {
          zeroStreak++;
        } else {
          zeroStreak = 0;
        }
      }

      if (zeroStreak >= 3) {
        disabled = true;
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Peringatan"),
            content: const Text("Nilai 0 tercapai 3 kali berturut-turut"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"),
              )
            ],
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Buttons of Logic")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "$value",
              style: const TextStyle(fontSize: 48),
            ),
            Text(
              value % 2 == 0 ? "Genap" : "Ganjil",
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: disabled ? null : () => updateValue(value + 1),
                  child: const Text("+1"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: disabled ? null : () => updateValue(value - 1),
                  child: const Text("-1"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => updateValue(0, isReset: true),
                  child: const Text("Reset"),
                ),
              ],
            ),

            const SizedBox(height: 20),
            const Text("Riwayat (Terbaru → Terlama):"),
            ...history.map((e) => Text(e.toString()))
          ],
        ),
      ),
    );
  }
}

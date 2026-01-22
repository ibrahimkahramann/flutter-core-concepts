import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Widget Lifecycle Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Page")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Start Demo (Go to Counter)"),
          onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CounterPage())
            );
          },
        ),
      ),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;
  Timer? _timer;

  /// [initState] is called once when the stateful widget is inserted into the tree.
  /// This is the ideal place for initialization logic, such as:
  /// - Subscribing to streams
  /// - Initializing controllers (AnimationController, TextEditingController)
  /// - Starting timers or API calls
  @override
  void initState() {
    super.initState();
    debugPrint("CounterPage: initState called. Widget created.");

    // Start a periodic timer that ticks every second.
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      // Always check 'mounted' before calling setState in an asynchronous callback.
      // If the widget has been removed from the tree, calling setState would throw an error.
      if (mounted) {
        setState(() {
          _counter++;
        });
      }

      debugPrint("Counter Tick: $_counter");
    });
  }

  /// [dispose] is called when the widget is permanently removed from the widget tree.
  /// It is CRITICAL to clean up resources here to prevent MEMORY LEAKS.
  ///
  /// Common cleanup tasks:
  /// - Canceling timers
  /// - Unsubscribing from streams
  /// - Disposing controllers (e.g., _controller.dispose())
  @override
  void dispose() {
    debugPrint("CounterPage: dispose called. Widget destroyed.");

    // SAFETY CHECK: We MUST cancel the timer.
    // If we don't, the timer continues running in the background even after
    // the user leaves this screen, eventually printing logs or trying to update
    // a non-existent widget, consuming memory and CPU.
    _timer?.cancel();
    
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Counter")),
      body: Center(
        child: Text(
          "Time: $_counter",
          style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
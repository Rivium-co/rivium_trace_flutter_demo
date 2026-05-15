import 'package:flutter/material.dart';
import 'package:rivium_trace_flutter_sdk/rivium_trace_flutter_sdk.dart';

void main() async {
  // IMPORTANT: Initialize RiviumTrace FIRST, before WidgetsFlutterBinding.
  // Get your API key at https://rivium.co — replace the placeholder below.
  await RiviumTrace.initWithZone(
    RiviumTraceConfig(
      apiKey: 'YOUR_RIVIUM_API_KEY',
      environment: 'production',
      release: '1.0.0',
      captureUncaughtErrors: true,
    ),
    () async {
      // Move all initialization inside this callback
      WidgetsFlutterBinding.ensureInitialized();

      // Any other async initialization goes here
      // await Firebase.initializeApp();
      // await setupDatabase();
      RiviumTrace.enableLogging(
        sourceId: 'my-flutter-app',
        sourceName: 'My Flutter App',
        batchSize: 50,
        flushInterval: Duration(seconds: 5),
      );
      RiviumTrace.enableGestureBreadcrumbs();
      runApp(MyApp());
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rivium Trace Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Rivium Trace Demo'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  @override
  void initState() {
    super.initState();
    RiviumTrace.info(
      'User login successful',
      metadata: {'user_id': 'user_123'},
    );

    RiviumTrace.warn(
      'Slow API response',
      metadata: {'endpoint': '/api/users', 'duration_ms': 2500},
    );

    RiviumTrace.logError(
      'Database query failed',
      metadata: {'error': 'Connection timeout'},
    );
  }

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            ElevatedButton(
              onPressed: () {
                throw Exception('My first Rivium Trace error');
              },
              child: Text('Throw an error'),
            ),
            ElevatedButton(
              onPressed: () async {
                Future.delayed(Duration(milliseconds: 100), () {
                  throw Exception('Async error caught by initWithZone');
                });
              },
              child: Text('Throw async error'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}

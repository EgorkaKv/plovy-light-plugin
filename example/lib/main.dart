import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:plovlight_plugin/plovlight_plugin.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: TorchPage(),
    );
  }
}

class TorchPage extends StatefulWidget {
  const TorchPage({super.key});

  @override
  State<TorchPage> createState() => _TorchPageState();
}

class _TorchPageState extends State<TorchPage> {
  bool _isOn = false;
  String? _error;

  Future<void> _toggle() async {
    final next = !_isOn;
    try {
      await PlovlightPlugin.toggleTorch(enable: next);
      setState(() {
        _isOn = next;
        _error = null;
      });
    } on PlatformException catch (e) {
      setState(() => _error = e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Plovlight Plugin')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              _isOn ? Icons.flashlight_on : Icons.flashlight_off,
              size: 80,
              color: _isOn ? Colors.amber : Colors.grey,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _toggle,
              child: Text(_isOn ? 'Turn Off' : 'Turn On'),
            ),
            if (_error != null) ...<Widget>[
              const SizedBox(height: 16),
              Text(
                _error!,
                style: const TextStyle(color: Colors.red),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

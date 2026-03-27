import 'package:flutter/material.dart';

class ButtonsDemoScreen extends StatefulWidget {
  const ButtonsDemoScreen({super.key});

  @override
  State<ButtonsDemoScreen> createState() => _ButtonsDemoScreenState();
}

class _ButtonsDemoScreenState extends State<ButtonsDemoScreen> {
  int _counter = 0;
  bool _isLoading = false;

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Future<void> _simulateLoading() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isLoading = false);
    _showSnackBar('Loading complete!');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buttons Demo'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Counter section
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Counter: $_counter',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => setState(() => _counter--),
                          icon: const Icon(Icons.remove),
                          label: const Text('Decrease'),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => setState(() => _counter++),
                          icon: const Icon(Icons.add),
                          label: const Text('Increase'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ElevatedButton
            const Text('ElevatedButton',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => _showSnackBar('ElevatedButton pressed'),
              child: const Text('Elevated Button'),
            ),
            const SizedBox(height: 16),

            // TextButton
            const Text('TextButton',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => _showSnackBar('TextButton pressed'),
              child: const Text('Text Button'),
            ),
            const SizedBox(height: 16),

            // OutlinedButton
            const Text('OutlinedButton',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => _showSnackBar('OutlinedButton pressed'),
              child: const Text('Outlined Button'),
            ),
            const SizedBox(height: 16),

            // IconButton
            const Text('IconButton',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  onPressed: () => _showSnackBar('Favorite pressed'),
                  icon: const Icon(Icons.favorite),
                  color: Colors.red,
                ),
                IconButton(
                  onPressed: () => _showSnackBar('Share pressed'),
                  icon: const Icon(Icons.share),
                  color: Colors.blue,
                ),
                IconButton(
                  onPressed: () => _showSnackBar('Bookmark pressed'),
                  icon: const Icon(Icons.bookmark),
                  color: Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Loading Button
            const Text('Loading Button',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: _isLoading ? null : _simulateLoading,
              child: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Load Data'),
            ),
            const SizedBox(height: 16),

            // FilledButton
            const Text('FilledButton',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: () => _showSnackBar('FilledButton pressed'),
              child: const Text('Filled Button'),
            ),
            const SizedBox(height: 8),
            FilledButton.tonal(
              onPressed: () => _showSnackBar('FilledButton.tonal pressed'),
              child: const Text('Filled Tonal Button'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _counter = 0),
        tooltip: 'Reset Counter',
        child: const Icon(Icons.refresh),
      ),
    );
  }
}

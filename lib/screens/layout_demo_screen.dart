import 'package:flutter/material.dart';

class LayoutDemoScreen extends StatelessWidget {
  const LayoutDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Layouts Demo'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Row/Column'),
              Tab(text: 'Stack'),
              Tab(text: 'Wrap'),
              Tab(text: 'Container'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildRowColumnDemo(),
            _buildStackDemo(),
            _buildWrapDemo(),
            _buildContainerDemo(),
          ],
        ),
      ),
    );
  }

  Widget _buildRowColumnDemo() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Row Example',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _colorBox(Colors.red, 'R'),
              _colorBox(Colors.green, 'G'),
              _colorBox(Colors.blue, 'B'),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Column Example',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Column(
            children: [
              _colorBox(Colors.orange, '1', width: double.infinity),
              const SizedBox(height: 8),
              _colorBox(Colors.purple, '2', width: double.infinity),
              const SizedBox(height: 8),
              _colorBox(Colors.teal, '3', width: double.infinity),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Expanded Example',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(flex: 1, child: _colorBox(Colors.red, '1')),
              const SizedBox(width: 8),
              Expanded(flex: 2, child: _colorBox(Colors.green, '2')),
              const SizedBox(width: 8),
              Expanded(flex: 1, child: _colorBox(Colors.blue, '1')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStackDemo() {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              color: Colors.blue.shade200,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: Colors.green.shade300,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.orange.shade400,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          const Positioned(
            bottom: 20,
            right: 20,
            child: CircleAvatar(
              backgroundColor: Colors.red,
              child: Icon(Icons.star, color: Colors.white),
            ),
          ),
          const Positioned(
            top: 20,
            left: 20,
            child: CircleAvatar(
              backgroundColor: Colors.purple,
              child: Icon(Icons.favorite, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWrapDemo() {
    final colors = [
      Colors.red,
      Colors.green,
      Colors.blue,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.pink,
      Colors.amber,
      Colors.cyan,
      Colors.lime,
      Colors.indigo,
      Colors.brown,
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Wrap Widget',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: colors
                .map((color) => Chip(
                      avatar: CircleAvatar(backgroundColor: color),
                      label: Text(color.value.toRadixString(16).substring(2, 8)),
                    ))
                .toList(),
          ),
          const SizedBox(height: 24),
          const Text('Wrap with Actions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ActionChip(label: const Text('Action 1'), onPressed: () {}),
              ActionChip(label: const Text('Action 2'), onPressed: () {}),
              ActionChip(label: const Text('Action 3'), onPressed: () {}),
              ActionChip(label: const Text('Action 4'), onPressed: () {}),
              ActionChip(label: const Text('Action 5'), onPressed: () {}),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContainerDemo() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Basic container
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue, width: 2),
            ),
            child: const Text('Basic Container with padding and border'),
          ),

          // Gradient container
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.purple, Colors.blue],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Gradient Container',
              style: TextStyle(color: Colors.white, fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ),

          // Shadow container
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Text(
              'Container with Shadow',
              textAlign: TextAlign.center,
            ),
          ),

          // Image background container
          Container(
            width: double.infinity,
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey.shade300,
            ),
            child: const Center(
              child: Icon(Icons.image, size: 64, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  Widget _colorBox(Color color, String label,
      {double width = 80, double height = 80}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
    );
  }
}


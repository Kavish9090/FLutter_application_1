import 'package:flutter/material.dart';
import 'buttons_demo_screen.dart';
import 'list_demo_screen.dart';
import 'form_demo_screen.dart';
import 'layout_demo_screen.dart';
import 'navigation_demo_screen.dart';
import 'state_demo_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Peer Training'),
        centerTitle: true,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildDemoCard(
              context,
              icon: Icons.touch_app,
              title: 'Buttons',
              color: Colors.blue,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ButtonsDemoScreen()),
              ),
            ),
            _buildDemoCard(
              context,
              icon: Icons.list,
              title: 'Lists',
              color: Colors.green,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ListDemoScreen()),
              ),
            ),
            _buildDemoCard(
              context,
              icon: Icons.edit_note,
              title: 'Forms',
              color: Colors.orange,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FormDemoScreen()),
              ),
            ),
            _buildDemoCard(
              context,
              icon: Icons.dashboard,
              title: 'Layouts',
              color: Colors.purple,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LayoutDemoScreen()),
              ),
            ),
            _buildDemoCard(
              context,
              icon: Icons.navigation,
              title: 'Navigation',
              color: Colors.teal,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NavigationDemoScreen()),
              ),
            ),
            _buildDemoCard(
              context,
              icon: Icons.settings,
              title: 'State',
              color: Colors.red,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StateDemoScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDemoCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color.withOpacity(0.8), color],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: Colors.white),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// App root: MaterialApp -> HomeScreen
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Week 13 Static Screen',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

/// Static Home screen based on the Week 1-2 Figma wireframe:
/// App bar (menu + title + search), image/banner, heading,
/// two content items, a FAB, and a bottom navigation bar.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: const Text('HOME'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.search),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // IMAGE / BANNER
              Container(
                height: 160,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  border: Border.all(color: Colors.black87, width: 1.5),
                ),
                child: const Text(
                  'IMAGE / BANNER',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
              ),
              const Divider(height: 32, thickness: 1.5, color: Colors.black87),

              // TITLE / HEADING
              const Text(
                'TITLE / HEADING',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // CONTENT ITEMS
              const ContentItem(label: 'CONTENT ITEM', height: 80),
              const SizedBox(height: 12),
              const ContentItem(label: 'CONTENT ITEM', height: 48),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {}, // static screen: no behavior required in Week 13
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.black87, width: 1.5)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        child: const SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('HOME'),
              Text('SEARCH'),
              Text('PROFILE'),
            ],
          ),
        ),
      ),
    );
  }
}

/// Reusable bordered content card (second custom StatelessWidget).
class ContentItem extends StatelessWidget {
  const ContentItem({super.key, required this.label, required this.height});

  final String label;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black87, width: 1.5),
      ),
      child: Text(label, style: const TextStyle(fontSize: 16)),
    );
  }
}

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

abstract class LibraryItem {
  LibraryItem(this.title);

  final String title;
  bool isBorrowed = false;

  String get info;
  IconData get icon;
}

class Book extends LibraryItem {
  Book(super.title, this.author);

  final String author;

  @override
  String get info => 'Book by $author';

  @override
  IconData get icon => Icons.menu_book;
}

class Magazine extends LibraryItem {
  Magazine(super.title, this.issue);

  final int issue;

  @override
  String get info => 'Magazine issue #$issue';

  @override
  IconData get icon => Icons.newspaper;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: LibraryPage(),
    );
  }
}

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  final items = <LibraryItem>[
    Book('Eneida', 'Ivan Kotliarevsky'),
    Book('Kobzar', '	Taras Shevchenko'),
    Magazine('Galician Star', 1),
    Magazine('Vogue UA', 8),
  ];

  bool showOnlyAvailable = false;

  @override
  Widget build(BuildContext context) {
    final visibleItems = showOnlyAvailable
        ? items.where((item) => !item.isBorrowed).toList()
        : items;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mini Library'),
      ),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Show only available'),
            value: showOnlyAvailable,
            onChanged: (value) => setState(() => showOnlyAvailable = value),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: visibleItems.length,
              itemBuilder: (context, index) {
                final item = visibleItems[index];
                return ListTile(
                  leading: Icon(item.icon),
                  title: Text(item.title),
                  subtitle: Text(item.info),
                  trailing: TextButton(
                    onPressed: () => setState(() => item.isBorrowed = !item.isBorrowed),
                    child: Text(item.isBorrowed ? 'Return' : 'Borrow'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

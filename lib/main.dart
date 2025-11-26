import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/item.dart';
import 'providers/items_provider.dart';
import 'screens/home_screen.dart';
import 'screens/add_screen.dart';
import 'screens/edit_screen.dart';

void main() {
  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ItemsProvider>(
      create: (_) => ItemsProvider(),
      lazy: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Notes',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.indigo,
        ),
        initialRoute: '/',
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(
                builder: (_) => const HomeScreen(),
              );
            case '/add':
              return MaterialPageRoute(
                builder: (_) => const AddScreen(),
              );
            case '/edit':
              final item = settings.arguments as Item;
              return MaterialPageRoute(
                builder: (_) => Provider<Item>.value(
                  value: item,
                  child: const EditScreen(),
                ),
              );
            default:
              return MaterialPageRoute(
                builder: (_) => const Scaffold(
                  body: Center(child: Text('Route not found')),
                ),
              );
          }
        },
      ),
    );
  }
}

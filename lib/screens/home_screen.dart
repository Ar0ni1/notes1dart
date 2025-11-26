import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/item.dart';
import '../providers/items_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Заметки'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).pushNamed('/add'),
        child: const Icon(Icons.add),
      ),
      body: Consumer<ItemsProvider>(
        builder: (context, provider, _) {
          final items = provider.items;

          if (items.isEmpty) {
            return const Center(child: Text('Нет элементов'));
          }

          return ReorderableListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: items.length,
            onReorder: provider.reorder,
            buildDefaultDragHandles: false,
            itemBuilder: (context, index) {
              final Item item = items[index];
              return Card(
                key: ValueKey(item.id),
                margin: const EdgeInsets.symmetric(vertical: 4),
                child: ListTile(
                  leading: ReorderableDragStartListener(
                    index: index,
                    child: Icon(
                      Icons.drag_indicator,
                      color: colorScheme.primary,
                    ),
                  ),
                  title: Text(item.title),
                  subtitle: (item.note != null && item.note!.isNotEmpty)
                      ? Text(item.note!)
                      : null,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Редактирование',
                        icon: const Icon(Icons.edit),
                        onPressed: () {
                          Navigator.of(context)
                              .pushNamed('/edit', arguments: item);
                        },
                      ),
                      IconButton(
                        tooltip: 'Удаление',
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          provider.remove(item.id);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

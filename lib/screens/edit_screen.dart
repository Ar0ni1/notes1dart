import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/item.dart';
import '../providers/items_provider.dart';

class EditScreen extends StatefulWidget {
  const EditScreen({super.key});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    final item = context.read<Item>();
    _titleController = TextEditingController(text: item.title);
    _noteController = TextEditingController(text: item.note ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      final itemsProvider = context.read<ItemsProvider>();
      final original = context.read<Item>();

      final updated = Item(
        id: original.id,
        title: _titleController.text.trim(),
        note: _noteController.text.trim(),
      );

      itemsProvider.update(updated);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = context.watch<Item>();

    return Scaffold(
      appBar: AppBar(title: const Text('Изменить замтку')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Text('ID: ${item.id}'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _titleController,
                decoration:
                    const InputDecoration(labelText: 'Название заметки'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Введите название' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _noteController,
                decoration:
                    const InputDecoration(labelText: 'Замтка (необязательно)'),
                maxLines: 3,
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.save),
                label: const Text('Сохранить изменения'),
              )
            ],
          ),
        ),
      ),
    );
  }
}

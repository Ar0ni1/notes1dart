import 'package:flutter/foundation.dart';
import '../models/item.dart';

class ItemsProvider extends ChangeNotifier {
  final List<Item> _items = [
    Item(id: '1', title: 'Базовая замтка 1'),
    Item(id: '2', title: 'Стартовая заметка 2'),
    Item(id: '3', title: 'Четкая заметка 3'),
  ];

  List<Item> get items => List.unmodifiable(_items);

  void add(String title, {String? note}) {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    _items.insert(
      0,
      Item(id: id, title: title, note: note),
    );
    notifyListeners();
  }

  void remove(String id) {
    _items.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void update(Item updated) {
    final idx = _items.indexWhere((e) => e.id == updated.id);
    if (idx != -1) {
      _items[idx] = updated;
      notifyListeners();
    }
  }

  void reorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex -= 1;
    final item = _items.removeAt(oldIndex);
    _items.insert(newIndex, item);
    notifyListeners();
  }
}

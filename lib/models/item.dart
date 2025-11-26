class Item {
  final String id;
  String title;
  String? note;

  Item({
    required this.id,
    required this.title,
    this.note,
  });
}

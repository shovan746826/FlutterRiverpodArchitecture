class DemoItem {
  const DemoItem({required this.id, required this.name});

  factory DemoItem.fromJson(Map<String, dynamic> json) =>
      DemoItem(id: json['id'] as int, name: json['title'] as String? ?? '');

  final int id;
  final String name;
}

class ShoppingItem {
  final String id;
  String title;
  bool isCompleted;

  ShoppingItem({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'isCompleted': isCompleted,
      };

  factory ShoppingItem.fromJson(Map<String, dynamic> json) => ShoppingItem(
        id: json['id'] ?? '',
        title: json['title'] ?? '',
        isCompleted: json['isCompleted'] ?? false,
      );
}

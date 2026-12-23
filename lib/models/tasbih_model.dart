class TasbihModel {
  int count;
  int target;
  String phrase;

  TasbihModel({
    this.count = 0,
    this.target = 33,
    this.phrase = 'سُبْحَانَ اللَّهِ',
  });

  Map<String, dynamic> toJson() => {
        'count': count,
        'target': target,
        'phrase': phrase,
      };

  factory TasbihModel.fromJson(Map<String, dynamic> json) => TasbihModel(
        count: json['count'] ?? 0,
        target: json['target'] ?? 33,
        phrase: json['phrase'] ?? 'سُبْحَانَ اللَّهِ',
      );
}

class Budget {
  final String id;
  final String category;
  final double limit;
  final DateTime createdDate;
  final DateTime resetDate;

  Budget({
    required this.id,
    required this.category,
    required this.limit,
    required this.createdDate,
    required this.resetDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category': category,
      'limit': limit,
      'createdDate': createdDate.toIso8601String(),
      'resetDate': resetDate.toIso8601String(),
    };
  }

  factory Budget.fromMap(Map<String, dynamic> map) {
    return Budget(
      id: map['id'],
      category: map['category'],
      limit: map['limit'],
      createdDate: DateTime.parse(map['createdDate']),
      resetDate: DateTime.parse(map['resetDate']),
    );
  }
}

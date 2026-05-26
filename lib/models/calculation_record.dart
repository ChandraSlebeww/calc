class CalculationRecord {
  final int? id;
  final String expression;
  final String result;
  final String? note;
  final DateTime createdAt;

  CalculationRecord({
    this.id,
    required this.expression,
    required this.result,
    this.note,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'expression': expression,
      'result': result,
      'note': note,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory CalculationRecord.fromMap(Map<String, dynamic> map) {
    return CalculationRecord(
      id: map['id'],
      expression: map['expression'],
      result: map['result'],
      note: map['note'],
      createdAt: DateTime.parse(map['created_at']),
    );
  }

  CalculationRecord copyWith({
    int? id,
    String? expression,
    String? result,
    String? note,
    DateTime? createdAt,
  }) {
    return CalculationRecord(
      id: id ?? this.id,
      expression: expression ?? this.expression,
      result: result ?? this.result,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

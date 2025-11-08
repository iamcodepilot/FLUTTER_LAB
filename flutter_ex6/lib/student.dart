class Student {
  int? id;
  String name;
  String regno;
  double cgpa;

  Student({
    this.id,
    required this.name,
    required this.regno,
    required this.cgpa,
  });

  // Convert a Map (from DB) to Student object
  factory Student.fromRow(Map<String, dynamic> row) {
    return Student(
      id: row['id'],
      name: row['name'],
      regno: row['regno'],
      cgpa: row['cgpa'],
    );
  }

  // Convert a Student object to Map (for DB insertion)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'regno': regno,
      'cgpa': cgpa,
    };
  }
}

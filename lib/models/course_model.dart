class Course {
  final int id;
  final String title;
  final String body;

  Course({required this.id, required this.title, required this.body});

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      title: json['title'] ?? '',
      body: json['body'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'title': title, 'body': body, 'userId': 1};
  }

  factory Course.fromMap(Map<String, dynamic> map) {
    return Course(id: map['id'], title: map['title'], body: map['body']);
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'body': body};
  }

  Course copyWith({String? title, String? body}) {
    return Course(id: id, title: title ?? this.title, body: body ?? this.body);
  }
}

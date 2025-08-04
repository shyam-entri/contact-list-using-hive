class ContactsModel {
  String id;
  String name;
  String mobileNumber;
  DateTime createAt;

  ContactsModel({
    required this.id,
    required this.name,
    required this.mobileNumber,
    required this.createAt,
  });

  // from map
  static ContactsModel fromMap(Map<String, dynamic> map) {
    return ContactsModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      mobileNumber: map['mobileNumber'] ?? '',
      createAt: DateTime.fromMillisecondsSinceEpoch(map['ceratedAt'] ?? 0),
    );
  }

  // to map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'mobileNumber': mobileNumber,
      'createdAt': createAt.millisecondsSinceEpoch,
    };
  }
}

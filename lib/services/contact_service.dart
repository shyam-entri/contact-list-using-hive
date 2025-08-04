import 'package:hive_example/model/contacts_model.dart';
import 'package:hive_flutter/adapters.dart';

class ContactService {
  static const String _boxName = 'contacts';
  static Box? _box;

  // initialize
  static Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox(_boxName);

    // dummy contacts
    if (_box!.isEmpty) {
      await _addSampleData();
    }
  }

  static Future<void> _addSampleData() async {
    final sampleContacts = [
      ContactsModel(
        id: '1',
        name: 'John Doe',
        mobileNumber: '8086100100',
        createAt: DateTime.now().subtract(Duration(days: 2)),
      ),

      ContactsModel(
        id: '2',
        name: 'Alexandra',
        mobileNumber: '8086100101',
        createAt: DateTime.now().subtract(Duration(days: 1)),
      ),
      ContactsModel(
        id: '3',
        name: 'Amanda',
        mobileNumber: '8086100102',
        createAt: DateTime.now().subtract(Duration(hours: 12)),
      ),
    ];

    for (var contact in sampleContacts) {
      _box!.put(contact.id, contact.toMap());
    }
  }

  // get all contacts
  static List<ContactsModel> getAllContacts() {
    final box = _box!;
    return box.values
        .map((item) => ContactsModel.fromMap(Map<String, dynamic>.from(item)))
        .toList();
  }

  // add new contact
  static Future<void> addContact(ContactsModel contactModel) async {
    final box = _box!;
    await box.put(contactModel.id, contactModel.toMap());
  }

  // update contact

  // delete contact
  static Future<void> deleteContact(String id) async {
    final box = _box!;
    await box.delete(id);
  }
}

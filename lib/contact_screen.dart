import 'package:flutter/material.dart';
import 'package:hive_example/add_contact_screen.dart';
import 'package:hive_example/model/contacts_model.dart';
import 'package:hive_example/services/contact_service.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  List<ContactsModel> contacts = [];

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  void _loadContacts() {
    setState(() {
      contacts = ContactService.getAllContacts();
    });
  }

  void _navigateToAddContact() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddContactScreen()),
    );

    _loadContacts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contacts'),
        actions: [
          IconButton(
            onPressed: _navigateToAddContact,
            icon: Icon(Icons.add),
            tooltip: 'Add Contact',
          ),
        ],
      ),
      body: SafeArea(
        child: contacts.isEmpty
            ? Center(
                child: Column(
                  children: [
                    Icon(Icons.contacts),
                    SizedBox(height: 15),
                    Text("No Contacts Yet"),
                  ],
                ),
              )
            : Column(
                children: [
                  Container(
                    alignment: Alignment.center,
                    width: double.maxFinite,
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      "${contacts.length} contacts",
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Expanded(
                    child: ListView.builder(
                      itemCount: contacts.length,
                      itemBuilder: (context, index) {
                        final contact = contacts[index];

                        return Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Card(
                            margin: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: Colors.blue,
                                child: Icon(Icons.person, color: Colors.white),
                              ),
                              title: Text(
                                contact.name,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(
                                contact.mobileNumber,
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              trailing: PopupMenuButton(
                                onSelected: (value) {
                                  if (value == 'edit') {
                                    print('edit function');
                                  } else if (value == 'delete') {
                                    _deleteContact(contact);
                                  }
                                },
                                itemBuilder: (context) => [
                                  PopupMenuItem(
                                    value: 'edit',
                                    child: Row(
                                      children: [
                                        Icon(Icons.edit, color: Colors.blue),
                                        SizedBox(width: 10),
                                        Text('Edit'),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    value: 'delete',
                                    child: Row(
                                      children: [
                                        Icon(Icons.delete, color: Colors.red),
                                        SizedBox(width: 10),
                                        Text('Delete'),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                      padding: EdgeInsets.all(16),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  void _deleteContact(ContactsModel contact) async {
    final confirmDelete = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(12),
          ),
          title: Text('Delete Contact'),
          content: Text('Are you sure you want to delete ${contact.name}'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirmDelete == true) {
      await ContactService.deleteContact(contact.id);
      _loadContacts();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${contact.name} deleted'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}

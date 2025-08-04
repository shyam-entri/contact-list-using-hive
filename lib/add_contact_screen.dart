import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hive_example/model/contacts_model.dart';
import 'package:hive_example/services/contact_service.dart';

class AddContactScreen extends StatefulWidget {
  const AddContactScreen({super.key});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _mobileNumberController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _mobileNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Contacts')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Name',
                  hintText: 'Enter full name',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                validator: _validateName,
              ),
              SizedBox(height: 20),

              TextFormField(
                controller: _mobileNumberController,
                decoration: InputDecoration(
                  labelText: 'Mobile',
                  hintText: 'Enter mobile number',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                keyboardType: TextInputType.number,
                validator: _validateMobile,
                maxLength: 10,
              ),
              SizedBox(height: 20),

              SizedBox(
                height: 60,
                width: double.maxFinite,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _saveContact,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(8),
                    ),
                  ),
                  child: _isLoading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(),
                        )
                      : Text(
                          'Save Contact',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _validateMobile(String? mobileNumber) {
    if (mobileNumber == null || mobileNumber.trim().isEmpty) {
      return 'Please enter a mobile number';
    }

    if (mobileNumber.length < 10) {
      return 'Mobile number must be at least 10 digits';
    }
    return null;
  }

  String? _validateName(String? name) {
    if (name == null || name.trim().isEmpty) {
      return 'Please enter a name';
    }

    return null;
  }

  Future<void> _saveContact() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final name = _nameController.text.trim();
      final mobile = _mobileNumberController.text.trim();

      // create contact
      final newContact = ContactsModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        mobileNumber: mobile,
        createAt: DateTime.now(),
      );

      await ContactService.addContact(newContact);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Contacts added successfully')));

      Navigator.pop(context);
    } catch (error) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error saving contact')));
      log('error: $error');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }
}

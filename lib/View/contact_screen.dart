/* ===================================================================
   FILE: lib/views/contact_screen.dart
=================================================================== */

import 'package:flutter/material.dart';

class ContactScreen extends StatefulWidget {
  static const routeName = '/contact';

  @override
  _ContactScreenState createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _message = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contact Us')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _name,
                decoration: InputDecoration(labelText: 'Name'),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              SizedBox(height: 8),
              TextFormField(
                controller: _email,
                decoration: InputDecoration(labelText: 'Email'),
                validator: (v) =>
                    v!.contains('@') ? null : 'Valid email required',
              ),
              SizedBox(height: 8),
              TextFormField(
                controller: _phone,
                decoration: InputDecoration(labelText: 'Contact Number'),
              ),
              SizedBox(height: 8),
              TextFormField(
                controller: _message,
                decoration: InputDecoration(labelText: 'Message'),
                maxLines: 5,
              ),
              SizedBox(height: 12),
              ElevatedButton(
                child: Text('Send'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('Message sent')));
                    _name.clear();
                    _email.clear();
                    _phone.clear();
                    _message.clear();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ===================================================================
   FILE: lib/views/forum_screen.dart
=================================================================== */

import 'package:flutter/material.dart';

class ForumScreen extends StatefulWidget {
  static const routeName = '/forum';

  @override
  _ForumScreenState createState() => _ForumScreenState();
}

class _ForumScreenState extends State<ForumScreen> {
  final List<Map<String, String>> posts = [
    {'user': 'Alice', 'text': 'Tried composting today!'},
    {'user': 'Bob', 'text': 'Which brand of reusable bottle do you recommend?'},
  ];
  final _ctl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Community Forum')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12.0),
              itemCount: posts.length,
              itemBuilder: (ctx, i) => Card(
                child: ListTile(
                  title: Text(posts[i]['user']!),
                  subtitle: Text(posts[i]['text']!),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ctl,
                    decoration: InputDecoration(hintText: 'Share something...'),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: () {
                    if (_ctl.text.trim().isEmpty) return;
                    setState(() {
                      posts.insert(0, {
                        'user': 'You',
                        'text': _ctl.text.trim(),
                      });
                      _ctl.clear();
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

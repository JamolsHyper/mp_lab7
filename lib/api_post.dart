import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiPostPage extends StatefulWidget {
  const ApiPostPage({super.key});

  @override
  State<ApiPostPage> createState() => _ApiPostPageState();
}

class _ApiPostPageState extends State<ApiPostPage> {
  final TextEditingController _title = TextEditingController();
  final TextEditingController _body = TextEditingController();
  bool _loading = false;

  Future<void> _submit() async {
    if (_title.text.isEmpty || _body.text.isEmpty) return;

    setState(() => _loading = true);

    try {
      final response = await http.post(
        Uri.parse('https://reqres.in/api/posts'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "title": _title.text,
          "body": _body.text,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text("Post submitted!")));
      } else {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Error: ${response.statusCode}")));
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("POST — Create Post")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _title, decoration: const InputDecoration(labelText: "Title")),
            const SizedBox(height: 10),
            TextField(controller: _body, maxLines: 4, decoration: const InputDecoration(labelText: "Body")),
            const SizedBox(height: 20),

            _loading
                ? const CircularProgressIndicator()
                : ElevatedButton(onPressed: _submit, child: const Text("Submit")),
          ],
        ),
      ),
    );
  }
}

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'api_details.dart';

class ApiGetPage extends StatefulWidget {
  const ApiGetPage({super.key});

  @override
  State<ApiGetPage> createState() => _ApiGetPageState();
}

class _ApiGetPageState extends State<ApiGetPage> {
  bool _loading = false;
  String? _error;
  List<dynamic> _posts = [];

  @override
  void initState() {
    super.initState();
    _fetchPosts();
  }

  Future<void> _fetchPosts() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      );

      if (response.statusCode == 200) {
        setState(() {
          _posts = jsonDecode(response.body);
        });
      } else {
        setState(() {
          _error = 'Request failed with status: ${response.statusCode}';
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Error: $e';
      });
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GET — Posts')),
      body: Center(
        child: _loading
            ? const CircularProgressIndicator()
            : _error != null
            ? Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _fetchPosts,
              child: const Text("Retry"),
            ),
          ],
        )
            : ListView.separated(
          itemCount: _posts.length,
          separatorBuilder: (_, __) => const Divider(),
          itemBuilder: (context, i) {
            final post = _posts[i];
            return ListTile(
              title: Text(post["title"] ?? "(no title)"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ApiDetailsPage(post: post),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

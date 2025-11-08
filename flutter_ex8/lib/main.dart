import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const LibraryApp());
}

class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Library Book Search System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const LibraryHomePage(),
    );
  }
}

class LibraryHomePage extends StatefulWidget {
  const LibraryHomePage({super.key});

  @override
  State<LibraryHomePage> createState() => _LibraryHomePageState();
}

class _LibraryHomePageState extends State<LibraryHomePage> {
  final TextEditingController _titleController = TextEditingController();
  Map<String, dynamic>? _bookData;
  bool _isLoading = false;
  String? _message;

  Future<void> _searchBook() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    setState(() {
      _isLoading = true;
      _bookData = null;
      _message = null;
    });

    try {
      final query = await FirebaseFirestore.instance
          .collection('books')
          .where('title', isEqualTo: title)
          .get();

      if (query.docs.isNotEmpty) {
        setState(() {
          _bookData = query.docs.first.data();
        });
      } else {
        setState(() {
          _message = "Book not found";
        });
      }
    } catch (e) {
      setState(() {
        _message = "Error fetching book details";
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Widget _buildBookDetails() {
    if (_bookData == null) {
      return _message != null
          ? Text(
              _message!,
              style: const TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            )
          : const SizedBox.shrink();
    }

    final title = _bookData!['title'];
    final author = _bookData!['author'];
    final copies = _bookData!['copies'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Title: $title',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text('Author: $author', style: const TextStyle(fontSize: 16)),
        Text('Copies Available: $copies', style: const TextStyle(fontSize: 16)),
        const SizedBox(height: 8),
        if (copies == 0)
          const Text(
            'Not Available – All Copies Issued',
            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Library Book Search System'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Enter Book Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: _isLoading ? null : _searchBook,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              ),
              child: _isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      'Search',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
            ),
            const SizedBox(height: 25),
            _buildBookDetails(),
          ],
        ),
      ),
    );
  }
}

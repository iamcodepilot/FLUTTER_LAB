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
      title: 'Update Book Copies',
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
  final TextEditingController _copiesController = TextEditingController();

  Map<String, dynamic>? _bookData;
  String? _docId;
  bool _isLoading = false;
  String? _message;

  /// Search book by title
  Future<void> _searchBook() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    setState(() {
      _isLoading = true;
      _bookData = null;
      _docId = null;
      _message = null;
    });

    try {
      final query = await FirebaseFirestore.instance
          .collection('books')
          .where('title', isEqualTo: title)
          .get();

      if (query.docs.isNotEmpty) {
        final doc = query.docs.first;
        setState(() {
          _bookData = doc.data();
          _docId = doc.id;
          _copiesController.text = _bookData!['copies'].toString();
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

  /// Update copies of the book
  Future<void> _updateCopies() async {
    if (_docId == null || _copiesController.text.trim().isEmpty) return;

    final newCopies = int.tryParse(_copiesController.text.trim());
    if (newCopies == null) return;

    setState(() => _isLoading = true);

    try {
      await FirebaseFirestore.instance
          .collection('books')
          .doc(_docId)
          .update({'copies': newCopies});

      setState(() {
        _bookData!['copies'] = newCopies;
        _message = "Copies updated successfully!";
      });
    } catch (e) {
      setState(() {
        _message = "Error updating book details";
      });
    } finally {
      setState(() => _isLoading = false);
    }
  }

  /// Display book details
  Widget _buildBookDetails() {
    if (_bookData == null) {
      return _message != null
          ? Text(
              _message!,
              style: const TextStyle(
                  color: Colors.red, fontWeight: FontWeight.bold),
            )
          : const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Title: ${_bookData!['title']}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Text('Author: ${_bookData!['author']}',
            style: const TextStyle(fontSize: 16)),
        Text('Copies Available: ${_bookData!['copies']}',
            style: const TextStyle(fontSize: 16)),
        const SizedBox(height: 8),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Update Book Copies'),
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
            const SizedBox(height: 10),
            TextField(
              controller: _copiesController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Updated Copies',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _isLoading ? null : _searchBook,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Search'),
                ),
                ElevatedButton(
                  onPressed: _isLoading ? null : _updateCopies,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Update'),
                ),
              ],
            ),
            const SizedBox(height: 25),
            _isLoading
                ? const CircularProgressIndicator()
                : _buildBookDetails(),
          ],
        ),
      ),
    );
  }
}

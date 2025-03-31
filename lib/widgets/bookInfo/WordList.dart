import 'package:flutter/material.dart';

class Wordlist extends StatefulWidget {
  const Wordlist({super.key, required this.bookId, required this.wordCount});
  final String bookId;
  final int wordCount;


  @override
  State<Wordlist> createState() => _WordlistState();
}

class _WordlistState extends State<Wordlist> {
  bool _isLoading = true;
  List<Widget> _items = [];



  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const _Loading();
    }
    return const Placeholder();
  }
}

class _Loading extends StatelessWidget {
  const _Loading({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          LinearProgressIndicator(),
          Text("Loading...")
        ],
      ),
    );
  }
}


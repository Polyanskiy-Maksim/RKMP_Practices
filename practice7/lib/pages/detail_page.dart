import 'package:flutter/material.dart';

import '../models/term.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.term});

  final Term term;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(term.title),
        backgroundColor: const Color(0xFFB7FF62),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  term.title,
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text(
                  term.fullDescription,
                  style: const TextStyle(fontSize: 17, height: 1.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

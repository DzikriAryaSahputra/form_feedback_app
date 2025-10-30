

import 'package:flutter/material.dart';

class FeedbackFormPage extends StatefulWidget {

  final Function(String name, String comment, int? rating) onAddFeedback;

  const FeedbackFormPage({
    super.key,
    required this.onAddFeedback,
  });

  @override
  State<FeedbackFormPage> createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  final _nameController = TextEditingController();
  final _commentController = TextEditingController();
  int? _rating;

  @override
  void dispose() {
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _submitFeedback() {

    widget.onAddFeedback(
      _nameController.text,
      _commentController.text,
      _rating,
    );


    Navigator.pushNamed(context, '/list');


    _nameController.clear();
    _commentController.clear();
    setState(() {
      _rating = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Formulir Feedback"),
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt),
            tooltip: "Lihat Kumpulan Feedback",
            onPressed: () {
              Navigator.pushNamed(context, '/list');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: "Nama",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),


              TextField(
                controller: _commentController,
                decoration: const InputDecoration(
                  labelText: "Komentar",
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
              ),
              const SizedBox(height: 16),


              const Text("Rating:", style: TextStyle(fontSize: 16)),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: List.generate(5, (index) {
                  int value = index + 1;
                  return IconButton(

                    icon: Icon(
                      _rating != null && _rating! >= value
                          ? Icons.star
                          : Icons.star_border,
                      color: Colors.amber,
                    ),
                    onPressed: () {

                      setState(() {
                        _rating = value;
                      });
                    },
                  );
                }),
              ),
              const SizedBox(height: 20),

              // Tombol untuk submit
              Center(
                child: ElevatedButton(
                  onPressed: _submitFeedback,
                  child: const Text("Kirim Feedback"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'feedback_item.dart';

class FeedbackDisplayPage extends StatelessWidget {
  final List<FeedbackItem> feedbackList;

  final Function(FeedbackItem item) onDeleteFeedback;


  const FeedbackDisplayPage({
    super.key,
    required this.feedbackList,
    required this.onDeleteFeedback,
  });


  Widget _buildRatingStars(int? rating) {
    List<Widget> stars = [];
    int starCount = rating ?? 0;

    for (int i = 0; i < 5; i++) {
      stars.add(Icon(
        i < starCount ? Icons.star : Icons.star_border,
        color: Colors.amber,
        size: 18.0,
      ));
    }
    return Row(children: stars);
  }

  void _showDeleteConfirmation(BuildContext context, FeedbackItem item) {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: const Text('Konfirmasi Hapus'),
          content: const Text('Apakah Anda yakin ingin menghapus feedback ini?'),
          actions: [
            // Tombol Batal
            TextButton(
              child: const Text('Batal'),
              onPressed: () {
                Navigator.of(ctx).pop();
              },
            ),

            TextButton(
              child: const Text('Hapus', style: TextStyle(color: Colors.red)),
              onPressed: () {

                onDeleteFeedback(item);
                Navigator.of(ctx).pop();
              },
            ),
          ],
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kumpulan Feedback"),
      ),
      body: feedbackList.isEmpty
          ? const Center(
        child: Text(
          "Belum ada feedback yang dikirim.",
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: feedbackList.length,
        itemBuilder: (context, index) {

          final item = feedbackList[index];

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8.0),
            child: ListTile(
              leading: const Padding(
                padding: EdgeInsets.only(top: 4.0),
                child: Icon(Icons.person_pin, size: 36),
              ),
              title: Text(
                item.name.isEmpty ? "Anonim" : item.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.comment.isEmpty
                        ? "(Tidak ada komentar)"
                        : item.comment,
                    style: const TextStyle(fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 4),
                  _buildRatingStars(item.rating),
                ],
              ),
              isThreeLine: true,

              trailing: IconButton(
                icon: const Icon(Icons.delete_outline,
                    color: Colors.redAccent),
                tooltip: "Hapus feedback",
                onPressed: () {

                  _showDeleteConfirmation(context, item);
                },
              ),

            ),
          );
        },
      ),
    );
  }
}
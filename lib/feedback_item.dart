
class FeedbackItem {
  final String name;
  final String comment;
  final int? rating;

  FeedbackItem({
    required this.name,
    required this.comment,
    this.rating,
  });
}
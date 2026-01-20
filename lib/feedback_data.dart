class FeedbackItem {
  FeedbackItem({this.name, this.role, this.quote});

  final String name;
  final String role;
  final String quote;
}

final List<FeedbackItem> feedbackItems = <FeedbackItem>[
  FeedbackItem(
    name: 'Sara Malik',
    role: 'Product Lead',
    quote: 'Pragmatic, ships fast, and keeps stakeholders informed.',
  ),
  FeedbackItem(
    name: 'Imran Khan',
    role: 'Founder',
    quote: 'Great balance of UX detail and delivery speed.',
  ),
  FeedbackItem(
    name: 'Lina Perez',
    role: 'Design Partner',
    quote: 'Highly collaborative with crisp handoffs and demos.',
  ),
];


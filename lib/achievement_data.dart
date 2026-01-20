class Achievement {
  Achievement({this.title, this.caption});

  final String title;
  final String caption;
}

final List<Achievement> achievements = <Achievement>[
  Achievement(
    title: '12 apps shipped',
    caption: 'Production releases across iOS, Android, and Web.',
  ),
  Achievement(
    title: '4.8/5 feedback',
    caption: 'Average client quality score across projects.',
  ),
  Achievement(
    title: 'Under 1 hour',
    caption: 'Average first-response time on new inquiries.',
  ),
];


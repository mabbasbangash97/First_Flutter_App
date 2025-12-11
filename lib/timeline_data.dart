class Milestone {
  Milestone({this.year, this.title, this.detail});

  final String year;
  final String title;
  final String detail;
}

final List<Milestone> milestones = <Milestone>[
  Milestone(
    year: '2025',
    title: 'Productized portfolio',
    detail: 'Built multi-tab profile with intake and showcase filters.',
  ),
  Milestone(
    year: '2024',
    title: 'Rapid MVPs',
    detail: 'Shipped 3 Flutter MVPs with auth, storage, and analytics.',
  ),
  Milestone(
    year: '2023',
    title: 'Mentorship',
    detail: 'Hosted weekly Flutter basics sessions for peers.',
  ),
  Milestone(
    year: '2022',
    title: 'First client app',
    detail: 'Delivered a wellness tracker with notifications and streaks.',
  ),
];


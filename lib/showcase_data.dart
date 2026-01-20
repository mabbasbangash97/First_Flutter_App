class CaseStudy {
  CaseStudy({
    this.title,
    this.summary,
    this.category,
    this.tech,
    this.impact,
  });

  final String title;
  final String summary;
  final String category; // e.g., Mobile, Web, Cross-platform
  final List<String> tech;
  final String impact;
}

final List<CaseStudy> caseStudies = <CaseStudy>[
  CaseStudy(
    title: 'Wellness Companion',
    summary: 'Guided routines, reminders, and streak insights.',
    category: 'Mobile',
    tech: <String>['Flutter', 'Firebase', 'Push'],
    impact: 'Increased weekly retention by 18%',
  ),
  CaseStudy(
    title: 'Team Hub',
    summary: 'Lightweight collaboration space with shared tasks.',
    category: 'Cross-platform',
    tech: <String>['Flutter', 'Supabase', 'Realtime'],
    impact: 'Cut handoff time by 35%',
  ),
  CaseStudy(
    title: 'Learning Cards',
    summary: 'Bite-sized lessons with spaced repetition.',
    category: 'Mobile',
    tech: <String>['Flutter', 'SQLite', 'Animations'],
    impact: 'Improved completion by 22%',
  ),
  CaseStudy(
    title: 'Analytics Snapshot',
    summary: 'Compact dashboard for execs on the go.',
    category: 'Web',
    tech: <String>['Flutter Web', 'REST', 'Charts'],
    impact: 'Boosted report consumption by 40%',
  ),
];


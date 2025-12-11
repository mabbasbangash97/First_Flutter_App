class ResourceLink {
  ResourceLink({this.title, this.description});

  final String title;
  final String description;
}

final List<ResourceLink> resourceLinks = <ResourceLink>[
  ResourceLink(
    title: 'Design handoff checklist',
    description: 'Quick checklist I share with designers before build.',
  ),
  ResourceLink(
    title: 'Tech spike template',
    description: 'Template for short investigations and recommendations.',
  ),
  ResourceLink(
    title: 'Demo script outline',
    description: 'Keeps stakeholder demos crisp and predictable.',
  ),
  ResourceLink(
    title: 'Launch readiness',
    description: 'QA, analytics, and support notes in one place.',
  ),
];


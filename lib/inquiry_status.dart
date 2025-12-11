class InquiryStage {
  InquiryStage({this.title, this.detail, this.state});

  final String title;
  final String detail;
  final String state; // e.g., "Open", "In progress", "Done"
}

final List<InquiryStage> inquiryStages = <InquiryStage>[
  InquiryStage(
    title: 'Discovery',
    detail: '15-min intro to align on goals and constraints.',
    state: 'Open',
  ),
  InquiryStage(
    title: 'Scope outline',
    detail: 'Share draft scope, estimates, and delivery plan.',
    state: 'In progress',
  ),
  InquiryStage(
    title: 'Kickoff',
    detail: 'Confirm milestones and set communication cadence.',
    state: 'Queued',
  ),
];


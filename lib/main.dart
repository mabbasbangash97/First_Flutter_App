import 'package:flutter/material.dart';
import 'profile_data.dart';
import 'showcase_data.dart';
import 'timeline_data.dart';
import 'resource_links.dart';
import 'feedback_data.dart';
import 'achievement_data.dart';
import 'cta_banner.dart';
import 'inquiry_status.dart';
import 'availability_card.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Abbas Portfolio',
      themeMode: _themeMode,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
        cardTheme: CardTheme(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.0),
          ),
          elevation: 2,
        ),
      ),
      darkTheme: ThemeData.dark().copyWith(
        primaryColor: Colors.tealAccent,
        colorScheme: ThemeData.dark().colorScheme.copyWith(
              secondary: Colors.tealAccent,
            ),
        cardColor: Colors.grey[850],
      ),
      home: PortfolioHome(
        themeMode: _themeMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

class PortfolioHome extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  PortfolioHome({Key key, this.themeMode, this.onToggleTheme}) : super(key: key);

  @override
  _PortfolioHomeState createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome>
    with SingleTickerProviderStateMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  bool _openForWork = true;
  double _learningHours = 6;
  List<FocusTask> _focusTasks = buildWeeklyFocus();
  String _caseFilter = 'All';
  double _weeklyCapacity = 24;

  List<Map<String, String>> get _experiences => <Map<String, String>>[
        {
          'role': 'Mobile Developer',
          'company': 'Freelance',
          'detail': 'Built Flutter MVPs with Firebase backends',
          'period': '2022 - Present',
        },
        {
          'role': 'UI/UX Enthusiast',
          'company': 'Personal Lab',
          'detail': 'Rapid prototyping for client walkthroughs',
          'period': '2021 - 2022',
        },
        {
          'role': 'Student Mentor',
          'company': 'Community',
          'detail': 'Guided peers through Dart and Flutter basics',
          'period': '2019 - 2021',
        },
      ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Abbas • Productive Days'),
          centerTitle: false,
          actions: <Widget>[
            IconButton(
              tooltip: 'Toggle theme',
              icon: Icon(
                widget.themeMode == ThemeMode.dark
                    ? Icons.light_mode
                    : Icons.dark_mode,
              ),
              onPressed: widget.onToggleTheme,
            ),
          ],
          bottom: TabBar(
            tabs: const <Widget>[
              Tab(text: 'About'),
              Tab(text: 'Experience'),
              Tab(text: 'Showcase'),
              Tab(text: 'Contact'),
            ],
          ),
        ),
        body: TabBarView(
          children: <Widget>[
            _buildAboutTab(context),
            _buildExperienceTab(context),
            _buildShowcaseTab(context),
            _buildContactTab(context),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Center(
            child: Column(
              children: <Widget>[
                CircleAvatar(
                  radius: 52,
                  backgroundImage: AssetImage('images/mepng.png'),
                ),
                const SizedBox(height: 12),
                Text(
                  'Muhammad Abbas Bangash',
                  style: Theme.of(context).textTheme.headline6,
                ),
                Text(
                  'Flutter developer • Curious builder',
                  style: Theme.of(context).textTheme.subtitle1,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          CTABanner(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Let’s pick a scope to start with.'),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              _buildChip(Icons.phone_android, 'Mobile-first'),
              _buildChip(Icons.auto_graph, 'Data-informed'),
              _buildChip(Icons.rocket_launch, 'MVP builder'),
              _buildChip(Icons.handshake, 'Collaborative'),
            ],
          ),
          const SizedBox(height: 16),
          _buildQuickActions(),
          const SizedBox(height: 16),
          _buildTimeline(context),
          const SizedBox(height: 12),
          _buildAchievements(),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: _StatCard(
                  label: 'Projects',
                  value: '12',
                  accent: Colors.blue,
                  helper: 'Delivered with stakeholders',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  label: 'Response',
                  value: '< 1 hr',
                  accent: Colors.green,
                  helper: 'Average reply time',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: _StatCard(
                  label: 'Quality',
                  value: '4.8/5',
                  accent: Colors.purple,
                  helper: 'Client feedback',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _StatCard(
                  label: 'Learning',
                  value: '${_learningHours.toInt()} hrs',
                  accent: Colors.orange,
                  helper: 'Weekly upskilling',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: SwitchListTile(
              title: Text('Open for new work'),
              subtitle:
                  Text(_openForWork ? 'Actively taking briefs' : 'Focused mode'),
              value: _openForWork,
              onChanged: (bool value) {
                setState(() {
                  _openForWork = value;
                });
              },
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Weekly learning target',
                    style: Theme.of(context).textTheme.subtitle1,
                  ),
                  Slider(
                    value: _learningHours,
                    min: 2,
                    max: 12,
                    divisions: 10,
                    label: '${_learningHours.toStringAsFixed(0)} hrs',
                    onChanged: (double value) {
                      setState(() {
                        _learningHours = value;
                      });
                    },
                  ),
                  Text('Exploring Flutter animations & state management'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _buildSkillsSection(context),
          const SizedBox(height: 12),
          _buildFocusChecklist(),
          const SizedBox(height: 12),
          _buildProjectIdeas(),
          const SizedBox(height: 12),
          _buildResourceLinks(),
          const SizedBox(height: 12),
          _buildAvailabilitySection(),
          const SizedBox(height: 12),
          _buildFeedbackSection(),
        ],
      ),
    );
  }

  Widget _buildExperienceTab(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: _experiences.length + 1,
      itemBuilder: (BuildContext context, int index) {
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: Text(
              'Projects & highlights',
              style: Theme.of(context).textTheme.subtitle1,
            ),
          );
        }
        final Map<String, String> experience = _experiences[index - 1];
        return _ExperienceCard(
          role: experience['role'],
          company: experience['company'],
          detail: experience['detail'],
          period: experience['period'],
        );
      },
    );
  }

  Widget _buildContactTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Let’s build something together',
            style: Theme.of(context).textTheme.subtitle1,
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: <Widget>[
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Your name',
                        prefixIcon: Icon(Icons.person),
                      ),
                      validator: (String value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.email),
                      ),
                      validator: (String value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Email is required';
                        }
                        if (!value.contains('@')) {
                          return 'Enter a valid email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _messageController,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: 'Project idea or hello',
                        prefixIcon: Icon(Icons.message),
                      ),
                      validator: (String value) {
                        if (value == null || value.trim().length < 10) {
                          return 'Share a few more details (10+ chars)';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.send),
                        label: const Text('Send message'),
                        onPressed: _submitForm,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Response promise',
            style: Theme.of(context).textTheme.subtitle1,
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: const Icon(Icons.timer),
              title: const Text('Replies within 24 hours'),
              subtitle: const Text('Shared roadmap & availability on reply'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.video_call),
              title: const Text('15-min discovery call'),
              subtitle: const Text('Low-friction call to align on scope'),
            ),
          ),
          const SizedBox(height: 12),
          _buildFaq(),
          const SizedBox(height: 12),
          _buildInquiryStatus(),
        ],
      ),
    );
  }

  Widget _buildTimeline(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Timeline',
              style: Theme.of(context).textTheme.subtitle1,
            ),
            const SizedBox(height: 8),
            ...milestones.map((Milestone m) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blueGrey.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(m.year),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          m.title,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(m.detail),
                  const Divider(),
                ],
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievements() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Highlights',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: achievements
                  .map(
                    (Achievement a) => Chip(
                      avatar: const Icon(Icons.verified, size: 16),
                      label: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(a.title),
                          Text(
                            a.caption,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(IconData icon, String label) {
    return Chip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
    );
  }

  Widget _buildQuickActions() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: <Widget>[
            Expanded(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.call),
                label: const Text('Quick call'),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Call slot shared via email shortly.'),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.insert_drive_file),
                label: const Text('See resume'),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Resume link copied to clipboard.'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillsSection(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Key skills',
              style: Theme.of(context).textTheme.subtitle1,
            ),
            const SizedBox(height: 8),
            _buildCapacityRow(),
            const SizedBox(height: 8),
            for (Skill skill in skills) ...<Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Text(skill.name),
                  Text('${(skill.level * 100).toInt()}%'),
                ],
              ),
              LinearProgressIndicator(
                value: skill.level,
                minHeight: 8,
              ),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCapacityRow() {
    final double weeksForMvp = (_weeklyCapacity == 0)
        ? 0
        : (120 / _weeklyCapacity); // assume 120 hrs MVP

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            const Text('Weekly delivery capacity'),
            Text('${_weeklyCapacity.toInt()} hrs'),
          ],
        ),
        Slider(
          value: _weeklyCapacity,
          min: 10,
          max: 40,
          divisions: 6,
          label: '${_weeklyCapacity.toStringAsFixed(0)} hrs',
          onChanged: (double value) {
            setState(() {
              _weeklyCapacity = value;
            });
          },
        ),
        Text(
          'Approx. MVP ETA: ${weeksForMvp.toStringAsFixed(1)} weeks',
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildFocusChecklist() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'This week\'s focus',
              style: Theme.of(context).textTheme.subtitle1,
            ),
            const SizedBox(height: 8),
            for (int i = 0; i < _focusTasks.length; i++)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(_focusTasks[i].title),
                value: _focusTasks[i].done,
                onChanged: (bool value) {
                  setState(() {
                    _focusTasks[i].done = value ?? false;
                  });
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectIdeas() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Project ideas to explore',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            ...projectIdeas.map((ProjectIdea idea) {
              return ExpansionTile(
                title: Text(idea.title),
                subtitle: Text(idea.description),
                children: <Widget>[
                  Wrap(children: buildTags(idea.tags)),
                  const SizedBox(height: 8),
                ],
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildResourceLinks() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Resources I share',
              style: Theme.of(context).textTheme.subtitle1,
            ),
            const SizedBox(height: 8),
            ...resourceLinks.map((ResourceLink link) {
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.link),
                title: Text(link.title),
                subtitle: Text(link.description),
                trailing: IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${link.title} link copied.'),
                      ),
                    );
                  },
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildAvailabilitySection() {
    return AvailabilityCard(
      openForWork: _openForWork,
      onChanged: (bool value) {
        setState(() {
          _openForWork = value;
        });
      },
      onViewResume: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Resume shared via link.')),
        );
      },
    );
  }

  Widget _buildFeedbackSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Testimonials',
              style: Theme.of(context).textTheme.subtitle1,
            ),
            const SizedBox(height: 8),
            ...feedbackItems.map((FeedbackItem item) {
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.format_quote),
                title: Text(item.quote),
                subtitle: Text('${item.name} • ${item.role}'),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildShowcaseTab(BuildContext context) {
    final List<CaseStudy> filtered = _caseFilter == 'All'
        ? caseStudies
        : caseStudies
            .where((CaseStudy c) => c.category == _caseFilter)
            .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Text('Filter:'),
              const SizedBox(width: 8),
              Wrap(
                spacing: 8,
                children: <String>['All', 'Mobile', 'Web', 'Cross-platform']
                    .map(
                      (String filter) => ChoiceChip(
                        label: Text(filter),
                        selected: _caseFilter == filter,
                        onSelected: (bool selected) {
                          if (selected) {
                            setState(() {
                              _caseFilter = filter;
                            });
                          }
                        },
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...filtered.map((CaseStudy study) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            study.title,
                            style: Theme.of(context).textTheme.subtitle1,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blueGrey.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            study.category,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(study.summary),
                    const SizedBox(height: 8),
                    Wrap(children: buildTags(study.tech)),
                    const SizedBox(height: 8),
                    Row(
                      children: <Widget>[
                        const Icon(Icons.insights, size: 18),
                        const SizedBox(width: 6),
                        Text(study.impact),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: <Widget>[
                        TextButton.icon(
                          icon: const Icon(Icons.play_circle_outline),
                          label: const Text('Demo'),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Demo link for ${study.title} coming right up!',
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 8),
                        TextButton.icon(
                          icon: const Icon(Icons.description_outlined),
                          label: const Text('Read case study'),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Case study summary for ${study.title} opened.',
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
          if (filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 24.0),
              child: Center(child: Text('No showcase items for this filter.')),
            ),
        ],
      ),
    );
  }

  void _submitForm() {
    final FormState form = _formKey.currentState;
    if (form != null && form.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Thanks ${_nameController.text.trim()}, I will reply at ${_emailController.text.trim()}',
          ),
        ),
      );
      _nameController.clear();
      _emailController.clear();
      _messageController.clear();
    }
  }

  Widget _buildFaq() {
    final List<Map<String, String>> faq = <Map<String, String>>[
      {
        'q': 'What does collaboration look like?',
        'a': 'Lightweight async updates, short demos, and shared backlog.',
      },
      {
        'q': 'Preferred stack?',
        'a': 'Flutter for UI, Firebase or Supabase for speed, REST/GraphQL ready.',
      },
      {
        'q': 'How soon can we start?',
        'a': 'Discovery in 24h, kickoff within a week for small scopes.',
      },
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'FAQ',
              style: Theme.of(context).textTheme.subtitle1,
            ),
            const SizedBox(height: 8),
            ...faq.map((Map<String, String> item) {
              return ExpansionTile(
                title: Text(item['q']),
                children: <Widget>[
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    child: Text(item['a']),
                  ),
                ],
              );
            }).toList(),
          ],
      ),
    ),
  );
  }

  Widget _buildInquiryStatus() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Inquiry flow',
              style: Theme.of(context).textTheme.subtitle1,
            ),
            const SizedBox(height: 8),
            ...inquiryStages.map((InquiryStage stage) {
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  radius: 16,
                  child: Text(stage.title.substring(0, 1)),
                ),
                title: Text(stage.title),
                subtitle: Text(stage.detail),
                trailing: Chip(
                  label: Text(stage.state),
                  backgroundColor: Colors.blueGrey.withOpacity(0.12),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String helper;
  final Color accent;

  const _StatCard({
    Key key,
    this.label,
    this.value,
    this.helper,
    this.accent = Colors.blue,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              label,
              style: Theme.of(context).textTheme.caption,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Text(
                  value,
                  style: Theme.of(context).textTheme.headline6.copyWith(
                        color: accent,
                      ),
                ),
                Icon(Icons.trending_up, color: accent),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              helper,
              style: Theme.of(context).textTheme.bodyText2,
            ),
          ],
        ),
      ),
    );
  }
}

class _ExperienceCard extends StatelessWidget {
  final String role;
  final String company;
  final String detail;
  final String period;

  const _ExperienceCard({
    Key key,
    this.role,
    this.company,
    this.detail,
    this.period,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12.0),
      child: ListTile(
        leading: const Icon(Icons.work_outline),
        title: Text(
          role,
          style: Theme.of(context).textTheme.subtitle1,
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(company),
              const SizedBox(height: 4),
              Text(detail),
            ],
          ),
        ),
        trailing: Text(period),
      ),
    );
  }
}

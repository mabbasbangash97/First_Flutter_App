import 'package:flutter/material.dart';

class Skill {
  Skill({this.name, this.level});

  final String name;
  final double level;
}

class ProjectIdea {
  ProjectIdea({this.title, this.description, this.tags});

  final String title;
  final String description;
  final List<String> tags;
}

class FocusTask {
  FocusTask({this.title, this.done});

  final String title;
  bool done;
}

List<Skill> get skills => <Skill>[
      Skill(name: 'Flutter / Dart', level: 0.9),
      Skill(name: 'Firebase', level: 0.75),
      Skill(name: 'UI/UX prototyping', level: 0.8),
      Skill(name: 'Analytics', level: 0.7),
    ];

List<ProjectIdea> get projectIdeas => <ProjectIdea>[
      ProjectIdea(
        title: 'Habit Coach',
        description: 'Streak-based habit tracker with reminders and insights.',
        tags: <String>['MVP', 'Notifications', 'Charts'],
      ),
      ProjectIdea(
        title: 'Client Portal',
        description: 'Shared roadmap, assets, and approvals in one place.',
        tags: <String>['Collaboration', 'Web + Mobile'],
      ),
      ProjectIdea(
        title: 'Learning Hub',
        description: 'Micro-lessons with spaced repetition and badges.',
        tags: <String>['EdTech', 'Gamification'],
      ),
    ];

List<FocusTask> buildWeeklyFocus() => <FocusTask>[
      FocusTask(title: 'Ship UI polish for portfolio', done: false),
      FocusTask(title: 'Record 2 demo walkthroughs', done: false),
      FocusTask(title: 'Write a short case study', done: true),
    ];

List<Widget> buildTags(List<String> tags) {
  return tags
      .map(
        (String tag) => Container(
          margin: const EdgeInsets.only(right: 6, bottom: 6),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.blueGrey.withOpacity(0.08),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            tag,
            style: const TextStyle(fontSize: 12),
          ),
        ),
      )
      .toList();
}


import 'package:flutter/material.dart';

enum FeatureArea { studio, execution, sourcing, care }

extension FeatureAreaX on FeatureArea {
  String get label => switch (this) {
    FeatureArea.studio => 'Studio',
    FeatureArea.execution => 'Delivery',
    FeatureArea.sourcing => 'Source',
    FeatureArea.care => 'Care',
  };

  String get summary => switch (this) {
    FeatureArea.studio => 'Concept, AI, 3D, AR, VR, and taste learning.',
    FeatureArea.execution =>
      'Budgets, timelines, contractors, and inspections.',
    FeatureArea.sourcing => 'Materials, vendors, smart home, and furniture.',
    FeatureArea.care => 'Warranty, aftercare, and energy guidance.',
  };
}

class AppFeature {
  const AppFeature({
    required this.title,
    required this.description,
    required this.icon,
    required this.tint,
    required this.area,
    this.isAdvanced = false,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color tint;
  final FeatureArea area;
  final bool isAdvanced;
}

class StatusChipData {
  const StatusChipData({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

class InspirationImage {
  const InspirationImage({
    required this.title,
    required this.imageUrl,
    required this.caption,
  });

  final String title;
  final String imageUrl;
  final String caption;
}

class BudgetLine {
  const BudgetLine({
    required this.title,
    required this.amount,
    required this.progress,
  });

  final String title;
  final String amount;
  final double progress;
}

class TimelineStep {
  const TimelineStep({
    required this.title,
    required this.caption,
    required this.date,
    required this.isComplete,
  });

  final String title;
  final String caption;
  final String date;
  final bool isComplete;
}

class TaskItem {
  const TaskItem({
    required this.title,
    required this.caption,
    required this.status,
  });

  final String title;
  final String caption;
  final String status;
}

class RoomConcept {
  const RoomConcept({
    required this.title,
    required this.imageUrl,
    required this.detail,
  });

  final String title;
  final String imageUrl;
  final String detail;
}

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

@immutable
class LogModel extends Equatable {
  const LogModel({
    required this.title,
    required this.timestamp,
    required this.note,
    required this.done,
  });
  final String title;
  final DateTime timestamp;
  final String note;
  final bool done;

  factory LogModel.fromJson(Map<String, dynamic> json) {
    return LogModel(
      title: json['title'],
      timestamp: DateTime.parse(json['timestamp']),
      note: json['note'],
      done: json['done'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'timestamp': timestamp.toIso8601String(),
      'note': note,
      'done': done,
    };
  }

  @override
  List<Object?> get props => [title, timestamp, note, done];
}

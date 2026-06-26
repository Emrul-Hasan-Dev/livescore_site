import 'package:cloud_firestore/cloud_firestore.dart';

class FootballMatch {
  final String id;
  final String team1;
  final String team2;
  final String flag1;
  final String flag2;
  final int score1;
  final int score2;
  final String minute;
  final String status; // live, upcoming, completed, halftime
  final String venue;
  final String league;
  final String result;
  final DateTime matchTime;

  FootballMatch({
    required this.id,
    required this.team1,
    required this.team2,
    this.flag1 = '',
    this.flag2 = '',
    required this.score1,
    required this.score2,
    required this.minute,
    required this.status,
    required this.venue,
    required this.league,
    this.result = '',
    required this.matchTime,
  });

  factory FootballMatch.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return FootballMatch(
      id: doc.id,
      team1: data['team1'] ?? '',
      team2: data['team2'] ?? '',
      flag1: data['flag1'] ?? '',
      flag2: data['flag2'] ?? '',
      score1: data['score1'] ?? 0,
      score2: data['score2'] ?? 0,
      minute: data['minute'] ?? "0'",
      status: data['status'] ?? 'upcoming',
      venue: data['venue'] ?? '',
      league: data['league'] ?? '',
      result: data['result'] ?? '',
      matchTime: (data['matchTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
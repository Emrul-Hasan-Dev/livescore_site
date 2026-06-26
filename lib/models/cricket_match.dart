import 'package:cloud_firestore/cloud_firestore.dart';

class CricketMatch {
  final String id;
  final String team1;
  final String team2;
  final String flag1;
  final String flag2;
  final String score1;
  final String score2;
  final String overs;
  final String status;
  final String venue;
  final String matchType;
  final String result;
  final String league;
  final String matchTitle;
  final DateTime matchTime;

  CricketMatch({
    required this.id,
    required this.team1,
    required this.team2,
    this.flag1 = '',
    this.flag2 = '',
    required this.score1,
    required this.score2,
    required this.overs,
    required this.status,
    required this.venue,
    required this.matchType,
    this.result = '',
    this.league = '',
    this.matchTitle = '',
    required this.matchTime,
  });

  factory CricketMatch.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CricketMatch(
      id: doc.id,
      team1: data['team1'] ?? '',
      team2: data['team2'] ?? '',
      flag1: data['flag1'] ?? '',
      flag2: data['flag2'] ?? '',

      score1: data['score1']?.toString() ??
          data['run1']?.toString() ?? 'Yet to bat',
      score2: data['score2']?.toString() ??
          data['run2']?.toString() ?? 'Yet to bat',
      overs: data['overs']?.toString() ?? '0.0',
      status: data['status'] ?? 'upcoming',
      venue: data['venue'] ?? '',
      matchType: data['matchType']?.toString() ?? 'T20',
      result: data['result'] ?? '',
      league: data['league'] ?? '',
      matchTitle: data['matchTitle'] ??
          '${data['team1'] ?? ''} vs ${data['team2'] ?? ''}',
      matchTime: (data['matchTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}
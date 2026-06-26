import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/cricket_match.dart';
import '../widgets/cricket_card.dart';

class CricketScreen extends StatelessWidget {
  const CricketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Container(
            color: const Color(0xFF0D1224),
            child: const TabBar(
              indicatorColor: Colors.green,
              labelColor: Colors.green,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(text: '🔴 Live'),
                Tab(text: '🕐 Upcoming'),
                Tab(text: '✅ Completed'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                _MatchList(status: 'live'),
                _MatchList(status: 'upcoming'),
                _MatchList(status: 'completed'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MatchList extends StatelessWidget {
  final String status;
  const _MatchList({required this.status});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      // শুধু where() — orderBy() নেই, তাই index লাগবে না
      stream: FirebaseFirestore.instance
          .collection('cricket_matches')
          .where('status', isEqualTo: status)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.green),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 48),
                const SizedBox(height: 12),
                Text(
                  'Error: ${snapshot.error}',
                  style: const TextStyle(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        final docs = snapshot.data?.docs ?? [];

        if (docs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  status == 'live'
                      ? Icons.sports_cricket
                      : Icons.calendar_today,
                  color: Colors.grey,
                  size: 60,
                ),
                const SizedBox(height: 16),
                Text(
                  status == 'live'
                      ? 'কোনো live match নেই'
                      : status == 'upcoming'
                      ? 'কোনো upcoming match নেই'
                      : 'কোনো completed match নেই',
                  style: const TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ],
            ),
          );
        }

        // Firestore থেকে data নিয়ে Dart-এ sort করছি
        final matches =
        docs.map((doc) => CricketMatch.fromFirestore(doc)).toList();

        // completed হলে নতুন থেকে পুরনো, বাকিগুলো পুরনো থেকে নতুন
        matches.sort((a, b) => status == 'completed'
            ? b.matchTime.compareTo(a.matchTime)
            : a.matchTime.compareTo(b.matchTime));

        return RefreshIndicator(
          color: Colors.green,
          onRefresh: () async {},
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: matches.length,
            itemBuilder: (context, index) {
              return CricketCard(match: matches[index]);
            },
          ),
        );
      },
    );
  }
}
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/football_match.dart';
import '../widgets/football_card.dart';

class FootballScreen extends StatelessWidget {
  const FootballScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Container(
            color: const Color(0xFF0D1224),
            child: const TabBar(
              indicatorColor: Colors.orange,
              labelColor: Colors.orange,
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
                _FootballList(status: 'live'),
                _FootballList(status: 'upcoming'),
                _FootballList(status: 'completed'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FootballList extends StatelessWidget {
  final String status;
  const _FootballList({required this.status});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot>(
      // শুধু where() — orderBy() নেই, তাই index লাগবে না
      stream: FirebaseFirestore.instance
          .collection('football_matches')
          .where('status', isEqualTo: status)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.orange),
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
                const Icon(Icons.sports_soccer, color: Colors.grey, size: 60),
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
        docs.map((doc) => FootballMatch.fromFirestore(doc)).toList();

        // completed হলে নতুন থেকে পুরনো, বাকিগুলো পুরনো থেকে নতুন
        matches.sort((a, b) => status == 'completed'
            ? b.matchTime.compareTo(a.matchTime)
            : a.matchTime.compareTo(b.matchTime));

        return RefreshIndicator(
          color: Colors.orange,
          onRefresh: () async {},
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: matches.length,
            itemBuilder: (context, index) {
              return FootballCard(match: matches[index]);
            },
          ),
        );
      },
    );
  }
}
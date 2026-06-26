import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/cricket_match.dart';

class CricketCard extends StatelessWidget {
  final CricketMatch match;
  const CricketCard({super.key, required this.match});

  Color get _statusColor {
    switch (match.status) {
      case 'live': return Colors.red;
      case 'upcoming': return Colors.blue;
      default: return Colors.grey;
    }
  }

  void _showUpdateDialog(BuildContext context) {
    final team1Controller = TextEditingController(text: match.team1);
    final team2Controller = TextEditingController(text: match.team2);
    final score1Controller = TextEditingController(text: match.score1);
    final score2Controller = TextEditingController(text: match.score2);
    final oversController = TextEditingController(text: match.overs);
    final resultController = TextEditingController(text: match.result);
    String selectedStatus = match.status;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) => AlertDialog(
          backgroundColor: const Color(0xFF1A1F35),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.sports_cricket, color: Colors.green, size: 22),
              SizedBox(width: 8),
              Text('Update Cricket Match',
                  style: TextStyle(color: Colors.white, fontSize: 16)),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Team 1
                _dialogField(team1Controller, 'Team 1 Name', Icons.flag),
                const SizedBox(height: 10),
                // Team 2
                _dialogField(team2Controller, 'Team 2 Name', Icons.flag_outlined),
                const SizedBox(height: 10),
                // Score
                Row(
                  children: [
                    Expanded(child: _dialogField(score1Controller, 'Team 1 Score', Icons.scoreboard)),
                    const SizedBox(width: 10),
                    Expanded(child: _dialogField(score2Controller, 'Team 2 Score', Icons.scoreboard_outlined)),
                  ],
                ),
                const SizedBox(height: 10),
                // Overs
                _dialogField(oversController, 'Overs', Icons.timer_outlined),
                const SizedBox(height: 10),
                // Result
                _dialogField(resultController, 'Result', Icons.emoji_events_outlined),
                const SizedBox(height: 14),
                // Status dropdown
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedStatus,
                      dropdownColor: const Color(0xFF1A1F35),
                      isExpanded: true,
                      style: const TextStyle(color: Colors.white),
                      items: const [
                        DropdownMenuItem(value: 'live', child: Text('🔴 Live')),
                        DropdownMenuItem(value: 'upcoming', child: Text('🕐 Upcoming')),
                        DropdownMenuItem(value: 'completed', child: Text('✅ Completed')),
                      ],
                      onChanged: (val) => setStateDialog(() => selectedStatus = val!),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            // Delete button
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                await FirebaseFirestore.instance
                    .collection('cricket_matches')
                    .doc(match.id)
                    .delete();
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () async {
                Navigator.pop(context);
                await FirebaseFirestore.instance
                    .collection('cricket_matches')
                    .doc(match.id)
                    .update({
                  'team1': team1Controller.text.trim(),
                  'team2': team2Controller.text.trim(),
                  'score1': score1Controller.text.trim(),
                  'score2': score2Controller.text.trim(),
                  'overs': oversController.text.trim(),
                  'result': resultController.text.trim(),
                  'status': selectedStatus,
                });
              },
              child: const Text('Update', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dialogField(TextEditingController controller, String label, IconData icon) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey, fontSize: 13),
        prefixIcon: Icon(icon, color: Colors.grey, size: 18),
        filled: true,
        fillColor: Colors.white.withOpacity(0.07),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: () => _showUpdateDialog(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF0D1224),
          borderRadius: BorderRadius.circular(16),
          border: match.status == 'live'
              ? Border.all(color: Colors.red.withOpacity(0.5), width: 1)
              : null,
        ),
        child: Column(
          children: [
            // হেডার
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: Colors.green.withOpacity(0.4)),
                    ),
                    child: Text(
                      match.matchType,
                      style: const TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.location_on, color: Colors.grey, size: 12),
                  const SizedBox(width: 2),
                  Expanded(
                    child: Text(
                      match.venue,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: _statusColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (match.status == 'live')
                          Container(
                            width: 6, height: 6,
                            margin: const EdgeInsets.only(right: 4),
                            decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                          ),
                        Text(
                          match.status == 'live' ? 'LIVE'
                              : match.status == 'upcoming' ? 'UPCOMING' : 'COMPLETED',
                          style: TextStyle(color: _statusColor, fontSize: 11, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  // ✅ Edit icon
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => _showUpdateDialog(context),
                    child: const Icon(Icons.edit_outlined, color: Colors.grey, size: 16),
                  ),
                ],
              ),
            ),

            // Score সেকশন
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(match.team1, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            Text(match.score1, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                          ],
                        ),
                      ),
                      Column(
                        children: [
                          const Text('VS', style: TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.bold)),
                          if (match.status == 'live') ...[
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.green.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text('${match.overs} ov',
                                  style: const TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ],
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(match.team2, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            Text(match.score2, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (match.result.isNotEmpty || match.status == 'upcoming') ...[
                    const SizedBox(height: 12),
                    const Divider(color: Colors.white10),
                    const SizedBox(height: 8),
                    Text(
                      match.status == 'upcoming'
                          ? DateFormat('dd MMM yyyy, hh:mm a').format(match.matchTime)
                          : match.result,
                      style: TextStyle(
                        color: match.status == 'upcoming' ? Colors.blue : Colors.amber,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
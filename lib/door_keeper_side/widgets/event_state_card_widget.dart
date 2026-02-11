import 'package:events_planner/model/entry_side_model.dart';
import 'package:flutter/material.dart';

class EventStatsCard extends StatelessWidget {
  final EntryEventModel event; // Receives the whole object

  const EventStatsCard({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    // Logic: Calculate progress decimal (0.0 to 1.0)
    // Safety: check if maxParticipants > 0 to avoid dividing by zero
    double progress = event.maxParticipants > 0
        ? (event.currentIn / event.maxParticipants).clamp(0.0, 1.0)
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EEF3),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "CURRENT IN",
                style: TextStyle(
                  color: Color(0xFF274D76),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              Text(
                "${event.currentIn}/${event.maxParticipants}",
                style: const TextStyle(
                  color: Color(0xFF274D76),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Progress bar moves automatically when the parent calls setState
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFFEBC112),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSmallStat("TOTAL IN", event.totalIn),
              _buildSmallStat("TOTAL OUT", event.totalOut),
              _buildSmallStat("MAX", event.maxParticipants),
              _buildSmallStat("ENTRIES", event.numEntries),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSmallStat(String label, int value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 8,
            color: Colors.grey,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "$value",
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF274D76),
          ),
        ),
      ],
    );
  }
}

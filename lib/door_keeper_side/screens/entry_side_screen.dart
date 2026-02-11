import 'package:events_planner/model/entry_side_model.dart';
import 'package:events_planner/door_keeper_side/widgets/event_state_card_widget.dart';
import 'package:events_planner/door_keeper_side/widgets/status_lock_card.dart';
import 'package:flutter/material.dart';
// import 'widgets/status_lock_card.dart'; // Make sure this accepts totalIn/Out

class EntryScreen extends StatefulWidget {
  const EntryScreen({super.key});

  @override
  State<EntryScreen> createState() => _EntryScreenState();
}

class _EntryScreenState extends State<EntryScreen> {
  // Initialize our model. 'late' means it's set in initState.
  late EntryEventModel eventData;

  @override
  void initState() {
    super.initState();
    // Initialize with real numbers so the logic works!
    eventData = EntryEventModel(
      title: "Gala 2026",
      venue: "Grand Hall",
      maxParticipants: 500, // IMPORTANT: Cannot be 0 for buttons to work
      alertPoint: 450,
      numEntries: 1,
    );
  }

  // Getter: If In and Out are the same, the door is effectively "Closed"
  bool get isClosed =>
      eventData.totalIn == eventData.totalOut && eventData.totalIn != 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF224466),
      appBar: AppBar(
        title: const Text(
          "ENTRY #1",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "EVENT STATISTICS",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),

                    // Pass the object to the child widget
                    EventStatsCard(event: eventData),

                    const SizedBox(height: 30),
                    const Text(
                      "ENTRY STATISTICS",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 15),

                    // Update this widget to show lock status
                    StatusLockCard(
                      isClosed: isClosed,
                      totalIn: eventData.totalIn,
                      totalOut: eventData.totalOut,
                    ),
                  ],
                ),
              ),
            ),
            _buildBottomButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomButtons() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          // Decrement Button
          _btn("-1", const Color(0xFFD9534F), () {
            if (eventData.currentIn > 0) {
              setState(() {
                eventData.currentIn--;
                eventData.totalOut++;
              });
            }
          }),
          const SizedBox(width: 15),
          // Increment Button
          _btn("+1", const Color(0xFF274D76), () {
            // Check against the model's max limit
            if (eventData.currentIn < eventData.maxParticipants) {
              setState(() {
                eventData.currentIn++;
                eventData.totalIn++;
              });
            }
          }),
        ],
      ),
    );
  }

  // Helper for consistent button styling
  Widget _btn(String text, Color color, VoidCallback tap) {
    return Expanded(
      child: GestureDetector(
        onTap: tap,
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

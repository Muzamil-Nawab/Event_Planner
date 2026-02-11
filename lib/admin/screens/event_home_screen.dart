import 'package:events_planner/admin/widgets/create_events.dart';
import 'package:events_planner/admin/widgets/my_button.dart';
import 'package:events_planner/model/entry_side_model.dart';
import 'package:flutter/material.dart';

class EventScreen extends StatefulWidget {
  const EventScreen({super.key});

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  // The list that will hold your created events
  List<EntryEventModel> myEvents = [];

  // ✅ FUNCTION: Add event to the list and refresh UI
  void _addEvent(EntryEventModel event) {
    setState(() {
      myEvents.add(event); // Add new event to the list
    });

    // ✅ OPTIONAL: Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Event "${event.title}" created successfully!'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  // ✅ SHOW DIALOG: Display the create event dialog
  void _showCreateEventDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CreateEventDialog(
          onEventCreated: _addEvent, // ✅ Pass the callback function
        );
      },
    );
  }

  // --- MENU OVERLAY ---
  void _showMenu() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF224466),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return FractionallySizedBox(
          heightFactor: 0.9,
          child: Column(children: [_buildHeader(context), _buildMenuBody()]),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
              const Text(
                "APP TITLE",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 48),
            ],
          ),
          const SizedBox(height: 20),
          MyButton(
            text: "Logout",
            onPressed: () {},
            backgroundColor: Colors.white,
            textColor: const Color(0xFF274D76),
          ),
          const SizedBox(height: 20),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Change language",
              style: TextStyle(color: Colors.white70),
            ),
          ),
          const SizedBox(height: 8),
          _buildLanguageSelector(),
        ],
      ),
    );
  }

  Widget _buildLanguageSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: const [
          Icon(Icons.flag, color: Colors.blue),
          SizedBox(width: 10),
          Text("English"),
          Spacer(),
          Icon(Icons.keyboard_arrow_down),
        ],
      ),
    );
  }

  Widget _buildMenuBody() {
    return Expanded(
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          color: Colors.white,
        ),
        child: _buildEmptyState(),
      ),
    );
  }

  // --- MAIN BODY LOGIC ---
  Widget _buildBody() {
    return myEvents.isEmpty ? _buildEmptyState() : _buildContentList();
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/images/find_someone.png", height: 200),
          const SizedBox(height: 5),
          const Text(
            "NO EVENTS YET",
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Event Cards List
  Widget _buildContentList() {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 10),
      itemCount: myEvents.length,
      itemBuilder: (context, index) {
        final event = myEvents[index];
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFE8EEF3),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                event.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              // ✅ Show venue if not empty
              if (event.venue.isNotEmpty) ...[
                const SizedBox(height: 5),
                Text(
                  "📍 ${event.venue}",
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatItem("ENTRIES", "${event.numEntries}"),
                  _buildStatItem(
                    "MAX PARTICIPANTS",
                    "${event.maxParticipants}",
                  ),
                  _buildStatItem("ALERT POINT", "${event.alertPoint}"),
                ],
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF274D76)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text(
                      "SEE MORE",
                      style: TextStyle(fontSize: 10),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            color: Colors.grey,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF274D76),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF224466),
      appBar: AppBar(
        backgroundColor: const Color(0xFF224466),
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: _showMenu,
        ),
        title: const Text("APP TITLE", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (myEvents.isNotEmpty)
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Text(
                  "EVENTS",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
            Expanded(child: _buildBody()),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: MyButton(
                text: "Create new events",
                onPressed: _showCreateEventDialog, // ✅ Shows the dialog
              ),
            ),
          ],
        ),
      ),
    );
  }
}

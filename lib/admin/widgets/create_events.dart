import 'package:events_planner/admin/widgets/my_button.dart';
import 'package:events_planner/admin/widgets/plus_minus_button.dart';
import 'package:events_planner/admin/widgets/text_field.dart';
import 'package:events_planner/model/entry_side_model.dart';
import 'package:flutter/material.dart';

class CreateEventDialog extends StatefulWidget {
  // ✅ ADD: Callback function to add event to parent screen
  final Function(EntryEventModel) onEventCreated;

  const CreateEventDialog({
    super.key,
    required this.onEventCreated, // ✅ Required parameter
  });

  @override
  State<CreateEventDialog> createState() => _CreateEventDialogState();
}

class _CreateEventDialogState extends State<CreateEventDialog> {
  // Text editing controllers - these control what text appears in each field
  final TextEditingController eventTitleController = TextEditingController();
  final TextEditingController venueController = TextEditingController();
  final TextEditingController maxParticipantsController =
      TextEditingController();
  final TextEditingController alertPointController = TextEditingController();
  final TextEditingController numberOfEntriesController =
      TextEditingController();

  @override
  void dispose() {
    // Clean up controllers when dialog is closed to prevent memory leaks
    eventTitleController.dispose();
    venueController.dispose();
    maxParticipantsController.dispose();
    alertPointController.dispose();
    numberOfEntriesController.dispose();
    super.dispose();
  }

  // Increase Max Participants by 1 when + button is pressed
  void incrementMaxParticipants() {
    setState(() {
      int current = int.tryParse(maxParticipantsController.text) ?? 0;
      current++;
      maxParticipantsController.text = current.toString();
    });
  }

  // Decrease Max Participants by 1 when - button is pressed (minimum 0)
  void decrementMaxParticipants() {
    setState(() {
      int current = int.tryParse(maxParticipantsController.text) ?? 0;
      if (current > 0) {
        current--;
        maxParticipantsController.text = current.toString();
      }
    });
  }

  // Increase Alert Point by 1
  void incrementAlertPoint() {
    setState(() {
      int current = int.tryParse(alertPointController.text) ?? 0;
      current++;
      alertPointController.text = current.toString();
    });
  }

  // Decrease Alert Point by 1 (minimum 0)
  void decrementAlertPoint() {
    setState(() {
      int current = int.tryParse(alertPointController.text) ?? 0;
      if (current > 0) {
        current--;
        alertPointController.text = current.toString();
      }
    });
  }

  // Increase Number of Entries by 1
  void incrementNumberOfEntries() {
    setState(() {
      int current = int.tryParse(numberOfEntriesController.text) ?? 0;
      current++;
      numberOfEntriesController.text = current.toString();
    });
  }

  // Decrease Number of Entries by 1 (minimum 0)
  void decrementNumberOfEntries() {
    setState(() {
      int current = int.tryParse(numberOfEntriesController.text) ?? 0;
      if (current > 0) {
        current--;
        numberOfEntriesController.text = current.toString();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Color(0xFFE8EEF3),
      title: const Text("CREATE NEW EVENT"),
      content: SingleChildScrollView(
        physics: const ClampingScrollPhysics(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyTextField(
              controller: eventTitleController,
              hintText: "Event Title",
              obscureText: false,
              keyboardType: TextInputType.text,
                          ),
            SizedBox(height: 15),

            MyTextField(
              controller: venueController,
              hintText: "Venue",
              obscureText: false,
              keyboardType: TextInputType.text, 
              
            ),
            SizedBox(height: 15),

            // Max Participants Row
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: MyTextField(
                    controller: maxParticipantsController,
                    hintText: "Max Participants",
                    obscureText: false,
                    keyboardType: TextInputType.number,
                                      ),
                ),
                SizedBox(width: 5),
                PlusMinusButton(
                  backgroundColor: Color(0xFF274D76),
                  onPressed: decrementMaxParticipants,
                  icon: Icon(Icons.remove, color: Colors.white),
                ),
                SizedBox(width: 5),
                PlusMinusButton(
                  backgroundColor: Color(0xFF274D76),
                  onPressed: incrementMaxParticipants,
                  icon: Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
            SizedBox(height: 10),

            // Alert Point Row
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: MyTextField(
                    controller: alertPointController,
                    hintText: "Alert Point",
                    obscureText: false,
                    keyboardType: TextInputType.number,
                    
                  ),
                ),
                SizedBox(width: 5),
                PlusMinusButton(
                  backgroundColor: Color(0xFF274D76),
                  onPressed: decrementAlertPoint,
                  icon: Icon(Icons.remove, color: Colors.white),
                ),
                SizedBox(width: 5),
                PlusMinusButton(
                  backgroundColor: Color(0xFF274D76),
                  onPressed: incrementAlertPoint,
                  icon: Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
            SizedBox(height: 10),

            // Number of Entries Row
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: MyTextField(
                    controller: numberOfEntriesController,
                    hintText: "Number of Entries",
                    obscureText: false,
                    keyboardType: TextInputType.number, 
                  ),
                ),
                SizedBox(width: 5),
                PlusMinusButton(
                  backgroundColor: Color(0xFF274D76),
                  onPressed: decrementNumberOfEntries,
                  icon: Icon(Icons.remove, color: Colors.white),
                ),
                SizedBox(width: 5),
                PlusMinusButton(
                  backgroundColor: Color(0xFF274D76),
                  onPressed: incrementNumberOfEntries,
                  icon: Icon(Icons.add, color: Colors.white),
                ),
              ],
            ),
            SizedBox(height: 30),

            // Cancel and Create buttons
            SizedBox(
              width: double.infinity,
              child: Row(
                children: [
                  Expanded(
                    child: MyButton(
                      text: "Cancel",
                      onPressed: () {
                        Navigator.of(
                          context,
                        ).pop(); // Close dialog without saving
                      },
                      isOutlined: true,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: MyButton(
                      text: "Create",
                      onPressed: () {
                        // ✅ VALIDATION: Check if title is not empty
                        if (eventTitleController.text.trim().isEmpty) {
                          // Show error message if title is empty
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please enter an event title'),
                              backgroundColor: Colors.red,
                            ),
                          );
                          return; // Don't create event if title is empty
                        }

                        // ✅ GET VALUES: Parse all the values from text fields
                        final maxPart =
                            int.tryParse(maxParticipantsController.text) ?? 0;
                        final alert =
                            int.tryParse(alertPointController.text) ?? 0;
                        final entries =
                            int.tryParse(numberOfEntriesController.text) ?? 0;

                        // ✅ CREATE EVENT: Build the EventModel object
                        final newEvent = EntryEventModel(
                          title: eventTitleController.text.trim(),
                          venue: venueController.text.trim(),
                          maxParticipants: maxPart,
                          alertPoint: alert,
                          numEntries: entries,
                        );

                        // ✅ CALLBACK: Call the function passed from parent to add event
                        widget.onEventCreated(newEvent);

                        // ✅ CLOSE DIALOG: Close the dialog after creating
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

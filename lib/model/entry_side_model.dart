//  this is model is use for both side usage

 class EntryEventModel {
  // --- ADMIN CONFIG (Settings) ---
  final String title;
  final String venue;
  final int maxParticipants;
  final int alertPoint;
  final int numEntries;

  // --- ENTRY STATE (Live Data) ---
  // These are NOT 'final' because they change every time someone walks in/out
  int currentIn; 
  int totalIn;
  int totalOut;

  EntryEventModel({
    required this.title,
    required this.venue,
    required this.maxParticipants,
    required this.alertPoint,
    required this.numEntries,
    this.currentIn = 0, // Default starts at 0
    this.totalIn = 0,
    this.totalOut = 0,
  });
}

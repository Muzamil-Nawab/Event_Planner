import 'package:flutter/material.dart';

class StatusLockCard extends StatelessWidget {
  final bool isClosed;
  final int totalIn;
  final int totalOut;

  const StatusLockCard({
    super.key,
    required this.isClosed,
    required this.totalIn,
    required this.totalOut,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8EEF3),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Column(
            children: [
              _statText("TOTAL IN", totalIn),
              const SizedBox(height: 10),
              _statText("TOTAL OUT", totalOut),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Container(
              height: 100,
              decoration: BoxDecoration(
                color: isClosed
                    ? const Color(0xFFD9534F)
                    : const Color(0xFF5CB85C),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    isClosed ? Icons.lock : Icons.lock_open,
                    color: Colors.white,
                    size: 30,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    isClosed ? "CLOSED" : "OPENED",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statText(String label, int val) {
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
        Text(
          "$val",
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

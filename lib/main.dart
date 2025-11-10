import 'package:flutter/material.dart';

void main() {
  runApp(const WellnessJournalApp());
}

class WellnessJournalApp extends StatelessWidget {
  const WellnessJournalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wellness Journal',
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Mental Wellness Journal',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.teal,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "How are you feeling today?",
                style: TextStyle(color: Colors.teal, fontSize: 18),
              ),
              const SizedBox(height: 10),

              // Mood Dropdown
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: "Select Mood",
                  border: OutlineInputBorder(),
                ),
                value: "😊 Happy",
                items: ["😊 Happy", "😔 Sad", "😡 Angry", "😌 Calm"]
                    .map((mood) => DropdownMenuItem(
                          value: mood,
                          child: Text(mood),
                        ))
                    .toList(),
                onChanged: (value) {},
              ),
              const SizedBox(height: 20),

              // Journal Entry
              const TextField(
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: "Write about your day...",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),

              // Save Button
              ElevatedButton(
                onPressed: () {
                  // Logic for saving entry
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text("Save Entry", style: TextStyle(fontSize: 16)),
              ),
              const SizedBox(height: 20),

              // Past Entries Section
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey.shade100,
                  ),
                  child: const Text(
                    "Your past journal entries will appear here...",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(24),
      itemCount: mockHistory.length,
      itemBuilder: (context, index) {
        final item = mockHistory[index];
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          margin: const EdgeInsets.only(bottom: 16),
          elevation: 3,
          child: ListTile(
            leading: const Icon(Icons.description, color: Color(0xFF4CA9FF)),
            title: Text(item['documentType'] ?? ''),
            subtitle: Text(item['preview'] ?? '', maxLines: 2, overflow: TextOverflow.ellipsis),
            trailing: Text(item['date'] ?? '', style: const TextStyle(color: Colors.grey)),
          ),
        );
      },
    );
  }
}

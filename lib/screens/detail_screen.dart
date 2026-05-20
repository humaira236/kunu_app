import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/item_model.dart';
import '../services/supabase_service.dart';

class DetailScreen extends StatelessWidget {
  final ItemModel item;
  const DetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final service = SupabaseService();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FF),
      appBar: AppBar(
        title: const Text('Detail',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => context.push('/add', extra: item),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              await service.deleteItem(item.id);
              if (context.mounted) context.go('/home');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: const Color(0xFF6C63FF),
              child: Text(
                item.title[0].toUpperCase(),
                style: const TextStyle(
                    fontSize: 28, color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            Text(item.title,
                style: const TextStyle(
                    fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(item.description,
                style: const TextStyle(
                    fontSize: 16, color: Colors.black54)),
            const SizedBox(height: 20),
            Text(
              'Created: ${item.createdAt.toLocal().toString().split('.')[0]}',
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
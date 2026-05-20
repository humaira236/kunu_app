import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/item_model.dart';

class SupabaseService {
  final _client = Supabase.instance.client;
  final _table = 'items';

  // Auth
  Future<void> signUp(String email, String password) async {
    await _client.auth.signUp(email: email, password: password);
  }

  Future<void> signIn(String email, String password) async {
    await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  String? get currentUserId => _client.auth.currentUser?.id;

  // CREATE
  Future<void> addItem(String title, String description) async {
    await _client.from(_table).insert({
      'title': title,
      'description': description,
      'user_id': currentUserId,
    });
  }

  // READ
  Future<List<ItemModel>> getItems() async {
    final data = await _client
        .from(_table)
        .select()
        .order('created_at', ascending: false);
    return data.map((e) => ItemModel.fromMap(e)).toList();
  }

  // UPDATE
  Future<void> updateItem(
      String id, String title, String description) async {
    await _client.from(_table).update({
      'title': title,
      'description': description,
    }).eq('id', id);
  }

  // DELETE
  Future<void> deleteItem(String id) async {
    await _client.from(_table).delete().eq('id', id);
  }
}
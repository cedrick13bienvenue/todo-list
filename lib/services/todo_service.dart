import 'package:cloud_firestore/cloud_firestore.dart';

class TodoService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static final CollectionReference _todosCollection =
      _firestore.collection('todos');

  // CREATE - Add new todo
  static Future<DocumentReference> addTodo(String task) async {
    try {
      return await _todosCollection.add({
        'task': task,
        'completed': false,
        'timestamp': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to add todo: $e');
    }
  }

  // READ - Get all todos stream (real-time updates)
  static Stream<QuerySnapshot> getTodosStream() {
    return _todosCollection
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  // UPDATE - Toggle completion status
  static Future<void> toggleTodo(String id, bool currentStatus) async {
    try {
      await _todosCollection.doc(id).update({
        'completed': !currentStatus,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to update todo: $e');
    }
  }

  // UPDATE - Edit todo text (and optionally completion status)
  static Future<void> updateTodo(String id, String newTask, {bool? completed}) async {
    try {
      Map<String, dynamic> updateData = {
        'task': newTask,
        'updatedAt': FieldValue.serverTimestamp(),
      };

      if (completed != null) {
        updateData['completed'] = completed;
      }

      await _todosCollection.doc(id).update(updateData);
    } catch (e) {
      throw Exception('Failed to update todo: $e');
    }
  }

  // DELETE - Remove todo
  static Future<void> deleteTodo(String id) async {
    try {
      await _todosCollection.doc(id).delete();
    } catch (e) {
      throw Exception('Failed to delete todo: $e');
    }
  }

  // BONUS - Delete all completed todos
  static Future<void> deleteCompletedTodos() async {
    try {
      final querySnapshot =
          await _todosCollection.where('completed', isEqualTo: true).get();

      final batch = _firestore.batch();
      for (final doc in querySnapshot.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();
    } catch (e) {
      throw Exception('Failed to clear completed todos: $e');
    }
  }
}

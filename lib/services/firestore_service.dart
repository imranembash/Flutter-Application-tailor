import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get current user ID
  String? get userId => _auth.currentUser?.uid;

  // Save measurements
  Future<void> saveMeasurements({
    required String chest,
    required String waist,
    required String hips,
    required String shoulder,
    required String height,
    required String inseam,
  }) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('measurements')
          .doc('current')
          .set({
            'chest': chest,
            'waist': waist,
            'hips': hips,
            'shoulder': shoulder,
            'height': height,
            'inseam': inseam,
            'timestamp': FieldValue.serverTimestamp(),
          });
    } catch (e) {
      print('Error saving measurements: $e');
      rethrow;
    }
  }

  // Get measurements
  Future<Map<String, dynamic>?> getMeasurements() async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('measurements')
          .doc('current')
          .get();
      return doc.data();
    } catch (e) {
      print('Error fetching measurements: $e');
      return null;
    }
  }

  // Send message
  Future<void> sendMessage(String message) async {
    try {
      await _firestore.collection('users').doc(userId).collection('chats').add({
        'message': message,
        'timestamp': FieldValue.serverTimestamp(),
        'sender': 'user',
      });
    } catch (e) {
      print('Error sending message: $e');
      rethrow;
    }
  }

  // Get messages stream
  Stream<QuerySnapshot> getMessagesStream() {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('chats')
        .orderBy('timestamp', descending: false)
        .snapshots();
  }

  // Delete message
  Future<void> deleteMessage(String messageId) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('chats')
          .doc(messageId)
          .delete();
    } catch (e) {
      print('Error deleting message: $e');
      rethrow;
    }
  }

  // Delete all chats
  Future<void> deleteAllChats() async {
    try {
      final chats = await _firestore
          .collection('users')
          .doc(userId)
          .collection('chats')
          .get();

      for (var doc in chats.docs) {
        await doc.reference.delete();
      }
    } catch (e) {
      print('Error deleting chats: $e');
      rethrow;
    }
  }

  // Save style selection
  Future<void> saveStyleSelection(List<String> styles) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('preferences')
          .doc('styles')
          .set({
            'selectedStyles': styles,
            'timestamp': FieldValue.serverTimestamp(),
          });
    } catch (e) {
      print('Error saving style selection: $e');
      rethrow;
    }
  }

  // Get style selection
  Future<List<String>> getStyleSelection() async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('preferences')
          .doc('styles')
          .get();

      if (doc.exists) {
        final styles = doc.data()?['selectedStyles'] as List?;
        return styles?.cast<String>() ?? [];
      }
      return [];
    } catch (e) {
      print('Error fetching style selection: $e');
      return [];
    }
  }
}

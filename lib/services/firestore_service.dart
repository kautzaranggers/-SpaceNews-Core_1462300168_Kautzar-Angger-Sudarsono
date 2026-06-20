import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  static final _db = FirebaseFirestore.instance;

  static String get _uid => FirebaseAuth.instance.currentUser!.uid;

  static CollectionReference<Map<String, dynamic>> get _favRef =>
      _db.collection('users').doc(_uid).collection('favorites');

  static Future<void> addFavorite(int id, String title, String imageUrl,
      String newsSite, String summary) async {
    await _favRef.doc(id.toString()).set({
      'id': id,
      'title': title,
      'imageUrl': imageUrl,
      'newsSite': newsSite,
      'summary': summary,
      'savedAt': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> removeFavorite(int id) async {
    await _favRef.doc(id.toString()).delete();
  }

  static Stream<QuerySnapshot> getFavorites() =>
      _favRef.orderBy('savedAt', descending: true).snapshots();

  static Future<bool> isFavorite(int id) async {
    final doc = await _favRef.doc(id.toString()).get();
    return doc.exists;
  }

  static Future<Map<String, dynamic>?> getUserData() async {
    final doc = await _db.collection('users').doc(_uid).get();
    return doc.data() as Map<String, dynamic>?;
  }

  static Future<void> updateUserData(Map<String, dynamic> data) async {
    await _db.collection('users').doc(_uid).update(data);
  }
}

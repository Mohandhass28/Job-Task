import 'package:cloud_firestore/cloud_firestore.dart';

final db = FirebaseFirestore.instance;

class FireBaseDBUtils {
  static Future<void> addData({
    required String collectionName,
    required Map<String, dynamic> data,
  }) async {
    await db.collection(collectionName).add(data);
  }

  static Future<void> updateData({
    required String collectionName,
    required String docId,
    required Map<String, dynamic> data,
  }) async {
    await db.collection(collectionName).doc(docId).update(data);
  }

  static Future<void> deleteData({
    required String collectionName,
    required String docId,
  }) async {
    await db.collection(collectionName).doc(docId).delete();
  }

  static Future<QuerySnapshot<Map<String, dynamic>>> getData({
    required String collectionName,
  }) async {
    return await db.collection(collectionName).get();
  }
}

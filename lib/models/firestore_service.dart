import 'package:chat_app/constants.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  static final CollectionReference messages = FirebaseFirestore.instance.collection(
    KMessagesCollection,
  );
}

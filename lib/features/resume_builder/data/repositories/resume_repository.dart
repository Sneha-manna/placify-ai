import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/service_providers.dart';
import '../../domain/models/resume_model.dart';

final resumeRepositoryProvider = Provider<ResumeRepository>((ref) {
  return ResumeRepository(ref.watch(firebaseFirestoreProvider));
});

class ResumeRepository {
  final FirebaseFirestore _firestore;
  static const String _collection = 'resumes';

  ResumeRepository(this._firestore);

  Future<void> saveResume(ResumeModel resume) async {
    await _firestore
        .collection(_collection)
        .doc(resume.id)
        .set(resume.toJson(), SetOptions(merge: true));
  }

  Stream<List<ResumeModel>> getUserResumes(String userId) {
    return _firestore
        .collection(_collection)
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => ResumeModel.fromJson(doc.data()))
            .toList());
  }

  Future<void> deleteResume(String resumeId) async {
    await _firestore.collection(_collection).doc(resumeId).delete();
  }
}

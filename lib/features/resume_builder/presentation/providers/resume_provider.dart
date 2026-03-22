import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../domain/models/resume_model.dart';
import '../../data/repositories/resume_repository.dart';
import '../../../../services/firebase/firebase_auth_service.dart';
import '../../../../core/providers/service_providers.dart';

// Provides the list of resumes for the current user
final userResumesProvider = StreamProvider.autoDispose<List<ResumeModel>>((ref) {
  final authService = ref.watch(authServiceProvider);
  final user = authService.currentUser;
  if (user == null) return Stream.value([]);
  
  final repo = ref.watch(resumeRepositoryProvider);
  return repo.getUserResumes(user.uid);
});

// Provides state for the actively edited resume
class ActiveResumeNotifier extends StateNotifier<ResumeModel?> {
  final ResumeRepository _repository;
  final String _userId;

  ActiveResumeNotifier(this._repository, this._userId) : super(null);

  void createNew() {
    state = ResumeModel(
      id: const Uuid().v4(),
      userId: _userId,
      title: 'Untitled Resume',
      data: {},
      updatedAt: DateTime.now(),
    );
  }

  void loadExisting(ResumeModel resume) {
    state = resume;
  }

  void updateData(Map<String, dynamic> newData) {
    if (state == null) return;
    
    final updatedMap = Map<String, dynamic>.from(state!.data)..addAll(newData);
    
    state = ResumeModel(
      id: state!.id,
      userId: state!.userId,
      title: state!.title,
      data: updatedMap,
      updatedAt: DateTime.now(),
      atsScore: state!.atsScore,
    );
  }

  Future<void> save() async {
    if (state == null) return;
    await _repository.saveResume(state!);
  }
}

final activeResumeProvider = StateNotifierProvider<ActiveResumeNotifier, ResumeModel?>((ref) {
  final repo = ref.watch(resumeRepositoryProvider);
  final authService = ref.watch(authServiceProvider);
  final userId = authService.currentUser?.uid ?? 'guest_user';
  
  return ActiveResumeNotifier(repo, userId);
});

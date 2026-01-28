import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/jup_name_model.dart';
import '../../data/repositories/local_repository.dart';
import '../../data/services/notification_service.dart';
import '../../core/constants/app_constants.dart';

// Local Repository Provider
final localRepositoryProvider = Provider<LocalRepository>((ref) {
  return LocalRepository();
});

// Jup Names Provider
final jupNamesProvider = StateNotifierProvider<JupNamesNotifier, List<JupNameModel>>((ref) {
  final repository = ref.watch(localRepositoryProvider);
  return JupNamesNotifier(repository);
});

class JupNamesNotifier extends StateNotifier<List<JupNameModel>> {
  final LocalRepository _repository;
  
  JupNamesNotifier(this._repository) : super([]) {
    loadJupNames();
  }

  Future<void> loadJupNames() async {
    final names = await _repository.getAllJupNames();
    
    // Add default Radha name if no names exist
    if (names.isEmpty) {
      final radhaName = AppConstants.getDefaultRadhaName();
      await _repository.addJupName(radhaName);
      state = [radhaName];
    } else {
      state = names;
    }
  }

  Future<void> addJupName(JupNameModel jupName) async {
    await _repository.addJupName(jupName);
    
    // Schedule reminder if enabled
    if (jupName.hasReminder) {
      await NotificationService().scheduleReminder(jupName);
    }
    
    await loadJupNames();
  }

  Future<void> updateJupName(JupNameModel jupName) async {
    await _repository.updateJupName(jupName);
    
    // Update reminder
    if (jupName.hasReminder) {
      if (jupName.notificationId != null) {
        await NotificationService().cancelReminder(jupName.notificationId!);
      }
      await NotificationService().scheduleReminder(jupName);
    } else {
      if (jupName.notificationId != null) {
        await NotificationService().cancelReminder(jupName.notificationId!);
      }
    }
    
    await loadJupNames();
  }

  Future<void> deleteJupName(String id) async {
    // Find the name and cancel its reminder
    final jupName = state.firstWhere((name) => name.id == id);
    if (jupName.notificationId != null) {
      await NotificationService().cancelReminder(jupName.notificationId!);
    }
    
    await _repository.deleteJupName(id);
    await loadJupNames();
  }

  JupNameModel? getJupNameById(String id) {
    try {
      return state.firstWhere((name) => name.id == id);
    } catch (e) {
      return null;
    }
  }
}

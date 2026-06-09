import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/services/local_storage_service.dart';

class SettingsState {
  final bool notificationsEnabled;
  final bool darkModeEnabled;

  SettingsState({
    this.notificationsEnabled = true,
    this.darkModeEnabled = false,
  });

  SettingsState copyWith({bool? notificationsEnabled, bool? darkModeEnabled}) {
    return SettingsState(
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
    );
  }
}

class SettingsNotifier extends StateNotifier<SettingsState> {
  final LocalStorageService _storageService;

  SettingsNotifier(this._storageService) : super(SettingsState()) {
    _loadSettings();
  }

  void _loadSettings() {
    final notifications = _storageService.getSetting<bool>(
      'notifications_enabled',
      defaultValue: true,
    );
    final darkMode = _storageService.getSetting<bool>(
      'dark_mode_enabled',
      defaultValue: false,
    );
    state = SettingsState(
      notificationsEnabled: notifications ?? true,
      darkModeEnabled: darkMode ?? false,
    );
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    await _storageService.saveSetting('notifications_enabled', enabled);
    state = state.copyWith(notificationsEnabled: enabled);
  }

  Future<void> setDarkModeEnabled(bool enabled) async {
    await _storageService.saveSetting('dark_mode_enabled', enabled);
    state = state.copyWith(darkModeEnabled: enabled);
  }
}

final settingsProvider = StateNotifierProvider<SettingsNotifier, SettingsState>(
  (ref) {
    return SettingsNotifier(LocalStorageService());
  },
);

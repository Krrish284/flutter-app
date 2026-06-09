import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/services/dashboard_service.dart';

final dashboardServiceProvider = Provider<DashboardService>((ref) {
  return DashboardService();
});

class DashboardState {
  final List<DashboardItem> items;
  final List<DashboardItem> featuredItems;
  final bool isLoading;
  final String? error;

  DashboardState({
    this.items = const [],
    this.featuredItems = const [],
    this.isLoading = false,
    this.error,
  });

  DashboardState copyWith({
    List<DashboardItem>? items,
    List<DashboardItem>? featuredItems,
    bool? isLoading,
    String? error,
  }) {
    return DashboardState(
      items: items ?? this.items,
      featuredItems: featuredItems ?? this.featuredItems,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class DashboardNotifier extends StateNotifier<DashboardState> {
  final DashboardService _dashboardService;

  DashboardNotifier(this._dashboardService) : super(DashboardState()) {
    loadDashboard();
  }

  Future<void> loadDashboard() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final items = await _dashboardService.getDashboardItems();
      final featured = await _dashboardService.getFeaturedContent();
      state = state.copyWith(
        items: items,
        featuredItems: featured,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> refresh() async {
    await loadDashboard();
  }
}

final dashboardProvider =
    StateNotifierProvider<DashboardNotifier, DashboardState>((ref) {
      final service = ref.watch(dashboardServiceProvider);
      return DashboardNotifier(service);
    });

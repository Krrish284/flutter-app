import '../models/user.dart';

class DashboardItem {
  final String id;
  final String title;
  final String subtitle;
  final String? icon;

  DashboardItem({
    required this.id,
    required this.title,
    required this.subtitle,
    this.icon,
  });
}

class DashboardService {
  static const String baseUrl = 'https://api.example.com';

  Future<List<DashboardItem>> getDashboardItems() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      DashboardItem(
        id: '1',
        title: 'Welcome Back',
        subtitle: 'Check your latest updates',
        icon: 'home',
      ),
      DashboardItem(
        id: '2',
        title: 'Featured Content',
        subtitle: 'Discover new features',
        icon: 'star',
      ),
      DashboardItem(
        id: '3',
        title: 'Recent Activity',
        subtitle: 'View your activity log',
        icon: 'history',
      ),
      DashboardItem(
        id: '4',
        title: 'Analytics',
        subtitle: 'Track your progress',
        icon: 'chart',
      ),
    ];
  }

  Future<List<DashboardItem>> getFeaturedContent() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      DashboardItem(
        id: 'f1',
        title: 'New Features',
        subtitle: 'Explore the latest updates',
        icon: 'new_releases',
      ),
      DashboardItem(
        id: 'f2',
        title: 'Popular',
        subtitle: 'Most viewed content',
        icon: 'trending_up',
      ),
    ];
  }
}

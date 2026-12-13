import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';

class FeedListItem {
  const FeedListItem({
    required this.id,
    required this.name,
    required this.url,
    required this.enabled,
    required this.healthLabel,
  });

  final String id;
  final String name;
  final String url;
  final bool enabled;
  final String healthLabel;

  factory FeedListItem.fromJson(Map<String, dynamic> json) => FeedListItem(
    id: json['id'] as String,
    name: json['name'] as String,
    url: json['url'] as String,
    enabled: json['enabled'] as bool,
    healthLabel: json['health_label'] as String? ?? '',
  );
}

final feedsProvider = FutureProvider.autoDispose<List<FeedListItem>>((
  ref,
) async {
  final dio = ref.watch(apiClientProvider).dio;
  final response = await dio.get<List<dynamic>>('/api/settings/feeds');
  return (response.data ?? [])
      .map((e) => FeedListItem.fromJson(e as Map<String, dynamic>))
      .toList();
});

class AddFeedController extends StateNotifier<AsyncValue<void>> {
  AddFeedController(this._ref) : super(const AsyncData(null));

  final Ref _ref;

  Future<void> addFeed(String name, String url) async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    try {
      final dio = _ref.read(apiClientProvider).dio;
      await dio.post<void>(
        '/api/settings/feeds',
        data: {'name': name, 'url': url},
      );
      if (!mounted) return;
      _ref.invalidate(feedsProvider);
      state = const AsyncData(null);
    } catch (e, st) {
      if (mounted) state = AsyncError(e, st);
    }
  }
}

final addFeedControllerProvider =
    StateNotifierProvider.autoDispose<AddFeedController, AsyncValue<void>>(
      (ref) => AddFeedController(ref),
    );

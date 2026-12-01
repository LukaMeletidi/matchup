import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:matchup/features/auth/presentation/auth_state_provider.dart';
import 'package:matchup/features/home/match_filter.dart';
import 'package:matchup/features/matches/domain/match_enums.dart';
import 'package:matchup/features/matches/domain/sport_match.dart';
import 'package:matchup/features/matches/presentation/matches_providers.dart';

enum HomeTab { public, mine, history }

class HomeTabNotifier extends Notifier<HomeTab> {
  @override
  HomeTab build() => HomeTab.public;

  void select(HomeTab tab) => state = tab;
}

final homeTabProvider = NotifierProvider<HomeTabNotifier, HomeTab>(
  HomeTabNotifier.new,
);

class MatchFilterNotifier extends Notifier<MatchFilter> {
  @override
  MatchFilter build() => const MatchFilter();

  void setKind(MatchKind? kind) {
    state = MatchFilter(kind: kind, format: state.format);
  }

  void setFormat(MatchFormat? format) {
    state = MatchFilter(kind: state.kind, format: format);
  }

  void reset() => state = const MatchFilter();
}

final matchFilterProvider = NotifierProvider<MatchFilterNotifier, MatchFilter>(
  MatchFilterNotifier.new,
);

List<SportMatch> filterByTab(
  List<SportMatch> matches,
  HomeTab tab,
  String? uid,
) {
  return switch (tab) {
    HomeTab.public => matches,
    HomeTab.mine =>
      uid == null ? [] : matches.where((m) => m.hasPlayer(uid)).toList(),
    HomeTab.history => matches,
  };
}

class SelectedDayNotifier extends Notifier<DateTime?> {
  @override
  DateTime? build() => null;

  void select(DateTime? day) => state = day;
}

final selectedDayProvider = NotifierProvider<SelectedDayNotifier, DateTime?>(
  SelectedDayNotifier.new,
);

bool isSameDay(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

List<SportMatch> filterByDay(List<SportMatch> matches, DateTime? day) {
  if (day == null) return matches;
  return matches.where((match) => isSameDay(match.startsAt, day)).toList();
}

final visibleMatchesProvider = Provider<AsyncValue<List<SportMatch>>>((ref) {
  final tab = ref.watch(homeTabProvider);
  final filter = ref.watch(matchFilterProvider);

  if (tab == HomeTab.history) {
    return ref
        .watch(myPastMatchesProvider)
        .whenData((list) => applyFilter(list, filter));
  }

  final matches = ref.watch(upcomingMatchesProvider);
  final day = ref.watch(selectedDayProvider);
  final uid = ref.watch(authStateProvider).value?.uid;

  return matches.whenData(
    (list) =>
        applyFilter(filterByDay(filterByTab(list, tab, uid), day), filter),
  );
});

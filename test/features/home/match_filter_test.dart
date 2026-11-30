import 'package:flutter_test/flutter_test.dart';
import 'package:matchup/features/home/match_filter.dart';
import 'package:matchup/features/matches/domain/match_enums.dart';
import 'package:matchup/features/matches/domain/sport_match.dart';

SportMatch matchWith(String id, MatchKind kind, MatchFormat format) {
  return SportMatch(
    id: id,
    sportId: 'padel',
    organizerId: 'org',
    venueName: 'Club',
    title: 'Game',
    format: format,
    kind: kind,
    pricePerPlayer: 30,
    startsAt: DateTime(2030, 1, 1, 18),
    maxPlayers: 4,
    playerIds: const ['org'],
  );
}

void main() {
  final friendlySets = matchWith('a', MatchKind.friendly, MatchFormat.sets);
  final rankedSets = matchWith('b', MatchKind.ranked, MatchFormat.sets);
  final rankedTournament = matchWith(
    'c',
    MatchKind.ranked,
    MatchFormat.tournament,
  );
  final all = [friendlySets, rankedSets, rankedTournament];

  group('applyFilter', () {
    test('returns all matches when no filter is set', () {
      expect(applyFilter(all, const MatchFilter()), all);
    });

    test('keeps only ranked matches when kind is ranked', () {
      expect(applyFilter(all, const MatchFilter(kind: MatchKind.ranked)), [
        rankedSets,
        rankedTournament,
      ]);
    });

    test('keeps only sets matches when format is sets', () {
      expect(applyFilter(all, const MatchFilter(format: MatchFormat.sets)), [
        friendlySets,
        rankedSets,
      ]);
    });

    test('keeps matches that fit both kind and format', () {
      expect(
        applyFilter(
          all,
          const MatchFilter(kind: MatchKind.ranked, format: MatchFormat.sets),
        ),
        [rankedSets],
      );
    });
  });

  group('MatchFilter', () {
    test('has no active filters by default', () {
      const filter = MatchFilter();

      expect(filter.activeCount, 0);
      expect(filter.isActive, isFalse);
    });

    test('counts every filter that is set', () {
      const filter = MatchFilter(
        kind: MatchKind.ranked,
        format: MatchFormat.sets,
      );

      expect(filter.activeCount, 2);
      expect(filter.isActive, isTrue);
    });

    test('copyWith changes only the given field', () {
      const filter = MatchFilter(kind: MatchKind.ranked);

      final updated = filter.copyWith(format: MatchFormat.sets);

      expect(updated.kind, MatchKind.ranked);
      expect(updated.format, MatchFormat.sets);
    });
  });
}

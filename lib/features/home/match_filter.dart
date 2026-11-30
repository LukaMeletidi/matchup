import 'package:matchup/features/matches/domain/match_enums.dart';
import 'package:matchup/features/matches/domain/sport_match.dart';

class MatchFilter {
  const MatchFilter({this.kind, this.format});

  final MatchKind? kind;
  final MatchFormat? format;

  int get activeCount => (kind != null ? 1 : 0) + (format != null ? 1 : 0);

  bool get isActive => activeCount > 0;

  MatchFilter copyWith({MatchKind? kind, MatchFormat? format}) {
    return MatchFilter(kind: kind ?? this.kind, format: format ?? this.format);
  }
}

List<SportMatch> applyFilter(List<SportMatch> matches, MatchFilter filter) {
  return matches.where((match) {
    final kindOk = filter.kind == null || match.kind == filter.kind;
    final formatOk = filter.format == null || match.format == filter.format;
    return kindOk && formatOk;
  }).toList();
}

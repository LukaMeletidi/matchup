import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:matchup/features/home/home_providers.dart';
import 'package:matchup/features/matches/domain/match_enums.dart';
import 'package:matchup/features/matches/presentation/match_labels.dart';
import 'package:matchup/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

class FilterButton extends ConsumerWidget {
  const FilterButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final count = ref.watch(matchFilterProvider).activeCount;

    return Badge(
      isLabelVisible: count > 0,
      label: Text('$count'),
      child: IconButton.filledTonal(
        tooltip: l10n.filtersTitle,
        onPressed: () => showMatchFilterSheet(context),
        icon: const Icon(Icons.tune),
      ),
    );
  }
}

void showMatchFilterSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    showDragHandle: true,
    builder: (context) => const _FilterSheet(),
  );
}

class _FilterSheet extends ConsumerWidget {
  const _FilterSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final textTheme = Theme.of(context).textTheme;
    final filter = ref.watch(matchFilterProvider);
    final notifier = ref.read(matchFilterProvider.notifier);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(l10n.filtersTitle, style: textTheme.titleLarge),
                ),
                TextButton(
                  onPressed: filter.isActive ? notifier.reset : null,
                  child: Text(l10n.resetFilters),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(l10n.matchKind, style: textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final kind in MatchKind.values)
                  ChoiceChip(
                    label: Text(kindLabel(kind, l10n)),
                    selected: filter.kind == kind,
                    onSelected: (selected) =>
                        notifier.setKind(selected ? kind : null),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(l10n.matchFormat, style: textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final format in MatchFormat.values)
                  ChoiceChip(
                    label: Text(formatLabel(format, l10n)),
                    selected: filter.format == format,
                    onSelected: (selected) =>
                        notifier.setFormat(selected ? format : null),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.done),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

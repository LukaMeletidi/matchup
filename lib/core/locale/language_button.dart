import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:matchup/core/locale/locale_provider.dart';
import 'package:material_ui/material_ui.dart';

class LanguageButton extends ConsumerWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = Localizations.localeOf(context).languageCode;

    return PopupMenuButton<String>(
      icon: const Icon(Icons.language),
      initialValue: current,
      onSelected: (code) =>
          ref.read(localeProvider.notifier).setLocale(Locale(code)),
      itemBuilder: (context) => const [
        PopupMenuItem(value: 'en', child: Text('English')),
        PopupMenuItem(value: 'ka', child: Text('ქართული')),
      ],
    );
  }
}

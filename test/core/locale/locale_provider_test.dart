import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:matchup/core/locale/locale_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ProviderContainer> makeContainer(Map<String, Object> initial) async {
  SharedPreferences.setMockInitialValues(initial);
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  group('LocaleNotifier', () {
    test('starts with null locale when nothing is saved', () async {
      final container = await makeContainer({});

      expect(container.read(localeProvider), isNull);
    });

    test('loads the saved locale from preferences', () async {
      final container = await makeContainer({'locale': 'ka'});

      expect(container.read(localeProvider), const Locale('ka'));
    });

    test('setLocale updates the state and saves the language code', () async {
      final container = await makeContainer({});

      await container
          .read(localeProvider.notifier)
          .setLocale(const Locale('en'));

      expect(container.read(localeProvider), const Locale('en'));
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('locale'), 'en');
    });
  });
}

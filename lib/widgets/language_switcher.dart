import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import '../providers/language_provider.dart';

class LanguageSwitcher extends ConsumerWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(languageNotifierProvider);
    final l10n = AppLocalizations.of(context)!;

    return PopupMenuButton<String>(
      icon: const Icon(Icons.language),
      tooltip: l10n.language,
      onSelected: (String languageCode) {
        ref.read(languageNotifierProvider.notifier).setLanguage(languageCode);
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem<String>(
          value: 'en',
          child: Row(
            children: [
              if (currentLocale.languageCode == 'en')
                const Icon(Icons.check, size: 16)
              else
                const SizedBox(width: 16),
              const SizedBox(width: 8),
              Text(l10n.english),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'fr',
          child: Row(
            children: [
              if (currentLocale.languageCode == 'fr')
                const Icon(Icons.check, size: 16)
              else
                const SizedBox(width: 16),
              const SizedBox(width: 8),
              Text(l10n.french),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'ar',
          child: Row(
            children: [
              if (currentLocale.languageCode == 'ar')
                const Icon(Icons.check, size: 16)
              else
                const SizedBox(width: 16),
              const SizedBox(width: 8),
              Text(l10n.arabic),
            ],
          ),
        ),
      ],
    );
  }
}

class LanguageSwitcherDialog extends ConsumerWidget {
  const LanguageSwitcherDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(languageNotifierProvider);
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(l10n.selectLanguage),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RadioListTile<String>(
            title: Text(l10n.english),
            value: 'en',
            groupValue: currentLocale.languageCode,
            onChanged: (String? value) {
              if (value != null) {
                ref.read(languageNotifierProvider.notifier).setLanguage(value);
                Navigator.of(context).pop();
              }
            },
          ),
          RadioListTile<String>(
            title: Text(l10n.french),
            value: 'fr',
            groupValue: currentLocale.languageCode,
            onChanged: (String? value) {
              if (value != null) {
                ref.read(languageNotifierProvider.notifier).setLanguage(value);
                Navigator.of(context).pop();
              }
            },
          ),
          RadioListTile<String>(
            title: Text(l10n.arabic),
            value: 'ar',
            groupValue: currentLocale.languageCode,
            onChanged: (String? value) {
              if (value != null) {
                ref.read(languageNotifierProvider.notifier).setLanguage(value);
                Navigator.of(context).pop();
              }
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
      ],
    );
  }
}

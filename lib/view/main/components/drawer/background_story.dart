import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';

class BackgroundStory extends StatelessWidget {
  const BackgroundStory({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        for (final entry in const [
          ['background_title', 'background_story'],
          ['streamlab_title', 'streamlab_story'],
          ['DanaAI', 'dana_story'],
          ['Akim AI', 'akim_story'],
        ]) ...[
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: Text(entry[0] == 'DanaAI' || entry[0] == 'Akim AI'
                ? entry[0] : l.t(entry[0]),
                style: Theme.of(context).textTheme.titleSmall),
          ),
          Text(l.t(entry[1]), style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1.6)),
        ],
        const SizedBox(height: 16),
      ],
    );
  }
}

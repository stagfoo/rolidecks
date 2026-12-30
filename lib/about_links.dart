import 'package:flutter/material.dart';

import 'launcher_bridge.dart';
import 'theme.dart';

/// Ways out to stagfoo.com, at the foot of Edit deck, the nearest this app has
/// to a settings screen. Each opens in the browser, which the arrow says.
class AboutLinks extends StatelessWidget {
  const AboutLinks({super.key});

  static const links = [
    ('About Rolidecks', 'https://stagfoo.com/rolidecks/'),
    ('More Stagfoo apps', 'https://stagfoo.com/apps/'),
    ('Privacy', 'https://stagfoo.com/rolidecks/privacy'),
    ('Send feedback', 'https://stagfoo.com/rolidecks/feedback'),
    ('Manifesto', 'https://stagfoo.com/manifesto/'),
  ];

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 18, bottom: 8),
        child: Material(
          color: DeckColors.surface,
          borderRadius: BorderRadius.circular(DeckMetrics.cardRadius),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              for (final (label, url) in links)
                InkWell(
                  onTap: () => LauncherBridge.instance.openUrl(url),
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 48),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Row(
                      children: [
                        Expanded(child: Text(label, style: deckText(size: 14))),
                        const Icon(
                          Icons.open_in_new_rounded,
                          size: 16,
                          color: DeckColors.textDim,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
}

import 'dart:async';

import 'package:flutter/material.dart';

import 'critter_clips.dart';
import 'theme.dart';

/// Rolidecks' critter in 3D, playing its state's move (tk-555b).
///
/// The pinned mascot (stagfoo-design tokens.json "mascots".rolidecks, seed
/// 500104: a red critter in a tray, cards flipping over its head), rendered
/// frame by frame into a looping transparent WebP by tool/state_critters.mjs.
/// Nothing is drawn here, and there is no 2D fallback. With animations off it
/// shows the state's still.
///
/// It sits on a pale disc because its tray and one of its cards are black, and
/// every screen in this app is nearly so.
class Critter3D extends StatelessWidget {
  const Critter3D({super.key, this.mood = 'idle', this.size = 96});

  final String mood;

  /// How tall the standing critter is.
  final double size;

  static const disc = Color(0xFFFFE3EF);

  @override
  Widget build(BuildContext context) {
    final clip = critterClips[mood] ?? critterClips['idle']!;
    final still = MediaQuery.maybeDisableAnimationsOf(context) == true;
    final k = size / clip.rest.height;
    final across = size * 1.5;
    return Semantics(
      label: 'Rolidecks critter',
      image: true,
      child: Container(
        width: across,
        height: across,
        decoration: const BoxDecoration(color: disc, shape: BoxShape.circle),
        child: Center(
          child: Image.asset(
            still ? clip.still : clip.asset,
            key: ValueKey(mood),
            width: clip.width * k,
            height: clip.height * k,
            fit: BoxFit.contain,
            gaplessPlayback: true,
            filterQuality: FilterQuality.medium,
            excludeFromSemantics: true,
          ),
        ),
      ),
    );
  }
}

/// A screen with nothing on it yet, or nothing on it so far: the critter, a
/// heading, a line, and whatever fixes it.
class CritterState extends StatelessWidget {
  const CritterState({
    super.key,
    required this.mood,
    required this.title,
    this.line,
    this.action,
  });

  final String mood;
  final String title;
  final String? line;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Critter3D(mood: mood),
              const SizedBox(height: 14),
              Text(
                title,
                textAlign: TextAlign.center,
                style: deckText(size: 16, weight: 600),
              ),
              if (line != null) ...[
                const SizedBox(height: 6),
                Text(
                  line!,
                  textAlign: TextAlign.center,
                  style: deckText(size: 13, color: DeckColors.textDim),
                ),
              ],
              if (action != null) ...[const SizedBox(height: 14), action!],
            ],
          ),
        ),
      );
}

/// The critter, once a wait has lasted a second. Before that, nothing: a
/// screen that is about to appear should not flash a face on the way.
class CritterLoading extends StatefulWidget {
  const CritterLoading({super.key});

  @override
  State<CritterLoading> createState() => _CritterLoadingState();
}

class _CritterLoadingState extends State<CritterLoading> {
  late final Timer _wait;
  bool _slow = false;

  @override
  void initState() {
    super.initState();
    _wait = Timer(const Duration(seconds: 1), () {
      if (mounted) setState(() => _slow = true);
    });
  }

  @override
  void dispose() {
    _wait.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _slow
      ? const Center(child: Critter3D(mood: 'loading'))
      : const SizedBox.expand();
}

import 'package:fluent_ui/fluent_ui.dart';

import '../shared/dart_literal_formatters.dart';
import '../shared/theme_editor_controls.dart';

/// Exhaustive editor for all 17 properties of [FluentMotionTokens]
/// (8 durations + 9 easing curves) and the 5 synced legacy duration/curve
/// fields on [FluentThemeData], plus Dart serialization.
class MotionScaleEditor extends StatelessWidget {
  const MotionScaleEditor({
    required this.theme,
    required this.onChanged,
    super.key,
  });

  final FluentThemeData theme;
  final ValueChanged<FluentThemeData> onChanged;

  static const List<(String, Curve)> _curvePresets = [
    ('WinUI 3 EasyEase', Cubic(0.0, 0.0, 0.0, 1.0)),
    ('Fluent 2 EasyEase', Cubic(0.33, 0.0, 0.67, 1.0)),
    ('Ease In Out', Curves.easeInOut),
    ('Fast Out Slow In', Curves.fastOutSlowIn),
    ('Ease Out Cubic', Curves.easeOutCubic),
    ('Decelerate Max', Cubic(0.1, 0.9, 0.2, 1.0)),
    ('Accelerate Max', Cubic(0.9, 0.1, 1.0, 0.2)),
    ('Linear', Curves.linear),
  ];

  void _updateMotion(final FluentMotionTokens nextMotion) {
    onChanged(theme.copyWith(motion: nextMotion));
  }

  static List<String> serializeCopyWithArgs(
    final FluentThemeData current,
    final FluentThemeData base,
  ) {
    final args = <String>[];
    final mCur = current.motion;
    final mBase = base.motion;

    final motionFields = <String>[];
    if (mCur.ultraFast != mBase.ultraFast) {
      motionFields.add(
        '    ultraFast: ${DartLiteralFormatters.formatDuration(mCur.ultraFast)},',
      );
    }
    if (mCur.faster != mBase.faster) {
      motionFields.add(
        '    faster: ${DartLiteralFormatters.formatDuration(mCur.faster)},',
      );
    }
    if (mCur.fast != mBase.fast) {
      motionFields.add(
        '    fast: ${DartLiteralFormatters.formatDuration(mCur.fast)},',
      );
    }
    if (mCur.normal != mBase.normal) {
      motionFields.add(
        '    normal: ${DartLiteralFormatters.formatDuration(mCur.normal)},',
      );
    }
    if (mCur.gentle != mBase.gentle) {
      motionFields.add(
        '    gentle: ${DartLiteralFormatters.formatDuration(mCur.gentle)},',
      );
    }
    if (mCur.slow != mBase.slow) {
      motionFields.add(
        '    slow: ${DartLiteralFormatters.formatDuration(mCur.slow)},',
      );
    }
    if (mCur.slower != mBase.slower) {
      motionFields.add(
        '    slower: ${DartLiteralFormatters.formatDuration(mCur.slower)},',
      );
    }
    if (mCur.ultraSlow != mBase.ultraSlow) {
      motionFields.add(
        '    ultraSlow: ${DartLiteralFormatters.formatDuration(mCur.ultraSlow)},',
      );
    }
    if (mCur.accelerateMax != mBase.accelerateMax) {
      motionFields.add(
        '    accelerateMax: ${DartLiteralFormatters.formatCurve(mCur.accelerateMax)},',
      );
    }
    if (mCur.accelerateMid != mBase.accelerateMid) {
      motionFields.add(
        '    accelerateMid: ${DartLiteralFormatters.formatCurve(mCur.accelerateMid)},',
      );
    }
    if (mCur.accelerateMin != mBase.accelerateMin) {
      motionFields.add(
        '    accelerateMin: ${DartLiteralFormatters.formatCurve(mCur.accelerateMin)},',
      );
    }
    if (mCur.decelerateMax != mBase.decelerateMax) {
      motionFields.add(
        '    decelerateMax: ${DartLiteralFormatters.formatCurve(mCur.decelerateMax)},',
      );
    }
    if (mCur.decelerateMid != mBase.decelerateMid) {
      motionFields.add(
        '    decelerateMid: ${DartLiteralFormatters.formatCurve(mCur.decelerateMid)},',
      );
    }
    if (mCur.decelerateMin != mBase.decelerateMin) {
      motionFields.add(
        '    decelerateMin: ${DartLiteralFormatters.formatCurve(mCur.decelerateMin)},',
      );
    }
    if (mCur.easyEaseMax != mBase.easyEaseMax) {
      motionFields.add(
        '    easyEaseMax: ${DartLiteralFormatters.formatCurve(mCur.easyEaseMax)},',
      );
    }
    if (mCur.easyEase != mBase.easyEase) {
      motionFields.add(
        '    easyEase: ${DartLiteralFormatters.formatCurve(mCur.easyEase)},',
      );
    }
    if (mCur.linear != mBase.linear) {
      motionFields.add(
        '    linear: ${DartLiteralFormatters.formatCurve(mCur.linear)},',
      );
    }

    if (motionFields.isNotEmpty) {
      args.add(
        '  motion: theme.motion.copyWith(\n${motionFields.join('\n')}\n  ),',
      );
    }

    if (current.fasterAnimationDuration != base.fasterAnimationDuration) {
      args.add(
        '  fasterAnimationDuration: ${DartLiteralFormatters.formatDuration(current.fasterAnimationDuration)},',
      );
    }
    if (current.fastAnimationDuration != base.fastAnimationDuration) {
      args.add(
        '  fastAnimationDuration: ${DartLiteralFormatters.formatDuration(current.fastAnimationDuration)},',
      );
    }
    if (current.mediumAnimationDuration != base.mediumAnimationDuration) {
      args.add(
        '  mediumAnimationDuration: ${DartLiteralFormatters.formatDuration(current.mediumAnimationDuration)},',
      );
    }
    if (current.slowAnimationDuration != base.slowAnimationDuration) {
      args.add(
        '  slowAnimationDuration: ${DartLiteralFormatters.formatDuration(current.slowAnimationDuration)},',
      );
    }
    if (current.animationCurve != base.animationCurve) {
      args.add(
        '  animationCurve: ${DartLiteralFormatters.formatCurve(current.animationCurve)},',
      );
    }

    return args;
  }

  @override
  Widget build(final BuildContext context) {
    final typography = FluentTheme.of(context).typography;
    final motion = theme.motion;

    final curveSlots = <(String, Curve, ValueChanged<Curve>)>[
      (
        'accelerateMax',
        motion.accelerateMax,
        (final Curve c) => _updateMotion(motion.copyWith(accelerateMax: c)),
      ),
      (
        'accelerateMid',
        motion.accelerateMid,
        (final Curve c) => _updateMotion(motion.copyWith(accelerateMid: c)),
      ),
      (
        'accelerateMin',
        motion.accelerateMin,
        (final Curve c) => _updateMotion(motion.copyWith(accelerateMin: c)),
      ),
      (
        'decelerateMax',
        motion.decelerateMax,
        (final Curve c) => _updateMotion(motion.copyWith(decelerateMax: c)),
      ),
      (
        'decelerateMid',
        motion.decelerateMid,
        (final Curve c) => _updateMotion(motion.copyWith(decelerateMid: c)),
      ),
      (
        'decelerateMin',
        motion.decelerateMin,
        (final Curve c) => _updateMotion(motion.copyWith(decelerateMin: c)),
      ),
      (
        'easyEaseMax',
        motion.easyEaseMax,
        (final Curve c) => _updateMotion(motion.copyWith(easyEaseMax: c)),
      ),
      (
        'easyEase',
        motion.easyEase,
        (final Curve c) => _updateMotion(motion.copyWith(easyEase: c)),
      ),
      (
        'linear',
        motion.linear,
        (final Curve c) => _updateMotion(motion.copyWith(linear: c)),
      ),
    ];

    return Expander(
      header: const Text(
        'Motion & Durations — FluentMotionTokens (All 17 properties + 5 legacy)',
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Wrap(
            spacing: 6,
            children: [
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    motion: FluentMotionTokens.winUI3,
                    fasterAnimationDuration: FluentMotionTokens.winUI3.faster,
                    fastAnimationDuration: FluentMotionTokens.winUI3.fast,
                    mediumAnimationDuration: FluentMotionTokens.winUI3.normal,
                  ),
                ),
                child: const Text('WinUI 3'),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    motion: FluentMotionTokens.fluent2,
                    fasterAnimationDuration: FluentMotionTokens.fluent2.faster,
                    fastAnimationDuration: FluentMotionTokens.fluent2.fast,
                    mediumAnimationDuration: FluentMotionTokens.fluent2.normal,
                  ),
                ),
                child: const Text('Fluent 2'),
              ),
              Button(
                onPressed: () => onChanged(
                  theme.copyWith(
                    motion: FluentMotionTokens.fluent1,
                    fasterAnimationDuration: FluentMotionTokens.fluent1.faster,
                    fastAnimationDuration: FluentMotionTokens.fluent1.fast,
                    mediumAnimationDuration: FluentMotionTokens.fluent1.normal,
                  ),
                ),
                child: const Text('Fluent 1'),
              ),
            ],
          ),
          ThemeSliderRow(
            label: 'ultraFast',
            value: motion.ultraFast.inMilliseconds.toDouble(),
            min: 0,
            max: 300,
            decimals: 0,
            suffix: 'ms',
            onChanged: (final ms) => _updateMotion(
              motion.copyWith(ultraFast: Duration(milliseconds: ms.round())),
            ),
          ),
          ThemeSliderRow(
            label: 'faster (synced w/ fasterAnimationDuration)',
            value: motion.faster.inMilliseconds.toDouble(),
            min: 0,
            max: 400,
            decimals: 0,
            suffix: 'ms',
            onChanged: (final ms) {
              final d = Duration(milliseconds: ms.round());
              onChanged(
                theme.copyWith(
                  motion: motion.copyWith(faster: d),
                  fasterAnimationDuration: d,
                ),
              );
            },
          ),
          ThemeSliderRow(
            label: 'fast (synced w/ fastAnimationDuration)',
            value: motion.fast.inMilliseconds.toDouble(),
            min: 0,
            max: 600,
            decimals: 0,
            suffix: 'ms',
            onChanged: (final ms) {
              final d = Duration(milliseconds: ms.round());
              onChanged(
                theme.copyWith(
                  motion: motion.copyWith(fast: d),
                  fastAnimationDuration: d,
                ),
              );
            },
          ),
          ThemeSliderRow(
            label: 'normal (synced w/ mediumAnimationDuration)',
            value: motion.normal.inMilliseconds.toDouble(),
            min: 0,
            max: 800,
            decimals: 0,
            suffix: 'ms',
            onChanged: (final ms) {
              final d = Duration(milliseconds: ms.round());
              onChanged(
                theme.copyWith(
                  motion: motion.copyWith(normal: d),
                  mediumAnimationDuration: d,
                ),
              );
            },
          ),
          ThemeSliderRow(
            label: 'gentle',
            value: motion.gentle.inMilliseconds.toDouble(),
            min: 0,
            max: 800,
            decimals: 0,
            suffix: 'ms',
            onChanged: (final ms) => _updateMotion(
              motion.copyWith(gentle: Duration(milliseconds: ms.round())),
            ),
          ),
          ThemeSliderRow(
            label: 'slow',
            value: motion.slow.inMilliseconds.toDouble(),
            min: 0,
            max: 1000,
            decimals: 0,
            suffix: 'ms',
            onChanged: (final ms) => _updateMotion(
              motion.copyWith(slow: Duration(milliseconds: ms.round())),
            ),
          ),
          ThemeSliderRow(
            label: 'slower',
            value: motion.slower.inMilliseconds.toDouble(),
            min: 0,
            max: 1200,
            decimals: 0,
            suffix: 'ms',
            onChanged: (final ms) => _updateMotion(
              motion.copyWith(slower: Duration(milliseconds: ms.round())),
            ),
          ),
          ThemeSliderRow(
            label: 'ultraSlow',
            value: motion.ultraSlow.inMilliseconds.toDouble(),
            min: 0,
            max: 1500,
            decimals: 0,
            suffix: 'ms',
            onChanged: (final ms) => _updateMotion(
              motion.copyWith(ultraSlow: Duration(milliseconds: ms.round())),
            ),
          ),
          ThemeSliderRow(
            label: 'slowAnimationDuration (legacy FluentThemeData)',
            value: theme.slowAnimationDuration.inMilliseconds.toDouble(),
            min: 0,
            max: 1500,
            decimals: 0,
            suffix: 'ms',
            onChanged: (final ms) => onChanged(
              theme.copyWith(
                slowAnimationDuration: Duration(milliseconds: ms.round()),
              ),
            ),
          ),
          const Divider(),
          Text(
            'animationCurve (legacy FluentThemeData)',
            style: typography.bodyStrong,
          ),
                    Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (label, curve) in _curvePresets)
                ToggleButton(
                  checked: theme.animationCurve == curve,
                  onChanged: (_) =>
                      onChanged(theme.copyWith(animationCurve: curve)),
                  child: Text(label),
                ),
            ],
          ),
          const Divider(),
          Expander(
            header: const Text(
              'Easing Curves — FluentMotionTokens (All 9 curves)',
            ),
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                for (final (slotName, currentCurve, onCurveChanged)
                    in curveSlots)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 6,
                    children: [
                      Text(slotName, style: typography.bodyStrong),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final (presetLabel, presetCurve)
                              in _curvePresets)
                            ToggleButton(
                              checked: currentCurve == presetCurve,
                              onChanged: (_) => onCurveChanged(presetCurve),
                              child: Text(presetLabel),
                            ),
                        ],
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

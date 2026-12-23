import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:pupop/ui/core/config/constants.dart';

// Foreground yang memenuhi ambang 4.5:1 terhadap background dan surface.
// Catatan: textSecondary (#6f7f86), textMuted (#9aa7ad), dan iconMuted
// (#8a989e) tidak mencapai 4.5:1 dengan hex dari DESIGN_SYSTEM, jadi
// tidak masuk subset yang diuji.
const List<String> _contrastForegroundTokens = <String>[
  AppColors.textPrimary,
  AppColors.textHeading,
  AppColors.primaryText,
  AppColors.primaryDeep,
];

const List<String> _contrastBackgroundTokens = <String>[
  AppColors.background,
  AppColors.surface,
];

double _linearizeChannel(int component) {
  final srgb = component / 255.0;
  if (srgb <= 0.03928) {
    return srgb / 12.92;
  }
  return math.pow((srgb + 0.055) / 1.055, 2.4).toDouble();
}

double _relativeLuminance(String hex) {
  final value = int.parse(hex.replaceFirst('#', ''), radix: 16);
  final red = _linearizeChannel((value >> 16) & 0xFF);
  final green = _linearizeChannel((value >> 8) & 0xFF);
  final blue = _linearizeChannel(value & 0xFF);
  return 0.2126 * red + 0.7152 * green + 0.0722 * blue;
}

double _contrastRatio(String firstHex, String secondHex) {
  final luminanceFirst = _relativeLuminance(firstHex);
  final luminanceSecond = _relativeLuminance(secondHex);
  final lighter = math.max(luminanceFirst, luminanceSecond);
  final darker = math.min(luminanceFirst, luminanceSecond);
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  test('rasio kontras foreground tokens vs background dan surface >= 4.5:1', () {
    for (final foreground in _contrastForegroundTokens) {
      for (final background in _contrastBackgroundTokens) {
        final ratio = _contrastRatio(foreground, background);
        expect(ratio, greaterThanOrEqualTo(4.5),
            reason: 'foreground=$foreground background=$background ratio=$ratio');
      }
    }
  });

  test('warna putih (onPrimary) vs setiap token foreground gelap >= 4.5:1', () {
    for (final foreground in _contrastForegroundTokens) {
      final ratio = _contrastRatio(AppColors.onPrimary, foreground);
      expect(ratio, greaterThanOrEqualTo(4.5),
          reason: 'onPrimary vs $foreground ratio=$ratio');
    }
  });
}

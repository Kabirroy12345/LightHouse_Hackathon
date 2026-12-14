import 'package:crowdpulse/core/presets.dart';
import 'package:crowdpulse/core/theme.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('CrowdPulse starter blitz presets are valid and demo-ready', () {
    expect(kBlitzPresets, isNotEmpty);
    for (final preset in kBlitzPresets) {
      expect(preset.prompt.trim().length, greaterThanOrEqualTo(3));
      expect(preset.options.length, inInclusiveRange(2, 4));
      if (preset.roundType == 'quiz') {
        expect(preset.correctOptionIndex, isNotNull);
        expect(
          preset.correctOptionIndex!,
          inInclusiveRange(0, preset.options.length - 1),
        );
      }
    }
  });

  test('CrowdPalette hex parser handles valid and fallback values', () {
    final parsed = CrowdPalette.parseHex('#1BE7FF');
    expect(parsed.toARGB32(), 0xFF1BE7FF);

    final fallback = CrowdPalette.parseHex('invalid');
    expect(fallback.toARGB32(), CrowdPalette.vermilion.toARGB32());
  });
}

import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

/// Plays lightweight offline chime sound effects (tap, star success, retry)
/// in a non-blocking fire-and-forget way so UI stays snappy.
class SoundService extends ChangeNotifier {
  SoundService._internal();
  static final SoundService instance = SoundService._internal();

  AudioPlayer? _player;
  bool _enabled = true;

  bool get isEnabled => _enabled;

  void setEnabled(bool enabled) {
    if (_enabled == enabled) return;
    _enabled = enabled;
    notifyListeners();
  }

  void _play(String assetPath) {
    if (!_enabled) return;
    unawaited(_playAsync(assetPath));
  }

  Future<void> _playAsync(String assetPath) async {
    try {
      _player ??= AudioPlayer();
      await _player!.stop();
      await _player!.play(AssetSource(assetPath));
    } catch (_) {
      // Safe no-op in headless test environments or restricted audio devices.
    }
  }

  void playTap() => _play('sounds/tap.wav');
  void playSuccess() => _play('sounds/success.wav');
  void playRetry() => _play('sounds/retry.wav');

  @override
  void dispose() {
    _player?.dispose();
    super.dispose();
  }
}

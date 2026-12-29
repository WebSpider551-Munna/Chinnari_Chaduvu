import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

/// Singleton wrapper around flutter_tts configured for simple Telugu (te-IN).
class TtsService extends ChangeNotifier {
  TtsService._internal();
  static final TtsService instance = TtsService._internal();

  final FlutterTts _tts = FlutterTts();
  bool _initialized = false;
  bool _isSpeaking = false;
  String? _statusMessage;
  String _activeLanguage = 'te-IN';

  bool get isSpeaking => _isSpeaking;
  String? get statusMessage => _statusMessage;
  String get activeLanguage => _activeLanguage;

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;

    try {
      _tts.setStartHandler(() {
        _isSpeaking = true;
        _statusMessage = null;
        notifyListeners();
      });
      _tts.setCompletionHandler(() {
        _isSpeaking = false;
        notifyListeners();
      });
      _tts.setCancelHandler(() {
        _isSpeaking = false;
        notifyListeners();
      });
      _tts.setErrorHandler((_) {
        _isSpeaking = false;
        _statusMessage = 'ఈ ఫోన్‌లో తెలుగు వాయిస్ దొరకలేదు.';
        notifyListeners();
      });

      await _tts.setSpeechRate(0.45);
      await _tts.setPitch(1.05);
      await _tts.setVolume(1.0);
      await _tts.awaitSpeakCompletion(false);

      final dynamic available = await _tts.isLanguageAvailable('te-IN');
      if (available == true || available == 1) {
        _activeLanguage = 'te-IN';
        await _tts.setLanguage('te-IN');
      } else {
        final dynamic inFallback = await _tts.isLanguageAvailable('en-IN');
        if (inFallback == true || inFallback == 1) {
          _activeLanguage = 'en-IN';
          await _tts.setLanguage('en-IN');
          _statusMessage =
              'Telugu voice pack not found. Using Indian English voice fallback.';
        } else {
          _activeLanguage = 'te-IN';
          await _tts.setLanguage('te-IN');
        }
      }
    } catch (_) {
      _statusMessage = 'Voice engine is unavailable on this device.';
    }
  }

  Future<void> speak(String text) async {
    await init();
    final cleaned = text.trim();
    if (cleaned.isEmpty) return;

    try {
      if (_isSpeaking) {
        await _tts.stop();
      }
      _statusMessage = null;
      _isSpeaking = true;
      notifyListeners();
      await _tts.setLanguage(_activeLanguage);
      await _tts.speak(cleaned);
    } catch (_) {
      _isSpeaking = false;
      _statusMessage = 'Could not play voice right now.';
      notifyListeners();
    }
  }

  Future<void> stop() async {
    if (!_initialized) return;
    try {
      await _tts.stop();
    } catch (_) {
      // Ignore stop errors when plugin is uninitialized in test environments.
    }
    if (_isSpeaking) {
      _isSpeaking = false;
      notifyListeners();
    }
  }
}

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

/// Singleton wrapper around flutter_tts supporting Telugu (te-IN) and English
/// (en-IN) bilingual switching, Slow/Normal speed, mute, and sequential
/// sentence-by-sentence read-along highlighting.
class TtsService extends ChangeNotifier {
  TtsService._internal();
  static final TtsService instance = TtsService._internal();

  static const String langTelugu = 'te-IN';
  static const String langEnglish = 'en-IN';
  static const double rateSlow = 0.34;
  static const double rateNormal = 0.48;

  final FlutterTts _tts = FlutterTts();
  bool _initialized = false;
  bool _isSpeaking = false;
  bool _isSlow = false;
  bool _muted = false;
  int? _activeLineIndex;
  int _speakSessionId = 0;
  String? _statusMessage;
  String _preferredLanguage = langTelugu;
  String _activeLanguage = langTelugu;

  bool get isSpeaking => _isSpeaking;
  bool get isSlow => _isSlow;
  bool get isMuted => _muted;
  bool get isTeluguSelected => _preferredLanguage == langTelugu;
  int? get activeLineIndex => _activeLineIndex;
  String? get statusMessage => _statusMessage;
  String get preferredLanguage => _preferredLanguage;
  String get activeLanguage => _activeLanguage;

  void applySettings({
    String? preferredLanguage,
    bool? isSlow,
    bool? isMuted,
  }) {
    bool changed = false;
    if (preferredLanguage != null && _preferredLanguage != preferredLanguage) {
      _preferredLanguage = preferredLanguage;
      changed = true;
    }
    if (isSlow != null && _isSlow != isSlow) {
      _isSlow = isSlow;
      changed = true;
    }
    if (isMuted != null && _muted != isMuted) {
      _muted = isMuted;
      if (_muted) stop();
      changed = true;
    }
    if (changed) notifyListeners();
  }

  Future<void> setPreferredLanguage(String lang) async {
    if (_preferredLanguage == lang) return;
    _preferredLanguage = lang;
    _statusMessage = null;
    notifyListeners();
    if (_initialized) {
      await _configureLanguage(lang);
    }
  }

  Future<void> setSlowMode(bool slow) async {
    if (_isSlow == slow) return;
    _isSlow = slow;
    notifyListeners();
    if (_initialized) {
      try {
        await _tts.setSpeechRate(_isSlow ? rateSlow : rateNormal);
      } catch (_) {}
    }
  }

  Future<void> setMuted(bool muted) async {
    if (_muted == muted) return;
    _muted = muted;
    if (_muted) {
      await stop();
    }
    notifyListeners();
  }

  Future<void> _configureLanguage(String target) async {
    try {
      final dynamic available = await _tts.isLanguageAvailable(target);
      if (available == true || available == 1) {
        _activeLanguage = target;
        await _tts.setLanguage(target);
        _statusMessage = null;
      } else if (target == langTelugu) {
        final dynamic inFallback = await _tts.isLanguageAvailable(langEnglish);
        if (inFallback == true || inFallback == 1) {
          _activeLanguage = langEnglish;
          await _tts.setLanguage(langEnglish);
          _statusMessage =
              'Telugu voice pack not found. Using Indian English fallback.';
        } else {
          _activeLanguage = langTelugu;
          await _tts.setLanguage(langTelugu);
        }
      } else {
        final dynamic usFallback = await _tts.isLanguageAvailable('en-US');
        _activeLanguage =
            (usFallback == true || usFallback == 1) ? 'en-US' : target;
        await _tts.setLanguage(_activeLanguage);
        _statusMessage = null;
      }
    } catch (_) {
      _activeLanguage = target;
    }
  }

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
        // Keep activeLineIndex managed by speakLines when running sequentially.
        if (_activeLineIndex == null) {
          _isSpeaking = false;
          notifyListeners();
        }
      });
      _tts.setCancelHandler(() {
        _isSpeaking = false;
        _activeLineIndex = null;
        notifyListeners();
      });
      _tts.setErrorHandler((_) {
        _isSpeaking = false;
        _activeLineIndex = null;
        _statusMessage = 'ఈ ఫోన్‌లో వాయిస్ ప్యాక్ దొరకలేదు.';
        notifyListeners();
      });

      await _tts.setSpeechRate(_isSlow ? rateSlow : rateNormal);
      await _tts.setPitch(1.05);
      await _tts.setVolume(1.0);
      await _tts.awaitSpeakCompletion(false);
      await _configureLanguage(_preferredLanguage);
    } catch (_) {
      _statusMessage = 'Voice engine is unavailable on this device.';
    }
  }

  Future<void> speak(String text, {String? languageOverride}) async {
    if (_muted) return;
    await init();
    final cleaned = text.trim();
    if (cleaned.isEmpty) return;

    final session = ++_speakSessionId;
    final targetLang = languageOverride ?? _preferredLanguage;
    try {
      await _tts.stop();
      await _tts.awaitSpeakCompletion(false);
      if (session != _speakSessionId) return;
      _statusMessage = null;
      _activeLineIndex = null;
      _isSpeaking = true;
      notifyListeners();
      await _tts.setSpeechRate(_isSlow ? rateSlow : rateNormal);
      await _configureLanguage(targetLang);
      await _tts.speak(cleaned);
    } catch (_) {
      _isSpeaking = false;
      _activeLineIndex = null;
      _statusMessage = 'Could not play voice right now.';
      notifyListeners();
    }
  }

  /// Speaks each line in order and updates [activeLineIndex] so the UI can
  /// highlight each sentence as it is read aloud.
  Future<void> speakLines(
    List<String> lines, {
    String? languageOverride,
  }) async {
    if (_muted || lines.isEmpty) return;
    await init();
    final session = ++_speakSessionId;
    final targetLang = languageOverride ?? _preferredLanguage;

    try {
      await _tts.stop();
      await _tts.setSpeechRate(_isSlow ? rateSlow : rateNormal);
      await _configureLanguage(targetLang);
      await _tts.awaitSpeakCompletion(true);

      _isSpeaking = true;
      _statusMessage = null;
      notifyListeners();

      for (int i = 0; i < lines.length; i++) {
        if (session != _speakSessionId || _muted) break;
        final text = lines[i].trim();
        if (text.isEmpty) continue;
        _activeLineIndex = i;
        notifyListeners();
        await _tts.speak(text);
        if (session != _speakSessionId || _muted) break;
        await Future.delayed(const Duration(milliseconds: 140));
      }
    } catch (_) {
      _statusMessage = 'Could not play voice right now.';
    } finally {
      if (session == _speakSessionId) {
        _activeLineIndex = null;
        _isSpeaking = false;
        try {
          await _tts.awaitSpeakCompletion(false);
        } catch (_) {}
        notifyListeners();
      }
    }
  }

  Future<void> stop() async {
    _speakSessionId++;
    if (!_initialized) {
      _activeLineIndex = null;
      _isSpeaking = false;
      return;
    }
    try {
      await _tts.stop();
      await _tts.awaitSpeakCompletion(false);
    } catch (_) {
      // Ignore stop errors in test environments.
    }
    _activeLineIndex = null;
    if (_isSpeaking) {
      _isSpeaking = false;
    }
    notifyListeners();
  }
}

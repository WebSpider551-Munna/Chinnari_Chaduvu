import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_to_text.dart';

/// Wrapper around speech_to_text for Ask AI voice input (te_IN / en_IN).
class SttService {
  final SpeechToText _speech = SpeechToText();
  bool _initialized = false;
  String? _selectedLocaleId;

  bool get isListening => _speech.isListening;
  bool get isAvailable => _initialized;

  Future<bool> initialize({
    void Function(String status)? onStatus,
    void Function(String error)? onError,
  }) async {
    if (_initialized) return true;
    try {
      _initialized = await _speech.initialize(
        onStatus: onStatus,
        onError: (err) => onError?.call(err.errorMsg),
      );
      if (_initialized) {
        final locales = await _speech.locales();
        // Prefer Telugu (India), then English (India), else device default.
        final telugu = locales.where(
          (l) => l.localeId.toLowerCase().startsWith('te'),
        );
        final englishIn = locales.where(
          (l) => l.localeId.toLowerCase() == 'en_in',
        );
        if (telugu.isNotEmpty) {
          _selectedLocaleId = telugu.first.localeId;
        } else if (englishIn.isNotEmpty) {
          _selectedLocaleId = englishIn.first.localeId;
        }
      }
      return _initialized;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('STT init error: $e');
      }
      _initialized = false;
      return false;
    }
  }

  Future<bool> startListening({
    required void Function(String recognizedText, bool isFinal) onResult,
    void Function(String status)? onStatus,
    void Function(String error)? onError,
  }) async {
    final ready = await initialize(onStatus: onStatus, onError: onError);
    if (!ready) return false;

    try {
      await _speech.listen(
        listenOptions: SpeechListenOptions(
          localeId: _selectedLocaleId,
          listenFor: const Duration(seconds: 12),
          pauseFor: const Duration(seconds: 3),
        ),
        onResult: (result) {
          onResult(result.recognizedWords, result.finalResult);
        },
      );
      return true;
    } catch (e) {
      onError?.call('Mic could not start. Please type your question.');
      return false;
    }
  }

  Future<void> stopListening() async {
    try {
      if (_speech.isListening) {
        await _speech.stop();
      }
    } catch (_) {
      // Safe no-op if speech plugin is inactive.
    }
  }
}

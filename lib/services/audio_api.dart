import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:audioplayers/audioplayers.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:developer' as developer;

class AudioApiService {
  static const String baseUrl = 'http://134.209.195.127/json/Qul.json';
  final AudioPlayer _audioPlayer = AudioPlayer();

  List<Map<String, dynamic>> _surahAudioData = [];
  bool _isPlaying = false;
  bool _isLoading = false;
  Function? onAudioComplete;
  final Map<String, String> _cachedFiles = {}; // Cache downloaded files

  AudioApiService() {
    developer.log('AudioApiService initialized', name: 'AudioAPI');

    // Set audio mode for Android
    _audioPlayer.setAudioContext(
      AudioContext(
        android: const AudioContextAndroid(
          isSpeakerphoneOn: true,
          stayAwake: true,
          contentType: AndroidContentType.music,
          usageType: AndroidUsageType.media,
          audioFocus: AndroidAudioFocus.gain,
        ),
      ),
    );

    _audioPlayer.onPlayerComplete.listen((event) {
      developer.log('Audio playback completed', name: 'AudioAPI');
      _isPlaying = false;
      _isLoading = false;
      if (onAudioComplete != null) {
        onAudioComplete!();
      }
    });

    _audioPlayer.onPlayerStateChanged.listen((state) {
      developer.log('Player state changed: $state', name: 'AudioAPI');
    });
  }

  bool get isPlaying => _isPlaying;
  bool get isLoading => _isLoading;

  Future<void> fetchAudioData() async {
    try {
      developer.log('Fetching audio data from API...', name: 'AudioAPI');
      final response = await http.get(Uri.parse(baseUrl));
      developer.log('API Response Status: ${response.statusCode}',
          name: 'AudioAPI');

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        _surahAudioData =
            data.map((item) => item as Map<String, dynamic>).toList();
        developer.log('Successfully loaded ${_surahAudioData.length} surahs',
            name: 'AudioAPI');
      } else {
        throw Exception('Failed to load audio');
      }
    } catch (e) {
      developer.log('Error fetching audio data: $e',
          name: 'AudioAPI', error: e);
      throw Exception('Error: $e');
    }
  }

  String? getAudioUrl(int surahIndex, String language) {
    if (_surahAudioData.isEmpty ||
        surahIndex < 0 ||
        surahIndex >= _surahAudioData.length) {
      developer.log('Invalid surahIndex: $surahIndex or empty data',
          name: 'AudioAPI');
      return null;
    }
    final url = _surahAudioData[surahIndex][language] as String?;
    developer.log('Got audio URL for surah $surahIndex ($language): $url',
        name: 'AudioAPI');
    return url;
  }

  Future<String> _downloadAudioFile(String url, String fileName) async {
    try {
      // Check if already cached
      if (_cachedFiles.containsKey(fileName)) {
        final cachedPath = _cachedFiles[fileName]!;
        if (await File(cachedPath).exists()) {
          developer.log('Using cached file: $cachedPath', name: 'AudioAPI');
          return cachedPath;
        }
      }

      developer.log('Downloading audio file: $url', name: 'AudioAPI');
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final dir = await getTemporaryDirectory();
        final file = File('${dir.path}/$fileName');
        await file.writeAsBytes(response.bodyBytes);

        _cachedFiles[fileName] = file.path;
        developer.log('Downloaded to: ${file.path}', name: 'AudioAPI');
        return file.path;
      } else {
        throw Exception('Failed to download: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Download error: $e', name: 'AudioAPI', error: e);
      rethrow;
    }
  }

  Future<void> playAudio(int surahIndex, String language) async {
    // Prevent multiple simultaneous calls
    if (_isLoading) {
      developer.log('Already loading audio, ignoring tap', name: 'AudioAPI');
      return;
    }

    try {
      _isLoading = true;
      developer.log(
          'Play audio requested - Surah: $surahIndex, Language: $language',
          name: 'AudioAPI');

      if (_surahAudioData.isEmpty) {
        developer.log('Audio data empty, fetching...', name: 'AudioAPI');
        await fetchAudioData();
      }

      final audioUrl = getAudioUrl(surahIndex, language);

      if (audioUrl == null) {
        _isLoading = false;
        throw Exception('Audio not found');
      }

      developer.log('Audio URL: $audioUrl', name: 'AudioAPI');

      if (_isPlaying) {
        developer.log('Stopping current audio first', name: 'AudioAPI');
        await stopAudio();
        await Future.delayed(const Duration(milliseconds: 500));
      }

      // Download the audio file first
      final fileName = 'surah_${surahIndex}_$language.mp3';
      developer.log('Downloading audio file...', name: 'AudioAPI');
      final localPath = await _downloadAudioFile(audioUrl, fileName);

      // Configure player settings
      await _audioPlayer.setReleaseMode(ReleaseMode.stop);
      await _audioPlayer.setVolume(1.0);

      // Play from local file
      developer.log('Playing from local file: $localPath', name: 'AudioAPI');
      await _audioPlayer.play(DeviceFileSource(localPath));

      _isPlaying = true;
      _isLoading = false;
      developer.log('Audio playing successfully', name: 'AudioAPI');
    } catch (e) {
      _isPlaying = false;
      _isLoading = false;
      developer.log('Error playing audio: $e', name: 'AudioAPI', error: e);
      throw Exception('Error: $e');
    }
  }

  Future<void> stopAudio() async {
    developer.log('Stopping audio', name: 'AudioAPI');
    await _audioPlayer.stop();
    _isPlaying = false;
    _isLoading = false;
  }

  void dispose() {
    developer.log('Disposing AudioApiService', name: 'AudioAPI');
    _audioPlayer.dispose();
  }
}

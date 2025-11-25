import 'package:flutter/material.dart';
import 'package:qul_surah/ads/banner_widget.dart';
import 'package:qul_surah/services/audio_api.dart';

class SurahDisplayScreen extends StatefulWidget {
  final int surahIndex;
  final String surahNameArabic;
  final String surah;
  final String surahTranslation;

  const SurahDisplayScreen({
    super.key,
    required this.surahIndex,
    required this.surahNameArabic,
    required this.surah,
    required this.surahTranslation,
  });

  @override
  State<SurahDisplayScreen> createState() => _SurahDisplayScreenState();
}

class _SurahDisplayScreenState extends State<SurahDisplayScreen> {
  final AudioApiService _audioService = AudioApiService();
  bool _isPlayingArabic = false;
  bool _isPlayingTranslation = false;
  bool _isLoadingArabic = false;
  bool _isLoadingTranslation = false;

  @override
  void initState() {
    super.initState();
    _audioService.onAudioComplete = () {
      if (mounted) {
        setState(() {
          _isPlayingArabic = false;
          _isPlayingTranslation = false;
        });
      }
    };
  }

  @override
  void dispose() {
    _audioService.onAudioComplete = null;
    _audioService.dispose();
    super.dispose();
  }

  Future<void> _toggleArabicAudio() async {
    if (_isLoadingArabic) return;

    try {
      if (_isPlayingArabic) {
        await _audioService.stopAudio();
        if (mounted) {
          setState(() => _isPlayingArabic = false);
        }
      } else {
        if (mounted) {
          setState(() => _isLoadingArabic = true);
        }

        await _audioService.playAudio(widget.surahIndex, 'Arabic');

        if (mounted) {
          setState(() {
            _isPlayingArabic = true;
            _isPlayingTranslation = false;
            _isLoadingArabic = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isPlayingArabic = false;
          _isLoadingArabic = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  Future<void> _toggleTranslationAudio() async {
    if (_isLoadingTranslation) return;

    try {
      if (_isPlayingTranslation) {
        await _audioService.stopAudio();
        if (mounted) {
          setState(() => _isPlayingTranslation = false);
        }
      } else {
        if (mounted) {
          setState(() => _isLoadingTranslation = true);
        }

        await _audioService.playAudio(widget.surahIndex, 'English');

        if (mounted) {
          setState(() {
            _isPlayingTranslation = true;
            _isPlayingArabic = false;
            _isLoadingTranslation = false;
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isPlayingTranslation = false;
          _isLoadingTranslation = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    Size screenSize = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/background_image.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Header with back button and info button
                Padding(
                  padding: const EdgeInsets.only(
                    top: 20.0,
                    left: 8.0,
                    right: 8.0,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.help_outline,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ],
                  ),
                ),

                // Surah Title with decorative borders
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 40),
                      child: Container(
                        width: screenSize.width * 0.8,
                        height: 200,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage("assets/SurahDisplayFrame.png"),
                            fit: BoxFit.contain,
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 40, right: 30),
                            child: Text(
                              widget.surahNameArabic,
                              style: const TextStyle(
                                fontSize: 48,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF0A0909),
                                shadows: [
                                  Shadow(
                                    offset: Offset(-1.5, -1.5),
                                    color: Colors.white,
                                  ),
                                  Shadow(
                                    offset: Offset(1.5, -1.5),
                                    color: Colors.white,
                                  ),
                                  Shadow(
                                    offset: Offset(1.5, 1.5),
                                    color: Colors.white,
                                  ),
                                  Shadow(
                                    offset: Offset(-1.5, 1.5),
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),

                // Arabic Text Box
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Container(
                    width: double.infinity,
                    constraints:
                        const BoxConstraints(maxWidth: 351, minHeight: 230),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(29),
                      border:
                          Border.all(color: const Color(0xFFD4A855), width: 3),
                    ),
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      children: [
                        // Play button
                        Align(
                          alignment: Alignment.topLeft,
                          child: GestureDetector(
                            onTap: _toggleArabicAudio,
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: _isPlayingArabic
                                    ? Colors.green
                                    : Colors.black,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: _isLoadingArabic
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: Center(
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      ),
                                    )
                                  : Icon(
                                      _isPlayingArabic
                                          ? Icons.pause
                                          : Icons.play_arrow,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Arabic text placeholder
                        Text(
                          widget.surah,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                          textDirection:
                              TextDirection.rtl, // IMPORTANT for Arabic
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Translation Box
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Container(
                    width: double.infinity,
                    constraints:
                        const BoxConstraints(maxWidth: 351, minHeight: 230),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(29),
                      border:
                          Border.all(color: const Color(0xFFD4A855), width: 3),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Play button
                            GestureDetector(
                              onTap: _toggleTranslationAudio,
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: _isPlayingTranslation
                                      ? Colors.green
                                      : Colors.black,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: _isLoadingTranslation
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                            strokeWidth: 2,
                                          ),
                                        ),
                                      )
                                    : Icon(
                                        _isPlayingTranslation
                                            ? Icons.pause
                                            : Icons.play_arrow,
                                        color: Colors.white,
                                        size: 24,
                                      ),
                              ),
                            ),

                            // Translation label
                            Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                border:
                                    Border.all(color: Colors.black, width: 2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'Translation',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),

                            // Language icon
                            GestureDetector(
                              //onTap: _showLanguageSelector,
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(5),
                                  border:
                                      Border.all(color: Colors.black, width: 2),
                                ),
                                child: const Icon(
                                  Icons.g_translate,
                                  color: Colors.white,
                                  size: 26.67,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),

                        // Translation text placeholder
                        Text(
                          widget.surahTranslation,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const bannerwidget(),
    );
  }
}

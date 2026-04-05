/// Modelle für Moderator-Audio und Sound-Bearbeitung
import 'dart:typed_data';

/// Sprach-Paket für Moderator
class VoicePackage {
  final String id;
  String name;
  String language; // "de", "en", "ja", etc.
  String displayName;
  String description;
  String? voiceModelType; // "whisper_plus", "custom", "prebuilt"
  String? modelPath; // Lokaler Pfad zum heruntergeladenen Model
  String? voiceProfilePath; // Pfad zum Voice-Profil
  List<String> samplePhrases; // Beispiel-Phrasen
  bool isDownloaded;
  double downloadProgress;
  String? downloadUrl;
  int? modelSize; // in MB
  DateTime createdAt;
  DateTime updatedAt;

  VoicePackage({
    required this.id,
    required this.name,
    required this.language,
    required this.displayName,
    required this.description,
    this.voiceModelType,
    this.modelPath,
    this.voiceProfilePath,
    required this.samplePhrases,
    this.isDownloaded = false,
    this.downloadProgress = 0.0,
    this.downloadUrl,
    this.modelSize,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'language': language,
      'displayName': displayName,
      'description': description,
      'voiceModelType': voiceModelType,
      'modelPath': modelPath,
      'voiceProfilePath': voiceProfilePath,
      'samplePhrases': samplePhrases,
      'isDownloaded': isDownloaded,
      'downloadProgress': downloadProgress,
      'downloadUrl': downloadUrl,
      'modelSize': modelSize,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory VoicePackage.fromJson(Map<String, dynamic> json) {
    return VoicePackage(
      id: json['id'],
      name: json['name'],
      language: json['language'],
      displayName: json['displayName'],
      description: json['description'],
      voiceModelType: json['voiceModelType'],
      modelPath: json['modelPath'],
      voiceProfilePath: json['voiceProfilePath'],
      samplePhrases: List<String>.from(json['samplePhrases']),
      isDownloaded: json['isDownloaded'] ?? false,
      downloadProgress: json['downloadProgress']?.toDouble() ?? 0.0,
      downloadUrl: json['downloadUrl'],
      modelSize: json['modelSize'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  VoicePackage copyWith({
    String? name,
    String? language,
    String? displayName,
    String? description,
    String? voiceModelType,
    String? modelPath,
    String? voiceProfilePath,
    List<String>? samplePhrases,
    bool? isDownloaded,
    double? downloadProgress,
    String? downloadUrl,
    int? modelSize,
    DateTime? updatedAt,
  }) {
    return VoicePackage(
      id: id,
      name: name ?? this.name,
      language: language ?? this.language,
      displayName: displayName ?? this.displayName,
      description: description ?? this.description,
      voiceModelType: voiceModelType ?? this.voiceModelType,
      modelPath: modelPath ?? this.modelPath,
      voiceProfilePath: voiceProfilePath ?? this.voiceProfilePath,
      samplePhrases: samplePhrases ?? this.samplePhrases,
      isDownloaded: isDownloaded ?? this.isDownloaded,
      downloadProgress: downloadProgress ?? this.downloadProgress,
      downloadUrl: downloadUrl ?? this.downloadUrl,
      modelSize: modelSize ?? this.modelSize,
      createdAt: createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }
}

/// Audio-Clip für ein Video
class AudioClip {
  final String id;
  String text;
  String voicePackageId;
  String? audioPath; // Pfad zur generierten Audio-Datei
  double volume;
  double speed; // Geschwindigkeit (0.5 - 2.0)
  double pitch; // Pitch (0.5 - 2.0)
  int startTime; // Startzeit in ms
  int duration; // Dauer in ms
  bool isBackgroundMusic;
  bool isGenerated;
  DateTime createdAt;

  AudioClip({
    required this.id,
    required this.text,
    required this.voicePackageId,
    this.audioPath,
    this.volume = 1.0,
    this.speed = 1.0,
    this.pitch = 1.0,
    this.startTime = 0,
    this.duration = 0,
    this.isBackgroundMusic = false,
    this.isGenerated = false,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'voicePackageId': voicePackageId,
      'audioPath': audioPath,
      'volume': volume,
      'speed': speed,
      'pitch': pitch,
      'startTime': startTime,
      'duration': duration,
      'isBackgroundMusic': isBackgroundMusic,
      'isGenerated': isGenerated,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory AudioClip.fromJson(Map<String, dynamic> json) {
    return AudioClip(
      id: json['id'],
      text: json['text'],
      voicePackageId: json['voicePackageId'],
      audioPath: json['audioPath'],
      volume: json['volume']?.toDouble() ?? 1.0,
      speed: json['speed']?.toDouble() ?? 1.0,
      pitch: json['pitch']?.toDouble() ?? 1.0,
      startTime: json['startTime'] ?? 0,
      duration: json['duration'] ?? 0,
      isBackgroundMusic: json['isBackgroundMusic'] ?? false,
      isGenerated: json['isGenerated'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

/// Whisper-Konfiguration
enum WhisperModelSize {
  tiny,      // ~40 MB
  base,      // ~80 MB
  small,     // ~500 MB
  medium,    // ~1.5 GB
  large,     // ~3 GB
  largeV2,   // ~3 GB (v2)
  largeV3,   // ~3 GB (v3)
}

class WhisperConfig {
  WhisperModelSize modelSize;
  String language;
  int threads;
  bool translateToEnglish;
  bool enableVad; // Voice Activity Detection
  double vadThreshold;

  WhisperConfig({
    this.modelSize = WhisperModelSize.base,
    this.language = 'de',
    this.threads = 4,
    this.translateToEnglish = false,
    this.enableVad = true,
    this.vadThreshold = 0.5,
  });

  Map<String, dynamic> toJson() {
    return {
      'modelSize': modelSize.toString(),
      'language': language,
      'threads': threads,
      'translateToEnglish': translateToEnglish,
      'enableVad': enableVad,
      'vadThreshold': vadThreshold,
    };
  }

  factory WhisperConfig.fromJson(Map<String, dynamic> json) {
    return WhisperConfig(
      modelSize: WhisperModelSize.values.firstWhere(
        (e) => e.toString() == json['modelSize'],
        orElse: () => WhisperModelSize.base,
      ),
      language: json['language'] ?? 'de',
      threads: json['threads'] ?? 4,
      translateToEnglish: json['translateToEnglish'] ?? false,
      enableVad: json['enableVad'] ?? true,
      vadThreshold: json['vadThreshold']?.toDouble() ?? 0.5,
    );
  }

  int getModelSizeInMB() {
    switch (modelSize) {
      case WhisperModelSize.tiny:
        return 40;
      case WhisperModelSize.base:
        return 80;
      case WhisperModelSize.small:
        return 500;
      case WhisperModelSize.medium:
        return 1500;
      case WhisperModelSize.large:
      case WhisperModelSize.largeV2:
      case WhisperModelSize.largeV3:
        return 3000;
    }
  }
}

/// Sound-Effekte
class SoundEffect {
  final String id;
  String name;
  String category; // "transition", "impact", "ambience", "ui"
  String? filePath;
  double volume;
  bool isBuiltIn;
  String? downloadUrl;
  DateTime createdAt;

  SoundEffect({
    required this.id,
    required this.name,
    required this.category,
    this.filePath,
    this.volume = 1.0,
    this.isBuiltIn = false,
    this.downloadUrl,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'filePath': filePath,
      'volume': volume,
      'isBuiltIn': isBuiltIn,
      'downloadUrl': downloadUrl,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory SoundEffect.fromJson(Map<String, dynamic> json) {
    return SoundEffect(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      filePath: json['filePath'],
      volume: json['volume']?.toDouble() ?? 1.0,
      isBuiltIn: json['isBuiltIn'] ?? false,
      downloadUrl: json['downloadUrl'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}

/// Video-Audio-Konfiguration
class VideoAudioConfig {
  String? selectedVoicePackageId;
  String? selectedBackgroundMusicId;
  List<AudioClip> audioClips;
  List<SoundEffect> soundEffects;
  double masterVolume;
  bool enableNoiseReduction;
  bool enableNormalization;

  VideoAudioConfig({
    this.selectedVoicePackageId,
    this.selectedBackgroundMusicId,
    this.audioClips = const [],
    this.soundEffects = const [],
    this.masterVolume = 1.0,
    this.enableNoiseReduction = true,
    this.enableNormalization = true,
  });

  Map<String, dynamic> toJson() {
    return {
      'selectedVoicePackageId': selectedVoicePackageId,
      'selectedBackgroundMusicId': selectedBackgroundMusicId,
      'audioClips': audioClips.map((c) => c.toJson()).toList(),
      'soundEffects': soundEffects.map((s) => s.toJson()).toList(),
      'masterVolume': masterVolume,
      'enableNoiseReduction': enableNoiseReduction,
      'enableNormalization': enableNormalization,
    };
  }

  factory VideoAudioConfig.fromJson(Map<String, dynamic> json) {
    return VideoAudioConfig(
      selectedVoicePackageId: json['selectedVoicePackageId'],
      selectedBackgroundMusicId: json['selectedBackgroundMusicId'],
      audioClips: (json['audioClips'] as List?)
          ?.map((c) => AudioClip.fromJson(c))
          .toList() ?? [],
      soundEffects: (json['soundEffects'] as List?)
          ?.map((s) => SoundEffect.fromJson(s))
          .toList() ?? [],
      masterVolume: json['masterVolume']?.toDouble() ?? 1.0,
      enableNoiseReduction: json['enableNoiseReduction'] ?? true,
      enableNormalization: json['enableNormalization'] ?? true,
    );
  }
}
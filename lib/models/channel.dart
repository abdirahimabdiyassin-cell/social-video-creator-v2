/// Model für einen Social Media Kanal
class Channel {
  final String id;
  String name;
  String animeName;
  String imageUrl;
  String email;
  String maskType; // "anbu_fox", "anbu_wolf", etc.
  List<Platform> platforms;
  IntroConfig introConfig;
  List<String> sources;
  List<String> wikiSources;
  AdConfig? adConfig;
  CopyrightConfig copyrightConfig;
  String crunchyrollAccount;
  DateTime createdAt;
  DateTime updatedAt;

  Channel({
    required this.id,
    required this.name,
    required this.animeName,
    required this.imageUrl,
    required this.email,
    required this.maskType,
    required this.platforms,
    required this.introConfig,
    required this.sources,
    required this.wikiSources,
    this.adConfig,
    required this.copyrightConfig,
    required this.crunchyrollAccount,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'animeName': animeName,
      'imageUrl': imageUrl,
      'email': email,
      'maskType': maskType,
      'platforms': platforms.map((p) => p.toJson()).toList(),
      'introConfig': introConfig.toJson(),
      'sources': sources,
      'wikiSources': wikiSources,
      'adConfig': adConfig?.toJson(),
      'copyrightConfig': copyrightConfig.toJson(),
      'crunchyrollAccount': crunchyrollAccount,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Channel.fromJson(Map<String, dynamic> json) {
    return Channel(
      id: json['id'],
      name: json['name'],
      animeName: json['animeName'],
      imageUrl: json['imageUrl'],
      email: json['email'],
      maskType: json['maskType'],
      platforms: (json['platforms'] as List)
          .map((p) => Platform.fromJson(p))
          .toList(),
      introConfig: IntroConfig.fromJson(json['introConfig']),
      sources: List<String>.from(json['sources'] ?? []),
      wikiSources: List<String>.from(json['wikiSources'] ?? []),
      adConfig: json['adConfig'] != null
          ? AdConfig.fromJson(json['adConfig'])
          : null,
      copyrightConfig: CopyrightConfig.fromJson(json['copyrightConfig']),
      crunchyrollAccount: json['crunchyrollAccount'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Channel copyWith({
    String? name,
    String? animeName,
    String? imageUrl,
    String? email,
    String? maskType,
    List<Platform>? platforms,
    IntroConfig? introConfig,
    List<String>? sources,
    List<String>? wikiSources,
    AdConfig? adConfig,
    CopyrightConfig? copyrightConfig,
    String? crunchyrollAccount,
    DateTime? updatedAt,
  }) {
    return Channel(
      id: id,
      name: name ?? this.name,
      animeName: animeName ?? this.animeName,
      imageUrl: imageUrl ?? this.imageUrl,
      email: email ?? this.email,
      maskType: maskType ?? this.maskType,
      platforms: platforms ?? this.platforms,
      introConfig: introConfig ?? this.introConfig,
      sources: sources ?? this.sources,
      wikiSources: wikiSources ?? this.wikiSources,
      adConfig: adConfig ?? this.adConfig,
      copyrightConfig: copyrightConfig ?? this.copyrightConfig,
      crunchyrollAccount: crunchyrollAccount ?? this.crunchyrollAccount,
      createdAt: createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }
}

enum PlatformType {
  instagram,
  youtube,
  youtubeShorts,
  tiktok,
}

class Platform {
  PlatformType type;
  bool enabled;
  VideoFormat format;
  String? customResolution;
  int? maxDuration; // in seconds

  Platform({
    required this.type,
    required this.enabled,
    required this.format,
    this.customResolution,
    this.maxDuration,
  });

  String get displayName {
    switch (type) {
      case PlatformType.instagram:
        return 'Instagram';
      case PlatformType.youtube:
        return 'YouTube';
      case PlatformType.youtubeShorts:
        return 'YouTube Shorts';
      case PlatformType.tiktok:
        return 'TikTok';
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type.toString(),
      'enabled': enabled,
      'format': format.toString(),
      'customResolution': customResolution,
      'maxDuration': maxDuration,
    };
  }

  factory Platform.fromJson(Map<String, dynamic> json) {
    return Platform(
      type: PlatformType.values.firstWhere(
        (e) => e.toString() == json['type'],
        orElse: () => PlatformType.youtube,
      ),
      enabled: json['enabled'] ?? true,
      format: VideoFormat.values.firstWhere(
        (e) => e.toString() == json['format'],
        orElse: () => VideoFormat.landscape_16_9,
      ),
      customResolution: json['customResolution'],
      maxDuration: json['maxDuration'],
    );
  }
}

enum VideoFormat {
  landscape_16_9, // 1920x1080
  portrait_9_16,  // 1080x1920
  square_1_1,     // 1080x1080
  landscape_4_3,  // 1440x1080
  custom,
}

class IntroConfig {
  bool enabled;
  String text;
  int duration; // seconds
  String? backgroundType; // "solid", "gradient", "image", "video"
  String? backgroundValue; // color code, image path, or video path
  String? musicPath;
  double volume;

  IntroConfig({
    required this.enabled,
    required this.text,
    required this.duration,
    this.backgroundType,
    this.backgroundValue,
    this.musicPath,
    this.volume = 0.7,
  });

  Map<String, dynamic> toJson() {
    return {
      'enabled': enabled,
      'text': text,
      'duration': duration,
      'backgroundType': backgroundType,
      'backgroundValue': backgroundValue,
      'musicPath': musicPath,
      'volume': volume,
    };
  }

  factory IntroConfig.fromJson(Map<String, dynamic> json) {
    return IntroConfig(
      enabled: json['enabled'],
      text: json['text'],
      duration: json['duration'],
      backgroundType: json['backgroundType'],
      backgroundValue: json['backgroundValue'],
      musicPath: json['musicPath'],
      volume: json['volume']?.toDouble() ?? 0.7,
    );
  }
}

class AdConfig {
  bool enabled;
  String? adFilePath;
  int position; // 0 = beginning, 1 = middle, 2 = end, 3 = custom
  int? customPositionSeconds; // if position == 3
  double volume;

  AdConfig({
    required this.enabled,
    this.adFilePath,
    this.position = 2,
    this.customPositionSeconds,
    this.volume = 0.8,
  });

  Map<String, dynamic> toJson() {
    return {
      'enabled': enabled,
      'adFilePath': adFilePath,
      'position': position,
      'customPositionSeconds': customPositionSeconds,
      'volume': volume,
    };
  }

  factory AdConfig.fromJson(Map<String, dynamic> json) {
    return AdConfig(
      enabled: json['enabled'],
      adFilePath: json['adFilePath'],
      position: json['position'],
      customPositionSeconds: json['customPositionSeconds'],
      volume: json['volume']?.toDouble() ?? 0.8,
    );
  }
}

class CopyrightConfig {
  bool enabled;
  String text;
  String email;
  int position; // 0 = top, 1 = bottom
  double fontSize;
  int duration; // seconds to show

  CopyrightConfig({
    required this.enabled,
    required this.text,
    required this.email,
    this.position = 1,
    this.fontSize = 14.0,
    this.duration = 5,
  });

  Map<String, dynamic> toJson() {
    return {
      'enabled': enabled,
      'text': text,
      'email': email,
      'position': position,
      'fontSize': fontSize,
      'duration': duration,
    };
  }

  factory CopyrightConfig.fromJson(Map<String, dynamic> json) {
    return CopyrightConfig(
      enabled: json['enabled'],
      text: json['text'],
      email: json['email'],
      position: json['position'],
      fontSize: json['fontSize']?.toDouble() ?? 14.0,
      duration: json['duration'],
    );
  }
}

class VideoTask {
  final String id;
  String channelId;
  PlatformType platformType;
  String status; // pending, processing, completed, failed
  DateTime createdAt;
  DateTime? startedAt;
  DateTime? completedAt;
  String? errorMessage;
  String? outputPath;
  String? postedUrl;

  VideoTask({
    required this.id,
    required this.channelId,
    required this.platformType,
    required this.status,
    required this.createdAt,
    this.startedAt,
    this.completedAt,
    this.errorMessage,
    this.outputPath,
    this.postedUrl,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'channelId': channelId,
      'platformType': platformType.toString(),
      'status': status,
      'createdAt': createdAt.toIso8601String(),
      'startedAt': startedAt?.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'errorMessage': errorMessage,
      'outputPath': outputPath,
      'postedUrl': postedUrl,
    };
  }

  factory VideoTask.fromJson(Map<String, dynamic> json) {
    return VideoTask(
      id: json['id'],
      channelId: json['channelId'],
      platformType: PlatformType.values.firstWhere(
        (e) => e.toString() == json['platformType'],
        orElse: () => PlatformType.youtube,
      ),
      status: json['status'] ?? 'pending',
      createdAt: DateTime.parse(json['createdAt']),
      startedAt: json['startedAt'] != null
          ? DateTime.parse(json['startedAt'])
          : null,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'])
          : null,
      errorMessage: json['errorMessage'],
      outputPath: json['outputPath'],
      postedUrl: json['postedUrl'],
    );
  }
}
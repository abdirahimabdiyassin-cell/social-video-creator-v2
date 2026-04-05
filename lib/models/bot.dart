/// Modelle für Bot-Kommentare und Interaktionen
import 'dart:typed_data';

/// Bot-Konfiguration für ein Video
class BotConfig {
  final String id;
  String videoId;
  bool enabled;
  List<CommentStyle> commentStyles;
  LikeConfig likeConfig;
  FrequencyConfig frequencyConfig;
  DateTime createdAt;
  DateTime updatedAt;
  DateTime? nextActionAt;
  int totalActions;
  int successfulActions;

  BotConfig({
    required this.id,
    required this.videoId,
    required this.enabled,
    required this.commentStyles,
    required this.likeConfig,
    required this.frequencyConfig,
    required this.createdAt,
    required this.updatedAt,
    this.nextActionAt,
    this.totalActions = 0,
    this.successfulActions = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'videoId': videoId,
      'enabled': enabled,
      'commentStyles': commentStyles.map((c) => c.toJson()).toList(),
      'likeConfig': likeConfig.toJson(),
      'frequencyConfig': frequencyConfig.toJson(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'nextActionAt': nextActionAt?.toIso8601String(),
      'totalActions': totalActions,
      'successfulActions': successfulActions,
    };
  }

  factory BotConfig.fromJson(Map<String, dynamic> json) {
    return BotConfig(
      id: json['id'],
      videoId: json['videoId'],
      enabled: json['enabled'],
      commentStyles: (json['commentStyles'] as List)
          .map((c) => CommentStyle.fromJson(c))
          .toList(),
      likeConfig: LikeConfig.fromJson(json['likeConfig']),
      frequencyConfig: FrequencyConfig.fromJson(json['frequencyConfig']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      nextActionAt: json['nextActionAt'] != null
          ? DateTime.parse(json['nextActionAt'])
          : null,
      totalActions: json['totalActions'] ?? 0,
      successfulActions: json['successfulActions'] ?? 0,
    );
  }

  BotConfig copyWith({
    bool? enabled,
    List<CommentStyle>? commentStyles,
    LikeConfig? likeConfig,
    FrequencyConfig? frequencyConfig,
    DateTime? updatedAt,
    DateTime? nextActionAt,
    int? totalActions,
    int? successfulActions,
  }) {
    return BotConfig(
      id: id,
      videoId: videoId,
      enabled: enabled ?? this.enabled,
      commentStyles: commentStyles ?? this.commentStyles,
      likeConfig: likeConfig ?? this.likeConfig,
      frequencyConfig: frequencyConfig ?? this.frequencyConfig,
      createdAt: createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
      nextActionAt: nextActionAt ?? this.nextActionAt,
      totalActions: totalActions ?? this.totalActions,
      successfulActions: successfulActions ?? this.successfulActions,
    );
  }
}

/// Kommentar-Stil
enum CommentStyleType {
  enthusiastic,    // Begeistert
  analytical,      // Analytisch
  humorous,        // Humorvoll
  supportive,      // Unterstützend
  critical,        // Kritisch
  casual,          // Locker
  professional,    // Professionell
  animeFan,        // Anime-Fan spezifisch
  question,        // Frage
  praise,          // Lob
}

class CommentStyle {
  final String id;
  CommentStyleType type;
  String displayName;
  String description;
  String language;
  List<String> templates;
  bool enabled;
  int weight; // Wahrscheinlichkeit (1-10)

  CommentStyle({
    required this.id,
    required this.type,
    required this.displayName,
    required this.description,
    required this.language,
    required this.templates,
    this.enabled = true,
    this.weight = 5,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.toString(),
      'displayName': displayName,
      'description': description,
      'language': language,
      'templates': templates,
      'enabled': enabled,
      'weight': weight,
    };
  }

  factory CommentStyle.fromJson(Map<String, dynamic> json) {
    return CommentStyle(
      id: json['id'],
      type: CommentStyleType.values.firstWhere(
        (e) => e.toString() == json['type'],
      ),
      displayName: json['displayName'],
      description: json['description'],
      language: json['language'],
      templates: List<String>.from(json['templates']),
      enabled: json['enabled'] ?? true,
      weight: json['weight'] ?? 5,
    );
  }

  CommentStyle copyWith({
    CommentStyleType? type,
    String? displayName,
    String? description,
    String? language,
    List<String>? templates,
    bool? enabled,
    int? weight,
  }) {
    return CommentStyle(
      id: id,
      type: type ?? this.type,
      displayName: displayName ?? this.displayName,
      description: description ?? this.description,
      language: language ?? this.language,
      templates: templates ?? this.templates,
      enabled: enabled ?? this.enabled,
      weight: weight ?? this.weight,
    );
  }
}

/// Like-Konfiguration
class LikeConfig {
  bool enabled;
  int minLikesPerAction;
  int maxLikesPerAction;
  double likeProbability; // 0.0 - 1.0
  List<String> targetUserIds; // Spezifische User-ID liken

  LikeConfig({
    required this.enabled,
    this.minLikesPerAction = 1,
    this.maxLikesPerAction = 5,
    this.likeProbability = 0.7,
    this.targetUserIds = const [],
  });

  Map<String, dynamic> toJson() {
    return {
      'enabled': enabled,
      'minLikesPerAction': minLikesPerAction,
      'maxLikesPerAction': maxLikesPerAction,
      'likeProbability': likeProbability,
      'targetUserIds': targetUserIds,
    };
  }

  factory LikeConfig.fromJson(Map<String, dynamic> json) {
    return LikeConfig(
      enabled: json['enabled'],
      minLikesPerAction: json['minLikesPerAction'] ?? 1,
      maxLikesPerAction: json['maxLikesPerAction'] ?? 5,
      likeProbability: json['likeProbability']?.toDouble() ?? 0.7,
      targetUserIds: List<String>.from(json['targetUserIds'] ?? []),
    );
  }
}

/// Frequenz-Konfiguration
enum FrequencyUnit {
  minutes,
  hours,
  days,
  weeks,
}

class FrequencyConfig {
  int interval;
  FrequencyUnit unit;
  TimeWindow? timeWindow; // Nur zu bestimmten Zeiten aktiv
  int? maxCommentsPerDay;
  bool? randomizeInterval;

  FrequencyConfig({
    required this.interval,
    required this.unit,
    this.timeWindow,
    this.maxCommentsPerDay,
    this.randomizeInterval = true,
  });

  Map<String, dynamic> toJson() {
    return {
      'interval': interval,
      'unit': unit.toString(),
      'timeWindow': timeWindow?.toJson(),
      'maxCommentsPerDay': maxCommentsPerDay,
      'randomizeInterval': randomizeInterval,
    };
  }

  factory FrequencyConfig.fromJson(Map<String, dynamic> json) {
    return FrequencyConfig(
      interval: json['interval'],
      unit: FrequencyUnit.values.firstWhere(
        (e) => e.toString() == json['unit'],
      ),
      timeWindow: json['timeWindow'] != null
          ? TimeWindow.fromJson(json['timeWindow'])
          : null,
      maxCommentsPerDay: json['maxCommentsPerDay'],
      randomizeInterval: json['randomizeInterval'] ?? true,
    );
  }

  Duration get intervalDuration {
    switch (unit) {
      case FrequencyUnit.minutes:
        return Duration(minutes: interval);
      case FrequencyUnit.hours:
        return Duration(hours: interval);
      case FrequencyUnit.days:
        return Duration(days: interval);
      case FrequencyUnit.weeks:
        return Duration(days: interval * 7);
    }
  }
}

/// Zeitfenster für Bot-Aktivität
class TimeWindow {
  int startHour; // 0-23
  int startMinute; // 0-59
  int endHour; // 0-23
  int endMinute; // 0-59
  List<int> activeDays; // 1-7 (Montag-Sonntag)

  TimeWindow({
    required this.startHour,
    required this.startMinute,
    required this.endHour,
    required this.endMinute,
    this.activeDays = const [1, 2, 3, 4, 5, 6, 7],
  });

  Map<String, dynamic> toJson() {
    return {
      'startHour': startHour,
      'startMinute': startMinute,
      'endHour': endHour,
      'endMinute': endMinute,
      'activeDays': activeDays,
    };
  }

  factory TimeWindow.fromJson(Map<String, dynamic> json) {
    return TimeWindow(
      startHour: json['startHour'],
      startMinute: json['startMinute'],
      endHour: json['endHour'],
      endMinute: json['endMinute'],
      activeDays: List<int>.from(json['activeDays'] ?? [1, 2, 3, 4, 5, 6, 7]),
    );
  }

  bool isActiveAt(DateTime time) {
    if (!activeDays.contains(time.weekday)) {
      return false;
    }

    final nowMinutes = time.hour * 60 + time.minute;
    final startMinutes = startHour * 60 + startMinute;
    final endMinutes = endHour * 60 + endMinute;

    return nowMinutes >= startMinutes && nowMinutes <= endMinutes;
  }
}

/// Bot-Aktions-Log
class BotActionLog {
  final String id;
  String botConfigId;
  BotActionType actionType;
  String? commentText;
  int? likesCount;
  String? targetUserId;
  DateTime timestamp;
  bool success;
  String? errorMessage;

  BotActionLog({
    required this.id,
    required this.botConfigId,
    required this.actionType,
    this.commentText,
    this.likesCount,
    this.targetUserId,
    required this.timestamp,
    required this.success,
    this.errorMessage,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'botConfigId': botConfigId,
      'actionType': actionType.toString(),
      'commentText': commentText,
      'likesCount': likesCount,
      'targetUserId': targetUserId,
      'timestamp': timestamp.toIso8601String(),
      'success': success,
      'errorMessage': errorMessage,
    };
  }

  factory BotActionLog.fromJson(Map<String, dynamic> json) {
    return BotActionLog(
      id: json['id'],
      botConfigId: json['botConfigId'],
      actionType: BotActionType.values.firstWhere(
        (e) => e.toString() == json['actionType'],
      ),
      commentText: json['commentText'],
      likesCount: json['likesCount'],
      targetUserId: json['targetUserId'],
      timestamp: DateTime.parse(json['timestamp']),
      success: json['success'],
      errorMessage: json['errorMessage'],
    );
  }
}

enum BotActionType {
  comment,
  like,
  both,
}

/// Bot-Konto (Fake-Konto für Interaktionen)
class BotAccount {
  final String id;
  String username;
  String displayName;
  String? avatarUrl;
  int followersCount;
  int followingCount;
  bool isActive;
  DateTime createdAt;
  DateTime? lastUsedAt;

  BotAccount({
    required this.id,
    required this.username,
    required this.displayName,
    this.avatarUrl,
    this.followersCount = 0,
    this.followingCount = 0,
    this.isActive = true,
    required this.createdAt,
    this.lastUsedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'displayName': displayName,
      'avatarUrl': avatarUrl,
      'followersCount': followersCount,
      'followingCount': followingCount,
      'isActive': isActive,
      'createdAt': createdAt.toIso8601String(),
      'lastUsedAt': lastUsedAt?.toIso8601String(),
    };
  }

  factory BotAccount.fromJson(Map<String, dynamic> json) {
    return BotAccount(
      id: json['id'],
      username: json['username'],
      displayName: json['displayName'],
      avatarUrl: json['avatarUrl'],
      followersCount: json['followersCount'] ?? 0,
      followingCount: json['followingCount'] ?? 0,
      isActive: json['isActive'] ?? true,
      createdAt: DateTime.parse(json['createdAt']),
      lastUsedAt: json['lastUsedAt'] != null
          ? DateTime.parse(json['lastUsedAt'])
          : null,
    );
  }
}
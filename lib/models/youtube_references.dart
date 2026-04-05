/// YouTube Kanäle zur Orientierung für Video-Design
/// Diese Kanäle dienen als Referenz für Stil, Format und Präsentation

class YouTubeReference {
  final String channelName;
  final String url;
  final String description;
  final List<String> strengths;

  const YouTubeReference({
    required this.channelName,
    required this.url,
    required this.description,
    required this.strengths,
  });

  Map<String, dynamic> toJson() {
    return {
      'channelName': channelName,
      'url': url,
      'description': description,
      'strengths': strengths,
    };
  }
}

/// Anime/Manga Zusammenfassungs-Kanäle
class AnimeReferenceData {
  static const List<YouTubeReference> animeRecapChannels = [
    YouTubeReference(
      channelName: 'MASHEX',
      url: 'https://www.youtube.com/@MASHEX',
      description: 'Anime Erklärungen und Zusammenfassungen mit Fokus auf Story-Analyse',
      strengths: [
        'Klare Strukturierung',
        'Engagierende Stimme',
        'Gute Länge (5-10 min)',
        'Professionelles Editing',
      ],
    ),
    YouTubeReference(
      channelName: 'Akira Covers',
      url: 'https://www.youtube.com/@AkiraCovers',
      description: 'Anime-Cover und Anime-bezogene Inhalte',
      strengths: [
        'Musikalischer Fokus',
        'Emotionale Verbindung',
        'Hohe Produktionsqualität',
      ],
    ),
    YouTubeReference(
      channelName: 'Anime Uproar',
      url: 'https://www.youtube.com/@AnimeUproar',
      description: 'Anime News, Rankings und Diskussionen',
      strengths: [
        'Aktuelle Inhalte',
        'Community-Fokus',
        'Regelmäßige Uploads',
      ],
    ),
    YouTubeReference(
      channelName: 'MangaKast',
      url: 'https://www.youtube.com/@MangaKast',
      description: 'Manga-Reviews und Diskussionen',
      strengths: [
        'Tiefe Analysen',
        'Manga-Fokus',
        'Gelehrte Diskussionen',
      ],
    ),
    YouTubeReference(
      channelName: 'King of Lightning',
      url: 'https://www.youtube.com/@KingofLightning',
      description: 'Anime-Reaktionen und Kombatt-Scenen',
      strengths: [
        'Hochenergetischer Stil',
        'Kampf-Szenen-Fokus',
        'Engagierende Reaktionen',
      ],
    ),
  ];

  /// Short-Format Kanäle (für YouTube Shorts, TikTok, Reels)
  static const List<YouTubeReference> shortFormChannels = [
    YouTubeReference(
      channelName: 'Anime Meta',
      url: 'https://www.youtube.com/@AnimeMetaYT',
      description: 'Anime Fakten und Trivia im Kurzformat',
      strengths: [
        'Kompakte Informationen',
        'Schneller Schnitt',
        'Hook-basierte Intros',
      ],
    ),
    YouTubeReference(
      channelName: 'Anime Edits',
      url: 'https://www.youtube.com/@AnimeEdits',
      description: 'Anime Edits und AMVs im Kurzformat',
      strengths: [
        'Musik-Synchronisation',
        'Visuell beeindruckend',
        'Trend-basiert',
      ],
    ),
    YouTubeReference(
      channelName: 'Anime Vibe',
      url: 'https://www.youtube.com/@AnimeVibe',
      description: 'Anime Ästhetik und Mood-basierte Inhalte',
      strengths: [
        'Ästhetischer Fokus',
        'Stimmungsvolle Musik',
        'Langsame, atmosphärische Schnitte',
      ],
    ),
  ];

  /// Tutorial-basierte Anime-Kanäle (für erklärende Inhalte)
  static const List<YouTubeReference> tutorialChannels = [
    YouTubeReference(
      channelName: 'Get in the Robot',
      url: 'https://www.youtube.com/@GetintheRobot',
      description: 'Anime Erklärungen und deep dives',
      strengths: [
        'Umfassende Analysen',
        'Akademischer Ansatz',
        'Gut recherchiert',
      ],
    ),
    YouTubeReference(
      channelName: 'Super Eyepatch Wolf',
      url: 'https://www.youtube.com/@SuperEyepatchWolf',
      description: 'Deep-Dive Video Essays über Anime und Manga',
      strengths: [
        'Narrativer Stil',
        'Umfassende Forschung',
        'Langform (20-40 min)',
      ],
    ),
  ];

  /// Alle Referenzen abrufen
  static List<YouTubeReference> getAllReferences() {
    return [
      ...animeRecapChannels,
      ...shortFormChannels,
      ...tutorialChannels,
    ];
  }

  /// Empfehlung basierend auf Video-Länge
  static List<YouTubeReference> getRecommendationsForLength(int durationSeconds) {
    if (durationSeconds <= 60) {
      return shortFormChannels;
    } else if (durationSeconds <= 600) {
      return animeRecapChannels;
    } else {
      return tutorialChannels;
    }
  }
}

/// Empfohlene Video-Formate pro Plattform
class PlatformVideoFormats {
  static const Map<String, Map<String, dynamic>> formats = {
    'instagram': {
      'reels': {'width': 1080, 'height': 1920, 'aspectRatio': '9:16', 'maxDuration': 90, 'recommended': [15, 30, 60]},
      'feed': {'width': 1080, 'height': 1080, 'aspectRatio': '1:1', 'maxDuration': 60, 'recommended': [30, 60]},
      'igtv': {'width': 1080, 'height': 1920, 'aspectRatio': '9:16', 'maxDuration': 600, 'recommended': [180, 300, 600]},
    },
    'youtube': {
      'standard': {'width': 1920, 'height': 1080, 'aspectRatio': '16:9', 'maxDuration': 7200, 'recommended': [300, 600, 900, 1800]},
    },
    'youtubeShorts': {
      'short': {'width': 1080, 'height': 1920, 'aspectRatio': '9:16', 'maxDuration': 60, 'recommended': [15, 30, 60]},
    },
    'tiktok': {
      'video': {'width': 1080, 'height': 1920, 'aspectRatio': '9:16', 'maxDuration': 180, 'recommended': [15, 30, 60]},
    },
  };

  static Map<String, dynamic>? getFormat(String platform, String type) {
    return formats[platform]?[type];
  }
}

/// Empfohlene Video-Elemente basierend auf Referenzen
class VideoDesignRecommendations {
  /// Empfohlene Intro-Dauer pro Plattform
  static const Map<String, int> introDuration = {
    'instagram': 3,
    'youtube': 5,
    'youtubeShorts': 2,
    'tiktok': 2,
  };

  /// Empfohlene Hook-Strategie (erste 3 Sekunden)
  static const Map<String, String> hookStrategy = {
    'instagram': 'Visueller Hook + Voiceover',
    'youtube': 'Question-based Hook',
    'youtubeShorts': 'Action/Music Hook',
    'tiktok': 'Trend-based Hook',
  };

  /// Empfohlene Musik-Stile
  static const List<String> musicStyles = [
    'Epic/Orchestral',
    'Energetic/Upbeat',
    'Chill/Lo-fi',
    'Suspense/Build-up',
    'Emotional/Piano',
  ];

  /// Empfohlene Übergänge
  static const List<String> transitions = [
    'Fade',
    'Slide',
    'Zoom',
    'Wipe',
    'Glitch',
  ];
}
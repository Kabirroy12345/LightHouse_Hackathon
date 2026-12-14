class BlitzPreset {
  const BlitzPreset({
    required this.label,
    required this.roundType,
    required this.prompt,
    required this.options,
    this.correctOptionIndex,
    this.durationSeconds = 20,
  });

  final String label;
  final String roundType;
  final String prompt;
  final List<String> options;
  final int? correctOptionIndex;
  final int durationSeconds;
}

const List<BlitzPreset> kBlitzPresets = [
  BlitzPreset(
    label: 'Serverpod Stack Quiz',
    roundType: 'quiz',
    prompt: 'Which real-time stack powers CrowdPulse rooms right now?',
    options: [
      'Serverpod Streams + PostgreSQL',
      'Manual page refresh + CSV',
      'Static HTML only',
      'Email polling every minute',
    ],
    correctOptionIndex: 0,
    durationSeconds: 20,
  ),
  BlitzPreset(
    label: 'Live Room Pulse Poll',
    roundType: 'poll',
    prompt: 'How is the energy in the room right now?',
    options: [
      'Electric — ready to ship!',
      'Locked in & building',
      'Running on pure chai/coffee',
      'Here for the demo wow moment',
    ],
    durationSeconds: 18,
  ),
  BlitzPreset(
    label: 'Cloud Security Quiz',
    roundType: 'quiz',
    prompt: 'Where should API keys like Gnani Voice live in Serverpod?',
    options: [
      'Hardcoded inside main.dart',
      'Committed in GitHub README',
      'Serverpod Cloud Secrets / passwords.yaml',
      'Passed in the browser URL',
    ],
    correctOptionIndex: 2,
    durationSeconds: 20,
  ),
  BlitzPreset(
    label: 'Next Stage Mode Poll',
    roundType: 'poll',
    prompt: 'What should our crowd launch next on stage?',
    options: [
      'SuperPulse Neon Wave',
      'Lightning Trivia Round',
      'Multilingual Gnani Voice Shoutout',
      'Crown the Podium Winners',
    ],
    durationSeconds: 18,
  ),
];

const Map<String, String> kLanguageLabels = {
  'en-IN': 'English (India)',
  'hi-IN': 'Hindi (हिन्दी)',
  'bn-IN': 'Bengali (বাংলা)',
  'ta-IN': 'Tamil (தமிழ்)',
  'te-IN': 'Telugu (తెలుగు)',
  'kn-IN': 'Kannada (ಕನ್ನಡ)',
  'mr-IN': 'Marathi (मराठी)',
  'gu-IN': 'Gujarati (ગુજરાતી)',
  'ml-IN': 'Malayalam (മലയാളം)',
  'pa-IN': 'Punjabi (ਪੰਜਾਬੀ)',
};

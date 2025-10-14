import 'package:cloud_firestore/cloud_firestore.dart';

/// Immutable config model for the questionnaire (read from Firestore).
class QuestionnaireConfig {
  final List<String> bodyTypes;
  final List<String> sizeRanges;
  final List<String> fitPrefs;
  final List<String> styleGoals;
  final double heightMin, heightMax;
  final double weightMin, weightMax;

  const QuestionnaireConfig({
    required this.bodyTypes,
    required this.sizeRanges,
    required this.fitPrefs,
    required this.styleGoals,
    required this.heightMin,
    required this.heightMax,
    required this.weightMin,
    required this.weightMax,
  });

  factory QuestionnaireConfig.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> doc,
      ) {
    final data = doc.data() ?? <String, dynamic>{};

    List<String> _list(String key) =>
        (data[key] as List? ?? const []).map((e) => e.toString()).toList();

    double _num(String key, double fallback) {
      final v = data[key];
      if (v is num) return v.toDouble();
      if (v is String) return double.tryParse(v) ?? fallback;
      return fallback;
    }

    return QuestionnaireConfig(
      bodyTypes: _list('bodyTypes'),
      sizeRanges: _list('sizeRanges'),
      fitPrefs: _list('fitPrefs'),
      styleGoals: _list('styleGoals'),
      heightMin: _num('heightMin', 120),
      heightMax: _num('heightMax', 210),
      weightMin: _num('weightMin', 35),
      weightMax: _num('weightMax', 140),
    );
  }
}

/// Repository for reading the questionnaire configuration.
class QuestionnaireRepo {
  QuestionnaireRepo({
    FirebaseFirestore? firestore,
    this.collectionPath = 'config',
    this.documentId = 'questionnaire_v1',
  }) : _db = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _db;
  final String collectionPath;
  final String documentId;

  /// Fetch the configuration once.
  Future<QuestionnaireConfig> fetch() async {
    final ref = _db.collection(collectionPath).doc(documentId);
    final snap = await ref.get();
    if (!snap.exists) {
      throw StateError('Firestore doc $collectionPath/$documentId not found');
    }
    return QuestionnaireConfig.fromFirestore(snap);
  }

  /// Stream the configuration (auto-updates UI if the doc changes).
  Stream<QuestionnaireConfig> stream() {
    final ref = _db.collection(collectionPath).doc(documentId);
    return ref.snapshots().map((d) => QuestionnaireConfig.fromFirestore(d));
  }
}

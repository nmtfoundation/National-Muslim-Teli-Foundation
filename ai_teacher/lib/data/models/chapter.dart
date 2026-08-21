class Chapter {
  const Chapter({
    required this.id,
    required this.subject,
    required this.classLevel,
    required this.titleEn,
    required this.titleHi,
    required this.contentEn,
    required this.contentHi,
    this.topics = const [],
    this.order = 1,
  });

  final String id;
  final String subject;
  final String classLevel;
  final String titleEn;
  final String titleHi;
  final String contentEn;
  final String contentHi;
  final List<String> topics;
  final int order;

  String title(bool hindi) => hindi ? titleHi : titleEn;
  String content(bool hindi) => hindi ? contentHi : contentEn;

  Map<String, dynamic> toMap() => {
        'subject': subject,
        'classLevel': classLevel,
        'titleEn': titleEn,
        'titleHi': titleHi,
        'contentEn': contentEn,
        'contentHi': contentHi,
        'topics': topics,
        'order': order,
      };

  factory Chapter.fromMap(String id, Map<String, dynamic> map) {
    return Chapter(
      id: id,
      subject: map['subject'] as String? ?? 'EVS',
      classLevel: map['classLevel'] as String? ?? '1',
      titleEn: map['titleEn'] as String? ?? '',
      titleHi: map['titleHi'] as String? ?? '',
      contentEn: map['contentEn'] as String? ?? '',
      contentHi: map['contentHi'] as String? ?? '',
      topics: List<String>.from(map['topics'] as List? ?? const []),
      order: map['order'] as int? ?? 1,
    );
  }
}

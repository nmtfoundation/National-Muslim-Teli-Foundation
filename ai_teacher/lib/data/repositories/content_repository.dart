import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

import '../../core/config/app_config.dart';
import '../models/chapter.dart';
import '../models/question.dart';
import '../seed/demo_seed.dart';

class ContentRepository {
  ContentRepository(this._config);

  final AppConfig _config;
  final _uuid = const Uuid();
  final List<Chapter> _chapters = [DemoSeed.plantsAroundUs];
  final List<Question> _questions = List.of(DemoSeed.questions);

  Future<List<Chapter>> fetchChapters() async {
    if (_config.useFirebase) {
      final snap = await FirebaseFirestore.instance
          .collection('chapters')
          .orderBy('order')
          .get();
      if (snap.docs.isEmpty) return List.of(_chapters);
      return snap.docs
          .map((d) => Chapter.fromMap(d.id, d.data()))
          .toList();
    }
    return List.of(_chapters);
  }

  Future<Chapter?> fetchChapter(String id) async {
    final all = await fetchChapters();
    try {
      return all.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<List<Question>> fetchQuestions(String chapterId) async {
    if (_config.useFirebase) {
      final snap = await FirebaseFirestore.instance
          .collection('questions')
          .where('chapterId', isEqualTo: chapterId)
          .get();
      if (snap.docs.isEmpty) {
        return _questions.where((q) => q.chapterId == chapterId).toList()
          ..sort((a, b) => a.order.compareTo(b.order));
      }
      final list =
          snap.docs.map((d) => Question.fromMap(d.id, d.data())).toList();
      list.sort((a, b) => a.order.compareTo(b.order));
      return list;
    }
    return _questions.where((q) => q.chapterId == chapterId).toList()
      ..sort((a, b) => a.order.compareTo(b.order));
  }

  Future<Chapter> addChapter(Chapter chapter) async {
    final withId = Chapter(
      id: chapter.id.isEmpty ? _uuid.v4() : chapter.id,
      subject: chapter.subject,
      classLevel: chapter.classLevel,
      titleEn: chapter.titleEn,
      titleHi: chapter.titleHi,
      contentEn: chapter.contentEn,
      contentHi: chapter.contentHi,
      topics: chapter.topics,
      order: chapter.order,
    );
    if (_config.useFirebase) {
      await FirebaseFirestore.instance
          .collection('chapters')
          .doc(withId.id)
          .set(withId.toMap());
    } else {
      _chapters.add(withId);
    }
    return withId;
  }

  Future<Question> addQuestion(Question question) async {
    final withId = Question(
      id: question.id.isEmpty ? _uuid.v4() : question.id,
      chapterId: question.chapterId,
      type: question.type,
      promptEn: question.promptEn,
      promptHi: question.promptHi,
      expectedAnswerEn: question.expectedAnswerEn,
      expectedAnswerHi: question.expectedAnswerHi,
      explanationEn: question.explanationEn,
      explanationHi: question.explanationHi,
      optionsEn: question.optionsEn,
      optionsHi: question.optionsHi,
      keywords: question.keywords,
      order: question.order,
    );
    if (_config.useFirebase) {
      await FirebaseFirestore.instance
          .collection('questions')
          .doc(withId.id)
          .set(withId.toMap());
    } else {
      _questions.add(withId);
    }
    return withId;
  }
}

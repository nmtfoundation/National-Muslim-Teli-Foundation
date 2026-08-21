# Firestore schema

Collections used by AI Teacher. All timestamps in documents are ISO-8601 strings so the Flutter client stays independent of Firestore `Timestamp` vs string.

## `students/{studentId}`

| Field | Type | Notes |
| --- | --- | --- |
| name | string | Display name |
| email | string | Login email |
| role | string | `student` |
| classLevel | string | `1` |
| childIds | array | unused for students |

## `parents/{parentId}`

| Field | Type | Notes |
| --- | --- | --- |
| name | string | |
| email | string | |
| role | string | `parent` |
| childIds | string[] | Student document IDs |

## `admins/{adminId}`

Used only to authorize chapter/question writes in security rules.

| Field | Type | Notes |
| --- | --- | --- |
| name | string | |
| email | string | |
| role | string | `admin` |

## `chapters/{chapterId}`

| Field | Type | Notes |
| --- | --- | --- |
| subject | string | e.g. `EVS` |
| classLevel | string | `1` |
| titleEn / titleHi | string | Bilingual titles |
| contentEn / contentHi | string | Chapter body read by TTS |
| topics | string[] | Weak-topic tags |
| order | number | Sort order |

Demo document: `evs-class1-plants-around-us`

## `questions/{questionId}`

| Field | Type | Notes |
| --- | --- | --- |
| chapterId | string | FK to chapters |
| type | string | `oral` \| `mcq` \| `trueFalse` |
| promptEn / promptHi | string | |
| optionsEn / optionsHi | string[] | Empty for oral |
| expectedAnswerEn / expectedAnswerHi | string | |
| explanationEn / explanationHi | string | Shown when wrong/partial |
| keywords | string[] | Offline matching fallback |
| order | number | |

## `attempts/{attemptId}`

| Field | Type | Notes |
| --- | --- | --- |
| studentId | string | |
| chapterId | string | |
| startedAt / completedAt | string | ISO dates |
| questionsAttempted | number | |
| correctAnswers | number | Verdict `correct` only |
| timeSpentSeconds | number | Includes chapter listening |
| answers | array | See below |

Answer object:

```
{
  "questionId": "q1",
  "studentAnswer": "पानी और धूप",
  "verdict": "correct" | "partially_correct" | "incorrect",
  "explanationEn": "...",
  "explanationHi": "...",
  "score": 1.0
}
```

## `reports/{reportId}`

Generated after each attempt (and on parent/admin open).

| Field | Type | Notes |
| --- | --- | --- |
| studentId | string | |
| generatedAt | string | |
| scorePercent | number | Average of attempts |
| dailyLearningSeconds | number | Same calendar day |
| completedChapterIds | string[] | Attempts with >= 60% |
| weakChapters | string[] | Latest attempt < 60% |
| trendPercents | number[] | Chronological scores |

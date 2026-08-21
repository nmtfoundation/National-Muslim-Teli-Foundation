/**
 * Seeds Firestore with the Class 1 EVS demo chapter "Plants Around Us".
 *
 * Usage (from ai_teacher/):
 *   export GOOGLE_APPLICATION_CREDENTIALS=./serviceAccount.json
 *   node functions/seed.js
 */
const admin = require('firebase-admin');
const fs = require('fs');
const path = require('path');

if (!admin.apps.length) {
  admin.initializeApp();
}
const db = admin.firestore();

async function main() {
  const chapter = {
    id: 'evs-class1-plants-around-us',
    subject: 'EVS',
    classLevel: '1',
    titleEn: 'Plants Around Us',
    titleHi: 'हमारे आस-पास के पौधे',
    order: 1,
    topics: ['trees', 'herbs', 'shrubs', 'needs of plants', 'uses of plants'],
    contentEn: fs.readFileSync(
      path.join(__dirname, '../assets/seed/plants_around_us.json'),
      'utf8',
    ),
  };

  const parsed = JSON.parse(chapter.contentEn).chapter;
  await db.collection('chapters').doc(parsed.id).set({
    subject: parsed.subject,
    classLevel: parsed.classLevel,
    titleEn: parsed.titleEn,
    titleHi: parsed.titleHi,
    contentEn: parsed.contentEn,
    contentHi: parsed.contentHi,
    topics: parsed.topics,
    order: 1,
  });

  const questions = require('./seed_questions.json');
  const batch = db.batch();
  for (const q of questions) {
    batch.set(db.collection('questions').doc(q.id), q);
  }
  await batch.commit();

  await db.collection('students').doc('student-demo-1').set({
    name: 'Aarav',
    email: 'student@demo.com',
    role: 'student',
    classLevel: '1',
    childIds: [],
  });
  await db.collection('parents').doc('parent-demo-1').set({
    name: 'Meera (Parent)',
    email: 'parent@demo.com',
    role: 'parent',
    childIds: ['student-demo-1'],
  });
  await db.collection('admins').doc('admin-demo-1').set({
    name: 'School Admin',
    email: 'admin@demo.com',
    role: 'admin',
  });

  console.log('Seeded chapters, questions, demo users.');
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});

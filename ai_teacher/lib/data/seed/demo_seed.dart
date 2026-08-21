import '../models/app_user.dart';
import '../models/chapter.dart';
import '../models/question.dart';
import '../../core/constants/enums.dart';

class DemoSeed {
  static const studentId = 'student-demo-1';
  static const parentId = 'parent-demo-1';
  static const adminId = 'admin-demo-1';
  static const chapterId = 'evs-class1-plants-around-us';

  static const AppUser student = AppUser(
    id: studentId,
    name: 'Aarav',
    email: 'student@demo.com',
    role: UserRole.student,
  );

  static const AppUser parent = AppUser(
    id: parentId,
    name: 'Meera (Parent)',
    email: 'parent@demo.com',
    role: UserRole.parent,
    childIds: [studentId],
  );

  static const AppUser admin = AppUser(
    id: adminId,
    name: 'School Admin',
    email: 'admin@demo.com',
    role: UserRole.admin,
  );

  static const Chapter plantsAroundUs = Chapter(
    id: chapterId,
    subject: 'EVS',
    classLevel: '1',
    titleEn: 'Plants Around Us',
    titleHi: 'हमारे आस-पास के पौधे',
    topics: ['trees', 'herbs', 'shrubs', 'needs of plants', 'uses of plants'],
    contentEn:
        'Plants are living things. They grow all around us.\n\n'
        'Some plants are very big. They are called trees. A mango tree and a neem tree are trees. Trees have a strong stem called a trunk.\n\n'
        'Some plants are small and bushy. They are called shrubs. A rose plant and a hibiscus plant are shrubs.\n\n'
        'Some plants are very small and have a soft stem. They are called herbs. Mint, coriander, and grass are herbs.\n\n'
        'Plants need air, water, soil, and sunlight to grow.\n\n'
        'Leaves make food for the plant. Roots hold the plant in the soil and take in water.\n\n'
        'Plants give us food like fruits, vegetables, and grains. They also give us shade, wood, and fresh air.\n\n'
        'We must water plants and not pluck leaves or flowers without a reason. Taking care of plants helps the Earth.',
    contentHi:
        'पौधे जीवित चीजें हैं। वे हमारे आस-पास हर जगह उगते हैं।\n\n'
        'कुछ पौधे बहुत बड़े होते हैं। उन्हें पेड़ कहते हैं। आम का पेड़ और नीम का पेड़ पेड़ हैं। पेड़ों का तना मजबूत होता है।\n\n'
        'कुछ पौधे छोटे और झाड़ीदार होते हैं। उन्हें झाड़ियाँ कहते हैं। गुलाब और गुड़हल झाड़ियाँ हैं।\n\n'
        'कुछ पौधे बहुत छोटे होते हैं और उनका तना नरम होता है। उन्हें छोटे पौधे कहते हैं। पुदीना, धनिया और घास ऐसे पौधे हैं।\n\n'
        'पौधों को बढ़ने के लिए हवा, पानी, मिट्टी और धूप चाहिए।\n\n'
        'पत्तियाँ पौधे के लिए भोजन बनाती हैं। जड़ें पौधे को मिट्टी में पकड़कर रखती हैं और पानी सोखती हैं।\n\n'
        'पौधे हमें फल, सब्ज़ी और अनाज देते हैं। वे हमें छाया, लकड़ी और ताज़ी हवा भी देते हैं।\n\n'
        'हमें पौधों को पानी देना चाहिए। बिना वजह पत्ते या फूल नहीं तोड़ने चाहिए। पौधों की देखभाल पृथ्वी की मदद करती है।',
  );

  static List<Question> get questions => [
        const Question(
          id: 'q1',
          chapterId: chapterId,
          type: QuestionType.oral,
          order: 1,
          promptEn: 'What do plants need to grow?',
          promptHi: 'पौधों को बढ़ने के लिए क्या चाहिए?',
          expectedAnswerEn: 'Air, water, soil and sunlight',
          expectedAnswerHi: 'हवा, पानी, मिट्टी और धूप',
          keywords: ['air', 'water', 'soil', 'sun', 'sunlight', 'हवा', 'पानी', 'मिट्टी', 'धूप'],
          explanationEn: 'Plants need air, water, soil, and sunlight to grow healthy and strong.',
          explanationHi: 'पौधों को स्वस्थ बढ़ने के लिए हवा, पानी, मिट्टी और धूप चाहिए।',
        ),
        const Question(
          id: 'q2',
          chapterId: chapterId,
          type: QuestionType.mcq,
          order: 2,
          promptEn: 'Which part of the plant is under the ground?',
          promptHi: 'पौधे का कौन-सा भाग ज़मीन के नीचे होता है?',
          optionsEn: ['Leaf', 'Root', 'Flower', 'Fruit'],
          optionsHi: ['पत्ती', 'जड़', 'फूल', 'फल'],
          expectedAnswerEn: 'Root',
          expectedAnswerHi: 'जड़',
          keywords: ['root', 'जड़'],
          explanationEn: 'Roots stay under the ground. They hold the plant and drink water.',
          explanationHi: 'जड़ें ज़मीन के नीचे रहती हैं। वे पौधे को पकड़ती हैं और पानी पीती हैं।',
        ),
        const Question(
          id: 'q3',
          chapterId: chapterId,
          type: QuestionType.trueFalse,
          order: 3,
          promptEn: 'Plants need sunlight to grow.',
          promptHi: 'पौधों को बढ़ने के लिए धूप चाहिए।',
          optionsEn: ['True', 'False'],
          optionsHi: ['सही', 'गलत'],
          expectedAnswerEn: 'True',
          expectedAnswerHi: 'सही',
          keywords: ['true', 'yes', 'सही'],
          explanationEn: 'Yes! Sunlight helps leaves make food for the plant.',
          explanationHi: 'हाँ! धूप से पत्तियाँ पौधे के लिए भोजन बनाती हैं।',
        ),
        const Question(
          id: 'q4',
          chapterId: chapterId,
          type: QuestionType.oral,
          order: 4,
          promptEn: 'Name one plant that gives us fruit.',
          promptHi: 'एक ऐसे पौधे का नाम बताओ जिससे हमें फल मिलता है।',
          expectedAnswerEn: 'Mango tree',
          expectedAnswerHi: 'आम का पेड़',
          keywords: ['mango', 'apple', 'banana', 'guava', 'orange', 'आम', 'केला', 'सेब', 'अमरूद'],
          explanationEn: 'A mango tree is a fruit plant. Many trees give us sweet fruits.',
          explanationHi: 'आम का पेड़ फल देता है। कई पेड़ हमें मीठे फल देते हैं।',
        ),
        const Question(
          id: 'q5',
          chapterId: chapterId,
          type: QuestionType.mcq,
          order: 5,
          promptEn: 'Which of these is a tree?',
          promptHi: 'इनमें से कौन पेड़ है?',
          optionsEn: ['Grass', 'Mint', 'Mango', 'Rose'],
          optionsHi: ['घास', 'पुदीना', 'आम', 'गुलाब'],
          expectedAnswerEn: 'Mango',
          expectedAnswerHi: 'आम',
          keywords: ['mango', 'आम'],
          explanationEn: 'A mango plant is a big tree with a strong trunk.',
          explanationHi: 'आम एक बड़ा पेड़ है जिसका तना मजबूत होता है।',
        ),
        const Question(
          id: 'q6',
          chapterId: chapterId,
          type: QuestionType.trueFalse,
          order: 6,
          promptEn: 'All plants are very small.',
          promptHi: 'सभी पौधे बहुत छोटे होते हैं।',
          optionsEn: ['True', 'False'],
          optionsHi: ['सही', 'गलत'],
          expectedAnswerEn: 'False',
          expectedAnswerHi: 'गलत',
          keywords: ['false', 'no', 'गलत'],
          explanationEn: 'No. Some plants are tiny herbs, some are shrubs, and some are tall trees.',
          explanationHi: 'नहीं। कुछ पौधे छोटे होते हैं, कुछ झाड़ियाँ होती हैं, और कुछ ऊँचे पेड़ होते हैं।',
        ),
        const Question(
          id: 'q7',
          chapterId: chapterId,
          type: QuestionType.oral,
          order: 7,
          promptEn: 'Why do we need plants?',
          promptHi: 'हमें पौधों की ज़रूरत क्यों है?',
          expectedAnswerEn: 'They give us food, shade and fresh air',
          expectedAnswerHi: 'वे हमें भोजन, छाया और ताज़ी हवा देते हैं',
          keywords: ['food', 'air', 'shade', 'oxygen', 'fruit', 'भोजन', 'हवा', 'छाया', 'फल', 'ऑक्सीजन'],
          explanationEn: 'Plants give food, shade, wood, and fresh air. They help all living things.',
          explanationHi: 'पौधे भोजन, छाया, लकड़ी और ताज़ी हवा देते हैं। वे सभी जीवों की मदद करते हैं।',
        ),
        const Question(
          id: 'q8',
          chapterId: chapterId,
          type: QuestionType.mcq,
          order: 8,
          promptEn: 'Leaves are usually which colour?',
          promptHi: 'पत्तियाँ आमतौर पर किस रंग की होती हैं?',
          optionsEn: ['Blue', 'Green', 'Purple', 'Black'],
          optionsHi: ['नीला', 'हरा', 'बैंगनी', 'काला'],
          expectedAnswerEn: 'Green',
          expectedAnswerHi: 'हरा',
          keywords: ['green', 'हरा'],
          explanationEn: 'Most leaves are green. Green leaves make food using sunlight.',
          explanationHi: 'अधिकतर पत्तियाँ हरी होती हैं। हरी पत्तियाँ धूप से भोजन बनाती हैं।',
        ),
        const Question(
          id: 'q9',
          chapterId: chapterId,
          type: QuestionType.trueFalse,
          order: 9,
          promptEn: 'A rose plant is a shrub.',
          promptHi: 'गुलाब एक झाड़ी है।',
          optionsEn: ['True', 'False'],
          optionsHi: ['सही', 'गलत'],
          expectedAnswerEn: 'True',
          expectedAnswerHi: 'सही',
          keywords: ['true', 'yes', 'सही'],
          explanationEn: 'Yes. A rose is a small bushy plant called a shrub.',
          explanationHi: 'हाँ। गुलाब एक छोटी झाड़ीदार पौधा है, जिसे झाड़ी कहते हैं।',
        ),
        const Question(
          id: 'q10',
          chapterId: chapterId,
          type: QuestionType.oral,
          order: 10,
          promptEn: 'Name one thing we get from plants.',
          promptHi: 'पौधों से हमें एक चीज़ का नाम बताओ।',
          expectedAnswerEn: 'Fruits, vegetables, wood or fresh air',
          expectedAnswerHi: 'फल, सब्ज़ी, लकड़ी या ताज़ी हवा',
          keywords: [
            'fruit',
            'vegetable',
            'wood',
            'air',
            'grain',
            'food',
            'shade',
            'फल',
            'सब्जी',
            'सब्ज़ी',
            'लकड़ी',
            'हवा',
            'अनाज',
            'भोजन',
            'छाया',
          ],
          explanationEn: 'We get many things from plants: food, wood, shade, and clean air.',
          explanationHi: 'पौधों से हमें बहुत कुछ मिलता है: भोजन, लकड़ी, छाया और स्वच्छ हवा।',
        ),
      ];
}

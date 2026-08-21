const { onRequest } = require('firebase-functions/v2/https');
const { defineSecret } = require('firebase-functions/params');
const admin = require('firebase-admin');
const fetch = require('node-fetch');

admin.initializeApp();

const openaiKey = defineSecret('OPENAI_API_KEY');
const elevenKey = defineSecret('ELEVENLABS_API_KEY');
const elevenVoice = defineSecret('ELEVENLABS_VOICE_ID');

exports.evaluateAnswer = onRequest(
  { secrets: [openaiKey], cors: true },
  async (req, res) => {
    if (req.method !== 'POST') return res.status(405).send('POST only');
    const { question, studentAnswer, hindi } = req.body || {};
    const system = `You are a kind Class 1 teacher. Compare the student's answer with the expected answer.
Be generous with synonyms and Hindi/English mix.
Return ONLY JSON: {"verdict":"correct"|"partially_correct"|"incorrect","score":0.0-1.0,"explanationEn":"...","explanationHi":"..."}`;
    const user = `Question EN: ${question?.promptEn}
Question HI: ${question?.promptHi}
Expected EN: ${question?.expectedAnswerEn}
Expected HI: ${question?.expectedAnswerHi}
Keywords: ${(question?.keywords || []).join(', ')}
Student: ${studentAnswer}
Language: ${hindi ? 'Hindi' : 'English'}`;

    const response = await fetch('https://api.openai.com/v1/chat/completions', {
      method: 'POST',
      headers: {
        Authorization: `Bearer ${openaiKey.value()}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        model: 'gpt-4o-mini',
        temperature: 0.2,
        response_format: { type: 'json_object' },
        messages: [
          { role: 'system', content: system },
          { role: 'user', content: user },
        ],
      }),
    });
    const data = await response.json();
    const content = data.choices?.[0]?.message?.content || '{}';
    res.json(JSON.parse(content));
  },
);

exports.transcribeAudio = onRequest(
  { secrets: [openaiKey], cors: true },
  async (req, res) => {
    if (req.method !== 'POST') return res.status(405).send('POST only');
    const { audioBase64, filename = 'answer.m4a', language = 'hi' } = req.body || {};
    const buffer = Buffer.from(audioBase64, 'base64');
    const form = new FormData();
    form.append('model', 'whisper-1');
    form.append('language', language === 'hi' ? 'hi' : 'en');
    form.append('file', new Blob([buffer]), filename);

    const response = await fetch('https://api.openai.com/v1/audio/transcriptions', {
      method: 'POST',
      headers: { Authorization: `Bearer ${openaiKey.value()}` },
      body: form,
    });
    const data = await response.json();
    res.json({ text: data.text || '' });
  },
);

exports.synthesizeSpeech = onRequest(
  { secrets: [elevenKey, elevenVoice], cors: true },
  async (req, res) => {
    if (req.method !== 'POST') return res.status(405).send('POST only');
    const { text } = req.body || {};
    const voice = elevenVoice.value() || 'JBFqnCBsd6RMkjVDRZzb';
    const response = await fetch(
      `https://api.elevenlabs.io/v1/text-to-speech/${voice}`,
      {
        method: 'POST',
        headers: {
          'xi-api-key': elevenKey.value(),
          'Content-Type': 'application/json',
          Accept: 'audio/mpeg',
        },
        body: JSON.stringify({
          text,
          model_id: 'eleven_multilingual_v2',
          voice_settings: { stability: 0.4, similarity_boost: 0.8 },
        }),
      },
    );
    const buf = Buffer.from(await response.arrayBuffer());
    res.set('Content-Type', 'audio/mpeg');
    res.send(buf);
  },
);

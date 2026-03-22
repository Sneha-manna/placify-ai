class PromptTemplates {
  static String improveBullet(String base) => '''
Improve the following resume bullet points. Make them more concise, ATS-friendly, 
and use strong action verbs. Give me only the improved bullet points.

Original:
$base
''';

  static String generatePitch(String profile) => '''
Based on the following profile, generate a 60-second "Tell me about yourself" 
elevator pitch for a job interview. Provide an English version and a Hinglish version.
Format the output STRICTLY as valid JSON without markdown tags:
{
  "english": "...",
  "hinglish": "..."
}

Profile:
$profile
''';

  static String evaluateAts(String resume, String jd) => '''
Compare the following resume with the job description. Return an ATS match score 
out of 100, missing keywords, and 3 key areas of improvement.
Format STRICTLY as valid JSON without markdown tags:
{
  "score": 85,
  "missingKeywords": ["Docker", "Kubernetes"],
  "improvements": ["Highlight cloud experience", "Add metrics to projects"]
}

Resume:
$resume

Job Description:
$jd
''';
}

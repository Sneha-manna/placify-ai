import 'package:google_generative_ai/google_generative_ai.dart';
import 'prompt_templates.dart';

class GeminiService {
  final GenerativeModel _model;

  GeminiService(String apiKey)
      : _model = GenerativeModel(
          model: 'gemini-1.5-flash',
          apiKey: apiKey,
        );

  Future<String> improveResumeBullet(String bulletPoints) async {
    final prompt = PromptTemplates.improveBullet(bulletPoints);
    final response = await _model.generateContent([Content.text(prompt)]);
    return response.text ?? 'Failed to generate improvements.';
  }

  Future<String> generateElevatorPitch(String profileData) async {
    final prompt = PromptTemplates.generatePitch(profileData);
    final response = await _model.generateContent([Content.text(prompt)]);
    return response.text ?? '{}';
  }
  
  Future<String> evaluateAtsScore(String resumeText, String jobDescription) async {
    final prompt = PromptTemplates.evaluateAts(resumeText, jobDescription);
    final response = await _model.generateContent([Content.text(prompt)]);
    return response.text ?? '{}';
  }
}

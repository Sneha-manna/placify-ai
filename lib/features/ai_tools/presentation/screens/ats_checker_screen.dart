import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/service_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../services/ai/ai_parser.dart';

class AtsCheckerScreen extends ConsumerStatefulWidget {
  const AtsCheckerScreen({super.key});

  @override
  ConsumerState<AtsCheckerScreen> createState() => _AtsCheckerScreenState();
}

class _AtsCheckerScreenState extends ConsumerState<AtsCheckerScreen> {
  final _resumeController = TextEditingController();
  final _jdController = TextEditingController();
  
  bool _isLoading = false;
  Map<String, dynamic>? _result;

  Future<void> _checkAts() async {
    if (_resumeController.text.trim().isEmpty || _jdController.text.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
      _result = null;
    });

    try {
      final gemini = ref.read(geminiServiceProvider);
      final responseText = await gemini.evaluateAtsScore(_resumeController.text, _jdController.text);
      final jsonResponse = AiParser.parseJsonResponse(responseText);
      
      setState(() => _result = jsonResponse);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ATS Checker')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _resumeController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Paste your Resume / Skills',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _jdController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Paste Job Description',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isLoading ? null : _checkAts,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _isLoading 
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : const Text('Calculate ATS Score ✨', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            if (_result != null) ...[
              const SizedBox(height: 32),
              _buildResultCard(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard() {
    if (_result!.containsKey('error')) {
      return Text('Failed to evaluate. ${_result!['error']}');
    }

    final score = _result?['score'] ?? 0;
    final missing = (_result?['missingKeywords'] as List<dynamic>?)?.cast<String>() ?? [];
    
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                '$score%',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: score > 75 ? AppColors.success : (score > 50 ? AppColors.warning : Colors.red),
                ),
              ),
            ),
            const Center(child: Text('ATS Match Score')),
            const SizedBox(height: 24),
            const Text('Missing Keywords', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: missing.map((w) => Chip(
                label: Text(w, style: const TextStyle(fontSize: 12)),
                backgroundColor: AppColors.warning.withOpacity(0.1),
              )).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

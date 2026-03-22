import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/service_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../services/ai/ai_parser.dart';

class PitchGeneratorScreen extends ConsumerStatefulWidget {
  const PitchGeneratorScreen({super.key});

  @override
  ConsumerState<PitchGeneratorScreen> createState() => _PitchGeneratorScreenState();
}

class _PitchGeneratorScreenState extends ConsumerState<PitchGeneratorScreen> {
  final _profileController = TextEditingController();
  bool _isLoading = false;
  Map<String, dynamic>? _result;

  Future<void> _generate() async {
    if (_profileController.text.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
      _result = null;
    });

    try {
      final gemini = ref.read(geminiServiceProvider);
      final rawResponse = await gemini.generateElevatorPitch(_profileController.text);
      final parsed = AiParser.parseJsonResponse(rawResponse);
      setState(() => _result = parsed);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pitch Generator')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
             TextField(
              controller: _profileController,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: 'Paste your Skills, Roles and Experience',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isLoading ? null : _generate,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _isLoading 
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : const Text('Generate 60-second Pitch ✨', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            if (_result != null && !_result!.containsKey('error')) ...[
              const SizedBox(height: 32),
              _buildPitchCard('English Version', _result!['english']),
              const SizedBox(height: 16),
              _buildPitchCard('Hinglish Version', _result!['hinglish']),
            ],
            if (_result != null && _result!.containsKey('error'))
              Padding(
                padding: const EdgeInsets.only(top: 24.0),
                child: Text('Error: ${_result!['error']}', style: const TextStyle(color: Colors.red)),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPitchCard(String title, dynamic content) {
    final text = content?.toString() ?? 'N/A';
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(fontSize: 16, height: 1.5)),
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              icon: const Icon(Icons.copy, size: 20),
              onPressed: () {
                Clipboard.setData(ClipboardData(text: text));
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Copied!')));
              },
            ),
          )
        ],
      ),
    );
  }
}

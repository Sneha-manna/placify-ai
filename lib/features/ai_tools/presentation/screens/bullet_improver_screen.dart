import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/service_providers.dart';
import '../../../../core/theme/app_colors.dart';

class BulletImproverScreen extends ConsumerStatefulWidget {
  const BulletImproverScreen({super.key});

  @override
  ConsumerState<BulletImproverScreen> createState() => _BulletImproverScreenState();
}

class _BulletImproverScreenState extends ConsumerState<BulletImproverScreen> {
  final _inputController = TextEditingController();
  bool _isLoading = false;
  String? _result;

  Future<void> _improve() async {
    if (_inputController.text.trim().isEmpty) return;
    
    setState(() {
      _isLoading = true;
      _result = null;
    });

    try {
      final gemini = ref.read(geminiServiceProvider);
      final improved = await gemini.improveResumeBullet(_inputController.text.trim());
      setState(() => _result = improved);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Improve Bullet')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('Original Bullet Point', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              controller: _inputController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'e.g., I made the app faster by fixing code.',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isLoading ? null : _improve,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.warning,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: _isLoading 
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : const Text('Improve with AI ✨', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            if (_result != null) ...[
              const SizedBox(height: 32),
              const Text('Improved Suggestion', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.success.withOpacity(0.1),
                  border: Border.all(color: AppColors.success),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(_result!),
              ),
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: _result!));
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Copied to clipboard!')));
                },
                icon: const Icon(Icons.copy),
                label: const Text('Copy to Clipboard'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

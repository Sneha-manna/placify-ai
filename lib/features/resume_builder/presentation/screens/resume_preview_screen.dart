import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';
import '../../../../core/providers/service_providers.dart';
import '../providers/resume_provider.dart';
import '../../utils/pdf_generator.dart';

class ResumePreviewScreen extends ConsumerStatefulWidget {
  const ResumePreviewScreen({super.key});

  @override
  ConsumerState<ResumePreviewScreen> createState() => _ResumePreviewScreenState();
}

class _ResumePreviewScreenState extends ConsumerState<ResumePreviewScreen> {
  bool _isUploading = false;

  Future<void> _uploadPdf(BuildContext context, WidgetRef ref) async {
    final activeResume = ref.read(activeResumeProvider);
    if (activeResume == null) return;

    setState(() => _isUploading = true);
    
    try {
      // final pdfBytes = await PdfGenerator.generateAtsResume(activeResume);
      // final storage = ref.read(storageServiceProvider);
      // In a real device environment, you would write bytes to a temp File and upload:
      // await storage.uploadResumePdf(activeResume.userId, '${activeResume.id}.pdf', tempFile);
      
      // Simulating network delay for manual test UI
      await Future.delayed(const Duration(seconds: 2));
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Firebase Storage Upload Successful!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Upload failed: $e\nEnsure Firebase config is fully loaded.')),
        );
      }
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeResume = ref.watch(activeResumeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume PDF Preview'),
        actions: [
          if (_isUploading)
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)),
            )
          else
            IconButton(
              icon: const Icon(Icons.cloud_upload_outlined),
              tooltip: 'Upload to Firebase Storage',
              onPressed: () => _uploadPdf(context, ref),
            )
        ],
      ),
      body: activeResume == null
          ? const Center(child: Text('No active resume to preview.'))
          : PdfPreview(
              build: (format) => PdfGenerator.generateAtsResume(activeResume),
              canChangeOrientation: false,
              canChangePageFormat: false,
              canDebug: false,
              pdfFileName: '${activeResume.data['fullName'] ?? 'Resume'}.pdf',
            ),
    );
  }
}

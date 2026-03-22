import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../domain/models/resume_model.dart';

class PdfGenerator {
  static Future<Uint8List> generateAtsResume(ResumeModel resume) async {
    final pdf = pw.Document();
    
    final data = resume.data;
    final fullName = data['fullName'] ?? 'John Doe';
    final email = data['email'] ?? 'email@example.com';
    final phone = data['phone'] ?? '+91 XXXXXXXXXX';
    final linkedin = data['linkedin'] ?? '';
    
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // HEADER
              pw.Center(
                child: pw.Text(
                  fullName.toString().toUpperCase(),
                  style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
                ),
              ),
              pw.SizedBox(height: 4),
              pw.Center(
                child: pw.Text(
                  [email, phone, linkedin].where((e) => e.toString().isNotEmpty).join('  |  '),
                  style: const pw.TextStyle(fontSize: 10),
                ),
              ),
              pw.SizedBox(height: 16),
              pw.Divider(),

              // EDUCATION
              if (data['degree'] != null || data['university'] != null) ...[
                pw.SizedBox(height: 8),
                pw.Text('EDUCATION', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 4),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(data['degree']?.toString() ?? '', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                    pw.Text(data['gradYear']?.toString() ?? ''),
                  ],
                ),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(data['university']?.toString() ?? ''),
                    pw.Text('CGPA: ${data['cgpa'] ?? ''}'),
                  ],
                ),
              ],

              // SKILLS
              if (data['skills'] != null) ...[
                pw.SizedBox(height: 16),
                pw.Text('SKILLS', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 4),
                pw.Text(data['skills'].toString()),
              ],

              // PROJECTS
              if (data['projectTitle'] != null) ...[
                pw.SizedBox(height: 16),
                pw.Text('PROJECTS', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 4),
                pw.Text(data['projectTitle']?.toString() ?? '', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 2),
                pw.Text(data['projectDesc']?.toString() ?? ''),
              ],

               // EXPERIENCE
              if (data['expRole'] != null) ...[
                pw.SizedBox(height: 16),
                pw.Text('EXPERIENCE', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
                pw.SizedBox(height: 4),
                pw.Text(data['expRole']?.toString() ?? '', style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                pw.Text(data['expCompany']?.toString() ?? ''),
                pw.SizedBox(height: 2),
                pw.Text(data['expDesc']?.toString() ?? ''),
              ],
              
              // ACHIEVEMENTS / CERTIFICATIONS
              if (data['certifications'] != null || data['achievements'] != null) ...[
                 pw.SizedBox(height: 16),
                 pw.Text('ACHIEVEMENTS & CERTIFICATIONS', style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold)),
                 if (data['certifications'] != null) pw.Text('• ${data['certifications']}'),
                 if (data['achievements'] != null) pw.Text('• ${data['achievements']}'),
              ],
            ],
          );
        },
      ),
    );

    return pdf.save();
  }
}

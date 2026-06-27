import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:resume_ai/shared/models/resume_model.dart';
import 'package:resume_ai/shared/models/resume_style.dart';

final pdfServiceProvider = Provider<PdfService>((_) => PdfService());

class PdfService {
  Future<Uint8List> generateResumePdf(ResumeModel resume) async {
    final pdf = pw.Document();
    final pageFormat = resume.style.pageSize == 'Letter'
        ? PdfPageFormat.letter
        : PdfPageFormat.a4;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: pageFormat,
        margin: pw.EdgeInsets.only(
          top: resume.style.marginTop,
          bottom: resume.style.marginBottom,
          left: resume.style.marginLeft,
          right: resume.style.marginRight,
        ),
        build: (context) => _buildPages(resume),
      ),
    );

    return pdf.save();
  }

  List<pw.Widget> _buildPages(ResumeModel resume) {
    final primary = PdfColor.fromHex(resume.style.primaryColor);
    final widgets = <pw.Widget>[];

    for (final section in resume.style.sectionOrder) {
      switch (section) {
        case ResumeSectionType.personalInfo:
          widgets.add(_buildHeader(resume, primary));
        case ResumeSectionType.summary:
          if (resume.summary.isNotEmpty) {
            widgets.add(_sectionTitle('Professional Summary', primary));
            widgets.add(pw.Text(resume.summary));
            widgets.add(pw.SizedBox(height: 12));
          }
        case ResumeSectionType.workExperience:
          if (resume.workExperience.isNotEmpty) {
            widgets.add(_sectionTitle('Work Experience', primary));
            for (final exp in resume.workExperience) {
              widgets.add(
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      '${exp.position} — ${exp.company}',
                      style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Text('${exp.startDate} - ${exp.isCurrent ? 'Present' : exp.endDate}'),
                    ...exp.bulletPoints.map(
                      (b) => pw.Bullet(text: b),
                    ),
                    pw.SizedBox(height: 8),
                  ],
                ),
              );
            }
          }
        case ResumeSectionType.education:
          if (resume.education.isNotEmpty) {
            widgets.add(_sectionTitle('Education', primary));
            for (final edu in resume.education) {
              widgets.add(
                pw.Text(
                  '${edu.degree} in ${edu.fieldOfStudy}, ${edu.institution} (${edu.startDate} - ${edu.endDate})',
                ),
              );
            }
            widgets.add(pw.SizedBox(height: 12));
          }
        case ResumeSectionType.projects:
          if (resume.projects.isNotEmpty) {
            widgets.add(_sectionTitle('Projects', primary));
            for (final project in resume.projects) {
              widgets.add(pw.Text(project.name, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)));
              widgets.add(pw.Text(project.description));
              if (project.technologies.isNotEmpty) {
                widgets.add(pw.Text('Tech: ${project.technologies.join(', ')}'));
              }
              widgets.add(pw.SizedBox(height: 8));
            }
          }
        case ResumeSectionType.skills:
          if (resume.skills.isNotEmpty) {
            widgets.add(_sectionTitle('Skills', primary));
            widgets.add(pw.Text(resume.skills.map((s) => s.name).join(' • ')));
            widgets.add(pw.SizedBox(height: 12));
          }
        case ResumeSectionType.languages:
          if (resume.languages.isNotEmpty) {
            widgets.add(_sectionTitle('Languages', primary));
            widgets.add(
              pw.Text(
                resume.languages.map((l) => '${l.name} (${l.proficiency})').join(' • '),
              ),
            );
            widgets.add(pw.SizedBox(height: 12));
          }
        case ResumeSectionType.certificates:
          if (resume.certificates.isNotEmpty) {
            widgets.add(_sectionTitle('Certificates', primary));
            for (final cert in resume.certificates) {
              widgets.add(pw.Text('${cert.name} — ${cert.issuer} (${cert.date})'));
            }
            widgets.add(pw.SizedBox(height: 12));
          }
        case ResumeSectionType.achievements:
          if (resume.achievements.isNotEmpty) {
            widgets.add(_sectionTitle('Achievements', primary));
            for (final achievement in resume.achievements) {
              widgets.add(pw.Bullet(text: '${achievement.title}: ${achievement.description}'));
            }
            widgets.add(pw.SizedBox(height: 12));
          }
        case ResumeSectionType.volunteer:
        case ResumeSectionType.references:
        case ResumeSectionType.custom:
          break;
      }
    }

    return widgets;
  }

  pw.Widget _buildHeader(ResumeModel resume, PdfColor primary) {
    final info = resume.personalInfo;
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          info.fullName,
          style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold, color: primary),
        ),
        if (info.jobTitle.isNotEmpty) pw.Text(info.jobTitle),
        pw.Text('${info.email} • ${info.phone}'),
        if (info.linkedIn.isNotEmpty) pw.Text(info.linkedIn),
        pw.SizedBox(height: 16),
      ],
    );
  }

  pw.Widget _sectionTitle(String title, PdfColor color) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title.toUpperCase(),
          style: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: color),
        ),
        pw.Divider(color: color),
        pw.SizedBox(height: 6),
      ],
    );
  }

  Future<void> sharePdf(Uint8List bytes, String fileName) async {
    await Printing.sharePdf(bytes: bytes, filename: fileName);
  }

  Future<void> previewPdf(Uint8List bytes, String fileName) async {
    await Printing.layoutPdf(onLayout: (_) async => bytes, name: fileName);
  }
}

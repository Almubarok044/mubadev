import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/resume_data.dart';

class PdfResumeGenerator {
  /// Generates a high-quality, ATS-friendly A4 PDF document for the given language.
  static Future<Uint8List> generateResumePdf({required bool isEnglish}) async {
    final pdf = pw.Document(
      title: isEnglish
          ? 'Resume - Mohamad Almubarok'
          : 'CV - Mohamad Almubarok',
      author: 'Mohamad Almubarok',
    );

    final data = ResumeData.get(isEnglish: isEnglish);

    final primaryColor = PdfColor.fromHex('#0284C7'); // Deep sky blue
    final darkHeader = PdfColor.fromHex('#0F172A'); // Slate 900
    final textDark = PdfColor.fromHex('#1E293B'); // Slate 800
    final textMuted = PdfColor.fromHex('#475569'); // Slate 600
    final dividerColor = PdfColor.fromHex('#E2E8F0'); // Slate 200

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.symmetric(horizontal: 32, vertical: 28),
        build: (pw.Context context) {
          return [
            // ========================================================
            // HEADER
            // ========================================================
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  data.fullName,
                  style: pw.TextStyle(
                    fontSize: 22,
                    fontWeight: pw.FontWeight.bold,
                    color: darkHeader,
                    letterSpacing: 0.5,
                  ),
                ),
                pw.SizedBox(height: 3),
                pw.Text(
                  data.title,
                  style: pw.TextStyle(
                    fontSize: 12,
                    fontWeight: pw.FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                pw.SizedBox(height: 6),
                // Contact info line 1
                pw.Row(
                  children: [
                    pw.Text(
                      data.location,
                      style: pw.TextStyle(fontSize: 8.5, color: textMuted),
                    ),
                    pw.Text(
                      '  •  ',
                      style: pw.TextStyle(fontSize: 8.5, color: primaryColor),
                    ),
                    pw.Text(
                      data.phone,
                      style: pw.TextStyle(fontSize: 8.5, color: textMuted),
                    ),
                    pw.Text(
                      '  •  ',
                      style: pw.TextStyle(fontSize: 8.5, color: primaryColor),
                    ),
                    pw.UrlLink(
                      destination: 'mailto:${data.email}',
                      child: pw.Text(
                        data.email,
                        style: pw.TextStyle(
                          fontSize: 8.5,
                          color: primaryColor,
                          decoration: pw.TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
                pw.SizedBox(height: 3),
                // Contact info line 2 (Links)
                pw.Row(
                  children: [
                    pw.UrlLink(
                      destination: data.linkedinUrl,
                      child: pw.Text(
                        data.linkedin,
                        style: pw.TextStyle(
                          fontSize: 8.5,
                          color: primaryColor,
                          decoration: pw.TextDecoration.underline,
                        ),
                      ),
                    ),
                    pw.Text(
                      '  •  ',
                      style: pw.TextStyle(fontSize: 8.5, color: primaryColor),
                    ),
                    pw.UrlLink(
                      destination: data.githubUrl,
                      child: pw.Text(
                        data.github,
                        style: pw.TextStyle(
                          fontSize: 8.5,
                          color: primaryColor,
                          decoration: pw.TextDecoration.underline,
                        ),
                      ),
                    ),
                    pw.Text(
                      '  •  ',
                      style: pw.TextStyle(fontSize: 8.5, color: primaryColor),
                    ),
                    pw.UrlLink(
                      destination: data.portfolioUrl,
                      child: pw.Text(
                        data.portfolio,
                        style: pw.TextStyle(
                          fontSize: 8.5,
                          color: primaryColor,
                          decoration: pw.TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            pw.SizedBox(height: 10),
            pw.Divider(color: dividerColor, thickness: 1),
            pw.SizedBox(height: 8),

            // ========================================================
            // SECTION: SUMMARY
            // ========================================================
            _buildSectionHeader(
              title: isEnglish
                  ? 'PROFESSIONAL SUMMARY'
                  : 'RINGKASAN PROFESIONAL',
              primaryColor: primaryColor,
              darkHeader: darkHeader,
            ),
            pw.SizedBox(height: 5),
            pw.Text(
              data.summary,
              style: pw.TextStyle(
                fontSize: 9,
                lineSpacing: 1.35,
                color: textDark,
              ),
              textAlign: pw.TextAlign.justify,
            ),
            pw.SizedBox(height: 12),

            // ========================================================
            // SECTION: WORK EXPERIENCE
            // ========================================================
            _buildSectionHeader(
              title: isEnglish ? 'WORK EXPERIENCE' : 'PENGALAMAN KERJA',
              primaryColor: primaryColor,
              darkHeader: darkHeader,
            ),
            pw.SizedBox(height: 6),

            ...data.experiences.map((exp) {
              return pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 9),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          exp.role,
                          style: pw.TextStyle(
                            fontSize: 10,
                            fontWeight: pw.FontWeight.bold,
                            color: darkHeader,
                          ),
                        ),
                        pw.Text(
                          exp.period,
                          style: pw.TextStyle(
                            fontSize: 8.5,
                            fontWeight: pw.FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 2),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          exp.company,
                          style: pw.TextStyle(
                            fontSize: 8.5,
                            fontStyle: pw.FontStyle.italic,
                            color: textMuted,
                          ),
                        ),
                        pw.Text(
                          exp.location,
                          style: pw.TextStyle(
                            fontSize: 8,
                            color: textMuted,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 4),
                    ...exp.highlights.map(
                      (highlight) => pw.Padding(
                        padding: const pw.EdgeInsets.only(bottom: 2, left: 6),
                        child: pw.Row(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              '•  ',
                              style: pw.TextStyle(
                                fontSize: 9,
                                color: primaryColor,
                              ),
                            ),
                            pw.Expanded(
                              child: pw.Text(
                                highlight,
                                style: pw.TextStyle(
                                  fontSize: 8.5,
                                  lineSpacing: 1.25,
                                  color: textDark,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    pw.SizedBox(height: 2),
                    pw.Padding(
                      padding: const pw.EdgeInsets.only(left: 6),
                      child: pw.RichText(
                        text: pw.TextSpan(
                          children: [
                            pw.TextSpan(
                              text: 'Technologies: ',
                              style: pw.TextStyle(
                                fontSize: 7.8,
                                fontWeight: pw.FontWeight.bold,
                                color: textMuted,
                              ),
                            ),
                            pw.TextSpan(
                              text: exp.technologies.join(', '),
                              style: pw.TextStyle(
                                fontSize: 7.8,
                                color: primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),

            pw.SizedBox(height: 6),

            // ========================================================
            // SECTION: EDUCATION
            // ========================================================
            _buildSectionHeader(
              title: isEnglish ? 'EDUCATION' : 'PENDIDIKAN',
              primaryColor: primaryColor,
              darkHeader: darkHeader,
            ),
            pw.SizedBox(height: 6),
            ...data.educations.map((edu) {
              return pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        edu.institution,
                        style: pw.TextStyle(
                          fontSize: 10,
                          fontWeight: pw.FontWeight.bold,
                          color: darkHeader,
                        ),
                      ),
                      pw.Text(
                        edu.period,
                        style: pw.TextStyle(
                          fontSize: 8.5,
                          fontWeight: pw.FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                    ],
                  ),
                  pw.SizedBox(height: 2),
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        edu.degree,
                        style: pw.TextStyle(
                          fontSize: 8.5,
                          fontStyle: pw.FontStyle.italic,
                          color: textDark,
                        ),
                      ),
                      pw.Text(
                        edu.location,
                        style: pw.TextStyle(fontSize: 8, color: textMuted),
                      ),
                    ],
                  ),
                  pw.SizedBox(height: 3),
                  pw.Text(
                    edu.description,
                    style: pw.TextStyle(
                      fontSize: 8,
                      lineSpacing: 1.25,
                      color: textMuted,
                    ),
                  ),
                ],
              );
            }),

            pw.SizedBox(height: 10),

            // ========================================================
            // SECTION: KEY PROJECTS
            // ========================================================
            _buildSectionHeader(
              title: isEnglish ? 'KEY PROJECTS' : 'PROYEK TERPILIH',
              primaryColor: primaryColor,
              darkHeader: darkHeader,
            ),
            pw.SizedBox(height: 6),
            ...data.projects.map((proj) {
              return pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 5),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          proj.title,
                          style: pw.TextStyle(
                            fontSize: 9.5,
                            fontWeight: pw.FontWeight.bold,
                            color: darkHeader,
                          ),
                        ),
                        if (proj.url != null)
                          pw.UrlLink(
                            destination: proj.url!,
                            child: pw.Text(
                              isEnglish ? 'View Project ↗' : 'Lihat Proyek ↗',
                              style: pw.TextStyle(
                                fontSize: 7.5,
                                color: primaryColor,
                                decoration: pw.TextDecoration.underline,
                              ),
                            ),
                          ),
                      ],
                    ),
                    pw.SizedBox(height: 2),
                    pw.Text(
                      proj.description,
                      style: pw.TextStyle(
                        fontSize: 8.5,
                        color: textDark,
                        lineSpacing: 1.2,
                      ),
                    ),
                    pw.SizedBox(height: 2),
                    pw.Text(
                      'Stack: ${proj.tech.join(" • ")}',
                      style: pw.TextStyle(
                        fontSize: 7.8,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ),
              );
            }),

            pw.SizedBox(height: 10),

            // ========================================================
            // SECTION: TECHNICAL SKILLS
            // ========================================================
            _buildSectionHeader(
              title: isEnglish ? 'TECHNICAL SKILLS' : 'KEAHLIAN TEKNIS',
              primaryColor: primaryColor,
              darkHeader: darkHeader,
            ),
            pw.SizedBox(height: 5),
            ...data.skills.entries.map((entry) {
              return pw.Padding(
                padding: const pw.EdgeInsets.only(bottom: 2.5),
                child: pw.Row(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.SizedBox(
                      width: 110,
                      child: pw.Text(
                        '${entry.key}:',
                        style: pw.TextStyle(
                          fontSize: 8.5,
                          fontWeight: pw.FontWeight.bold,
                          color: darkHeader,
                        ),
                      ),
                    ),
                    pw.Expanded(
                      child: pw.Text(
                        entry.value.join(', '),
                        style: pw.TextStyle(
                          fontSize: 8.5,
                          color: textDark,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),

            pw.SizedBox(height: 8),

            // ========================================================
            // SECTION: LANGUAGES
            // ========================================================
            _buildSectionHeader(
              title: isEnglish ? 'LANGUAGES' : 'BAHASA',
              primaryColor: primaryColor,
              darkHeader: darkHeader,
            ),
            pw.SizedBox(height: 4),
            pw.Row(
              children: data.languages.map((lang) {
                return pw.Padding(
                  padding: const pw.EdgeInsets.only(right: 20),
                  child: pw.RichText(
                    text: pw.TextSpan(
                      children: [
                        pw.TextSpan(
                          text: '${lang['name']}: ',
                          style: pw.TextStyle(
                            fontSize: 8.5,
                            fontWeight: pw.FontWeight.bold,
                            color: darkHeader,
                          ),
                        ),
                        pw.TextSpan(
                          text: lang['level'] ?? '',
                          style: pw.TextStyle(
                            fontSize: 8.5,
                            color: textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ];
        },
      ),
    );

    return pdf.save();
  }

  static pw.Widget _buildSectionHeader({
    required String title,
    required PdfColor primaryColor,
    required PdfColor darkHeader,
  }) {
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          title,
          style: pw.TextStyle(
            fontSize: 10,
            fontWeight: pw.FontWeight.bold,
            color: darkHeader,
            letterSpacing: 0.8,
          ),
        ),
        pw.SizedBox(height: 2),
        pw.Container(
          height: 1.5,
          width: 38,
          color: primaryColor,
        ),
      ],
    );
  }

  /// Directly triggers PDF download / file save on Web & Mobile devices.
  static Future<void> downloadResume({required bool isEnglish}) async {
    final bytes = await generateResumePdf(isEnglish: isEnglish);
    final filename = isEnglish
        ? 'Resume_Mohamad_Almubarok_EN.pdf'
        : 'CV_Mohamad_Almubarok_ID.pdf';

    await Printing.sharePdf(
      bytes: bytes,
      filename: filename,
    );
  }

  /// Opens native print and save preview modal dialog.
  static Future<void> previewResume({required bool isEnglish}) async {
    final filename = isEnglish
        ? 'Resume_Mohamad_Almubarok_EN'
        : 'CV_Mohamad_Almubarok_ID';

    await Printing.layoutPdf(
      name: filename,
      onLayout: (PdfPageFormat format) async =>
          generateResumePdf(isEnglish: isEnglish),
    );
  }
}

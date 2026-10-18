import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/page_layout.dart';
import '../../../core/widgets/interactive_cursor.dart';
import '../models/resume_data.dart';
import '../services/pdf_resume_generator.dart';

class ResumeScreen extends StatefulWidget {
  const ResumeScreen({super.key});

  @override
  State<ResumeScreen> createState() => _ResumeScreenState();
}

class _ResumeScreenState extends State<ResumeScreen> {
  bool? _overrideEnglish;
  bool _isDownloading = false;

  bool get _isEnglish {
    if (_overrideEnglish != null) return _overrideEnglish!;
    return context.locale.languageCode == 'en';
  }

  Future<void> _handleDownload({required bool isEnglish}) async {
    if (_isDownloading) return;
    setState(() => _isDownloading = true);

    try {
      await PdfResumeGenerator.downloadResume(isEnglish: isEnglish);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal mengunduh PDF: $e'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isDownloading = false);
      }
    }
  }

  Future<void> _handlePreview() async {
    try {
      await PdfResumeGenerator.previewResume(isEnglish: _isEnglish);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal membuka pratinjau: $e'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  void _copyToClipboard(String text, String message) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final data = ResumeData.get(isEnglish: _isEnglish);

    return PageLayout(
      activeMenu: 'Resume',
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 36),

                // ========================================================
                // HERO ACTION HEADER
                // ========================================================
                _buildHeroHeader(context, isDark),

                const SizedBox(height: 28),

                // ========================================================
                // ACTION TOOLBAR (DOWNLOADS & LANGUAGE TOGGLE)
                // ========================================================
                _buildActionToolbar(context, isDark),

                const SizedBox(height: 32),

                // ========================================================
                // EXECUTIVE RESUME CANVAS (ATS PREVIEW)
                // ========================================================
                _buildResumeCanvas(context, data, isDark),

                const SizedBox(height: 48),

                // ========================================================
                // BOTTOM ACTION SHORTCUT FOR HR
                // ========================================================
                _buildBottomHrBanner(context, isDark),

                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // HERO HEADER
  // ============================================================

  Widget _buildHeroHeader(BuildContext context, bool isDark) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.25),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.verified_user_rounded,
                size: 15,
                color: AppColors.primary,
              ),
              const SizedBox(width: 8),
              Text(
                tr('resume_badge_ats'),
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          tr('resume_page_title'),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w900,
            color: AppColors.textMain(context),
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Text(
            tr('resume_page_desc'),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              height: 1.6,
              color: AppColors.textSecondary(context),
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // ACTION TOOLBAR
  // ============================================================

  Widget _buildActionToolbar(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider(context)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.05),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          // DOWNLOAD BUTTONS (ID & EN)
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              // Download ID Button
              CursorHideRegion(
                child: ElevatedButton.icon(
                  onPressed: _isDownloading
                      ? null
                      : () => _handleDownload(isEnglish: false),
                  icon: const Icon(Icons.file_download_outlined, size: 18),
                  label: Text(
                    tr('resume_btn_download_id'),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              // Download EN Button
              CursorHideRegion(
                child: OutlinedButton.icon(
                  onPressed: _isDownloading
                      ? null
                      : () => _handleDownload(isEnglish: true),
                  icon: const Icon(Icons.file_download_outlined, size: 18),
                  label: Text(
                    tr('resume_btn_download_en'),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary, width: 1.2),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              // Print / Preview Button
              CursorHideRegion(
                child: IconButton(
                  onPressed: _handlePreview,
                  tooltip: tr('resume_btn_preview'),
                  icon: Icon(
                    Icons.print_outlined,
                    color: AppColors.textSecondary(context),
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.black.withValues(alpha: 0.04),
                    padding: const EdgeInsets.all(12),
                  ),
                ),
              ),
            ],
          ),

          // PREVIEW LANGUAGE SWITCHER
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                tr('resume_view_lang'),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary(context),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.divider(context)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildLangTab(
                      label: '🇮🇩 ID',
                      isSelected: !_isEnglish,
                      onTap: () => setState(() => _overrideEnglish = false),
                    ),
                    _buildLangTab(
                      label: '🇬🇧 EN',
                      isSelected: _isEnglish,
                      onTap: () => setState(() => _overrideEnglish = true),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLangTab({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return CursorHideRegion(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? Colors.white : AppColors.textSecondary(context),
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // EXECUTIVE RESUME CANVAS
  // ============================================================

  Widget _buildResumeCanvas(
    BuildContext context,
    ResumeData data,
    bool isDark,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(36),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.divider(context), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.08),
            blurRadius: 28,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --------------------------------------------------------
          // 1. CANDIDATE HEADER
          // --------------------------------------------------------
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.fullName,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: AppColors.textMain(context),
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      data.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.green.withValues(alpha: 0.35),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.circle,
                      size: 8,
                      color: Colors.green,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'Ready to Work',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // CONTACT PILLS WRAP
          Wrap(
            spacing: 14,
            runSpacing: 10,
            children: [
              _buildContactPill(
                icon: const Icon(
                  Icons.location_on_outlined,
                  size: 13,
                  color: AppColors.primary,
                ),
                label: data.location,
              ),
              _buildContactPill(
                icon: const Icon(
                  Icons.phone_outlined,
                  size: 13,
                  color: AppColors.primary,
                ),
                label: data.phone,
                onTap: () => _openUrl('https://wa.me/6283818908892'),
              ),
              _buildContactPill(
                icon: const Icon(
                  Icons.email_outlined,
                  size: 13,
                  color: AppColors.primary,
                ),
                label: data.email,
                onTap: () => _copyToClipboard(
                  data.email,
                  tr('resume_copied_toast'),
                ),
              ),
              _buildContactPill(
                icon: const FaIcon(
                  FontAwesomeIcons.linkedin,
                  size: 12,
                  color: AppColors.primary,
                ),
                label: 'LinkedIn',
                onTap: () => _openUrl(data.linkedinUrl),
              ),
              _buildContactPill(
                icon: const FaIcon(
                  FontAwesomeIcons.github,
                  size: 12,
                  color: AppColors.primary,
                ),
                label: 'GitHub',
                onTap: () => _openUrl(data.githubUrl),
              ),
            ],
          ),

          const SizedBox(height: 24),
          Divider(color: AppColors.divider(context), thickness: 1),
          const SizedBox(height: 20),

          // --------------------------------------------------------
          // 2. PROFESSIONAL SUMMARY
          // --------------------------------------------------------
          _buildCanvasSectionTitle(
            context,
            title: tr('resume_sec_summary'),
            icon: Icons.person_outline_rounded,
          ),
          const SizedBox(height: 10),
          Text(
            data.summary,
            style: TextStyle(
              fontSize: 14.5,
              height: 1.7,
              color: AppColors.textSecondary(context),
            ),
          ),

          const SizedBox(height: 28),

          // --------------------------------------------------------
          // 3. WORK EXPERIENCE
          // --------------------------------------------------------
          _buildCanvasSectionTitle(
            context,
            title: tr('resume_sec_experience'),
            icon: Icons.work_outline_rounded,
          ),
          const SizedBox(height: 14),

          ...data.experiences.map((exp) => _buildExperienceItem(context, exp)),

          const SizedBox(height: 14),

          // --------------------------------------------------------
          // 4. FORMAL EDUCATION
          // --------------------------------------------------------
          _buildCanvasSectionTitle(
            context,
            title: tr('resume_sec_education'),
            icon: Icons.school_outlined,
          ),
          const SizedBox(height: 14),

          ...data.educations.map((edu) => _buildEducationItem(context, edu)),

          const SizedBox(height: 28),

          // --------------------------------------------------------
          // 5. KEY PROJECTS
          // --------------------------------------------------------
          _buildCanvasSectionTitle(
            context,
            title: tr('resume_sec_projects'),
            icon: Icons.rocket_launch_outlined,
          ),
          const SizedBox(height: 14),

          ...data.projects.map((proj) => _buildProjectItem(context, proj)),

          const SizedBox(height: 28),

          // --------------------------------------------------------
          // 6. TECHNICAL SKILLS
          // --------------------------------------------------------
          _buildCanvasSectionTitle(
            context,
            title: tr('resume_sec_skills'),
            icon: Icons.code_rounded,
          ),
          const SizedBox(height: 14),

          ...data.skills.entries.map((entry) => _buildSkillGroup(context, entry)),

          const SizedBox(height: 24),

          // --------------------------------------------------------
          // 7. LANGUAGES
          // --------------------------------------------------------
          _buildCanvasSectionTitle(
            context,
            title: tr('resume_sec_languages'),
            icon: Icons.language_rounded,
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 24,
            runSpacing: 10,
            children: data.languages.map((lang) {
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 7,
                    height: 7,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: '${lang['name']}: ',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textMain(context),
                          ),
                        ),
                        TextSpan(
                          text: lang['level'] ?? '',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SECTION COMPONENTS
  // ============================================================

  Widget _buildCanvasSectionTitle(
    BuildContext context, {
    required String title,
    required IconData icon,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 10),
        Text(
          title.toUpperCase(),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.1,
            color: AppColors.textMain(context),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            height: 1,
            color: AppColors.divider(context),
          ),
        ),
      ],
    );
  }

  Widget _buildContactPill({
    required Widget icon,
    required String label,
    VoidCallback? onTap,
  }) {
    final pill = Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.18),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          icon,
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
          if (onTap != null) ...[
            const SizedBox(width: 4),
            const Icon(
              Icons.arrow_outward_rounded,
              size: 11,
              color: AppColors.primary,
            ),
          ],
        ],
      ),
    );

    if (onTap == null) return pill;

    return CursorHideRegion(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: pill,
      ),
    );
  }

  Widget _buildExperienceItem(BuildContext context, ResumeExperience exp) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exp.role,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textMain(context),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      exp.company,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  exp.period,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...exp.highlights.map(
            (hl) => Padding(
              padding: const EdgeInsets.only(bottom: 5, left: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(
                      Icons.circle,
                      size: 5,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      hl,
                      style: TextStyle(
                        fontSize: 13.5,
                        height: 1.55,
                        color: AppColors.textSecondary(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: exp.technologies.map((t) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.16),
                  ),
                ),
                child: Text(
                  t,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationItem(BuildContext context, ResumeEducation edu) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    edu.institution,
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textMain(context),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    edu.degree,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontStyle: FontStyle.italic,
                      color: AppColors.textSecondary(context),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                edu.period,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          edu.description,
          style: TextStyle(
            fontSize: 13,
            height: 1.55,
            color: AppColors.textSecondary(context),
          ),
        ),
      ],
    );
  }

  Widget _buildProjectItem(BuildContext context, ResumeProject proj) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                proj.title,
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textMain(context),
                ),
              ),
              if (proj.url != null)
                CursorHideRegion(
                  child: InkWell(
                    onTap: () => _openUrl(proj.url!),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          tr('resume_view_project'),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.arrow_outward_rounded,
                          size: 13,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            proj.description,
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: AppColors.textSecondary(context),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Stack: ${proj.tech.join(" • ")}',
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillGroup(
    BuildContext context,
    MapEntry<String, List<String>> entry,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 160,
            child: Text(
              entry.key,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: AppColors.textMain(context),
              ),
            ),
          ),
          Expanded(
            child: Wrap(
              spacing: 6,
              runSpacing: 6,
              children: entry.value.map((s) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    s,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textMain(context),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BOTTOM BANNER FOR HR
  // ============================================================

  Widget _buildBottomHrBanner(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [
                  AppColors.primary.withValues(alpha: 0.2),
                  const Color(0xFF0F172A),
                ]
              : [
                  AppColors.primary.withValues(alpha: 0.12),
                  const Color(0xFFE0F2FE),
                ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _isEnglish
                      ? 'Interested in discussing an opportunity?'
                      : 'Tertarik untuk berdiskusi lebih lanjut?',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textMain(context),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _isEnglish
                      ? 'I am open for full-time, contract, or freelance mobile development roles.'
                      : 'Saya terbuka untuk posisi full-time, kontrak, maupun project freelance.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary(context),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          CursorHideRegion(
            child: ElevatedButton.icon(
              onPressed: () => _openUrl(
                'https://wa.me/6283818908892?text=${Uri.encodeComponent(_isEnglish ? "Hello Mubarok, I reviewed your CV and would like to discuss an opportunity." : "Halo Mubarok, saya telah melihat CV Anda dan ingin berdiskusi terkait peluang kerja.")}',
              ),
              icon: const FaIcon(FontAwesomeIcons.whatsapp, size: 16),
              label: Text(
                _isEnglish ? 'Chat on WhatsApp' : 'Hubungi WhatsApp',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF25D366),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

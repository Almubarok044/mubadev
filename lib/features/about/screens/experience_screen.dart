import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../core/widgets/page_layout.dart';
import '../../../core/theme/app_colors.dart';

// ============================================================
// EXPERIENCE MODEL
// ============================================================

class ExperienceItem {
  final String periodKey;
  final String roleKey;
  final String companyKey;
  final String descKey;
  final List<String> technologies;
  final IconData icon;

  const ExperienceItem({
    required this.periodKey,
    required this.roleKey,
    required this.companyKey,
    required this.descKey,
    required this.technologies,
    required this.icon,
  });
}

// ============================================================
// EXPERIENCE SCREEN
// ============================================================

class ExperienceScreen extends StatelessWidget {
  const ExperienceScreen({super.key});

  static const List<ExperienceItem> experiences = [
    ExperienceItem(
      periodKey: 'exp_intern_period',
      roleKey: 'exp_intern_role',
      companyKey: 'exp_intern_company',
      descKey: 'exp_intern_desc',
      technologies: [
        'Android SDK',
        'Flutter',
        'Dart',
        'CI/CD Actions',
        'PDF Invoicing',
        'FVM',
      ],
      icon: Icons.business_rounded,
    ),
    ExperienceItem(
      periodKey: 'exp_thesis_period',
      roleKey: 'exp_thesis_role',
      companyKey: 'exp_thesis_company',
      descKey: 'exp_thesis_desc',
      technologies: [
        'Flutter',
        'IoT / ESP32',
        'Firebase',
        'Real-time Sync',
        'Sensors',
      ],
      icon: Icons.school_rounded,
    ),
    ExperienceItem(
      periodKey: 'exp_freelance_period',
      roleKey: 'exp_freelance_role',
      companyKey: 'exp_freelance_company',
      descKey: 'exp_freelance_desc',
      technologies: [
        'Flutter',
        'Dart',
        'Tailwind CSS',
        'Riverpod',
        'Local SEO',
        'PRD',
        'Firebase',
      ],
      icon: Icons.work_outline_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return PageLayout(
      activeMenu: 'Pengalaman',
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),

                // ==================================================
                // TITLE
                // ==================================================
                Text(
                  tr('exp_title'),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textMain(context),
                  ),
                ),

                const SizedBox(height: 16),

                // ==================================================
                // DESCRIPTION
                // ==================================================
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: Text(
                    tr('exp_desc'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary(context),
                      height: 1.6,
                    ),
                  ),
                ),

                const SizedBox(height: 48),

                // ==================================================
                // EXPERIENCE TIMELINE
                // ==================================================
                LayoutBuilder(
                  builder: (context, constraints) {
                    final isCompact = constraints.maxWidth < 760;

                    return Column(
                      children: List.generate(experiences.length, (index) {
                        final experience = experiences[index];
                        final isLeft = index.isEven;
                        final isLast = index == experiences.length - 1;

                        // ==================================================
                        // MOBILE / COMPACT
                        // ==================================================
                        if (isCompact) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 28),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: 42,
                                  child: Center(
                                    child: TimelineRail(
                                      isLast: isLast,
                                      lineHeight: 280,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: ExperienceCard(
                                    item: experience,
                                    isLeft: false,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        // ==================================================
                        // DESKTOP / TABLET
                        // ==================================================
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 32),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // LEFT SIDE
                              Expanded(
                                child: Align(
                                  alignment: isLeft
                                      ? Alignment.centerRight
                                      : Alignment.center,
                                  child: isLeft
                                      ? ExperienceCard(
                                          item: experience,
                                          isLeft: true,
                                        )
                                      : const SizedBox.shrink(),
                                ),
                              ),

                              const SizedBox(width: 18),

                              // TIMELINE
                              SizedBox(
                                width: 78,
                                child: Center(
                                  child: TimelineRail(
                                    isLast: isLast,
                                    lineHeight: 280,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 18),

                              // RIGHT SIDE
                              Expanded(
                                child: Align(
                                  alignment: isLeft
                                      ? Alignment.center
                                      : Alignment.centerLeft,
                                  child: isLeft
                                      ? const SizedBox.shrink()
                                      : ExperienceCard(
                                          item: experience,
                                          isLeft: false,
                                        ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// EXPERIENCE CARD
// ============================================================

class ExperienceCard extends StatefulWidget {
  final ExperienceItem item;
  final bool isLeft;

  const ExperienceCard({
    super.key,
    required this.item,
    required this.isLeft,
  });

  @override
  State<ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<ExperienceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        constraints: const BoxConstraints(maxWidth: 460),
        transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: AppColors.surface(context),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: _hovered
                ? AppColors.primary.withValues(alpha: 0.7)
                : AppColors.divider(context),
            width: _hovered ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: _hovered
                  ? AppColors.primary.withValues(alpha: 0.14)
                  : Colors.black.withValues(alpha: 0.04),
              blurRadius: _hovered ? 18 : 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PERIOD BADGE
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                tr(widget.item.periodKey),
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  letterSpacing: 0.5,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ROLE TITLE
            Text(
              tr(widget.item.roleKey),
              style: TextStyle(
                color: AppColors.textMain(context),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            // COMPANY / INSTITUTION
            Row(
              children: [
                Icon(
                  widget.item.icon,
                  size: 15,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    tr(widget.item.companyKey),
                    style: TextStyle(
                      color: AppColors.textSecondary(context),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // DESCRIPTION
            Text(
              tr(widget.item.descKey),
              style: TextStyle(
                color: AppColors.textSecondary(context),
                fontSize: 14,
                height: 1.65,
              ),
            ),

            const SizedBox(height: 16),

            // TECHNOLOGIES BADGES
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: widget.item.technologies.map((tech) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.22),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    tech,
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
      ),
    );
  }
}

// ============================================================
// TIMELINE RAIL
// ============================================================

class TimelineRail extends StatefulWidget {
  final bool isLast;
  final double lineHeight;

  const TimelineRail({
    super.key,
    this.isLast = false,
    this.lineHeight = 240,
  });

  @override
  State<TimelineRail> createState() => _TimelineRailState();
}

class _TimelineRailState extends State<TimelineRail>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.stop();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final glow =
            0.6 + (math.sin(_controller.value * math.pi * 2) + 1) * 0.2;

        return SizedBox(
          width: 78,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // TIMELINE DOT
              Transform.scale(
                scale: 0.9 + glow * 0.2,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.45),
                        blurRadius: 14 + glow * 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // TIMELINE LINE
              Container(
                width: 3,
                height: widget.lineHeight,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(99),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: widget.isLast
                        ? [
                            AppColors.primary.withValues(alpha: 0.5),
                            AppColors.primary.withValues(alpha: 0.1),
                            Colors.transparent,
                          ]
                        : [
                            AppColors.primary.withValues(alpha: 0.25),
                            AppColors.primary.withValues(alpha: 0.8),
                            AppColors.primary.withValues(alpha: 0.25),
                          ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.18),
                      blurRadius: 12,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

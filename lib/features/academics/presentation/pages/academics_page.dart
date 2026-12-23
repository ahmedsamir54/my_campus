import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/academics_entities.dart';
import '../cubit/academics_cubit.dart';
import '../cubit/academics_state.dart';

class AcademicsPage extends StatelessWidget {
  const AcademicsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        title: const Text('Academics & Results'),
        backgroundColor: isDark ? AppColors.cardDark : AppColors.cardLight,
        foregroundColor:
            isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        elevation: 0,
      ),
      body: SafeArea(
        child: BlocBuilder<AcademicsCubit, AcademicsState>(
          builder: (context, state) {
            if (state is AcademicsLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }

            if (state is AcademicsError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.error_outline_rounded,
                        size: 48,
                        color: AppColors.danger,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Failed to load academics',
                        style: AppTypography.heading3.copyWith(
                          color: isDark
                              ? AppColors.textPrimaryDark
                              : AppColors.textPrimaryLight,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        state.message,
                        style: AppTypography.bodyMedium.copyWith(
                          color: isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondaryLight,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () =>
                            context.read<AcademicsCubit>().loadAcademics(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Try Again'),
                      ),
                    ],
                  ),
                ),
              );
            }

            if (state is AcademicsLoaded) {
              final data = state.data;
              return RefreshIndicator(
                color: AppColors.primary,
                onRefresh: () =>
                    context.read<AcademicsCubit>().loadAcademics(),
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
                  children: [
                    _CgpaHeroCard(data: data),
                    const SizedBox(height: 16),
                    _GpaTrendCard(semesters: data.semesters, isDark: isDark),
                    const SizedBox(height: 16),
                    _PredictorCard(
                      state: state,
                      isDark: isDark,
                      onChanged: (value) => context
                          .read<AcademicsCubit>()
                          .updateTargetTermGpa(value),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Course Grades',
                      style: AppTypography.heading3.copyWith(
                        color: isDark
                            ? AppColors.textPrimaryDark
                            : AppColors.textPrimaryLight,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...data.courses.map(
                      (course) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _CourseGradeRow(course: course, isDark: isDark),
                      ),
                    ),
                  ],
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _CgpaHeroCard extends StatelessWidget {
  final AcademicsDataEntity data;

  const _CgpaHeroCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final progress = data.totalCredits > 0
        ? (data.earnedCredits / data.totalCredits).clamp(0.0, 1.0)
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryDeep, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const StatusBadge(
            label: "Dean's List",
            type: BadgeType.success,
            hasDot: true,
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                data.cgpa.toStringAsFixed(2),
                style: AppTypography.heading1.copyWith(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 6),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  '/ ${data.maxGpa.toStringAsFixed(1)} CGPA',
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.mintAccent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            data.academicStanding,
            style: AppTypography.bodyMedium.copyWith(
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.18),
              valueColor:
                  const AlwaysStoppedAnimation<Color>(AppColors.secondary),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${data.earnedCredits} of ${data.totalCredits} credits completed',
            style: AppTypography.bodySmall.copyWith(
              color: AppColors.mintAccent,
            ),
          ),
        ],
      ),
    );
  }
}

class _GpaTrendCard extends StatelessWidget {
  final List<SemesterGpaEntity> semesters;
  final bool isDark;

  const _GpaTrendCard({
    required this.semesters,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.cardLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderSubtle,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Semester Progression',
            style: AppTypography.heading3.copyWith(
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 140,
            child: CustomPaint(
              painter: _TrendLinePainter(
                semesters: semesters,
                isDark: isDark,
              ),
              child: const SizedBox.expand(),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: semesters
                .map(
                  (s) => Text(
                    s.label,
                    style: AppTypography.bodySmall.copyWith(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondaryLight,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _TrendLinePainter extends CustomPainter {
  final List<SemesterGpaEntity> semesters;
  final bool isDark;

  _TrendLinePainter({required this.semesters, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    if (semesters.length < 2) return;

    const minGpa = 3.0;
    const maxGpa = 4.0;
    const topPad = 18.0;
    const bottomPad = 10.0;
    final usableHeight = size.height - topPad - bottomPad;

    final gridPaint = Paint()
      ..color = isDark ? AppColors.borderDark : AppColors.borderSubtle
      ..strokeWidth = 1;
    for (var i = 0; i <= 2; i++) {
      final y = topPad + (usableHeight / 2) * i;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final points = <Offset>[];
    for (var i = 0; i < semesters.length; i++) {
      final x = (size.width / (semesters.length - 1)) * i;
      final normalized =
          ((semesters[i].gpa - minGpa) / (maxGpa - minGpa)).clamp(0.0, 1.0);
      final y = topPad + usableHeight * (1 - normalized);
      points.add(Offset(x, y));
    }

    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 1; i < points.length; i++) {
      linePath.lineTo(points[i].dx, points[i].dy);
    }

    final linePaint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(linePath, linePaint);

    final dotFill = Paint()..color = AppColors.primary;
    final dotStroke = Paint()
      ..color = isDark ? AppColors.cardDark : Colors.white
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    for (var i = 0; i < points.length; i++) {
      canvas.drawCircle(points[i], 5, dotFill);
      canvas.drawCircle(points[i], 5, dotStroke);

      final textPainter = TextPainter(
        text: TextSpan(
          text: semesters[i].gpa.toStringAsFixed(2),
          style: TextStyle(
            fontFamily: AppTypography.fontFamily,
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: isDark
                ? AppColors.textPrimaryDark
                : AppColors.textPrimaryLight,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final dx = (points[i].dx - textPainter.width / 2)
          .clamp(0.0, size.width - textPainter.width);
      textPainter.paint(canvas, Offset(dx, points[i].dy - 18));
    }
  }

  @override
  bool shouldRepaint(covariant _TrendLinePainter oldDelegate) =>
      oldDelegate.semesters != semesters || oldDelegate.isDark != isDark;
}

class _PredictorCard extends StatelessWidget {
  final AcademicsLoaded state;
  final bool isDark;
  final ValueChanged<double> onChanged;

  const _PredictorCard({
    required this.state,
    required this.isDark,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final delta = state.projectedCgpa - state.data.cgpa;
    final deltaText = delta >= 0
        ? '+${delta.toStringAsFixed(2)}'
        : delta.toStringAsFixed(2);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.cardLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderSubtle,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'CGPA Predictor',
                style: AppTypography.heading3.copyWith(
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              StatusBadge(
                label: 'Projected ${state.projectedCgpa.toStringAsFixed(2)} ($deltaText)',
                type: delta >= 0 ? BadgeType.success : BadgeType.warning,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'If I score ${state.targetTermGpa.toStringAsFixed(2)} across ${state.data.currentTermCredits} credits this term:',
            style: AppTypography.bodyMedium.copyWith(
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
          Slider(
            value: state.targetTermGpa.clamp(2.0, state.data.maxGpa),
            min: 2.0,
            max: state.data.maxGpa,
            divisions: 40,
            activeColor: AppColors.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _CourseGradeRow extends StatelessWidget {
  final CourseGradeEntity course;
  final bool isDark;

  const _CourseGradeRow({
    required this.course,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.cardLight,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderSubtle,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.primaryDark.withValues(alpha: 0.45)
                  : AppColors.primaryLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              course.grade,
              style: AppTypography.bodyLarge.copyWith(
                fontWeight: FontWeight.w800,
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.title,
                  style: AppTypography.bodyLarge.copyWith(
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryLight,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '${course.code} • ${course.credits} credits',
                  style: AppTypography.bodySmall.copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryLight,
                  ),
                ),
              ],
            ),
          ),
          Text(
            course.points.toStringAsFixed(1),
            style: AppTypography.labelBold.copyWith(
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../domain/entities/assignment_entity.dart';
import '../cubit/assignments_cubit.dart';
import '../cubit/assignments_state.dart';

class AssignmentsPage extends StatelessWidget {
  const AssignmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        title: const Text('Assignments'),
        backgroundColor: isDark ? AppColors.cardDark : AppColors.cardLight,
        foregroundColor:
            isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
        elevation: 0,
      ),
      body: SafeArea(
        child: BlocBuilder<AssignmentsCubit, AssignmentsState>(
          builder: (context, state) {
            if (state is AssignmentsLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }

            if (state is AssignmentsError) {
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
                        'Failed to load assignments',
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
                            context.read<AssignmentsCubit>().loadAssignments(),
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

            if (state is AssignmentsLoaded) {
              final items = state.filteredAssignments;
              return RefreshIndicator(
                color: AppColors.primary,
                onRefresh: () =>
                    context.read<AssignmentsCubit>().loadAssignments(),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                      child: Row(
                        children: [
                          _SummaryTile(
                            label: 'Pending',
                            value: '${state.pendingCount}',
                            color: AppColors.warning,
                            isDark: isDark,
                          ),
                          const SizedBox(width: 10),
                          _SummaryTile(
                            label: 'Submitted',
                            value: '${state.submittedCount}',
                            color: AppColors.success,
                            isDark: isDark,
                          ),
                          const SizedBox(width: 10),
                          _SummaryTile(
                            label: 'Overdue',
                            value: '${state.overdueCount}',
                            color: AppColors.danger,
                            isDark: isDark,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 40,
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        scrollDirection: Axis.horizontal,
                        itemCount: AssignmentsLoaded.filters.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final filter = AssignmentsLoaded.filters[index];
                          final isSelected = filter == state.selectedStatus;
                          return ChoiceChip(
                            label: Text(filter),
                            selected: isSelected,
                            onSelected: (_) => context
                                .read<AssignmentsCubit>()
                                .selectFilter(filter),
                            selectedColor: AppColors.primary,
                            backgroundColor: isDark
                                ? AppColors.cardDark
                                : AppColors.cardLight,
                            side: BorderSide(
                              color: isSelected
                                  ? AppColors.primary
                                  : (isDark
                                      ? AppColors.borderDark
                                      : AppColors.borderSubtle),
                            ),
                            labelStyle: AppTypography.labelBold.copyWith(
                              color: isSelected
                                  ? Colors.white
                                  : (isDark
                                      ? AppColors.textSecondaryDark
                                      : AppColors.textSecondaryLight),
                            ),
                            showCheckmark: false,
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: items.isEmpty
                          ? Center(
                              child: Text(
                                'No assignments in this view.',
                                style: AppTypography.bodyMedium.copyWith(
                                  color: isDark
                                      ? AppColors.textSecondaryDark
                                      : AppColors.textSecondaryLight,
                                ),
                              ),
                            )
                          : ListView.separated(
                              physics: const AlwaysScrollableScrollPhysics(),
                              padding:
                                  const EdgeInsets.fromLTRB(16, 4, 16, 24),
                              itemCount: items.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                final assignment = items[index];
                                return _AssignmentCard(
                                  assignment: assignment,
                                  isDark: isDark,
                                  onTap: () => _openAssignmentSheet(
                                    context,
                                    assignment,
                                    isDark,
                                  ),
                                );
                              },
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

  BadgeType _badgeTypeFor(String status) {
    switch (status) {
      case 'Submitted':
        return BadgeType.success;
      case 'Overdue':
        return BadgeType.danger;
      default:
        return BadgeType.warning;
    }
  }

  void _openAssignmentSheet(
    BuildContext context,
    AssignmentEntity assignment,
    bool isDark,
  ) {
    final cubit = context.read<AssignmentsCubit>();
    final messenger = ScaffoldMessenger.of(context);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? AppColors.cardDark : AppColors.cardLight,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetCtx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.borderDark
                        : AppColors.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  StatusBadge(
                    label: assignment.courseCode,
                    type: BadgeType.info,
                  ),
                  StatusBadge(
                    label: assignment.status,
                    type: _badgeTypeFor(assignment.status),
                    hasDot: true,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                assignment.title,
                style: AppTypography.heading2.copyWith(
                  fontSize: 18,
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${assignment.courseTitle} • ${assignment.points} pts (${assignment.weight})',
                style: AppTypography.bodySmall.copyWith(
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                assignment.description,
                style: AppTypography.bodyLarge.copyWith(
                  height: 1.5,
                  fontWeight: FontWeight.w400,
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Due Date: ${assignment.dueDate} (${assignment.dueLabel})',
                style: AppTypography.labelBold.copyWith(
                  color: assignment.isOverdue
                      ? AppColors.danger
                      : AppColors.primary,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: assignment.isSubmitted
                      ? () => Navigator.pop(sheetCtx)
                      : () async {
                          Navigator.pop(sheetCtx);
                          final ok =
                              await cubit.submitAssignment(assignment.id);
                          messenger.showSnackBar(
                            SnackBar(
                              content: Text(
                                ok
                                    ? 'Assignment submitted (simulated local save).'
                                    : 'Could not save submission. Please try again.',
                              ),
                              backgroundColor:
                                  ok ? AppColors.success : AppColors.danger,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: assignment.isSubmitted
                        ? AppColors.success
                        : AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: Icon(
                    assignment.isSubmitted
                        ? Icons.check_circle_rounded
                        : Icons.upload_file_rounded,
                  ),
                  label: Text(
                    assignment.isSubmitted
                        ? 'Already Submitted'
                        : 'Mark as Submitted',
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SummaryTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final bool isDark;

  const _SummaryTile({
    required this.label,
    required this.value,
    required this.color,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : AppColors.cardLight,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isDark ? AppColors.borderDark : AppColors.borderSubtle,
          ),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: AppTypography.heading2.copyWith(
                color: color,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: AppTypography.bodySmall.copyWith(
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AssignmentCard extends StatelessWidget {
  final AssignmentEntity assignment;
  final bool isDark;
  final VoidCallback onTap;

  const _AssignmentCard({
    required this.assignment,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    BadgeType badgeType;
    switch (assignment.status) {
      case 'Submitted':
        badgeType = BadgeType.success;
        break;
      case 'Overdue':
        badgeType = BadgeType.danger;
        break;
      default:
        badgeType = BadgeType.warning;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.cardDark : AppColors.cardLight,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: assignment.isOverdue
                ? AppColors.danger.withValues(alpha: 0.45)
                : (isDark ? AppColors.borderDark : AppColors.borderSubtle),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                StatusBadge(label: assignment.courseCode, type: BadgeType.info),
                const SizedBox(width: 8),
                StatusBadge(
                  label: assignment.status,
                  type: badgeType,
                  hasDot: true,
                ),
                const Spacer(),
                Text(
                  '${assignment.points} pts',
                  style: AppTypography.labelBold.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              assignment.title,
              style: AppTypography.bodyLarge.copyWith(
                fontWeight: FontWeight.w700,
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              assignment.courseTitle,
              style: AppTypography.bodyMedium.copyWith(
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              assignment.dueLabel,
              style: AppTypography.bodySmall.copyWith(
                color: assignment.isOverdue
                    ? AppColors.danger
                    : (isDark
                        ? AppColors.textMutedDark
                        : AppColors.textMutedLight),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

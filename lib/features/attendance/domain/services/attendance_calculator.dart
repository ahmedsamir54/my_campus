import 'dart:math';
import '../entities/attendance_entities.dart';

class AttendanceCalculator {
  const AttendanceCalculator();

  static const double minimumEligibilityThreshold = 75.0;
  static const double safeZoneThreshold = 85.0;

  AttendanceDataEntity applySimulations({
    required AttendanceDataEntity baseData,
    required Map<String, int> hypotheticalSkips,
  }) {
    int totalAttended = 0;
    int totalConducted = 0;
    bool allCoursesEligible = true;

    final updatedCourses = baseData.courses.map((course) {
      final skips = hypotheticalSkips[course.courseId] ?? 0;
      final newAttended = course.attended;
      final newConducted = course.conducted + skips;
      final newPercentage = newConducted > 0
          ? double.parse(
              ((newAttended / newConducted) * 100.0).toStringAsFixed(1),
            )
          : 100.0;

      String newStatus;
      if (newPercentage >= safeZoneThreshold) {
        newStatus = 'Safe';
      } else if (newPercentage >= minimumEligibilityThreshold) {
        newStatus = 'Warning';
      } else {
        newStatus = 'At Risk';
      }

      if (newPercentage < minimumEligibilityThreshold) {
        allCoursesEligible = false;
      }

      // Max skips allowed to stay >= 75%:
      // (attended / (conducted + x)) >= 0.75 => x <= (attended / 0.75) - conducted
      final rawAllowed = ((newAttended / 0.75) - newConducted).floor();
      final newMaxSkips = max(0, rawAllowed);

      String newSafeSkipsText;
      if (newPercentage >= safeZoneThreshold) {
        newSafeSkipsText = 'Can skip up to $newMaxSkips more classes safely';
      } else if (newPercentage >= minimumEligibilityThreshold) {
        newSafeSkipsText = newMaxSkips > 0
            ? 'Caution: Only $newMaxSkips safe skip remaining'
            : 'At 75% boundary! Zero skips allowed';
      } else {
        // Classes needed to restore 75%:
        // (attended + y) / (conducted + y) >= 0.75 => y >= (0.75*conducted - attended) / 0.25
        final needed =
            max(1, (((0.75 * newConducted) - newAttended) / 0.25).ceil());
        newSafeSkipsText =
            'Below 75%! Must attend next $needed classes to restore eligibility';
      }

      totalAttended += newAttended;
      totalConducted += newConducted;

      return course.copyWith(
        conducted: newConducted,
        percentage: newPercentage,
        status: newStatus,
        maxSkipsAllowed: newMaxSkips,
        safeSkipsText: newSafeSkipsText,
      );
    }).toList();

    final overallPercentage = totalConducted > 0
        ? double.parse(
            ((totalAttended / totalConducted) * 100.0).toStringAsFixed(1),
          )
        : 100.0;

    final isEligible =
        allCoursesEligible && overallPercentage >= minimumEligibilityThreshold;

    final hasSimulatedSkips = hypotheticalSkips.values.any((s) => s > 0);
    final updatedSummary = baseData.summary.copyWith(
      overallPercentage: overallPercentage,
      totalAttended: totalAttended,
      totalConducted: totalConducted,
      isEligible: isEligible,
      statusBadgeText: isEligible
          ? (hasSimulatedSkips
              ? 'Simulated: Hall Ticket Safe'
              : 'Exam Hall Ticket Cleared')
          : 'Warning: Exam Disqualification Risk',
      statusSubtitle: isEligible
          ? 'All course attendances fulfill the university 75% examination threshold.'
          : 'Attendance has fallen below the mandatory 75% criterion in one or more courses.',
    );

    return AttendanceDataEntity(
      summary: updatedSummary,
      courses: updatedCourses,
    );
  }
}

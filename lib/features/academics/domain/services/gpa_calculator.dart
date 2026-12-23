class GpaCalculator {
  const GpaCalculator();

  /// Computes the projected cumulative GPA if the student earns [projectedTermGpa]
  /// across [termCredits] in the upcoming semester.
  double projectCgpa({
    required double currentCgpa,
    required int earnedCredits,
    required int termCredits,
    required double projectedTermGpa,
    double maxGpa = 4.0,
  }) {
    final totalCredits = earnedCredits + termCredits;
    if (totalCredits <= 0) return currentCgpa;

    final qualityPoints =
        (currentCgpa * earnedCredits) + (projectedTermGpa * termCredits);
    final raw = qualityPoints / totalCredits;
    final clamped = raw.clamp(0.0, maxGpa);
    return double.parse(clamped.toStringAsFixed(2));
  }
}

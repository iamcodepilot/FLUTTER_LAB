class LoanCalculator {
  static Map<String, dynamic> checkEligibility({
    required int age,
    required double salary,
    required double debt,
    required double loan,
  }) {
    bool eligible = true;
    String reason = '';

    // Approximate EMI (loan / 60 months for 5 years)
    double emi = loan / 60;

    // Debt-to-Income Ratio (DTI)
    double dti = ((debt + emi) / salary) * 100;

    if (age < 21 || age > 60) {
      eligible = false;
      reason += "Age not between 21 and 60. ";
    }
    if (loan > salary * 10) {
      eligible = false;
      reason += "Loan exceeds 10x salary. ";
    }
    if (dti > 60) {
      eligible = false;
      reason += "Debt-to-Income ratio too high. ";
    }

    return {
      'eligible': eligible,
      'emi': emi.toStringAsFixed(0),
      'reason': reason.isEmpty ? "All criteria met." : reason,
    };
  }
}

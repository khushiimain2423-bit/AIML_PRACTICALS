"""Exp 23: Student exam performance prediction using simple Bayesian reasoning."""
def posterior_pass(attendance, internal_score):
    # Illustrative likelihood model; replace with course-specific data if supplied.
    prior = 0.60
    p_attendance_given_pass = 0.85 if attendance >= 75 else 0.35
    p_internal_given_pass = 0.90 if internal_score >= 20 else 0.30
    p_attendance_given_fail = 0.40 if attendance >= 75 else 0.75
    p_internal_given_fail = 0.25 if internal_score >= 20 else 0.80
    likelihood_pass = p_attendance_given_pass * p_internal_given_pass
    likelihood_fail = p_attendance_given_fail * p_internal_given_fail
    numerator = likelihood_pass * prior
    return numerator / (numerator + likelihood_fail * (1-prior))

if __name__ == "__main__":
    attendance = float(input("Attendance percentage: "))
    internal = float(input("Internal marks (out of 30): "))
    p = posterior_pass(attendance, internal)
    print(f"Estimated probability of passing: {p:.2%}")
    print("Prediction:", "Likely to pass" if p >= 0.5 else "At risk")

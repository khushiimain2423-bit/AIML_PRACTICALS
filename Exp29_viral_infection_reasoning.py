"""Exp 29: Educational symptom-based reasoning demonstration.
This is not a medical diagnosis. Pending tests are treated as unknown, not positive.
"""
def assess(fever, cough, fatigue, covid_test=None, blood_report=None):
    symptoms = sum([fever, cough, fatigue])
    if covid_test == "positive":
        return "COVID test positive: seek guidance from a qualified healthcare professional."
    if symptoms == 3:
        return "Symptoms are present; infection is possible, but tests/clinical assessment are needed."
    if symptoms >= 1:
        return "Some symptoms are present; cause cannot be determined from symptoms alone."
    return "No listed symptoms reported."

if __name__ == "__main__":
    print(assess(fever=True, cough=True, fatigue=True,
                 covid_test=None, blood_report=None))
    print("COVID test: Not Available; Blood report: Pending")

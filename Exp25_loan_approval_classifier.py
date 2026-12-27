"""Exp 25: Rule-based loan approval classification."""
def predict_loan(income, credit_score, existing_debt):
    if income >= 30000 and credit_score >= 700 and existing_debt <= 10000:
        return "Likely eligible"
    return "Further review / not eligible under these sample rules"

if __name__ == "__main__":
    income = float(input("Monthly income: "))
    credit = int(input("Credit score: "))
    debt = float(input("Existing monthly debt: "))
    print(predict_loan(income, credit, debt))

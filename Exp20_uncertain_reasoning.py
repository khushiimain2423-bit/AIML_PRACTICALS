"""Exp 20: Confidence factors / probability weights for rule outcomes."""
rules = [
    ("fever and cough", "possible_flu", 0.75),
    ("fever and rash", "possible_viral_infection", 0.65),
    ("sneezing and itchy_eyes", "possible_allergy", 0.85),
]
def infer(observed):
    results = []
    for condition, conclusion, confidence in rules:
        required = set(condition.split(" and "))
        if required.issubset(observed):
            results.append((conclusion, confidence))
    return sorted(results, key=lambda item: item[1], reverse=True)

if __name__ == "__main__":
    for result in infer({"fever", "cough"}):
        print(f"{result[0]}: confidence = {result[1]:.0%}")

"""Exp 21: Naive Bayes classifier on a tiny categorical dataset."""
from collections import Counter, defaultdict

data = [
    ({"outlook":"sunny","wind":"weak"}, "no"),
    ({"outlook":"sunny","wind":"strong"}, "no"),
    ({"outlook":"overcast","wind":"weak"}, "yes"),
    ({"outlook":"rainy","wind":"weak"}, "yes"),
    ({"outlook":"rainy","wind":"strong"}, "no"),
    ({"outlook":"overcast","wind":"strong"}, "yes"),
]

def train(rows):
    classes = Counter(label for _, label in rows)
    feature_values = defaultdict(set)
    for features, _ in rows:
        for key, value in features.items():
            feature_values[key].add(value)
    return classes, feature_values

def predict(sample, rows):
    classes, feature_values = train(rows)
    total = len(rows)
    scores = {}
    for label, count in classes.items():
        score = count / total
        subset = [(x,y) for x,y in rows if y == label]
        for key, value in sample.items():
            matches = sum(1 for x,_ in subset if x.get(key) == value)
            # Laplace smoothing prevents zero probabilities.
            score *= (matches + 1) / (len(subset) + len(feature_values[key]))
        scores[label] = score
    return max(scores, key=scores.get), scores

if __name__ == "__main__":
    label, scores = predict({"outlook":"sunny","wind":"weak"}, data)
    print("Class probabilities:", scores)
    print("Predicted class:", label)

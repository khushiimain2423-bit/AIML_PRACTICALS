"""Exp 24: Data labeling and categorization using a small Iris-like dataset."""
samples = [
    {"sepal_length":5.1, "petal_length":1.4},
    {"sepal_length":6.0, "petal_length":4.5},
    {"sepal_length":6.7, "petal_length":5.6},
    {"sepal_length":4.9, "petal_length":1.5},
]
def label(sample):
    if sample["petal_length"] < 2.0:
        return "setosa"
    if sample["petal_length"] < 5.0:
        return "versicolor"
    return "virginica"

if __name__ == "__main__":
    for sample in samples:
        print(sample, "->", label(sample))

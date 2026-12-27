"""Exp 27: Min-Max normalization."""
def min_max_scale(values):
    low, high = min(values), max(values)
    if high == low:
        return [0.0 for _ in values]
    return [(value-low)/(high-low) for value in values]

if __name__ == "__main__":
    data = [10, 20, 30, 40, 50]
    print("Original:", data)
    print("Scaled:", min_max_scale(data))

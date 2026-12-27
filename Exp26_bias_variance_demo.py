"""Exp 26: Demonstrate underfitting/overfitting tendency via model complexity."""
# A simple polynomial fit on noisy data; training error alone can reward complexity.
import random
try:
    import numpy as np
except ImportError:
    np = None

def run_demo():
    if np is None:
        print("Install NumPy to run this demo: pip install numpy")
        return
    random.seed(7)
    x = np.linspace(-3, 3, 25)
    y = x**2 + np.array([random.uniform(-2,2) for _ in x])
    for degree in (1, 2, 10):
        coefficients = np.polyfit(x, y, degree)
        predictions = np.polyval(coefficients, x)
        mse = float(np.mean((y-predictions)**2))
        print(f"Polynomial degree {degree}: training MSE = {mse:.3f}")
    print("Low degree may underfit; very high degree may overfit. Compare on held-out data.")

if __name__ == "__main__":
    run_demo()

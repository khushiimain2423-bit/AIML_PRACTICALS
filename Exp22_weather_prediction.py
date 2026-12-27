"""Exp 22: Simple probabilistic weather prediction from observations."""
# Illustrative conditional probabilities, not a real weather forecast.
def predict_weather(humidity, temperature):
    if humidity >= 80 and temperature >= 28:
        return "Rain likely"
    if humidity >= 70:
        return "Cloudy / possible rain"
    if temperature >= 30:
        return "Hot and likely dry"
    return "Mild / mostly clear"

if __name__ == "__main__":
    h = float(input("Enter humidity (0-100): "))
    t = float(input("Enter temperature in Celsius: "))
    if not 0 <= h <= 100:
        raise ValueError("Humidity must be between 0 and 100.")
    print("Prediction:", predict_weather(h,t))

"""Exp 28: Bar chart, pie chart and histogram using Matplotlib."""
import matplotlib.pyplot as plt

categories = ["AI", "ML", "Robotics", "NLP"]
counts = [30, 25, 15, 30]
scores = [55, 62, 68, 70, 72, 75, 78, 81, 85, 90, 92]

plt.figure()
plt.bar(categories, counts)
plt.title("AI Dataset - Category Counts")
plt.xlabel("Category")
plt.ylabel("Count")
plt.tight_layout()

plt.figure()
plt.pie(counts, labels=categories, autopct="%1.1f%%")
plt.title("Category Distribution")
plt.tight_layout()

plt.figure()
plt.hist(scores, bins=5, edgecolor="black")
plt.title("Score Distribution")
plt.xlabel("Score")
plt.ylabel("Frequency")
plt.tight_layout()
plt.show()

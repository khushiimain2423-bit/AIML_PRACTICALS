"""Exp 18: Conditional and posterior probability using Bayes' theorem."""
def bayes(prior, sensitivity, false_positive_rate):
    """P(D|+) = P(+|D)P(D) / P(+)"""
    evidence = sensitivity * prior + false_positive_rate * (1 - prior)
    return sensitivity * prior / evidence if evidence else 0.0

if __name__ == "__main__":
    prior = 0.01
    sensitivity = 0.95
    false_positive_rate = 0.05
    posterior = bayes(prior, sensitivity, false_positive_rate)
    print(f"Prior probability: {prior:.2%}")
    print(f"Posterior probability after positive test: {posterior:.2%}")

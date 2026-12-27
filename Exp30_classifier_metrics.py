"""Exp 30: Accuracy, precision, recall, F1-score and confusion matrix."""
def metrics(tp, tn, fp, fn):
    total = tp + tn + fp + fn
    accuracy = (tp + tn) / total if total else 0
    precision = tp / (tp + fp) if (tp + fp) else 0
    recall = tp / (tp + fn) if (tp + fn) else 0
    f1 = 2*precision*recall/(precision+recall) if (precision+recall) else 0
    return accuracy, precision, recall, f1

if __name__ == "__main__":
    tp, tn, fp, fn = 40, 50, 5, 5
    print("Confusion Matrix")
    print(f"                 Predicted +   Predicted -")
    print(f"Actual +             {tp:>5}          {fn:>5}")
    print(f"Actual -             {fp:>5}          {tn:>5}")
    a,p,r,f = metrics(tp,tn,fp,fn)
    print(f"Accuracy : {a:.2%}")
    print(f"Precision: {p:.2%}")
    print(f"Recall   : {r:.2%}")
    print(f"F1-score : {f:.2%}")

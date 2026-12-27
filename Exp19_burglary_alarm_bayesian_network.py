"""Exp 19: Small Burglary-Alarm Bayesian Network joint probability."""
P_B, P_E = 0.001, 0.002
P_A_B_E = 0.95
P_A_B_notE = 0.94
P_A_notB_E = 0.29
P_A_notB_notE = 0.001

def joint(burglary, earthquake, alarm):
    pb = P_B if burglary else 1-P_B
    pe = P_E if earthquake else 1-P_E
    if burglary and earthquake: pa = P_A_B_E
    elif burglary: pa = P_A_B_notE
    elif earthquake: pa = P_A_notB_E
    else: pa = P_A_notB_notE
    return pb * pe * (pa if alarm else 1-pa)

if __name__ == "__main__":
    print("P(B=true, E=false, A=true) =", joint(True,False,True))
    print("P(B=false, E=false, A=false) =", joint(False,False,False))

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The refined Bessis–Moussa–Villani lower bound for four and three factors in dimensions at least four

## Original statement

    Let \(d\ge 4\) be an integer and let \(H,K\) be complex Hermitian \(d\times d\) matrices. Put \(A=\exp H\) and \(B=\exp K\). Let \(\mathcal W_{4,3}\) be the set of the \(\binom{7}{3}=35\) ordered words with four letters \(A\) and three letters \(B\). Write \(W(A,B)\) for the product in the order specified by \(W\).
    
    Does the following inequality hold for every such pair?
    \[
    \frac{1}{35}\sum_{W\in\mathcal W_{4,3}}\operatorname{Tr}(W(A,B))
    \;\ge\;
    \operatorname{Tr}\bigl(\exp(4H+3K)\bigr).
    \]
    
    Here \(\operatorname{Tr}\) is the ordinary matrix trace. Both sides are real. Reversing a word takes its trace to its complex conjugate and permutes the set of words. The matrix \(\exp(4H+3K)\) is Hermitian.

## Source or original work

    Hägele, arXiv:2611.00129v1, Eq. (1) and §7(iii). Theorem 1 covers this case through dimension three. Lemma 1 identifies the (3,4) case by swapping H and K.

## Definitions and assumptions

    An integer d ≥ 4 and two complex Hermitian matrices H and K of common size d × d.

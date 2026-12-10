# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Adamson’s modular inverse conjecture for Stern’s diatomic sequence and the Stern–Brocot tree

## Original statement

    For every positive integer $n$, show that the Stern value $a(n)$ represents the multiplicative inverse of $p_{n+1}$ modulo $q_{n+1}$. In other words, prove
    $$
    a(n)\,p_{n+1}\equiv 1\pmod{q_{n+1}}.
    $$
    For example, $a(12)=2$ and $p_{13}/q_{13}=4/7$, so $2\cdot 4\equiv 1\pmod{7}$.

## Source or original work

    Gary W. Adamson, OEIS A002487, COMMENTS, 18 December 2023.

## Definitions and assumptions

    Let $a(n)$ be Stern’s diatomic sequence (OEIS A002487), with $a(0)=0$, $a(1)=1$, $a(2n)=a(n)$ and $a(2n+1)=a(n)+a(n+1)$ for $n>0$.
    
    Write $p_r$ and $q_r$ for the numerator and denominator at index $r$ in the Stern–Brocot tree enumeration of $[0,1]$ (OEIS A007305 and A007306). Start with $0/1$ and $1/1$ at indices $0$ and $1$. At each step, insert the mediant $(u+v)/(b+c)$ between every adjacent pair $u/b,v/c$ of the current row. Append the newly inserted fractions from left to right.

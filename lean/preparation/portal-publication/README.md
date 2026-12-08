# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karp–Zhang Conjecture 5.2 for the Pochhammer ratio series

## Original statement

    Let $y=(y_k)_{k\ge0}$ be a log-concave real sequence in the sense of Definition 1.1. Define the formal series
    
    $$\widetilde y(\mu;x)=\sum_{k=0}^{\infty}y_k\,\frac{(2\mu)_k}{(\mu)_k\,k!}\,x^k.$$
    
    Is this series coefficientwise log-concave on $\mu>0$? Equivalently, for every real $\mu>0$ and all nonnegative real shifts $\alpha,\beta$, is the coefficient of $x^m$ in
    
    $$\widetilde y(\mu+\alpha;x)\widetilde y(\mu+\beta;x)-\widetilde y(\mu;x)\widetilde y(\mu+\alpha+\beta;x)$$
    
    nonnegative for every integer $m\ge0$?

## Source or original work

    Karp and Zhang pose the Pochhammer ratio series assertion in Conjecture 5.2 of arXiv:2305.09029v3, §5, p. 12. They report numerical evidence there.

## Definitions and assumptions

    The rising factorial is defined by $(a)_0=1$ and $(a)_k=\prod_{j=0}^{k-1}(a+j)$ for $k\ge1$. The sequence $y$ is nonnegative and has at least one nonzero term. It satisfies $y_k^2\ge y_{k-1}y_{k+1}$ for every integer $k\ge1$. Its support is an interval of integers. Equivalently, whenever $y_N=0$, either $y_{N+i}=0$ for every integer $i\ge0$ or $y_{N-i}=0$ for every integer $0\le i\le N$. Each coefficient is a finite Cauchy sum, so the assertion is defined for formal series.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ripà–Di Pietro congruence speed bound for composite squarefree radices

## Original statement

    Write the canonical factorization of $a$ as $a=\prod_{i=1}^{\omega(a)}p_i^{\eta_i}$, where $p_1,\ldots,p_{\omega(a)}$ are its distinct prime divisors and the integers $\eta_i$ are positive. Show that the eventual congruence speeds of $a$ and of each $p_i$ exist, and that
    
    $$v_{\bar b}^{[r]}(a)\ge\min_{1\le i\le\omega(a)}v_{\bar b}^{[r]}(p_i).$$
    
    For a base $x>1$, set $T_0(x)=1$ and $T_{b+1}(x)=x^{T_b(x)}$ for $b\ge 0$. Let $s_b^{[r]}(x)$ be the largest nonnegative integer $n$ such that $T_{b+1}(x)\equiv T_b(x)\pmod{r^n}$. The congruence speed at height $b\ge 1$ is $v_b^{[r]}(x)=s_b^{[r]}(x)-s_{b-1}^{[r]}(x)$. If this speed is constant for all $b\ge B$ for some integer $B\ge 1$, write $v_{\bar b}^{[r]}(x)$ for its eventual value, where $\bar b$ is the least such $B$.

## Source or original work

    Marco Ripà and Gabriele Di Pietro, A compact notation for peculiar properties characterizing integer tetration, Notes on Number Theory and Discrete Mathematics 32(3), 477–496 (2026). DOI 10.7546/nntdm.2026.32.3.477-496. Appendix B, Conjecture 3.1, last line of equation (3.4), pp. 493–494.

## Definitions and assumptions

    Let $r>1$ be a composite squarefree integer and let $a>1$ be an integer with $r\nmid a$. The integers $a$ and $r$ may share prime factors.

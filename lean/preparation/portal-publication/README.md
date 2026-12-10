# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    OEIS A233166: Counting normalized eight-colour arrays of width six

## Original statement

    For each positive integer $n$, let $a(n)$ count the $n\times 6$ arrays with entries in $\{0,1,\ldots,7\}$ and top-left entry $0$. Two distinct cells are neighbours when their row indices differ by at most one and their column indices differ by at most one. Across each neighbouring pair, the entries must differ and must not sum to $7$. The array has free boundaries.
    
    Read the cells row by row from left to right, starting with the top row. Each occurrence of $2,3,4,5,$ or $6$ must have an earlier $1$. Each occurrence of $3,4,$ or $5$ must have an earlier $2$, and each occurrence of $4$ must have an earlier $3$. Colours may be absent, and $7$ has no additional precedence rule. Count the arrays themselves.
    
    For the formal series let $a(0)=0$ and put $F(X)=\sum_{n\ge 0}a(n)X^n$ in $\mathbb{Q}[[X]]$. Prove that $a(1)=236$ and
    $$
    F(X)=\frac{4X(59-10304X+356352X^2)}{(1-64X)(1-128X)}.
    $$
    Prove also that for every integer $n\ge 2$,
    $$
    a(n)=64^{n-1}(2^n+60).
    $$
    and for every integer $n\ge 4$, the following recurrence holds in $\mathbb{Z}$.
    $$
    a(n)=192a(n-1)-8192a(n-2).
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233166 (December 5, 2013), revision 8. Colin Barker’s conjectures are dated October 9, 2018 in FORMULA. The same field lists the empirical recurrence.

## Definitions and assumptions

    The OEIS index starts at $1$. At height zero the top-left condition has no witness, so the series has constant term $0$. The denominator of the displayed generating function has constant term $1$ and is inverted as a formal series.

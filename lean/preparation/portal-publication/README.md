# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharp factor-two bound for the palindromic and combined pal-antipal lengths of Thue–Morse prefixes

## Original statement

    Let $t$ be the Thue–Morse word starting with $a$, the fixed point of $a\mapsto ab,\ b\mapsto ba$. For every positive length $n$, let $u_n=t_0t_1\cdots t_{n-1}$. Write $P(n)$ for the minimum number of nonempty palindrome pieces whose concatenation is $u_n$, and $C(n)$ for the minimum number of nonempty pieces whose concatenation is $u_n$ and each of which is a palindrome or an antipalindrome. Here an antipalindrome $w$ satisfies $w=E(\operatorname{rev}(w))$, where $E$ exchanges $a$ and $b$ letterwise. Is the sharp uniform factor between these two minima equal to two, in the following sense?
    $$
    (\forall n\ge1,\ P(n)\le2C(n))\quad\land\quad
    (\exists n\ge1,\ P(n)=2C(n)>0).
    $$

## Source or original work

    Ambrož, Kadlec, Masáková and Pelantová, arXiv:1812.00711v2, §6, p. 13, final paragraph, first sentence, and Table 1 on p. 14. This is the sharp uniform bound suggested by their prefix computations. Theorem scope follows the quantified reading of that paragraph in its explicit prefix context.

## Definitions and assumptions

    $n$ ranges over positive integers and the prefix begins at index zero. The alphabet is exactly $\{a,b\}$. Each decomposition consists of contiguous nonempty pieces in order, with no gaps or overlap. Both minima exist since singleton pieces are palindromes. In Lean, false represents $a$, true represents $b$, and the letter at index $i$ is the parity of the binary digits of $i$.

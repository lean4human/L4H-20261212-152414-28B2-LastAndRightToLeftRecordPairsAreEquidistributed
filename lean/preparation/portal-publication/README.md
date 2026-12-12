# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lin and Fu’s conjecture on the joint distribution of the last statistic and right-to-left records

## Original statement

    For every positive integer $n$ and all nonnegative integers $a,b$, prove the equality
    $$
    \begin{aligned}
    &\#\{\pi\in S_n(23\text{-}1\text{-}4):\operatorname{last}(\pi)=a,\ \operatorname{rmax}(\pi)=b\}\\
    &\qquad = \#\{e\in I_n(12\text{-}0):\operatorname{last}(e)=a,\ \operatorname{rmin}(e)=b\}.
    \end{aligned}
    $$

## Source or original work

    Zhicong Lin and Shishuo Fu, paper on pattern avoidance in inversion and ascent sequences, arXiv version one, March 2020. Section Four, page eleven, Conjecture Four dot Three.

## Definitions and assumptions

    Let $[n]=\{1,\ldots,n\}$. The set $S_n(23\text{-}1\text{-}4)$ consists of permutations $\pi$ of $[n]$ with no indices $i,i+1,j,k\in[n]$ such that $i+1<j<k$ and $\pi_j<\pi_i<\pi_{i+1}<\pi_k$.
    
    The set $I_n(12\text{-}0)$ consists of sequences $e=(e_1,\ldots,e_n)$ of integers satisfying $0\le e_i<i$ for all $i\in[n]$, with no indices $i,i+1,j\in[n]$ such that $i+1<j$ and $e_j<e_i<e_{i+1}$.
    
    Set $\operatorname{last}(\pi)=n-\pi_n$ and $\operatorname{last}(e)=e_n$. A position $i\in[n]$ contributes to $\operatorname{rmax}(\pi)$ if $\pi_i>\pi_j$ for every $j\in[n]$ with $i<j$. It contributes to $\operatorname{rmin}(e)$ if $e_i<e_j$ for every $j\in[n]$ with $i<j$.

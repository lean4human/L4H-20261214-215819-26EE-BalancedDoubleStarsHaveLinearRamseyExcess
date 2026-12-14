# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Khamseh–Safareh Problem 9.2 on linear Ramsey excess for balanced double stars

## Original statement

    Do there exist a real constant $\delta>0$ and a positive integer $a_0$ such that for every integer $a\ge a_0$ there is a three-colouring of the edges of $K_N$ for some integer $N>2a+2$ with no copy of $D(a,a)$ that omits a colour and with
    $$N+1\ge (2+\delta)a?$$
    Such a colouring gives the lower bound $R^3_2(D(a,a))\ge (2+\delta)a$.

## Source or original work

    Amir Khamseh and Mohammad Hassan Safareh, On the chromatic Ramsey number of double stars with at least one colour missing, arXiv:2612.18292v1, 2026, DOI 10.48550/arXiv.2612.18292. Section Nine, Problem Nine dot Two, second sentence, page eight.

## Definitions and assumptions

    The balanced double star $D(a,a)$ has two adjacent centres, each with its own set of $a$ leaves. A copy is an injective vertex map that preserves the tree edges. Additional host edges between its image vertices are allowed.
    
    A three-colouring assigns one of three available colours to every edge. A copy omits a colour if that colour occurs on none of its tree edges. The number $R^3_2(D(a,a))$ is the least host order at which every three-colouring of the complete graph has such a copy. Restricting a colouring to fewer vertices preserves the absence of such copies, so an avoiding colouring on $N$ vertices gives $R^3_2(D(a,a))\ge N+1$.

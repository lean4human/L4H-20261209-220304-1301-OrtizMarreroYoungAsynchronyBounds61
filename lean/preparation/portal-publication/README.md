# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Spectral-radius bounds for asynchronous iteration with positive inter-block delays (Open Problem 6.1)

## Original statement

    Let $M$ be a real square matrix partitioned into an $\ell\times\ell$ array of blocks on $\mathbb{R}^{n_1}\oplus\cdots\oplus\mathbb{R}^{n_\ell}$, with $n_i>0$ and spectral radius $\lambda=\rho(M)\in(0,1)$. Let $k\in\mathbb{N}$. Write $\delta_{ji}$ for the integer delay from block $j$ to block $i$. Assume $\delta_{ii}=0$ and $1\le\delta_{ji}\le k$ for $j\ne i$.
    
    The history operator $M^{(\delta,k)}$ acts on $(x(t),x(t-1),\ldots,x(t-k))$. It updates the first slot by the rule
    $$
    x_i(t+1)=\sum_{j=1}^{\ell}M_{ij}x_j(t-\delta_{ji})
    $$
    and shifts each of the first $k$ old slots one place back. Spectral radii are computed over $\mathbb{C}$.
    
    1. Does $\rho(M^{(\delta,k)})\le\lambda^{1/(k+1)}$ hold for every such choice of blocks, matrix and delays?
    2. If the first bound fails, is there a single function $f\colon(0,1)\times\mathbb{N}\to(0,1)$ such that $\rho(M^{(\delta,k)})\le f(\lambda,k)$ for every such choice?
    
    The target is the disjunction of these two bounds.

## Source or original work

    Sinan G. Aksoy et al., Seven open problems in applied combinatorics, arXiv:2303.11464v1 (20 March 2023). Carlos Ortiz Marrero and Stephen J. Young, §6 (Price of Asynchrony), Open Problem 6.1, p. 32, both clauses. The history operator is defined on p. 31.

## Definitions and assumptions

    The Lean target uses the common domain $0<\lambda<1$ and the positive off-diagonal reading of $[k]$ in Open Problem 6.1. These delay patterns are also admissible in the model allowing zero inter-block delays. The cap $k$ need not be attained. The history has $k+1$ slots. The function in the second question depends only on $\lambda$ and $k$.

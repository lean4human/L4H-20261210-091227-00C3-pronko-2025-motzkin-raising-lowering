# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pronko’s Conjecture 2 on raising and lowering operators of the periodic Motzkin chain

## Original statement

    For an integer $N\ge 2$, consider the periodic spin-$1$ Motzkin chain on $(\mathbb C^3)^{\otimes N}$ with the ordered basis $(u,f,d)$ at each site. Define the two-site projector and the Hamiltonian by
    $$
    \Pi=\frac12\sum_{w\in\{\,|uf\rangle-|fu\rangle,\ |df\rangle-|fd\rangle,\ |ud\rangle-|ff\rangle\,\}} |w\rangle\langle w|,
    \qquad H_N=\sum_{j=1}^{N-1}\Pi_{j,j+1}+\Pi_{N,1}.
    $$
    In $\Pi_{i,j}$, the first factor acts on site $i$ and the second on site $j$.
    
    Give $u,f,d$ heights $1,0,-1$, respectively. For $m\in\mathbb Z$ with $-N\le m\le N$, let $v_m$ be the sum of all basis words of total height $m$, each with coefficient $1$. These words correspond to paths from height $0$ to height $m$ with unrestricted intermediate heights.
    
    Use the local spin matrices
    $$
    s^+=\begin{pmatrix}0&1&0\\0&0&1\\0&0&0\end{pmatrix},
    \qquad
    s^-=(s^+)^{\mathsf T}.
    $$
    At site $i$, let $s_i^0=I$, let $s_i^{\pm 1}=s_i^\pm$ act as $s^\pm$ on that site and as the identity elsewhere, and let $s_i^{\pm 2}=(s_i^\pm)^2$. Define
    $$
    \Sigma^\pm=
    \sum_{\substack{r\in\{-2,-1,0,1,2\}^N\\r_1+\cdots+r_N=\pm1}}
    s_1^{r_1}\cdots s_N^{r_N}.
    $$
    
    Prove or disprove the following statement. For every $N\ge 2$, both operators commute with $H_N$.
    $$
    [\Sigma^+,H_N]=[\Sigma^-,H_N]=0.
    $$
    Their action on the vectors $v_m$ is given below. For each integer $m$ in the first range there is a nonzero complex scalar $c_+(m)$, and for each integer $m$ in the second range there is a nonzero complex scalar $c_-(m)$.
    $$
    \begin{aligned}
    \Sigma^+v_m &= c_+(m)v_{m+1} &&(-N\le m<N),\\
    \Sigma^-v_m &= c_-(m)v_{m-1} &&(-N<m\le N),\\
    \Sigma^+v_N &= 0,\qquad \Sigma^-v_{-N}=0 .
    \end{aligned}
    $$

## Source or original work

    Andrei G. Pronko, Periodic Motzkin chain: Ground states and symmetries, arXiv:2504.00835v3 (26 May 2025). §3, Conjecture 2, p. 7, equation (3.7), with the action in (3.5), p. 6, and commutation in (3.6), p. 7. The local spin matrices are in (2.1)–(2.2), the local projector in (2.4), and the periodic Hamiltonian in (3.1). The height-sector vectors are defined in Conjecture 1, p. 6.

## Definitions and assumptions

    The chain has $N\ge 2$ sites with periodic boundary conditions. The two raising and lowering assertions range over integer spin projections $-N\le m<N$ and $-N<m\le N$, respectively.

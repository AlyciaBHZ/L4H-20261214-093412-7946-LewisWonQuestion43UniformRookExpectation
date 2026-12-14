# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Expected number of complete rook placements on a uniform crossword grid (Lewis–Won, Question 4.3, third part)

## Original statement

    Fix a positive integer $n$ and choose an $n\times n$ crossword grid $G$ uniformly. Use states $0,1,2$ for no open white run, an open white run with no rook, and an open white run with one rook. The matrices for a black cell, an empty white cell and a white cell with a rook are respectively $B,U,R$, with rows and columns in state order $0,1,2$.
    
    $$
    B=\begin{pmatrix}1&0&0\\0&0&0\\1&0&0\end{pmatrix},\qquad
    U=\begin{pmatrix}0&1&0\\0&1&0\\0&0&1\end{pmatrix},\qquad
    R=\begin{pmatrix}0&0&1\\0&0&1\\0&0&0\end{pmatrix}.
    $$
    
    For $u,v\in\{0,1,2\}$ and column-state vectors $s,t\in\{0,1,2\}^n$, define the following matrices. The factors in $P$ are multiplied from left to right in increasing column order.
    
    $$
    H(u,v)=B_{uv}B+U_{uv}U+R_{uv}R,\qquad
    P(s,t)=H(s_1,t_1)\cdots H(s_n,t_n),\qquad
    T_n(s,t)=P(s,t)_{00}+P(s,t)_{02}.
    $$
    
    Let $|\mathrm{RP}(G)|$ denote the number of complete rook placements on $G$. Show that its expectation is given by the following exact formula for every $n\ge1$.
    
    $$
    \mathbb E\,|\mathrm{RP}(G)|=\frac{1}{2^{n^2}}\sum_{t\in\{0,2\}^n}(T_n^n)_{\mathbf 0,t},
    \qquad \mathbf 0=(0,\ldots,0).
    $$

## Source or original work

    Joel Brewster Lewis and Robert Won, Non-attacking rook placements on crossword grids, arXiv:2609.03081v1 (2 September 2026), DOI 10.48550/arXiv.2609.03081. Section 4.3, Question 4.3, third part, printed and PDF page 22. The grid and placement definitions are on page 3.

## Definitions and assumptions

    All $2^{n^2}$ assignments of black and white cells are equiprobable. A complete rook placement is a subset of the white cells meeting every maximal contiguous horizontal or vertical white run in exactly one cell. Boards with no complete placement contribute zero. The all-black board has one complete placement, the empty set.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Optimal lower bounds for Diophantine exponents of regular episturmian words

## Original statement

    For each integer $d>2$, let $X_d$ be the set of regular episturmian words of period $d$. For a word $\mathbf t\in X_d$, let $(a_k)_{k\ge 1}$ be the partial quotients of its directive word. Define
    $$
    K(d)=\bigl\{\operatorname{dio}(\mathbf t):\mathbf t\in X_d,\ \limsup_{k\to\infty}a_k\ge 3\bigr\}.
    $$
    Find the exact value $L(d)=\inf K(d)$ as a function of $d$ and prove its optimality. Prove that $\operatorname{dio}(\mathbf t)\ge L(d)$ for every word in this class. For every $\varepsilon>0$, exhibit or prove the existence of a word in this class with $\operatorname{dio}(\mathbf t)<L(d)+\varepsilon$. The solution must identify the value of $L(d)$ for every $d>2$.

## Source or original work

    Jarkko Peltomäki. Initial nonrepetitive complexity of regular episturmian words and their Diophantine exponents. European Journal of Combinatorics, volume 118, article 103942, 2024. Section Eight, second sentence of Problem Eight dot Five, page forty-six of the third arXiv version.

## Definitions and assumptions

    The alphabet is $\{0,1,\ldots,d-1\}$. In a regular directive word $\Delta=x_1^{a_1}x_2^{a_2}\cdots$, each run length $a_k$ is a positive integer and the sequence $(x_k)_{k\ge1}$ is the infinite repetition of $0,1,\ldots,d-1$. The $a_k$ are the partial quotients. The limit superior condition means that for every $N\ge1$ there is a $k\ge N$ with $a_k\ge3$. Unbounded sequences of partial quotients are included.
    
    Write $\Delta=y_1y_2\cdots$ letter by letter. Put $u_1=\varepsilon$ (the empty word) and $u_{k+1}=(u_k y_k)^{(+)}$, where $v^{(+)}$ is the shortest palindrome having $v$ as a prefix. The standard word $\mathbf c_\Delta$ is the limit of these nested prefixes. A word $\mathbf t$ belongs to $X_d$ if its set of finite contiguous factors equals that of $\mathbf c_\Delta$ for some regular directive word of period $d$.
    
    For an infinite word $\mathbf t$, $\operatorname{dio}(\mathbf t)$ is the supremum, possibly $+\infty$, of real $\rho$ for which arbitrarily long prefixes have the form $UV^e$ and satisfy $|UV^e|/|UV|\ge\rho$. Here $U$ is a finite word, $V$ is a nonempty finite word and $V^e$ is a fractional power with $e\ge1$, formed by whole copies of $V$ followed by a possibly empty proper prefix of $V$.

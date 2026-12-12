# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Query complexity of fractional quantum evolution with ordinary oracle access

## Original statement

    Theorem 1 gives a uniform query upper bound with controlled access. With ordinary access, does there exist a real constant $C>0$ such that, for every $0<t<1$, $0<\delta<1$, $0<\varepsilon<1/2$ and positive integer $d$, there are nonnegative integers $m,N$ and a fixed ordinary-query circuit meeting both requirements below?
    
    The query count satisfies
    $$
    N\le C\,\delta^{-1}\log(1/\varepsilon).
    $$
    For every Hermitian $H$ on $\mathbb C^d$ with spectrum in $[\delta,2\pi)$ and every $U=\exp(iH)$, the circuit satisfies
    $$
    \left\|\operatorname{Ad}_{A_UJ}-\operatorname{Ad}_{J\exp(itH)}\right\|_\diamond
    \le \varepsilon.
    $$
    The same circuit must work for all such pairs $(U,H)$ with the given $t,\delta,\varepsilon,d$. The constant is independent of the dimension and of all three parameters. The logarithm is natural.

## Source or original work

    Anthony Yuezhang Liu, Adam Wesołowski, Jayne Thompson, Mile Gu and Lirandë Pira. Optimal query complexity for fractional quantum evolution. arXiv:2610.01940v1, 1 October 2026. Section V, p. 7, unnumbered paragraph “Uncontrolled access”. See Theorem 1, Definitions 1–3, and Appendix B, Eq. (B2), for the bound and the model. The authors write, “It is unclear whether the matching upper bound survives without controlled access.”

## Definitions and assumptions

    Use the circuit model of Definition 1 with each controlled query replaced by a direct call to the oracle or its adjoint. An ordinary query with sign $\sigma\in\{-1,+1\}$ is $Q_\sigma(U)=I_{m+1}\otimes U^\sigma$, with $U^{-1}=U^\dagger$. An $N$-query circuit has fixed signs $\sigma_1,\ldots,\sigma_N$ and fixed unitaries $W_0,\ldots,W_N$ on $\mathbb C^{m+1}\otimes\mathbb C^d$. Its product is $A_U=W_N Q_{\sigma_N}(U)\cdots W_1 Q_{\sigma_1}(U) W_0$, with $A_U=W_0$ when $N=0$. The initialization isometry is $J\psi=\lvert0\rangle\otimes\psi$. Compare the channels on the full output space, including the workspace, as in Appendix B. For an isometry $K$, write $\operatorname{Ad}_K(X)=KXK^\dagger$. The unhalved diamond norm of a difference of channels $\Phi$ is
    $$
    \|\Phi\|_\diamond =
    \sup_{\substack{\rho\succeq0\\ \operatorname{Tr}\rho=1}}
    \|(\Phi\otimes\operatorname{id}_{R})(\rho)\|_1,
    \qquad R=\mathbb C^d .
    $$
    Here $\rho$ is on $\mathbb C^d\otimes R$ and $\|\cdot\|_1$ is the trace norm.

## Source attribution

Authors: Anthony Yuezhang Liu, Adam Wesołowski, Jayne Thompson, Mile Gu, Lirandë Pira

Location: Section V, p. 7, unnumbered paragraph “Uncontrolled access”. See Theorem 1, Definitions 1–3, and Appendix B, Eq. (B2), for the bound and the model.

Liu, Wesołowski, Thompson, Gu and Pira pose the uncontrolled-access question. The controlled-query benchmark is due to Gilyén, Su, Low and Wiebe. The spectral convention follows Motlagh and Wiebe. The source cites Araújo, Feix, Costa and Brukner and Gavorová, Seidel and Touati for earlier control obstructions. The cited Trureturing theorem uses global-phase insensitivity to refute the uniform bound for the prescribed fractional branch.

Previous manuscript commit: `341507a47d3c28c1ef44530ee592d5f76e7aecdd`

## 中文题面

定理 1 给出了受控访问下的一致查询上界。改用普通访问后，是否存在实常数 $C>0$，使得对任意 $0<t<1$、$0<\delta<1$、$0<\varepsilon<1/2$ 和正整数 $d$，都存在非负整数 $m,N$ 及一个满足下列两个条件的固定普通查询电路？

查询次数满足
$$
N\le C\,\delta^{-1}\log(1/\varepsilon).
$$
对 $\mathbb C^d$ 上谱包含于 $[\delta,2\pi)$ 的每个厄米矩阵 $H$，取 $U=\exp(iH)$，电路满足
$$
\left\|\operatorname{Ad}_{A_UJ}-\operatorname{Ad}_{J\exp(itH)}\right\|_\diamond
\le \varepsilon.
$$
对于给定的 $t,\delta,\varepsilon,d$，同一个电路必须适用于所有这些 $(U,H)$。常数与维数及这三个参数均无关。对数为自然对数。

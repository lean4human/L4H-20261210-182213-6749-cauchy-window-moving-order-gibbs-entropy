# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Von Neumann entropy at slowly growing Cauchy-window Gibbs order

## Original statement

    Prove that along the joint limit $A\to\infty$, $\alpha\to\infty$, and $\alpha\log A/A\to 0$,
    $$
    S(\rho_{A,\alpha})-\log Q\longrightarrow 1.
    $$
    
    Establish the derivative limit for the exact log power trace as in the source. For $t\in(1/2,2)$ set $F_{A,\alpha}(t)=\log\operatorname{Tr}(X_A^{t\alpha})-\log T$. Show that
    $$
    F'_{A,\alpha}(1)
    =\frac{\alpha\,\operatorname{Tr}(X_A^\alpha\log X_A)}{T}
    \longrightarrow -1
    $$
    in the same joint limit.

## Source or original work

    loning, “Research: Gibbs states of the Cauchy window at slowly growing Rényi order,” trureturing-books issue #9576, frozen issue body lines 3 and 8. Line 3 states the entropy asymptotic and line 8 records its completion by controlling the derivative of the exact log power trace.

## Definitions and assumptions

    For $C>0$, let $P_C$ be the positive trace-one operator on $L^2([-C,C],dx/(2C);\mathbb C)$ given by
    $$
    (P_Cf)(x)=\int_{-C}^{C}\frac{f(y)}{1-i(x-y)/2}\,\frac{dy}{2C}.
    $$
    Let $H=L^2([-1,1],du;\mathbb C)$, set $(U_C f)(u)=f(Cu)/\sqrt 2$, and define $X_C=\frac{C}{2\pi}U_C P_C U_C^*$ on $H$. Its kernel with respect to $dv$ on $[-1,1]$ is $\frac{C}{4\pi}(1-iC(u-v)/2)^{-1}$. The operator $X_C$ is a nonzero positive trace-class contraction. The stated kernel specifies the limiting Cauchy family directly.
    
    Take $A>0$ and real $\alpha\ge 2$. Use natural logarithms and positive spectral powers. Define $D=A/\alpha$, $Q=D/(2\pi)$, $T=\operatorname{Tr}(X_A^\alpha)$, and $\rho_{A,\alpha}=X_A^\alpha/T$. Evaluate the entropy $S(\rho)=-\operatorname{Tr}(\rho\log\rho)$ spectrally, with $0\log 0=0$ and zero contribution from a zero eigenvalue in $X_A^\alpha\log X_A$.

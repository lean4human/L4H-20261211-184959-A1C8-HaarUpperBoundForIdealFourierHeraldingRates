# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Haar upper bound conjecture for ideal Fourier heralding rates

## Original statement

    Write $h_n^{\mathrm{F}}(0)$ for the ideal heralding rate of the discrete Fourier protocol with matrix $F_n$, and $h_n^{\mathrm{Haar}}(0)$ for the Haar mean ideal heralding rate at the same size. The source gives the two rates in closed form.
    
    $$
    h_n^{\mathrm{F}}(0)=\left(-\frac{1}{n}\right)^{n-1}(n-1)!\sum_{t=0}^{n-1}(n-t)\frac{(-n)^t}{t!},
    \qquad
    h_n^{\mathrm{Haar}}(0)=\frac{1}{4\left(1-(2n)^{-1}\right)}.
    $$
    
    The original conjecture asks whether the following upper bound holds.
    
    $$
    \forall n\in\mathbb{N},\quad n\ge 3\ \Longrightarrow\ h_n^{\mathrm{F}}(0)\le h_n^{\mathrm{Haar}}(0).
    $$
    
    At the first allowed size, $n=3$, these formulas give $h_3^{\mathrm{F}}(0)=1/3$ and $h_3^{\mathrm{Haar}}(0)=3/10$. Since $1/3>3/10$, this size refutes the conjecture on the stated domain.

## Source or original work

    Saied, Marshall, Anand, and Rieffel, General protocols for the efficient distillation of indistinguishable photons. Appendix D, page 43, paragraph immediately following Equation D dot Two and accompanying Figure Fourteen.

## Definitions and assumptions

    The size $n$ is an integer with $n\ge 3$. There are $n$ modes and $n$ indistinguishable input photons, one in each input mode. An ideal Fourier heralding pattern has exactly one photon in output mode zero and nonzero transition amplitude from this input. The Haar rate averages the probability of exactly one photon in output mode zero over the normalized Haar distribution on $U(n)$.

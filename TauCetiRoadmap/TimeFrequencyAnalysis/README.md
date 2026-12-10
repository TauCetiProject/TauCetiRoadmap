# Roadmap: Euclidean short-time Fourier transform

**Summary.** Build the short-time Fourier transform (STFT) for arbitrary complex $\mathrm L^2$ signals and windows on finite-dimensional Euclidean spaces. The result should be an importable interface for later proofs about ambiguity functions, localization operators, and Gabor analysis. This roadmap stops at continuous STFT analysis and weak reconstruction.

Mathlib supplies Euclidean volume, Fourier theory, and Hilbert adjoints. Operator Algebra Dynamics supplies the general shift action through Tau Ceti’s existing polarized Schrödinger representation. Heisenberg Imprimitivity supplies the boundary with Schwartz–Bruhat coefficients and lattice work; its Euclidean orthogonality specialization can use the core result here. The layer proceeds from shifts through continuous coefficients and their L² realization to weak synthesis.

## Conventions

Let $E$ be a finite-dimensional real inner-product space with Mathlib's canonical volume, $H=\mathrm L^2(E;\mathbb C)$, and $K=\mathrm L^2(E\times E;\mathbb C)$ with explicit product volume. Use $\mathrm{EuclideanSpace}\ \mathbb R\ (\mathrm{Fin}\ d)$ for coordinate examples. In formulas below the complex inner product is conjugate-linear in its first argument. Use $\pi(x,\omega)=M_\omega T_x$, where $T_x f(t)=f(t-x)$ and $M_\omega f(t)=e^{2\pi i\langle t,\omega\rangle_{\mathbb R}} f(t)$.

## Layer 1: The Euclidean L² STFT

### 1.1 Euclidean time-frequency shifts

Specialize Tau Ceti's polarized Schrödinger representation using the real inner-product pairing and the positive Fourier character. In the existing additive coordinates $(s,a,\omega)$, use $(0,-x,\omega)$. Keep the choice of extension coordinates and local trivial central action behind the adapter. The public operation should act on native $H$, with a theorem that its representative agrees almost everywhere with the formula above. Prove norm preservation, the identity law, strong continuity for each fixed input, and the product rule
$\pi(x,\omega)\pi(y,\eta)=e^{-2\pi i\langle x,\eta\rangle_{\mathbb R}}\pi(x+y,\omega+\eta)$.
Do not introduce a second general Schrödinger representation.

*Needs:* Mathlib `Real.fourierChar` and `innerₗ`; Tau Ceti `TauCeti.trivialMulDistribMulAction`, `LinearMap.polarizedSchroedingerLp`, `LinearMap.coeFn_polarizedSchroedingerLp`, `LinearMap.norm_polarizedSchroedingerLp_apply`, and `LinearMap.continuous_polarizedSchroedingerLp_apply`.

Checks. At zero the operator is the identity. On $\mathbb R$, $\pi(1,0)\pi(0,1/4)=-i\pi(1,1/4)$; the reverse order gives $\pi(1,1/4)$. This separates the intended sign and order from the swapped product or a symmetric Weyl phase. Import the adapter on $\mathbb R$ and on Euclidean $\mathbb R^2$.

### 1.2 Continuous coefficient, Fourier slice, and covariance

Define the pointwise transform by $V_g f(z)=\langle\pi(z)g,f\rangle_H$. Show joint continuity in the phase point for fixed $f,g$, the bound $|V_gf(z)|\leq\|g\|_2\|f\|_2$, and the agreement for each fixed $x$ and every $\omega$ with the usual negative-sign Fourier integral of $t\mapsto f(t)\overline{g(t-x)}$. This product is integrable for every shift. Prove
$V_g(\pi(a,b)f)(x,\omega)=e^{-2\pi i\langle a,\omega-b\rangle_{\mathbb R}}V_gf(x-a,\omega-b)$.
Use the continuous coefficient as the public pointwise object, not evaluation of a selected $\mathrm L^2$ representative.

*Needs:* §1.1; Mathlib `MeasureTheory.L2.inner_def`, `MeasureTheory.L2.integrable_inner`, and `Real.fourier_eq`.

Checks. At zero $V_g f(0)=\langle g,f\rangle_H$, and replacing $g$ by $ig$ multiplies $V_g$ by $-i$. On $\mathbb R$, for the indicator signal of $[0,1]$ and indicator window of $[-1,0]$, the coefficient at $(1,1/4)$ is $2(1-i)/\pi$. Reversing translation or Fourier sign fails this example.

### 1.3 The L² analysis map and mixed-window Moyal

For each window define a bounded complex-linear $A_g:H\to K$ whose almost-everywhere representative is $V_gf$. The main identity is
$$
\langle A_h k,A_g f\rangle_K=\langle k,f\rangle_H\langle g,h\rangle_H.
$$
In particular, $\|A_g f\|_2=\|g\|_2\|f\|_2$; normalized windows give a linear isometry, and $A_0=0$.

For the direct proof, use continuity for joint measurability of the coefficient and choose measurable representatives in the Tonelli calculation. Apply Tonelli and translation invariance to the squared modulus of the windowed product. The product is in $\mathrm L^2$ for **almost every** shift, so use the existing raw $\mathrm L^1\cap\mathrm L^2$ Plancherel bridge on that set. Establish squared integrability before bundling $V_gf$ with `MemLp.toLp`. Mixed-window Moyal follows by fiberwise cross-Plancherel and Fubini with the integrability bounds, or by polarizing the diagonal result in both arguments.

*Needs:* §1.2; Mathlib `MeasureTheory.MemLp.toLp`, `MeasureTheory.MemLp.coeFn_toLp`, `MeasureTheory.L2.inner_def`, and product integration; Tau Ceti `MeasureTheory.Integrable.memLp_fourier_two`, `MeasureTheory.Integrable.eLpNorm_fourier_two_eq`, and `MeasureTheory.Integrable.integral_inner_fourier_fourier`.

Checks. For $h=ig$, $\langle A_h k,A_g f\rangle$ acquires $+i$; testing only $g=h$ misses this conjugation. On $\mathbb R$, $f=g=t^{-1/3}1_{(0,1)}(t)$ gives a windowed product in $\mathrm L^1$ but not $\mathrm L^2$ at shift zero. Do not assert an every-shift $\mathrm L^2$ lemma.

### 1.4 Weak synthesis and reconstruction

Use the Hilbert adjoint for synthesis. With $F\in K$ and $k\in H$, prove
$\langle k,A_g^*F\rangle_H=\int \overline{V_gk(z)}F(z)\,dz$.
The scalar product integrand is in $\mathrm L^1$ by Cauchy–Schwarz. Deduce
$A_h^*A_g f=\langle g,h\rangle_H f$, and reconstruct $f$ from $A_g f$ using a nonzero synthesis/analysis pairing. For same-window reconstruction the factor is $\|g\|_2^{-2}$ when $g\ne0$. No claim is made that the corresponding $H$-valued integrand is Bochner integrable for arbitrary $F\in K$.

*Needs:* §1.3; Mathlib `ContinuousLinearMap.adjoint`, `ContinuousLinearMap.adjoint_inner_right`, and `MeasureTheory.L2.inner_def`.

Checks. A normalized window gives $A_g^*A_g=I$. For a nonzero $g$ and $h=ig$, $A_h^* A_g f=+i\|g\|^2 f$; using $\langle h,g\rangle$ would give the opposite sign. Orthogonal analysis and synthesis windows give the zero composition. The zero window remains valid as an analysis map but is excluded from inversion.

## Worked examples

A later ambiguity-function file should be able to import the core and apply the scalar bridge
$\langle e^{-\pi i\langle x,\omega\rangle_{\mathbb R}}\pi(x,\omega)g,f\rangle_H
=e^{+\pi i\langle x,\omega\rangle_{\mathbb R}}V_gf(x,\omega)$.
For the indicator example of §1.2 the centered value is $2\sqrt2/\pi$. This is a downstream interface check, not a milestone implementing an ambiguity-function or Weyl library.

## Scope and ownership

[Operator Algebra Dynamics, D1.CentralTwists](https://github.com/TauCetiProject/TauCetiRoadmap/blob/811a1684aae24a3caf97a981352f3e8f1210dadd/TauCetiRoadmap/OperatorAlgebraDynamics/README.md#L595-L607) owns the general LCA projective representation. The Euclidean adapter imports code that already exists. [Heisenberg Imprimitivity, §§2.2–2.4](https://github.com/TauCetiProject/TauCetiRoadmap/blob/811a1684aae24a3caf97a981352f3e8f1210dadd/TauCetiRoadmap/HilbertModules/HeisenbergImprimitivity/README.md#L260-L300) includes Schwartz–Bruhat coefficient closure, orthogonality, Poisson, and lattice identities. The Euclidean orthogonality result overlaps after specialization; use a comparison lemma if that roadmap consumes §1.3 rather than proving the same Euclidean theorem twice. The all-$\mathrm L^2$ result here does not depend on completing the general Schwartz–Bruhat or lattice work.

[ATLAS](https://github.com/facebookresearch/atlas-lean/issues/26383) has a related [STFT and modulation-spaces blueprint](https://github.com/facebookresearch/atlas-lean/pull/26547). Independent prior art includes [Ambiguity-Zeros](https://github.com/lukasliehr/Ambiguity-Zeros/tree/b06b75df4225917cbda2591a7e82ce81b202ed25) and [Schwartz_Gabor_Frames](https://github.com/jaumededios/Schwartz_Gabor_Frames/tree/deb9da1d172738222ae6144a6a3b0b280fcb05be). These are reference points, not dependencies. Lattices, frames, Wigner distributions, modulation spaces, and quantum harmonic analysis are outside this roadmap.

## Exact supplier contracts

### From Mathlib

Use `innerₗ` and the canonical volume on finite-dimensional real inner-product spaces, along with `Real.fourierChar` and `Real.fourier_eq`. The native L² inner-product integral and integrability statements connect the coefficient to the Fourier slice. For the phase-space map and synthesis, use `MemLp.toLp` with the explicit product measure and `ContinuousLinearMap.adjoint`.

### From Tau Ceti’s polarized Schrödinger representation

Use the existing `LinearMap.polarizedSchroedingerLp` and its representative, norm and strong-continuity results in §1.1. Use its group law on the Euclidean slice rather than restating the representation or requiring completion of another roadmap milestone.

### From Tau Ceti’s L¹/L² Fourier theory

Use the raw-windowed-product lemmas `MeasureTheory.Integrable.memLp_fourier_two`, `MeasureTheory.Integrable.eLpNorm_fourier_two_eq`, and `MeasureTheory.Integrable.integral_inner_fourier_fourier` on the almost-everywhere set of shifts where the windowed product is L².

## References

- Karlheinz Gröchenig, [*Foundations of Time-Frequency Analysis*, Chapter 3](https://doi.org/10.1007/978-1-4612-0003-1_4), 2001, pp. 37–58. Fourier convention and continuous STFT, orthogonality (Theorem 3.2.1), and inversion.
- Luís Daniel Abreu, Karlheinz Gröchenig, and José Luis Romero, [*Harmonic analysis in phase space and finite Weyl–Heisenberg ensembles*, §2.1](https://arxiv.org/html/1704.03042v3#S2.SS1). Open companion for the coefficient, covariance, and weak synthesis, especially equations (2.2)–(2.4).

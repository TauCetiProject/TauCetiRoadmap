<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsAffineHeisenbergGroups","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Miller's coordinates for the oscillator group: the homomorphism onto Miller's S₄ with kernel {(0, 2πk, 0)} and the polar law (4.120)","state":"partial"},{"id":"Layer 1","remaining":"the dictionary affineAction_mul_I with the multiplier action, and the Mellin–Plancherel unitary map L²(dx/x) → L²(ℝ) diagonalizing R_0","state":"partial"},{"id":"Layer 2","remaining":"irreducibility, equivalence and Heisenberg restriction of T_χ; the kernel realization signedMellin_triangularAction; the §2.6 compositions and relations","state":"partial"},{"id":"Layer 3","remaining":"completeness of the matrix elements in L²(ℝ²) and the Fock model and Bargmann transform of §3.4","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"done"}],"readme_sha":"de10f2341ff18007a9c7a7b3914a371dad7ed824850eadf5c72010e82a5bda6f","roadmap":"SpecialFunctionsAffineHeisenbergGroups","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: SpecialFunctionsAffineHeisenbergGroups

This file documents the status of the SpecialFunctionsAffineHeisenbergGroups roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Miller's model of the Laguerre polynomials (Layer 5) is done. The Heisenberg layer (Layer 3) is done except for completeness and the Fock model, and the Gamma-function layer (Layer 1) is done except for its `L²` theory. The Whittaker layer (Layer 2) is done through the Whittaker kernels, but the kernel realization, irreducibility and the compositions of §2.6 are still open. Layer 0 is partial, and the oscillator Fock representations of Layer 4 have not begun.

### Named results

- **The Whittaker kernels of the triangular group**: at `σ = −1`, the signed Mellin kernels of `T_χ` on the unipotent elements `g_1(t)` and `g_2(t)` are Whittaker functions of `t²`. For example, `K_{++}(w, z; g_1(t)) = Γ(w) W_{(1−w−z)/2, (w−z)/2}(t²) / (2πi t)` ([`triangularKernel_one_one_equalTranslationModulation`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/TriangularGroup/WhittakerKernel.html#TauCeti.triangularKernel_one_one_equalTranslationModulation)), and the mixed entries are quotients of `M_{κ,μ}(t²)` ([`triangularKernel_neg_one_one_equalTranslationModulation`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/TriangularGroup/WhittakerKernel.html#TauCeti.triangularKernel_neg_one_one_equalTranslationModulation)).
- **The Gamma-kernel theorem**: a translation of the `ax + b` group acts on Mellin transforms by an integral operator whose kernel is a Gamma function. This holds for `c < Re w` and `Re(−λb) > 0` ([`mellin_affineAction_eq_integral`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/AxB.html#TauCeti.AxB.mellin_affineAction_eq_integral)).
- **The Hermite matrix elements of the Schrödinger representation**: `⟪ψₘ, U(x, y, z) ψₙ⟫` is the explicit Laguerre function `e^{i(z − xy/2)} e^{−A/2} (n!/m!)^{1/2} α^{m−n} L_n^{(m−n)}(A)` ([`hermiteMatrixElement_eq_integral`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Hermite/MatrixElement.html#TauCeti.hermiteMatrixElement_eq_integral)). These matrix elements compose by an [addition theorem](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Hermite/Addition.html#TauCeti.hasSum_hermiteMatrixElement_mul), and on translations they are [Charlier polynomials](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Hermite/Charlier.html#TauCeti.hermiteMatrixElement_charlier).
- **The Laguerre addition theorem from Miller's group**: Miller's matrix elements compose like matrices, and for `c ≠ 0` they are Laguerre polynomials ([`hasSum_millerMatrixElement_mul`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MillerGroup.html#TauCeti.MillerGroup.hasSum_millerMatrixElement_mul)).
- **The unitarity range of `T_χ`**: the operators `e^{ωτ + σ(dx + b)} f(e^τ x + a)` preserve `∫ |f|²` exactly when `Re σ = 0` and `Re ω = 1/2` ([`lintegral_triangularAction_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/TriangularGroup.html#TauCeti.lintegral_triangularAction_iff)).

### Notable definitions and infrastructure

- **The signed Mellin kernel**: [`triangularKernel`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/TriangularGroup/Kernel.html#TauCeti.triangularKernel) is the `2 × 2` kernel of `T_χ` on the [signed Mellin transforms](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/TriangularGroup/SignedMellin.html#TauCeti.signedMellin) `F_±`. It is now evaluated on every one-parameter subgroup the roadmap names, as Gamma quotients and as Whittaker functions.
- **The affine action `R_λ`**: [`affineAction`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/AxB.html#TauCeti.AxB.affineAction) is the `ax + b` representation `f(x) ↦ e^{λbx} f(ax)` on functions on the line. The remaining §1.1 targets are stated for it.
- **The oscillator group**: [`Oscillator`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Oscillator.html#TauCeti.Oscillator) has an unreduced angle and covers the matrix group. It is the group that Layer 4 will represent on the Fock space.

### Roadmap coverage

Layer 5 is done.

Layer 0 is partial. §0.1 and the three stated targets of §0.2 are done, but Miller's coordinates and the polar law for the oscillator group were not found in the tree.

Layer 1 is partial. The representation law, the Euler-operator rule, the Gamma kernel of §1.2 and the composition of Gamma kernels of §1.3 are all proved. The dictionary `affineAction_mul_I` with the multiplier action is still missing. So is the Mellin–Plancherel unitary map. A [Plancherel identity on vertical lines](https://taucetiproject.org/docs/TauCeti/Analysis/MellinTransform/WeightedPlancherel.html#MellinConvergent.integral_norm_sq_mul_rpow_eq) is in the tree, but the unitary map from `L²(dx/x)` onto `L²(ℝ)` that carries `R_0(a, 0)` to multiplication by `a^{−is}` is not.

Layer 2 is partial. §2.1 has its cocycle, its unitarity range and its unitary representation, but not irreducibility, the equivalence classes or the restriction to the Heisenberg group. §§2.2, 2.4 and 2.5 are done. §2.3 lacks the kernel realization `signedMellin_triangularAction`, and §2.6 is untouched.

Layer 3 is done except for completeness in `L²(ℝ²)` (§3.2) and the Fock model of §3.4.

Layer 4 is untouched.

## The frontier

- **Kernel realization (§2.3)**: prove `signedMellin_triangularAction`, which says that `T_χ` acts on signed Mellin transforms by `triangularKernel` when `Re σ = 0`. The kernel, the Mellin rules and all the single-kernel evaluations are already in place.
- **Kernel compositions for `g_1(t)` (§2.6)**: prove the three composition formulas (a)–(c), then derive from them the Mellin–Barnes integrals of `W_{κ,μ}` and `M_{κ,μ}` and the two differential relations. They rest only on the kernels of §§2.4–2.5, which are now proved, together with Fubini and Mellin inversion.
- **The rest of §2.1**: irreducibility and equivalence classes of `triangularRep`, and the restriction of `T_χ` at `σ = i` to the Schrödinger action.
- **The Fock model and the Bargmann transform (§3.4)**: the tree has a [Bargmann space of entire functions](https://taucetiproject.org/docs/TauCeti/Analysis/HeisenbergModel/Fock/EntireHilbertSpace.html#TauCeti.Fock.bargmannSpace) with a [monomial Hilbert basis](https://taucetiproject.org/docs/TauCeti/Analysis/HeisenbergModel/Fock/HilbertBasis.html#TauCeti.Fock.monomialBasis), and a general Bargmann map. What remains is the transform from `L²(ℝ)` in Tau Ceti's coordinates, with `B h_n = fockMonomial n`. Everything in Layer 4 waits on it.
- **Completeness of the Hermite matrix elements**: prove that the functions `(2π)^{−1/2} E_{mn}(x, y, 0)` form a Hilbert basis of `L²(ℝ²)`. Their orthogonality and square integrability are already proved.

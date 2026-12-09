<!--tauceti-status:v1 {"roadmap":"SpecialFunctionsAffineHeisenbergGroups","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the triangular group of §0.1 (matrix realization, centre, factorizations, Heisenberg subgroup) and Miller's coordinates for the oscillator group","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","remaining":"millerAction_eq_triangularAction, the real-points comparison with the triangular group, which waits on §0.1 and the action of §2.1","state":"partial"}],"readme_sha":"c150bd1b2b7767a890cb6f93c0f35f89b1101e9cf150de9fa5acc55080da2525","roadmap":"SpecialFunctionsAffineHeisenbergGroups","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: SpecialFunctionsAffineHeisenbergGroups

This file documents the status of the SpecialFunctionsAffineHeisenbergGroups roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Miller's model of `G(0, 1)` (Layer 5) is done apart from its comparison with the triangular group. The oscillator group of Layer 0 is in place, but the triangular group is not. For the Mellin, Whittaker, Schrödinger and Fock layers (1–4), the available evidence does not establish anything yet.

### Named results

- **The Laguerre addition theorem**: the matrix elements of Miller's representation compose like matrices, `Σ_j B_{lj}(g) B_{jk}(h) = B_{lk}(gh)`, as a convergent sum over `j` ([`hasSum_millerMatrixElement_mul`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MillerGroup.html#TauCeti.MillerGroup.hasSum_millerMatrixElement_mul)).
- **The Laguerre form of Miller's matrix elements**: when `c ≠ 0`, `B_{lk}(g) = e^{μa + (k−ω)τ} c^{k−l} L_l^{(k−l)}(−μbc)`, which turns the abstract addition theorem into an identity for Laguerre polynomials. The hypothesis `c ≠ 0` is necessary, because at `c = 0` the factor `c^{k−l}` takes a junk value ([`millerMatrixElement_eq_laguerre`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MillerGroup.html#TauCeti.MillerGroup.millerMatrixElement_eq_laguerre)).
- **The Laguerre generating function**: `e^{−xz}(1 + z)^m = Σ_n L_n^{(m−n)}(x) zⁿ` for all complex `x` and `z`, read off from Miller's action on `z^m` ([`hasSum_laguerre_generating`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Laguerre/GeneratingFunction.html#Polynomial.hasSum_laguerre_generating)).
- **The matrix realization of the oscillator group**: the map to `3 × 3` complex matrices is multiplicative, and its kernel is exactly `{(0, 2πk, 0)}`. So the oscillator group, with its real angle, is a covering of the matrix group ([`Oscillator.toMatrix_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Oscillator/Matrix.html#TauCeti.Oscillator.toMatrix_eq_one_iff)).
- **The Heisenberg subgroup of the oscillator group**: Tau Ceti's Heisenberg group embeds injectively into the oscillator group, and its image is exactly the elements of angle zero ([`heisenbergToOscillator_injective`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Oscillator.html#TauCeti.heisenbergToOscillator_injective)).

### Notable definitions and infrastructure

- **Miller's group and its action**: [`MillerGroup`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MillerGroup.html#TauCeti.MillerGroup), with [`millerAction`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/MillerGroup.html#TauCeti.MillerGroup.millerAction), is the complex four-parameter group acting on all functions `ℂ → ℂ`. Its matrix elements are defined as explicit finite sums, which the Laguerre form then identifies.
- **The oscillator group**: [`Oscillator`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Oscillator.html#TauCeti.Oscillator) is built in `(w, α, δ)` coordinates, with its group law transported from the Heisenberg group with real rotations acting on it. It is the group that Layer 4 will represent on the Fock space.
- **Polynomial-times-exponential expansions**: the [power series of `(a + t)^τ e^{wt}`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Exponential/MulPow.html#TauCeti.hasSum_add_pow_mul_exp) and [uniqueness of power-series coefficients](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/OfScalars.html#TauCeti.eq_of_forall_hasSum_mul_pow) are the analytic engine behind Miller's matrix elements.

### Roadmap coverage

Layer 5 is partial: five of its six §5.1 targets are proved, including the representation law, the monomial expansion, the Laguerre form, the addition theorem and the generating function. The real-points comparison `millerAction_eq_triangularAction` is missing. Layer 0 is partial too. §0.2 is done: its three stated targets, the matrix realization, its kernel and the injective Heisenberg embedding, are all proved. Its prose target, the comparison with Miller's coordinates and polar law, has not landed. §0.1, the triangular group, is not established. Layers 1–4 are unassessed. None of their targets appears in the evidence behind this report, and no earlier report records them, so this snapshot cannot say whether any part of them exists.

## The frontier

- **The triangular group (§0.1)**: define `TriangularGroup` and prove its matrix realization, its centre, the three factorizations and the Heisenberg subgroup. It needs only Mathlib and the Heisenberg group, and it unblocks both Layer 2 and the last item of Layer 5.
- **Real points of Miller's group**: prove `millerAction_eq_triangularAction`, which identifies Miller's representation on real coordinates with the triangular action `T_{(μ, −ω)}`. It needs §0.1 and the action formula of §2.1, but not the unitarity statements of §2.1.
- **Miller's coordinates for the oscillator group**: show that `(w, α, δ) ↦ g{w, α mod 2π, δ}` is a homomorphism onto Miller's `S₄` with kernel `{(0, 2πk, 0)}`, and that the polar law (4.120) is the law of `Oscillator`. The pieces should now be in place: the matrix realization and its kernel are proved.
- **Layer 4, oscillator representations on the Fock space**: the group is now available. What remains is `oscillatorFock_spec` and the matrix elements `inner_fockMonomial_oscillatorFock`. These depend on the Fock space and the Bargmann transform of §3.4, whose status this snapshot does not establish.
- **Layer 1, the Gamma kernel**: `mellin_affineAction_eq_integral` and the composition of Gamma kernels. Their prerequisites are the `ax + b` group of SpecialFunctionsGroupModels and the Mellin–Barnes integral of SpecialFunctionsHypergeometric. Their current status is not established here.

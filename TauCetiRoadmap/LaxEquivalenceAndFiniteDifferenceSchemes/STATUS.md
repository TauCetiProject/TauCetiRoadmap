<!--tauceti-status:v1 {"roadmap":"LaxEquivalenceAndFiniteDifferenceSchemes","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73","ts":"2026-12-15T01:00:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"stencil symbols and matrices (2.1), the norm of powers on ZMod N (2.2), the von Neumann criterion (2.3), and the heat and transport schemes","state":"untouched"}],"readme_sha":"0b4b4a6831b385c78bb9019cb9a1fd1e9b405efe22068cf89425b375b0747dcd","roadmap":"LaxEquivalenceAndFiniteDifferenceSchemes","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73"}-->
# Status: LaxEquivalenceAndFiniteDifferenceSchemes

This file documents the status of the LaxEquivalenceAndFiniteDifferenceSchemes roadmap up until `ad61038` (2026-12-15T01:00:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the Lax–Richtmyer theory, is done. That covers the definitions of stability, consistency and convergence, the global error bound, stability under `O(τ)` perturbations, and the Lax equivalence theorem in both directions. Layer 2, von Neumann analysis on periodic grids, has not begun, although the Fourier facts it needs are available.

### Named results

- **The Lax equivalence theorem** — on a Banach space, a scheme consistent with a strongly continuous semigroup up to time `T` converges to it if and only if it is stable; this is item 1.5 ([`TauCeti.isConvergentScheme_iff_isStableScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/LaxEquivalence.html#TauCeti.isConvergentScheme_iff_isStableScheme)).
- **Convergence implies stability** — on a Banach space every convergent scheme is stable, by the uniform boundedness principle; this is the direction that needs completeness, item 1.4 ([`TauCeti.IsConvergentScheme.isStableScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/LaxEquivalence.html#TauCeti.IsConvergentScheme.isStableScheme)).
- **The global error bound for a stable scheme** — if the powers `C(τ)ⁿ` are bounded by `K` for `0 < τ ≤ τ₀` and `nτ ≤ T`, and the one-step error along the orbit of `x` is at most `c τ^(p+1)`, then the error after `n` steps is at most `K c T τ^p`; this is item 1.2 ([`TauCeti.Semigroups.norm_pow_apply_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/SchemeBounds.html#TauCeti.Semigroups.norm_pow_apply_sub_le)).
- **Stability under perturbations of size O(τ)** — adding `B(τ)` with `‖B(τ)‖ ≤ Lτ` to a scheme whose powers are bounded by `K` gives powers bounded by `K e^(KLT)`; this is item 1.3 ([`TauCeti.Semigroups.norm_add_pow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/SchemeBounds.html#TauCeti.Semigroups.norm_add_pow_le)).

### Notable definitions and infrastructure

- **Stability, consistency and convergence of a scheme** — the three predicates of item 1.1: stability is a power bound for `nτ ≤ T` at small steps, consistency is an `o(τ)` one-step error along exact orbits on a dense set, and convergence is taken along step sequences with `n_j τ_j → t`. They are what any later convergence proof for a discretised evolution equation will be stated with ([`TauCeti.IsStableScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/LaxEquivalence.html#TauCeti.IsStableScheme), [`TauCeti.IsConsistentScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/LaxEquivalence.html#TauCeti.IsConsistentScheme), [`TauCeti.IsConvergentScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/LaxEquivalence.html#TauCeti.IsConvergentScheme)).
- **Accumulation of one-step errors** — for operators, bounded powers and a per-step defect `δ` along an orbit give an error of at most `n K δ` after `n` steps, with no semigroup involved. This is the core of the error bound, and the same estimate serves elsewhere ([`ContinuousLinearMap.norm_pow_apply_sub_pow_apply_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PowerError.html#ContinuousLinearMap.norm_pow_apply_sub_pow_apply_le)).
- **The Fourier diagonalisation of circulant matrices** — the Fourier matrix intertwines a circulant with the diagonal matrix of its first column's transform. Together with [Parseval's identity on `ZMod N`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod.html#ZMod.sum_inner_dft_dft), this supplies what Layer 2's norm formula needs ([`TauCeti.dftMatrix_mul_circulant`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/ZMod/Matrix.html#TauCeti.dftMatrix_mul_circulant)).

### Roadmap coverage

Layer 1 (the Lax–Richtmyer theorem) is done: items 1.1 to 1.5 are all proved, together with the checks that the exact scheme `C τ = S τ` is stable, consistent and convergent. Only the worked example of explicit Euler for a bounded generator has no counterpart in the tree. Layer 2 (von Neumann analysis on periodic grids) is untouched. Nothing from it is in the tree: no stencil symbol or stencil matrix (2.1), no norm formula for powers on `ℤ/N` (2.2), no von Neumann criterion (2.3), and none of the worked heat and transport schemes (2.4, 2.5).

## The frontier

- **Stencils and their symbols (2.1)** — define the symbol `ρ_a(θ) = ∑ a_m e^(imθ)` and the circulant stencil matrix on `ZMod N`. These are pure definitions, and they are the entry point to Layer 2.
- **The norm of the powers on a periodic grid (2.2)** — show that `‖(B⁻¹A)ⁿ‖` is the `n`-th power of the largest modulus of the amplification factor at the grid frequencies. Both prerequisites from the Fourier side, Parseval and the diagonalisation of circulants, are in the tree; what remains is the unitary conjugation and the norm of a diagonal matrix.
- **The von Neumann criterion (2.3)** — stability on all periodic grids exactly when `|ρ_a| ≤ |ρ_b|` everywhere. It waits on 2.2 and then needs a density argument over rational frequencies.
- **The worked schemes (2.4, 2.5)** — the threshold `2(1 − 2w)μ ≤ 1` for the weighted heat scheme, and the stability ranges of the upwind, Lax–Wendroff and centred transport schemes. These follow from 2.3 by symbol computations; the heat scheme also needs the separate case where `ρ_b` vanishes.
- **Explicit Euler for a bounded generator** — the illustration that closes Layer 1. It would combine the perturbation bound, the error bound and the equivalence theorem for `C τ = 1 + τA`, and has not been written.

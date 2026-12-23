<!--tauceti-status:v1 {"roadmap":"LaxEquivalenceAndFiniteDifferenceSchemes","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"}],"readme_sha":"0b4b4a6831b385c78bb9019cb9a1fd1e9b405efe22068cf89425b375b0747dcd","roadmap":"LaxEquivalenceAndFiniteDifferenceSchemes","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: LaxEquivalenceAndFiniteDifferenceSchemes

This file documents the status of the LaxEquivalenceAndFiniteDifferenceSchemes roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both layers are done. The Lax–Richtmyer theory includes the equivalence theorem and its explicit Euler example. Von Neumann's Fourier analysis on periodic grids runs from stencil symbols to the stability thresholds of the heat and transport schemes. No milestone named in the README remains open.

### Named results

- **The Lax equivalence theorem** — on a Banach space, a scheme consistent with a strongly continuous semigroup up to time `T` converges to it if and only if it is stable ([`TauCeti.isConvergentScheme_iff_isStableScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/LaxEquivalence.html#TauCeti.isConvergentScheme_iff_isStableScheme)). The direction from convergence to stability, which uses the uniform boundedness principle and needs completeness, is a separate theorem ([`TauCeti.IsConvergentScheme.isStableScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/LaxEquivalence.html#TauCeti.IsConvergentScheme.isStableScheme)).
- **The global error bound for a stable scheme** — bounded powers and a one-step error of `c τ^(p+1)` along the orbit give an error of at most `K c T τ^p` after `n` steps with `nτ ≤ T` ([`TauCeti.Semigroups.norm_pow_apply_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/SchemeBounds.html#TauCeti.Semigroups.norm_pow_apply_sub_le)).
- **The von Neumann criterion** — a two-level scheme `B uⁿ⁺¹ = A uⁿ` has powers bounded uniformly in the grid size and the exponent exactly when `|ρ_a| ≤ |ρ_b|` at every frequency ([`TauCeti.exists_forall_norm_pow_le_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/VonNeumann.html#TauCeti.exists_forall_norm_pow_le_iff)). The README asks for `ρ_b` to vanish nowhere; the proved form assumes only `ρ_b(0) ≠ 0`.
- **Stability of the weighted heat scheme** — for weight `w` and mesh ratio `μ ≥ 0` the scheme is stable exactly when `2(1 − 2w)μ ≤ 1`, so explicit Euler needs `μ ≤ 1/2` and Crank–Nicolson and implicit Euler are unconditionally stable ([`TauCeti.weightedHeat_exists_forall_norm_pow_le_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/ThreePoint.html#TauCeti.weightedHeat_exists_forall_norm_pow_le_iff)).
- **Stability of the transport schemes** — for Courant number `ν`, upwind is stable exactly when `0 ≤ ν ≤ 1`, Lax–Wendroff exactly when `|ν| ≤ 1`, and the centred explicit scheme only when `ν = 0` ([`TauCeti.transport_exists_forall_norm_pow_le_iff`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/ThreePoint.html#TauCeti.transport_exists_forall_norm_pow_le_iff)).

### Notable definitions and infrastructure

- **Stability, consistency and convergence of a scheme** — the three predicates of item 1.1 that the Lax theory is stated with. Any later convergence proof for a discretised linear evolution equation can be phrased in them ([`TauCeti.IsStableScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/LaxEquivalence.html#TauCeti.IsStableScheme), [`TauCeti.IsConsistentScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/LaxEquivalence.html#TauCeti.IsConsistentScheme), [`TauCeti.IsConvergentScheme`](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/LaxEquivalence.html#TauCeti.IsConvergentScheme)).
- **Stencils, their symbols and their matrices on `ZMod N`** — the symbol `ρ_a(θ) = ∑ a_m e^(imθ)` and the circulant matrix of a stencil. These turn a constant-coefficient scheme into a question about one trigonometric polynomial ([`TauCeti.stencilSymbol`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/Stencil.html#TauCeti.stencilSymbol), [`TauCeti.stencilMatrix`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/Stencil.html#TauCeti.stencilMatrix)).
- **The norm of the powers on a periodic grid** — `‖(B⁻¹A)ⁿ‖` on `ZMod N` is the `n`-th power of the largest amplification factor at the grid frequencies. This is the exact identity behind the von Neumann criterion, obtained from the unitary Fourier diagonalisation of circulants ([`TauCeti.norm_toEuclideanCLM_inv_stencilMatrix_mul_stencilMatrix_pow`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/FiniteDifference/Stencil.html#TauCeti.norm_toEuclideanCLM_inv_stencilMatrix_mul_stencilMatrix_pow)).

### Roadmap coverage

Layer 1 (the Lax–Richtmyer theorem) is done. Items 1.1 to 1.5 are proved, along with the checks for the exact scheme `C τ = S τ` and the worked example. That example shows that explicit Euler `1 + τA` for a bounded generator is stable, consistent and [convergent](https://taucetiproject.org/docs/TauCeti/Analysis/Semigroups/BoundedGenerator/ExplicitEuler.html#ContinuousLinearMap.isConvergentScheme_ofBounded_one_add_smul), with first-order global error. Layer 2 (von Neumann analysis on periodic grids) is done. Items 2.1 to 2.5 are all proved, and the criterion 2.3 holds under a weaker hypothesis than the README states. The heat scheme's singular-grid case is also proved; it is the case where `ρ_b` vanishes at some frequency.

## The frontier

- **Nothing left in this roadmap** — every numbered item and both worked examples are in the tree. Further work would have to come from the directions that the README explicitly leaves out.
- **Amplification matrices and multistep schemes** — leapfrog and other multistep schemes need matrix-valued symbols and fall outside the scalar criterion 2.3; this roadmap excludes them. A related piece already exists elsewhere in the tree: [the easy half of the Kreiss matrix theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Kreiss.html#TauCeti.kreissConstant_le_powerBound), which bounds the Kreiss resolvent constant by the power bound. A search under that name found no converse.

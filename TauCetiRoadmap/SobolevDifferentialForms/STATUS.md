<!--tauceti-status:v1 {"roadmap":"SobolevDifferentialForms","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"weak d∘d = 0, the Leibniz rule with smooth factors, the duality formulation through δ, and gluing over open covers","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the Hodge decomposition, the compactness property, weight independence, the Hodge Laplacian, and the L² de Rham complex of §6.2","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"1ef338f9cb71245b63d52b312cafbf10813598715dfe068d93c92d29d48603f6","roadmap":"SobolevDifferentialForms","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: SobolevDifferentialForms

This file documents the status of the SobolevDifferentialForms roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The pointwise geometry of Layer 1 is done, and the foundations of the weak exterior derivative (Layer 2) and of abstract Hilbert complexes (Layer 6) have landed. The Sobolev spaces `WᵖΛᵏ(Ω)` themselves, pullback, traces and Picard's compactness theorem (Layers 3, 4, 5 and 7) have not begun.

### Named results

- **The closed range theorem** — a closed, densely defined operator between Hilbert spaces has closed range if and only if its adjoint does ([`LinearPMap.isClosed_range_adjoint_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/ClosedRange.html#LinearPMap.isClosed_range_adjoint_iff)).
- **Closed range as a Poincaré inequality** — a closed operator from a Hilbert space to a Banach space has closed range exactly when `‖u‖ ≤ c ‖Tu‖` for every `u` in its domain orthogonal to its kernel; this is §6.1's `isClosed_range_iff_poincare` ([`LinearPMap.isClosed_range_iff_exists_norm_le_mul_norm`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/ClosedRange.html#LinearPMap.isClosed_range_iff_exists_norm_le_mul_norm)).
- **The adjointness of d and δ on test forms** — `∫ ⟪dφ, ψ⟫ = ∫ ⟪φ, δψ⟫` for test forms of consecutive degrees, with the Gram inner product integrated against volume ([`Orientation.integral_alternatingFormInner_extDerivCLM_eq_testCodifferentialCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TestFunction/Codifferential.html#Orientation.integral_alternatingFormInner_extDerivCLM_eq_testCodifferentialCLM)).
- **Weak derivatives give weak exterior derivatives** — alternating a weak Fréchet derivative yields the weak exterior derivative, and in degree zero the two notions coincide ([`TauCeti.HasWeakFDerivOn.hasWeakExtDerivOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/DifferentialForm/WeakExtDeriv.html#TauCeti.HasWeakFDerivOn.hasWeakExtDerivOn), [`TauCeti.hasWeakExtDerivOn_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/DifferentialForm/WeakExtDeriv.html#TauCeti.hasWeakExtDerivOn_zero_iff)).
- **The wedge characterization of the Hodge star** — `α ∧ ⋆β = ⟪α, β⟫ vol` for covectors of the same degree, with `⋆⋆ = (−1)^{kl}` alongside ([`Orientation.wedge_ofCovector_covectorHodgeStar_apply`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HodgeStar/Covector.html#Orientation.wedge_ofCovector_covectorHodgeStar_apply)).

### Notable definitions and infrastructure

- **Covectors with the Gram norm** ([`TauCeti.Covector`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Covector.html#TauCeti.Covector)) — a wrapper around continuous alternating forms whose Hilbert structure comes from the musical isometry with the exterior power, compared with the operator norm in both directions. Every later `L²` statement depends on it.
- **`Lᵖ` forms and their Hodge star** ([`TauCeti.LpForm`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/DifferentialForm/Lp.html#TauCeti.LpForm), [`Orientation.lpFormHodgeStar`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/DifferentialForm/HodgeStar.html#Orientation.lpFormHodgeStar)) — `LᵖΛᵏ(Ω)` with its `L²` pairing as the integral of the Gram pairing, and the pointwise star with its adjoint identity. With these, `H*Λᵏ(Ω)` can be defined once `HΛᵏ(Ω)` exists.
- **The weak exterior derivative** ([`TauCeti.HasWeakExtDerivOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/DifferentialForm/WeakExtDeriv.html#TauCeti.HasWeakExtDerivOn)) — `d` defined by duality against scalar test functions, unique almost everywhere and agreeing with the classical `d` on `C¹` forms. It is the predicate from which `WᵖΛᵏ(Ω)` will be cut out.

### Roadmap coverage

Layer 1 is done: Gram-normed covectors and `LᵖΛᵏ(Ω)`, the Hodge star and codifferential, and `d` and `δ` on test forms with their adjointness. The development works on a general oriented finite-dimensional inner product space rather than only `EuclideanSpace ℝ (Fin n)`. Layer 2 is partial: §2.1's definition, uniqueness, linearity, restriction to open subsets, agreement with `extDeriv` and the alternatization link are in, but the duality formulation through `δ`, gluing over covers, §2.2's weak `d ∘ d = 0` and §2.3's Leibniz rule are not. Layer 6 is partial: closed range is characterized by a Poincaré inequality, closed range passes between an operator and its adjoint, and the closures of the ranges of `T` and `T*` are identified with the orthogonal complements of the kernels; the Hodge decomposition, the compactness property with finite-dimensional harmonic spaces, weight independence, the Hodge Laplacian and §6.2's de Rham complex are not established here. Layers 3, 4, 5 and 7 are untouched.

## The frontier

- **Weak `d ∘ d = 0` and the Leibniz rule (§2.2, §2.3)** — the next consequences of the testing identity; together with the duality formulation through the test-form `δ` and gluing over open covers, they close Layer 2.
- **The spaces `WᵖΛᵏ(Ω)` and `HΛᵏ(Ω)` (§3.1)** — the graph-norm subspace of `Lᵖ` jets on the pattern of `TauCeti.W1p`; `LpForm` and `HasWeakExtDerivOn` are ready, and §2.2 is needed for `d` to land in the kernel of `d`.
- **The abstract Hodge decomposition (§6.1)** — `W₁ = closure (range d₀) ⊕ harmonic ⊕ closure (range d₁*)`, followed by the compactness property giving closed ranges and finite-dimensional harmonic spaces; the orthogonality identities and the compactness-to-Poincaré step it needs are in place.
- **Zero boundary values, density and the adjoints of `d` (§3.2–§3.4)** — `HΛᵏ₀(Ω)`, Meyers–Serrin density for forms, and the identification of the adjoint of `d` with the weak `δ` on `H*Λᵏ`; these wait on §3.1 and the Leibniz rule.
- **Pullback, traces and Picard's theorem (Layers 4, 5, 7)** — downstream of Layer 3; traces and Green's formula also depend on GeometricMeasureTheory G6.

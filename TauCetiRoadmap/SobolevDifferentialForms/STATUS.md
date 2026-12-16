<!--tauceti-status:v1 {"roadmap":"SobolevDifferentialForms","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e","ts":"2026-12-16T01:44:11Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Leibniz rule with smooth factors, the duality formulation through δ, and gluing over open covers","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"weight independence of the compactness property (compactProperty_iff_weight) and the L² de Rham complex of §6.2","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"e61438ba9654c49f7dbe214288478a96c9d52b85e7c6462428969fd170577182","roadmap":"SobolevDifferentialForms","to_sha":"ec0b2391049c65f769596bc04b3403a83c2e617e"}-->
# Status: SobolevDifferentialForms

This file documents the status of the SobolevDifferentialForms roadmap up until `ec0b239` (2026-12-16T01:44:11Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's pointwise geometry is done. The abstract half of Layer 6 is nearly done: the Hodge decomposition, the compactness property and the Hodge Laplacian are all in place. Only weight independence and the concrete L² de Rham complex are missing. Layer 2 has its definition and weak `d ∘ d = 0`, but the spaces `WᵖΛᵏ(Ω)`, pullback, traces and Picard's theorem (Layers 3, 4, 5 and 7) have not begun.

### Named results

- **The abstract Hodge decomposition** — for closed, densely defined `d₀`, `d₁` with `range d₀ ≤ ker d₁`, the middle space is the orthogonal sum of the closure of `range d₀`, the harmonic space `ker d₁ ⊓ ker d₀*`, and the closure of `range d₁*` ([`LinearPMap.topologicalClosure_range_sup_harmonicSpace_sup_topologicalClosure_range_adjoint`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/HilbertComplex/Basic.html#LinearPMap.topologicalClosure_range_sup_harmonicSpace_sup_topologicalClosure_range_adjoint)).
- **The compactness property gives closed ranges and finite-dimensional harmonic spaces** — if `dom d₁ ∩ dom d₀*` with its graph norm embeds compactly, then the ranges are closed ([`LinearPMap.CompactProperty.isClosed_range_right`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/HilbertComplex/Basic.html#LinearPMap.CompactProperty.isClosed_range_right)) and the harmonic space is finite dimensional ([`LinearPMap.CompactProperty.finiteDimensional_harmonicSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/HilbertComplex/Basic.html#LinearPMap.CompactProperty.finiteDimensional_harmonicSpace)).
- **Closed range as a Poincaré inequality** — a closed operator out of a Hilbert space has closed range exactly when `‖u‖ ≤ c ‖Tu‖` on its domain orthogonal to its kernel ([`LinearPMap.isClosed_range_iff_exists_norm_le_mul_norm`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/ClosedRange.html#LinearPMap.isClosed_range_iff_exists_norm_le_mul_norm)).
- **Weak `d ∘ d = 0`** — a weak exterior derivative of a weak exterior derivative vanishes almost everywhere, so every weak exterior derivative is weakly closed ([`TauCeti.HasWeakExtDerivOn.ae_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/DifferentialForm/WeakExtDeriv.html#TauCeti.HasWeakExtDerivOn.ae_eq_zero)).
- **The adjointness of d and δ on test forms** — `∫ ⟪dφ, ψ⟫ = ∫ ⟪φ, δψ⟫` for test forms of consecutive degrees, with the Gram inner product ([`Orientation.integral_alternatingFormInner_extDerivCLM_eq_testCodifferentialCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/TestFunction/Codifferential.html#Orientation.integral_alternatingFormInner_extDerivCLM_eq_testCodifferentialCLM)).

### Notable definitions and infrastructure

- **Covectors with the Gram norm** ([`TauCeti.Covector`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Covector.html#TauCeti.Covector)) are a Hilbert-space wrapper around alternating forms. On top of them sit `Lᵖ` forms ([`TauCeti.LpForm`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/DifferentialForm/Lp.html#TauCeti.LpForm)) with their `L²` pairing and pointwise Hodge star.
- **The weak exterior derivative** ([`TauCeti.HasWeakExtDerivOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/DifferentialForm/WeakExtDeriv.html#TauCeti.HasWeakExtDerivOn)) is defined by duality against scalar test functions. It is unique almost everywhere, agrees with the classical `d` on `C¹` forms, and is produced by alternating a weak Fréchet derivative.
- **The Hodge Laplacian of a Hilbert complex** ([`LinearPMap.hodgeLaplacian`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/HilbertComplex/Laplacian.html#LinearPMap.hodgeLaplacian)) is `d₀d₀* + d₁*d₁` on its maximal domain. It is [self-adjoint](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/HilbertComplex/Laplacian.html#LinearPMap.isSelfAdjoint_hodgeLaplacian), and its kernel is the harmonic space. Under the compactness property it has compact resolvent and [range the orthogonal complement of the harmonic space](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/HilbertComplex/Laplacian.html#LinearPMap.CompactProperty.range_hodgeLaplacian). This is the well-posedness that §7.4 asks for, once the de Rham complex is shown to have the compactness property.

### Roadmap coverage

Layer 1 is done: Gram-normed covectors, `LᵖΛᵏ(Ω)`, the Hodge star and codifferential, and `d` and `δ` on test forms with their adjointness.

Layer 2 is partial. §2.1's definition and its basic properties, including the link to weak Fréchet derivatives, are in, and so is §2.2's weak `d ∘ d = 0`. Three pieces are not established here: the duality formulation through `δ`, gluing over open covers, and §2.3's Leibniz rule.

Layer 6 is partial, and closer to done than the previous report said. Of §6.1, the following are in:

- the Hodge decomposition;
- the closed-range/Poincaré equivalence;
- the compactness property, with closed ranges and finite-dimensional harmonic spaces;
- the adjoint complex;
- the Hodge Laplacian with its well-posedness.

The tree index shows no weight-independence theorem (`compactProperty_iff_weight`), although `CompactProperty` already carries a weight argument. §6.2's L² de Rham complex has not begun, because it waits on Layer 3.

Layers 3, 4, 5 and 7 are untouched.

## The frontier

- **The spaces `WᵖΛᵏ(Ω)` and `HΛᵏ(Ω)` (§3.1).** Build the graph-norm subspace of `Lᵖ` jets on the pattern of `TauCeti.W1p`. Its prerequisites, `LpForm`, `HasWeakExtDerivOn` and now weak `d ∘ d = 0`, are all in place, so this layer is unblocked.
- **The Leibniz rule with smooth factors (§2.3).** This is `d(φ ∧ u) = dφ ∧ u ± φ ∧ du` for the weak `d`. Together with the duality formulation through `δ` and gluing over covers, it closes Layer 2; §3.3 and §7.3 need it.
- **Weight independence of the compactness property (§6.1).** The compactness property should hold for `d₀*` exactly when it holds for the `ε`-weighted adjoint. It is the last abstract piece of Layer 6, and §7.3 uses it to absorb the bi-Lipschitz weight.
- **Zero boundary values, density and the adjoints of `d` (§3.2–§3.4).** This means `HΛᵏ₀(Ω)`, Meyers–Serrin density for forms, and identifying the adjoint of `d` with the weak `δ` on `H*Λᵏ`. These are what turn §6.1 into §6.2's L² de Rham complex.
- **Pullback, traces and Picard's theorem (Layers 4, 5, 7).** All three are downstream of Layer 3. Traces and Green's formula also depend on GeometricMeasureTheory G6.

<!--tauceti-status:v1 {"roadmap":"SobolevDifferentialForms","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Leibniz rule with smooth factors (§2.3) and gluing over open covers","state":"partial"},{"id":"Layer 3","remaining":"zero boundary values, density, d as a closed operator with its adjoints, degree zero/top degree, divergence in degree n − 1 (§3.2–§3.6)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the L² de Rham complex of §6.2, waiting on §3.2–§3.4","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"e61438ba9654c49f7dbe214288478a96c9d52b85e7c6462428969fd170577182","roadmap":"SobolevDifferentialForms","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: SobolevDifferentialForms

This file documents the status of the SobolevDifferentialForms roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. §6.1, the abstract Hilbert-complex theory, is done, including weight independence. Layer 2 lacks only the Leibniz rule and gluing. Layer 3 has its definition of `WᵖΛᵏ(Ω)` and nothing beyond it. The L² de Rham complex, pullback, traces and Picard's theorem (§6.2 and Layers 4, 5, 7) have not begun.

### Named results

- **The abstract Hodge decomposition** — for closed, densely defined `d₀`, `d₁` with `range d₀ ≤ ker d₁`, the middle space is the orthogonal sum of the closure of `range d₀`, the harmonic space and the closure of `range d₁*` ([`LinearPMap.topologicalClosure_range_sup_harmonicSpace_sup_topologicalClosure_range_adjoint`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/HilbertComplex/Basic.html#LinearPMap.topologicalClosure_range_sup_harmonicSpace_sup_topologicalClosure_range_adjoint)).
- **The compactness property gives closed ranges and finite-dimensional harmonic spaces** — if `dom d₁ ∩ dom d₀*` with its graph norm embeds compactly, the ranges are closed ([`LinearPMap.CompactProperty.isClosed_range_right`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/HilbertComplex/Basic.html#LinearPMap.CompactProperty.isClosed_range_right)) and the harmonic space is finite dimensional ([`LinearPMap.CompactProperty.finiteDimensional_harmonicSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/HilbertComplex/Basic.html#LinearPMap.CompactProperty.finiteDimensional_harmonicSpace)).
- **Weight independence of the compactness property** — for bounded weights with a coercive quadratic form, the compactness property holds for one weight exactly when it holds for any other, so a weight can be dropped ([`LinearPMap.compactProperty_iff_of_coercive`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/HilbertComplex/Weight.html#LinearPMap.compactProperty_iff_of_coercive)).
- **Closed range as a Poincaré inequality** — a closed operator out of a Hilbert space has closed range exactly when `‖u‖ ≤ c ‖Tu‖` on its domain orthogonal to its kernel ([`LinearPMap.isClosed_range_iff_exists_norm_le_mul_norm`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/ClosedRange.html#LinearPMap.isClosed_range_iff_exists_norm_le_mul_norm)).
- **The weak exterior derivative by duality** — for locally integrable `u`, `w`, `du = w` weakly exactly when `∫ ⟪w, φ⟫ = ∫ ⟪u, δφ⟫` for all test forms `φ` ([`Orientation.hasWeakExtDerivOn_iff_integral_inner_codifferential`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/DifferentialForm/Duality.html#Orientation.hasWeakExtDerivOn_iff_integral_inner_codifferential)).

### Notable definitions and infrastructure

- **The spaces `WᵖΛᵏ(Ω)` and `HΛᵏ(Ω)`** ([`TauCeti.WpForm`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/DifferentialForm/Wp.html#TauCeti.WpForm), [`TauCeti.HForm`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/DifferentialForm/Wp.html#TauCeti.HForm)) form a Banach space under the graph norm, and at `p = 2` a Hilbert space with `⟪u, v⟫ + ⟪du, dv⟫`. The weak `d` is a bounded map into `WᵖΛᵏ⁺¹(Ω)` with `d ∘ d = 0`. This is the domain on which §6.2's de Rham complex will be built.
- **The weak exterior derivative** ([`TauCeti.HasWeakExtDerivOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/DifferentialForm/WeakExtDeriv.html#TauCeti.HasWeakExtDerivOn)) is unique almost everywhere, agrees with the classical `d` on `C¹` forms, squares to zero, and is produced by alternating a weak Fréchet derivative. On top of Gram-normed [covectors](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Covector.html#TauCeti.Covector) it is what makes every later layer possible.
- **The Hodge Laplacian of a Hilbert complex** ([`LinearPMap.hodgeLaplacian`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/HilbertComplex/Laplacian.html#LinearPMap.hodgeLaplacian)) is self-adjoint with kernel the harmonic space. Under the compactness property it has compact resolvent and [range the orthogonal complement of the harmonic space](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/HilbertComplex/Laplacian.html#LinearPMap.CompactProperty.range_hodgeLaplacian). That is the well-posedness §7.4 asks for, once the de Rham complex is known to have the compactness property.

### Roadmap coverage

Layer 1 is done. Layer 2 is partial. It has the definition, weak `d ∘ d = 0` and the duality formulation through `δ`, with a companion characterisation of the weak codifferential. The Leibniz rule with smooth factors (§2.3) and gluing over open covers are not in the tree index; restriction to smaller open sets is. Layer 3 is partial. §3.1 is done. The tree index shows nothing for zero boundary values, density, `d` as a closed operator with its adjoints, the identifications in degree zero and top degree, or divergence in degree `n − 1` (§3.2–§3.6). Layer 6 is partial: §6.1 is done and §6.2 has not begun. Layers 4, 5 and 7 are untouched.

## The frontier

- **Zero boundary values and density (§3.2, §3.3).** These are `WᵖΛᵏ₀(Ω)` as the closure of the test forms, extension by zero, and Meyers–Serrin density for forms. `TauCeti.WpForm` is now in place to build them on. Density needs the Leibniz rule.
- **The Leibniz rule with smooth factors and gluing (§2.3, §2.1).** This is `d(φ ∧ u) = dφ ∧ u ± φ ∧ du` for the weak `d`, and locality over open covers. Together they close Layer 2, and §3.3 and §7.3 use the Leibniz rule.
- **`d` as a closed operator and its adjoints (§3.4).** This means `d` as a `LinearPMap` with domain `WᵖΛᵏ(Ω)`, and identifying its adjoints with the weak `δ` on `H*Λᵏ` and `H*Λᵏ₀`. The new duality theorems for `d` and `δ` are the pointwise ingredient; §3.2 and §3.3 are prerequisites.
- **The L² de Rham complex (§6.2).** Once §3.4 lands, §6.1's abstract theory applies directly. Nothing further is missing on the abstract side.
- **Pullback, traces and Picard's theorem (Layers 4, 5, 7).** All three are downstream of Layer 3. Traces and Green's formula also depend on GeometricMeasureTheory G6.

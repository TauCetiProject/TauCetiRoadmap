<!--tauceti-status:v1 {"roadmap":"AutomorphicFormsOnReductiveGroups","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"adelic Schwartz convolution, density and integrable_height_rpow_neg; kFinite_equiv for T_sm; §0.6 right-translation specialization","state":"partial"},{"id":"Layer 1","remaining":"graded Leibniz rule and relative connecting maps; Koszul exactness for general pairs and Ext identification; §§1.2–1.3","state":"partial"},{"id":"Layer 2","remaining":"HC finite length, §§2.3–2.4, recGL, GL₂ unitary dual and Whittaker, Casselman–Wallach, full Dixmier–Malliavin, §§2.10–2.26","state":"partial"},{"id":"Layer 3","remaining":"spherical line bound, archimedean/global Flath, H(𝔤,K) tensor identification, SmoothAutomorphicForm, automorphic representations in §3.2","state":"partial"},{"id":"Layer 4","remaining":"§§4.1–4.4 and 4.7–4.8; in §4.5 positivity of the eigenvalue and level-one Hecke normalization","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"§7.2 cusp criterion, holomorphic forms as automorphic forms, cuspidal occurrences; §7.3 cohomological twist; §§7.1 and 7.5–7.8","state":"partial"}],"readme_sha":"e6b69965a74e4fa0ef20b086f74bd4e36af9644c42fcb8ac109ee3865d14556f","roadmap":"AutomorphicFormsOnReductiveGroups","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: AutomorphicFormsOnReductiveGroups

This file documents the status of the AutomorphicFormsOnReductiveGroups roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Complete: the `GL₂(ℝ)` classification, the analytic discrete series `D_n(μ)` for `n ≥ 2`, finite-adelic Flath, and the `GL₂` adelization with its Hecke comparison and differential equations. Layers 0–4 and 7 are partial. Layers 5 and 6 have not begun.

### Named results

- **Flath's theorem, finite-adelic form**: if almost all level Hecke algebras are commutative, an irreducible admissible representation of a restricted product of locally profinite groups is the restricted tensor product of its unique local factors, almost all unramified ([`exists_nonempty_equiv_restrictedTensor`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Tensor/Restricted/Flath.html#Representation.exists_nonempty_equiv_restrictedTensor)).
- **The classification of irreducible `(𝔤𝔩₂(ℂ), O(2))`-modules**: every such module is an explicit finite-dimensional model, an irreducible principal series or some `D_k(μ)` with `k ≥ 1`. The only coincidences are `k ↔ 2 − k` among principal series and the limit `k = 1` ([`gl2Finite_or_principalSeries_or_discreteSeries`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GL2/Classification/Basic.html#TauCeti.GKModule.IsCompatible.gl2Finite_or_principalSeries_or_discreteSeries)).
- **Irreducibility of the discrete series of `GL(2, ℝ)`**: for `n ≥ 2`, `D_n(μ)` is topologically irreducible, with multiplicity-one `SO(2)`-types ([`isTopologicallyIrreducible_gl2DiscreteSeries`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/DiscreteSeries/GL2/Irreducible.html#TauCeti.isTopologicallyIrreducible_gl2DiscreteSeries)).
- **Holomorphy is the lowering equation**: a function on `ℍ` with a smooth adelic lift `Φ` is holomorphic exactly when `LΦ = 0`. The raising formula and the Casimir eigenvalue `k(k−2)/4` come with it ([`lie_compactCartanY_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Adelization/DifferentialEquations.html#TauCeti.AdelicGL2.IsAdelicLift.lie_compactCartanY_eq_zero_iff)), on top of the [adelization isomorphism](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Adelization/Inverse.html#TauCeti.AdelicGL2.adelizeEquiv).
- **The Hecke comparison for `GL₂`**: for `p ∤ N`, `R_p φ_f = p^{1−k/2} φ_{T_p f}`, with nebentypus and at level `Γ₁(N)` ([`hecke_adelize`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Adelization/Hecke/Basic.html#TauCeti.AdelicGL2.hecke_adelize)). Diamond operators become inverse right translations.

### Notable definitions and infrastructure

- **Smoothing by adelic Schwartz functions.** [`smoothing`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/Smoothing/Basic.html#TauCeti.AdelicSchwartzFunction.smoothing) sends measurable functions of moderate growth to smooth functions of finite level, with uniform moderate growth at the same exponent. This is §0.5's engine, with integrability of a negative power of the height assumed.
- **Uniform moderate growth.** [`uniformModerateGrowth`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/UniformGrowth/Basic.html#TauCeti.adelicSmoothFunctions.uniformModerateGrowth) is the union of complete fixed-level, fixed-exponent stages. Translations, derivatives and the finite Hecke algebra act on it continuously.
- **Factorization of the finite adelic Hecke algebra.** Given an integral model, [`heckeAlgebraEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/AdelicPoints/HeckeAlgebra.html#TauCeti.IntegralModel.SIntegerModel.heckeAlgebraEquiv) identifies it with the restricted tensor product of the local Hecke algebras.

### Roadmap coverage

- **Layer 0 is partial.** §§0.1, 0.1a and 0.7 are done. §0.2 now has its LF topology. §0.5 has smoothing and the finite Hecke action, with integrability of the height assumed. §0.4 has uniform moderate growth, but not `kFinite_equiv` or a topology on the union. §0.3 lacks adelic Schwartz convolution, density of test functions and `integrable_height_rpow_neg`. §0.6 is done apart from specializing `invariantsHecke` to right translation.
- **Layer 1 is partial.** Relative cohomology is functorial and has cup products. The [relative standard complex is exact in positive degrees](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/StandardComplex/Exact.html#TauCeti.LieAlgebra.relativeStandardComplex_exactAt) when `H` has a complement that is a Lie subalgebra, which excludes a general `(𝔤, 𝔨)`. The Leibniz rule, relative connecting maps (only absolute ones exist), the Ext identification and §§1.2–1.3 were not found.
- **Layer 2 is partial.** §§2.1 and 2.5 are largely done, without `recGL`. §2.6 lacks the unitary dual and Whittaker models. Finite length, Casselman–Wallach, full Dixmier–Malliavin, §§2.3–2.4 and §§2.10–2.26 are missing.
- **Layer 3 is partial.** §3.4 is done, now including the factorization of the finite adelic test algebra. §3.5 has Flath with commutative Hecke algebras assumed. §3.1 has `classicalEquiv`, but growth needs a polynomial-reduction hypothesis and there is no `SmoothAutomorphicForm`. §3.3 has `H(𝔤, K)`, without the tensor identification. §3.2 has only its framework.
- **Layer 4 is partial.** It has Maass cusp forms for `Γ₀(N)` with Fourier expansions, but not eigenvalue positivity, Hecke normalization or §§4.1–4.4 and 4.7–4.8.
- **Layer 7 is partial.** §§7.2a and 7.4 are done, and §7.3 except the cohomological twist. §7.2 has growth and the differential equations, but lacks the cusp criterion, holomorphic forms as automorphic forms, and cuspidal occurrences. §§7.1 and 7.5–7.8 were not found.
- **Layers 5 and 6 are untouched.**

## The frontier

- **Volume estimate for the height (§0.3).** `∫ H^{−r} < ∞` via `KAK` would remove the integrability hypothesis from smoothing. Adelic Schwartz convolution and density of test functions also remain.
- **Holomorphic forms as automorphic forms (§7.2).** The differential and growth conditions are in place. Still needed: the cusp criterion by constant terms and the packaging as automorphic forms.
- **Global Flath (§§3.3, 3.5).** Still needed: `dim π_v^{K_v} ≤ 1` at hyperspecial level, which needs the Satake transform, and the identification `H(𝔤, K) ≃ U(𝔤) ⊗ R(K)` for the archimedean place.
- **Smooth automorphic forms (§3.1).** `T_sm` and the classical components exist. What remains is the `Z`-finite part, `kFinite_equiv` and the polynomial-reduction hypothesis.
- **Relative cohomology (§1.1).** Still needed: the graded Leibniz rule, relative connecting maps, and Koszul exactness for general pairs with the Ext identification.

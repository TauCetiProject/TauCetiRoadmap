<!--tauceti-status:v1 {"roadmap":"AutomorphicFormsOnReductiveGroups","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 adelic smooth functions, topology on adelic test functions, the Schwartz algebra and T_sm (§§0.2–0.4), §0.5; §0.6 right-translation case","state":"partial"},{"id":"Layer 1","remaining":"relative cup products and connecting maps; Koszul exactness and Ext identification; smooth cochains and van Est (§§1.2–1.3)","state":"partial"},{"id":"Layer 2","remaining":"HC finite length, §§2.3–2.4, recGL, GL₂ unitary dual and Whittaker, Casselman–Wallach, full Dixmier–Malliavin, §§2.10–2.26","state":"partial"},{"id":"Layer 3","remaining":"adelic test-algebra factorization, smooth automorphic vectors, archimedean Hecke algebra, spherical line bound, Flath's global theorem","state":"partial"},{"id":"Layer 4","remaining":"§§4.1–4.4 and 4.7–4.8; in §4.5 positivity of the eigenvalue and level-one Hecke normalization","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"§7.2 holomorphic identification, cusp_iff, raising/lowering and Casimir; §§7.1, 7.3 and 7.5–7.8","state":"partial"}],"readme_sha":"e6b69965a74e4fa0ef20b086f74bd4e36af9644c42fcb8ac109ee3865d14556f","roadmap":"AutomorphicFormsOnReductiveGroups","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: AutomorphicFormsOnReductiveGroups

This file documents the status of the AutomorphicFormsOnReductiveGroups roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two `GL₂(ℝ)` results are complete: the algebraic classification of irreducible admissible modules up to isomorphism, and the analytic discrete series `D_n(μ)`, `n ≥ 2`, with its irreducibility and `SO(2)`-types. Gårding's theorem, §7.4's algebraic modular forms and the `GL₂` adelic-lift predicate are also done. Layers 0–4 and 7 are partial. Adelic smooth and Schwartz spaces, Casselman–Wallach, Flath's global theorem and Layers 5 and 6 have not begun.

### Named results

- **The classification of irreducible `(𝔤𝔩₂(ℂ), O(2))`-modules** — an irreducible admissible compatible module is an explicit finite-dimensional model, an irreducible principal series, or some `D_k(μ)` with `k ≥ 1` ([`gl2Finite_or_principalSeries_or_discreteSeries`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GL2/Classification/Basic.html#TauCeti.GKModule.IsCompatible.gl2Finite_or_principalSeries_or_discreteSeries)). The only coincidences are between principal series at `k` and `2 − k` ([`exists_bijective_principalSeriesGKModuleHom_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GL2/Classification/Isomorphism.html#TauCeti.GKModule.exists_bijective_principalSeriesGKModuleHom_iff)), and between principal and discrete series at the limit `k = 1`.
- **Irreducibility of the discrete series of `GL(2, ℝ)`** — for `n ≥ 2` and every complex `μ`, the representation induced from the holomorphic discrete series and twisted by `|det|^{μ/2}` has no nontrivial closed invariant subspaces ([`isTopologicallyIrreducible_gl2DiscreteSeries`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/DiscreteSeries/GL2/Irreducible.html#TauCeti.isTopologicallyIrreducible_gl2DiscreteSeries)). Its `SO(2)`-weights are `|ℓ| ≥ n`, `ℓ ≡ n mod 2`, each with multiplicity one ([`finrank_rotationWeightSpace_gl2DiscreteSeries`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/DiscreteSeries/GL2/KType.html#TauCeti.finrank_rotationWeightSpace_gl2DiscreteSeries)).
- **The `GL₂` adelization is an isomorphism** — for open `J` with `det J ⊇ Ô^×`, functions on `ℍ` of level `J` and character `η` correspond linearly to functions on `GL₂(𝔸)` with the matching invariance, covariance and rotation type ([`adelizeEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Adelization/Inverse.html#TauCeti.AdelicGL2.adelizeEquiv)). Each such function has a unique adelic lift.
- **Gårding's theorem** — smooth vectors are dense in any strongly continuous representation of a Lie group on a complex Banach space ([`dense_lieSmoothVectors`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Garding.html#ContRepresentation.dense_lieSmoothVectors)).
- **Restricted tensor products are irreducible** — this is the local half of Flath's theorem ([`isIrreducible_restrictedTensor`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Tensor/Restricted/Irreducible.html#Representation.isIrreducible_restrictedTensor)).

### Notable definitions and infrastructure

- **Adelic test functions.** [`AdelicTestFunction`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/TestFunction/Adelic/Basic.html#TauCeti.AdelicTestFunction) is `C_c^∞(G) ⊗ C_c^∞(G_f)`, identified with compactly supported functions that are smooth at infinity and have a finite level. Its convolution, involution and idempotents give the algebra the global action needs.
- **The Fréchet space of smooth vectors.** Word seminorms make the smooth vectors complete and metrizable, independently of the basis ([`LieSmoothSpace`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/LieSmoothVector/Topology.html#ContRepresentation.LieSmoothSpace)).
- **Gross's model of level forms.** [Gross's rational model](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LevelForms/Rational.html#Representation.invariantsCoindEquivLevelForms) is identified with level forms, compatibly with Hecke operators.

### Roadmap coverage

- **Layer 0 is partial.** §§0.1a and 0.7 are done. §0.6 is done except its specialization to right translation. §0.2 has the convolution algebra of adelic test functions, but not its topology or its factorization over places. §0.4 has the [moderate-growth predicate](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/ModerateGrowth.html#TauCeti.HasModerateGrowth) with height change, but not `T_sm` or its seminorms. §0.3 has a rapid-decay predicate and the `2/r` check, but not the Schwartz algebra or `integrable_height_rpow_neg`. Nothing was found for §0.1 or §0.5.
- **Layer 1 is partial.** It has functorial relative cohomology and the relative standard complex, but not cup products, the Koszul resolution or van Est.
- **Layer 2 is partial.** §2.1 is largely done, and so is §2.5 apart from `recGL`. §2.6 has the algebraic classification and the analytic `D_n(μ)` for `n ≥ 2`, but not the unitary dual or the Whittaker classification. §2.2 lacks finite length. §2.7 lacks Casselman–Wallach, and Dixmier–Malliavin only holds along a single one-parameter subgroup. Nothing was found for §§2.3, 2.3a, 2.4 or 2.10–2.26.
- **Layer 3 is partial.** §3.4 is done except the factorization of the adelic test algebra. The spherical line bound, `flath` and §§3.1–3.3 were not found.
- **Layer 4 is partial.** It has Maass cusp forms for `Γ₀(N)` with Fourier expansions. Eigenvalue positivity, Hecke normalization and §§4.1–4.4 and 4.7–4.8 were not found.
- **Layer 7 is partial.** §7.4 is done. §7.2a is done except the Hecke and diamond comparisons. §7.2 has adelization, its inverse, the characters and the rotation type, but not the holomorphic theory. Nothing was found for §7.1 or §7.3, and §§7.5–7.8 are not established here.
- **Layers 5 and 6 are untouched.**

## The frontier

- **The holomorphic side of the adelization (§7.2).** What remains is cutting out holomorphic forms by `R(L)φ = 0`, the raising formula, the Casimir `k(k−2)/4` and the cusp criterion. The Hecke comparison of §7.3 follows.
- **A topology on adelic test functions (§0.2).** The algebra exists, but its topology and its description over places do not. Both feed §0.3 and the factorization in §3.4.
- **Dixmier–Malliavin (§2.7).** A smooth vector factors along one one-parameter subgroup ([`exists_eq_integral_lieExp_smul_sub`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/OneParameter/Factorization.html#ContRepresentation.exists_eq_integral_lieExp_smul_sub)). Iterating this over a basis is still open.
- **Finite length of Harish-Chandra modules (§2.2).** Still needed: finite length, admissibility of irreducibles, and the bound `dim Hom_K(σ, V) ≤ dim σ`.
- **Flath's global theorem (§3.5).** The bound `dim π_v^{K_v} ≤ 1` needs the Satake transform.

<!--tauceti-status:v1 {"roadmap":"AutomorphicFormsOnReductiveGroups","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"adelic Schwartz convolution, density and integrable_height_rpow_neg; topology on adelic test functions; T_sm; §0.5; §0.6 right-translation case","state":"partial"},{"id":"Layer 1","remaining":"graded Leibniz rule and connecting maps; Koszul exactness and Ext identification; smooth cochains and van Est (§§1.2–1.3)","state":"partial"},{"id":"Layer 2","remaining":"HC finite length, §§2.3–2.4, recGL, GL₂ unitary dual and Whittaker, Casselman–Wallach, full Dixmier–Malliavin, §§2.10–2.26","state":"partial"},{"id":"Layer 3","remaining":"spherical line bound, archimedean/global Flath, adelic test-algebra factorization, §§3.1 and 3.3, automorphic representations in §3.2","state":"partial"},{"id":"Layer 4","remaining":"§§4.1–4.4 and 4.7–4.8; in §4.5 positivity of the eigenvalue and level-one Hecke normalization","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"§7.2 holomorphic identification, cusp_iff, raising/lowering and Casimir; §§7.1, 7.3 and 7.5–7.8","state":"partial"}],"readme_sha":"e6b69965a74e4fa0ef20b086f74bd4e36af9644c42fcb8ac109ee3865d14556f","roadmap":"AutomorphicFormsOnReductiveGroups","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: AutomorphicFormsOnReductiveGroups

This file documents the status of the AutomorphicFormsOnReductiveGroups roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three results are complete: the `GL₂(ℝ)` classification of irreducible admissible modules, the analytic discrete series `D_n(μ)` for `n ≥ 2`, and Flath's factorization for restricted products of locally profinite groups. Gårding's theorem and the `GL₂` adelization are also done. Layers 0–4 and 7 are partial, and Layers 5 and 6 have not begun.

### Named results

- **Flath's theorem, finite-adelic form** — if almost all level Hecke algebras are commutative, an irreducible admissible representation of a restricted product of locally profinite groups over an algebraically closed field is the restricted tensor product of its local factors. Almost all factors are unramified, and the factors are unique ([`exists_nonempty_equiv_restrictedTensor`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Tensor/Restricted/Flath.html#Representation.exists_nonempty_equiv_restrictedTensor), [`nonempty_equiv_localFactor`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Tensor/Restricted/Flath.html#Representation.nonempty_equiv_localFactor)).
- **The classification of irreducible `(𝔤𝔩₂(ℂ), O(2))`-modules** — every such module is an explicit finite-dimensional model, an irreducible principal series or some `D_k(μ)` with `k ≥ 1`. The only coincidences are `k ↔ 2 − k` among principal series and the limit `k = 1` ([`gl2Finite_or_principalSeries_or_discreteSeries`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GL2/Classification/Basic.html#TauCeti.GKModule.IsCompatible.gl2Finite_or_principalSeries_or_discreteSeries)).
- **Irreducibility of the discrete series of `GL(2, ℝ)`** — for `n ≥ 2` and complex `μ`, `D_n(μ)` is topologically irreducible, with multiplicity-one `SO(2)`-types ([`isTopologicallyIrreducible_gl2DiscreteSeries`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/DiscreteSeries/GL2/Irreducible.html#TauCeti.isTopologicallyIrreducible_gl2DiscreteSeries)).
- **The `GL₂` adelization is an isomorphism** — for open `J` with `det J ⊇ Ô^×`, functions on `ℍ` of level `J` and character `η` correspond linearly to functions on `GL₂(𝔸)` with the matching transformation laws ([`adelizeEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Adelization/Inverse.html#TauCeti.AdelicGL2.adelizeEquiv)).
- **Gårding's theorem** — smooth vectors are dense in any strongly continuous Banach representation of a Lie group ([`dense_lieSmoothVectors`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/Integrated/Garding.html#ContRepresentation.dense_lieSmoothVectors)).

### Notable definitions and infrastructure

- **Smooth functions of finite level.** [`adelicSmoothFunctions`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Automorphic/SmoothFunction.html#TauCeti.adelicSmoothFunctions) on `G × G_f` carries right translation, the enveloping-algebra action and the rational-invariant subspace.
- **Adelic Schwartz functions.** [`AdelicSchwartzFunction`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/SchwartzFunction/Adelic/Basic.html#TauCeti.AdelicSchwartzFunction) is an LF space that is independent of the height up to polynomial equivalence. It contains the adelic test functions as its compactly supported elements.
- **Relative cup products.** The [cup product on relative cohomology](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Cohomology/Relative/Cup.html#TauCeti.LieModule.Cohomology.relativeCup) is natural in pairs and coefficients, and it has a `K`-equivariant form.

### Roadmap coverage

- **Layer 0 is partial.** §§0.1, 0.1a and 0.7 are done, and §0.6 is done except the right-translation case. §0.3 has the Schwartz spaces, their topology and operations, and convolution on the real group. It lacks adelic convolution, density of test functions and `integrable_height_rpow_neg`; integrability of the height is so far only a hypothesis. §0.2 has no topology on adelic test functions, §0.4 has moderate growth but not `T_sm`, and nothing was found for §0.5.
- **Layer 1 is partial.** Relative cohomology is functorial and has cup products. The Leibniz rule, connecting maps, the Koszul resolution and §§1.2–1.3 were not found.
- **Layer 2 is partial.** §2.1 is largely done, and so is §2.5 apart from `recGL`. §2.6 has the classification and `D_n(μ)`, but not the unitary dual or Whittaker models. Finite length (§2.2), Casselman–Wallach, full Dixmier–Malliavin, §§2.3–2.4 and §§2.10–2.26 are missing.
- **Layer 3 is partial.** §3.4 is done except the factorization of the adelic test algebra. §3.5 has Flath's theorem with commutative Hecke algebras assumed, but not the spherical bound or the archimedean and global version. §3.2 has only the commuting-action framework, and §§3.1 and 3.3 were not found.
- **Layer 4 is partial.** It has Maass cusp forms for `Γ₀(N)` with Fourier expansions. Eigenvalue positivity, Hecke normalization and §§4.1–4.4 and 4.7–4.8 were not found.
- **Layer 7 is partial.** §7.4 is done, and §7.2a is done except the Hecke comparisons. §7.2 lacks the holomorphic theory, and §§7.1, 7.3 and 7.5–7.8 were not found.
- **Layers 5 and 6 are untouched.**

## The frontier

- **Global Flath (§3.5).** The finite-adelic factorization is done. Still needed: `dim π_v^{K_v} ≤ 1` at hyperspecial level, which needs the Satake transform and would remove the commutativity hypothesis, and the archimedean place via §3.3.
- **Adelic Schwartz algebra (§0.3).** The space and its topology exist. What remains is convolution on the adelic space, density of test functions, and the volume bound `∫ H^{−r} < ∞` via `KAK`, which would discharge the integrability hypothesis.
- **Holomorphic side of the adelization (§7.2).** Still needed: holomorphic forms cut out by `R(L)φ = 0`, the raising formula, the Casimir eigenvalue `k(k−2)/4` and the cusp criterion.
- **Relative cohomology (§1.1).** Cup products exist. What remains is the graded Leibniz rule, connecting maps with the long exact sequence, and the Koszul resolution with its Ext identification.
- **Dixmier–Malliavin and finite length (§§2.2, 2.7).** Factorization is known only along one one-parameter subgroup. Finite length of Harish-Chandra modules has not been started.

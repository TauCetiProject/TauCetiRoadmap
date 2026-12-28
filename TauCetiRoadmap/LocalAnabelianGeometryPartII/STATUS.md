<!--tauceti-status:v1 {"roadmap":"LocalAnabelianGeometryPartII","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the inverse-limit Magnus algebra 𝒜_R(I), Lazard's isomorphism ℤ_p[[F]] ≅ 𝒜, and the class-two group law","state":"untouched"},{"id":"Layer 1","remaining":"1.0 coordinates, 1.2 Witt liftings, 1.3 decomposition and reciprocity basis, 1.4–1.6 Magnus algebra, σ(f) = f·e and the embedding ψ_f","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"f5435f5b53f982e4b2bca72b5d926b648c115f7bec46e8b19f962e9902136288","roadmap":"LocalAnabelianGeometryPartII","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: LocalAnabelianGeometryPartII

This file documents the status of the LocalAnabelianGeometryPartII roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only one milestone is proved: target 1.1, that `Γ_K(p)` is free pro-`p` in characteristic `p`. The rest of Layer 1 has not begun, and neither has anything in Layers 0 and 2–11. That includes the profinite Magnus algebra, the Magnus embedding, the ramification ideals, both forms of Theorem A, Deligne's truncated equivalence and Theorem B.

### Named results

- **Witt's theorem** — for any field `K` of characteristic `p`, `H²(G_K, 𝔽_p) = 0`, from the Artin–Schreier sequence and the vanishing of additive `H²` ([`subsingleton_cohomFp_two_absoluteGaloisGroup_of_charP`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/ArtinSchreier.html#TauCeti.subsingleton_cohomFp_two_absoluteGaloisGroup_of_charP)).
- **`cd_p Γ_K(p) ≤ 1` in characteristic `p`** — the roadmap's own target 1.1 statement. It follows from Witt's theorem because inflation to `Γ_K(p)` is injective in degree two ([`cohomologicalDimensionAt_absoluteGaloisGroupProP_le_one_of_charP`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/ArtinSchreier.html#TauCeti.cohomologicalDimensionAt_absoluteGaloisGroupProP_le_one_of_charP)).
- **Freeness of `Γ_K(p)`** — `Γ_K(p)` is topologically isomorphic to a free pro-`p` group on a subset converging to `1`, through the pointed Serre criterion ([`exists_convergesToOne_continuousMulEquiv_presentation_absoluteGaloisGroupProP_of_charP`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/ArtinSchreier.html#TauCeti.exists_convergesToOne_continuousMulEquiv_presentation_absoluteGaloisGroupProP_of_charP)). That the basis is countably infinite for a local field is not stated.
- **Vanishing of additive `H²` for Galois extensions** — the continuous `H²(Gal(L/K), L)` vanishes for every Galois `L/K`, finite or not, and in particular `H²(G_K, Kˢ) = 0` ([`subsingleton_H2_forcedDiscrete`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/AdditiveHilbert90.html#TauCeti.subsingleton_H2_forcedDiscrete)).

### Notable definitions and infrastructure

- **The Artin–Schreier sequence** `0 → 𝔽_p → L → L → 0` as a short exact sequence of discrete `G`-modules ([`artinSchreierShortExact`](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/ArtinSchreier.html#TauCeti.artinSchreierShortExact)). It applies whenever `x ↦ x^p − x` is onto, which holds on every separably closed field, perfect or not ([`IsSepClosed.pow_sub_self_surjective`](https://taucetiproject.org/docs/TauCeti/FieldTheory/IsSepClosed.html#IsSepClosed.pow_sub_self_surjective)).
- **Finite layers of infinite Galois groups**: the Galois group of the fixed field of an open normal subgroup `U` is the finite quotient by `U` ([`InfiniteGalois.quotientOpenNormalSubgroupEquiv`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/OpenSubgroup.html#InfiniteGalois.quotientOpenNormalSubgroupEquiv)). This is how statements about finite groups pass to continuous cohomology of profinite Galois groups. The same mechanism will be needed when 1.2 passes from finite extensions to `K(p)`.

### Roadmap coverage

Layer 1 is partial: 1.1 is done, and 1.0 (the coordinates `k((t)) ≅ K`), the Witt liftings `O_M(L)` of 1.2, the decomposition of `O(K)/(σ − id)O(K)` in 1.3, the Magnus algebra `𝒜_K` of 1.4, the solution of `σ(f) = f·e` and the Magnus embedding `ψ_f` were not found in the tree. Layer 0 is untouched. The finite-level truncated Magnus algebra exists, but GeometricTopology supplies it, not this roadmap. The inverse limit `𝒜_R(I)`, Lazard's isomorphism and `classTwoMul` were not found. Layers 2–11 are untouched: searches for the ramification ideals, the filtered conjugation theorems `exists_ringEquiv_conj_of_filtered_absoluteGaloisGroup(ProP)`, class-two nilpotent Artin–Schreier theory, the ramification functor and Deligne's truncations found nothing.

## The frontier

- **Coordinates and Witt liftings (1.0, 1.2)** — the isomorphism `k((t)) ≅ K` from a uniformizer and the Teichmüller section, then `O_M(L)` with its invariants and the surjectivity of `σ − id` on `O_M(K(p))`. The `M = 1` case is the Artin–Schreier surjectivity already in place.
- **The profinite Magnus algebra (0.1)** — the inverse limit of the truncated Magnus algebras over finite variable sets and word lengths, with its universal property and base change. Lazard's theorem (0.2) is built on it.
- **Witt–Artin–Schreier decomposition in Abrashkin's coordinates (1.3)** — `O(K)/(σ − id)O(K) = ℤ_p α₀ ⊕ ⊕̂ W(k) t^{−a}`, via FunctionFieldArithmetic's reduced Artin–Schreier–Witt representatives. Both 1.6 (b) and Layer 2 depend on it.
- **Countable basis for local fields (end of 1.1)** — the freeness result does not yet say that the basis is countably infinite when `K` is local, which the README derives from 1.3.
- **Deligne's truncated equivalence (Layer 10)** — independent of every other layer, so it can be started in parallel at any time.

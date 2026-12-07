<!--tauceti-status:v1 {"roadmap":"ArithmeticGaloisDuality","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R02.1","remaining":"discrete-Hom form for finitely generated C, continuous Hom from a profinite source, completed tensor and unbalanced products, the F.3 identification","state":"partial"},{"id":"Layer R02.2","remaining":"everything; waits on the arithmeticHochschildSerre supplier","state":"untouched"},{"id":"Layer R02.3","remaining":"localisation maps, rest of function-field class-field inputs, S-idele class formation, locally trivial classes, Kummer applications","state":"partial"},{"id":"Layer R02.4","remaining":"Tate duality for class formations, local terms, Poitou-Tate, Euler characteristic, Grunwald-Wang","state":"partial"},{"id":"Layer D7","state":"untouched"},{"id":"Layer R02.5","state":"untouched"},{"id":"Layer D8","state":"untouched"},{"id":"Layer R02.6","remaining":"Taylor-Wiles local cohomology, group-theoretic input, dual-Selmer killing, auxiliary sets, determinant twists","state":"partial"}],"readme_sha":"9492132ade3a9fd8a7bbe75f9593ea6e123423efe8fd0044c0ba12feac9de584","roadmap":"ArithmeticGaloisDuality","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: ArithmeticGaloisDuality

This file documents the status of the ArithmeticGaloisDuality roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** R02.1 (compact, lattice and torsion coefficients) is mostly built, now including the splitting torsor. R02.3 has `G_{K,S}`, Hermite's theorem and finiteness of `H¹`. R02.4 and R02.6 each have one step. Hochschild–Serre, Poitou–Tate duality, the derived layer, Selmer duality and adjoint lifts have not begun.

### Named results

- **Tate's inverse-limit theorem** — for a surjective tower of discrete `G`-modules, `0 → lim¹ Hⁿ → Hⁿ⁺¹(G, lim T) → lim Hⁿ⁺¹ → 0` is exact, and cohomology commutes with the limit when the earlier groups are finite ([`milnorShortComplex_shortExact`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/InverseLimit/Milnor.html#TauCeti.ContinuousCohomology.milnorShortComplex_shortExact)).
- **The connecting map is cup product with the splitting class** — Harpaz–Wittenberg's Lemma 5.5. Take a sequence `0 → A → B → C → 0` of discrete modules that splits additively. Its connecting map is `x ↦ [γ] ⌣ x`, where `[γ] ∈ H¹(G, Hom_pt(C, A))` is the class of the torsor of additive sections. This holds in every degree ([`delta_eq_cup_splittingClass`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SplittingTorsor/ConnectingMap.html#TauCeti.ContCohomology.DiscreteShortExact.delta_eq_cup_splittingClass)).
- **Rationalisation of lattice cohomology** — `Hⁱ(G, T) ⊗ ℚ_p ≅ Hⁱ(G, V)` ([`rationalizationEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Coefficients/Localization/Padic/Basic.html#TauCeti.ContinuousCohomology.rationalizationEquiv)). In addition, the cohomology of the discrete quotient `W = V/T` is [the colimit of the cohomology of the `T/pⁿT`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Coefficients/Localization/Padic/Quotient.html#TopRep.isColimitContinuousCohomologyQuotientPowTorsionBy).
- **Hermite's theorem and finiteness of `H¹(G_{K,S}, M)`** — for finite `S`, only finitely many extensions of bounded degree are unramified outside `S` ([`finite_unramifiedOutside_of_finrank_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RestrictedRamification/Basic.html#TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le)). So `H¹(G_{K,S}, M)` is finite for every finite discrete `M` ([`finite_H1_galoisGroupS`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RestrictedRamification/Cohomology.html#TauCeti.RestrictedRamification.finite_H1_galoisGroupS)). The examples show that both the degree bound and the finiteness of `S` are needed.
- **The archimedean adjoint dimensions** — this is the archimedean term in Calegari–Geraghty's numerical coincidence. When every complex conjugation is balanced, `Σ_{v|∞} h⁰(ad⁰) = [F : ℚ] n(n − 1)/2 + l₀`, proved without dividing by `n` ([`sum_finrank_invariants_adRepresentation_add_nrComplexPlaces_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/InfinitePlace/AdjointInvariants.html#TauCeti.sum_finrank_invariants_adRepresentation_add_nrComplexPlaces_mul)). It is stated for an abstract representation with one chosen involution per real place.

### Notable definitions and infrastructure

- **`K_S` and `G_{K,S}`** ([`maxUnramifiedOutside`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RestrictedRamification/Basic.html#TauCeti.RestrictedRamification.maxUnramifiedOutside), [`galoisGroupS`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RestrictedRamification/Basic.html#TauCeti.RestrictedRamification.galoisGroupS)) — every duality statement in the roadmap is about these. Representations unramified outside `S` [descend to `G_{K,S}`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GlobalRamification/RestrictedRamification.html#TauCeti.ContinuousRep.isUnramifiedOutside_iff_exists_res_eq).
- **Topologically short exact sequences** ([`TopShortExact`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/ExactCochains/Basic.html#CategoryTheory.ShortComplex.TopShortExact)) — these give long exact sequences for non-discrete coefficients.
- **The splitting class** ([`splittingClass`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SplittingTorsor/ConnectingMap.html#TauCeti.ContCohomology.DiscreteShortExact.splittingClass)) — it is built on the [pointwise `Hom`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/InternalHom/Pointwise.html#TauCeti.PointwiseHom) with its topology of pointwise convergence, so it needs no finiteness hypothesis on `C`. It [vanishes exactly when an equivariant section exists](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SplittingTorsor/ConnectingMap.html#TauCeti.ContCohomology.DiscreteShortExact.splittingClass_eq_zero_iff).

### Roadmap coverage

**R02.1 is partial.** Done:
- Tate's inverse-limit theorem
- the long exact sequences
- the lattice, rational and `V/T` comparisons
- the pointwise `Hom`
- the splitting torsor and its cup-product formula

Still missing:
- the discrete-`Hom` restatement for finitely generated `C`, which these results do not establish
- the cup product with continuous `Hom` from a profinite source
- completed tensor products and unbalanced cochain products
- the §F.3 identification

**R02.3 is partial.** Done:
- `G_{K,S}` with its examples
- Hermite's theorem
- finiteness of `H¹`
- the completed `S`-units
- the function-field idele degree
- finiteness of the function-field `S`-class group

Still open:
- localisation maps
- the rest of the function-field class-field inputs
- the `S`-idele class formation
- locally trivial classes
- the Kummer applications

**R02.4 is partial.** Only uniform vanishing of cocycles of bounded exponent is done.

**R02.6 is partial.** Only the archimedean adjoint dimensions are done.

**Untouched:** R02.2, D7, R02.5 and D8.

## The frontier

- **The rest of R02.1.4** — the discrete-`Hom` form of the cup-product formula for finitely generated `C`, then the continuous `Hom_cts(P, A)` from a profinite source with its cup product and `H¹(H, A) ≅ Hom_cts(H^ab, A)`.
- **Localisation maps for `G_{K,S}`** — `loc_v` into continuous cohomology at finite places and Tate cohomology at archimedean ones, with the unramified subgroups. This is the last open piece of R02.3.1.
- **Function-field class-field inputs** — the `S`-class group is now finite. Still needed are surjectivity of the degree (F. K. Schmidt), compactness of the degree-zero idele classes, the `S`-unit exact sequence and the `G_{F,S}` API.
- **The `S`-idele class formation** — `S`-ideles, `(G_S, C_S)` as a class formation, and its reciprocity map. This leads to Tate's duality for class formations and then to Poitou–Tate in R02.4.
- **Hochschild–Serre (R02.2)** — blocked on NoncommutativeAndEquivariantIwasawa §F.3's `arithmeticHochschildSerre`. R02.6's group-theoretic input to Taylor–Wiles primes also waits on it, through the five-term sequence.

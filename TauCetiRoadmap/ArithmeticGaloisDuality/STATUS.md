<!--tauceti-status:v1 {"roadmap":"ArithmeticGaloisDuality","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R02.1","remaining":"cup product with Hom_cts(P, A), H¹(H, A) ≅ Hom_cts(H^ab, A), completed tensor and unbalanced products, the §F.3 identification","state":"partial"},{"id":"Layer R02.2","remaining":"everything; waits on the arithmeticHochschildSerre supplier","state":"untouched"},{"id":"Layer R02.3","remaining":"localisation maps, rest of function-field class-field inputs, S-idele class formation, locally trivial classes, Kummer applications","state":"partial"},{"id":"Layer R02.4","remaining":"Tate duality for class formations, local terms, Poitou-Tate, Euler characteristic, Grunwald-Wang","state":"partial"},{"id":"Layer D7","state":"untouched"},{"id":"Layer R02.5","state":"untouched"},{"id":"Layer D8","state":"untouched"},{"id":"Layer R02.6","remaining":"Taylor-Wiles local cohomology, group-theoretic input, dual-Selmer killing, auxiliary sets, determinant twists","state":"partial"}],"readme_sha":"4b54f3465740d3bd42de24afc10df155979116a9664fba364480a2a29151db75","roadmap":"ArithmeticGaloisDuality","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: ArithmeticGaloisDuality

This file documents the status of the ArithmeticGaloisDuality roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** R02.1 (compact, lattice and torsion coefficients) is mostly built. The splitting-torsor milestone is complete in both its pointwise and its discrete form, and the continuous `Hom` from a compact source has begun. R02.3 has `G_{K,S}`, Hermite's theorem and finiteness of `H¹`. R02.4 and R02.6 each have one step. Hochschild–Serre, Poitou–Tate duality, the derived layer, Selmer duality and adjoint lifts have not begun.

### Named results

- **Tate's inverse-limit theorem** — for a surjective tower of discrete `G`-modules, `0 → lim¹ Hⁿ → Hⁿ⁺¹(G, lim T) → lim Hⁿ⁺¹ → 0` is exact, and cohomology commutes with the limit when the earlier groups are finite ([`milnorShortComplex_shortExact`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/InverseLimit/Milnor.html#TauCeti.ContinuousCohomology.milnorShortComplex_shortExact)).
- **The connecting map is cup product with the splitting class** — this is Harpaz–Wittenberg's Lemma 5.5. Take a sequence `0 → A → B → C → 0` of discrete modules that splits additively. In every degree, its connecting map is `x ↦ [γ] ⌣ x`, where `[γ]` is the class of the torsor of additive sections. The general form puts `[γ]` in `H¹(G, Hom_pt(C, A))` ([`delta_eq_cup_splittingClass`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SplittingTorsor/ConnectingMap.html#TauCeti.ContCohomology.DiscreteShortExact.delta_eq_cup_splittingClass)). For finitely generated `C`, the printed form uses the discrete `Hom(C, A)` ([`delta_eq_cup_discreteSplittingClass`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/SplittingTorsor/FinitelyGenerated.html#TauCeti.ContCohomology.DiscreteShortExact.delta_eq_cup_discreteSplittingClass)).
- **Rationalisation of lattice cohomology** — `Hⁱ(G, T) ⊗ ℚ_p ≅ Hⁱ(G, V)` ([`rationalizationEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Coefficients/Localization/Padic/Basic.html#TauCeti.ContinuousCohomology.rationalizationEquiv)). The cohomology of `W = V/T` is also [the colimit of the cohomology of the `T/pⁿT`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Coefficients/Localization/Padic/Quotient.html#TopRep.isColimitContinuousCohomologyQuotientPowTorsionBy).
- **Hermite's theorem and finiteness of `H¹(G_{K,S}, M)`** — for finite `S`, only finitely many extensions of bounded degree are unramified outside `S` ([`finite_unramifiedOutside_of_finrank_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RestrictedRamification/Basic.html#TauCeti.RestrictedRamification.finite_unramifiedOutside_of_finrank_le)). It follows that `H¹(G_{K,S}, M)` is finite for every finite discrete `M` ([`finite_H1_galoisGroupS`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RestrictedRamification/Cohomology.html#TauCeti.RestrictedRamification.finite_H1_galoisGroupS)).
- **The archimedean adjoint dimensions** — this is the archimedean term in Calegari–Geraghty's numerical coincidence. When every complex conjugation is balanced, `Σ_{v|∞} h⁰(ad⁰) = [F : ℚ] n(n − 1)/2 + l₀` ([`sum_finrank_invariants_adRepresentation_add_nrComplexPlaces_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/InfinitePlace/AdjointInvariants.html#TauCeti.sum_finrank_invariants_adRepresentation_add_nrComplexPlaces_mul)). It is stated for an abstract representation with one chosen involution per real place, so it is not yet attached to Galois decomposition groups.

### Notable definitions and infrastructure

- **`K_S` and `G_{K,S}`** ([`maxUnramifiedOutside`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RestrictedRamification/Basic.html#TauCeti.RestrictedRamification.maxUnramifiedOutside), [`galoisGroupS`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RestrictedRamification/Basic.html#TauCeti.RestrictedRamification.galoisGroupS)) — every duality statement in the roadmap is about these. Representations unramified outside `S` [descend to `G_{K,S}`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GlobalRamification/RestrictedRamification.html#TauCeti.ContinuousRep.isUnramifiedOutside_iff_exists_res_eq).
- **Topologically short exact sequences** ([`TopShortExact`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/ExactCochains/Basic.html#CategoryTheory.ShortComplex.TopShortExact)) — these give long exact sequences for coefficients that are not discrete.
- **The continuous `Hom` from a compact source** ([`ContinuousInternalHom`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupAction/InternalHom/Continuous.html#TauCeti.ContinuousInternalHom)) — `Hom_cts(P, A)` with the compact-open topology and the conjugation action. It is a discrete module with jointly continuous action, and evaluation is [a coefficient pairing](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Coefficients/ContinuousInternalHom.html#TauCeti.ContinuousInternalHom.evalTopPairing). This is the input for pairing compact coefficients with their discrete duals.

### Roadmap coverage

**R02.1 is partial.** Done:
- Tate's inverse-limit theorem
- the long exact sequences
- the lattice, rational and `V/T` comparisons
- all of R02.1.4's pointwise-`Hom` and splitting-torsor milestones, including the discrete form for finitely generated `C`
- `Hom_cts(P, A)` as a discrete module with its evaluation pairing

Still missing:
- the cup product formed with that pairing, and `H¹(H, A) ≅ Hom_cts(H^ab, A)`
- completed tensor products and unbalanced cochain products (R02.1.5)
- the §F.3 identification

**R02.3 is partial.** Done:
- `G_{K,S}`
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

- **Finishing R02.1.4** — the cup product `Hⁱ(Γ, P) × Hʲ(Γ, Hom_cts(P, A)) → H^{i+j}(Γ, A)` with its Leibniz rule. After that comes `H¹(H, A) ≅ Hom_cts(H^ab, A)` as `G/H`-modules. The cup product needs the comparison with the canonical carrier for compact coefficients (PerfectoidTowers §P9.0).
- **Localisation maps for `G_{K,S}`** — `loc_v` into continuous cohomology at finite places and Tate cohomology at archimedean ones, together with the unramified subgroups. This is the last open piece of R02.3.1.
- **Function-field class-field inputs** — still needed:
  - surjectivity of the degree (F. K. Schmidt)
  - compactness of the degree-zero idele classes
  - the `S`-unit exact sequence
  - the `G_{F,S}` API
- **The `S`-idele class formation** — `S`-ideles, `(G_S, C_S)` as a class formation, and its reciprocity map. This leads to Tate's duality for class formations and then to Poitou–Tate in R02.4.
- **Hochschild–Serre (R02.2)** — blocked on NoncommutativeAndEquivariantIwasawa §F.3's `arithmeticHochschildSerre`. R02.6's group-theoretic input to Taylor–Wiles primes also waits on it, through the five-term sequence.

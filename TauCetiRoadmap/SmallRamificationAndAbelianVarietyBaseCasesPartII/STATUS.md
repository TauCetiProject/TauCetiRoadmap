<!--tauceti-status:v1 {"roadmap":"SmallRamificationAndAbelianVarietyBaseCasesPartII","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the 7-adic realization of §0.2 and the negative check that y²=x³−x lacks Witt good reduction at 2","state":"partial"},{"id":"Layer 1","remaining":"§1.1 is done; torsion period solutions J(M,E) and unique lifting, then the period comparison and ramification bound (§§1.2–1.8)","state":"partial"},{"id":"Layer 2","remaining":"§2.2 and the global Minkowski step exist; the category C₇[0,3], the local devissage of §§2.3–2.7 and the rational filtration of §2.8","state":"partial"},{"id":"Layer 3","remaining":"only the abstract purity step exists; §3.1 for étale cohomology (needs §§0.2, 2.8), then Hodge vanishing §3.2 and §3.3","state":"partial"},{"id":"Layer 4","remaining":"the K3 obstruction and the Hodge computation for projective space; only its everywhere good reduction exists","state":"untouched"}],"readme_sha":"b9b732b9dea6943079246f98ce9112be94124492e09ed8bfcc496c0bd338633b","roadmap":"SmallRamificationAndAbelianVarietyBaseCasesPartII","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: SmallRamificationAndAbelianVarietyBaseCasesPartII

This file documents the status of the SmallRamificationAndAbelianVarietyBaseCasesPartII roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations are spread across Layers 0–2. Witt good reduction from §0.1 has its full API and the projective-space check. §1.1, Fontaine's truncated valuation ring as a filtered Frobenius object, is finished. Layer 2 has the character filtration of §2.2, the purity argument that Layer 3 will run on it, and now Minkowski's theorem in the Galois form that §§2.3 and 2.6 use. Nothing has yet been proved about seven-adic cohomology, torsion period solutions, the ramification bound, the finite crystalline category at seven, the rational filtration, Hodge vanishing or K3 surfaces.

### Named results

- **Projective space has everywhere Witt good reduction** — for a finite-dimensional ℚ-vector space V, Proj(Sym V) is the generic fibre of projective space over ℤ, so it has Witt good reduction at every prime ([`hasEverywhereWittGoodReduction_proj`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveSpectrum/WittGoodReduction.html#TauCeti.SymmetricAlgebra.hasEverywhereWittGoodReduction_proj)).
- **Good reduction of Weierstrass models** — an integral Weierstrass equation whose discriminant is prime to p has Witt good reduction at p ([`hasWittGoodReductionAt_projModelOver_map`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Scheme/WittGoodReduction.html#WeierstrassCurve.hasWittGoodReductionAt_projModelOver_map)).
- **Purity kills graded pieces** — if ρ(g) is pure of weight w and χ(g) is a Weil number of weight −2, the i-th graded piece of the character filtration vanishes unless w = −2i. With an exhaustive filtration, a pure representation of weight −2j has G acting through χʲ on the whole space ([`charFiltration_succ_eq_of_isPure`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/Filtration/Purity.html#Representation.charFiltration_succ_eq_of_isPure), [`apply_eq_pow_smul_of_isPure`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/Filtration/Purity.html#Representation.apply_eq_pow_smul_of_isPure)).
- **Minkowski's theorem for Galois representations** — a continuous representation of G_ℚ on a Hausdorff module is unramified at every finite prime exactly when it is trivial ([`ramificationSet_eq_empty_iff_rat`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/GlobalRamification/Rat.html#TauCeti.ContinuousRep.ramificationSet_eq_empty_iff_rat)).
- **Characters of G_ℚ are determined on inertia** — two continuous characters that agree on every inertia group are equal. This removes the possible unramified twist in §2.6 ([`monoidHom_eq_of_eqOn_inertiaGroup_rat`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RestrictedRamification/Inertia.html#TauCeti.GaloisRep.monoidHom_eq_of_eqOn_inertiaGroup_rat)).

### Notable definitions and infrastructure

- **Witt good reduction** — a ℚ-scheme has [Witt good reduction at p](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GoodReduction/Witt.html#TauCeti.AlgebraicGeometry.HasWittGoodReductionAt) when, after base change to Frac W(F̄ₚ), it is the generic fibre of a smooth proper W(F̄ₚ)-scheme.
- **The truncated valuation ring as a filtered Frobenius module** — [A(E) = O(E)/b(E)](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/PeriodTruncation/FilteredFrobeniusModule.html#Valuation.PeriodTruncation.filteredFrobeniusModule), with its period filtration supported in [0, r], the divided Frobenius xᵖ/(−p)ⁱ, and functoriality along valuation-compatible field maps. It is the target object for the period solutions J(M,E) of §1.2.
- **The character filtration** — [Fontaine's descending filtration](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/Filtration/Basic.html#Representation.charFiltration) by the twists χ³, χ², χ, 1, together with tools for lifting exhaustion from finite levels to a separated lattice. It is the common carrier for §§2.7, 2.8 and 3.1.

### Roadmap coverage

Layer 0 is partial. §0.1's API, ℙⁿ via its ℤ-model and the positive elliptic check at 3 are present. The negative check at 2 is missing, and nothing for the 7-adic realization of §0.2 is in the tree. Layer 1 is partial: §1.1 is done, and §§1.2–1.8 have not started. Layer 2 is partial. §2.2 is done, along with lattice-limit tools for §2.8 and the global Minkowski step of §§2.3 and 2.6. The category C₇[0,3] of §2.1, the local halves of §§2.3–2.6, the exhaustion of §2.7 and the rational theorem of §2.8 do not exist. Layer 3 is partial only in a narrow sense: its purity step exists as abstract linear algebra, but nothing has been proved about étale or Hodge cohomology. Layer 4 is untouched apart from the good-reduction half of the projective-space example.

## The frontier

- **Torsion period solutions (§§1.2–1.3)** — define J(M,E) = Hom(M, A(E)) for Fontaine–Laffaille modules killed by p, with the exact-solution sets and their transport along embeddings, and prove that truncated solutions lift uniquely. The target object A(E) is ready.
- **The finite crystalline category at seven (§2.1)** — package finite 7-primary Galois modules that are unramified outside 7 and Fontaine–Laffaille at 7 with weights in [0,3], closed under subquotients and sums. This depends on the supplier's local Fontaine–Laffaille results. Once it exists, the Minkowski step already in place finishes the global half of §§2.3 and 2.6.
- **The rational filtration (§2.8)** — choose compatible witnesses across finite levels and supply the finite exhaustion of §2.7. The purity lemmas then reduce §3.1 to the realization inputs of §0.2.
- **The negative elliptic check (§0.1)** — show that y²=x³−x does not have Witt good reduction at 2, using Néron–Ogg–Shafarevich from EllipticCurves Layer 4.
- **The 7-adic realization (§0.2)** — blocked on étale cohomology foundations, proper smooth crystalline comparison over Witt rings and purity from DeligneWeightsAndPurity.

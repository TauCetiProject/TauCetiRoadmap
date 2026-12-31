<!--tauceti-status:v1 {"roadmap":"StableSetsOfPrimes","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.4 done; almost inclusion and pull-back lemmas (§0.1), P_m and the transfer formula (§0.2), the Galois case (§0.3), almost Chebotarev sets (§0.5)","state":"partial"},{"id":"Layer 1","remaining":"stabilizing and persisting fields, stable and sharply p-stable sets, Prop. 2.8, persistence of Chebotarev sets","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"9689d70e76594057feb9f010d41c1b74492ad161d8f32a5b9badd2fd2c1ebd60","roadmap":"StableSetsOfPrimes","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: StableSetsOfPrimes

This file documents the status of the StableSetsOfPrimes roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is under way. The density of a Chebotarev set pulled back to a finite extension (§0.4) is proved with its checks, but the general machinery of almost inclusion, splitting counts and the transfer formula has not been built. Layers 1–4 have not begun: the tree index contains no stabilizing or persisting fields, no stable sets, no `K_S^R` and none of Ivanov's Hasse, Grunwald–Wang or Riemann existence theorems.

### Named results

- **Ivanov's density of pulled-back Chebotarev sets** — for `M/K` finite Galois and `L/K` finite, the primes of `L` above `P_{M/K}(σ)` have density `#(C(σ) ∩ Gal(M/M∩L)) / #Gal(M/M∩L)` (Ivanov 2016, Prop. 3.3): [`hasDirichletDensity_primesAbove_frobeniusPrimeSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Density/PrimesAbove.html#NumberField.Chebotarev.hasDirichletDensity_primesAbove_frobeniusPrimeSet).
- **Positivity of the pulled-back density** — the pull-back has positive density exactly when the class meets `Gal(M/M∩L)`, the criterion that will decide persistence of Chebotarev sets in §1.5: [`dirichletDensity_primesAbove_frobeniusPrimeSet_pos_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Density/PrimesAbove.html#NumberField.Chebotarev.dirichletDensity_primesAbove_frobeniusPrimeSet_pos_iff).
- **Completely split primes in a finite extension** — the primes of `L` above `cs(M/K)` have density `1/[M : M∩L]`, the density behind the README's remark that sets containing `cs(M/K)` are persistent: [`hasDirichletDensity_primesAbove_frobeniusPrimeSet_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/Density/PrimesAbove.html#NumberField.Chebotarev.hasDirichletDensity_primesAbove_frobeniusPrimeSet_one).

### Notable definitions and infrastructure

- **Frobenius along a change of base field**: for `H ⊆ L` over `F ⊆ K`, restricting the Frobenius of an unramified prime of `K` gives the Frobenius below, raised to the residue degree. This is the "Frobenius of a restriction" step of §0.4, and it will serve any later comparison of Chebotarev sets in towers: [`map_restrictRestrictAlgEquivMapHom_eq_pow_inertiaDeg`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Chebotarev/FrobeniusPrimeSet.html#NumberField.Chebotarev.map_restrictRestrictAlgEquivMapHom_eq_pow_inertiaDeg).
- **Restriction from a compositum**: the image of `Gal(H⊔K/K)` in `Gal(H/F)` is the subgroup fixing `H ∩ K`. This identifies the group `Gal(M/M∩L)` that appears in every density formula of §§0.4 and 1.5: [`range_restrictRestrictAlgEquivMapHom_sup`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/Compositum.html#IntermediateField.range_restrictRestrictAlgEquivMapHom_sup).

### Roadmap coverage

Layer 0 is partial. §0.4 is done, including its `ℚ(√2)` and `ℚ(i)` checks ([over `ℚ(√2)`](https://taucetiproject.org/docs/TauCeti/Examples/NumberTheory/Chebotarev/PrimesAbove.html#TauCeti.PrimesAboveExample.hasDirichletDensity_primesAbove_adjoin_sqrt_two)). The supplier library already gives invariance of densities and density bounds under symmetric differences of density zero, monotonicity in the set, and density zero for finite sets. The roadmap's own items are still missing: almost inclusion `⊂~` as a relation, the behaviour of pull-backs under unions, intersections and towers (§0.1), the splitting counts `P_m(L/K)` and the transfer formula for arbitrary sets of primes (§0.2), the Galois-case formula and degree bounds (§0.3), and almost Chebotarev sets (§0.5). Layers 1, 2, 3 and 4 are untouched. Searches for stabilizing or persisting fields, `K_S^R`, `H¹_*` and the named Layer 1–4 targets turned up nothing.

## The frontier

- **The transfer formula (§0.2)** — `P_m(L/K)` as a union of Chebotarev sets, and the prime-sum identity `Σ_{S_L} = Σ_m m·Σ_{S∩P_m} + O(1)` with its consequences for lower and upper bounds. The supplier's fibre-count lemma `primeIdealZetaSum_eq_mul_of_card_fiber` is the expected starting point. Stability arguments in Layer 2 need the formula for arbitrary `S`, not only for Chebotarev sets.
- **The Galois case and degree bounds (§0.3)** — `δ_L(S) = [L:K]·δ_K(S ∩ cs(L/K))`, the bound `[L:K]·b` for upper densities, and preservation of density `0` and `1`. Prop. 2.8 in §1.4 rests on these.
- **Almost inclusion and almost Chebotarev sets (§§0.1, 0.5)** — the relations `⊂~` and `≃~` with pull-back compatibility. Most of the density invariance needed is already in the supplier library, so what remains is packaging and the pull-back lemmas.
- **Stabilizing and persisting fields (§1.1)** — `IsStabilizing` and `IsPersisting` are not yet defined. Once they are, §1.5's persistence of Chebotarev sets (Cor. 3.4) follows from the §0.4 results already proved.
- **Restricted ramification with splitting (§3.1)** — `K_S^R` and `G_{K,S}^R` are not yet defined. This is needed for all of Layers 3–4, and it relies on ArithmeticGaloisDuality's `maxUnramifiedOutside`.

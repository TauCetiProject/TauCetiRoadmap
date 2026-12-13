<!--tauceti-status:v1 {"roadmap":"HochschildHomologyAndHKR","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"HH^n as cohomology of the cochain complex, cochain functoriality, long exact sequences (§1.4), R-linear structure (§1.5)","state":"partial"},{"id":"Layer 2","remaining":"the normalisation homotopy equivalences for chains and cochains","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","remaining":"graded-algebra packaging of HH^•(A,A), normalised cochains closed under cup, Yoneda comparison (§§5.3–5.4)","state":"partial"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","remaining":"evaluation pairing (§§7.1–7.2), the HKR maps and the n! class identity of §7.5","state":"partial"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"}],"readme_sha":"21b1a9a7b6bb336fb40faddc17e1afc656473cc9d0d56486eb6bc17be148b009","roadmap":"HochschildHomologyAndHKR","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: HochschildHomologyAndHKR

This file documents the status of the HochschildHomologyAndHKR roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two Hochschild complexes with bimodule coefficients exist, the cup product on `HH^•(A, A)` is associative and unital, and the first HKR ingredients (polyvector fields, their duality with forms, the determinant cocycle) are in place. Every layer that has been touched is partial. No HKR theorem, polynomial computation or `Ext`/`Tor` comparison is established in the supplied material. This is the first report, so layers that nothing in this window touches cannot be judged.

### Named results

- **Hochschild homology of the base ring**: `HH₀(k, k) ≅ k` ([`hochschildHomologyBaseRingZeroIso`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/BaseRing.html#TauCeti.hochschildHomologyBaseRingZeroIso)) and `HHₙ(k, k) = 0` for `n ≥ 1` ([`isZero_hochschildHomology_baseRing_succ`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/BaseRing.html#TauCeti.isZero_hochschildHomology_baseRing_succ)), the roadmap's first check that the wrap-around face is right.
- **The Leibniz rule for the cup product**: `δ(f ∪ g) = δf ∪ g + (−1)ᵖ f ∪ δg` for a `p`-cochain `f` with values in `A` ([`hochschildBimoduleCoboundary_hochschildCupProduct`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/CupProduct.html#TauCeti.hochschildBimoduleCoboundary_hochschildCupProduct)).
- **Associativity of the cup product on cohomology**: the product of classes in `HH^•(A, A)` is associative ([`hochschildBimoduleCohomology.cup_assoc`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/CupProduct.html#TauCeti.hochschildBimoduleCohomology.cup_assoc)), with the class of `1` as a two-sided unit.
- **The determinant cocycle**: for derivations `D₁, …, Dₙ` of a commutative algebra, `(r₁, …, rₙ) ↦ det(D_j(r_i))` is a Hochschild cocycle ([`detCochain_mem_cocycles`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/Determinant.html#TauCeti.detCochain_mem_cocycles)), and it is normalised.
- **Duality of polyvectors and forms**: when the Kähler module is finite projective, `n`-polyvectors are the dual of `n`-forms through the determinant pairing ([`polyvectorPairingEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/Polyvector.html#KaehlerDifferential.polyvectorPairingEquiv)).

### Notable definitions and infrastructure

- **The Hochschild chain complex** ([`hochschildChainComplex`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Basic.html#TauCeti.hochschildChainComplex)) is the alternating face complex of a genuine simplicial module, so Mathlib's Dold–Kan machinery is available for the normalisation theorem. It comes with [maps on homology](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildHomology/Functoriality.html#TauCeti.hochschildHomologyMap) along algebra homomorphisms.
- **The Hochschild cochain complex** ([`hochschildBimoduleCochainComplex`](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/Bimodule.html#TauCeti.hochschildBimoduleCochainComplex)) is built from a [cosimplicial module](https://taucetiproject.org/docs/TauCeti/RingTheory/HochschildCohomology/Bimodule.html#TauCeti.hochschildBimoduleCosimplicial) with codegeneracies. Normalised cochains are identified with the common kernel of those codegeneracies, which is the form the dual Dold–Kan argument needs.
- **Polyvector fields** ([`Polyvector`](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/Polyvector.html#KaehlerDifferential.Polyvector)) are exterior powers of the derivations. Together with the determinant cocycle they are the two ends of the HKR map.

### Roadmap coverage

Layer 1 is partial. The chain side (§1.1) is complete and chain-level functoriality (§1.3) has landed. The cosimplicial module and cochain complex of §1.2 are built, but the identification of the quotient `HH^n` with the complex's cohomology, cochain functoriality, the long exact sequences (§1.4) and the `R`-linear structure (§1.5) are not established here. Layer 2 is partial: the characterisation of normalised cochains has landed, but neither homotopy equivalence has. Layer 5 is partial: §5.1 and the class-level product of §5.2 are done, without the graded-algebra packaging, closure of normalised cochains, or the Yoneda comparison (§§5.3–5.4). Layer 7 is partial. Polyvectors, the forms duality and the vanishing of maps out of high exterior powers (§7.4) have landed, along with the determinant cocycle of §7.5. Still missing are the evaluation pairing (§§7.1–7.2), the HKR maps and the `n!` class identity. Layers 3, 4, 6, 8 and 9 are unassessed: nothing in this window bears on them and no earlier report exists.

## The frontier

- **Cochain side of Layer 1**: show that the quotient `HH^n(A, M)` is the cohomology of the new cochain complex, and add pullback functoriality, the long exact sequences and the `R`-module structure for commutative algebras.
- **Normalisation theorems**: the homotopy equivalences of §§2.1–2.2. Both complexes now come from (co)simplicial modules, so the planned Dold–Kan route is open.
- **The cohomology algebra**: package the cup product as a graded `k`-algebra on `⊕ₙ HHⁿ(A, A)`, show normalised cochains are closed under it, then compare it with the Yoneda product, which needs the bar resolution of Layer 4.
- **The HKR maps (§7.5)**: define the unnormalised and normalised maps from polyvectors to cocycles. Then prove `[⟨D₁,…,Dₙ⟩] = n! · [D₁ ∪ ⋯ ∪ Dₙ]`, which needs graded commutativity from Gerstenhaber's formula (§6.2).
- **The evaluation pairing (§§7.1–7.2)**: pair cochains with chains and prove the pairing bijective below the first non-projective homology. This needs the `R`-linear structure of §1.5.

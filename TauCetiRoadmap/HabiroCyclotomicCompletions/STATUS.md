<!--tauceti-status:v1 {"roadmap":"HabiroCyclotomicCompletions","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"§5.1: the M = ℚ and M = ⊕ℤ counterexamples to surjectivity of the tensor comparison","state":"partial"},{"id":"Layer 6","remaining":"§6.3 explicit projector representatives over ℤ[1/2] and ℚ; §6.1 (3−2q)⁻¹ re-expansion, F² through P_4, non-Cauchy geometric series","state":"partial"}],"readme_sha":"80d8a03b7c2b5a77d409256278112e7d9afb090f72f9732c5cc701fbcb684e48","roadmap":"HabiroCyclotomicCompletions","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: HabiroCyclotomicCompletions

This file documents the status of the HabiroCyclotomicCompletions roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1–4 are done, and rigidity now has its converse. Layer 5 lacks only the two explicit counterexamples to the tensor comparison. Layer 6 has its values, its matrix recovery and its projector digits. What it lacks is the explicit projector representatives of §6.3 and a few small checks in §6.1.

### Named results

- **Habiro's rigidity theorem and its converse**: for a domain `R` and a set of orders `S` connected over `R`, Taylor expansion at a root of `Φ_n`, `n ∈ S`, is injective ([taylorAt_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Injective.html#TauCeti.CycloCompletion.taylorAt_injective)). Conversely, `ℤ[q]^S` is a domain exactly when `S` is connected ([isDomain_int_iff_isCycloAdjConnected](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Component.html#TauCeti.CycloCompletion.isDomain_int_iff_isCycloAdjConnected)).
- **Habiro's evaluation uniqueness theorems (6.1 and 6.2)**: over a ring algebraic over ℤ with `S` connected, residues at infinitely many orders adjacent to one order determine an element, and so do values at selected roots of those orders ([pi_evalRoot_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/UniversalValues/SelectedRoots.html#TauCeti.CycloCompletion.pi_evalRoot_injective)).
- **The rational Taylor isomorphism**: when every factorial is a unit, the joint Taylor map is an algebra isomorphism `H_R ≃ TaylorProduct R` that carries the factorial filtration onto the weighted one ([iotaEquiv](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Graded.html#TauCeti.CycloCompletion.iotaEquiv)).
- **The integral Taylor image and the determinant formula**: over a ℤ-torsion-free ring, a Taylor collection lies in the image exactly when `δ_N` divides every coordinate of `M_N^* γ_N(f)` for all `N` ([mem_range_iota_iff](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Adjugate.html#TauCeti.CycloCompletion.mem_range_iota_iff)), where `δ_N = ∏_{1≤n<N} D_1(n)D_2(n)` ([taylorAbsDet_eq_prod](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Determinant.html#TauCeti.CycloCompletion.taylorAbsDet_eq_prod)).
- **The Habiro ring over `ℤ[1/Δ]`**: it is the product of its completions at the valuation classes ([valuationOrdersEquiv](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/ValuationClass.html#TauCeti.CycloCompletion.valuationOrdersEquiv)). Each factor is a domain on which Taylor expansion at any of its orders is injective ([taylorAt_localizationAway_injective](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/ValuationClass.html#TauCeti.CycloCompletion.taylorAt_localizationAway_injective)).

### Notable definitions and infrastructure

- **The cyclotomic completion** ([CycloCompletion](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Basic.html#TauCeti.CycloCompletion)) has factorial, order-adic and Laurent presentations. The Laurent one is now a [topological isomorphism](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Laurent/Limit.html#TauCeti.CycloCompletion.laurentEquiv) `R[q]^S ≃ R[q,q⁻¹]^S`, so the power maps and the involution `q ↦ q⁻¹` act on every completion.
- **The Taylor matrix and its signed adjugate** ([taylorMatrix](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Matrix.html#TauCeti.CycloCompletion.taylorMatrix), [taylorSignedAdjugate](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Taylor/Adjugate.html#TauCeti.CycloCompletion.taylorSignedAdjugate)) recover `δ_N` times the digits from the jets. This drives the precision-five recovery and the proof that an altered jet vector is not integral.
- **Module completion** `M[q]^S` ([CycloCompletionModule](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Module.html#TauCeti.CycloCompletionModule)) is exact and is base change for finitely presented `M`. Coefficient change by a surjection with finitely generated kernel [identifies the quotient](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/Map.html#TauCeti.CycloCompletion.quotientEquivOfSurjective) `R[q]^S/(ker φ)` with `R'[q]^S`. That is the reduction isomorphism `H_ℤ/2H_ℤ ≃ H_{𝔽_2}` in general form.

### Roadmap coverage

- **Layers 1–4** are done.
- **Layer 5** is done except for two tests in §5.1, the `M = ℚ` and `M = ⊕_ℕ ℤ` examples where the tensor comparison fails to be surjective. A search of the tree finds neither. The reduction isomorphism, which the previous report counted as missing, is present in the general form above.
- **Layer 6** is partial.
  - §6.2 is done: the precision-five recovery, the non-integral altered jet, and both projectors with their digits and valuation-class identifications.
  - §6.1 has all the values, the Kontsevich expansions at `1`, `−1` and `ω`, the unit criteria and `F q⁻¹`. Not found are the `(3−2q)⁻¹` re-expansion, the normalized `F²` through `P_4`, and the non-Cauchy geometric series.
  - §6.3 has the `𝔽_2` idempotent and the inverse of `1−q` at order two over `ℤ[1/2]`. It also has the general facts behind its conclusions: `(q−1)e_1`-type elements are nonzero with zero values, and `2H_ℤ` is not prime ([not_isPrime_map_of_isUnit](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Cyclotomic/Completion/ValuationClass.html#TauCeti.CycloCompletion.not_isPrime_map_of_isUnit)). The explicit representatives are missing.

## The frontier

- **Projector representatives** (§6.3): the residues of `e_0` modulo `P_2` and `P_3` over `ℤ[1/2]`, and the checks on `1 − e_0` at `−1` and at one. Then the representatives of `e_1` and `(q−1)e_1` modulo `P_3` over `ℚ`. The coordinate formula for valuation-class idempotents is available.
- **Tensor-comparison counterexamples** (§5.1): the image is characterised through finitely generated submodules, and no finitely generated subgroup of `ℚ` contains every `1/n!` ([not_exists_fg_forall_inv_factorial_mem](https://taucetiproject.org/docs/TauCeti/Data/Rat/ZMultiples.html#Rat.not_exists_fg_forall_inv_factorial_mem)). Together these should give `M = ℚ` directly. The `⊕_ℕ ℤ` example is still to be written.
- **Remaining §6.1 checks**: `(3−2q)⁻¹` at one, which re-expands to `1/5` at `−1` in `ℤ_2`; `F²` normalized through `P_4`; and the failure of `∑ qⁿ` to be Cauchy.
- **Explicit `2H_ℤ` statement** (§6.3): the general theorems imply it. A named instance over `ℤ` with `Δ = 3` would close the README's check as written.

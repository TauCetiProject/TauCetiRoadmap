<!--tauceti-status:v1 {"roadmap":"GlobalFields","to_sha":"8e79718bb615237855c8662226bfb51ab981f149","ts":"2026-12-14T18:33:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"discrete places and ord_v; comparison maps; Ostrowski for RatFunc; weak approximation with prescribed orders; §0.3 locally compact places and normAbs; §0.4","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"c5801350ba32fcc2c11a8c56b4685fc68fed386e459bffa1f284079e90dfa136","roadmap":"GlobalFields","to_sha":"8e79718bb615237855c8662226bfb51ab981f149"}-->
# Status: GlobalFields

This file documents the status of the GlobalFields roadmap up until `8e79718` (2026-12-14T18:33:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is well under way, and most of §0.1 and §0.2 is done. Places of an arbitrary field now have their topology, their completions and weak approximation, and the places of `ℚ` are classified. Discrete places and `ord_v`, the comparison maps, locally compact places and the normalized absolute value are still missing. Layers 1–4 have not begun.

### Named results

- **Ostrowski's theorem for `ℚ`**: every place of `ℚ` is the real place or the `p`-adic place of exactly one prime ([`Field.Place.eq_realPlace_or_eq_padicPlace`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Rat.html#TauCeti.Field.Place.eq_realPlace_or_eq_padicPlace)). It is packaged as a bijection between the places and the primes with a point at infinity ([`ratPlaceEquiv`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Rat.html#TauCeti.Field.Place.ratPlaceEquiv)).
- **Weak approximation**: for finitely many distinct places, the field is dense under the diagonal map in the product of its completions ([`Field.Place.denseRange_algebraMap_pi`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Completion.html#TauCeti.Field.Place.denseRange_algebraMap_pi)). There is also the explicit "close to `1` here, close to `0` there" form ([`exists_apply_sub_one_lt_and_forall_ne_lt`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Completion.html#TauCeti.Field.Place.exists_apply_sub_one_lt_and_forall_ne_lt)).
- **Equivalence is topological**: two real absolute values on a field are equivalent exactly when they induce the same topology ([`AbsoluteValue.isEquiv_iff_toTopologicalSpace_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Completion.html#AbsoluteValue.isEquiv_iff_toTopologicalSpace_eq)), so a place is determined by its topology.
- **The archimedean criterion**: an absolute value is nonarchimedean exactly when it is bounded on `ℕ` ([`AbsoluteValue.isNonarchimedean_iff_bddAbove_range_natCast`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Nonarchimedean.html#AbsoluteValue.isNonarchimedean_iff_bddAbove_range_natCast)). Consequently an archimedean place forces characteristic zero, and a finite field has no places.
- **The triangle inequality behind Artin's lemma**: if `v(n)^t ≤ n` for every natural number `n`, then `v^t` satisfies the triangle inequality ([`AbsoluteValue.rpow_add_le_of_forall_natCast`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Rpow.html#AbsoluteValue.rpow_add_le_of_forall_natCast)). This is step (ii) of the route in §0.3, proved for absolute values. Earlier reports did not record it.

### Notable definitions and infrastructure

- **Places of an arbitrary field**: [`Field.Place`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place) is the type of nontrivial real absolute values up to equivalence, with no base field or ring of integers. It comes with restriction along homomorphisms and algebraic extensions, and a valuation subring at nonarchimedean places.
- **The completion `K_v`**: [`Field.Place.Completion`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Completion.html#TauCeti.Field.Place.Completion) is canonically isomorphic to the completion at every equivalent absolute value ([`AbsoluteValue.IsEquiv.completionEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Completion.html#AbsoluteValue.IsEquiv.completionEquiv)). Field homomorphisms extend to completions along `w | v`. These are the local fields that the adeles of Layer 2 will be built from.
- **The completed valuation ring**: at a nonarchimedean place, [`completionValuationSubring`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Completion.html#TauCeti.Field.Place.completionValuationSubring) is the closure of the valuation ring of `K` and is open and closed. It has the same residue field as `K` ([`residueFieldEquivCompletion`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Completion.html#TauCeti.Field.Place.residueFieldEquivCompletion)). This is the `O_v` that the restricted product will need.

### Roadmap coverage

Layer 0 is partial.

- **§0.1** is done except for three things: discrete places with `ord_v`, the three comparison maps from `NumberField.InfinitePlace`, `HeightOneSpectrum` and `TauCeti.Place`, and Ostrowski's theorem for `RatFunc k`.
- **§0.2** is done except for the form of weak approximation that prescribes orders at discrete places.
- **§0.3**: only the Artin's lemma inequality exists. It is stated for absolute values, not yet applied to places. Locally compact places, the real/complex dichotomy and `normAbs` are missing.
- **§0.4** has nothing stated for places. The tree does contain nonarchimedean absolute-value versions of the finiteness of extensions and the local norm formula ([`AbsoluteValue.prod_extension_pow_finrank`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Extension.html#AbsoluteValue.prod_extension_pow_finrank)).

Layers 1, 2, 3 and 4 are untouched. In particular there is no `IsGlobalField`.

## The frontier

- **Discrete places and `ord_v`**: define discreteness and the normalized order for `Field.Place`. The prescribed-order form of weak approximation then follows from the dense-range theorem already in place.
- **Comparison maps and Ostrowski for `RatFunc k`**: these are the maps from `NumberField.InfinitePlace`, `HeightOneSpectrum` and `TauCeti.Place` into `Field.Place`, with their images. The function-field Ostrowski is to be transported from Mathlib's `RatFunc.valuation_isEquiv_infty_or_adic`, as the README says. Tau Ceti's own classification of the places of `RatFunc k` as `TauCeti.Place` could serve once the third comparison map exists.
- **Archimedean places are real or complex (§0.3)**: the key inequality is available. What remains is to apply it to a representative restricted to `ℚ` via Ostrowski, then use Gelfand–Mazur to identify `K_v` with `ℝ` or `ℂ`.
- **Locally compact places and `normAbs` (§0.3)**: the characterization `isLocallyCompact_iff` and the Haar-scaling normalized absolute value. The nonarchimedean value depends on AdelicAlgebraicGroups §0.1 (*local-haar-character*).
- **Places above a locally compact place (§0.4)**: the existing extension theory for nonarchimedean absolute values covers part of the decomposition of `L ⊗_K K_v` and the local norm formula. It still has to be stated for places with `‖·‖_v`, and the archimedean case has to be added. This needs §0.3.

<!--tauceti-status:v1 {"roadmap":"GlobalFields","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rest of §0.1 (discreteness, ord_v, topology, comparison maps, Ostrowski); §§0.2–0.4: completions, weak approximation, Artin's lemma, normAbs","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"c5801350ba32fcc2c11a8c56b4685fc68fed386e459bffa1f284079e90dfa136","roadmap":"GlobalFields","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: GlobalFields

This file documents the status of the GlobalFields roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just started. The first half of §0.1 has landed: the type of places of a field, archimedean places, the valuation subring of a nonarchimedean place, and restriction of places along extensions. The rest of Layer 0 has not been started, and Layers 1–4 (the Artin–Whaples axioms, adeles and ideles, adelic arithmetic, duality and measures) are untouched.

### Named results

- **The archimedean criterion** — an absolute value on a field is nonarchimedean exactly when it is bounded on the image of `ℕ` ([`AbsoluteValue.isNonarchimedean_iff_bddAbove_range_natCast`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Nonarchimedean.html#AbsoluteValue.isNonarchimedean_iff_bddAbove_range_natCast)). For places, the version is that a place is archimedean exactly when its representative is unbounded on `ℕ` ([`Field.Place.isArchimedean_iff_not_bddAbove`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place.isArchimedean_iff_not_bddAbove)).
- **Archimedean places force characteristic zero** — a field with an archimedean place has characteristic zero ([`Field.Place.charZero_of_isArchimedean`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place.charZero_of_isArchimedean)), so in positive characteristic every place is nonarchimedean.
- **Finite fields have no places** — every absolute value on a field whose nonzero elements have finite order is trivial ([`Field.Place.isEmpty_of_forall_isOfFinOrder`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place.isEmpty_of_forall_isOfFinOrder)), which is the last clause of the README's Ostrowski unit.

### Notable definitions and infrastructure

- **Places of an arbitrary field** — [`Field.Place`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place) is the quotient of the nontrivial real absolute values by equivalence, with no base field or ring of integers. This is the encoding the whole roadmap rests on. It comes with representatives and an induction principle, and its powers lemma ([`mk_rpow`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place.mk_rpow)) uses the fact that a power at most one of an absolute value is again one ([`AbsoluteValue.rpow_add_le_of_le_one`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Rpow.html#AbsoluteValue.rpow_add_le_of_le_one)).
- **Restriction of places** — [`Field.Place.under`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place.under) restricts a place along an algebraic extension, and [`Field.Place.comap`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place.comap) does the same along a field homomorphism on which it stays nontrivial. Restriction is transitive in towers and preserves being archimedean. This is what `w | v` will mean in §0.4 and §1.6.
- **The valuation subring of a place** — [`Field.Place.valuationSubring`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place.valuationSubring) is independent of the representative, has the expected nonunits, and determines a nonarchimedean place. It is the starting point for `O_v`, residue fields and discreteness.

### Roadmap coverage

Layer 0 is partial. In §0.1, the quotient, representatives, archimedean places and the valuation subring are done, and so is restriction. The real and `p`-adic places of `ℚ` exist as examples. Still missing from §0.1 are discreteness and `ord_v`, the residue field, the uniform structure and topology of a place, the comparison maps from `NumberField.InfinitePlace`, `HeightOneSpectrum` and `TauCeti.Place`, and Ostrowski's theorems stated for `Field.Place`. §0.2 (completions and weak approximation), §0.3 (locally compact places and the normalized absolute value) and §0.4 (places in a finite extension) are untouched. Layers 1, 2, 3 and 4 are untouched.

## The frontier

- **Finish §0.1** — discrete places with `ord_v`, the residue field, and the topology of a place. Also needed are the three comparison maps from the existing place types with their images, and the two Ostrowski statements. The README routes these through Mathlib's `Rat.AbsoluteValue.equiv_real_or_padic` and `RatFunc.valuation_isEquiv_infty_or_adic`.
- **Completions and weak approximation (§0.2)** — define `K_v` for a place and transport Mathlib's `AbsoluteValue.denseRange_algebraMap_pi` to places and completions, along with the form that prescribes orders. This needs only the topology from §0.1.
- **Artin's lemma and the normalized absolute value (§0.3)** — prove that the `1/c`-th power of an archimedean absolute value satisfies the triangle inequality. The README says neither Mathlib nor Tau Ceti has this lemma. The power-at-most-one inequality here is the easy direction only. Locally compact places and `‖·‖_v` via `distribHaarChar` also depend on AdelicAlgebraicGroups §0.1 (*local-haar-character*).
- **Places above a locally compact place (§0.4)** — the decomposition of `L ⊗_K K_v`, the local norm formula, and `n_w = e_w f_w`. This needs §0.3 and AdelicAlgebraicGroups §0.1 (*linear-haar-change-of-variables*).
- **The axioms of Artin and Whaples (Layer 1)** — product formula families and `IsGlobalField` can be stated once §0.3 gives the locally compact places. The characterization theorem (§1.4) is one of the README's hardest targets.

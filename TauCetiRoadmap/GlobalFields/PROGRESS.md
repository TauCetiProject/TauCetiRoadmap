# Progress log: GlobalFields

An append-only record of what landed on the GlobalFields roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"8cd4641f9dc8f9544af6b36a4641153d3a738632","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#12702"],"roadmap":"GlobalFields","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
## GlobalFields: 2026-12-06 to 2026-12-06 (`8cd4641` to `c1b405a`)

The roadmap's first work is its base layer: the type [`Field.Place`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place) of places of an arbitrary field, defined as classes of nontrivial real absolute values up to equivalence (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/12702). It comes with a chosen representative, an induction principle, and the fact that [a positive power of an absolute value defines the same place](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place.mk_rpow) whenever that power is itself an absolute value. A supporting lemma shows that [this holds for every exponent at most one](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Rpow.html#AbsoluteValue.rpow_add_le_of_le_one). As examples, the real and `p`-adic places of `ℚ` are defined.

On the archimedean side, the classical criterion landed: [an absolute value on a field is nonarchimedean exactly when it is bounded on the integers](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Nonarchimedean.html#AbsoluteValue.isNonarchimedean_iff_bddAbove_range_natCast). It gives that [a field with an archimedean place has characteristic zero](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place.charZero_of_isArchimedean) and that [a finite field has no places at all](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place.isEmpty_of_finite). A nonarchimedean place gets its [valuation subring](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place.valuationSubring), which does not depend on the representative and determines the place. Places [restrict along an algebraic extension](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place.under), and restriction preserves being archimedean and behaves well in towers.

The rest of §0.1 is still missing: discrete places and `ord_v`, the topology of a place, the comparison maps from the existing place types, and Ostrowski's theorems stated for `Field.Place`. Nothing from §§0.2–0.4 or later layers has landed.

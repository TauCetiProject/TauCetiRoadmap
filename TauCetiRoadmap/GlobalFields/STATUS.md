<!--tauceti-status:v1 {"roadmap":"GlobalFields","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"comparison maps into Field.Place; Ostrowski for RatFunc k; §0.3 locally compact places, real/complex, normAbs; §0.4 places above a locally compact place","state":"partial"},{"id":"Layer 1","remaining":"AdmissibleAbsValues link; IsGlobalField; function-field family; characterization theorem; places of a global field; finite extensions","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"631da169707bc329dfa4b3d97d4bbf15554141369fa4bf418d6de73ce9737e9c","roadmap":"GlobalFields","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: GlobalFields

This file documents the status of the GlobalFields roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §§0.1–0.2 of Layer 0 are done apart from the comparison maps and Ostrowski's theorem for `RatFunc k`. Places of an arbitrary field now have completions, weak approximation in both forms, discrete places with their orders, and the classification for `ℚ`. Layer 1 has begun with product formula families, but there is no `IsGlobalField` yet. Locally compact places, the normalized absolute value and Layers 2–4 have not begun.

### Named results

- **Ostrowski's theorem for `ℚ`**: every place of `ℚ` is the real place or the `p`-adic place of exactly one prime ([`Field.Place.eq_realPlace_or_eq_padicPlace`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Rat.html#TauCeti.Field.Place.eq_realPlace_or_eq_padicPlace)). It is packaged as a bijection with the primes plus a point at infinity ([`ratPlaceEquiv`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Rat.html#TauCeti.Field.Place.ratPlaceEquiv)).
- **Weak approximation**: for finitely many distinct places, the field is dense under the diagonal map in the product of its completions ([`Field.Place.denseRange_algebraMap_pi`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Completion.html#TauCeti.Field.Place.denseRange_algebraMap_pi)).
- **Weak approximation with prescribed orders**: given finitely many distinct discrete places and an integer at each, a single nonzero element has exactly those orders ([`Field.Place.exists_forall_ord_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Discrete.html#TauCeti.Field.Place.exists_forall_ord_eq)).
- **The product formula family of a number field**: the infinite places, weighted by their multiplicity, together with the finite places, weighted by one, form a product formula family ([`isProductFormulaFamily_numberField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Places/ProductFormulaFamily.html#TauCeti.isProductFormulaFamily_numberField)). This is the data half of §1.3 for number fields.
- **Equivalence is topological**: two real absolute values on a field are equivalent exactly when they induce the same topology ([`AbsoluteValue.isEquiv_iff_toTopologicalSpace_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Completion.html#AbsoluteValue.isEquiv_iff_toTopologicalSpace_eq)). So a place is determined by its topology.

### Notable definitions and infrastructure

- **Places and their completions**: [`Field.Place`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place) is the type of nontrivial absolute values up to equivalence, with no base field or ring of integers. Its completion [`Field.Place.Completion`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Completion.html#TauCeti.Field.Place.Completion) has, at a nonarchimedean place, the closed and open valuation ring [`completionValuationSubring`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Completion.html#TauCeti.Field.Place.completionValuationSubring). These are the local factors and the `O_v` from which the adeles of Layer 2 will be built.
- **Discrete places and the order**: [`Field.Place.ord`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Discrete.html#TauCeti.Field.Place.ord) is the normalized order at a discrete place, onto `ℤ`. It is used to state `q_v^(−ord_v x)` in §0.3 and to compare with `HeightOneSpectrum` and `TauCeti.Place`. On the absolute-value side, [`AbsoluteValue.IsDiscrete`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Discrete.html#AbsoluteValue.IsDiscrete) is the "values below one bounded away from one" condition that Axiom 2 needs.
- **Product formula families**: [`IsProductFormulaFamily`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/ProductFormula.html#TauCeti.IsProductFormulaFamily) is Axiom 1 of Artin and Whaples. It comes with a field of constants and with restriction to a subfield, which are the tools that steps 1–2 of the characterization theorem use.

### Roadmap coverage

**Layer 0** is partial. §0.1 is done except for the three comparison maps (from `NumberField.InfinitePlace`, `HeightOneSpectrum` and `TauCeti.Place`) and Ostrowski's theorem for `RatFunc k`. §0.2 is done. For §0.3 there is only the inequality behind Artin's lemma, stated for absolute values ([`AbsoluteValue.rpow_add_le_of_forall_natCast`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Rpow.html#AbsoluteValue.rpow_add_le_of_forall_natCast)). §0.4 has nothing for places, though there are nonarchimedean absolute-value versions of the local norm formula. **Layer 1** is partial. §1.1 is done except for the comparison with `Height.AdmissibleAbsValues`, and §1.3 has the number-field family. There is no `IsGlobalField`, so §§1.2 and 1.4–1.6 have not begun. **Layers 2, 3 and 4** are untouched.

## The frontier

- **`IsGlobalField` and §1.3**: define the class through `SatisfiesAxiomTwo`, whose discreteness clause `AbsoluteValue.IsDiscrete` now provides. The number-field instance then needs one locally compact member on top of the existing family. The function-field family, from `TauCeti.Divisor.degree_principal`, has not been stated.
- **`Height.AdmissibleAbsValues` (§1.1)**: this is the last item of §1.1. It says that a family with exponent `1` at nonarchimedean members and integer exponents at archimedean ones gives Mathlib's admissible data.
- **Comparison maps and Ostrowski for `RatFunc k` (§0.1)**: these are the maps into `Field.Place` with their images. `Field.Place.ord` now supplies what the `HeightOneSpectrum` and `TauCeti.Place` maps need to be compared.
- **Archimedean places are real or complex (§0.3)**: the Artin's-lemma inequality exists for absolute values. It still has to be applied to a place through Ostrowski over `ℚ`, and then Gelfand–Mazur has to identify `K_v`.
- **Locally compact places, `normAbs`, and places above them (§§0.3–0.4)**: these are `isLocallyCompact_iff` and the Haar-scaling normalized absolute value. The nonarchimedean value depends on AdelicAlgebraicGroups §0.1 (*local-haar-character*), and §0.4 depends on §0.3.

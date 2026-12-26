<!--tauceti-status:v1 {"roadmap":"GlobalFields","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"comparison maps from InfinitePlace and TauCeti.Place; Ostrowski for RatFunc k; §0.3 locally compact places, real/complex, normAbs; §0.4","state":"partial"},{"id":"Layer 1","remaining":"AdmissibleAbsValues link (§1.1); characterization theorem (§1.4); places of a global field (§1.5); finite extensions (§1.6)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"631da169707bc329dfa4b3d97d4bbf15554141369fa4bf418d6de73ce9737e9c","roadmap":"GlobalFields","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: GlobalFields

This file documents the status of the GlobalFields roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Global fields are now defined, and number fields and function fields over finite fields are proved to be global, so §§1.2–1.3 are done. Layer 0 has places, completions, weak approximation, discrete places and Ostrowski's theorem for `ℚ`, but locally compact places and the normalized absolute value have not begun. The characterization theorem, the places of a global field, finite extensions and Layers 2–4 have not begun either.

### Named results

- **Number fields and function fields are global**: [every number field is a global field](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Places/ProductFormulaFamily.html#TauCeti.isGlobalField_of_numberField), and this is an instance. [A function field over a finite field is one too](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/GlobalField.html#TauCeti.isGlobalField_of_isFunctionField), with no separability hypothesis. Its family is the places with the absolute values `exp(−deg P · ord_P)`.
- **The arithmetic of the constants**: [a global field has characteristic zero exactly when it has an archimedean place](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/GlobalField.html#TauCeti.IsGlobalField.charZero_iff_exists_isArchimedean). In positive characteristic, the field of constants is finite and [equals the algebraic closure of a finite subfield](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/ProductFormula.html#TauCeti.IsProductFormulaFamily.constants_eq_algebraicClosure).
- **Ostrowski's theorem for `ℚ`**: every place of `ℚ` is the real place or the `p`-adic place of exactly one prime ([`Field.Place.eq_realPlace_or_eq_padicPlace`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Rat.html#TauCeti.Field.Place.eq_realPlace_or_eq_padicPlace)).
- **Weak approximation**: for finitely many distinct places, the field is dense in the product of its completions ([`denseRange_algebraMap_pi`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Completion.html#TauCeti.Field.Place.denseRange_algebraMap_pi)). For discrete places, any prescribed orders are realised by a single element ([`exists_forall_ord_eq`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Discrete.html#TauCeti.Field.Place.exists_forall_ord_eq)).
- **Height-one primes are places**: the primes of a Dedekind domain map injectively into the places of its fraction field ([`HeightOneSpectrum.fieldPlace`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/HeightOneSpectrum.html#IsDedekindDomain.HeightOneSpectrum.fieldPlace)). [The image](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/HeightOneSpectrum.html#IsDedekindDomain.HeightOneSpectrum.range_fieldPlace) is the set of places at most `1` on the ring.

### Notable definitions and infrastructure

- **Global fields**: [`IsGlobalField`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/GlobalField.html#TauCeti.IsGlobalField) is a `Prop`-valued class. It asks for a product formula family with one member satisfying [Axiom 2](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/GlobalField.html#AbsoluteValue.SatisfiesAxiomTwo), which is stated on the absolute value rather than on its completion. This class is the hypothesis of everything in §1.4 onwards.
- **Places and their completions**: [`Field.Place`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Basic.html#TauCeti.Field.Place) is the type of nontrivial absolute values up to equivalence. Its [completion](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Completion.html#TauCeti.Field.Place.Completion) carries, at a nonarchimedean place, the open and closed valuation ring. These are the local factors from which the adeles of Layer 2 will be built.
- **Discrete places and the order**: [`Field.Place.ord`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Discrete.html#TauCeti.Field.Place.ord) is the normalized order onto `ℤ`. The discrete places are exactly [the places of nontrivial `ℤᵐ⁰`-valued valuations](https://taucetiproject.org/docs/TauCeti/FieldTheory/Place/Discrete.html#TauCeti.Field.Place.isDiscrete_iff_exists_fieldPlace_eq), and this is what lets the comparison maps from valuation-theoretic place types be stated.

### Roadmap coverage

**Layer 0** is partial. §0.2 is done. §0.1 is done except for three things: the comparison map from `NumberField.InfinitePlace`, the comparison map from `TauCeti.Place`, and Ostrowski's theorem for `RatFunc k`. For the second map, the absolute values of function-field places exist and are pairwise inequivalent, but there is no map into `Field.Place` with its image. §0.3 has only the inequality behind Artin's lemma ([`rpow_add_le_of_forall_natCast`](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/Rpow.html#AbsoluteValue.rpow_add_le_of_forall_natCast)), and §0.4 has nothing for places. **Layer 1** is partial. §§1.2 and 1.3 are done. §1.1 is done except for the comparison with `Height.AdmissibleAbsValues`. Nothing from §§1.4–1.6 is in the tree: there is no characterization theorem, no `countable_place` or `finite_isArchimedean`, and no `of_finiteDimensional`. **Layers 2, 3 and 4** are untouched.

## The frontier

- **The characterization theorem (§1.4)**: this is `IsGlobalField.numberField_or_isFunctionField`. The constants, restriction to a subfield and Ostrowski's theorem over `ℚ` are in place. Still needed are Ostrowski's theorem over `RatFunc k` in the language of `Field.Place`, and the box-counting bound of steps 3–4.
- **The remaining comparison maps (§0.1)**: these are the maps from `NumberField.InfinitePlace` (with image the archimedean places) and from `TauCeti.Place` (with image the discrete places trivial on `k`). The height-one-prime map is the model for both.
- **`Height.AdmissibleAbsValues` (§1.1)**: show that a family with exponent `1` at the nonarchimedean members and integer exponents at the archimedean ones gives Mathlib's admissible data.
- **Locally compact places and `normAbs` (§0.3)**: no `Field.Place.IsLocallyCompact` or `normAbs` exists yet. The nonarchimedean value depends on AdelicAlgebraicGroups §0.1 (*local-haar-character*). §0.4, and through it §1.5, depend on this.
- **The places of a global field (§1.5)**: this covers local compactness of every completion, countability, and the normalized product formula. It needs §§0.3–0.4 and §1.4, and Layer 2 is built on it.

<!--tauceti-status:v1 {"roadmap":"MordellLawrenceVenkatesh","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer LV.0","remaining":"0.2, 0.5-0.7, 0.8 beyond translations, 0.9-0.21 (affine group, symplectic generation), equality in 0.4, 0.25-0.26","state":"partial"},{"id":"Layer LV.1","remaining":"Faltings's lemma 1.1-1.2, class field theory 1.7-1.8, final form of 1.9, purity and Hodge weights 1.10-1.16","state":"partial"},{"id":"Layer LV.2","state":"untouched"},{"id":"Layer LV.3","state":"untouched"},{"id":"Layer LV.4","state":"untouched"},{"id":"Layer LV.5","remaining":"5.1 cutting and standard examples; everything from Jordan-Schoenflies 5.2 through lifted twists 5.26","state":"partial"},{"id":"Layer LV.7","state":"untouched"},{"id":"Layer LV.8","state":"untouched"},{"id":"Layer LV.9","state":"untouched"},{"id":"Layer LV.10","state":"untouched"}],"readme_sha":"90170ce37def13ee21dcde35f3493d32049d181883163040a4624a95c4e57020","roadmap":"MordellLawrenceVenkatesh","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: MordellLawrenceVenkatesh

This file documents the status of the MordellLawrenceVenkatesh roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two toolkit layers are partly built. In LV.1, the CM-field and friendly-place part is close to finished. In LV.0, the semilinear-centralizer bound and Ribet's lemma are proved. Layer LV.5 has only its definition of a surface so far. No work has landed for families, period maps, the finiteness theorems or the Kodaira–Parshin family (LV.2–LV.4, LV.7–LV.10), and none of the roadmap's three main theorems is in reach yet.

### Named results

- **Lawrence–Venkatesh Lemma 2.1** — the centralizer of a σ-semilinear surjection of a finite-dimensional space has dimension at most `(dim V)²` over the σ-fixed field. This is the bound that keeps Frobenius-centralizer orbits small. Only the inequality is proved, not the equality `dim_F Z(φ) = dim_E Z(φ^e)` ([`finrank_semilinearCentralizer_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/SemilinearCentralizer.html#TauCeti.finrank_semilinearCentralizer_le)).
- **Ribet's lemma for simple Lie algebras** — a Lie subalgebra of a finite product of simple Lie algebras that surjects onto every pair of factors is the whole product. This is the Lie-algebra half of the reduction in Lemma 2.12 ([`LieSubalgebra.eq_top_of_pairwise_surjective_of_isSimple`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Pi/Subdirect.html#LieSubalgebra.eq_top_of_pairwise_surjective_of_isSimple)).
- **Milne's criterion** — a field embedded in a normal extension of `ℚ` is totally real or CM exactly when every product of two complex conjugations fixes it ([`isTotallyReal_or_isCMField_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/AlgebraicClosure.html#TauCeti.NumberField.isTotallyReal_or_isCMField_iff)).
- **The Artin–Weil factorization** — an integer function on the embeddings of `K` whose values at `τ` and `c ∘ τ` always sum to `w` depends only on the restriction of `τ` to `E_K` ([`apply_eq_apply_of_eqOn_maximalRealOrCMSubfield`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/MaximalRealOrCMSubfield.html#TauCeti.NumberField.apply_eq_apply_of_eqOn_maximalRealOrCMSubfield)).
- **Friendly places through decomposition groups** — an unramified place is friendly exactly when its decomposition group contains an element acting on `E_K` as complex conjugation. This is the form the Hodge-weight argument uses ([`isFriendly_iff_exists_smul_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/Friendly/Decomposition.html#IsDedekindDomain.HeightOneSpectrum.isFriendly_iff_exists_smul_eq)).

### Notable definitions and infrastructure

- **The largest totally real or CM subfield** `E_K` ([`maximalRealOrCMSubfield`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/MaximalRealOrCMSubfield.html#TauCeti.NumberField.maximalRealOrCMSubfield)) is the field that every weight constraint at a friendly place passes through. It comes with its fixed-field description and the fact that `[E_K : K⁺]` is 1 or 2.
- **Friendly places** ([`IsFriendly`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/Friendly/Basic.html#IsDedekindDomain.HeightOneSpectrum.IsFriendly)) are the places at which the finiteness theorem of Layer LV.7 is applied. Their behaviour is computed for odd-degree, totally real and imaginary quadratic fields, and in `ℚ(i)` they are exactly the places above primes `p ≡ 3 mod 4`.
- **Surfaces with boundary and punctures** ([`PuncturedSurface`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Surface/Basic.html#TauCeti.PuncturedSurface)) are the carrier for the whole of the mapping-class-group part. Each one is a compact oriented surface with boundary minus finitely many interior punctures, and its orientation restricts to the punctured complement.

### Roadmap coverage

**LV.0 is partial.** The splitting of `E ⊗_F Ω` (0.1) and the semilinear centralizer with its dimension bound (0.3, and 0.4 without the equality) are proved. So are the ideals of a product of simple Lie algebras (0.23) and Ribet's lemma (0.24). For the affine group, only the translation case of the cycle types (0.8) is done. The idempotent decomposition (0.2), unit groups and Frobenius centralizers (0.5–0.6), the rest of the affine-group section (0.7, 0.9–0.13), symplectic generation (0.14–0.21) and the group-level Goursat results (0.25–0.26) are not established here. **LV.1 is partial.** Items 1.3–1.6 are done, and so is the key step of 1.9. Faltings's lemma (1.1–1.2), the class-field-theory inputs (1.7–1.8) and everything from purity onward (1.10–1.16) are untouched. **LV.5 is partial** only through the definition in 5.1, which has no cutting construction and no examples beyond the disk. **LV.2, LV.3, LV.4, LV.7, LV.8, LV.9 and LV.10 are untouched.**

## The frontier

- **Half weight at a friendly place (1.9)** — the decomposition-group characterization and the half-weight step are both proved. What remains is to combine them into the stated lemma for place-constant functions at friendly places. That lemma then feeds 1.11 once the purity input of 1.10 exists.
- **Cycle types in `Aff(q)` (0.8)** — the case `a ≠ 1` remains: one fixed point, with all other cycles of length `ord(a)`. Centre-freeness and self-normalization (0.9) and the commutator-product count (0.10) build on it.
- **The equality in Lemma 2.1 and Frobenius centralizers (0.4, 0.6)** — the equality `dim_F Z(φ) = dim_E Z(φ^e)` needs the idempotent decomposition of 0.2. The unit-group statement of 0.6 also needs 0.5, which rests on SchemeAndStackFoundations and ReductiveGroups.
- **Zariski-closed subgroups of `Sp(V)^N` (0.25–0.26)** — the Lie-algebra Goursat theory is in place. The group-level Lemma 2.12 still needs the transvection and symplectic-generation results of 0.14–0.21.
- **Faltings's finiteness lemma (1.1–1.2)** — this has not started. It depends on the Frobenius test set supplied by FaltingsFinitenessAndIsogenyTheorems.

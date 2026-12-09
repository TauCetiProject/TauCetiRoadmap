<!--tauceti-status:v1 {"roadmap":"MordellLawrenceVenkatesh","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871","ts":"2026-12-06T19:17:05Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer LV.0","remaining":"0.2, 0.5-0.7, 0.9-0.13, 0.15, 0.19-0.21, 0.25-0.26; equality in 0.4; 0.16(ii)-(iii); the transporter of 0.18(ii)","state":"partial"},{"id":"Layer LV.1","remaining":"Faltings's lemma 1.1-1.2, class field theory 1.7-1.8, final form of 1.9, purity and Hodge weights 1.10-1.16","state":"partial"},{"id":"Layer LV.2","state":"untouched"},{"id":"Layer LV.3","state":"untouched"},{"id":"Layer LV.4","state":"untouched"},{"id":"Layer LV.5","remaining":"5.1 cutting and standard examples; everything from Jordan-Schoenflies 5.2 through lifted twists 5.26","state":"partial"},{"id":"Layer LV.7","state":"untouched"},{"id":"Layer LV.8","state":"untouched"},{"id":"Layer LV.9","state":"untouched"},{"id":"Layer LV.10","state":"untouched"}],"readme_sha":"90170ce37def13ee21dcde35f3493d32049d181883163040a4624a95c4e57020","roadmap":"MordellLawrenceVenkatesh","to_sha":"c1b405a572ca8a5533de0e2396d51c61330b9871"}-->
# Status: MordellLawrenceVenkatesh

This file documents the status of the MordellLawrenceVenkatesh roadmap up until `c1b405a` (2026-12-06T19:17:05Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the two toolkit layers have real substance. In LV.0, the semilinear centralizer bound, the `Aff(q)` cycle types, symplectic transvections, the normal subgroups of `Sp` and the Lie-algebra Goursat results are in place, but symplectic generation and Lemma 2.12 are not. In LV.1, the CM-field and friendly-place part is close to finished. LV.5 has only its definition of a surface. Families, period maps, the finiteness theorems and the Kodaira–Parshin family (LV.2–LV.4, LV.7–LV.10) have not started, and none of the roadmap's three main theorems is in reach.

### Named results

- **Lawrence–Venkatesh Lemma 2.1** — the centralizer of a σ-semilinear surjection of a finite-dimensional space has dimension at most `(dim V)²` over the σ-fixed field. This bound is what keeps Frobenius-centralizer orbits small. Only the inequality is proved, not the equality `dim_F Z(φ) = dim_E Z(φ^e)` ([`finrank_semilinearCentralizer_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/SemilinearCentralizer.html#TauCeti.finrank_semilinearCentralizer_le)).
- **Normal subgroups of the symplectic group** — in characteristic zero, every proper closed normal subgroup of `Sp` is scheme-theoretically central, hence lies in `{±1}` ([`Symplectic.isCentral_of_isNormal_of_charZero`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Normal.html#TauCeti.Symplectic.isCentral_of_isNormal_of_charZero)).
- **Ribet's lemma for simple Lie algebras** — a Lie subalgebra of a finite product of simple Lie algebras that surjects onto every pair of factors is the whole product. With the two-factor Goursat dichotomy, this is the Lie-algebra half of Lemma 2.12 ([`LieSubalgebra.eq_top_of_pairwise_surjective_of_isSimple`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Pi/Subdirect.html#LieSubalgebra.eq_top_of_pairwise_surjective_of_isSimple)).
- **The orbit-dimension formula** — for a group scheme acting over any field, orbit dimension plus stabilizer dimension equals the dimension of the group ([`SchemeAction.topologicalKrullDim_orbitScheme_add_stabilizer`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupAction/Orbit/Dimension.html#TauCeti.SchemeAction.topologicalKrullDim_orbitScheme_add_stabilizer)).
- **Friendly places through decomposition groups** — an unramified place is friendly exactly when its decomposition group contains an element acting on `E_K` as complex conjugation. This is the form the Hodge-weight argument uses ([`isFriendly_iff_exists_smul_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/Friendly/Decomposition.html#IsDedekindDomain.HeightOneSpectrum.isFriendly_iff_exists_smul_eq)).

### Notable definitions and infrastructure

- **Symplectic transvections** `T_v^r` ([`symplecticTransvection`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Isometry/Transvection.html#LinearMap.BilinForm.IsAlt.symplecticTransvection)) are isometries of the form. They come with their group laws and unipotence, and it is proved that every isometry fixing a hyperplane is one of them. These are the generators that the symplectic-generation lemmas 0.19–0.21 work with.
- **The largest totally real or CM subfield** `E_K` ([`maximalRealOrCMSubfield`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/MaximalRealOrCMSubfield.html#TauCeti.NumberField.maximalRealOrCMSubfield)) is the field through which every weight constraint at a friendly place passes.
- **Weil restriction of a closed subscheme** ([`weilRestriction`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IdealSheaf/WeilRestriction.html#AlgebraicGeometry.Scheme.IdealSheafData.weilRestriction)) is defined along an affine morphism with projective sections, together with incidence loci. It supplies the representability needed for the transporters of 0.18(ii).

### Roadmap coverage

**LV.0 is partial.** The following are done: 0.1, 0.3, 0.8, 0.14, 0.17 and 0.22–0.24. Item 0.4 has the bound but not the equality. Item 0.16 has simplicity of `𝔰𝔭` but not its dimension, the inner-automorphism statement or the adjoint identification. Item 0.18 has the dimension formula and the bounds on orbit closures, but the transporter is not stated as a closed subscheme. Nothing is established here for 0.2, 0.5–0.7, 0.9–0.13, 0.15, 0.19–0.21 or 0.25–0.26. **LV.1 is partial.** Items 1.3–1.6 are done, as is the key step of 1.9. Faltings's lemma (1.1–1.2), the class-field-theory inputs (1.7–1.8) and purity onward (1.10–1.16) are untouched. **LV.5 is partial** only through the definition in 5.1. **LV.2, LV.3, LV.4, LV.7, LV.8, LV.9 and LV.10 are untouched.**

## The frontier

- **Zariski closures of transvections (0.19–0.21)** — the transvections themselves are now available. What remains is the root-group closure of `{T_v^n}`, then generation of `Sp` of a plane and along a connected intersection graph. The closure API of 0.15 is the prerequisite.
- **Zariski-closed subgroups of `Sp(V)^N` (0.25–0.26)** — the Lie-algebra Goursat theory, simplicity of `𝔰𝔭` and the normal-subgroup result are in place. Lemma 2.12 still needs the Lie-algebra argument of 0.25, which uses the dominance-to-Lie-surjectivity results already proved, and it needs 0.16(ii)–(iii) on automorphisms of `𝔰𝔭`.
- **`Aff(q)` centre-freeness and the commutator map (0.9–0.10)** — with the cycle types of 0.8 complete, the next steps are the trivial centralizer and self-normalization in `Sym(𝔽_q)`, then Lemma 2.11. The permutation-group API of 0.7 is not yet established.
- **Half weight at a friendly place (1.9)** — both ingredients are proved. What remains is to combine them into the stated lemma for place-constant functions, which then feeds 1.11 once the purity input of 1.10 exists.
- **The equality in Lemma 2.1 and Frobenius centralizers (0.4, 0.6)** — these need the idempotent decomposition of 0.2. Item 0.6 also needs the unit-group scheme of 0.5.

<!--tauceti-status:v1 {"roadmap":"MordellLawrenceVenkatesh","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c","ts":"2026-12-09T21:47:57Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer LV.0","remaining":"0.2, 0.5-0.7, 0.9-0.10, 0.12, 0.15, 0.19-0.21, 0.25-0.26; equality in 0.4; 0.16(ii)-(iii); the transporter of 0.18(ii)","state":"partial"},{"id":"Layer LV.1","remaining":"Faltings's lemma 1.1-1.2, class field theory 1.7-1.8, final form of 1.9, purity and Hodge weights 1.10-1.16","state":"partial"},{"id":"Layer LV.2","state":"untouched"},{"id":"Layer LV.3","state":"untouched"},{"id":"Layer LV.4","state":"untouched"},{"id":"Layer LV.5","remaining":"5.1 cutting and standard examples; everything from Jordan-Schoenflies 5.2 through lifted twists 5.26","state":"partial"},{"id":"Layer LV.7","state":"untouched"},{"id":"Layer LV.8","state":"untouched"},{"id":"Layer LV.9","state":"untouched"},{"id":"Layer LV.10","state":"untouched"}],"readme_sha":"0d0c0b902623d53a87e9b96a900ada940c1b9dd05eeccbe0b62cf74bf7ef7c55","roadmap":"MordellLawrenceVenkatesh","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c"}-->
# Status: MordellLawrenceVenkatesh

This file documents the status of the MordellLawrenceVenkatesh roadmap up until `a225105` (2026-12-09T21:47:57Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the two toolkit layers have real substance. LV.0 has most of its counting and Lie-theoretic lemmas, but not symplectic generation or Lemma 2.12. In LV.1, the CM-field and friendly-place part is close to finished. LV.5 has only its definition of a surface. Families, period maps, the finiteness theorems and the Kodaira–Parshin family (LV.2–LV.4, LV.7–LV.10) have not started, and none of the roadmap's three main theorems is in reach.

### Named results

- **Lawrence–Venkatesh Lemma 2.1** — the centralizer of a σ-semilinear surjection of a finite-dimensional space has dimension at most `(dim V)²` over the σ-fixed field; only the bound is proved, not the paper's equality ([`finrank_semilinearCentralizer_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/SemilinearCentralizer.html#TauCeti.finrank_semilinearCentralizer_le)).
- **Counting generating tuples of `ℤ/N`** — the `k`-tuples generating `ℤ/N` are counted by Jordan's totient `J_k(N)`, and [`J_k(N) ≥ N^k/2` for `k ≥ 2`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/JordanTotient.html#ArithmeticFunction.pow_le_two_mul_jordanTotient), the count LV.8 needs for `Aff(q)`-covers ([`ZMod.natCard_closure_range_eq_top_eq_jordanTotient`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Cyclic/GeneratingTuples.html#ZMod.natCard_closure_range_eq_top_eq_jordanTotient)).
- **Normal subgroups of the symplectic group** — in characteristic zero, every proper closed normal subgroup of `Sp` is scheme-theoretically central, hence lies in `{±1}` ([`Symplectic.isCentral_of_isNormal_of_charZero`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Normal.html#TauCeti.Symplectic.isCentral_of_isNormal_of_charZero)).
- **Ribet's lemma for simple Lie algebras** — a Lie subalgebra of a finite product of simple Lie algebras that surjects onto every pair of factors is the whole product; with the two-factor Goursat dichotomy, this is the Lie-algebra half of Lemma 2.12 ([`LieSubalgebra.eq_top_of_pairwise_surjective_of_isSimple`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Pi/Subdirect.html#LieSubalgebra.eq_top_of_pairwise_surjective_of_isSimple)).
- **Friendly places through decomposition groups** — an unramified place is friendly exactly when its decomposition group contains an element acting on `E_K` as complex conjugation, the form the Hodge-weight argument uses ([`isFriendly_iff_exists_smul_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/Friendly/Decomposition.html#IsDedekindDomain.HeightOneSpectrum.isFriendly_iff_exists_smul_eq)).

### Notable definitions and infrastructure

- **Symplectic transvections** `T_v^r` ([`symplecticTransvection`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Isometry/Transvection.html#LinearMap.BilinForm.IsAlt.symplecticTransvection)) are isometries of the form, and every isometry fixing a hyperplane is one. They are the generators for 0.19–0.21.
- **The largest totally real or CM subfield** `E_K` ([`maximalRealOrCMSubfield`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/MaximalRealOrCMSubfield.html#TauCeti.NumberField.maximalRealOrCMSubfield)) is the field through which every weight constraint at a friendly place passes.
- **The orthogonal complement of a subrepresentation** ([`Subrepresentation.leftOrthogonal`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Subrepresentation/Orthogonal.html#Subrepresentation.leftOrthogonal)), for a pairing preserved up to scalars, is again a subrepresentation of complementary dimension. It gives [the bound on minimal subrepresentations](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Subrepresentation/Orthogonal.html#Subrepresentation.two_mul_finrank_le_finrank_of_not_isIrreducible) of 0.13, which the bad-point sublemma of LV.7 consumes.

### Roadmap coverage

**LV.0 is partial.** Items 0.1, 0.3, 0.8, 0.11, 0.13, 0.14, 0.17 and 0.22–0.24 are done. Item 0.4 has the bound but not the equality. Item 0.16 has simplicity of `𝔰𝔭` but not its dimension, the inner-automorphism statement or the adjoint identification. Item 0.18 has the orbit-dimension formula and the bounds on orbit closures but the transporter is not stated as a closed subscheme. Nothing is established here for 0.2, 0.5–0.7, 0.9–0.10, 0.12, 0.15, 0.19–0.21 or 0.25–0.26. **LV.1 is partial.** Items 1.3–1.6 are done, as is the key step of 1.9. Faltings's lemma (1.1–1.2), the class-field-theory inputs (1.7–1.8) and purity onward (1.10–1.16) are untouched. **LV.5 is partial** only through the definition in 5.1. **LV.2, LV.3, LV.4, LV.7, LV.8, LV.9 and LV.10 are untouched.**

## The frontier

- **Isotropic subgroups of a perfect pairing (0.12)** — an isotropic subgroup `B` of a finite abelian group with a perfect `ℚ/ℤ`-valued pairing has `|B|² ≤ |A|`. It has no in-roadmap prerequisite.
- **`Aff(q)` centre-freeness and the commutator map (0.9–0.10)** — with the cycle types of 0.8 and the generating-tuple count of 0.11 in place, what remains is the trivial centralizer and self-normalization in `Sym(𝔽_q)`, then Lemma 2.11. The permutation-group API of 0.7 is not yet established.
- **Zariski closures of transvections (0.19–0.21)** — the transvections exist; what remains is the root-group closure of `{T_v^n}`, then generation of `Sp` of a plane and along a connected intersection graph. The closure API of 0.15 is the prerequisite.
- **Zariski-closed subgroups of `Sp(V)^N` (0.25–0.26)** — Lemma 2.12 still needs the Lie-algebra argument of 0.25 and 0.16(ii)–(iii) on automorphisms of `𝔰𝔭`.
- **Half weight at a friendly place (1.9)** — both ingredients are proved; what remains is combining them into the stated lemma for place-constant functions, which then feeds 1.11 once the purity input of 1.10 exists.

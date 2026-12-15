<!--tauceti-status:v1 {"roadmap":"MordellLawrenceVenkatesh","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer LV.0","remaining":"0.5-0.6, 0.10, 0.15, 0.19-0.21, 0.25-0.26; equality in 0.4; 0.16 beyond simplicity; the 0.18 transporter; the commutator formula of 0.7","state":"partial"},{"id":"Layer LV.1","remaining":"Faltings's lemma 1.1-1.2; character form of 1.7 and 1.8; final form of 1.9; purity and Hodge weights 1.10-1.16","state":"partial"},{"id":"Layer LV.2","state":"untouched"},{"id":"Layer LV.3","state":"untouched"},{"id":"Layer LV.4","state":"untouched"},{"id":"Layer LV.5","remaining":"5.1 cutting and examples; the two-curve form of 5.2; Radó 5.3 through lifted twists 5.26","state":"partial"},{"id":"Layer LV.7","state":"untouched"},{"id":"Layer LV.8","state":"untouched"},{"id":"Layer LV.9","state":"untouched"},{"id":"Layer LV.10","state":"untouched"}],"readme_sha":"d79583b7d3397b45bfb247692d09b5be2ab7ee1b9f0305a0b2e03fd6964f75f3","roadmap":"MordellLawrenceVenkatesh","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: MordellLawrenceVenkatesh

This file documents the status of the MordellLawrenceVenkatesh roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the two toolkit layers have real substance. LV.0 now has its splitting and counting lemmas and the finite-group facts about `Aff(q)`, but not symplectic generation or Lemma 2.12. In LV.1, the CM-field and friendly-place part is close to finished. LV.5 has only its definition of a surface. Families, period maps, the finiteness theorems and the Kodaira–Parshin family (LV.2–LV.4 and LV.7–LV.10) have not started, and none of the roadmap's three main theorems is in reach.

### Named results

- **Lawrence–Venkatesh Lemma 2.1** — the centralizer of a σ-semilinear bijection of a finite-dimensional space has dimension at most `(dim V)²` over the σ-fixed field. Only the bound is proved, not the paper's equality ([`finrank_semilinearCentralizer_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/SemilinearCentralizer.html#TauCeti.finrank_semilinearCentralizer_le)).
- **`Aff(p)` is self-normalizing with trivial centralizer** — in `Sym(𝔽_p)`, so two surjections onto `Aff(p)` are conjugate as permutation representations exactly when an affine map conjugates them ([`exists_perm_conj_affine_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Affine/Permutation.html#MonoidHom.exists_perm_conj_affine_iff)).
- **Counting generating tuples of `ℤ/N`** — the `k`-tuples that generate `ℤ/N` are counted by Jordan's totient `J_k(N)`, and [`J_k(N) ≥ N^k/2` for `k ≥ 2`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/JordanTotient.html#ArithmeticFunction.pow_le_two_mul_jordanTotient), which is the count that LV.8 needs ([`ZMod.natCard_closure_range_eq_top_eq_jordanTotient`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Cyclic/GeneratingTuples.html#ZMod.natCard_closure_range_eq_top_eq_jordanTotient)).
- **Normal subgroups of the symplectic group** — in characteristic zero, every proper closed normal subgroup of `Sp` is central ([`Symplectic.isCentral_of_isNormal_of_charZero`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Normal.html#TauCeti.Symplectic.isCentral_of_isNormal_of_charZero)).
- **Ribet's lemma for simple Lie algebras** — a Lie subalgebra of a finite product of simple Lie algebras that surjects onto every pair of factors is the whole product. This is the Lie-algebra half of Lemma 2.12 ([`LieSubalgebra.eq_top_of_pairwise_surjective_of_isSimple`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Pi/Subdirect.html#LieSubalgebra.eq_top_of_pairwise_surjective_of_isSimple)).

### Notable definitions and infrastructure

- **Eigenspace decomposition over a split algebra.** [A module over a finite split algebra is the direct sum of its joint eigenspaces](https://taucetiproject.org/docs/TauCeti/RingTheory/Idempotents/Eigenspace.html#AlgEquiv.isInternal_jointEigenspace_evalAlgHom_comp). Semilinear maps move these eigenspaces along the Galois action, which is the mechanism behind the equality case of Lemma 2.1.
- **Symplectic transvections** `T_v^r` ([`symplecticTransvection`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Isometry/Transvection.html#LinearMap.BilinForm.IsAlt.symplecticTransvection)) are isometries of the form, and every isometry that fixes a hyperplane is one. They are the generators for 0.19–0.21.
- **The largest totally real or CM subfield** `E_K` ([`maximalRealOrCMSubfield`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/MaximalRealOrCMSubfield.html#TauCeti.NumberField.maximalRealOrCMSubfield)) is the field through which every weight constraint at a friendly place passes.

### Roadmap coverage

**LV.0 is partial.**
- **Done:** items 0.1–0.3, 0.8, 0.9, 0.11–0.14, 0.17 and 0.22–0.24. Item 0.12 is realised by [`card_sq_le_card_of_isotropic`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/CharacterModule.html#AddMonoidHom.card_sq_le_card_of_isotropic), which an earlier report missed.
- **Partly done:** item 0.7 has the permutation image, its membership criterion, faithfulness and 2-transitivity; I found no commutator formula. Item 0.4 has the bound but not the equality. Item 0.16 has simplicity of `𝔰𝔭` only. Item 0.18 lacks the transporter as a closed subscheme.
- **Nothing found:** 0.5–0.6, 0.10, 0.15, 0.19–0.21 and 0.25–0.26.

**LV.1 is partial.**
- **Done:** items 1.3–1.6, the key step of 1.9, and [the decomposition-group form of friendliness](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/Friendly/Decomposition.html#IsDedekindDomain.HeightOneSpectrum.isFriendly_iff_exists_smul_eq).
- **Supplied by the class-field-theory development:** [local units map onto the image of inertia](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Local/Unramified.html#TauCeti.ClassFieldTheory.map_artinMap_unitFiltration_zero), which is the core of 1.7. The filtration compatibility and the statement about characters are not there, and 1.8 is not there in its stated form.
- **Nothing found:** Faltings's lemma (1.1–1.2) and purity onward (1.10–1.16).

**LV.5 is partial,** with only the definition in 5.1.

**LV.2, LV.3, LV.4, LV.7, LV.8, LV.9 and LV.10 are untouched.**

## The frontier

- **The commutator-product map on `Aff(q)^{2s}` (0.10)** — the cycle types, the centralizer facts of 0.9 and a generic ordered commutator product are in place. What remains is the affine-linear formula for the product and the fibre count of Lemma 2.11.
- **Equality in Lemma 2.1 (0.4), then Frobenius centralizers (0.5–0.6)** — now that the eigenspace decomposition and its semilinear functoriality are in, the remaining step is the base-change comparison with `Z(φ^e)`. The unit group of a finite-dimensional algebra as an algebraic group is not yet established.
- **Zariski closures of transvections (0.15, 0.19–0.21)** — the closure of a subgroup of points exists as a [reduced closed subgroup scheme](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/ClosedSubgroup/Closure.html#TauCeti.ClosedSubgroupScheme.ofPointSubgroup). Still missing are its finite-index, normality and connectedness properties, then the root-group closure of `{T_v^n}` and generation of `Sp` along a connected intersection graph.
- **Half weight and purity (1.9–1.11)** — combining the proved ingredients gives the stated form of 1.9. Lemma 2.8 then needs the purity relation of 1.10, which waits on the idelic description of Galois characters in 1.8.
- **Jordan–Schönflies (5.2)** — [the Schoenflies theorem with prescribed boundary parametrization](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Jordan/Schoenflies.html#Homeomorph.exists_homeomorph_sphere_eq) is in the tree. The roadmap's two-curve extension statement is one composition away, but it has not been stated.

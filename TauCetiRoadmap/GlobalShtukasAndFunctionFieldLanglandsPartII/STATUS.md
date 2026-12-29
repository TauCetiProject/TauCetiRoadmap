<!--tauceti-status:v1 {"roadmap":"GlobalShtukasAndFunctionFieldLanglandsPartII","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§§0.1–0.4 hold for affine-group-valued parameters; coefficient transport and the L-homomorphism form into ᴸG remain","state":"partial"},{"id":"Layer 1","remaining":"§1.1 constant-twist decomposition, §1.2 boundary propagation, §§1.3–1.4 for sheaves on curves; only the group-theoretic purity step is in","state":"partial"},{"id":"Layer 2","remaining":"cusp module and excursion blocks of §2.1, §2.2 rationality of Satake classes, §2.3 applied to Satake classes","state":"partial"},{"id":"Layer 3","remaining":"§§3.0–3.3 local parametrization and Li-Huerta comparison, §3.4 geometric representations; only coefficient-descent and induction inputs are in","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.1 test representations, the global lift of §5.2, §5.3 and the generic Ramanujan theorem §5.4","state":"partial"},{"id":"Layer 6","remaining":"elliptic Galois parameters with 𝒮_σ, temperedness of π_w in §6.2, §6.3 stack realization","state":"partial"},{"id":"Layer 7","remaining":"global Arthur data over W_K, compatible global parameters §7.3, §§7.4–7.6","state":"partial"},{"id":"Layer 8","remaining":"Aubert clause of §8.0, sheaf-theoretic §§8.1–8.3, Sp(2n)/Spin(m) comparisons of §8.5, §8.6 elimination","state":"partial"}],"readme_sha":"e6dbb8fa82af63159b531dc4ee6e262e4e3fc7d6b391bc92f1d90eb4d209d88c","roadmap":"GlobalShtukasAndFunctionFieldLanglandsPartII","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: GlobalShtukasAndFunctionFieldLanglandsPartII

This file documents the status of the GlobalShtukasAndFunctionFieldLanglandsPartII roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The local end is close to finished. Geometric parameters, purity, essential temperedness and the uniqueness of completions (§§0.1–0.4) are proved for parameters valued in an affine group. Layer 8 has its recognition statement, Property A and the seven exceptional comparisons. Every other layer except Layer 4 has only group-theoretic inputs. Sheaves on curves, cusp forms, Lafforgue's Satake classes, the local parametrization and all three headline theorems have not begun.

### Named results

- **Uniqueness of essentially tempered completions (Gan–Harris–Sawin)** — a Weil–Deligne parameter whose Weil part is bounded after the adjoint representation is unique up to conjugacy ([`IsEssentiallyTempered.exists_conj_eq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/GroupValued/EssentiallyTempered.html#TauCeti.GroupWeilDeligneParameter.IsEssentiallyTempered.exists_conj_eq)). Arithmetic purity of the adjoint composite [gives essential temperedness at every embedding](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/GroupValued/EssentiallyTempered.html#TauCeti.GroupWeilDeligneParameter.isEssentiallyTempered_of_isPure_adjointComp).
- **Geometric local parameters** — for a homomorphism with open kernel from the Weil group of a local field into an affine group, one faithful representation and one geometric Frobenius lift decide geometricity ([`isGeometricHom_iff_isMixed_endOfPoint_of_weilDegree_eq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Local/Geometric/Basic.html#TauCeti.ClassFieldTheory.isGeometricHom_iff_isMixed_endOfPoint_of_weilDegree_eq)).
- **Weight recognition of real Satake classes** — two Frobenius-fixed geometric real coweights have equal weight multiplicities in every representation exactly when they are conjugate under the relative Weyl group ([`forall_realWeightMultiplicity_eq_iff_exists_mem_fixedWeylGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DiagonalizableGroup/Normalizer/Weight/RelativeWeylGroup.html#BialgHom.forall_realWeightMultiplicity_eq_iff_exists_mem_fixedWeylGroup)).
- **Property A (Ciubotaru–Harris)** — a finitely supported row-symmetric ℕ-array on ℤ × ℤ is diagonal, or has the larger column margin at the largest discrepancy ([`support_subset_diagonal_or_exists_mapDomain_fst_lt_mapDomain_snd`](https://taucetiproject.org/docs/TauCeti/Data/Finsupp/RowSymmetric.html#Finsupp.support_subset_diagonal_or_exists_mapDomain_fst_lt_mapDomain_snd)).
- **The exceptional comparisons at extraneous points** — the seven comparisons of §8.5 are proved, for B₃ and Ã₁+A₁ in F₄, D₅(a₁)+A₁ in E₇, and D₆, A₆, A₄+A₂ and A₂+2A₁ in E₈. In each, the adjoint weight multiplicities of the extraneous point exceed the central ones at the stated index and agree above it ([`finrank_eigenspace_ad_E8_D6`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/ExtraneousPoints.html#TauCeti.finrank_eigenspace_ad_E8_D6) is typical).

### Notable definitions and infrastructure

- **The weight cocharacter of a mixed point** ([`IsMixedPoint.weightCocharacter`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/WeightCocharacter/Basic.html#TauCeti.HopfAlgebra.IsMixedPoint.weightCocharacter)). It makes place independence a statement about groups. Points pure on one filtration have [the same weights in every representation](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/WeightCocharacter/Global.html#TauCeti.HopfAlgebra.weightMultiset_eq_of_isGradedPure), Weyl-conjugate real parts and equal [nilpotent strata](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/Lie/Adjoint/NilpotentCone/Stratum.html#TauCeti.HopfAlgebra.nilpotentStratum).
- **Arthur homomorphisms and their local prediction** ([`ArthurHom.IsLocalPrediction`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/ArthurHom/Prediction.html#TauCeti.Langlands.ArthurHom.IsLocalPrediction)). Under the prediction, the weights are the eigenvalues of the neutral element, independent of the place, and N_ψ = 0 exactly when the Weil part is bounded. This is §7.2 for an abstract group W.
- **Elliptic subgroups** ([`Subgroup.IsEllipticIn`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Subgroup/Elliptic.html#Subgroup.IsEllipticIn)). They lie in no proper parabolic, so [parameters with elliptic image are pure](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/GroupValued/Elliptic.html#TauCeti.GroupWeilDeligneParameter.isPure_of_isEllipticIn). This is the group step of §6.2.

### Roadmap coverage

- **Layer 0** is partial, though almost done. §§0.1–0.4 are proved for homomorphisms into affine groups. L-groups G(K) ⋊ W exist, but coefficient transport by field automorphisms was not found, and the statements are not restated for L-homomorphisms.
- **Layer 8** is partial. Done: §8.0 without its Aubert clause, §8.4, and the exceptional half of §8.5. The §8.1 pattern and the §8.3 array exist for points and local parameters. Still missing: the sheaf-theoretic §§8.1–8.3, the Sp(2n) and Spin(m) comparisons tied to the extraneous lists, and §8.6.
- **Layers 1, 2, 3, 5, 6 and 7** are partial, each through local or group-theoretic inputs:
  - §1.3: irreducibility implies purity.
  - §2.1: an abstract belonging relation. §2.3: the real-part calculus.
  - §§3.6–3.7: integer weights under induction, and number-field models of constituents.
  - §5.2: lifting through isogenies with integral weights.
  - §§6.1–6.2: ellipticity for subgroups.
  - §§7.1–7.2: Arthur homomorphisms for an abstract W.
- **Layer 4** is untouched. Searches found no Kloosterman anchors, ι-tempered representations or globalization.

## The frontier

- **Classical comparisons of §8.5**: [hyperbolic shifts](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/HyperbolicShift/Basic.html#TauCeti.IsHyperbolicShift.eq_empty_of_mapDomain_eq) give the Sp(2n) and Spin(m) mechanism. What remains is matching them to the extraneous real parts of SmoothRepresentationsOfLocalGroupsPartII §7.10.
- **L-homomorphism form of Layer 0**: restate §§0.1–0.4 for L-homomorphisms into ᴸG and add coefficient transport by automorphisms of C.
- **Test representations (§5.1)**: no test set or separators were found. This needs the half-integrality criteria of SmoothRepresentationsOfLocalGroupsPartII §§5.16–5.18.
- **Global parameters (§§6.1, 7.1, 8.1)**: apply the elliptic, Arthur and place-independence results to Galois parameters of K, with 𝒮_σ acting on multiplicity spaces. This needs GlobalShtukasAndFunctionFieldLanglands' global parameters.
- **Curves, Satake classes and the three theorems (Layer 1, §§2.2, 4.5, 5.4, 8.6)**: these are blocked on lisse ℓ-adic sheaves on curves, cuspidal excursion blocks and the local parametrization L_F. The Aubert clause of §8.0 is also blocked on SmoothRepresentationsOfLocalGroupsPartII §7.1.

<!--tauceti-status:v1 {"roadmap":"GlobalShtukasAndFunctionFieldLanglandsPartII","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"fixed-ι essential temperedness (adjoint boundedness) in §0.3; §0.4 uniqueness of bounded completions up to Ĝ-conjugacy; L-homomorphism packaging","state":"partial"},{"id":"Layer 1","remaining":"§1.1 constant-twist decomposition, §1.2 boundary propagation, §1.3 for sheaves on curves; only the group-theoretic purity step of §1.3 is in","state":"partial"},{"id":"Layer 2","remaining":"§2.1 cuspidal excursion blocks, §2.2 rationality of Lafforgue's Satake classes, §2.3 applied to Satake classes; only the torus real-part calculus is in","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"only the isogeny-lifting step of §5.2 is in; §5.1 test representations, integral weights of §5.2 and the generic Ramanujan theorem §5.4 remain","state":"partial"},{"id":"Layer 6","remaining":"§6.1 holds for subgroups of points; elliptic Galois parameters with 𝒮_σ, §6.2 temperedness and §6.3 stack realization remain","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"Aubert clause of §8.0, global patterns §§8.1–8.2, array of a global parameter (§8.3), §8.5 comparisons, §8.6 elimination","state":"partial"}],"readme_sha":"e6dbb8fa82af63159b531dc4ee6e262e4e3fc7d6b391bc92f1d90eb4d209d88c","roadmap":"GlobalShtukasAndFunctionFieldLanglandsPartII","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: GlobalShtukasAndFunctionFieldLanglandsPartII

This file documents the status of the GlobalShtukasAndFunctionFieldLanglandsPartII roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The local and combinatorial ends are largely in place: geometric local parameters (§§0.1–0.2), arithmetic purity of group-valued Weil–Deligne parameters (half of §0.3), weight recognition of real parts (§8.0, without its Aubert clause) and Property A (§8.4). Layers 1, 2, 5 and 6 have only their group-theoretic inputs. Sheaves on curves, Lafforgue's Satake classes, automorphic representations and all three headline theorems have not begun.

### Named results

- **Weight recognition of real Satake classes** — two geometric real coweights fixed by a base-preserving automorphism of the root datum, such as Frobenius on the dual group of an unramified group, have equal weight multiplicities in every representation exactly when they are conjugate under the relative Weyl group ([`forall_realWeightMultiplicity_eq_iff_exists_mem_fixedWeylGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DiagonalizableGroup/Normalizer/Weight/RelativeWeylGroup.html#BialgHom.forall_realWeightMultiplicity_eq_iff_exists_mem_fixedWeylGroup)).
- **Geometric local parameters** — for a homomorphism with open kernel from the Weil group of a local field into an affine group, one faithful representation and one geometric Frobenius lift decide geometricity ([`isGeometricHom_iff_isMixed_endOfPoint_of_weilDegree_eq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Local/Geometric/Basic.html#TauCeti.ClassFieldTheory.isGeometricHom_iff_isMixed_endOfPoint_of_weilDegree_eq)). This covers §0.1 and §0.2.
- **Purity of group-valued Weil–Deligne parameters is tested on one faithful representation** — for a linearly reductive group, weight-0 purity in one faithful representation gives it in every algebraic representation ([`isPure_iff_of_isFaithful`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/GroupValued/Pure.html#TauCeti.GroupWeilDeligneParameter.isPure_iff_of_isFaithful)).
- **Property A (Ciubotaru–Harris)** — a finitely supported row-symmetric ℕ-array on ℤ × ℤ is diagonal, or else has the larger column margin at the largest discrepancy ([`support_subset_diagonal_or_exists_mapDomain_fst_lt_mapDomain_snd`](https://taucetiproject.org/docs/TauCeti/Data/Finsupp/RowSymmetric.html#Finsupp.support_subset_diagonal_or_exists_mapDomain_fst_lt_mapDomain_snd)). The same dichotomy is proved for [filtered endomorphisms with pure graded pieces](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Weight/Array.html#TauCeti.forall_gradedPiece_map_eq_zero_or_exists_finrank_lt).
- **Irreducibility implies purity** — if a subgroup lying in no proper parabolic preserves a filtration on whose graded pieces γ is pure, then γ is pure of weight 0 in every representation of a semisimple group ([`isPure_zero_of_forall_le_parabolic_imp_eq_bot`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Dynamic/Purity.html#TauCeti.HopfAlgebra.isPure_zero_of_forall_le_parabolic_imp_eq_bot)). This is the algebraic step of §1.3.

### Notable definitions and infrastructure

- **The weight array** of a filtered endomorphism ([`TauCeti.weightArray`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilNumber/Weight/Array.html#TauCeti.weightArray)). Its rows are symmetric under purity and its margins are the graded dimensions and weight multiplicities, so it is the linear form of the §8.3 array.
- **Real parts of points** ([`HasRealPart`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DiagonalizableGroup/RealPart/Point.html#TauCeti.DiagonalizableGroup.HasRealPart)). These come with the polar decomposition t = t_c·q^ν, eigenvalue absolute values read off from ν, and equivariance under the normalizer. This is the torus calculus of §2.3, waiting for Satake classes.
- **Elliptic subgroups** ([`Subgroup.IsEllipticIn`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Subgroup/Elliptic.html#Subgroup.IsEllipticIn)): the centralizer is finite modulo the centre. Ellipticity is equivalent to vanishing invariants in Ad⁰, excludes proper Levi subgroups, and for GLₙ means irreducibility: the characterisations of §6.1, for subgroups of points.

### Roadmap coverage

Layer 0 is partial. §§0.1–0.2 and the arithmetic weight-0 half of §0.3 are done. Still open are fixed-ι essential temperedness by adjoint boundedness, the group-valued uniqueness of §0.4, and packaging as L-homomorphisms. A pure GLₙ parameter is [determined by its Weil action](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Local/MonodromyUnique.html#TauCeti.LocalWeilDeligneParameter.nonempty_iso_iff_of_isPure), which is the linear case of §0.4.

Layer 8 is partial. The recognition statement of §8.0 and §8.4 are done, and the §8.3 array exists for filtered linear data. Still open are the Aubert clause of §8.0, the global patterns of §§8.1–8.2, the array of a global parameter, the §8.5 comparisons and §8.6.

Layers 1, 2, 5 and 6 are partial, each through one group-theoretic input:
- the purity step of §1.3;
- the real-part calculus of §2.3;
- [lifting through an isogeny after a finite extension](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Isogeny/PointTopology.html#TauCeti.CommHopfAlgCat.IsIsogeny.exists_intermediateField_lift) for §5.2;
- the characterisations of §6.1.

Layers 3, 4 and 7 are untouched. Searches found no lisse sheaves on curves, excursion blocks, Lafforgue Satake classes, local-parametrization comparison, Kloosterman anchors, ι-tempered representations, Aubert involution or extraneous lists.

## The frontier

- **Temperedness and uniqueness of pure completions (§§0.3–0.4)**: define fixed-ι essential temperedness by adjoint boundedness, and show that a bounded completion is unique up to Ĝ-conjugacy. Jacobson–Morozov for 𝔤𝔩(V) and the linear uniqueness are in; this needs neutral-element conjugacy from NilpotentOrbits.
- **Comparisons at extraneous points (§8.5)**: [hyperbolic shifts](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/HyperbolicShift/Basic.html#TauCeti.IsHyperbolicShift.eq_empty_of_mapDomain_eq) give the classical mechanism, already excluded by Property A. What remains is identifying them with the extraneous real parts for Sp(2n) and Spin(m), and doing the seven exceptional adjoint comparisons. Both need SmoothRepresentationsOfLocalGroupsPartII's lists and orbit profiles.
- **Elliptic global parameters (§6.1)**: apply the subgroup theory to the image of a Galois parameter and build the action of 𝒮_σ on the multiplicity space. That needs GlobalShtukasAndFunctionFieldLanglands' global parameters.
- **The Aubert clause of §8.0**: L_F(AZ(π)) = L_F(π) is blocked on the Aubert involution of SmoothRepresentationsOfLocalGroupsPartII §7.1 and on §3.3.
- **Curve weights and the three theorems (Layer 1, §§4.2, 5.4, 8.6)**: these are blocked on lisse ℓ-adic sheaves on curves and on cuspidal excursion blocks.

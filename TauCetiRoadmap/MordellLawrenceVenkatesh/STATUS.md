<!--tauceti-status:v1 {"roadmap":"MordellLawrenceVenkatesh","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer LV.0","remaining":"0.5-0.6, 0.15, 0.19-0.21, 0.25-0.26; automorphisms of sp in 0.16; derived subgroup statement in 0.7","state":"partial"},{"id":"Layer LV.1","remaining":"Faltings's lemma 1.1-1.2; idelic form of 1.8; final form of 1.9; purity and Hodge weights 1.10-1.16","state":"partial"},{"id":"Layer LV.2","state":"untouched"},{"id":"Layer LV.3","remaining":"Lagrangian Grassmannian and period variety 3.1-3.10; monodromy and period maps 3.11-3.20 beyond abstract closure lemmas","state":"partial"},{"id":"Layer LV.4","remaining":"4.1-4.3 and 4.5; applying the abstract residue-disc criterion to period maps in 4.4","state":"partial"},{"id":"Layer LV.5","remaining":"5.1 cutting and examples; the two-curve form of 5.2; Radó 5.3 through lifted twists 5.26","state":"partial"},{"id":"Layer LV.7","state":"untouched"},{"id":"Layer LV.8","state":"untouched"},{"id":"Layer LV.9","remaining":"everything except the primitive integral lift 9.10","state":"partial"},{"id":"Layer LV.10","remaining":"10.1-10.2 and 10.5-10.10; only the primitive-vector lemmas 10.3-10.4 are done","state":"partial"}],"readme_sha":"d79583b7d3397b45bfb247692d09b5be2ab7ee1b9f0305a0b2e03fd6964f75f3","roadmap":"MordellLawrenceVenkatesh","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: MordellLawrenceVenkatesh

This file documents the status of the MordellLawrenceVenkatesh roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The LV.0 toolkit is mostly done. Lemmas 2.1 and 2.11 are complete, but Frobenius centralizers, symplectic generation and Lemma 2.12 are still missing. LV.1 is partial, and LV.3, LV.4, LV.5, LV.9 and LV.10 have only a few items each. Abelian-by-finite families (LV.2), rational points on the base (LV.7) and the Kodaira–Parshin family (LV.8) have not started, and none of the roadmap's three main theorems is in reach.

### Named results

- **Lawrence–Venkatesh Lemma 2.1** — the centralizer of a σ-semilinear bijection `φ` has the same dimension over the fixed field as the centralizer of the linear iterate `φ^e` has over `E`. In particular it is at most `(dim V)²` ([`finrank_semilinearCentralizer_eq_finrank_centralizer_iterate`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/SemilinearCentralizer.html#TauCeti.finrank_semilinearCentralizer_eq_finrank_centralizer_iterate)).
- **Lawrence–Venkatesh Lemma 2.11** — over a field of order `q`, a tuple in `Aff(q)^{2s}` with nontrivial commutator product generates exactly when its multipliers do, and each generating multiplier tuple has exactly `q^{2s−1}(q−1)` such lifts ([`card_generating_lifts`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Affine/CommutatorProduct.html#TauCeti.AffineGroup.card_generating_lifts)).
- **`Aff(p)` is self-normalizing in `Sym(𝔽_p)`** — so two surjections onto `Aff(p)` are conjugate as permutation representations exactly when an affine map conjugates them ([`exists_perm_conj_affine_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Affine/Permutation.html#MonoidHom.exists_perm_conj_affine_iff)).
- **Normal subgroups of the symplectic group** — in characteristic zero, every proper closed normal subgroup of `Sp` is central ([`Symplectic.isCentral_of_isNormal_of_charZero`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Normal.html#TauCeti.Symplectic.isCentral_of_isNormal_of_charZero)).
- **Ribet's lemma for simple Lie algebras** — a Lie subalgebra of a finite product of simple Lie algebras that surjects onto every pair of factors is the whole product. This is the Lie-algebra half of Lemma 2.12 ([`LieSubalgebra.eq_top_of_pairwise_surjective_of_isSimple`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Pi/Subdirect.html#LieSubalgebra.eq_top_of_pairwise_surjective_of_isSimple)).

### Notable definitions and infrastructure

- **The transporter as a closed subscheme.** [The group elements carrying one closed subscheme into another form a closed subscheme of the acting group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupAction/Transporter.html#TauCeti.SchemeAction.existsUnique_lift_transporter_iff). With the orbit-dimension bounds, it gives the dimension estimate that the Frobenius-orbit argument of 4.3 needs.
- **Symplectic transvections** `T_v^r` ([`symplecticTransvection`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Isometry/Transvection.html#LinearMap.BilinForm.IsAlt.symplecticTransvection)) are isometries of the form, and every isometry that fixes a hyperplane is one. They are the generators for 0.19–0.21, and lifted Dehn twists act through them.
- **A residue-disc finiteness criterion** ([`finite_of_field_twists_of_topologicalKrullDim_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LawrenceVenkatesh/ResidueDisc.html#TauCeti.LawrenceVenkatesh.finite_of_field_twists_of_topologicalKrullDim_le)) abstracts the counting step of 4.4 away from period maps. Its dimension hypothesis holds once `8d < m(d+1)`.

### Roadmap coverage

- **LV.0 is partial.**
  - **Done:** items 0.1–0.4, 0.8–0.14, 0.17, 0.18 and 0.22–0.24.
  - **Partly done:** item 0.7 now has the commutator formula, but I found no statement that the derived subgroup is the translation subgroup. Item 0.16 has simplicity and [the dimension `n(2n+1)`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Symplectic/Coordinates.html#TauCeti.LieAlgebra.Symplectic.finrank_sp), but not the automorphisms.
  - **Nothing found:** 0.5, 0.6, 0.15, 0.19–0.21, 0.25 and 0.26.
- **LV.1 is partial.**
  - **Done:** items 1.3–1.6, the key step of 1.9, and the core of 1.7.
  - **Not done:** Faltings's lemma (1.1–1.2), the idelic form of 1.8, and purity onward (1.10–1.16).
- **LV.3 and LV.4 are partial, at the abstract level only.**
  - LV.3 has the closure lemmas for maps with analytic homogeneous coordinates that sit behind 3.15 and 3.18. I found no Lagrangian Grassmannian.
  - LV.4 has only the abstract criterion above.
- **LV.5 is partial,** with only the definition in 5.1. A [smooth mapping class group](https://taucetiproject.org/docs/TauCeti/Geometry/Diffeomorphism/MappingClassGroup.html#TauCeti.MappingClassGroup) exists elsewhere in the tree, but not the topological `Mod(S)` of 5.9.
- **LV.9 and LV.10 are partial.** LV.9 has the primitive integral lift of 9.10. LV.10 has the primitive-vector lemmas 10.3 and 10.4.
- **LV.2, LV.7 and LV.8 are untouched.**

## The frontier

- **Frobenius centralizers (0.5–0.6)** — the equality case of Lemma 2.1 is now in. What remains is the unit group of a finite-dimensional algebra as an algebraic group and the unramified `p`-adic form, which item 4.3 then uses together with the transporter.
- **Zariski closures of transvections (0.15, 0.19–0.21)** — the closure of a subgroup of points exists as a [reduced closed subgroup scheme](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/ClosedSubgroup/Closure.html#TauCeti.ClosedSubgroupScheme.ofPointSubgroup). Its finite-index, normality and connectedness properties are still missing, and so are the closure of `{T_v^n}` and generation of `Sp` along a connected intersection graph.
- **The Lagrangian Grassmannian and period variety (3.1–3.9)** — the analytic Zariski-closure lemmas have no target yet. The Lagrangian Grassmannian, its dimension `d(d+1)/2` and the period variety over a finite étale algebra all have to come first.
- **Half weight and purity (1.9–1.11)** — the stated form of 1.9 needs the proved ingredients combined. Lemma 2.8 then needs the purity relation of 1.10, which waits on the idelic description of Galois characters in 1.8.
- **Jordan–Schönflies (5.2)** — [the Schoenflies theorem with prescribed boundary parametrization](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Conformal/Jordan/Schoenflies.html#Homeomorph.exists_homeomorph_sphere_eq) is in the tree. The roadmap's two-curve extension is one composition away but has not been stated.

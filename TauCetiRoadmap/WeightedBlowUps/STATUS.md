<!--tauceti-status:v1 {"roadmap":"WeightedBlowUps","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.2 over a general base scheme with base change and the ℕ-graded comparison; §§0.3–0.5 (quotient stacks, change of group, multihomogeneous Proj) not begun","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"Veronese invariance P(d w) ≅ P(w) is statable now at scheme level","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"affine form of the coarse-space theorem (§4.5) is statable now","state":"untouched"},{"id":"Layer 5","remaining":"ring form of Quek's valuative criterion (§5.3) is statable now","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"c2b629e81e8480d014801d81a66e546e1f1e59a90512ab089cb488cab61b42ed","roadmap":"WeightedBlowUps","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: WeightedBlowUps

This file documents the status of the WeightedBlowUps roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partial. The Noetherian criterion for multigraded rings (§0.1) is done, and the dictionary between gradings and diagonalizable actions (§0.2) is proved over an affine base. Quotients by diagonalizable groups, change of group and the multihomogeneous `Proj` (§§0.3–0.5) have not begun, and neither have Layers 1–7.

### Named results

- **The Brenner–Schröer Noetherian criterion** — for a ring graded by a finitely generated abelian group, three conditions are equivalent: the chain condition on homogeneous ideals, Noetherianity, and a Noetherian degree-zero part over which the ring is finitely generated ([`isNoetherianRing_tfae`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Submonoid.html#TauCeti.GradedAlgebra.isNoetherianRing_tfae)).
- **Noetherianity of Veronese subrings** — in a Noetherian graded ring, the part supported on a finitely generated submonoid of degrees is Noetherian ([`isNoetherianRing_subring_of_fg`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/Submonoid.html#TauCeti.GradedAlgebra.isNoetherianRing_subring_of_fg)).
- **Gradings are actions of diagonalizable group schemes** — the ι-gradings of a commutative `R`-algebra `A` correspond to the actions of `Spec R[ι]` on `Spec A` over `Spec R` ([`gradingEquivSpecModObj`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/Comodule/Grading.html#TauCeti.ComoduleAlgebra.gradingEquivSpecModObj)). Under this correspondence, equivariant morphisms are graded homomorphisms ([`specModObjOfIsCocomm_isModHom_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/Comodule/Grading.html#TauCeti.GradedAlgebra.specModObjOfIsCocomm_isModHom_iff)).
- **Stable ideals are homogeneous ideals** — an ideal of a graded algebra is homogeneous exactly when the coaction sends it into the ideal it generates in `A ⊗ R[ι]` ([`isHomogeneous_iff_coact_mem`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ComoduleAlgebra/Grading/Homogeneous.html#TauCeti.GradedAlgebra.isHomogeneous_iff_coact_mem)). The invariant functions are exactly the degree-zero part ([`mem_coinvariants_comoduleAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ComoduleAlgebra/Grading.html#TauCeti.GradedAlgebra.mem_coinvariants_comoduleAlgebra)).

### Notable definitions and infrastructure

- **Actions of affine group schemes as coactions.** The actions of `Spec H` on `Spec A` over `Spec R` are the same as `H`-comodule algebra structures on `A` ([`specModObjEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/Comodule/Action.html#TauCeti.ComoduleAlgebra.specModObjEquiv)). For a commutative and cocommutative `H`, there is a second form without an inverse, `g • x = x · g` ([`specModObjOfIsCocommEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGroupScheme/Comodule/Commutative.html#TauCeti.ComoduleAlgebra.specModObjOfIsCocommEquiv)). This is the form that matches the README's sign convention, and it is the bridge any stack-level construction will cross.
- **Coarsening is corestriction.** Along `R[ι] → R[κ]` induced by `f : ι →+ κ`, the comodule algebra of a graded algebra corestricts to that of the coarsened grading ([`corestrict_comoduleAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ComoduleAlgebra/Grading/Coarsen.html#TauCeti.GradedAlgebra.corestrict_comoduleAlgebra)). This is the algebraic content of restricting an action to a subgroup `D(M′) ⊆ D(M)`.

### Roadmap coverage

**Layer 0 is partial.** §0.1 is done. §0.2 is done over `S = Spec R` at the level of rings and coactions: the correspondence, graded homomorphisms as equivariant morphisms, homogeneous ideals as stable ideals, invariants as `A₀`, and coarsening as corestriction. Three parts of §0.2 remain:

- the version over a general scheme, for quasi-coherent algebras and compatible with base change;
- the phrasing in terms of invariant closed subschemes;
- the comparison with `GradedQuasicoherentAlgebra` and the `𝔸¹`-action.

Searches of the tree index found nothing for §§0.3–0.5: no quasi-coherent sheaves on `[Spec A/D(M)]`, no good-moduli or coarse-space statement for it, no change-of-group isomorphism, and no periodic rings or relevant elements. **Layers 1–7 are untouched.** The searches found no stack-theoretic `𝒫roj`, no weighted projective stack or scheme, no Rees algebra of a filtration of ideal sheaves, no weighted blow-up, no idealistic exponents and no multi-weighted blow-up. None of the three remaining `Suggested.lean` targets of §§2.2, 4.5 and 5.3 has a declaration.

## The frontier

- **Gradings over a general base (§0.2).** What remains is to sheafify the affine correspondence for `M`-graded quasi-coherent algebras on a scheme `S`, prove that it is compatible with base change, and compare it with `GradedQuasicoherentAlgebra`. Every stack-level layer starts here.
- **Veronese invariance of weighted projective schemes (§2.2).** The target is `P(d w) ≅ P(w)` over `Spec R`. It is stated in `Suggested.lean` and needs only Mathlib's `Proj`, so it can be attempted now.
- **The classical weighted blow-up is a blow-up, affine form (§4.5).** The target: for a finitely generated `⊕ I_n tⁿ ⊆ A[t]`, its `Proj` is `Proj A[I_d t]` for every positive multiple `d` of some `e`. It is statable now and should follow from Veronese invariance of `Proj`.
- **Quek's valuative criterion (§5.3).** The target characterises integrality over a finitely generated graded subalgebra of `A[t]` by valuations. It is statable now and independent of the stack layers.
- **Quotients and the multihomogeneous `Proj` (§§0.3–0.5).** The good-moduli properties of `[Spec A/D(M)] → Spec A₀` are blocked on the algebraic stacks, quasi-coherent sheaves and coarse moduli spaces of SchemeAndStackFoundations §§1.18–1.23. So are the stack-theoretic layers. §0.5 lists §0.3 among its needs, but §0.1 now supplies the Noetherian input to its finiteness statement.

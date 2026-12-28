<!--tauceti-status:v1 {"roadmap":"TannakianCategories","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"fiber functors over k-algebras with base change, Isom functors, and the fpqc stack FIB(C)","state":"untouched"},{"id":"Layer 1","remaining":"resolution property over Dedekind domains, inverse of the §1.3 contracted product and the torsor equivalence, the §1.4 Lie bracket","state":"partial"},{"id":"Layer 2","remaining":"representations of Hopf algebroids, Deligne's reconstruction theorem, fpqc local isomorphism of fiber functors, π(C)","state":"partial"},{"id":"Layer 3","remaining":"Tannakian categories, the gerbe of fiber functors, representations of gerbes","state":"untouched"},{"id":"Layer 4","remaining":"scalar extension C_(A), faithfully flat descent of comodules, Galois descent, super fiber functors and the dimension criterion","state":"untouched"},{"id":"Layer 5","remaining":"tensor derivations of general fiber functors, lifts to dual numbers, first-order deformations of the group","state":"untouched"},{"id":"Layer 6","remaining":"all-object monoidal point representations, G_a comparison, stage-wise comparison category, finite-dimensional local systems","state":"partial"}],"readme_sha":"9bd3da5c3243cbc7b66f1ea4bcc1aa8a3960c23fdc70db1f3b8365da151dff36","roadmap":"TannakianCategories","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: TannakianCategories

This file documents the status of the TannakianCategories roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, a known flat group over a base ring, is largely done. Reconstruction of points over a Noetherian base and the tangent space at the identity are proved. The torsor dictionary of §1.3 is half built, and two smaller pieces remain: the Dedekind resolution property and the Lie bracket. Layer 6 has its group comparison and Layer 2 its basic definition. Fiber functors over algebras, Deligne's reconstruction theorem, gerbes, descent and deformations of general fiber functors (Layers 0, 3–5 and most of 2) have not begun.

### Named results

- **Tannakian reconstruction of points over a Noetherian ring** — for a flat Hopf algebra over a Noetherian ring, the algebra-valued points are exactly the tensor automorphisms of scalar extension on finitely generated comodules ([`fgPointTensorIsoHom_bijective`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/Equivalence.html#TauCeti.Tannaka.fgPointTensorIsoHom_bijective)).
- **Reconstruction from finite projective comodules** — over any commutative ring, a Hopf algebra with the resolution property has as its points the tensor automorphisms on its finite projective comodules ([`projectivePointTensorIsoHom_bijective`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/FiniteProjective.html#TauCeti.Tannaka.projectivePointTensorIsoHom_bijective)), naturally in the value algebra ([`pointsFunctorIsoProjectiveTensorAutFunctor`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/FiniteProjective.html#TauCeti.Tannaka.pointsFunctorIsoProjectiveTensorAutFunctor)).
- **The tangent space at the identity from the fiber functor** — over a Noetherian base, the tensor automorphisms over the dual numbers that reduce to the identity form a group isomorphic to the derivations of `H` at the identity point ([`tensorAutDualNumberKerMulEquivDerivation`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/Tangent.html#TauCeti.Tannaka.tensorAutDualNumberKerMulEquivDerivation)). Through `D ↦ 1 + εD` the tensor derivations are then [the same module](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/Tangent.html#TauCeti.Tannaka.tensorDerivationsLinearEquivDerivation).
- **Points of a directed colimit of Hopf algebras** — they are the inverse limit of the points of the stages, naturally in the value algebra ([`DirectLimit.pointsMulEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/DirectLimit.html#DirectLimit.pointsMulEquiv)). This is the group comparison of §6.2.

### Notable definitions and infrastructure

- **The resolution property** ([`HasResolutionProperty`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Subcomodule/ResolutionProperty.html#TauCeti.Coalgebra.HasResolutionProperty)) says that the regular comodule is a directed union of finite projective subcomodules. It implies flatness, and it holds over fields and for monoid algebras.
- **The contracted product** `(A ⊗ V)^{co H}` ([`contractedProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ComoduleAlgebra/HopfModule/ContractedProduct.html#TauCeti.ComoduleAlgebra.contractedProduct)) is exact, finite and projective on finite projective comodules. It gives the forward functor from torsors to tensor functors.
- **Commutative Hopf algebroids** ([`CommHopfAlgebroid`](https://taucetiproject.org/docs/TauCeti/RingTheory/HopfAlgebroid/Basic.html#TauCeti.CommHopfAlgebroid)) are the rings of functions of affine groupoids acting on `Spec B`. They come with their groupoid of points and with the trivial groupoid `S × S` ([`codiscrete`](https://taucetiproject.org/docs/TauCeti/RingTheory/HopfAlgebroid/Basic.html#TauCeti.CommHopfAlgebroid.codiscrete)). This is where §2.1 starts.

### Roadmap coverage

Layer 1 is partial. §1.2 is done, both for finitely generated comodules over a Noetherian base and under the resolution property. §1.1 is done for flat coalgebras over a Noetherian ring: the core, placing finitely generated submodules in finite subcomodules, and filtered unions. It is also done for one Dedekind statement, that every finitely generated comodule is [a quotient of a finite projective one](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Finite/Dedekind.html#TauCeti.Comodule.exists_finite_projective_subcomodule_cofree_surjective). The resolution property over Dedekind domains is not proved. In §1.3 the inverse functor and the equivalence are missing. In §1.4 only the bracket is missing.

Layer 2 is partial: §2.1 has the definition of Hopf algebroids and their groupoid of points, but no representations, and §§2.2–2.4 are absent.

Layer 6 is partial. §6.2 has its group comparison, but the stage-wise comparison category is not built. In §6.1, all comodules [form a monoidal category](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/Monoidal.html#TauCeti.ComoduleCat.instMonoidalCategory), but point representations have no all-object monoidal structure, and the `𝔾_a` comparison is absent. §6.3 is absent.

Layers 0, 3, 4 and 5 are untouched. Layer 4 has one ingredient of §4.2, that colinearity can be [checked after faithfully flat base change](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/BaseChange.html#LinearMap.map_coact_of_baseChange).

## The frontier

- **The bracket in §1.4** — show that the commutator of tensor derivations corresponds to Tau Ceti's Lie bracket on derivations at the identity.
- **The torsor dictionary of §1.3** — send an exact tensor functor `P` on finite projective comodules to the relative spectrum of `P(H)`, prove that it is a faithfully flat torsor, and prove that this is inverse to the contracted product. The filtered-union and resolution-property inputs now exist.
- **The resolution property over a Dedekind domain** — show that `H` is a filtered union of finite projective subcomodules, and give the two-term resolution. The quotient statement is already proved.
- **Representations of a Hopf algebroid (§2.1)** — comodules over `L` relative to `B`, the category `Rep(S : G)` and its forgetful functor, and the comparison with the bialgebroids of NonsymmetricTannakaReconstruction. This is the prerequisite for Deligne's theorem in §2.2.
- **Layer 0** — fiber functors on a tensor category over a commutative `k`-algebra, their base change, and the `Isom^⊗` functors. The general restriction of tensor automorphisms along a monoidal functor exists ([`tensorAutMapOfIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Tannaka/TensorAutFunctor.html#CategoryTheory.Functor.tensorAutMapOfIso)), but nothing else for this layer does.

<!--tauceti-status:v1 {"roadmap":"TannakianCategories","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f","ts":"2026-12-21T12:28:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"fiber functors over k-algebras with base change, Isom functors, and the fpqc stack FIB(C)","state":"untouched"},{"id":"Layer 1","remaining":"Noetherian/Dedekind §1.1 and resolution property, §1.2 beyond fields, inverse of the §1.3 contracted product, §1.4 link to derivations of H and bracket","state":"partial"},{"id":"Layer 2","remaining":"groupoids as Hopf algebroids, Deligne's reconstruction theorem, fpqc local isomorphism of fiber functors, π(C)","state":"untouched"},{"id":"Layer 3","remaining":"Tannakian categories, the gerbe of fiber functors, representations of gerbes","state":"untouched"},{"id":"Layer 4","remaining":"scalar extension C_(A), faithfully flat descent of comodules, Galois descent, super fiber functors and the dimension criterion","state":"untouched"},{"id":"Layer 5","remaining":"tensor derivations of general fiber functors, lifts to dual numbers, first-order deformations of the group","state":"untouched"},{"id":"Layer 6","remaining":"all-object monoidal point representations, G_a comparison, stage-wise comparison category, finite-dimensional local systems","state":"partial"}],"readme_sha":"9bd3da5c3243cbc7b66f1ea4bcc1aa8a3960c23fdc70db1f3b8365da151dff36","roadmap":"TannakianCategories","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f"}-->
# Status: TannakianCategories

This file documents the status of the TannakianCategories roadmap up until `59c6e45` (2026-12-21T12:28:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the known-group layers have started. Layer 1, a flat group over a base ring, has the first half of its tangent-space theorem and much of the torsor-to-tensor-functor direction. Layer 6 has its inverse-limit group comparison. The general theory has not begun: fiber functors over algebras, groupoids and Deligne's reconstruction theorem, gerbes, descent and deformations (Layers 0, 2–5).

### Named results

- **Tensor derivations are first-order tensor automorphisms** — for a commutative Hopf algebra over a ring, `D ↦ 1 + εD` is an isomorphism from tensor derivations of scalar extension on finite comodules onto the kernel of reduction from the dual numbers ([`tensorDerivationsMulEquivKer`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/TensorDerivation.html#TauCeti.Tannaka.tensorDerivationsMulEquivKer)).
- **The contracted product respects tensor products** — for a torsor `Spec A`, the contracted product with `V ⊗ W` is the tensor product over the base of the contracted products with `V` and `W` ([`contractedProductTensorEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ComoduleAlgebra/HopfModule/ContractedProduct/TensorProduct.html#TauCeti.ComoduleAlgebra.contractedProductTensorEquiv)). This is the monoidality of `Q ↦ Q ×^G V` needed in §1.3.
- **Points of a directed colimit of Hopf algebras** — the points of the colimit are the inverse limit of the points of the stages, naturally in the value algebra ([`DirectLimit.pointsMulEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/DirectLimit.html#DirectLimit.pointsMulEquiv)). This is the group comparison of §6.2.
- **Tannakian reconstruction of points over a field** — the base case of §1.2: algebra-valued points of a commutative Hopf algebra over a field are the tensor automorphisms of scalar extension on its finite-dimensional comodules ([`fgPointTensorIsoEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/Equivalence.html#TauCeti.Tannaka.fgPointTensorIsoEquiv)).

### Notable definitions and infrastructure

- **The contracted product** `(A ⊗ V)^{co H}` ([`contractedProduct`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ComoduleAlgebra/HopfModule/ContractedProduct.html#TauCeti.ComoduleAlgebra.contractedProduct)) is a form of `V` after base change to the torsor. It is exact when tensoring with `A` is, and it takes finite projective comodules to projective modules. That gives the forward functor from torsors to tensor functors.
- **The core of a submodule** ([`Subcomodule.core`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Subcomodule/Core.html#TauCeti.Subcomodule.core)) is the largest subcomodule inside the submodule. Over a flat coalgebra it is cut out by the coaction ([`mem_core_iff_coact_mem_range`](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Subcomodule/Core.html#TauCeti.Subcomodule.mem_core_iff_coact_mem_range)), which is the first statement of §1.1.
- **Tensor derivations** ([`tensorDerivations`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/TensorDerivation.html#TauCeti.Tannaka.tensorDerivations)) are the object that Layer 5 generalises from comodules to arbitrary fiber functors.

### Roadmap coverage

Layer 1 is partial:
- **§1.1:** the core is done. Placing a finitely generated submodule in a finite subcomodule is proved only for projective coalgebras, not yet for flat ones over a Noetherian ring. The Dedekind statements and the resolution property are absent.
- **§1.2:** proved over a field. Over a principal ideal domain with `H` free, only injectivity is known. The Noetherian case is open.
- **§1.3:** has the contracted-product functor with its exactness, finiteness and tensor compatibility. The inverse and the equivalence are missing.
- **§1.4:** has the dual-number isomorphism. The identification with derivations of `H` and the bracket are missing.

Layer 6 is partial:
- **§6.2:** the group comparison is done, and corestriction along an injective coalgebra map is full. The stage-wise comparison category is not built.
- **§6.1:** the all-object monoidal structure on point representations and the `𝔾_a` nilpotent comparison are not present.
- **§6.3:** the finite-dimensional local-system category is not present.

Layers 0, 2, 3, 4 and 5 are untouched. For Layer 4, one ingredient of §4.2 has landed: colinearity can be [checked after faithfully flat base change](https://taucetiproject.org/docs/TauCeti/Algebra/Coalgebra/Comodule/BaseChange.html#LinearMap.map_coact_of_baseChange). The descent equivalence itself is not proved.

## The frontier

- **The rest of §1.4** — identify the kernel of reduction with the derivations of `H` at the identity point, through Tau Ceti's tangent kernel. Then show that the commutator of tensor derivations is the Lie bracket. The dual-number side is now in place.
- **The torsor dictionary of §1.3** — send an exact tensor functor `P` to the relative spectrum of `P(H)`, show it is a faithfully flat torsor, and prove the two constructions are inverse. This needs `P` extended to the regular comodule, and so the filtered-union statements of §1.1.
- **§1.1–1.2 over a Noetherian base** — finite subcomodules for flat rather than projective `H`. Then the resolution property over Dedekind domains, and bijectivity of the points-to-tensor-automorphisms map beyond fields.
- **Layer 0** — fiber functors on a tensor category over a commutative `k`-algebra, their base change, and the `Isom^⊗` functors. Every later general layer starts here, and nothing for it exists yet.
- **§6.1 all-object monoidal structure** — the diagonal tensor product on all point representations and a monoidal form of the existing equivalence with comodules. The finite case is already symmetric monoidal and rigid.

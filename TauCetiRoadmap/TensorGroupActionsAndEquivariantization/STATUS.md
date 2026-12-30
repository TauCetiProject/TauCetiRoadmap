<!--tauceti-status:v1 {"roadmap":"TensorGroupActionsAndEquivariantization","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"pivotal actions (§0.1); equivariant internal Homs, scalar change, module functors (§0.2); relative tensor and C_A^loc (§0.3); §0.4","state":"partial"},{"id":"Layer 1","remaining":"§1.1 abelian/semisimple C^G, second adjunction, Rep(G) embedding, FPdim; §1.1a Rep equivalence; §1.1b equivalence; §1.2 cocycle and simples; §1.3","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"semilinear functors and scalar extension D_L (5.1), Hom descent isomorphism (5.2), effective descent (5.3), 5.4–5.5","state":"untouched"}],"readme_sha":"d2ebfd8a97c05e7ee26c3c762fe417a334e4b86204c9a6a5b2ba7937205dba02","roadmap":"TensorGroupActionsAndEquivariantization","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: TensorGroupActionsAndEquivariantization

This file documents the status of the TensorGroupActionsAndEquivariantization roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 1 are partial. The equivariantization category C^G is braided for braided actions and has finite limits, colimits and Maschke splitting. The smash product H # R[G] has a unique Hopf structure, and the stabilizer extension of §1.2 exists. De-equivariantization (Layer 2), braided G-crossed categories (Layer 3), the VOA comparison (Layer 4) and Galois descent of categories (Layer 5) have not begun.

### Named results

- **The braided category of equivariant objects.** For an action by braided monoidal functors, the monoidal category C^G ([`instMonoidalCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/EquivariantObject/Monoidal.html#TauCeti.EquivariantObject.instMonoidalCategory)) carries the braiding of C with a braided forgetful functor, and it is symmetric when C is ([`instBraidedCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/EquivariantObject/Braided.html#TauCeti.EquivariantObject.instBraidedCategory)).
- **Maschke's theorem for equivariant objects.** For finite G of invertible order, averaging conjugates shows that an equivariant morphism splits exactly when its underlying morphism does ([`isSplitEpi_iff`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/EquivariantObject/Maschke.html#TauCeti.EquivariantObject.isSplitEpi_iff)).
- **The Hopf structure on H # R[G] and its uniqueness.** Its antipode is S(h # g) = φ_{g⁻¹}(S h) # g⁻¹, with no division by |G| ([`instHopfAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ModuleAlgebra/SmashProduct/MonoidAlgebra.html#TauCeti.LeftModuleAlgebra.SmashProduct.instHopfAlgebra)). It is the only Hopf structure for which both inclusions are bialgebra maps ([`eq_instHopfAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ModuleAlgebra/SmashProduct/MonoidAlgebra.html#TauCeti.LeftModuleAlgebra.SmashProduct.eq_instHopfAlgebra)).
- **Equivariant modules are modules over the equivariant algebra.** For a monoid object A in C^G, the A-modules in C^G are the equivariant objects for the induced action on modules over A's underlying algebra ([`modEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/EquivariantObject/Mod.html#TauCeti.EquivariantObject.modEquivalence)).
- **Induction is left adjoint to forgetting.** When C has G-indexed coproducts, X ↦ ⊕_g g·X is left adjoint to the forgetful functor from C^G ([`inductionForgetAdjunction`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/EquivariantObject/Induction.html#TauCeti.EquivariantObject.inductionForgetAdjunction)).

### Notable definitions and infrastructure

- **Actions by monoidal functors.** In [`TensorAction`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/TensorAction/Basic.html#TauCeti.TensorAction), each functor s ⊙ X is monoidal. In the main example, a group of bialgebra automorphisms [acts on H-modules by monoidal twisting functors](https://taucetiproject.org/docs/TauCeti/Algebra/Category/HopfModuleCat/TensorAction.html#MonoidHom.hopfModuleCatTensorAction).
- **Stabilizer pairs.** The pairs (c, v : c·X ≅ X) form [an extension of G by Aut X](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/EquivariantObject/StabilizerPair.html#TauCeti.StabilizerPair.groupExtension). Its splittings [are the equivariant structures on X](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/EquivariantObject/StabilizerPair.html#TauCeti.StabilizerPair.splittingEquiv). This is the group of §1.2, before any simplicity or scalar hypothesis.
- **Local modules.** A right A-module is [local](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Mod/Local.html#TauCeti.isLocalRightMod) when its action absorbs the double braiding with A. When θ_A = id, locality is [equivalent to the twist being a module map](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Mod/Local.html#TauCeti.isLocalRightMod_iff_isModHom_twist).

### Roadmap coverage

Layer 0 is partial.

- **§0.1** has the action class and its comparisons. It also has [transport along equivalences](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/Transport.html#CategoryTheory.Equivalence.transportMonoidalLeftAction), restriction along monoidal functors and group homomorphisms, braided actions, and functors induced on C^G. No pivotal actions were found.
- **§0.2** has the action on modules and the equivariant-module equivalence. Equivariant internal Homs, scalar change and module functors were not found.
- **§0.3** has locality and its criteria, but no relative tensor product or C_A^loc.
- **§0.4** has not begun.

Layer 1 is partial.

- **§1.1** has the monoidal structure, the braiding, induction as a left adjoint, finite limits and colimits created by the forgetful functor, and the Maschke splitting lemmas. The second adjunction, the abelian structure, the semisimplicity statement, duals, the Rep(G) embedding and the FP-dimension formula remain.
- **§1.1a** has the Hopf structure, its uniqueness and the twisting tensor action. The equivalence and the R-matrix refinement remain.
- **§1.1b** has lifting data at group level only.
- **§1.2** has the stabilizer extension, but not the scalar cocycle or the classification of simples.
- **§1.3** has not begun.

Layers 2, 3, 4 and 5 are untouched. For Layer 5, [conjugation of morphisms](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/EquivariantObject/Basic.html#TauCeti.EquivariantObject.conjHom), with the equivariant morphisms as fixed points, is the action §5.2 uses. Semilinear functors, D_L and the descent isomorphism are absent.

## The frontier

- **Rep(H # k[G]) ≃ Rep(H)^G (§1.1a).** The Hopf structure, its uniqueness and the twisting action on H-modules are in place. Still to build: the functors, with action (h # g)v = π(h)u_g(v), their tensor diagrams, and the R-matrix refinement.
- **Abelian structure and semisimplicity of C^G (§1.1).** Finite limits, finite colimits and Maschke splitting are proved. Still needed: the abelian structure, semisimplicity for semisimple C with |G| invertible, the right adjoint of forgetting, and the Rep(G) embedding.
- **Simple equivariant objects over an orbit (§1.2).** The extension of pairs and its splittings work for any object. Still needed: the normalized scalar 2-cocycle for simple X in fusion C, the projective-representation classification and the formula FPdim(Y) = [G:G_X] dim V FPdim(X).
- **Relative tensor product of local modules (§0.3).** Still needed: ⊗_A as a coequalizer, closure of local modules under it, the descended braiding and the hexagons.
- **Rep(E) ≃ Rep(N)^Q (§1.1b).** Lifting data handle the group theory; what remains is the coherent action of Q on Rep(N) with η = π(d_{qr}), and the tensor equivalence built from it.

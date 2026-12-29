<!--tauceti-status:v1 {"roadmap":"TensorGroupActionsAndEquivariantization","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 intertwiners/transport/braided actions; §0.2 internal Homs and scalar change; §0.3 relative tensor and braided C_A^loc; §0.4","state":"partial"},{"id":"Layer 1","remaining":"§1.1 second adjunction, abelian/semisimple, braiding, Rep(G) embedding; §1.1a uniqueness and Rep equivalence; §1.1b equivalence; §1.2; §1.3","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"semilinear functors and scalar extension D_L (5.1), descent of morphisms (5.2), effective descent (5.3), 5.4–5.5","state":"untouched"}],"readme_sha":"d2ebfd8a97c05e7ee26c3c762fe417a334e4b86204c9a6a5b2ba7937205dba02","roadmap":"TensorGroupActionsAndEquivariantization","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: TensorGroupActionsAndEquivariantization

This file documents the status of the TensorGroupActionsAndEquivariantization roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 1 are partial. Actions by monoidal functors, the monoidal category of equivariant objects, induction, equivariant modules, local modules and the Hopf structure on H # R[G] are in place. Nothing has begun for de-equivariantization (Layer 2), braided G-crossed categories (Layer 3), the VOA comparison (Layer 4) or Galois descent of categories (Layer 5).

### Named results

- **Equivariant modules are modules over the equivariant algebra.** For a monoid object A in C^G, the A-modules in C^G are the equivariant objects for the induced action on modules over A's underlying algebra ([`modEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/EquivariantObject/Mod.html#TauCeti.EquivariantObject.modEquivalence)).
- **The monoidal category of equivariant objects.** For an action by monoidal functors, equivariant objects tensor through the action's comparisons, with strong monoidal forgetful functor and no finiteness of the group ([`instMonoidalCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/EquivariantObject/Monoidal.html#TauCeti.EquivariantObject.instMonoidalCategory)).
- **Induction is left adjoint to forgetting.** When C has G-indexed coproducts, X ↦ ⊕_g g·X is left adjoint to the forgetful functor from C^G ([`inductionForgetAdjunction`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/EquivariantObject/Induction.html#TauCeti.EquivariantObject.inductionForgetAdjunction)).
- **The Hopf structure on the smash product H # R[G].** For G acting on a Hopf algebra by bialgebra automorphisms, the smash product with the group algebra is a Hopf algebra with antipode S(h # g) = φ_{g⁻¹}(S h) # g⁻¹, proved without dividing by |G| ([`instHopfAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ModuleAlgebra/SmashProduct/MonoidAlgebra.html#TauCeti.LeftModuleAlgebra.SmashProduct.instHopfAlgebra)).
- **Maschke's theorem for semilinear representations.** For a finite group of order invertible in R acting semilinearly on a module, averaging gives every G-stable submodule a G-stable complement ([`Submodule.exists_isCompl_forall_smul_mem`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/LinearMap/Semilinear/Average.html#Submodule.exists_isCompl_forall_smul_mem)).

### Notable definitions and infrastructure

- **Actions by monoidal functors.** In [`TensorAction`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/TensorAction.html#TauCeti.TensorAction) each functor s ⊙ X is monoidal and the action's structure maps are monoidal transformations. Group actions are the discrete case. The action passes to [monoid objects](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/Mon.html#TauCeti.TensorAction.instMonoidalLeftActionMon), the base of the equivariant-algebra results above.
- **Local modules.** A right A-module is [local](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Mod/Local.html#TauCeti.isLocalRightMod) when its action absorbs the double braiding with A. When θ_A = id, locality is [equivalent to the twist being a module map](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Mod/Local.html#TauCeti.isLocalRightMod_iff_isModHom_twist). These give §0.3 its objects, not yet its tensor product.
- **Lifting data for group extensions.** For a normalized section, homomorphisms out of the extension [correspond to](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/Lift.html#GroupExtension.Section.liftDataEquiv) a homomorphism on the kernel together with elements u_q satisfying the conjugation and factor-set laws. This is the object-level content of §1.1b's restriction functor.

### Roadmap coverage

Layer 0 is partial. For §0.1 the action class and its tensor and unit comparisons exist. No monoidal intertwining functors, restriction, transport or braided and pivotal actions were found. For §0.2 the action on monoid objects and modules and the equivariant-module equivalence are done. Internal Homs, scalar change and equivariant module functors remain. For §0.3 locality is defined, with its regular, free and twist criteria. The relative tensor product, the braided category C_A^loc and the ribbon endpoint remain. §0.4 has not begun.

Layer 1 is partial. In §1.1 the monoidal structure, the strong monoidal forgetful functor and the induction-forget adjunction are done. The second adjunction, the abelian and finiteness statements, semisimplicity, the braiding, the Rep(G) embedding and the FP-dimension formula remain. In §1.1a the Hopf structure is done. Uniqueness, Rep(H # k[G]) ≃ Rep(H)^G and the R-matrix refinement remain. §1.1b has factor sets, gauge changes and lifting data at group level, but no coherent action on Rep(N) and no tensor equivalence. §1.2 and §1.3 have not begun.

Layers 2, 3 and 4 are untouched. Layer 5 is new to the README and also untouched. Its vector-space descent lemmas ([`span_invariants_eq_top`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GaloisDescent/Span.html#TauCeti.GaloisDescent.span_invariants_eq_top)) and crossed-system algebras exist, but there are no semilinear functors, no scalar extension D_L of a category and no descent statement.

## The frontier

- **The other adjunction and semisimplicity of C^G (§1.1).** Induction is now in place. What remains is the right-adjoint side for finite G, the abelian structure, and semisimplicity by averaging a splitting, for which module-level averaging exists.
- **Relative tensor product of local modules (§0.3).** Locality and its criteria are defined. Still to do: ⊗_A as a coequalizer, closure of local modules under it, the descended braiding, and the hexagons. §0.4 and Layer 4 both wait on this.
- **Rep(E) ≃ Rep(N)^Q (§1.1b).** Lifting data do the group theory; what remains is the coherent action of Q on Rep(N) with η = π(d_{qr}), and the tensor equivalence built from it.
- **Representations of H # k[G] as equivariant H-modules (§1.1a).** With the Hopf structure and the monoidal C^G both in place, the twisted modules T_g, the equivalence, its tensor diagrams and Hopf-structure uniqueness remain.
- **Semilinear functors and scalar extension of categories (§5.1).** This opens the Galois-descent layer; its inputs, the §0.1 action data and idempotent completion, exist.

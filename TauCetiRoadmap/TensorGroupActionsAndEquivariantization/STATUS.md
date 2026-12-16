<!--tauceti-status:v1 {"roadmap":"TensorGroupActionsAndEquivariantization","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f","ts":"2026-12-15T02:42:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"coherent tensor actions (0.1), actions on algebras/modules (0.2), local modules (0.3) and their equivariantization (0.4)","state":"untouched"},{"id":"Layer 1","remaining":"Rep_fd(H#k[G]) ≃ Rep_fd(H)^G and R-matrix part of 1.1a; C^G (1.1), normal extensions (1.1b), stabilizer cocycles (1.2), crossed products (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"7f8bc6357d40418355663770d8aa045ad7bd40340176b5ffd196700032e7c815","roadmap":"TensorGroupActionsAndEquivariantization","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f"}-->
# Status: TensorGroupActionsAndEquivariantization

This file documents the status of the TensorGroupActionsAndEquivariantization roadmap up until `bc7cb2e` (2026-12-15T02:42:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One piece of Layer 1 has landed: the Hopf-algebra part of the Hopf-automorphism specialisation (§1.1a), which equips the smash product H # k[G] with its coproduct, counit and antipode. The coherent tensor actions of Layer 0, the equivariantization category itself, de-equivariantization, braided G-crossed categories and the VOA comparison have not begun. A search of the tree index finds no declarations realising any of them.

### Named results

- **The Hopf structure on the smash product H # R[G]**: when a group G acts on a Hopf algebra H by bialgebra automorphisms, the smash product with the group algebra is a Hopf algebra with antipode S(h # g) = φ_{g⁻¹}(S h) # g⁻¹. Both antipode identities are proved without dividing by |G| ([`instHopfAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ModuleAlgebra/SmashProduct/MonoidAlgebra.html#TauCeti.LeftModuleAlgebra.SmashProduct.instHopfAlgebra), [`antipode`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ModuleAlgebra/SmashProduct/MonoidAlgebra.html#TauCeti.LeftModuleAlgebra.SmashProduct.antipode)).
- **The bialgebra structure on H # R[M]**: for a monoid acting by bialgebra endomorphisms, Δ(h # m) = Σ (h₁ # m) ⊗ (h₂ # m) and ε(h # m) = ε(h) make the smash product a bialgebra. Both generator inclusions are bialgebra maps ([`instBialgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ModuleAlgebra/SmashProduct/MonoidAlgebra.html#TauCeti.LeftModuleAlgebra.SmashProduct.instBialgebra)).

### Notable definitions and infrastructure

- **Monoid actions as module-algebra structures.** An action of M on A by algebra endomorphisms becomes a module-algebra structure over R[M], in which single m r acts as r • φ_m ([`ofMonoidHom`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ModuleAlgebra/MonoidAlgebra.html#TauCeti.LeftModuleAlgebra.ofMonoidHom)). This puts group actions on Hopf algebras inside the general smash-product machinery.
- **The compatible-module dictionary for smash products.** This comes from a supplier roadmap. Linear maps of A # H-modules are the H-equivariant A-linear maps ([`linearMapEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ModuleAlgebra/SmashProduct/Module.html#TauCeti.LeftModuleAlgebra.SmashProduct.linearMapEquiv)). It is the morphism-level input for the comparison Rep_fd(H # k[G]) ≃ Rep_fd(H)^G.

### Roadmap coverage

Layer 1 is partial. In §1.1a, only the Hopf structure on the smash algebra is done. Still missing are the twisted action T_g on H-modules, the tensor equivalence Rep_fd(H # k[G]) ≃ Rep_fd(H)^G, the dimension and semisimplicity statements, and the R-matrix and ribbon refinement. Nothing has landed for the general equivariantization C^G (§1.1), finite normal extensions (§1.1b), stabilizer cocycles (§1.2) or crossed products and the Morita comparison (§1.3). Layers 0, 2, 3 and 4 are untouched. For Layer 0, the tree holds only plain categorical actions of a monoid, encoded as pseudofunctors ([`pseudofunctorEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/Pseudofunctor.html#CategoryTheory.MonoidalCategory.MonoidalLeftAction.pseudofunctorEquiv)). It has no actions by strong monoidal autoequivalences with tensorator coherence, no local-module category (§0.3) and no equivariant local modules (§0.4).

## The frontier

- **Representations of H # k[G] as equivariant H-modules.** The Hopf structure and the compatible-module dictionary are in place. What remains is the twisted modules T_g(V), with π_g(h) = π(φ_{g⁻¹} h), and the tensor equivalence Rep_fd(H # k[G]) ≃ Rep_fd(H)^G, together with its tensor and unit diagrams. The objectwise statement can be written down before the general equivariantization category exists.
- **Coherent tensor actions (§0.1).** This means actions by exact linear strong monoidal autoequivalences, with monoidal η_{g,h} and unit comparisons, plus intertwining functors and transport. The existing pseudofunctor encoding of categorical actions is a possible starting point, but nothing in it is monoidal yet. Every later layer depends on this.
- **The equivariantization category C^G (§1.1).** This needs §0.1 and the underlying equivariant-object category from SheafTheoreticSmithTheory §7.3. A search of the tree index finds no such category for a categorical group action, so that supplier input also appears to be outstanding.
- **Local modules over a commutative algebra (§0.3).** This is the relative tensor product over a commutative algebra in a semisimple braided category and the braided category C_A^loc. It is independent of the group-action layers and of any VOA input. Nothing has landed for it.
- **Finite normal extensions (§1.1b).** The equivalence Rep_fd(E) ≃ Rep_fd(N)^{E/N}, with non-trivial coherence, is self-contained group representation theory once §0.1 and §1.1 provide the coherent-action and equivariant-object carriers.

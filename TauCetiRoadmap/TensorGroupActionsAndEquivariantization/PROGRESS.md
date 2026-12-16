# Progress log: TensorGroupActionsAndEquivariantization

An append-only record of what landed on the TensorGroupActionsAndEquivariantization roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"07b40f280a0e45654ff623ed3193024961fe9c98","prs":[59812],"roadmap":"TensorGroupActionsAndEquivariantization","to_sha":"bc7cb2e1eadb2c76f818a520eb6957b25df51b1f"}-->
## TensorGroupActionsAndEquivariantization: 2026-12-15 to 2026-12-15 (`07b40f2` to `bc7cb2e`)

The roadmap's first result is the Hopf algebra structure on the smash product H # R[G] (TauCeti#59812). When a group G acts on a Hopf algebra H by bialgebra automorphisms, [the smash product](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ModuleAlgebra/SmashProduct/MonoidAlgebra.html#TauCeti.LeftModuleAlgebra.SmashProduct.instHopfAlgebra) with the group algebra is now a Hopf algebra. Its antipode is [S(h # g) = φ_{g⁻¹}(S h) # g⁻¹](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ModuleAlgebra/SmashProduct/MonoidAlgebra.html#TauCeti.LeftModuleAlgebra.SmashProduct.antipode), and both antipode identities are proved without dividing by |G|. One step earlier, for a monoid M acting by bialgebra endomorphisms, H # R[M] gets [a bialgebra structure](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ModuleAlgebra/SmashProduct/MonoidAlgebra.html#TauCeti.LeftModuleAlgebra.SmashProduct.instBialgebra) with Δ(h # m) = Σ (h₁ # m) ⊗ (h₂ # m) and ε(h # m) = ε(h). The two inclusions h ↦ h # 1 and x ↦ 1 # x are bialgebra maps that commute with the antipodes.

The supporting work turns a monoid action by algebra endomorphisms into [a module-algebra structure over R[M]](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/ModuleAlgebra/MonoidAlgebra.html#TauCeti.LeftModuleAlgebra.ofMonoidHom). It also proves the product formula (a # m)(b # x) = a φ_m(b) # mx and reduces smash compatibility to the covariance relation on the elements of M. This is the Hopf-structure step of §1.1a. That section's equivalence Rep_fd(H # k[G]) ≃ Rep_fd(H)^G, the action on H-modules and the R-matrix refinement have not landed, and the tree index shows nothing yet for the coherent tensor actions of Layer 0 or for the later layers.

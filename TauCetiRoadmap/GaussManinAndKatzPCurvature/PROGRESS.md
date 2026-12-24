# Progress log: GaussManinAndKatzPCurvature

An append-only record of what landed on the GaussManinAndKatzPCurvature roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"df8ad1b12dfb9e98c2565042974e817d72896cc3","prs":[61688,61702],"roadmap":"GaussManinAndKatzPCurvature","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
## GaussManinAndKatzPCurvature: 2026-12-18 to 2026-12-19 (`df8ad1b` to `9c8134d`)

Two identities from the Cartan calculus of Layer 0 landed for the algebraic de Rham complex of a ring map. The [Cartan commutator](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.deRhamLieDeriv_contractLeft_commutator) says that commuting the Lie derivative along δ with contraction along ε gives contraction along the bracket [δ, ε] (TauCeti#61702). The [scaling formula](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/LieDerivative.html#Derivation.deRhamLieDeriv_smul_derivation) gives the Lie derivative along s·δ as s times the Lie derivative along δ, plus ds wedged with contraction by δ (TauCeti#61688).

These join the existing Cartan homotopy formula and the identity L_[δ₁,δ₂] = [L_δ₁, L_δ₂]. Together they give the commutator and scaling laws of §0.2, for rings only. The characteristic-`p` identity (L_D)^p = L_{D^p} and the relative Lie derivative for compatible pairs of derivations are still missing, and nothing has been globalized to schemes yet.

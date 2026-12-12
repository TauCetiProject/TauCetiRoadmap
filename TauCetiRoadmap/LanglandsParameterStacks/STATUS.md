<!--tauceti-status:v1 {"roadmap":"LanglandsParameterStacks","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"condensed parameters 0.2, Par_P and finite wild ramification in 0.3, Weil models 0.4, classical side of 0.5, 0.7-0.9; 0.1 section equivalence","state":"partial"},{"id":"Layer 1","remaining":"only the 1.12 zero-fibre ideal exists; invariant forms, Chevalley restriction, and 1.1-1.11, 1.13-1.18 remain","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"5468b00cd8883ccb283358c4b4c41ae9e50a239ffa2df88a951cfb688b9602e8","roadmap":"LanglandsParameterStacks","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: LanglandsParameterStacks

This file documents the status of the LanglandsParameterStacks roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 0 is the most advanced. It has cocycle restriction and continuity (0.1), all of 0.3's group theory (open kernels, the wild cutoff, inflation and descent), and the abstract group theory of wild inertial parameters and twisted centralizers (0.5–0.6). Condensed coefficients and everything over an actual local field are still missing. Layer 1 has only the zero-fibre ideal of 1.12. No work toward Layers 2 and 4–6 is on record.

### Named results

- **Inflation–descent equivalence**: when an action factors through Γ ⧸ P, crossed cocycles of Γ ⧸ P correspond bijectively to cocycles of Γ trivial on P. It commutes with gauge and respects continuity ([`inflateEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Inflation.html#TauCeti.CrossedCocycle.inflateEquiv)).
- **Inflation is injective on nonabelian H¹**: two cocycles of Γ ⧸ P whose inflations are gauge equivalent are already gauge equivalent. The image of inflation is the classes of cocycles trivial on P ([`GaugeClass.inflate_injective`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Inflation.html#TauCeti.CrossedCocycle.GaugeClass.inflate_injective), [`GaugeClass.range_inflate`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Inflation.html#TauCeti.CrossedCocycle.GaugeClass.range_inflate)).
- **The twisted centralizer splits**: choose a section φ of π extending a wild inertial parameter ρ. Then ρ's twisted centralizer is the semidirect product of W with the centralizer of ρ in ker π, acting through conjugation by φ. The subgroup itself does not depend on φ ([`twistedCentralizerMulEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/WildInertialParameter/TwistedCentralizer.html#TauCeti.WildInertialParameter.twistedCentralizerMulEquiv)).
- **Openness of the wild cutoff**: take compact P, a cocycle continuous on P, and η continuous into discrete Q. Then the cutoff is open in P exactly when the cocycle has finite image there ([`isOpen_wildCutoff_subgroupOf_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/WildCutoff.html#TauCeti.CrossedCocycle.isOpen_wildCutoff_subgroupOf_iff)).
- **Points of the coadjoint nilpotent cone of GLₙ are nilpotent**: by Cayley–Hamilton, if the trace covector of a matrix Y over a commutative k-algebra lies on the cone, then Yⁿ = 0 ([`pow_eq_zero_of_coadjointNilpotentConeIdeal_le_ker`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Adjoint/Coadjoint/NilpotentCone.html#TauCeti.GeneralLinear.pow_eq_zero_of_coadjointNilpotentConeIdeal_le_ker)).

### Notable definitions and infrastructure

- **Wild inertial parameters** ([`WildInertialParameter`](https://taucetiproject.org/docs/TauCeti/GroupTheory/WildInertialParameter/Basic.html#TauCeti.WildInertialParameter)) are homomorphisms P → L that are restrictions of some section of π : L → W. The section's existence is a condition, not part of the data. The kernel of π acts on them by conjugation. For L = H ⋊ W, their first coordinates are exactly the restrictions of crossed cocycles of W, and conjugation by inl h acts as gauge ([`range_toCrossedCocycle`](https://taucetiproject.org/docs/TauCeti/GroupTheory/WildInertialParameter/Basic.html#TauCeti.WildInertialParameter.range_toCrossedCocycle)).
- **The wild cutoff** ([`wildCutoff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/WildCutoff.html#TauCeti.CrossedCocycle.wildCutoff)) is the largest subgroup of P ∩ ker η that kills the cocycle. It is gauge invariant and compatible with pullback. Together with descent, it is what will cut out the finite-wild pieces of 0.3 and 1.2.
- **The coadjoint nilpotent cone ideal** ([`coadjointNilpotentConeIdeal`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/Lie/Adjoint/CoadjointNilpotentCone.html#TauCeti.coadjointNilpotentConeIdeal)) is generated by the invariant functions on 𝔤* that vanish at the origin. It is the dual nullcone that 1.16 and 1.18 need.

### Roadmap coverage

Layer 0 is partial.
- **0.1** has restriction and continuity. The section equivalence is not established here.
- **0.3** is done as group theory: the open-kernel criterion, the cutoff, and inflation and descent with gauge and continuity. The finite-wild pieces Par_P and finite wild ramification of every parameter are not done; both need 0.2.
- **0.5–0.6** are done in abstract form, through the twisted centralizer's splitting. Classical admissible parameters and their Ĝ-conjugacy classes are absent.
- **0.2, 0.4 and 0.7–0.9** have not started.

Layer 1 is partial only through 1.12. The zero-fibre ideal and its GL₂ and 𝔾ₘ checks are in, but not invariant forms, Chevalley restriction or the geometric-point criterion. Everything else in Layer 1 is untouched. Layers 2, 4, 5 and 6 have nothing. Layer 3 is unassessed: a general pseudocharacter file exists, but whether it meets 3.1 is not established here.

## The frontier

- **Condensed L-parameters (0.2)**: the relatively discrete coefficient algebra and its description by sections over profinite sets. This is the main blocker. Par_P, finite wild ramification (0.3), Weil models (0.4) and 1.1 all wait on it.
- **The section equivalence of 0.1**: identify cocycles with lifts to H ⋊ Q, with gauge becoming conjugation by inl h. The wild-parameter API proves the gauge–conjugation identity for first coordinates, but the general equivalence is not established here.
- **Classical wild parameters and the Weil centre (0.5, 0.7)**: admissible parameters of W_F × SL₂(ℂ), and their restriction to wild inertia. Separately, the trivial centre of W_F, which 0.8 needs and which rests on local class field theory.
- **Complete 1.12**: invariant nondegenerate forms in very good characteristic, to feed the existing adjoint–coadjoint correspondence. Then Chevalley restriction k[𝔤]^G ≅ k[𝔱]^W and the geometric-point criterion.
- **The cocycle scheme and flatness (1.1–1.5)**: these wait on the SmoothRepresentationsOfLocalGroups SR.6.1 cocycle scheme and on 0.4.

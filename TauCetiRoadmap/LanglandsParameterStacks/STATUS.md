<!--tauceti-status:v1 {"roadmap":"LanglandsParameterStacks","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"condensed parameters 0.2, Par_P and finite wild ramification in 0.3, Weil models 0.4, classical admissible parameters 0.5, and 0.7-0.9","state":"partial"},{"id":"Layer 1","remaining":"only the 1.12 zero-fibre ideal exists; invariant forms, Chevalley restriction, and 1.1-1.11, 1.13-1.18 remain","state":"partial"},{"id":"Layer 2","remaining":"free-group cocycle equivalence exists as groundwork; 2.7 coordinate diagram and everything after it remain","state":"untouched"},{"id":"Layer 3","remaining":"3.1 has pseudocharacters and determinants but no rational trace-determinant bijection; 3.2-3.9 remain","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"079e7e47e198f027cdc67f6f1163949ebf14aef6e7fbc629c0aaaa9ba3cb74b0","roadmap":"LanglandsParameterStacks","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: LanglandsParameterStacks

This file documents the status of the LanglandsParameterStacks roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is finished. Layer 0 is furthest along. §0.1 is now complete. §0.3 is done as group theory, and §0.5–0.6 are done in abstract form. Condensed coefficients and everything over an actual local field are still missing. Layer 1 has only the zero-fibre ideal of §1.12. Layer 3 has only the pseudocharacter and determinant input of §3.1. Layers 2 and 4–6 have not begun.

### Named results

- **The section equivalence for crossed cocycles**: crossed cocycles for β ∘ η are the same as homomorphisms Γ → H ⋊ Q lifting η, with the first coordinate as inverse. Under it, gauge by h becomes [conjugation by inl h](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Splitting.html#TauCeti.CrossedCocycle.toSemidirectHom_smul) ([`semidirectHomEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Splitting.html#TauCeti.CrossedCocycle.semidirectHomEquiv), [`isConj_toSplitting_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Splitting.html#TauCeti.CrossedCocycle.isConj_toSplitting_iff)).
- **The inflation–descent equivalence**: when an action factors through Γ ⧸ P, cocycles of Γ ⧸ P correspond bijectively to cocycles of Γ trivial on P. The correspondence commutes with gauge and respects continuity, and on nonabelian H¹ inflation is [injective](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Inflation.html#TauCeti.CrossedCocycle.GaugeClass.inflate_injective) ([`inflateEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/Inflation.html#TauCeti.CrossedCocycle.inflateEquiv)).
- **The twisted centralizer splits**: any section φ extending a wild inertial parameter ρ identifies ρ's twisted centralizer with a semidirect product of W and the centralizer of ρ in ker π. The subgroup itself does not depend on φ ([`twistedCentralizerMulEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/WildInertialParameter/TwistedCentralizer.html#TauCeti.WildInertialParameter.twistedCentralizerMulEquiv)).
- **Openness of the wild cutoff**: for compact P, the cutoff of a cocycle is open in P exactly when the cocycle has finite image there ([`isOpen_wildCutoff_subgroupOf_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/WildCutoff.html#TauCeti.CrossedCocycle.isOpen_wildCutoff_subgroupOf_iff)).
- **Free-group cocycles are generator values**: on a free group, a crossed cocycle is the same thing as an arbitrary family of values on the generators ([`freeGroupEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/FreeGroup.html#TauCeti.CrossedCocycle.freeGroupEquiv)). This is the set-level form of Z¹(Fₙ, Ĥ) ≅ Ĥⁿ.

### Notable definitions and infrastructure

- **Wild inertial parameters** ([`WildInertialParameter`](https://taucetiproject.org/docs/TauCeti/GroupTheory/WildInertialParameter/Basic.html#TauCeti.WildInertialParameter)) are homomorphisms P → L that are restrictions of some section of π. The section's existence is a condition, not data. For L = H ⋊ W, their first coordinates are exactly the restricted crossed cocycles.
- **The wild cutoff** ([`wildCutoff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/WildCutoff.html#TauCeti.CrossedCocycle.wildCutoff)) is the largest subgroup of P ∩ ker η that kills the cocycle. It is gauge invariant. Together with descent, it is what will cut out the finite-wild pieces of §0.3 and §1.2.
- **The coadjoint nilpotent cone ideal** ([`coadjointNilpotentConeIdeal`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Tangent/Lie/Adjoint/CoadjointNilpotentCone.html#TauCeti.coadjointNilpotentConeIdeal)) is generated by the invariant functions on 𝔤* that vanish at the origin. It is the dual nullcone that §1.16 and §1.18 need. For GLₙ, its points are nilpotent matrices.

### Roadmap coverage

**Layer 0 is partial.**
- **§0.1 is done.** It has restriction, continuity, the section equivalence and gauge as conjugation.
- **§0.3 is done as group theory**: open kernels, the cutoff, and inflation and descent. Two pieces are missing, Par_P and finite wild ramification of every parameter, and both need §0.2.
- **§0.5–0.6 are done abstractly.** Classical admissible parameters are absent.
- **§0.2, §0.4 and §0.7–0.9 are untouched.** A search found no condensed parameters, geometric degree or Tate character, Weil-centre theorem or enhancement group S_ρ.

**Layer 1 is partial through §1.12 only.** It has the zero-fibre ideal with its GL₂ and 𝔾ₘ checks. It does not have invariant forms in very good characteristic or Chevalley restriction.

**Layer 3 is partial through §3.1 only.** The tree has [pseudocharacters](https://taucetiproject.org/docs/TauCeti/RingTheory/Pseudocharacter/Basic.html#TauCeti.IsPseudocharacter), Chenevier determinants and the theorem that [the trace of a determinant is a pseudocharacter](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Pseudocharacter.html#TauCeti.Determinant.isPseudocharacter_trace). No rational trace–determinant bijection was found, and §3.2–3.9 have nothing.

**Layers 2, 4, 5 and 6 are untouched.** The free-group equivalence is groundwork for §2.7, but none of §2.7's milestones is proved.

## The frontier

- **Free-group coordinate rings (§2.7)**: turn the free-group equivalence into the twisted coordinate diagram O(Ĥⁿ), with word maps that evaluate the universal cocycle and are compatible with gauge coactions. The diagram also needs its sifted index category. This waits on the IntegralHeckeAndGaloisDeterminants §0.7 index category.
- **Condensed L-parameters (§0.2)**: the relatively discrete coefficient algebra and its description by sections over profinite sets. This is the main blocker. Par_P and finite wild ramification (§0.3), Weil models (§0.4) and §1.1 all wait on it.
- **Classical wild parameters and the Weil centre (§0.5, §0.7)**: admissible parameters of W_F × SL₂(ℂ), and the trivial centre of W_F. §0.8 needs the centre, and the centre rests on local class field theory.
- **Complete §1.12**: invariant nondegenerate forms in very good characteristic, then Chevalley restriction k[𝔤]^G ≅ k[𝔱]^W.
- **Weil–Deligne parameters (§1.13)**: a [raw Weil–Deligne parameter](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/WeilDeligne/Basic.html#TauCeti.WeilDeligneParameter) for linear representations exists. The cocycle form over Ĥ, with N in the scheme-theoretic nilpotent cone, does not, and it needs §0.4's geometric degree.

<!--tauceti-status:v1 {"roadmap":"RootSystemsPartII","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"§3.3's transport of a realization along a component cycle; the general fold was proved directly and does not need it","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"2c590b66415726cf3dc88893ab5418aac61a284199055d7f5968839f393b152f","roadmap":"RootSystemsPartII","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: RootSystemsPartII

This file documents the status of the RootSystemsPartII roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four main theorems are proved without extra hypotheses: Stembridge's step, the general orbit-sum fold, the invariant step, and its cocharacter and torsion forms, including the coroot versions. Layers 1, 2 and 4 are done. Layer 3 is done in substance. The one piece it lacks is the component-cycle transport of §3.3. The general fold was proved by a direct route that does not use it.

### Named results

- **Stembridge's lemma** — between distinct dominant weights λ ≤ μ, some positive root β makes λ + β dominant and still below μ. The endpoints need not be integral, and the roots need not span ([`RootPairing.stembridge_step`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Stembridge.html#RootPairing.stembridge_step)).
- **The general orbit-sum fold** — for every finite reduced crystallographic root system and every automorphism permuting the simple roots, the distinct orbit sums form a reduced crystallographic root system on the fixed weights. Its simple roots are the simple-orbit sums ([`RootPairing.orbitSumRealization`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Fold.html#RootPairing.orbitSumRealization)).
- **The reversal of A₂ₙ folds to Bₙ** — the one simply laced case where simple orbits are not orthogonal. Its 2n² orbit sums are exactly ±fᵢ and ±fᵢ ± fⱼ ([`RootPairing.OrbitSumRealization.hasCartanType_B_of_evenTypeA`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Folding/EvenTypeA.html#RootPairing.OrbitSumRealization.hasCartanType_B_of_evenTypeA)).
- **Stembridge's fixed Weyl group theorem** — in the orthogonal simply laced case, restriction to the fixed subspace is an isomorphism from the Weyl elements commuting with σ onto the folded Weyl group ([`RootPairing.OrbitSumRealization.fixedWeylGroupEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/FixedWeylGroup.html#RootPairing.OrbitSumRealization.fixedWeylGroupEquiv)).
- **The invariant Stembridge step** — between distinct σ-fixed dominant weights λ ≤ μ, one can climb by the orbit sum of a single positive root and stay fixed, dominant and below μ. The roots need not span, and a version works in abelian groups with torsion ([`RootPairing.ambient_invariant_step`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Stembridge.html#RootPairing.ambient_invariant_step), [`RootPairing.torsion_invariant_step`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Stembridge.html#RootPairing.torsion_invariant_step)). Applying it to the flipped pairing gives the coweight form, a step by an orbit sum of positive coroots in an actual cocharacter group ([`RootPairing.torsion_lattice_coroot_step`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Stembridge.html#RootPairing.torsion_lattice_coroot_step)).

### Notable definitions and infrastructure

- **Orbit-sum realizations** ([`RootPairing.OrbitSumRealization`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Realization.html#RootPairing.OrbitSumRealization)): a root system on the fixed subspace whose roots are the orbit sums and whose base is the simple-orbit sums. Realizations are unique, so the chamber and cone comparisons of Layer 4, stated for an arbitrary realization, apply to the general fold.
- **Block reflections** ([`RootPairing.exists_weylGroup_commute_smul_eq_orbitSum`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/OrbitSum/Fold.html#RootPairing.exists_weylGroup_commute_smul_eq_orbitSum)): for each orbit sum there is a Weyl element commuting with σ that acts on fixed weights as the reflection in that sum. With height descent, this is what proves the general fold without splitting into components.
- **The root-span projection** ([`RootPairing.rootSpanProj`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/BaseChange/Balanced/Basic.html#RootPairing.rootSpanProj)): it carries orbit sums to the orbit sums of the restricted pairing. The ambient and torsion steps reduce to the spanning case through it.

### Roadmap coverage

Layers 1 and 2 are done. Layer 4 is done. The chamber, integrality and cone comparisons (§§4.1–4.2) hold for any realization. The invariant step (§4.3) follows from the general fold. The ambient, torsion and coroot steps of §4.4 are all in the tree under the README's names. Layer 3 has §3.1, §3.2 and §3.4. In §3.3, the component facts, the return map and the cycle sum are in place, with the cycle sum carrying return-map orbit sums to σ-orbit sums and scaling invariant forms by the cycle length. What §3.3 lacks is transporting a whole realization along a cycle, including its Cartan entries and simple-orbit base. For the same reason the general fold is not shown to agree with the branch folds by way of that transport.

## The frontier

- **Component-cycle transport (§3.3)**: carry a realization for the return map on one component to a realization for σ on the whole cycle, and identify the Cartan entries and simple-orbit bases. The general fold no longer needs this. It would still be needed to match the general fold branch by branch with the constructions the README describes, such as two swapped B₂ components or D₄ cycles with a triality return.
- **The non-simply-laced name in §3.1**: the rigidity result is proved, but not under the README's name `indexEquiv_eq_self_of_multiple_edge`. This is a naming gap only.

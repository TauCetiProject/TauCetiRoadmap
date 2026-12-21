<!--tauceti-status:v1 {"roadmap":"AffineLieAlgebras","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A1","state":"done"},{"id":"Layer A2","remaining":"instantiate the Maurer–Cartan lift at (Ad_g, dlog g) for loops in G((t)), with continuity and congruence order estimates","state":"partial"},{"id":"Layer A3","remaining":"match the K_N exponential with A1's current-order algebra; rational integration of finitely generated smooth modules","state":"partial"},{"id":"Layer A4","remaining":"completed loop lifts and their semidirect laws with coordinate lifts","state":"partial"},{"id":"Layer A5","remaining":"confirm the A5.4 module equivalence is compatible with induction and central characters","state":"partial"},{"id":"Layer A6","remaining":"the A6.3 deformation family over κc + ℏκ0 and the critical bracket; compatibility of the Aut(O) action with vertex fields","state":"partial"},{"id":"Layer A7","remaining":"general big-cell anomaly, Wakimoto maps, screenings, jet invariants, the beta-gamma character formula and the critical vacuum center","state":"partial"},{"id":"Layer A8","remaining":"affine Harish-Chandra map and Z(Ûκ) = 𝕜, the completed critical center and Feigin–Frenkel normalizations","state":"partial"}],"readme_sha":"2242b18ccd1cf45096356618396bad50b36a94784797ca9940c37f452dff0255","roadmap":"AffineLieAlgebras","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: AffineLieAlgebras

This file documents the status of the AffineLieAlgebras roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** A1 is done. A6 is done apart from the deformation family. A7 has both free-field factors, now graded, and the noncritical vacuum-center theorem, but no Wakimoto maps and no critical center theorem. The affine loop lift exists only for abstract Maurer–Cartan pairs, integration to K_N is not assembled, and A8 has only groundwork.

### Named results

- **Classification of continuous central extensions of formal loops** — for a finite-dimensional Lie algebra with nondegenerate Killing form in characteristic zero, sending Φ to [cΦ] is a linear equivalence from invariant symmetric forms onto H²_cont(g((t)), 𝕜) ([`invariantFormsResidueClassEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/InvariantForms.html#TauCeti.CurrentAlgebra.invariantFormsResidueClassEquiv)).
- **Smooth modules are discrete modules over the completion** — fixed-level modules in which every vector is killed by high-order currents form a category equivalent to discrete Ûκ-modules ([`smoothModulesEquivalence`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/CompletedModules.html#TauCeti.CurrentAlgebra.smoothModulesEquivalence)).
- **The reconstruction theorem** — if fields are mutually local and translation-covariant and generate the space from a vacuum killed by T, they determine exactly one formal vertex algebra in which each field is the field of its own state ([`existsUnique_formalVertexAxioms`](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Reconstruction.html#TauCeti.existsUnique_formalVertexAxioms)).
- **The Segal–Sugawara construction** — away from the critical level the normalised modes satisfy the Virasoro relations ([`sugawaraVirasoro_mul_sugawaraVirasoro_sub_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Sugawara/Virasoro.html#TauCeti.CurrentAlgebra.sugawaraVirasoro_mul_sugawaraVirasoro_sub_mul)). At the critical level the modes Sₙ are [central in Û](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Sugawara/Basic.html#TauCeti.CurrentAlgebra.sugawaraMode_mem_center).
- **The vacuum center away from the critical level** — when the form is a multiple of the Killing form, the center of the affine vertex algebra is the vacuum line exactly when the level is not critical ([`center_vacuumFormalVertexAxioms_eq_span_vacuum_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Sugawara/Vacuum/Center.html#TauCeti.CurrentAlgebra.center_vacuumFormalVertexAxioms_eq_span_vacuum_iff)). At the critical level, S₋₂|0⟩ [makes it strictly larger](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Sugawara/Vacuum/Center.html#TauCeti.CurrentAlgebra.center_vacuumFormalVertexAxioms_ne_span_vacuum).

### Notable definitions and infrastructure

- **The graded affine vertex algebra** ([`vacuumGradedFormalVertexAxioms`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Vacuum/GradedVertexAlgebra.html#TauCeti.CurrentAlgebra.vacuumGradedFormalVertexAxioms)) — the vacuum module graded by L₀. Its weight-one Lie algebra [is g](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/Vacuum/GradedVertexAlgebra.html#TauCeti.CurrentAlgebra.vacuumWeightOneLieEquiv), and its [vertex center](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/Center.html#TauCeti.FormalVertexAxioms.center) is the space of g[[t]]-invariants.
- **The free-field vertex algebras** — the [Heisenberg vertex algebra](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Heisenberg/VertexAlgebra/Basic.html#TauCeti.HeisenbergFockSpace.formalVertexAxioms) and the [beta-gamma vertex algebra](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/BetaGamma/Basic.html#TauCeti.BetaGamma.formalVertexAxioms), the latter now [graded by conformal degree](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/BetaGamma/Grading.html#TauCeti.BetaGamma.hasWeight_formalVertexAxioms_field). With [tensor products](https://taucetiproject.org/docs/TauCeti/Algebra/Vertex/TensorProduct/Basic.html#TauCeti.FormalVertexAxioms.tensorProduct) they give the Wakimoto target M_g ⊗ π its shape.
- **The Maurer–Cartan lift** ([`maurerCartanLiftEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Current/MaurerCartanLift.html#TauCeti.CurrentAlgebra.maurerCartanLiftEquiv)) — a current automorphism φ, together with a current θ that measures its failure to commute with d/dt, lifts multiplicatively to the residue extension by u + aK ↦ φu + (a − B(θ, φu))K. This is the formula A2.3 needs once a loop g supplies (Ad_g, dlog g).

### Roadmap coverage

**A1** is done. The remaining layers are all partial:

- **A2:** the extensions, universality, h∨ and the level quotient are in place. The loop lift exists only for abstract Maurer–Cartan pairs, not yet for loops in G((t)).
- **A3:** the polynomial/formal comparison and jet nilpotence are done. A Hopf-algebraic [exponential onto K_N](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Exponential.html#TauCeti.HopfAlgebra.congruenceLoopExpEquiv) now exists in the tree, but its identification with A1's current-order algebra and the integration of finitely generated smooth modules are missing.
- **A4:** the completion and its coordinate lifts exist; the completed loop lift does not.
- **A5:** compatibility of the A5.4 equivalence with induction and central characters is unconfirmed.
- **A6:** A6.1, A6.2 and A6.4 are done; whether the coordinate action respects the vertex fields is unchecked. A6.3 has only the abstract center bracket.
- **A7:** the noncritical half of A7.3 is proved. Still absent are the general big-cell action and anomaly (only the rank-one sl₂ action exists), the Wakimoto maps, the screenings, the jet invariants and the critical center.
- **A8:** there is a central shifted degree element and a reduction of Z(Û) = 𝕜 to a polynomiality hypothesis, but no center theorem.

## The frontier

- **The critical vacuum center and Wakimoto maps (A7.1, A7.3)** — the noncritical case is done and S₋₂|0⟩ is central at the critical level. Free generation by ℓ Segal–Sugawara states remains, through the general big cell (which needs ReductiveGroups), the anomaly, the maps Vκ → M_g ⊗ π and the screenings.
- **Instantiating the loop lift (A2.3, then A4.2 and A3.2)** — feed (Ad_g, dlog g) for a loop g into the Maurer–Cartan lift and prove continuity and congruence order estimates. Then match the existing K_N exponential with A1's current-order algebra and integrate finitely generated smooth modules.
- **The deformation family and critical bracket (A6.3)** — build the ℏ-adic family over κc + ℏκ0 with flatness and completion, then specialise the existing center bracket to Z(Ûκc).
- **The noncritical extended center (A8.2)** — prove the hypothesis of the existing reduction, that the extended center lies in the polynomials in D′. This needs extended Verma modules, the affine Harish-Chandra map and LieHighestWeight Layer 7.
- **The beta-gamma character (A7.1)** — the bigraded pieces have finite rank; the character's product formula is not yet stated.

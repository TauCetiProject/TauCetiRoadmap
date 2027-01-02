<!--tauceti-status:v1 {"roadmap":"GeometricSatakeAndFusionPartII","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"bundled local model data, Hodge and abelian-type predicates, tameness and (NE) conditions, §§0.4-0.6","state":"partial"},{"id":"Layer 1","remaining":"§§1.1-1.2 beyond GLₙ, normality of M^pol (§1.3) and §§1.4-1.6","state":"partial"},{"id":"Layer 2","remaining":"§2.5 in general ranks, X_I and GSp; ramified §2.3; §§2.1, 2.2, 2.4, 2.6; the §2.7 composite","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"big-cell open chart (§4.3), tangent equalities §§4.7-4.9, Cartan curves (§4.8), §4.10 beyond GL, §4.11","state":"partial"},{"id":"Layer 5","remaining":"orbit-step adapter (§5.1), closed immersion in §5.3, §5.4 at very special parahoric level, §5.5 beyond GL","state":"partial"},{"id":"Layer 6","remaining":"torsor essential surjectivity, EL smoothness, parahoric component and PEL torsors (§6.2); §6.4; §6.5 comparison; §6.6","state":"partial"},{"id":"Layer 7","remaining":"tube components (§7.1), S₂ of the admissible locus, Wakimoto bounds, connected tubes, normality, §§7.7-7.8 and geometric §7.9","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"999e212796c619309de1d31cc52d0c0b5e95d769a9ebe454466822907fbb2709","roadmap":"GeometricSatakeAndFusionPartII","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: GeometricSatakeAndFusionPartII

This file documents the status of the GeometricSatakeAndFusionPartII roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0–2 and 4–7 are partial, with 2, 4 and 6 furthest along. Layers 3 and 8 are untouched, and so are the three headline theorems: connected tubes, normality of minuscule local models and centrality of the test function.

### Named results

- **Geometry of the Drinfeld local model** — projective, flat, with reduced geometric fibres, and regular when O and O/(π) are. Over O′ it becomes the Iwahori GLₙ model. This is the geometric half of §6.5, for the Drinfeld rank function only ([`TauCeti.AlgebraicGeometry.isRegular_drinfeldDatum_scheme_left`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/Drinfeld/Regular.html#TauCeti.AlgebraicGeometry.isRegular_drinfeldDatum_scheme_left)).
- **The Finkelberg–Mirković bound is closed** — for general G, the bound defined by dual Weyl modules is a closed subfunctor of Gr_G (§4.6; [`TauCeti.HopfAlgebra.isClosedSubfunctor_finkelbergMirkovicBound`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Quotient/RepresentationBound/FinkelbergMirkovic.html#TauCeti.HopfAlgebra.isClosedSubfunctor_finkelbergMirkovicBound)).
- **The curve-spanning theorem for GLₙ Schubert varieties** — over a field, formal-curve tangents span the tangent space cut out by the bound on minors at every point of Gr_≤μ: §4.10 for GL only ([`TauCeti.AffineGrassmannian.span_curveTangentMatrices_eq_span_tangentMatrices`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Schubert/CurveSpan.html#TauCeti.AffineGrassmannian.span_curveTangentMatrices_eq_span_tangentMatrices)).
- **Rational points of a Schubert orbit lift to positive loops** — for smooth connected G over a finite field k, every k-point of L⁺G·t^λ is g·t^λ with g a positive loop over k: §5.4 for constant groups ([`TauCeti.HopfAlgebra.mem_positiveLoopOrbit_loopPoint_obj_baseRing_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Quotient/Orbit.html#TauCeti.HopfAlgebra.mem_positiveLoopOrbit_loopPoint_obj_baseRing_iff)).
- **Two maximal translations above a divisor** — in N ⋊ W, exactly two maximal μ-admissible elements lie above any codimension-one element (§7.2; [`RootPairing.Base.encard_setOf_maximal_mem_admissibleSet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/IwahoriWeyl/Admissible.html#RootPairing.Base.encard_setOf_maximal_mem_admissibleSet)).

### Notable definitions and infrastructure

- **Tangent spaces of the loop Grassmannian.** At the class of a loop g, the tangent space of Gr_G [is Ad(g)Lie(G)(t⁻¹R[t⁻¹])](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Quotient/Tangent/Basic.html#TauCeti.HopfAlgebra.loopGrassmannianTangentEquiv). For a torus-stable closed subfunctor, it [splits by weights at t^λ](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Quotient/Tangent/Subfunctor/Weight.html#TauCeti.HopfAlgebra.loopGrassmannianTangentVectors_loopPoint_inf_eq_iSup).
- **Chain torsors.** Each EL chain of modules has [a torsor](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/ModuleChain/Torsor/Chain.html#TauCeti.ELDatum.ModuleChain.torsor) under the automorphism group scheme of the standard chain, and the torsor [determines the chain](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/ModuleChain/Torsor/Chain.html#TauCeti.ELDatum.ModuleChain.torsorHomEquiv).
- **The polynomial Schubert closure.** For GLₙ, the [closure of a jet-group orbit of a diagonal lattice](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Polynomial/SchubertClosure.html#TauCeti.AffineGrassmannian.polynomialSchubertClosure) is integral, flat over a DVR and the closure of its generic fibre.

### Roadmap coverage

Layers 3 and 8 are untouched: the tree index has no canonical or weakly normal models, nearby cycles or test functions. The rest are partial:

- **Layer 0.** Only reflex fields are present: the field of definition of a cocharacter class [is the fixed field of its stabilizer](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/CocharacterClass/Galois.html#TauCeti.CocharacterClass.fieldOfDefinition_eq_fixedField), and on products the compositum. Bundled data, Hodge and abelian type, tameness and §§0.4–0.6 are missing.
- **Layer 1.** §§1.1–1.2 have their GLₙ cases. General groups, normality (§1.3) and §§1.4–1.6 are missing.
- **Layer 2.** §2.8 is done. §2.7 lacks only its composite with §2.6. §2.3 has a split GLₙ case, not the ramified one. §2.5 has reduced special fibres only in ranks 1, 2, h − 2 and h − 1; general ranks, X_I, GSp reducedness and §§2.1, 2.2, 2.4, 2.6 are missing.
- **Layer 4.** §§4.1, 4.2 and 4.4 are done. §4.10 has its GL case. §4.5 has affine root curves for split groups. The FM bound (§4.6) is defined and closed. The identities [j_α = k_α](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/ModPAbelian/TestWeight.html#RootPairing.Base.ModPAbelianLabelling.IsMinusculeTestFamily.rootTangentBound_eq_saturatedStringLength) and [l_H = min k_(−α)](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/ModPAbelian/CartanBound.html#RootPairing.Base.ModPAbelianLabelling.IsMinusculeTestFamily.isLeast_image_rootTangentBound) are proved. Missing: the big-cell open chart (§4.3), the tangent equalities of §§4.7–4.9, Cartan curves, §4.10 beyond GL and §4.11.
- **Layer 5.** §5.2 is done; §5.3 has its monomorphism half, §5.4 its constant-group case and §5.5 its GL case. §5.1 is missing.
- **Layer 6.** §6.1 is done. §6.2 has EL local standardness and chain torsors, and PEL smoothness when 2 is invertible. §6.3 has split generic fibres with and without forms. §6.5 has the Drinfeld model's geometry. §6.4, the §6.5 comparison and §6.6 are missing.
- **Layer 7.** §7.2 is done for N ⋊ W, and §7.9 has its combinatorial half. Tubes, S₂, Wakimoto bounds and §§7.5–7.8 are missing.

## The frontier

- **Chain torsors (§6.2).** Chains give torsors that determine them. Remaining: every torsor comes from a chain (effective descent), EL smoothness, the parahoric identity component, and PEL torsors.
- **Tangent equality beyond GL (§§4.7–4.9).** The FM bound, weight decomposition, root curves and j_α = k_α are in place. Remaining: differentiating the FM bound in minuscule Weyl modules for the upper bound, and the Cartan curves of §4.8.
- **Positive-loop lifts at parahoric level (§§5.1, 5.3, 5.4).** The constant-group case is proved. Remaining: the very special companion parahoric, the orbit-step adapter, and properness of the rank-one immersion.
- **Reduced special fibres in all ranks (§2.5).** Flatness needs only reducedness of the cyclic matrix schemes in the remaining ranks.
- **The Drinfeld comparison (§6.5).** Identifying the model with the canonical local model waits on Layer 3 and §6.4. General rank functions with Eisenstein conditions are untreated.

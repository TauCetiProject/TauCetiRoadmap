<!--tauceti-status:v1 {"roadmap":"EndoscopicTransferAndUnitaryTraceComparison","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§§1.2–1.18: Tate–Nakayama for tori, stable conjugacy, endoscopic data, reductive abelianization; §1.14(a) exists only in abstract group form","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Gr_G as an ind-scheme and its torsor description for reductive G; all of §§3.3–3.20 from the Chevalley quotient on","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"},{"id":"Layer 14","state":"untouched"},{"id":"Layer 15","state":"untouched"}],"readme_sha":"bf26ccc0c1a07e435ac3c2fbb6460ed3b702d250d94955b95b064b00347d89ab","roadmap":"EndoscopicTransferAndUnitaryTraceComparison","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: EndoscopicTransferAndUnitaryTraceComparison

This file documents the status of the EndoscopicTransferAndUnitaryTraceComparison roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §1.1, Galois cohomology with coefficients in a crossed module, is now complete in its abstract setting, including the braided group law and named inflation and restriction. The rest of Layer 1 has only an abstract form of §1.14(a). Layer 3 has the loop Grassmannian as an fpqc quotient sheaf and the `GL_n` lattice charts. Layers 2 and 4–15 are untouched.

### Named results

- **The seven-term exact sequence and quasi-isomorphism invariance.** The sequence runs from H⁻¹ to H¹(G, T → H) and is exact at every term, ending [at Tᴳ](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/HNegOne.html#TauCeti.CrossedModule.mem_range_hNegOneToFixedPoints_iff). A morphism that is bijective on kernels and cokernels [induces a bijection on H¹](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/QuasiIso.html#TauCeti.CrossedModule.H1.map_bijective), and likewise on H⁰ and H⁻¹, for discrete groups.
- **Braided crossed modules have abelian cohomology.** For a symmetric braiding compatible with G, [H¹(G, T → H) is a commutative group](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/Braided.html#TauCeti.CrossedModule.H1.commGroupOfBraiding), functorial in braided maps, and [H⁰ is commutative](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H0.html#TauCeti.CrossedModule.H0.mul_comm_of_braiding). A worked example shows that H¹(G, H) → H¹(G, T → H) [need not be a homomorphism](https://taucetiproject.org/docs/TauCeti/Examples/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/TwoTermComplex.html#TauCeti.CrossedModule.TwoTermComplexExample.ofH1_mk_sign_mul_self_ne) when the braiding is nontrivial.
- **Crossed-module cohomology of a normal subgroup is the cohomology of the quotient.** For `1 → T → H → Q → 1`, [H⁰(G, T → H) ≅ Qᴳ](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H0.html#TauCeti.CrossedModule.H0.mulEquivOfIsGroupExtension). Also [H¹(G, T → H) ≃ H¹(G, Q)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H1.html#TauCeti.CrossedModule.H1.equivOfIsGroupExtension) when the projection has a continuous section.
- **The nonabelian H¹ sequence and its fibres.** The fibres of H¹(G, A′) → H¹(G, A) are [the orbits of A″ᴳ](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/ExactSequence.html#TauCeti.NonabelianH1.IsGroupExtension.map_eq_map_iff). Twisting describes [every other fibre](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Fiber.html#TauCeti.NonabelianH1.IsGroupExtension.orbitRelQuotientTwistEquiv).
- **Rational classes inside a geometric class, abstractly.** Let δ be G-fixed in a G-group B with centralizer A. The Bᴳ-classes of G-fixed conjugates of δ [correspond bijectively to ker(H¹(G, A) → H¹(G, B))](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/ConjClasses.html#TauCeti.NonabelianH1.fixedConjClassQuotientEquivKerMap). This is the group-theoretic core of §1.14(a).

### Notable definitions and infrastructure

- **Inflation and restriction for crossed-module coefficients.** [Inflation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/Inflation.html#TauCeti.CrossedModule.H1.infl) from G/N passes through the [crossed module of N-fixed points](https://taucetiproject.org/docs/TauCeti/Algebra/Group/CrossedModule/FixedPoints.html#TauCeti.CrossedModule.fixedPoints). [Restriction](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/Inflation.html#TauCeti.CrossedModule.H1.res) goes to subgroups. Both maps are defined in degrees −1, 0 and 1, commute with the seven-term sequence and respect the braided group law.
- **The loop Grassmannian.** [Gr_G](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Quotient/Basic.html#TauCeti.HopfAlgebra.loopGrassmannian) is the fpqc sheafification of LG/L⁺G for an affine group, with its LG action. Gr_G is [the quotient of LG by the free action of L⁺G](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Quotient/Basic.html#TauCeti.HopfAlgebra.isPullback_loopGrassmannianProjection). It is functorial in the group and compatible with base change.
- **The lattice model for `GL_n`.** Lattices of bounded pole order are [represented by projective charts](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/LatticeChart.html#TauCeti.AffineGrassmannian.latticeChartEquiv). These are §3.2's finite-dimensional approximation stages for `GL_n`.

### Roadmap coverage

**Layer 1 is partial.**

- §1.1 has items (1)–(5) and inflation and restriction, all in the setting of continuous cocycles of topological groups. Exact-sequence maps are proved to respect the group law only for two-term complexes of commutative groups. Transporting the Picard structure to `[G_sc → G]` is left to §1.5.
- §1.14(a) exists only in abstract group form.
- No declarations in the tree realise the rest of §§1.2–1.18: no Tate–Nakayama for tori, stable centralizer, stable conjugacy, endoscopic data or reductive abelianization. The abstract [Tate–Nakayama theorem](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/TateNakayama.html#TauCeti.TateCohomology.cup_bijective_of_forall_isPGroup_of_lTensor_injective), which §1.2 specializes, is in the tree.

**Layer 3 is partial, and only in §3.2.**

- Done: the loop functors, Gr_G as an fpqc quotient sheaf, and the `GL_n` lattice charts.
- Missing: representability of Gr_G as an ind-scheme for a reductive G, and its description by torsors with a punctured-disc trivialization.
- Nothing from §3.3 (the Chevalley quotient) onward has landed.

**Layers 2 and 4–15 are untouched**, from orbital integrals and the fundamental lemma to the trace comparisons. Kottwitz's set [B(G)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/KottwitzSet.html#TauCeti.MaxUnramifiedCompletion.KottwitzSet), which §7.2 takes as an input, is in the tree. §7.2's tensor-functor description of G-isocrystals is not.

## The frontier

- **Stable conjugacy (§1.3).** Define the stable centralizer I_δ and stable conjugacy of semisimple elements, and prove it is an equivalence relation between rational and geometric conjugacy. This needs ReductiveGroups' structure theory.
- **Rational classes in a stable class (§1.14).** Specialize the abstract invariant to I_δ ⊆ G_δ to obtain D(I, G; F), and prove finiteness over local fields. This waits on §1.3.
- **Tate–Nakayama for tori (§1.2).** Specialize the abstract theorem to `M = X_*(S)` with the local and global class formations. This waits on ClassFieldTheory's fundamental classes.
- **Abelianized cohomology of a reductive group (§1.5).** Carry the braided group law to `[G_sc → G]` through its quasi-isomorphism with a complex of tori. The group law and quasi-isomorphism invariance are now both available.
- **Representability of Gr_G (§3.2).** Show that the fpqc quotient is an ind-scheme for a reductive G, through a faithful representation and the `GL_n` lattice charts, and add the torsor description.

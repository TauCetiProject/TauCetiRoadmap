<!--tauceti-status:v1 {"roadmap":"EndoscopicTransferAndUnitaryTraceComparison","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 item (5) braided abelian structure and named inflation/restriction; all of §§1.2–1.18 (Tate–Nakayama for tori, stable conjugacy, endoscopic data)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"fpqc quotient Gr_G as an ind-scheme for reductive G (only GL_n lattice charts exist); all of §§3.3–3.20 from the Chevalley quotient on","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"},{"id":"Layer 14","state":"untouched"},{"id":"Layer 15","state":"untouched"}],"readme_sha":"bf26ccc0c1a07e435ac3c2fbb6460ed3b702d250d94955b95b064b00347d89ab","roadmap":"EndoscopicTransferAndUnitaryTraceComparison","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: EndoscopicTransferAndUnitaryTraceComparison

This file documents the status of the EndoscopicTransferAndUnitaryTraceComparison roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §1.1, Galois cohomology with coefficients in a crossed module, is done except for item (5), the abelian structure in the braided case, and named inflation and restriction maps. Its first four items now hold, including quasi-isomorphism invariance and the full seven-term sequence. The rest of Layer 1 has not begun. Layer 3 has its first pieces: the loop groups and a lattice model of the loop quotient for `GL_n`. Layers 2 and 4–15 are untouched.

### Named results

- **Quasi-isomorphism invariance.** A G-equivariant morphism of crossed modules that is bijective on the kernels and on the cokernels of the boundaries induces bijections on [H¹](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/QuasiIso.html#TauCeti.CrossedModule.H1.map_bijective), [H⁰](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/QuasiIso.html#TauCeti.CrossedModule.H0.map_bijective) and [H⁻¹](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/HNegOne.html#TauCeti.CrossedModule.hNegOneMap_bijective). The H⁰ and H¹ statements assume discrete groups, which is §1.1's setting.
- **The seven-term exact sequence of a crossed module.** It runs from H⁻¹ to H¹(G, T → H) and is exact at every term. The last links to land were exactness at H⁻¹ and [at Tᴳ](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/HNegOne.html#TauCeti.CrossedModule.mem_range_hNegOneToFixedPoints_iff).
- **Crossed-module cohomology of a normal subgroup is the cohomology of the quotient.** For `1 → T → H → Q → 1`, [H⁰(G, T → H) ≅ Qᴳ](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H0.html#TauCeti.CrossedModule.H0.mulEquivOfIsGroupExtension). Also [H¹(G, T → H) ≃ H¹(G, Q)](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H1.html#TauCeti.CrossedModule.H1.equivOfIsGroupExtension) when the projection has a continuous section, which is automatic for discrete Q.
- **The nonabelian H¹ sequence and its fibres.** For an extension of topological G-groups, the six-term sequence is exact. The fibres of H¹(G, A′) → H¹(G, A) are [the orbits of A″ᴳ](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/ExactSequence.html#TauCeti.NonabelianH1.IsGroupExtension.map_eq_map_iff). Twisting describes [every other fibre](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/Fiber.html#TauCeti.NonabelianH1.IsGroupExtension.orbitRelQuotientTwistEquiv).
- **Loop cosets are separated.** An injective map of coefficient algebras [is injective on LG/L⁺G](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Coset.html#TauCeti.HopfAlgebra.cosetPresheaf_positiveLoopToLoop_map_injective). Over a reduced algebra, a coset is [detected at the residue fields](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Coset.html#TauCeti.HopfAlgebra.cosetPresheaf_positiveLoopToLoop_ext_of_isReduced).

All the cohomology uses continuous cocycles of topological groups, a setting that contains §1.1's profinite-on-discrete case.

### Notable definitions and infrastructure

- **Crossed-module cohomology in degrees −1, 0 and 1.** [H⁻¹](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/HNegOne.html#TauCeti.CrossedModule.hNegOne) is the G-fixed part of ker ∂ and is commutative. [H⁰](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H0.html#TauCeti.CrossedModule.H0) is a group. [H¹](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H1.html#TauCeti.CrossedModule.H1) is a pointed set. All three are functorial along compatible pairs, for example through [`H1.map`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/Functoriality.html#TauCeti.CrossedModule.H1.map). Stable conjugacy and abelianization (§1.3 onward) build on this.
- **Loop groups and their inclusion.** The [positive loops include into the loops](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Basic.html#TauCeti.HopfAlgebra.positiveLoopToLoop). The [coset presheaf](https://taucetiproject.org/docs/TauCeti/CategoryTheory/CosetPresheaf.html#TauCeti.CategoryTheory.cosetPresheaf) LG/L⁺G is available, together with an action of formal coordinate changes that [preserves positive loops](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/CoordinateAction/Loop.html#TauCeti.LaurentSeries.smul_mrange_mapValue_ofPowerSeriesAlg).
- **The lattice model for `GL_n`.** Two loops [have the same coset exactly when they have the same lattice](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/LoopGroup/Lattice.html#TauCeti.GeneralLinear.cosetPresheaf_mk_eq_mk_iff_smul_standard_eq). Lattices of bounded pole order are [represented by projective charts](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/LatticeChart.html#TauCeti.AffineGrassmannian.latticeChartEquiv), and the charts are joined by closed transitions. Together these are §3.2's finite-dimensional approximation stages for `GL_n`.

### Roadmap coverage

**Layer 1 is partial.**

- §1.1 has items (1)–(4) and functoriality.
- Item (5), the abelian structure for symmetric braided crossed modules, is missing.
- Inflation and restriction are available only through general functoriality along compatible pairs, not as named maps.
- Nothing realises §§1.2–1.18: no Tate–Nakayama statement for tori, no stable conjugacy, no endoscopic data and no Kottwitz map. The abstract [Tate–Nakayama theorem](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/TateCohomology/Cup/TateNakayama.html#TauCeti.TateCohomology.cup_bijective_of_forall_isPGroup_of_lTensor_injective), which §1.2 specializes, is in the tree.

**Layer 3 is partial, and only in §3.2.** The loop functors, coordinate changes and the `GL_n` lattice charts are in place. Two things are missing:

- the fpqc quotient Gr_G as an ind-scheme for a reductive G, with its torsor description;
- everything from the Chevalley quotient (§3.3) onward.

**Layers 2 and 4–15 are untouched.** These are:

- orbital integrals and transfer factors;
- the fundamental lemma;
- the unitary and Igusa trace comparisons;
- isocrystals with G-structure;
- trace parameters, local towers and normalization.

## The frontier

- **The braided abelian structure (§1.1, item 5).** Show that H⁰ and H¹ of a symmetric braided crossed module such as `[G_sc → G]` are abelian groups, compatibly with the exact sequence. The abelianization sections from §1.5 onward need this.
- **Inflation and restriction for crossed-module coefficients (§1.1).** State them as maps compatible with the seven-term sequence; functoriality along compatible pairs supplies most of the content.
- **Tate–Nakayama for tori (§1.2).** Specialize the abstract theorem to `M = X_*(S)` with the local and global class formations. This waits on ClassFieldTheory's fundamental classes.
- **The loop quotient for a reductive group (§3.2).** Pass from the `GL_n` lattice charts to Gr_G through a faithful representation, with fpqc effectiveness. The separation results above are the first step.
- **Stable conjugacy (§1.3).** Rational, geometric and stable conjugacy of semisimple elements; needs ReductiveGroups' structure theory.

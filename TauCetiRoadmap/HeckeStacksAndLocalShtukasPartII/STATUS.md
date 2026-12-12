<!--tauceti-status:v1 {"roadmap":"HeckeStacksAndLocalShtukasPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§§0.2–0.5 (virtual dimension, shrunken chambers, spherical and geometric loci); §0.6 for the actual κ_G and on geometric realizations","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"extended semi-modules (§2.2) and the chart-index bound of Suggested.lean; lattice charts and dimensions (§§2.3–2.5) need geometry","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"8ea3708d706e14ffab726128b0f49b5a50bae1f4c78db273d50db10cf55ce842","roadmap":"HeckeStacksAndLocalShtukasPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: HeckeStacksAndLocalShtukasPartII

This file documents the status of the HeckeStacksAndLocalShtukasPartII roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is still near its start. Two layers are partial. In Layer 0, the group-theoretic point locus (§0.1) and the point-level change of framing (§0.6) are in place. In Layer 2, Viehmann's normalized semi-modules (§2.1) are done. Everything dimensional or geometric is untouched, as are Layers 1 and 3 to 8, and so is the combinatorial chart-index bound stated in `Suggested.lean`.

### Named results

- **Unique normalized translate** ([`existsUnique_isNormalizedSemiModule_vadd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumericalSemigroup/SemiModule.html#TauCeti.IsSemiModule.existsUnique_isNormalizedSemiModule_vadd)): every semi-module that contains a half-line, which includes every semi-module for coprime m and h, has exactly one translate whose residue basis sums to h(h−1)/2 (Viehmann, Remark 3.2).
- **Semi-modules are classified by type** ([`semiModuleType_eq_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumericalSemigroup/SemiModule.html#TauCeti.IsSemiModule.semiModuleType_eq_iff)): for coprime m and h, two semi-modules have the same type exactly when one is a translate of the other. Consequently [a normalized semi-module is determined by its type](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumericalSemigroup/SemiModule.html#TauCeti.IsNormalizedSemiModule.eq_of_semiModuleType_eq). The type [sums to m](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumericalSemigroup/SemiModule.html#TauCeti.sum_semiModuleType) (Viehmann, Lemma 3.3).
- **Change of framing** ([`twistedConjEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Framing.html#TauCeti.ADLV.twistedConjEquiv)): left multiplication gI ↦ hgI is a bijection from the point locus for b onto the point locus for hbσ(h)⁻¹. The σ-centralizer of b [acts on its own locus](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Framing.html#TauCeti.ADLV.affineDeligneLusztigSubMulAction).
- **The abstract Kottwitz obstruction** ([`exists_twistedConjugate_eq_of_nonempty`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Framing.html#TauCeti.ADLV.exists_twistedConjugate_eq_of_nonempty)): let κ be a homomorphism that intertwines σ with τ and kills I. If the locus for (w, b) is nonempty, then κ(w) is a τ-twisted conjugate of κ(b). This is the shape of κ_G(b) = κ_G(w), not yet that statement itself.

### Notable definitions and infrastructure

- **Affine Deligne–Lusztig point loci**: [`affineDeligneLusztigPoints`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Basic.html#TauCeti.ADLV.affineDeligneLusztigPoints) is X_I(w,b) ⊂ H/I, the cosets gI with g⁻¹bσ(g) ∈ IwI, for an arbitrary group with an endomorphism σ and no normality assumption on I. It is the carrier for the k-points of X_w(b), on which framing and centralizer actions already operate.
- **The residue basis**: [`residueBasis`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumericalSemigroup/ResidueBasis.html#TauCeti.residueBasis) is A ∖ (h + A), for any subset of ℤ. For h-stable sets that are bounded below it recovers A as B + hℕ, and it has one element per residue class once A contains a half-line. It also identifies [Apéry sets of numerical semigroups](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumericalSemigroup/Apery.html#AddSubmonoid.aperySet_eq_preimage_residueBasis).
- **The jump and the cycle**: [`semiModuleJump`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumericalSemigroup/SemiModule.html#TauCeti.semiModuleJump) is max{n : a + m − nh ∈ A}. It is both the step of the [cycle](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumericalSemigroup/SemiModule.html#TauCeti.semiModuleCycle) that enumerates the basis and the upper bound that §2.2 imposes on an extended semi-module, so it is the hinge into extended semi-modules.

### Roadmap coverage

Layer 0 is partial. §0.1 has the API it lists, though not its sanity checks as declarations. §0.6 holds on points: the framing bijection, the centralizer action and the abstract obstruction. §0.6 still lacks the obstruction for the actual κ_G and the extension of these maps to geometric realizations. §0.2 (virtual dimension), §0.3 (shrunken chambers), §0.4 (spherical loci) and §0.5 (geometric realization and dimension) are untouched. Layer 2 is partial. §2.1 is done. Of §2.2 only the jump function exists, and §§2.3–2.5 are untouched, including their combinatorial core. Layers 1 and 3 to 8 are untouched.

## The frontier

- **Extended semi-modules (§2.2)**: the `ExtendedSemiModule` structure with its three inequalities and its decomposition into h sequences, `IsCyclic`, `chartIndices`, and finiteness at fixed μ. It needs no geometry, and §2.1 together with the jump function supplies everything it uses.
- **The chart-index bound (§2.5, combinatorial core)**: `ExtendedSemiModule.chartIndices_bound` and `ExtendedSemiModule.exists_isCyclic_chartIndices_eq` from `Suggested.lean` are the roadmap's one statable headline. They wait only on §2.2.
- **The Kottwitz obstruction proper (§0.6)**: instantiate the abstract obstruction with the integral Kottwitz homomorphism and σ-coinvariants, keeping the torsion. This needs the Kottwitz invariants of BunGAndNewtonStrata §1.8 and the kottwitz-quotient of ReductiveGroupsPartII RG2.4.
- **Virtual dimension and shrunken chambers (§§0.2–0.3)**: these need the normal form, lengths and apartment from ReductiveGroupsPartII RG2.1 and RG2.4, and the Newton point and defect from BunGAndNewtonStrata §§1.8 and 1.15.
- **Geometric loci and dimension (§§0.4–0.5)**: these are blocked on GeometricSatakeAndFusion GS0 and SchemeAndStackFoundations. Until they exist, none of the geometric headlines of Layers 1 to 8 can be stated.

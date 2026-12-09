<!--tauceti-status:v1 {"roadmap":"HeckeStacksAndLocalShtukasPartII","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§§0.2–0.6: virtual dimension, shrunken chambers, spherical loci, geometric realization and dimension, framing change and Kottwitz obstruction","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"semi-modules and the combinatorial chart-index bound of Suggested.lean are reachable now; the lattice charts need geometry","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"4857d3b8d0740927748d2398ae5d13668d0e7ed6256e00f234b1eb17e8185bf1","roadmap":"HeckeStacksAndLocalShtukasPartII","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: HeckeStacksAndLocalShtukasPartII

This file documents the status of the HeckeStacksAndLocalShtukasPartII roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun. The group-theoretic point locus of §0.1 is in place, so Layer 0 is partial. Its dimensional and geometric sections (§§0.2–0.6) and all of Layers 1 to 8 have not been started, including the combinatorial semi-module bound, which needs no geometry.

### Notable definitions and infrastructure

- **The twisted conjugate**: [`MonoidHom.twistedConjugate`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Action/TwistedConj.html#MonoidHom.twistedConjugate) is r_b(g) = g⁻¹bσ(g) for an endomorphism σ, which is more general than the automorphism the README asks for. The identity r_b(gi) = i⁻¹r_b(g)σ(i) ([`twistedConjugate_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Action/TwistedConj.html#MonoidHom.twistedConjugate_mul)) and its double-coset version are what make every point condition in the roadmap independent of the chosen representative.
- **Affine Deligne–Lusztig point loci**: [`TauCeti.ADLV.affineDeligneLusztigPoints`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Basic.html#TauCeti.ADLV.affineDeligneLusztigPoints) is X_I(w,b) ⊂ H/I, the set of cosets gI with r_b(g) ∈ IwI. It does not assume I is normal. When σ preserves I, membership can be checked on any representative ([`mk_mem_affineDeligneLusztigPoints_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Basic.html#TauCeti.ADLV.mk_mem_affineDeligneLusztigPoints_iff)), and the locus depends only on the double coset IwI ([`affineDeligneLusztigPoints_congr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Basic.html#TauCeti.ADLV.affineDeligneLusztigPoints_congr)). Taking H = G(L), this gives the k-points of X_w(b) that every later layer counts and measures.

### Roadmap coverage

Layer 0 is partial. §0.1 has the full API the README lists: the twisted conjugate, the representative-defined subset, the membership criterion, the right-translation formula and invariance under equal double cosets. The README's sanity checks for §0.1, such as the S₃ examples, are not among the landed declarations. §0.2 (virtual dimension), §0.3 (shrunken chambers), §0.4 (exact and bounded spherical loci), §0.5 (geometric realization and dimension) and §0.6 (change of framing and the Kottwitz obstruction) are untouched. Layers 1 to 8 are untouched. The library's directory for this roadmap holds only the §0.1 file.

## The frontier

- **Change of framing on points (§0.6)**: the bijection gI ↦ hgI from X_w(b) to X_w(hbσ(h)⁻¹), and the action of the σ-centralizer, follow from the identity (hg)⁻¹b′σ(hg) = g⁻¹bσ(g) on the existing carrier. The Kottwitz obstruction κ_G(b) = κ_G(w) additionally needs Newton and Kottwitz invariants from BunGAndNewtonStrata §1.8.
- **The semi-module bound (§§2.1, 2.2, 2.5)**: `ExtendedSemiModule.chartIndices_bound` and `ExtendedSemiModule.exists_isCyclic_chartIndices_eq`, stated in `Suggested.lean`, are the one headline the roadmap can state today. They concern only subsets of ℤ, so they can be attacked now, independently of Layer 0. Normalized semi-modules, residue bases and extended semi-modules have to be built first.
- **Virtual dimension (§0.2)**: the rational expression d_w(b) and its basic API. It needs the dominant normal form and lengths from ReductiveGroupsPartII RG2.4, and the defect and Newton point from BunGAndNewtonStrata §§1.8 and 1.15.
- **Shrunken Weyl chambers (§0.3)**: the open critical strips, their complement and alcove containment. It needs the apartment and the echelonnage root system from ReductiveGroupsPartII RG2.1.
- **Geometric loci and dimension (§§0.4–0.5)**: the scheme-theoretic and perfect-space realizations of X_μ(b), X_≤μ(b) and X_w(b), with dimension valued in ℚ ∪ {−∞}. These are blocked on GeometricSatakeAndFusion GS0 and SchemeAndStackFoundations. The README notes that the geometric headlines of Layers 1 to 8 cannot be stated until these moduli carriers exist.

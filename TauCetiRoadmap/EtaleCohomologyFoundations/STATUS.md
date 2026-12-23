<!--tauceti-status:v1 {"roadmap":"EtaleCohomologyFoundations","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer EC.1","remaining":"Nagata over a qcqs base: gluing after blowups, the two-open step, the Noetherian case, Noetherian approximation","state":"partial"},{"id":"Layer EC.2","remaining":"lisse monodromy for modules over a connected base, Tate twists, topological invariance as an equivalence, packaged §F.0.A2 sequence, Frobenius classes, Weil group","state":"partial"},{"id":"Layer EC.3","remaining":"Dᵇ_ctf and Tor amplitude, finite-coefficient cohomology, support localization triangles (§0.7), descent §§0.5–0.6","state":"partial"},{"id":"Layer EC.4","state":"untouched"},{"id":"Layer EC.5","state":"untouched"},{"id":"Layer EC.6","remaining":"§F.10.2 Frobenius comparison and the adic realization sections §§F.4.1–F.4.6, F.10.2b","state":"partial"},{"id":"Layer EC.7","state":"untouched"},{"id":"Layer EC.8","remaining":"perfect-complex traces with coherent additivity (§F.10.3) and torsor descent §§F.10.4–F.10.5","state":"partial"}],"readme_sha":"1a9ad953741795a93d8593947f5153901ddea7eaf2f1124b55a8a55556fd5426","roadmap":"EtaleCohomologyFoundations","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: EtaleCohomologyFoundations

This file documents the status of the EtaleCohomologyFoundations roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite étale side is furthest along. It has the Galois category of covers, fundamental groups of fields and of `𝔾_m`, the monodromy equivalence, and every exactness statement of the arithmetic fundamental-group sequence. The derived layer EC.3 has begun with `Dᵇ_c` and its t-structure. Nagata's theorem in general, lisse monodromy for module coefficients and the Weil group are not there. EC.4, EC.5 and EC.7 have not begun.

### Named results

- **The arithmetic fundamental-group sequence** — for a qcqs scheme `X` over a field `k`, [π₁(X_K) injects into π₁(X)](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Galois/FieldExtension.html#TauCeti.FiniteEtaleScheme.mapAutFiber_fst_injective), the kernel of the map to Galois lies in the image, π₁(X) [surjects onto the absolute Galois group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Galois/ArithmeticExactSequence.html#TauCeti.FiniteEtaleScheme.mapAutFiber_surjective_of_connectedSpace_pullback), and rational points give sections. These are separate theorems, not one packaged exact sequence.
- **The fundamental group of `𝔾_m`** — over an algebraically closed field of characteristic zero, [π₁ of `𝔾_m` at `1` is the Tate module `lim μ_n`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Galois/MultiplicativeGroup.html#TauCeti.FiniteEtaleScheme.multiplicativeGroupAutFiberContinuousMulEquivTateModule), canonically. The proof shows that every connected cover is a Kummer cover.
- **The monodromy equivalence** — over a connected scheme, finite étale covers are [equivalent to finite sets with a continuous π₁-action](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Galois/Monodromy.html#TauCeti.FiniteEtaleScheme.monodromyEquivalence). For a field, π₁ is [the absolute Galois group](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Galois/FundamentalGroup.html#TauCeti.FiniteEtaleScheme.instIsFundamentalGroupFiber).
- **Finite locally constant sheaves are finite étale covers** — [every finite locally constant étale sheaf of sets is represented by a finite étale scheme](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Sheaf/Representability.html#CategoryTheory.Sheaf.IsLocallyConstantIn.exists_toSheaf_iso). The result is an existence theorem and is not packaged as an equivalence.
- **The stable-lattice criterion** — over a nonarchimedean local field, [a subgroup of `GL(V)` stabilizes a lattice exactly when its closure is compact](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/StableLattice/Basic.html#Subgroup.isCompact_closure_iff_exists_stable_lattice).

### Notable definitions and infrastructure

- [Constructible étale sheaves](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Constructible.html#AlgebraicGeometry.Scheme.constructibleSheaf) form a weak Serre class over a Noetherian coefficient ring. They [descend along étale covers](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Constructible/Descent.html#AlgebraicGeometry.Scheme.constructibleSheaf_iff_of_etaleCover), and they are stable under pullback, tensor products, change of coefficients and extension by zero.
- The [bounded constructible derived category](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Constructible/Derived.html#AlgebraicGeometry.Scheme.boundedConstructible) `Dᵇ_c(X, Λ)` is [triangulated](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Constructible/Derived.html#AlgebraicGeometry.Scheme.isTriangulated_boundedConstructible) for Noetherian `Λ`. It carries the induced t-structure, and [its heart is the category of constructible sheaves](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Sites/Etale/Constructible/Derived.html#AlgebraicGeometry.Scheme.heartBoundedConstructible). Lisse complexes get the same structure.
- Over a field, [étale sheaves of modules are smooth Galois representations](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/FiniteEtale/Galois/ModuleSheaf/Equiv.html#TauCeti.VanishingCycles.fieldModuleSheavesEquiv). This comes from a general equivalence between module sheaves on finite continuous `G`-sets and smooth `G`-representations.

### Roadmap coverage

**EC.1 (compactification) is partial.** §G.1 is done, and §G.3 is done apart from possibly packaging the canonical cones. §G.2 has the affine, immersion and quasi-affine cases, the blowup steps and descent of compactifications along cofiltered limits, but not Nagata's theorem.

**EC.2 (étale sheaves and monodromy) is partial.** §F.0.A0 is done. §F.0.1 now has étale descent of constructibility and change of coefficients. §F.0.2 now includes descent of covers along limits, but lisse monodromy for modules exists only over a field. §F.0.A1 is partial. §F.0.A2 has every exactness statement and the rational-point sections. It lacks a packaged sequence, Frobenius classes and the Weil group. §F.0.4 has fullness of base change along universal homeomorphisms and descent of covers along Frobenius factors, but no equivalence of étale sites was found. §F.0.3 has `μ_n` locally constant but no twists `Λ(m)`.

**EC.3 is partial.** The `Dᵇ_c` object property of §F.1 is done, and its checks are proved. The `Dᵇ_ctf` variant, Tor amplitude, finite-coefficient cohomology, and §§0.5–0.7 apart from étale extension by zero are not there.

**EC.6 is partial.** §F.4.0 is done, and integral models now also cover characters and unipotent extensions. §F.10.1 is close to done. §§F.10.2, F.4.1–F.4.6 and F.10.2b are untouched. **EC.8 is partial.** §F.10.3 has the group-ring Hattori–Stallings traces, and §§F.10.4–F.10.5 are untouched. **EC.4, EC.5 and EC.7 are untouched.**

## The frontier

- **Lisse monodromy for modules**: extend the field equivalence to finite lisse `Λ`-sheaves on a connected scheme, as continuous finite π₁-modules. The sets-level equivalence and the `G`-set module-sheaf equivalence are both in place. §F.0.3's torsor sheaves need it.
- **Finish §F.0.A2**: assemble the four exactness statements into the single sequence over `k̄`. Then define Frobenius classes at closed points with finite residue field, and the Weil group.
- **The rest of §F.1 and §0.7**: Tor amplitude and `Dᵇ_ctf`, finite-coefficient cohomology, and the localization and Mayer–Vietoris triangles, building on `Dᵇ_c` and étale extension by zero.
- **Finite Tate twists (§F.0.3)**: define `Λ(m)` from `μ_n` and prove that it is invertible and lisse where `n` is invertible. The local constancy of `μ_n` is now available.
- **Nagata over a qcqs base**: what remains is gluing across a dense common open after blowups, the two-open step, the Noetherian theorem, and reduction by Noetherian approximation. That reduction depends on SchemeAndStackFoundations §0.9.

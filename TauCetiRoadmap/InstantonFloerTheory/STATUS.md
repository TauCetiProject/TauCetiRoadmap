<!--tauceti-status:v1 {"roadmap":"InstantonFloerTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"admissible bundle data, gauge groups and the lifting obstruction, the Chern-Simons functional, charge and the deck generator","state":"untouched"},{"id":"Layer 1","remaining":"Sobolev connections and gauge groups, slices and quotient topology, the SO(3) adapter to the FourManifolds SU(2) core","state":"untouched"},{"id":"Layer 2","remaining":"holonomy perturbations, irreducibility and generic regularity, finiteness of the critical set","state":"untouched"},{"id":"Layer 3","remaining":"weighted Fredholm theory, perturbed flow convergence, the index formula and relative grading","state":"untouched"},{"id":"Layer 4","remaining":"Uhlenbeck compactness, gluing and coherent determinant-line orientations","state":"untouched"},{"id":"Layer 5","remaining":"the orientation-line complex, continuation, independence and the folded complex, disjoint unions (sections 5.1-5.3)","state":"partial"},{"id":"Layer 6","remaining":"cobordism maps, the universal bundle and mu-map, the point operation and genus-one square relation","state":"untouched"},{"id":"Layer 7","remaining":"homology-sphere Floer homology, geometric reducible counts, invariance of the reduced group, inverting two, framed theory","state":"partial"},{"id":"Layer 8","remaining":"surgery exact triangle, excision and the finite computations","state":"untouched"},{"id":"Layer 9","remaining":"admissible splittings, odd-bundle surface moduli, restriction Lagrangians, pair-strip complexes","state":"untouched"},{"id":"Layer 10","remaining":"mixed linear phase, the signed mixed comparison and its lifted and enriched refinements","state":"untouched"}],"readme_sha":"44d2e7ee04418b72a3d14e4540bc5fa2316410bd7e0a4a086c0c82ea7d9f51b5","roadmap":"InstantonFloerTheory","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: InstantonFloerTheory

This file documents the status of the InstantonFloerTheory roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the homological algebra at the edges of the roadmap has landed so far. The cyclically graded Künneth sequence of §5.4 appears to be in place, and the algebraic half of Frøyshov's reduced subquotient (§7.2) has been built. The gauge theory itself has not begun: the Chern–Simons functional, Sobolev gauge theory, perturbations, ASD trajectories, compactness, gluing and orientations. None of the Floer complexes, cobordism maps, framed groups, surgery triangles, excision results or Atiyah–Floer comparisons exists yet.

### Named results

- **The cyclically graded Künneth sequence** — for chain complexes indexed by ℕ, by ℤ/n with n even, or by any shape carrying tensor signs, there is a short exact sequence 0 → ⊕ Hₚ(K) ⊗ H_q(L) → H(K ⊗ L) → ⊕ Tor₁ → 0. It needs only that the first factor have projective cycles and projective quotients by its cycles, which holds for free complexes over a principal ideal domain ([`homologyKunnethShortComplexLeft_shortExact`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Left.html#HomologicalComplex.homologyKunnethShortComplexLeft_shortExact)). The sequence splits when the cycles of the second factor also split off ([`homologyKunnethShortComplexLeftSplitting`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Left.html#HomologicalComplex.homologyKunnethShortComplexLeftSplitting)).
- **Tensor signs on a cyclic grading exist exactly in even order** — this is the obstruction the README checks on ℤ/3. In even order the signs are (−1)ᵖ ([`nonempty_tensorSigns_down_zmod_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ComplexShape/ZMod.html#ComplexShape.nonempty_tensorSigns_down_zmod_iff), [`tensorSignsDownZMod`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ComplexShape/ZMod.html#ComplexShape.tensorSignsDownZMod)).
- **Frøyshov's reduced boundaries lie in the reduced cycles** — B(I) ⊆ Z(I) for any ℤ/8-graded complex with reducible maps, which is what makes the reduced group Î = Z(I)/B(I) a subquotient of homology ([`reducedBoundaries_le_reducedCycles`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps.reducedBoundaries_le_reducedCycles)).

### Notable definitions and infrastructure

- **Reducible maps** ([`ReducibleMaps`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps)) — the abstract data δ, δ′ and ν on a ℤ/8-graded complex over a coefficient ring, satisfying dν − νd + 2δ′δ = 0 in §7.2's homological convention. The point is to state the reduced theory once, before the geometric counts exist.
- **The reduced group and its point map** ([`reducedHomology`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps.reducedHomology), [`reducedPointMap`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps.reducedPointMap)) — Î in each degree, together with the degree −4 endomorphism u induced by ν. These are the objects §7.3 localizes and §7.6 decomposes.
- **The sign function on ℤ/n** ([`ZMod.negOnePow`](https://taucetiproject.org/docs/TauCeti/Data/ZMod/NegOnePow.html#ZMod.negOnePow)) — (−1)ᵖ for even n, read through ℤ/n → ℤ/2. It carries the Koszul signs of the ℤ/8 and ℤ/4 tensor products in §§5.3–5.4.

### Roadmap coverage

Layers 0–4 are untouched: no bundle data, gauge groups, Chern–Simons functional, Sobolev completions, holonomy perturbations, cylinder analysis, compactification, gluing or orientations have landed. Layer 5 is partial. Judging by the statements, §5.4's Künneth sequence is in place, but the orientation-line complex, continuation, independence and disjoint unions (§§5.1–5.3) are not. Layer 7 is partial. §7.2's reduced subquotient and its point map exist for abstract reducible maps, but the following are missing:

- ordinary homology-sphere Floer homology (§7.1);
- the geometric construction of δ, δ′ and ν_Z;
- the continuation invariance and reduced cobordism maps of §7.2;
- inversion of two (§7.3);
- the framed theory (§§7.4–7.6).

Layers 6 and 8–10 are untouched.

## The frontier

- **Inverting two (§7.3)** — this is purely algebraic over the abstract reducible maps. It needs the ℤ[1/2] package with v = ν/2, a Cayley–Hamilton reduction of the infinite families of kernel and image conditions to finitely many, and the flat base-change comparison with the integral reduced group.
- **The Poincaré-sphere check of §7.2** — given generators in degrees 4 and 0 with ν_Z acting by ±8, the integral Î should be ℤ/8 in degree 0 and vanish after inverting two. This can be tested now on an explicit complex.
- **Continuation identities for the reduced subquotient (§7.2)** — this means the triangular comparison of the iterates δνʲ and νʲδ′(1) under chain maps compatible with reducible maps, which would give invariance of Z(I), B(I) and u once the geometric maps exist.
- **Admissible bundle data and the Chern–Simons functional (§§0.1–0.4)** — this is the entry point of the analytic build. It depends on SmoothBundlesConnections B2–B4 and on the CharacteristicClasses Chern–Weil comparisons.
- **The odd-bundle surface moduli adapter (§9.2)** — this consumes GaugeQuiltFieldTheory GQ1 and does not depend on Layer 5, so it can proceed in parallel once GQ1's surface moduli are available.

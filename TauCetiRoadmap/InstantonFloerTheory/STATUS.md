<!--tauceti-status:v1 {"roadmap":"InstantonFloerTheory","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9","ts":"2026-12-16T17:34:19+11:00"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"admissible bundle data, gauge groups and the lifting obstruction, the Chern-Simons functional, charge and the deck generator","state":"untouched"},{"id":"Layer 1","remaining":"Sobolev connections and gauge groups, slices and quotient topology, the SO(3) adapter to the FourManifolds SU(2) core","state":"untouched"},{"id":"Layer 2","remaining":"holonomy perturbations, irreducibility and generic regularity, finiteness of the critical set","state":"untouched"},{"id":"Layer 3","remaining":"weighted Fredholm theory, perturbed flow convergence, the index formula and relative grading","state":"untouched"},{"id":"Layer 4","remaining":"Uhlenbeck compactness, gluing and coherent determinant-line orientations","state":"untouched"},{"id":"Layer 5","remaining":"the orientation-line complex, continuation, independence and the folded complex, disjoint unions (sections 5.1-5.3)","state":"partial"},{"id":"Layer 6","remaining":"cobordism maps, the universal bundle and mu-map, the point operation and genus-one square relation","state":"untouched"},{"id":"Layer 7","remaining":"homology-sphere Floer homology, geometric reducible counts, reduced invariance, the Z[1/2] package and base change, framed theory","state":"partial"},{"id":"Layer 8","remaining":"surgery exact triangle, excision and the finite computations","state":"untouched"},{"id":"Layer 9","remaining":"admissible splittings, odd-bundle surface moduli, restriction Lagrangians, pair-strip complexes","state":"untouched"},{"id":"Layer 10","remaining":"mixed linear phase, the signed mixed comparison and its lifted and enriched refinements","state":"untouched"}],"readme_sha":"3243a0379205e02d77df924f96d133933922d1a7f6845be2d52532bdce12e52a","roadmap":"InstantonFloerTheory","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9"}-->
# Status: InstantonFloerTheory

This file documents the status of the InstantonFloerTheory roadmap up until `26520af` (2026-12-16T17:34:19+11:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only homological algebra has landed so far. §5.4's cyclically graded Künneth sequence is in place. The algebraic half of Frøyshov's reduced subquotient (§7.2) is built, and so is §7.3's finite-generation step. The gauge theory itself has not begun: there is no Chern–Simons functional, Sobolev gauge theory, perturbations, ASD trajectories, compactness, gluing or orientations. None of the Floer complexes, cobordism maps, framed groups, surgery triangles, excision results or Atiyah–Floer comparisons exists yet.

### Named results

- **The cyclically graded Künneth sequence**: for chain complexes indexed by ℕ, by ℤ/n with n even, or by any shape carrying tensor signs, there is a short exact sequence 0 → ⊕ Hₚ(K) ⊗ H_q(L) → H(K ⊗ L) → ⊕ Tor₁ → 0. It holds whenever the first factor has projective cycles and projective quotients by its cycles, which covers free complexes over a principal ideal domain ([`homologyKunnethShortComplexLeft_shortExact`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Left.html#HomologicalComplex.homologyKunnethShortComplexLeft_shortExact)).
- **Tensor signs on a cyclic grading exist exactly in even order**: this is the obstruction the README checks on ℤ/3. In even order the signs are (−1)ᵖ ([`nonempty_tensorSigns_down_zmod_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ComplexShape/ZMod.html#ComplexShape.nonempty_tensorSigns_down_zmod_iff)).
- **Frøyshov's reduced boundaries lie in the reduced cycles**: B(I) ⊆ Z(I) for any ℤ/8-graded complex with reducible maps, so the reduced group Î = Z(I)/B(I) is a subquotient of homology ([`reducedBoundaries_le_reducedCycles`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps.reducedBoundaries_le_reducedCycles)).
- **Finitely many conditions suffice for the reduced group**: suppose ν² on the degree-i chains satisfies a monic polynomial of degree n, as it does by Cayley–Hamilton when the chains are finite free. Then Z(I) is cut out by the δⱼ with j < 2n, and B(I) is spanned by the δ′ⱼ with j < 2n ([`reducedCycles_eq_iInf_fin_charpoly`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps.reducedCycles_eq_iInf_fin_charpoly), [`reducedBoundaries_eq_span_fin_charpoly`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps.reducedBoundaries_eq_span_fin_charpoly)).

### Notable definitions and infrastructure

- **Reducible maps** ([`ReducibleMaps`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps)): the abstract data δ, δ′ and ν on a ℤ/8-graded complex over a coefficient ring, satisfying dν − νd + 2δ′δ = 0 in §7.2's homological convention. With this structure the reduced theory can be stated once, before the geometric counts exist.
- **The reduced group and its point map** ([`reducedHomology`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps.reducedHomology), [`reducedPointMap`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps.reducedPointMap)): Î in each degree, together with the degree −4 endomorphism u induced by ν. §7.3 localizes these objects and §7.6 decomposes them.
- **The sign function on ℤ/n** ([`ZMod.negOnePow`](https://taucetiproject.org/docs/TauCeti/Data/ZMod/NegOnePow.html#ZMod.negOnePow)): (−1)ᵖ for even n, read through ℤ/n → ℤ/2. It carries the Koszul signs of the ℤ/8 and ℤ/4 tensor products in §§5.3–5.4.

### Roadmap coverage

Layers 0–4, 6 and 8–10 are untouched. A search of the tree finds no instanton-specific bundle data, Chern–Simons functional, holonomy perturbations, cylinder analysis, compactification, cobordism maps, surgery triangle, excision or surface moduli. The supplier roadmaps' general connection and gauge theory does exist.

Layer 5 is partial. §5.4's Künneth sequence is in place. The orientation-line complex, continuation, independence and disjoint unions (§§5.1–5.3) are not.

Layer 7 is partial. For abstract reducible maps, §7.2's reduced subquotient and its point map exist. So does §7.3's Cayley–Hamilton reduction to finitely many kernel and image conditions, which holds over any coefficient ring. The following have not landed:

- ordinary homology-sphere Floer homology (§7.1);
- the geometric construction of δ, δ′ and ν_Z;
- the continuation identities and reduced cobordism maps of §7.2;
- the ℤ[1/2] package, v = ν_Z/2 and flat base change (§7.3);
- the framed theory (§§7.4–7.6).

## The frontier

- **The rest of inverting two (§7.3)**: this is still purely algebraic over the abstract reducible maps. It needs the ℤ[1/2] package with v = ν/2, the rescaling of the j-th iterate by 2^(−j), and the flat base-change comparison with the integral reduced group. The finite-generation step it relies on is now done.
- **The Poincaré-sphere check of §7.2**: given generators in degrees 4 and 0 with ν_Z acting by ±8, the integral Î should be ℤ/8 in degree 0 and should vanish after two is inverted. This can be tested now on an explicit complex.
- **Continuation identities for the reduced subquotient (§7.2)**: this is the triangular comparison of the iterates δνʲ and νʲδ′(1) under chain maps compatible with reducible maps. Once the geometric maps exist, it would give invariance of Z(I), B(I) and u.
- **Admissible bundle data and the Chern–Simons functional (§§0.1–0.4)**: this is the entry point of the analytic build. It depends on SmoothBundlesConnections B2–B4 and on the CharacteristicClasses Chern–Weil comparisons.
- **The odd-bundle surface moduli adapter (§9.2)**: this consumes GaugeQuiltFieldTheory GQ1 and does not depend on Layer 5. It can proceed in parallel once GQ1's surface moduli are available.

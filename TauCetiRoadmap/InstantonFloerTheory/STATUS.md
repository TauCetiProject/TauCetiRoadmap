<!--tauceti-status:v1 {"roadmap":"InstantonFloerTheory","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"admissible bundle data, gauge groups and the lifting obstruction, the Chern-Simons functional, charge and the deck generator","state":"untouched"},{"id":"Layer 1","remaining":"Sobolev connections and gauge groups, slices and quotient topology, the SO(3) adapter to the FourManifolds SU(2) core","state":"untouched"},{"id":"Layer 2","remaining":"holonomy perturbations, irreducibility and generic regularity, finiteness of the critical set","state":"untouched"},{"id":"Layer 3","remaining":"weighted Fredholm theory, perturbed flow convergence, the index formula and relative grading","state":"untouched"},{"id":"Layer 4","remaining":"Uhlenbeck compactness, gluing and coherent determinant-line orientations","state":"untouched"},{"id":"Layer 5","remaining":"the orientation-line complex, continuation, independence and the folded complex, disjoint unions (sections 5.1-5.3)","state":"partial"},{"id":"Layer 6","remaining":"cobordism maps, the universal bundle and mu-map, the point operation and genus-one square relation","state":"untouched"},{"id":"Layer 7","remaining":"homology-sphere Floer homology, geometric reducible counts and reduced cobordism maps, the Poincare-sphere check, Hom/Ext comparison, framed theory","state":"partial"},{"id":"Layer 8","remaining":"surgery exact triangle, excision and the finite computations","state":"untouched"},{"id":"Layer 9","remaining":"admissible splittings, odd-bundle surface moduli, restriction Lagrangians, pair-strip complexes","state":"untouched"},{"id":"Layer 10","remaining":"mixed linear phase, the signed mixed comparison and its lifted and enriched refinements","state":"untouched"}],"readme_sha":"3243a0379205e02d77df924f96d133933922d1a7f6845be2d52532bdce12e52a","roadmap":"InstantonFloerTheory","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: InstantonFloerTheory

This file documents the status of the InstantonFloerTheory roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only homological algebra has landed. Frøyshov's reduced group of §§7.2–7.3 is now essentially complete as algebra over abstract reducible maps: its finiteness, functoriality, duality adapter, normalisation v = ν/2 and flat base change are all in place, and §5.4's cyclically graded Künneth sequence is done. The gauge theory has not begun. There is no Chern–Simons functional, Sobolev gauge theory, perturbation, ASD trajectory, compactness, gluing or orientation, and no Floer complex, cobordism map, framed group, surgery triangle, excision or Atiyah–Floer comparison.

### Named results

- **The cyclically graded Künneth sequence**: for complexes indexed by ℕ, by ℤ/n with n even, or by any shape with tensor signs, 0 → ⊕ Hₚ(K) ⊗ H_q(L) → H(K ⊗ L) → ⊕ Tor₁ → 0 is exact whenever the first factor has projective cycles and projective quotients by them, as free complexes over a principal ideal domain do ([`homologyKunnethShortComplexLeft_shortExact`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Monoidal/Homology/Kunneth/Sequence/Left.html#HomologicalComplex.homologyKunnethShortComplexLeft_shortExact)).
- **Finitely many conditions suffice for the reduced group**: if ν² on the degree-i chains is a root of a monic polynomial of degree n, as Cayley–Hamilton gives for finite free chains, then Z(I) is cut out by the δⱼ with j < 2n ([`reducedCycles_eq_iInf_fin_charpoly`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps.reducedCycles_eq_iInf_fin_charpoly)), and B(I) is spanned by the δ′ⱼ with j < 2n.
- **Invariance of the reduced group under morphisms of reducible maps**: the invariants change triangularly by lower iterates, so a morphism that is bijective on homology in a degree induces an isomorphism of reduced groups there that respects the point maps ([`mapReducedHomologyEquiv`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/Continuation.html#TauCeti.Instanton.ReducibleMaps.Hom.mapReducedHomologyEquiv)).
- **Flat base change of the reduced group**: for a flat algebra S, such as ℤ[1/2] over ℤ, and ν² integral, for instance on finitely generated chains, S ⊗ Î is the reduced group of S ⊗ C, compatibly with u ([`reducedHomologyBaseChangeEquiv`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/BaseChange.html#TauCeti.Instanton.ReducibleMaps.reducedHomologyBaseChangeEquiv)).
- **Scaduto's normalisation u = 2v**: when 2 is invertible, v = ν/2 satisfies dv − vd + δ′δ = 0, defines the same Z(I) and B(I), and induces half the point map u ([`reducedHomologyHalfEquiv_comp_reducedPointMap`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/Rescale.html#TauCeti.Instanton.ReducibleMaps.reducedHomologyHalfEquiv_comp_reducedPointMap)).

### Notable definitions and infrastructure

- **Reducible maps** ([`ReducibleMaps`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps)): the data δ, δ′ and ν on a ℤ/8-graded complex satisfying dν − νd + 2δ′δ = 0. They let the whole reduced theory be stated before any geometric count exists.
- **The reduced group and its point map** ([`reducedHomology`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps.reducedHomology), [`reducedPointMap`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps.reducedPointMap)): Î = Z(I)/B(I), a subquotient of homology because [B(I) ⊆ Z(I)](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/ReducedHomology.html#TauCeti.Instanton.ReducibleMaps.reducedBoundaries_le_reducedCycles), with the degree −4 endomorphism u induced by ν.
- **The duality adapter** ([`CochainReducibleMaps.dual`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Instanton/Duality.html#TauCeti.Instanton.CochainReducibleMaps.dual)): this turns Frøyshov's cochain-level δ_F, δ′_F and v_F into homological reducible maps on the dual complex, with the sign δ′(1) = −δ_F that §7.2 requires.

### Roadmap coverage

Layers 0–4, 6 and 8–10 are untouched. A search of the tree finds no instanton-specific bundle data, Chern–Simons functional, holonomy perturbations, cylinder analysis, compactification, cobordism maps, surgery triangle, excision or surface moduli. Layer 5 is partial: the §5.4 Künneth sequence is in place, but the orientation-line complex, continuation, independence and disjoint unions (§§5.1–5.3) are not. Layer 7 is partial. The algebraic content of §§7.2–7.3 is done for abstract reducible maps. Four things remain:

- the ordinary homology-sphere Floer homology (§7.1);
- the geometric construction of δ, δ′ and ν_Z, with the reduced cobordism maps for negative-definite cobordisms;
- the Hom/Ext comparison, the Poincaré-sphere check, and nilpotence and periodicity after inverting two;
- the framed theory (§§7.4–7.6).

## The frontier

- **The Poincaré-sphere check (§§7.2–7.3)**: given generators in degrees 4 and 0 with ν_Z acting by ±8, the integral Î should be ℤ/8 in degree 0, and it should vanish after base change to ℤ[1/2]. Every ingredient is now available, so this can be tested on an explicit complex.
- **The Hom/Ext comparison for the duality adapter (§7.2)**: the dual complex and the transposed reducible maps exist. What remains is to relate the homology of the dual to Frøyshov's cohomology through the universal-coefficient sequence, keeping the ℤ-torsion.
- **Reduced cobordism maps (§7.2)**: the morphisms of reducible maps and their invariance theorems are ready to receive these maps. Negative-definite cobordisms with H₁ = 0 have to supply the chain maps and corrections, which needs the cobordism maps of Layer 6.
- **Admissible bundle data and the Chern–Simons functional (§§0.1–0.4)**: this is the entry point of the analytic build. It depends on SmoothBundlesConnections B2–B4 and on the CharacteristicClasses Chern–Weil comparisons.
- **The odd-bundle surface moduli adapter (§9.2)**: this consumes GaugeQuiltFieldTheory GQ1's surface moduli and does not depend on Layer 5, so it can proceed in parallel.

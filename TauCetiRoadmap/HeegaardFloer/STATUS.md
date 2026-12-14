<!--tauceti-status:v1 {"roadmap":"HeegaardFloer","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Cerf event chain changes, vanishing of signed tree defects and continuation composition from counts, Witten rank equality and I_t on manifolds","state":"partial"},{"id":"Lane M","remaining":"Cerf event chain changes, vanishing of signed tree defects and continuation composition from counts, Witten rank equality and I_t on manifolds","state":"partial"},{"id":"Layer 2","remaining":"noncompact closed-return genericity, manifold trajectory charts and relative Morse–Smale residuality (F0.4)","state":"partial"},{"id":"Layer 3","remaining":"ind = -SF for general symmetric paths, general surface Riemann–Roch and weighted-end comparisons","state":"partial"},{"id":"Layer 4","remaining":"bubble-tree compactness, transversality, analytic gluing, global Moser, nonsqueezing and the contraction of G₀","state":"partial"},{"id":"Layer 5","remaining":"strip moduli, the differential, continuation and invariance; HF(L, φ(L)) ≅ H_*(L)","state":"partial"},{"id":"Layer 6","remaining":"geometric diagram and Spinᶜ comparisons, nearly-symmetric transversality and energy bounds, the empty bigon/rectangle count, holomorphic HF invariance","state":"partial"},{"id":"Layer 7","remaining":"cylindrical compactness and gluing, bordered modules from curves and pairing, holomorphic knot Floer theory","state":"partial"},{"id":"Layer 8","remaining":"every comparison theorem; only hypercube, hyperbox, surgery-cone, lattice-homology algebra and the chain-level grid–Heegaard identification exist","state":"partial"}],"readme_sha":"9d01a068c35d1ea213774bd46a3add153b05ef4dcf5ed9d7460f550ef0e09f8c","roadmap":"HeegaardFloer","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: HeegaardFloer

This file documents the status of the HeegaardFloer roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Integral Morse homology, Sard–Smale, Cerf genericity, two-sided Witten bounds and the convergence half of Gromov compactness are in place. Every layer is partial. No Floer strip complex, holomorphic Heegaard Floer complex or comparison theorem exists.

### Named results

- **The Morse complex with local coefficients**: on a compact boundaryless manifold with a Morse–Smale adapted pseudo-gradient, the Morse boundary [squares to zero with coefficients in any local system](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/LocalCoefficient/Differential.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.twistedMorseBoundary_comp_twistedMorseBoundary). Its dual [is the Morse cochain complex with values in the dual system](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/LocalCoefficient/LinearDual.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.twistedMorseComplexLinearDualIso), and the integral fundamental chain of a product [is the cross product of the factors' fundamental chains](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/Prod/FundamentalChain.html#TauCeti.IsAdaptedPseudoGradient.signedMorseFundamentalChain_prod).
- **Cerf's theorem for one-parameter families**: `C^n` families (`n ≥ 4`) with only birth–death degeneracies [are dense and open](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cerf/Generic.html#TauCeti.dense_setOf_hasManifoldBirthDeathCriticalPointsOn). At each birth–death point a chart [puts the family in the cubic normal form](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cerf/NormalForm.html#TauCeti.HasManifoldBirthDeathCriticalPointsOn.exists_birthDeathPotential_chart).
- **The Witten gap**: on a compact oriented boundaryless Riemannian manifold the Witten Laplacian is [bounded below by a multiple of `t`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/WittenLaplacian/Gap.html#TauCeti.exists_eventually_forall_mul_integralTopForm_le_integralTopForm_inner_wittenLaplacian). In degree `k` its low-energy space has [at most one dimension per Morse chart of index `k`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/WittenLaplacian/LowEnergy.html#TauCeti.eventually_forall_rank_le_of_integralTopForm_inner_wittenLaplacian_le), and [quasimodes give the matching lower bound](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/WittenLaplacian/Quasimode.html#TauCeti.eventually_exists_finrank_eq_forall_integralTopForm_inner_wittenLaplacian_le).
- **Compactness off bubbling points**: in the local model, bounded-energy `J`-holomorphic curves into a compact region have a subsequence [converging smoothly away from finitely many points](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Energy/Convergence/Smooth.html#TauCeti.exists_pos_forall_tendstoLocallyUniformlyOn_iteratedFDeriv_subseq_off_finset), also up to a totally real boundary. It rests on the [mean-value inequality](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Energy/MeanValue.html#TauCeti.pi_mul_sq_mul_norm_fderiv_one_sq_le_eight_mul_setIntegral_ball).
- **The Sard–Smale theorem**: on Lindelöf Banach-space domains, a Fredholm map of regularity `k > max(index, 0)` has [meagre critical values](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/SardSmale.html#TauCeti.isMeagre_image_criticalPoints_of_isFredholm).

### Notable definitions and infrastructure

- [The Maslov-graded complex of a grid diagram's Heegaard diagram is the filtered grid complex](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/Grid/Minus/Filtered.html#TauCeti.GridDiagram.fullGradedComplexIsoGradedFilteredComplex), and the identification [matches the Alexander filtration levels](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/Grid/Minus/Filtered.html#TauCeti.OddComponentGridDiagram.heegaardAlexanderFiltrationComplexIso). This is the combinatorial side of the grid comparison R3.
- [The box tensor product computes the derived tensor product](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Bordered/Grading/DerivedTensor.html#TauCeti.TypeDStructure.nonempty_localizedFunctor_boxLocalizerMorphism_iso_derivedTensor) for semi-free type `D` structures in characteristic two.
- [A Jordan domain with four corners gives a holomorphic map into `Sym² ℂ`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SymmetricPower/Rectangle.html#TauCeti.exists_contMDiffOn_sym_two_of_isJordanCurve_frontier). This is the existence half of the local rectangle model.

### Roadmap coverage

All layers, including Lane M, are partial.

- **Layer 1 (Lane M)** has:
  - the complex with local coefficients, continuation, the cup product with signed flow trees, Künneth and duality;
  - Bott complexes, cascades and Morse–Bott gluing;
  - Cerf genericity with its normal form, and Witten's two bounds.

  Missing: Cerf chain changes, composition and associativity from counted trajectories, a stated Witten rank equality, `I_t` on manifolds, and the geometric comparison.
- **Layer 2** has Sard–Smale, determinant bundles, compact F0.6 and trajectory sections; noncompact F0.6, manifold trajectory charts and F0.4 are missing.
- **Layer 3** has disc Riemann–Roch, linear strip gluing and Peetre's lemma; index equals minus spectral flow only in finite dimensions.
- **Layer 4** has the local theory (including the linearized Cauchy–Riemann operator and puncture removal), energy quantization, the convergence half of compactness and the Green operator. It lacks bubble-tree compactness, transversality, gluing, global Moser and nonsqueezing.
- **Layer 5** has confinement, action–energy identities, chord limits and the [constancy of holomorphic discs on exact cotangent graphs](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Cotangent/Disc.html#TauCeti.exists_eqOn_const_of_isJHolomorphicAt_differential_graph), but no strip complex.
- **Layers 6 and 7** are mostly combinatorial. They include:
  - handle-slide invariance and duality between `HF⁺(−Y)` and `HF⁻(Y)`;
  - stabilization invariance of `HFK⁻` and `τ`;
  - integral full homology, Maslov-graded with degree-preserving maps to `HF̂` and `HF⁻`;
  - bordered tensor products and gluing of diagrams.

  The holomorphic side has nearly-symmetric structures, positivity of `n_z` and the rectangle map, but no holomorphic count.
- **Layer 8** has hypercube, hyperbox, surgery-cone and lattice algebra and the chain-level grid–Heegaard identification, but no comparison theorem.

## The frontier

- **Geometric Morse associativity**: rigid trees are finite and signed, and one-dimensional tree spaces end in broken trees. What remains is orienting the ends so the [associativity defects](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/Diagonal/Associativity/Cohomology.html#TauCeti.IsAdaptedPseudoGradient.signedMorseCohomologyCupProduct_assoc_of_signedMorseTreeDefect_eq_zero) vanish, and likewise for composing continuations.
- **Cerf chain changes**: the `Cerf` modules hold no chain-level statement yet. What remains is the signed chain changes at birth–death and handle-slide events, and their comparison with continuation maps.
- **Witten's integration comparison**: combine the two bounds into a rank equality on manifolds (the Euclidean model has one), then define `I_t` on manifolds and prove it is eventually an isomorphism onto the Morse cochain complex.
- **The empty-rectangle count**: the local map into `Sym² ℂ` exists; uniqueness up to translation, regularity, the bigon model and the exclusion of other index-one domains remain.
- **Bubble trees**: assemble convergence off finitely many points, energy quantization and bubble marks into Gromov compactness for discs and spheres.

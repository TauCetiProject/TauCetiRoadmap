<!--tauceti-status:v1 {"roadmap":"HeegaardFloer","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Cerf event chain changes, composition and associativity from counted trajectories, corner orientations, Witten rank equality and I_t","state":"partial"},{"id":"Lane M","remaining":"Cerf event chain changes, composition and associativity from counted trajectories, corner orientations, Witten rank equality and I_t","state":"partial"},{"id":"Layer 2","remaining":"noncompact closed-return genericity, manifold trajectory charts and relative Morse–Smale residuality (F0.4)","state":"partial"},{"id":"Layer 3","remaining":"ind = -SF for general symmetric paths, general surface Riemann–Roch and weighted-end comparisons","state":"partial"},{"id":"Layer 4","remaining":"bubble-tree compactness, transversality, analytic gluing, global Moser, nonsqueezing and the contraction of G₀","state":"partial"},{"id":"Layer 5","remaining":"strip moduli, the differential, continuation and invariance; HF(L, φ(L)) ≅ H_*(L)","state":"partial"},{"id":"Layer 6","remaining":"geometric diagram and Spinᶜ comparisons, nearly-symmetric J, domain-energy bounds and holomorphic HF invariance","state":"partial"},{"id":"Layer 7","remaining":"cylindrical compactness and gluing, bordered modules from curves and pairing, holomorphic knot Floer theory","state":"partial"},{"id":"Layer 8","remaining":"every comparison theorem; only hypercube, hyperbox, surgery-cone and lattice-homology algebra exists","state":"partial"}],"readme_sha":"9d01a068c35d1ea213774bd46a3add153b05ef4dcf5ed9d7460f550ef0e09f8c","roadmap":"HeegaardFloer","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: HeegaardFloer

This file documents the status of the HeegaardFloer roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several pieces are in place: integral Morse homology with local coefficients, Sard–Smale, Kupka–Smale, Cerf genericity with its normal form, two-sided bounds on Witten's low-energy spectrum, and the convergence half of Gromov compactness. Every layer is partial. There is no Floer strip complex, no holomorphic Heegaard Floer complex and no comparison theorem.

### Named results

- **The Morse complex with local coefficients**: on a compact boundaryless manifold with a Morse–Smale adapted pseudo-gradient, the Morse boundary [squares to zero with coefficients in any local system](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/LocalCoefficient/Differential.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.twistedMorseBoundary_comp_twistedMorseBoundary). Its dual [is the Morse cochain complex with values in the dual system](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/LocalCoefficient/LinearDual.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.twistedMorseComplexLinearDualIso).
- **Cerf's theorem for one-parameter families**: `C^n` families (`n ≥ 4`) with only birth–death degeneracies [are dense and open](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cerf/Generic.html#TauCeti.dense_setOf_hasManifoldBirthDeathCriticalPointsOn). At each birth–death point a chart [puts the family in the cubic normal form](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cerf/NormalForm.html#TauCeti.HasManifoldBirthDeathCriticalPointsOn.exists_birthDeathPotential_chart).
- **The Witten gap**: on a compact oriented boundaryless Riemannian manifold the Witten Laplacian is [bounded below by a multiple of `t`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/WittenLaplacian/Gap.html#TauCeti.exists_eventually_forall_mul_integralTopForm_le_integralTopForm_inner_wittenLaplacian). Its low-energy space in degree `k` has [at most one dimension per Morse chart of index `k`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/WittenLaplacian/LowEnergy.html#TauCeti.eventually_forall_rank_le_of_integralTopForm_inner_wittenLaplacian_le), and quasimodes give the matching lower bound.
- **Compactness off bubbling points**: in the local model, bounded-energy `J`-holomorphic curves into a compact region have a subsequence [converging smoothly away from finitely many points](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Energy/Convergence/Smooth.html#TauCeti.exists_pos_forall_tendstoLocallyUniformlyOn_iteratedFDeriv_subseq_off_finset). The same holds [up to a totally real boundary](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Energy/Boundary/Convergence.html#TauCeti.exists_pos_forall_tendstoLocallyUniformlyOn_setOfPred_le_im_inter_subseq_off_finset).
- **The Sard–Smale theorem**: on the stated Lindelöf Banach-space domains, a Fredholm map with sharp regularity `k > max(index, 0)` has [meagre critical values](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/SardSmale.html#TauCeti.isMeagre_image_criticalPoints_of_isFredholm).

### Notable definitions and infrastructure

- [The box tensor product computes the derived tensor product](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Bordered/Grading/DerivedTensor.html#TauCeti.TypeDStructure.nonempty_localizedFunctor_boxLocalizerMorphism_iso_derivedTensor) for semi-free type `D` structures in characteristic two. Bordered pairing can then be stated in the derived category.
- Chain hypercubes [transfer along contractions](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Hypercube/Transfer.html#TauCeti.ChainHypercube.transferSeries_eq_sum_chainComp), and the integer surgery mapping cone [truncates to a finite cone](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/SquareZero/SurgeryCone.html#TauCeti.surgeryConeTruncationEquiv). Together they frame the surgery comparison R2.
- [Gromov's map `G₀ → E`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Sphere/Ruling/Pushforward.html#TauCeti.rulingStandardPushforward) sends a symplectomorphism of `S² × S²` acting trivially on homology to its pushed-forward ruling data. Its fibration property would contract `G₀`.

### Roadmap coverage

All layers, including Lane M, are partial.

- **Layer 1 (Lane M)** has:
  - the complex with local and integral coefficients, continuation, the chain-level cup product, Künneth and duality;
  - Bott complexes with their cascade maps, and Morse–Bott gluing;
  - Cerf genericity with its normal form, and Witten's two bounds.

  Missing are the chain changes at Cerf events, composition of continuations and associativity derived from counted trajectories, the Witten rank equality and `I_t`, and the geometric comparison.
- **Layer 2** has Sard–Smale, determinant bundles, F0.6 on compact manifolds and smooth trajectory sections, including time-dependent ones. It lacks noncompact F0.6, manifold trajectory charts and F0.4.
- **Layer 3** has disc Riemann–Roch and linear strip gluing. Its index equals minus the spectral flow [for finite-dimensional paths](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/EnergyEstimate/SpectralFlow.html#TauCeti.WeakDerivStep.eventually_index_trajectoryOperator_neg_eq_neg_spectralFlow) and for crossings in a finite-dimensional block, but not for general paths.
- **Layer 4** has local theory, puncture removal, energy quantization, the convergence half of compactness, the Green operator (now also pseudodifferential) and the splitting of the equal-area group. It lacks bubble-tree compactness, transversality, gluing, global Moser and nonsqueezing.
- **Layer 5** has confinement, action–energy identities and chord limits, but no strip complex.
- **Layers 6 and 7** are combinatorial. They include handle-slide invariance and `HF⁺(−Y)`–`HF⁻(Y)` duality. On the knot side, stabilization invariance of `HFK⁻` and `τ` and grid homology matching `G-hat`. On the bordered side, bordered tensor products, the derived box tensor product and gluing of diagrams. Neither has holomorphic curves.
- **Layer 8** has hypercube, hyperbox, surgery-cone and lattice-homology algebra, and no comparison theorem.

## The frontier

- **Cerf chain changes**: with the normal form in place, prove the signed elementary chain changes at birth–death and handle-slide events and compare them with continuation maps.
- **Geometric Morse associativity**: rigid flow trees are finite and their one-dimensional spaces end in once-broken trees. What remains is orienting those ends so that the [associativity defects](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/Diagonal/Associativity/Cohomology.html#TauCeti.IsAdaptedPseudoGradient.signedMorseCohomologyCupProduct_assoc_of_signedMorseTreeDefect_eq_zero) vanish, and doing the same for composition of continuations.
- **Witten's integration comparison**: turn the two bounds into an equality of the low-energy rank with the critical counts, then construct `I_t` and prove it is eventually an isomorphism with the Morse cochain complex.
- **Bubble trees**: assemble convergence off finitely many points, energy quantization and the bubble-mark lemmas into Gromov compactness for discs and spheres. The exact strip complex also needs transversality and gluing.
- **The equal-area group of `S² × S²`**: Gromov's map is defined. Showing it is a fibration with contractible fibres, and so contracting `G₀`, needs global Moser in families.

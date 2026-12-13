<!--tauceti-status:v1 {"roadmap":"HeegaardFloer","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Cerf event chain changes, vanishing of signed tree defects and continuation composition from counts, Witten rank equality and I_t on manifolds","state":"partial"},{"id":"Lane M","remaining":"Cerf event chain changes, vanishing of signed tree defects and continuation composition from counts, Witten rank equality and I_t on manifolds","state":"partial"},{"id":"Layer 2","remaining":"noncompact closed-return genericity, manifold trajectory charts and relative Morse–Smale residuality (F0.4)","state":"partial"},{"id":"Layer 3","remaining":"ind = -SF for general symmetric paths, general surface Riemann–Roch and weighted-end comparisons","state":"partial"},{"id":"Layer 4","remaining":"bubble-tree compactness, transversality, analytic gluing, global Moser, nonsqueezing and the contraction of G₀","state":"partial"},{"id":"Layer 5","remaining":"strip moduli, the differential, continuation and invariance; HF(L, φ(L)) ≅ H_*(L)","state":"partial"},{"id":"Layer 6","remaining":"geometric diagram and Spinᶜ comparisons, nearly-symmetric transversality and energy bounds, the empty bigon/rectangle count, holomorphic HF invariance","state":"partial"},{"id":"Layer 7","remaining":"cylindrical compactness and gluing, bordered modules from curves and pairing, holomorphic knot Floer theory","state":"partial"},{"id":"Layer 8","remaining":"every comparison theorem; only hypercube, hyperbox, surgery-cone and lattice-homology algebra exists","state":"partial"}],"readme_sha":"9d01a068c35d1ea213774bd46a3add153b05ef4dcf5ed9d7460f550ef0e09f8c","roadmap":"HeegaardFloer","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: HeegaardFloer

This file documents the status of the HeegaardFloer roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** In place are integral Morse homology with local coefficients, Sard–Smale, Cerf genericity with its normal form, two-sided bounds on Witten's low-energy spectrum, and the convergence half of Gromov compactness. Every layer is partial. There is no Floer strip complex, no holomorphic Heegaard Floer complex and no comparison theorem.

### Named results

- **The Morse complex with local coefficients**: on a compact boundaryless manifold with a Morse–Smale adapted pseudo-gradient, the Morse boundary [squares to zero with coefficients in any local system](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/LocalCoefficient/Differential.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.twistedMorseBoundary_comp_twistedMorseBoundary). Its dual [is the Morse cochain complex with values in the dual system](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/LocalCoefficient/LinearDual.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.twistedMorseComplexLinearDualIso).
- **Cerf's theorem for one-parameter families**: `C^n` families (`n ≥ 4`) with only birth–death degeneracies [are dense and open](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cerf/Generic.html#TauCeti.dense_setOf_hasManifoldBirthDeathCriticalPointsOn). At each birth–death point a chart [puts the family in the cubic normal form](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Cerf/NormalForm.html#TauCeti.HasManifoldBirthDeathCriticalPointsOn.exists_birthDeathPotential_chart).
- **The Witten gap**: on a compact oriented boundaryless Riemannian manifold the Witten Laplacian is [bounded below by a multiple of `t`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/WittenLaplacian/Gap.html#TauCeti.exists_eventually_forall_mul_integralTopForm_le_integralTopForm_inner_wittenLaplacian). Its low-energy space in degree `k` has [at most one dimension per Morse chart of index `k`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/WittenLaplacian/LowEnergy.html#TauCeti.eventually_forall_rank_le_of_integralTopForm_inner_wittenLaplacian_le), and quasimodes give the matching lower bound.
- **Compactness off bubbling points**: in the local model, bounded-energy `J`-holomorphic curves into a compact region have a subsequence [converging smoothly away from finitely many points](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Energy/Convergence/Smooth.html#TauCeti.exists_pos_forall_tendstoLocallyUniformlyOn_iteratedFDeriv_subseq_off_finset), also up to a totally real boundary. It rests on the [mean-value inequality](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Energy/MeanValue.html#TauCeti.pi_mul_sq_mul_norm_fderiv_one_sq_le_eight_mul_setIntegral_ball).
- **The Sard–Smale theorem**: on the stated Lindelöf Banach-space domains, a Fredholm map with sharp regularity `k > max(index, 0)` has [meagre critical values](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/SardSmale.html#TauCeti.isMeagre_image_criticalPoints_of_isFredholm).

### Notable definitions and infrastructure

- [The box tensor product computes the derived tensor product](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Bordered/Grading/DerivedTensor.html#TauCeti.TypeDStructure.nonempty_localizedFunctor_boxLocalizerMorphism_iso_derivedTensor) for semi-free type `D` structures in characteristic two.
- [The sign of a Morse flow tree](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/Diagonal/Associativity/Sign.html#TauCeti.IsAdaptedPseudoGradient.morseTreeSign) compares the orientation of the root with those of the three leaves. It is `±1` at rigid trees and recovers the mod-two associativity homotopy modulo two.
- [A Jordan domain with four corners gives a holomorphic map into `Sym² ℂ`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SymmetricPower/Rectangle.html#TauCeti.exists_contMDiffOn_sym_two_of_isJordanCurve_frontier): the existence half of the local rectangle model behind Layer 6's empty-rectangle count.

### Roadmap coverage

All layers, including Lane M, are partial.

- **Layer 1 (Lane M)** has:
  - the complex with local and integral coefficients, continuation, the chain-level cup product, Künneth and duality;
  - Bott complexes with their cascade maps, and Morse–Bott gluing;
  - Cerf genericity with its normal form, and Witten's two bounds, along with a Euclidean model of the integration map.

  Missing are the Cerf event chain changes, composition and associativity derived from counted trajectories, the Witten rank equality, `I_t` on manifolds, and the geometric comparison.
- **Layer 2** has Sard–Smale, determinant bundles, F0.6 on compact manifolds and smooth trajectory sections. It lacks noncompact F0.6, manifold trajectory charts and F0.4.
- **Layer 3** has disc Riemann–Roch and linear strip gluing. Index equals minus spectral flow only for finite-dimensional paths and finite-dimensional crossing blocks.
- **Layer 4** has local theory, including the mean-value inequality and puncture removal, energy quantization, the convergence half of compactness and the Green operator. It lacks bubble-tree compactness, transversality, gluing, global Moser and nonsqueezing.
- **Layer 5** has confinement, action–energy identities and chord limits, but no strip complex.
- **Layers 6 and 7** are mostly combinatorial. They include handle-slide invariance, `HF⁺(−Y)`–`HF⁻(Y)` duality, stabilization invariance of `HFK⁻` and `τ`, bordered tensor products and gluing of diagrams. On the holomorphic side, nearly-symmetric structures on symmetric products, positivity of `n_z` and the existence of the local rectangle map are in place. There is no holomorphic count yet.
- **Layer 8** has hypercube, hyperbox, surgery-cone and lattice-homology algebra, and no comparison theorem.

## The frontier

- **Geometric Morse associativity**: rigid trees are finite and signed, and one-dimensional tree spaces end in once-broken trees. What remains is orienting the ends so that the [associativity defects](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/Diagonal/Associativity/Cohomology.html#TauCeti.IsAdaptedPseudoGradient.signedMorseCohomologyCupProduct_assoc_of_signedMorseTreeDefect_eq_zero) vanish, and doing the same for composition of continuations.
- **Cerf chain changes**: with the normal form in place, prove the signed elementary chain changes at birth–death and handle-slide events and compare them with continuation maps.
- **Witten's integration comparison**: turn the two bounds into an equality of the low-energy rank with the critical counts. Then carry the Euclidean integration map to manifolds as `I_t` and prove it is eventually an isomorphism with the Morse cochain complex.
- **The empty-rectangle count**: the local map into `Sym² ℂ` exists. Uniqueness up to translation, regularity, the bigon model and the exclusion of other index-one domains remain.
- **Bubble trees**: assemble convergence off finitely many points, energy quantization and the bubble-mark lemmas into Gromov compactness for discs and spheres.

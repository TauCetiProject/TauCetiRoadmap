<!--tauceti-status:v1 {"roadmap":"HeegaardFloer","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"composition and associativity from counted trajectories, corner orientations, Bott cascades, Witten low-energy rank and integration map I_t","state":"partial"},{"id":"Lane M","remaining":"composition and associativity from counted trajectories, corner orientations, Bott cascades, Witten low-energy rank and integration map I_t","state":"partial"},{"id":"Layer 2","remaining":"noncompact closed-return genericity, manifold trajectory charts and relative Morse–Smale residuality (F0.4)","state":"partial"},{"id":"Layer 3","remaining":"the general strip index theorem ind = -SF, general surface Riemann–Roch and weighted-end comparisons","state":"partial"},{"id":"Layer 4","remaining":"curve compactness, transversality, analytic gluing, global Moser, nonsqueezing and the contraction for the equal-area group","state":"partial"},{"id":"Layer 5","remaining":"strip moduli, the differential, continuation and invariance; HF(L, φ(L)) ≅ H_*(L)","state":"partial"},{"id":"Layer 6","remaining":"geometric diagram and Spinᶜ comparisons, nearly-symmetric J, domain-energy bounds and holomorphic HF invariance","state":"partial"},{"id":"Layer 7","remaining":"cylindrical compactness and gluing, bordered modules from curves and pairing, holomorphic knot Floer theory","state":"partial"},{"id":"Layer 8","remaining":"every comparison theorem; only hypercube, hyperbox, surgery-cone and lattice-homology algebra exists","state":"partial"}],"readme_sha":"81d4d1e2d91939edf4f6b9cec9830aced9ceb525156e34822156e9bc6ebcc322","roadmap":"HeegaardFloer","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: HeegaardFloer

This file documents the status of the HeegaardFloer roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The following are in place:
- Euclidean Morse–Smale genericity.
- The integral Morse complex with local coefficients, its cup product at chain level, products and duality.
- The Kupka–Smale theorem for closed orbits on compact manifolds.
- Sharp Sard–Smale.
- A closed-manifold gap for the Witten Laplacian.

There is still no Floer strip complex and no holomorphic Heegaard Floer complex. The Heegaard side is combinatorial, and the reconciliation layer has algebra but no comparison theorem.

### Named results

- **The Morse complex** — on a compact boundaryless manifold with a Morse–Smale adapted pseudo-gradient, the Morse boundary [squares to zero with coefficients in any local system](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/LocalCoefficient/Differential.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.twistedMorseBoundary_comp_twistedMorseBoundary), for any orientations.
- **The Witten gap** — on a compact oriented boundaryless Riemannian manifold, the Witten Laplacian is [bounded below by a multiple of `t`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/WittenLaplacian/Gap.html#TauCeti.exists_eventually_forall_mul_integralTopForm_le_integralTopForm_inner_wittenLaplacian). For large `t`, it therefore [has no harmonic forms in degrees that are not Morse indices](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/WittenLaplacian/Gap.html#TauCeti.eventually_ker_wittenLaplacian_eq_bot).
- **Morse–Smale genericity by perturbing the function** — on a finite-dimensional inner product space, [almost every small perturbation is Morse–Smale below any level](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Morse/MorseSmale/Generic/Basic.html#TauCeti.exists_ae_transverse_perturb_below).
- **The Kupka–Smale theorem for closed orbits** — on a compact boundaryless manifold, the `C^k` vector fields with only nondegenerate closed orbits [form a residual set](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Flow/GenericNondegeneracy.html#TauCeti.setOf_forall_ne_zero_not_hasEigenvalue_returnDerivative_mem_residual).
- **The Sard–Smale theorem** — on the stated Lindelöf Banach-space domains, a Fredholm map with sharp regularity `k > max(index, 0)` has [meagre critical values](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/SardSmale.html#TauCeti.isMeagre_image_criticalPoints_of_isFredholm).

### Notable definitions and infrastructure

- The [Witten Laplacian on `L²` forms](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/L2Form/Laplacian/Witten.html#TauCeti.L2Form.wittenLaplacian) is self-adjoint and nonnegative. Quasimodes in isometric Morse charts [span a low-energy space](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/WittenLaplacian/Quasimode.html#TauCeti.eventually_exists_finrank_eq_forall_integralTopForm_inner_wittenLaplacian_le) with one dimension per chart. This is the spectral side of Helffer–Sjöstrand's comparison.
- The [Green operator](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/Harmonic/Green.html#TauCeti.greenOperator) on a closed oriented Riemannian manifold gives the Hodge decomposition. Its primitive selector `d* ∘ G` produces primitives in families, which is the pointwise input to global Moser.
- Chain hypercubes [transfer along contractions](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Hypercube/Transfer.html#TauCeti.ChainHypercube.transferSeries_eq_sum_chainComp), compress as graded [hyperboxes](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Hypercube/Hyperbox.html#TauCeti.ChainHyperbox) and commute with base change. The integer surgery mapping cone [truncates to a finite cone](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/SquareZero/SurgeryCone.html#TauCeti.surgeryConeTruncationEquiv). This frames the surgery comparison R2.

### Roadmap coverage

All eight layers, including Lane M, are partial; none is done.

- **Layer 1 (Lane M)** has:
  - the complex with local and integral coefficients;
  - homotopy-invariant continuation;
  - an integral Morse diagonal that [is a chain map](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/Diagonal/Signed/ChainMap.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmaleTriple.signedMorseDiagonalMap_comp_signedMorseBoundary);
  - Morse–Smale products, Künneth over `ℤ` and nonorientable band duality with local coefficients;
  - Bott complexes, including the Klein-bottle example;
  - Witten's gap and quasimodes.

  Missing: composition and cup-product associativity derived from counted trajectories, full corner orientations, Bott cascades, the exact low-energy rank, the integration map `I_t` and the geometric comparison.
- **Layers 2 and 3.** Layer 2 has Sard–Smale, determinant bundles, F0.6 on compact manifolds and a smooth Euclidean trajectory section. It lacks noncompact F0.6, manifold trajectory charts and F0.4. Layer 3 has [disc Riemann–Roch](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UnitDisc/RotatingLine/ZeroOrder.html#TauCeti.index_rotatingLinePiRealCauchyRiemannL), linear strip gluing through Fredholm pieces and moving-weight index formulas, but not `ind = −SF`.
- **Layers 4 and 5.** Layer 4 has:
  - local theory and the primitive selector;
  - the [biholomorphism group of the Riemann sphere](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/OnePoint/BiholomorphismGroup.html#OnePoint.pslContinuousMulEquivDiffeomorph) and the retraction of `PSL(2, ℂ)` onto `PSU(2)`;
  - Gromov's `G₀` of index two.

  It lacks compactness, transversality, gluing and nonsqueezing. Layer 5 has confinement, cotangent geometry, small-energy strips in the linear model and chord limits of half-strips, but no strip complex.
- **Layers 6 and 7.** Only combinatorial and algebraic foundations exist, such as handle-slide invariance, `HF⁺(−Y)`–`HF⁻(Y)` duality, grid homology matching `G-hat` and bordered tensor products. There are no holomorphic curves, no knot surgery theorem and no bordered modules from curves.
- **Layer 8** has hypercube, hyperbox and surgery-cone algebra and completed lattice homology split over spin^c structures. No comparison theorem has landed.

## The frontier

- **Witten's integration comparison** — prove that the low-energy cluster has rank equal to the critical counts. Then construct `I_t` and prove its eventual isomorphism with the Morse cochain complex.
- **Geometric Morse composition and associativity** — derive the triangle identity and the vanishing of the associativity defects from counted trajectories.
- **The strip index theorem** — prove `ind(∂ₛ − A) = −SF(A)` for general symmetric paths on the common Sobolev domain.
- **The equal-area group of `S² × S²`** — after the `PSU(2)` retraction, the adjoint identification with `SO(3)`, the rulings and the contraction remain. The contraction needs global Moser, which needs estimates for `d* ∘ G` in families.
- **The exact strip complex in cotangent bundles** — construct strip moduli, the differential and `HF(L, φ(L)) ≅ H_*(L)`. Layer 4 compactness, global transversality and gluing block it.

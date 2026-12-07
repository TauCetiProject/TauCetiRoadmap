<!--tauceti-status:v1 {"roadmap":"HeegaardFloer","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4","ts":"2026-12-07T06:26:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"integral differential and corner orientations, geometric continuation, Künneth, Bott cascades, Witten localization and integration map, geometric comparison","state":"partial"},{"id":"Lane M","remaining":"integral differential and corner orientations, geometric continuation, Künneth, Bott cascades, Witten localization and integration map, geometric comparison","state":"partial"},{"id":"Layer 2","remaining":"manifold trajectory charts, relative Morse–Smale residuality (F0.4), closed-return density and the noncompact case","state":"partial"},{"id":"Layer 3","remaining":"the general strip index theorem ind = -SF, general surface Riemann–Roch and weighted-end comparisons","state":"partial"},{"id":"Layer 4","remaining":"curve compactness, transversality, analytic gluing, nonsqueezing and the contractibility of the equal-area group","state":"partial"},{"id":"Layer 5","remaining":"strip moduli, the differential, continuation and invariance; HF(L, φ(L)) ≅ H_*(L)","state":"partial"},{"id":"Layer 6","remaining":"geometric diagram and Spinᶜ comparisons, nearly-symmetric J, domain-energy bounds and holomorphic HF invariance","state":"partial"},{"id":"Layer 7","remaining":"cylindrical compactness and gluing, bordered modules from curves and pairing, holomorphic knot Floer theory","state":"partial"},{"id":"Layer 8","remaining":"every comparison theorem; only hypercube and hyperbox algebra and plumbing completion results exist","state":"partial"}],"readme_sha":"81d4d1e2d91939edf4f6b9cec9830aced9ceb525156e34822156e9bc6ebcc322","roadmap":"HeegaardFloer","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4"}-->
# Status: HeegaardFloer

This file documents the status of the HeegaardFloer roadmap up until `361a4da` (2026-12-07T06:26:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Euclidean Morse–Smale genericity is complete in all three forms the roadmap asks for. The mod-two Morse complex, the sharp Banach-space Sard–Smale theorem and disc Riemann–Roch are in place. Integral Morse homology, the exact Floer strip complex and every holomorphic Heegaard Floer complex remain partial. The reconciliation layer has algebra on both sides of the surgery comparison but no comparison theorem.

### Named results

- **Morse–Smale genericity by perturbing the function** — on a finite-dimensional inner product space, for a suitably smooth function with nondegenerate critical points, globally Lipschitz gradient and compact sublevel sets, [almost every small perturbation is Morse–Smale below any level](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Morse/MorseSmale/Generic/Basic.html#TauCeti.exists_ae_transverse_perturb_below), even with infinitely many critical points.
- **The mod-two Morse complex** — on a compact boundaryless manifold with a Morse–Smale adapted pseudo-gradient, the Morse boundary [squares to zero](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/Differential.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.morseBoundary_comp_morseBoundary).
- **The Sard–Smale theorem** — on the stated Lindelöf Banach-space domains, a Fredholm map with sharp regularity `k > max(index, 0)` has [meagre critical values](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/SardSmale.html#TauCeti.isMeagre_image_criticalPoints_of_isFredholm).
- **Riemann–Roch on the disc** — for any Hölder zero-order term, the real Cauchy–Riemann operator with boundary conditions `⊕ e^(ikᵢθ/2)ℝ` has [index `n + Σ kᵢ`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UnitDisc/RotatingLine/ZeroOrder.html#TauCeti.index_rotatingLinePiRealCauchyRiemannL). The general surface case is open.
- **The homology action of the equal-area group** — symplectomorphisms of `S² × S²` with equal-area factors [act on `H₂` as the identity or the swap](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Sphere/HomologyAction.html#TauCeti.SmoothTwoForm.singularHomologyAction_eq_one_or_eq_prodComm_onePoint), so the homologically trivial ones [have index two](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Sphere/HomologyAction.html#TauCeti.SmoothTwoForm.relIndex_homologicallyTrivialStabilizer_prod_self_onePoint).

### Notable definitions and infrastructure

- [Linear gluing on the strip](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Strip/Glued/Kernel.html#TauCeti.StripSobolev.exists_forall_ge_forall_gluingKerMap_bijective) identifies the stabilized kernels of a long glued operator with those of its pieces. Together with the [analytic determinant line bundle](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/DeterminantLine/Analytic.html#TauCeti.FredholmDetLine.contMDiffVectorBundle), it gives the linear side of gluing and coherent orientations. The nonlinear neck estimates are missing.
- No-escape confinement in Liouville completions now covers [strips with moving Lagrangian boundary](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Liouville/NoEscape.html#TauCeti.IsLiouvilleCompletion.liouvilleRadialCoordinate_le_of_mem_of_tendsto_strip_ends) as well as fixed pairs.
- Chain hypercubes [transfer along contractions as sums over cube paths](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Hypercube/Transfer.html#TauCeti.ChainHypercube.transferSeries_eq_sum_chainComp), with gradings, tensor products and completion. [Hyperboxes](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Hypercube/Hyperbox.html#TauCeti.ChainHyperbox) and their compression now exist too. They frame R2's surgery engine.

### Roadmap coverage

All eight layers, including Lane M, are partial; none is done.

- **Layer 1 (Lane M).** Has the mod-two complex, the signed boundary, all of M.0c, local-coefficient duality, Bott complexes, an integral cup product, and a chain-level product isomorphism for twisted Morse chains. Witten's comparison has its Euclidean [harmonic-oscillator gap](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Riemannian/WittenLaplacian/HarmonicOscillator.html#OrthonormalBasis.two_mul_mul_integralTopForm_le_integralTopForm_inner_wittenLaplacian_model), but localization and the integration map are missing. Also missing: the integral differential, corner orientations, geometric continuation, Künneth, Bott cascades and the geometric comparison.
- **Layer 2.** Has Sard–Smale, determinant bundles and the `Gδ` property of closed-orbit nondegeneracy on compact manifolds. Missing: density of that set, the noncompact case, manifold trajectory charts and F0.4.
- **Layer 3.** Has disc Riemann–Roch, linear strip gluing, moving-weight index formulas, and determinant lines of dual maps compatible with complex orientations. It lacks the general identity `ind = −SF`.
- **Layer 4.** Has local theory, the cap compactification into `S² × S²`, and the homology action of the equal-area group. Compactness, transversality, gluing and nonsqueezing are missing.
- **Layers 5–7.** Layer 5 has confinement and cotangent geometry but no strip complex. Layers 6 and 7 have combinatorial and algebraic foundations but no holomorphic complex. These include graded maps between flavours, orientation reversal, coherent sign classification, and the [identification of a knot grid's simply blocked homology with `G-hat`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Heegaard/Grid/SimplyBlocked/Grading.html#TauCeti.GridDiagram.IsKnot.finrank_simplyBlockedHomologyGrading_piece_eq_coeff). The type AA box tensor product is functorial in morphisms and homotopies.
- **Layer 8.** Has hypercube and hyperbox algebra and a [degreewise comparison](https://taucetiproject.org/docs/TauCeti/LowDimTopology/Plumbing/Covector/Completed/Homology.html#TauCeti.PlumbingGraph.IsNegativeDefinite.mem_ker_completedCovectorDifferential_iff_forall_exists) of completed and finite covector complexes on negative-definite plumbings. No comparison theorem has landed.

Some module context was truncated, so this assessment is selective.

## The frontier

- **The strip index theorem** — prove `ind(∂ₛ − A) = −SF(A)` for general symmetric paths on the common Sobolev domain. Crossing blocks, shifts and weight moves are done.
- **Integral Morse differential** — prove that the two ends of each compactified index-two component carry opposite signs. Local-coefficient duality also waits on it.
- **Geometric Morse continuation** — build the continuation chain map and its homotopies from counted trajectories. This would also give the metric comparison that Witten's comparison needs.
- **The exact strip complex in cotangent bundles** — construct strip moduli, the differential and `HF(L, φ(L)) ≅ H_*(L)`. This needs Layer 4 compactness, transversality and gluing. Confinement, including for moving boundary, is ready.
- **Witten localization on closed manifolds** — extend the Euclidean harmonic-oscillator gap to the low-energy cluster on a closed manifold, then build the integration map to the Morse cochains.

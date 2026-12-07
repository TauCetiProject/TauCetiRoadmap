<!--tauceti-status:v1 {"roadmap":"HeegaardFloer","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"integral differential, corner orientations, geometric continuation and its cup-product homotopy, Künneth, Bott cascades, geometric and Witten comparisons","state":"partial"},{"id":"Lane M","remaining":"integral differential, corner orientations, geometric continuation and its cup-product homotopy, Künneth, Bott cascades, geometric and Witten comparisons","state":"partial"},{"id":"Layer 2","remaining":"manifold trajectory charts, relative Morse–Smale residual theorem (F0.4), full closed-return and Bott genericity, surface-section comparisons","state":"partial"},{"id":"Layer 3","remaining":"the general strip index theorem ind = -SF, general surface Riemann–Roch and weighted-end comparisons","state":"partial"},{"id":"Layer 4","remaining":"general-J branch and intersection comparisons, curve compactness, transversality, analytic gluing and nonsqueezing","state":"partial"},{"id":"Layer 5","remaining":"strip moduli, the differential, continuation and invariance in the Liouville setting","state":"partial"},{"id":"Layer 6","remaining":"geometric diagram and Spinᶜ comparisons, nearly-symmetric J, domain-energy bounds and holomorphic HF invariance","state":"partial"},{"id":"Layer 7","remaining":"cylindrical compactness and gluing, bordered modules from curves and pairing, and knot Floer theory","state":"partial"},{"id":"Layer 8","remaining":"every comparison theorem; only the algebraic transfer of hypercubes along chain contractions (part of R2b) exists","state":"partial"}],"readme_sha":"81d4d1e2d91939edf4f6b9cec9830aced9ceb525156e34822156e9bc6ebcc322","roadmap":"HeegaardFloer","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: HeegaardFloer

This file documents the status of the HeegaardFloer roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The mod-two Morse complex, Euclidean Morse–Smale genericity and the sharp Banach-space Sard–Smale theorem are in place. Morse homology also has local-coefficient Poincaré duality, which is conditional on the twisted differential squaring to zero. The linear analysis reaches disc Riemann–Roch and linear gluing on the strip. Integral Morse homology and every holomorphic Floer complex are still partial, and the reconciliation layer has only its first piece of hypercube algebra.

### Named results

- **Morse–Smale genericity by perturbing the function** — on a finite-dimensional inner product space, take a `C^r` function with `r ≥ dim E + 2`, a globally Lipschitz gradient, finitely many critical points, all nondegenerate, and compact sublevel sets. It becomes [Morse–Smale after arbitrarily small admissible perturbations](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Morse/MorseSmale/Generic/Basic.html#TauCeti.exists_isMorseSmale_perturb).
- **The mod-two Morse complex** — on a compact boundaryless manifold with a Morse–Smale adapted pseudo-gradient, the Morse boundary [squares to zero](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/Differential.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.morseBoundary_comp_morseBoundary).
- **Poincaré duality with local coefficients** — on a compact `n`-manifold that need not be orientable, the degree-`i` Morse cohomology of `f` with values in `L` is [isomorphic to the degree-`(n − i)` Morse homology of `−f` with coefficients in `L ⊗ o(TM)`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Morse/Boundary/LocalCoefficient/Cochain.html#TauCeti.IsAdaptedPseudoGradient.IsMorseSmale.twistedMorseCochainCohomologyEquivNegTensorSignHomology). The twisted cochain complex is only defined once its coboundary squares to zero.
- **The Sard–Smale theorem** — on the stated Lindelöf Banach-space domains, a Fredholm map with sharp regularity `k > max(index, 0)` has [meagre critical values](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/SardSmale.html#TauCeti.isMeagre_image_criticalPoints_of_isFredholm).
- **Riemann–Roch on the disc** — for any Hölder zero-order term, the real Cauchy–Riemann operator with diagonal boundary conditions `⊕ e^(ikᵢθ/2)ℝ` has [index `n + Σ kᵢ`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UnitDisc/RotatingLine/ZeroOrder.html#TauCeti.index_rotatingLinePiRealCauchyRiemannL). This is a theorem about the disc, not yet about general surfaces.

### Notable definitions and infrastructure

- [Local trajectory charts](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Morse/Fredholm.html#IsIntegralCurve.exists_openPartialHomeomorph_setOf_isIntegralCurve_neg_gradient) parametrize the gradient trajectories near a transverse one by `ℝ^(ind p − ind q)`.
- [Linear gluing on the strip](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Strip/Glued/Kernel.html#TauCeti.StripSobolev.exists_forall_ge_forall_gluingKerMap_bijective) identifies the stabilized kernels of a long glued operator with those of its pieces. With the [analytic determinant line bundle](https://taucetiproject.org/docs/TauCeti/Analysis/Fredholm/DeterminantLine/Analytic.html#TauCeti.FredholmDetLine.contMDiffVectorBundle), it supplies the linear side of gluing and coherent orientations. There are no nonlinear neck estimates yet.
- [Value-filtered chain data](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ValueFilteredChainData.html#TauCeti.ValueFilteredChainData) filter a complex by the critical value of its generators and come with [short exact sublevel–band sequences](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ValueFilteredChainData.html#TauCeti.ValueFilteredChainData.bandSequence_shortExact). They are the input for the filtration spectral sequences of M.8.

### Roadmap coverage

All eight layers are partial and none is done. Layer 1 (Lane M) has these pieces:

- the mod-two complex, the signed boundary, trajectory charts and Euclidean genericity;
- products and duality: duality with local coefficients, and an integral cup product that reduces mod two to the mod-two one and is natural under continuation once a continuation homotopy is supplied;
- Bott complexes with orientation independence and algebraic continuation;
- the first step of the Witten comparison, the integration map's cochain identity.

Layer 1 still lacks the integral differential, corner orientations, geometric continuation, Künneth and the geometric and Witten comparisons. Layer 2 (F0) has Sard–Smale, determinant bundles and local parametric transversality, but not manifold trajectory charts or the relative Morse–Smale residual theorem. Layer 3 (F1) has disc Riemann–Roch, the Robbin–Salamon pair index, linear strip gluing and boundary regularity. It lacks the general identity `ind = −SF` and the surface index. Layer 4 (F2) has local regularity, the removal of branch points and marked-disc stability, but no curve compactness, transversality or gluing. Layers 5–7 keep their combinatorial and algebraic foundations, but none has a holomorphic Floer complex. These foundations now include the dependence of integral `HF̂(S¹ × S²)` on the orientation system. Layer 8 has only the hypercube transfer from R2b. Some module context was truncated, so this assessment is selective.

## The frontier

- **The strip index theorem** — prove `ind(∂ₛ − A) = −SF(A)` for general symmetric paths on the common Sobolev domain. So far it is proved only for finite-dimensional crossing blocks, shifts and weighted chords.
- **Integral Morse differential** — prove that the boundary points of compactified index-two components carry opposite signs, and compute the `ℝP²` differential `d₂ = ±2`. Local-coefficient duality also depends on this.
- **Geometric Morse continuation** — derive the continuation chain map and its homotopies from counts of continuation trajectories. Cup-product naturality is proved only when such a homotopy is supplied.
- **Relative Morse–Smale genericity on manifolds** — prove that the `C^k` metrics making a fixed Morse function Morse–Smale are residual (F0.4). The `C^∞` corollary is also open.
- **Surface Riemann–Roch and weighted ends** — pass from diagonal disc boundary conditions to general bundle pairs on surfaces with strip-like ends.

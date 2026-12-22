<!--tauceti-status:v1 {"roadmap":"MatroidHodgeTheory","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"only the chain-indicator basis lemma exists; fans Σ_(M,P), ample/nef cones, stars, PD-algebra signatures and tensor/star HL-HR remain","state":"partial"},{"id":"Layer 2","remaining":"the flip HR lemma and hard_lefschetz/hodge_riemann; blocked on Layer 1 and the MatroidZetaFunctions §2.2 Chow ring","state":"untouched"},{"id":"Layer 3","remaining":"normalized degree, μ_k = deg(α^(r−k)β^k), nef inequalities, charPoly and indepCount log-concavity","state":"untouched"}],"readme_sha":"9cc8b032077f9d2c19bef5405f4d153369d9a0f5c331f543df918298d8ad5e07","roadmap":"MatroidHodgeTheory","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: MatroidHodgeTheory

This file documents the status of the MatroidHodgeTheory roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has barely begun. Its only landed piece is a basis lemma for chain indicators, which is the linear-algebra core of the unimodularity claim in §1.1. No matroid fan, Poincaré-duality signature theory, Hodge theorem or intersection-number result exists yet. Layers 2 and 3 are untouched.

### Notable definitions and infrastructure

- **Chain-indicator bases modulo constants**: take a chain of subsets strictly between I and E, and choose one pivot in each successive difference. The chain indicators, together with the coordinate vectors at the remaining elements, form a basis of functions on E modulo constants ([`IsChain.exists_basis_quotient_indicator`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Basis/ChainIndicator.html#IsChain.exists_basis_quotient_indicator)). The proof computes the determinant of the pivot substitution ([`Function.Embedding.det_extend_indicator`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Basis/ChainIndicator.html#Function.Embedding.det_extend_indicator)). This is the statement §1.1 needs to prove that the flag cones are regular, but so far it is stated only for subsets, not flats of a matroid.
- **Supplier inputs already in the tree**: the matroid [Tutte polynomial](https://taucetiproject.org/docs/TauCeti/Combinatorics/Matroid/TuttePolynomial.html#Matroid.tuttePolynomial), [Lovász's theorem](https://taucetiproject.org/docs/TauCeti/Combinatorics/Optimization/BasePolytope.html#TauCeti.convexOn_lovaszExtension_iff) on submodularity and convexity, and the [binomial Lindström–Gessel–Viennot determinant](https://taucetiproject.org/docs/TauCeti/Combinatorics/NonintersectingPaths/Binomial.html#TauCeti.det_choose_eq_disjointWeight). They are owned by other roadmaps, and they will feed the ample-class adapter of §1.1 and the Hankel sign computation of §1.3.

### Roadmap coverage

Layer 1 is partial only in a thin sense. The chain-indicator basis lemma covers the abstract linear algebra behind the unimodularity in §1.1, and nothing more. Nothing else has landed:

- §1.1: the fans Σ_(M,P), Courant functions, the ample and nef cones, star decompositions and simplification.
- §1.2: primitive decompositions and signatures in a Poincaré-duality algebra.
- §1.3: tensor-product HL/HR, the Hankel sign, star Chow rings and the local-to-global argument.

Layer 2 (the flip argument and the Hodge theorem) and Layer 3 (normalized degree, the characteristic-coefficient identity, nef inequalities, log-concavity and independent-set counts) are untouched. A search of the tree index finds no `hard_lefschetz`, `hodge_riemann`, `NormalizedDegree`, `indepCount` or matroid `charPoly`. It also finds no matroid Chow ring, which is the MatroidZetaFunctions §2.2 interface the whole roadmap consumes.

## The frontier

- **Chain bases for flats and the regular flag fans (§1.1)**: specialize the chain-indicator basis to chains of proper flats together with 1_E, add the element-ray cones, and build Σ_(M,P) as a finite regular fan whose reduced subfan is pure of dimension r. The generic fan carrier must come from AnalyticToricGeometry Layer 0.
- **Signatures in Poincaré-duality algebras (§1.2)**: this needs only finite-dimensional linear algebra and real signature theory, so it can start now, independently of the matroid side. Targets: HR implies HL, the Lefschetz decomposition, the signature formula, and constancy of inertia along continuous families.
- **The binomial Hankel sign (§1.3)**: the LGV identity is available, so the positive determinant of C(N, a−q+i−j) on the specified grid, together with the row-reversal sign, is within reach.
- **The matroid Chow ring interface**: the quotient A*(M), its order-filter rings, and the pullback/Gysin maps and Poincaré duality are owned by MatroidZetaFunctions §2.2. They are not in the tree index, and they block the normalized degree of §3.1 and everything from §1.3 onward.
- **The Whitney characteristic polynomial (supplier)**: §3.1 and §3.3 consume it from TuttePolynomialAndArrangements §2.1. No matroid characteristic polynomial was found in the tree index; only the Tutte polynomial is present.

<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartVII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 5","remaining":"fibre and total counts of maximal isotropics, the intersection law and Poonen-Rains limit, alternating and p-adic models, all conjectures and twist theorems","state":"partial"}],"readme_sha":"67487b377b34ecb9562f23b76549941a6984ffd465ad6b3046f1c437deb6e154","roadmap":"ArithmeticStatisticsPartVII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: ArithmeticStatisticsPartVII

This file documents the status of the ArithmeticStatisticsPartVII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has a single layer, Layer 5, and it is partial. Of §5.4 (finite quadratic intersection laws), the first two targets have landed: maximal isotropic subspaces with their dimension and isometry theory, and the isotropic reduction map. No counting result has landed yet. As far as the supplied material shows, nothing has begun on the Cohen–Lenstra and Cohen–Martinet statements, the Poonen–Rains law, alternating matrices, the p-adic and locally compact models, or Kane's twist theorem.

### Named results

- **Maximal isotropics have half the dimension.** In a weakly metabolic space of dimension 2n, every maximal isotropic subspace has dimension n ([`QuadraticMap.IsWeaklyMetabolic.finrank_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic.html#QuadraticMap.IsWeaklyMetabolic.finrank_eq)). Conversely, a totally isotropic n-dimensional subspace of a 2n-dimensional space with trivial radical is maximal ([`QuadraticMap.IsTotallyIsotropic.isMaxIsotropic_of_finrank_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic.html#QuadraticMap.IsTotallyIsotropic.isMaxIsotropic_of_finrank_eq)).
- **Classification of the hyperbolic plane.** Over an integral domain, the maximal isotropics of (K², xy) are exactly the two coordinate axes ([`TauCeti.maxIsotropicSubspaces_binaryQuadraticForm_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic.html#TauCeti.maxIsotropicSubspaces_binaryQuadraticForm_zero)), and a plane is weakly metabolic exactly when it is isometric to this one ([`QuadraticMap.isWeaklyMetabolic_iff_equivalent_binaryQuadraticForm_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic.html#QuadraticMap.isWeaklyMetabolic_iff_equivalent_binaryQuadraticForm_zero)). This is the base case of the planned fibre count.
- **Isotropic reduction is onto.** Reduction by a totally isotropic X maps the maximal isotropics of V onto those of X^⊥/X ([`QuadraticMap.isotropicReduction_surjective`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/IsotropicReduction.html#QuadraticMap.isotropicReduction_surjective)). It restricts to a bijection on the maximal isotropics that contain X.
- **Reduction preserves weak metabolicity.** Reducing by a finite-dimensional totally isotropic subspace keeps the space weakly metabolic ([`QuadraticMap.IsWeaklyMetabolic.orthogonalQuotientForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/IsotropicReduction.html#QuadraticMap.IsWeaklyMetabolic.orthogonalQuotientForm)). This is what makes induction on dimension possible.

### Notable definitions and infrastructure

- **Maximal isotropic and weakly metabolic** ([`QuadraticMap.IsMaxIsotropic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic.html#QuadraticMap.IsMaxIsotropic), [`QuadraticMap.IsWeaklyMetabolic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic.html#QuadraticMap.IsWeaklyMetabolic)). These are the parameter space of the Poonen–Rains model. Vanishing of the form itself is built into the definition, so the characteristic-two counterexamples behave correctly: x² + xy + y² over 𝔽₂ is not weakly metabolic, and the diagonal of the hyperbolic plane over 𝔽₂ is not maximal isotropic.
- **The orthogonal quotient form** ([`QuadraticMap.orthogonalQuotientForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Orthogonal/Quotient.html#QuadraticMap.orthogonalQuotientForm)). This is the quadratic form induced on X^⊥/X. Its polar form is nondegenerate exactly when X contains the polar kernel. Supporting results cover the symplectic normal space and its dimension.
- **The reduction bijection** ([`QuadraticMap.isotropicReductionEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/IsotropicReduction.html#QuadraticMap.isotropicReductionEquiv)). It matches the maximal isotropics containing X with those of the quotient, through an explicit lift. The fibre computation will use it to identify the distinguished member of each fibre.

### Roadmap coverage

Layer 5 is partial. In §5.4, the targets "maximal isotropic subspaces of a quadratic space" and "isotropic reduction map" are essentially done. One item from the reduction target's API is not established here: the compatibility π_{Y/X} ∘ π_X = π_Y of successive reductions. The rest of §5.4 is untouched: the fibre sizes, the count ∏(q^j + 1), the generating function and the closed form of the intersection law. So are §§5.1–5.3 and §§5.5–5.32, including Kane's theorem and every arithmetic conjecture.

## The frontier

- **Compatibility of successive reductions.** Prove that π_{Y/X} ∘ π_X = π_Y for isotropic X ≤ Y, together with the dimension drop it implies. This is the last open item of the isotropic reduction target, and the flag argument below needs it.
- **Fibres of the isotropic reduction map.** Each fibre of π_X has ∏_{i=1}^{dim X}(p^{n−i} + 1) elements. The one-step case uses the hyperbolic-plane classification and a count of hyperplanes avoiding a vector. The general case composes along a full flag, which depends on the compatibility above.
- **Number of maximal isotropic subspaces.** #I_V = ∏_{j=0}^{n−1}(q^j + 1) over any finite field. This follows from the fibre count once X is taken to be maximal.
- **Intersection-dimension generating function and closed law.** The sum of z^dim(Z∩W) over maximal isotropics Z is (z+1)(z+q)⋯(z+qⁿ⁻¹). The proof is induction through reduction by a line in W.
- **Poonen–Rains weights, moments and parity (§5.5).** The README asks for these to be built first, and they depend on none of the geometry above. Convergence of the finite law to them must wait for the closed form.

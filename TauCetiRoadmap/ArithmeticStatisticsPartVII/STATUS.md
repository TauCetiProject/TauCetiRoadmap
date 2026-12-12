<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartVII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 5","remaining":"intersection-dimension law and closed form, general fibres, Poonen-Rains law, alternating and p-adic models, all conjectures and twist theorems","state":"partial"}],"readme_sha":"91f7f6c06b932e91fc4a9c05c4dd91f9957801fbe4d6e562c68ac4a92ea1af69","roadmap":"ArithmeticStatisticsPartVII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: ArithmeticStatisticsPartVII

This file documents the status of the ArithmeticStatisticsPartVII roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has a single layer, Layer 5, and it is partial. In §5.4 (finite quadratic intersection laws), the geometry of maximal isotropic subspaces, isotropic reduction and the total count ∏(q^j + 1) are done. The fibre count is done only for reduction by a line, and the intersection-dimension law has not begun. As far as the supplied material shows, nothing has begun on the Cohen–Lenstra and Cohen–Martinet statements, the Poonen–Rains law, alternating matrices, the p-adic and locally compact models, or Kane's twist theorem.

### Named results

- **The number of maximal isotropic subspaces.** A weakly metabolic quadratic space of dimension 2n over a field with q elements has exactly ∏_{j<n}(q^j + 1) maximal isotropic subspaces, in every characteristic ([`QuadraticMap.IsWeaklyMetabolic.ncard_maxIsotropicSubspaces`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Card.html#QuadraticMap.IsWeaklyMetabolic.ncard_maxIsotropicSubspaces)). This is the normalising constant of the Poonen–Rains finite model.
- **Fibres of isotropic reduction by a line.** Reduction by an isotropic line sends exactly q^{n−1} + 1 maximal isotropics onto each maximal isotropic of X^⊥/X ([`QuadraticMap.IsWeaklyMetabolic.natCard_isotropicReduction_fiber_of_finrank_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Card.html#QuadraticMap.IsWeaklyMetabolic.natCard_isotropicReduction_fiber_of_finrank_eq_one)). Equal fibres make the reduced subspace uniform, which is the inductive step of the intersection law.
- **Isotropic reduction is onto.** Reduction by a totally isotropic X maps the maximal isotropics of V onto those of X^⊥/X ([`QuadraticMap.isotropicReduction_surjective`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/IsotropicReduction.html#QuadraticMap.isotropicReduction_surjective)), and the quotient stays weakly metabolic.
- **Classification of the hyperbolic plane.** A plane is weakly metabolic exactly when it is isometric to (K², xy) ([`QuadraticMap.isWeaklyMetabolic_iff_equivalent_binaryQuadraticForm_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic.html#QuadraticMap.isWeaklyMetabolic_iff_equivalent_binaryQuadraticForm_zero)), whose maximal isotropics are the two axes. It follows that an isotropic subspace one dimension short of maximal lies in [exactly two maximal isotropics](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic/Card.html#QuadraticMap.IsWeaklyMetabolic.natCard_le_maxIsotropic_eq_two).
- **Maximal isotropics have half the dimension.** In a weakly metabolic space of dimension 2n, every maximal isotropic has dimension n ([`QuadraticMap.IsWeaklyMetabolic.finrank_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic.html#QuadraticMap.IsWeaklyMetabolic.finrank_eq)).

### Notable definitions and infrastructure

- **Maximal isotropic and weakly metabolic** ([`QuadraticMap.IsMaxIsotropic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic.html#QuadraticMap.IsMaxIsotropic), [`QuadraticMap.IsWeaklyMetabolic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/MaxIsotropic.html#QuadraticMap.IsWeaklyMetabolic)). These form the parameter space of the Poonen–Rains model. The definition requires the form itself to vanish, so the characteristic-two counterexamples in the README behave correctly.
- **The orthogonal quotient form** ([`QuadraticMap.orthogonalQuotientForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Orthogonal/Quotient.html#QuadraticMap.orthogonalQuotientForm)). This is the form induced on X^⊥/X, and the reduction by a totally isotropic X [lowers the dimension by 2 dim X](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/IsotropicReduction.html#QuadraticMap.IsWeaklyMetabolic.finrank_symplecticNormal_add_two_mul_finrank). Induction on dimension runs through it.
- **Counting complements** ([`Submodule.natCard_isCompl`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/CardFinrank.html#Submodule.natCard_isCompl)). Over a field with q elements, a k-dimensional subspace of an m-dimensional space has q^{k(m−k)} complements. This supplies the hyperplane count in the fibre argument, and it is general enough to be reused for the larger fibres.

### Roadmap coverage

Layer 5 is partial. Within §5.4, three targets are done: maximal isotropic subspaces, the number of maximal isotropic subspaces, and the isotropic reduction map. The reduction map lacks one API item, the compatibility π_{Y/X} ∘ π_X = π_Y of successive reductions, which is not established here. The fibre target is done for dim X = 1 but not for general X. The intersection-dimension generating function and its closed form are untouched. So are §§5.1–5.3 and §§5.5–5.32, including the Poonen–Rains law, the alternating and p-adic models, every arithmetic conjecture and Kane's theorem.

## The frontier

- **Intersection-dimension generating function.** Prove that the sum of z^dim(Z∩W) over maximal isotropics Z is (z+1)(z+q)⋯(z+qⁿ⁻¹). The README's induction reduces by a line in W, so it needs only the line fibre count and the total count, and both are now in place. The argument also uses that the canonical lift is the only member of each fibre containing the line, so that containing it is an independent Bernoulli event. The supplied material does not show whether this is already stated separately.
- **Closed form of the intersection law.** Extract the coefficient of z^d with the Cauchy q-binomial theorem from ArithmeticStatisticsPartIV. This depends only on the generating function.
- **Poonen–Rains weights, moments and parity (§5.5).** The README asks for these to be built early, and they depend on none of the geometry. Convergence of the finite law to them has to wait for the closed form.
- **Fibres over higher-dimensional X.** Extend the line case to ∏_{i=1}^{dim X}(q^{n−i} + 1) by composing along a flag. This needs the compatibility of successive reductions, which is still missing. The total count no longer depends on it.

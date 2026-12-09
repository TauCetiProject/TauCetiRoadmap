<!--tauceti-status:v1 {"roadmap":"QuadraticFormInvariantsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"decomposition with radical part and hyperbolic iff Witt index m (0.3); bilinear Witt ring, quadratic Witt module and filtration (0.4-0.6)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"bcb35735a317b44efc61d0b41d27c290afa891c26832133467b4c1ffeae13c20","roadmap":"QuadraticFormInvariantsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: QuadraticFormInvariantsPartII

This file documents the status of the QuadraticFormInvariantsPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first three sections of Layer 0 are essentially done: binary blocks, coordinate scalar extension, and Witt cancellation and decomposition, all in every characteristic. The section on Witt decomposition still lacks the forms with nonzero radical. The bilinear Witt ring, the quadratic Witt module and its filtration have not begun, and neither has any of Layers 1–7, which run from Pfister forms through the Hauptsatz and cohomological invariants to the dimension theorem.

### Named results

- **Witt cancellation** — over any field, including characteristic two, a finite-dimensional summand whose polar form is nondegenerate cancels from an orthogonal sum of arbitrary quadratic forms (EKM, Theorem 8.4); [`TauCeti.equivalent_of_equivalent_prod_of_nondegenerate_polarBilin`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/Nonsingular.html#TauCeti.equivalent_of_equivalent_prod_of_nondegenerate_polarBilin).
- **The Witt decomposition** — a finite-dimensional form with trivial radical is a sum of hyperbolic planes and an anisotropic form, and the number of planes and the anisotropic part are unique up to isometry (EKM, Theorem 8.5); [existence](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/Nonsingular.html#QuadraticForm.exists_equivalent_pi_binaryQuadraticForm_zero_prod), [uniqueness](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/Nonsingular.html#TauCeti.eq_and_equivalent_of_equivalent_pi_binaryQuadraticForm_zero_prod).
- **Splitting off a hyperbolic plane** — a form with trivial radical and a nonzero isotropic vector is a hyperbolic plane plus a complement, and the complement of a hyperbolic pair is unique up to isometry (EKM, Proposition 7.13); [`QuadraticForm.exists_equivalent_binaryQuadraticForm_zero_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Witt/Nonsingular.html#QuadraticForm.exists_equivalent_binaryQuadraticForm_zero_prod).
- **The Artin–Schreier isotropy criterion** — in characteristic two, the binary block `[1, a]` is isotropic exactly when `a` has the form `x² + x`; [`TauCeti.not_anisotropic_binaryQuadraticForm_one_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/CharTwo.html#TauCeti.not_anisotropic_binaryQuadraticForm_one_iff).
- **`Q ⊥ Q` is hyperbolic in characteristic two** — for a nonsingular finite-dimensional form, the diagonal is a Lagrangian. This is the identity `[q] = −[q]` that the characteristic-two Witt group will need; [`QuadraticMap.equivalent_prod_self_pi_binaryQuadraticForm_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/CharTwo.html#QuadraticMap.equivalent_prod_self_pi_binaryQuadraticForm_zero).

### Notable definitions and infrastructure

- **Coordinate scalar extension** — [`QuadraticForm.extendScalars`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/ExtendScalars.html#QuadraticForm.extendScalars) extends a form on `ι → K` to any commutative `K`-algebra through its coordinate polynomial, keeping the mixed terms in characteristic two. It respects isometries, orthogonal sums and towers, preserves isotropy and nonsingularity, and agrees with Mathlib's base change when `2` is invertible. This is the restriction map the Witt module, the Pfister theory and Layer 7 will use.
- **Basis-independent extension** — [`QuadraticForm.extendScalarsOfBasis`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/ExtendScalars.html#QuadraticForm.extendScalarsOfBasis) carries the extension to `L ⊗ V` for any finite-dimensional `V`, sending `c ⊗ v` to `c² Q(v)`, and does not depend on the basis.
- **Binary normal forms** — a nonsingular plane representing `a ≠ 0` is isometric to some `[a, b]`, and a nonsingular plane is isotropic exactly when it is the hyperbolic plane `[0, 0]`, itself isometric to Mathlib's `dualProd`; [`QuadraticMap.exists_equivalent_binaryQuadraticForm_of_represents`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Binary.html#QuadraticMap.exists_equivalent_binaryQuadraticForm_of_represents).

### Roadmap coverage

Layer 0 is partial. In §0.1 the Gram determinant `4ab − 1`, the nonsingularity criterion, the hyperbolic-plane comparison, the normal form, the rescaling `[a, b] ≅ a[1, ab]` and the even-dimensional comparison with `QuadraticMap.Nondegenerate` are all in place, so §0.1 is done. §0.2 is done. §0.3 has splitting, cancellation, and the decomposition for forms with trivial radical. It lacks the decomposition with a radical part, the Witt extension theorem, and "hyperbolic iff Witt index `m`". §§0.4–0.6, the bilinear Witt ring, the quadratic Witt module and the quadratic filtration, are untouched. Layers 1 through 7 are untouched.

## The frontier

- **Finishing Witt decomposition (§0.3)** — prove that a nonsingular form of dimension `2m` is hyperbolic exactly when its Witt index is `m`. Extend the decomposition to `φ|rad ⊥ φ_an ⊥ mℍ` with an anisotropic part that may be singular, such as `⟨1⟩` over `𝔽₂`.
- **The bilinear Witt ring in characteristic two (§0.4)** — the ring structure on `ExactW0`, the fundamental ideal and its generation by bilinear Pfister forms. It needs the additive group from `GeometryOfNumbersAndQuadraticArithmetic` §6.4.
- **The quadratic Witt module (§0.5)** — the product `β ⊗ q`, the `W_b(F)`-module structure, detection by class and dimension, and restriction along field extensions via §0.2. The carrier and the fact that strictly metabolic forms are hyperbolic are imported from `HermitianKTheoryOfPoincareCategories` §§3.4–3.5.
- **Quadratic Pfister forms (§1.1)** — the definition, evaluation, nonsingularity exactly when `1 − 4a₀ ≠ 0`, and compatibility with scalar extension need only §§0.1–0.2 and could start now. The Witt-class and generation statements wait on §§0.5–0.6.
- **Isotropy loci (§7.2)** — the Layer 0 input it needs, scalar extension, is now available. It still waits on the embedding loci of §7.1 and their suppliers from other roadmaps.

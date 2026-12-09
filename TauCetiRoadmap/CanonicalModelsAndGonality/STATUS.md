<!--tauceti-status:v1 {"roadmap":"CanonicalModelsAndGonality","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.7 geometric gonality, 1.8 finite-field point-count bound, and the hyperelliptic converse of 1.9","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"448d63eb13b7798ba35c73ecfb20bde8908e9b229aa5fa96e006ea6f4de5c4a9","roadmap":"CanonicalModelsAndGonality","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: CanonicalModelsAndGonality

This file documents the status of the CanonicalModelsAndGonality roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, gonality over the ground field, is mostly done. Its definition, pencil description, elementary bounds, low-genus formulas, hyperelliptic characterisation, finite-map functoriality and constant-field formula are all proved. The geometric gonality over `k̄`, the finite-field point-count bound and part of the Weierstrass-place statement remain. Nothing has landed for Layers 2 to 9 (models, the canonical map, plane models, Brill–Noether, quotients, low-degree points, Abramovich, schemes).

### Named results

- **The pencil description of gonality** — over an exact constant field, the gonality is the least degree of a divisor whose Riemann–Roch space has dimension at least two, and a divisor of that degree is [base-point-free](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Basic.html#TauCeti.Divisor.dim_sub_ofPoint_lt_of_degree_eq_gonality) ([`gonality_eq_sInf_degree`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Basic.html#TauCeti.gonality_eq_sInf_degree)).
- **Hyperelliptic means gonality two** — over a perfect field and in genus at least two, Tau Ceti's hyperelliptic predicate is equivalent to gonality two ([`gonality_eq_two_iff_isHyperellipticFunctionField`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Basic.html#TauCeti.gonality_eq_two_iff_isHyperellipticFunctionField)).
- **The genus-one gonality formula** — a genus-one field with exact constants has gonality `max 2 (index)`, so an elliptic curve has gonality two. The matching genus-zero formula says the gonality equals the index, which gives two for the pointless conic ([`gonality_of_genus_eq_one`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Index.html#TauCeti.gonality_of_genus_eq_one), [`gonality_of_genus_eq_zero`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Index.html#TauCeti.gonality_of_genus_eq_zero)).
- **Poonen's monotonicity under finite maps** — gonality does not drop along a finite extension `F' / F`, and it grows by at most the factor `[F' : F]` ([`gonality_le_gonality_of_finiteDimensional`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Extension.html#TauCeti.gonality_le_gonality_of_finiteDimensional), [`gonality_le_finrank_mul_gonality`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Extension.html#TauCeti.gonality_le_finrank_mul_gonality)).
- **Gonality of a disconnected curve** — `gon_k F = [K : k] · gon_K F` for the constant field `K`, the convention behind the LMFDB's gonality of a geometric component ([`gonality_eq_finrank_mul_gonality_algebraicClosure`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/ConstantField.html#TauCeti.gonality_eq_finrank_mul_gonality_algebraicClosure)).

### Notable definitions and infrastructure

- **Gonality** ([`gonality`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Gonality/Basic.html#TauCeti.gonality)) is defined field-theoretically, never through maps to `ℙ¹`, and it is invariant under `k`-isomorphism. Through the pencil description it links divisor theory to rational subfields.
- **The index** ([`index`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Divisor/Index.html#TauCeti.index)) is the least positive degree of a divisor. It generates the divisor degrees and divides both the gonality and `2g − 2`, which separates arithmetic from geometric gonality in low genus.
- **Characteristic polynomials and Riemann–Roch spaces** ([`coeff_charpoly_mem_riemannRochSpace_norm`](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Divisor/Charpoly.html#TauCeti.Divisor.coeff_charpoly_mem_riemannRochSpace_norm)): for `z ∈ L(D)`, the coefficients of the characteristic polynomial of `z` over a subfield lie in `L(N(D))`. This is the engine of the monotonicity theorem and is usable for other descent-of-pencil arguments.

### Roadmap coverage

The status of Layer 1 by section:

- **Done:** 1.1 (attainment, positivity, isomorphism invariance), 1.2, 1.3, 1.4, 1.5, 1.6 (both inequalities) and 1.10.
- **Partial:** 1.9 has only the bound by a pole number, `gonality ≤ n · deg P`.
- **Not begun:** 1.7, geometric gonality and its independence of the choice of `k̄`, and 1.8, the finite-field point-count bound.

Layers 2 to 9 are all untouched.

## The frontier

- **The finite-field point-count bound (1.8)** — prove `#X(𝔽_q) ≤ [F : k(x)] · (q + 1)` from the `q + 1` rational places of `k(x)` and the fundamental equality. This gives `card_degree_eq_one_le`. The geometric form `card_degree_eq_one_le_geometric_gonality` needs a Frobenius argument over a finite constant extension and waits on 1.7.
- **Geometric gonality (1.7)** — prove `gonality_le_gonality_of_constantCompositum_eq_top` and the independence `gonality_eq_of_isAlgClosed`. The algebraic case rests on linear disjointness of constant extensions (AlgebraicCurves Layer 8). The transcendental case needs symmetric powers and semicontinuity from JacobianChallenge Layer C, and geometric integrality from AlgebraicCurves Layer 12.
- **Weierstrass places (1.9)** — prove that, over a perfect field in genus at least two, `2` is a pole number at a rational place exactly when the field is hyperelliptic with that place ramified.
- **Model data (Layer 2)** — define `Model`, its divisor, degree, homogeneous ideal and Hilbert function, and prove the existence of `p_a` (2.3). Layers 3, 4 and 9 build on this.
- **Base points and very ampleness (2.4–2.5)** — prove the `2g` and `2g + 1` theorems. These are the prerequisites for the canonical model and Noether's theorem in Layer 3.

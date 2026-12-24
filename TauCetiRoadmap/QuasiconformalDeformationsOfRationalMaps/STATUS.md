<!--tauceti-status:v1 {"roadmap":"QuasiconformalDeformationsOfRationalMaps","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Möbius naturality of T_f (§1.1); the coboundary δ_f (§1.2); vanishing of trivial deformations on the Julia set (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"b9cb79226940a1ef28a981c9cd56de2ea241371d5f0c143c5038ee52c93a0be1","roadmap":"QuasiconformalDeformationsOfRationalMaps","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: QuasiconformalDeformationsOfRationalMaps

This file documents the status of the QuasiconformalDeformationsOfRationalMaps roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first section of Layer 1 has been built: the space `T_f` of holomorphic vector fields along a rational map, with its dimension, its description as first-order variations, and the link to families of rational maps. Möbius invariance of `T_f`, the coboundary, vanishing on the Julia set, and Layers 2 to 5 (invariant coefficients, the dimension bound, quasiconformal deformations, straightening, Sullivan's theorem and the structure of the Fatou set) have not begun.

### Named results

- **The dimension of `T_f`.** The space of holomorphic vector fields along a rational map of degree `d` has dimension `2d + 1`, matching the number of parameters of such a map ([`finrank_vectorFieldsAlong`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/VectorFieldsAlong/Basic.html#RatFunc.finrank_vectorFieldsAlong)).
- **First-order variations of a rational map.** For `f = P/Q` in lowest terms, the elements of `T_f` are exactly the fractions `(aQ − Pb)/Q²` with `deg a, deg b ≤ d` ([`mem_vectorFieldsAlong_div_iff_exists_mul_sub_mul`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/VectorFieldsAlong/Basic.html#RatFunc.mem_vectorFieldsAlong_div_iff_exists_mul_sub_mul)).
- **Families of rational maps.** The parameter derivative of a family `P_t/Q_t` of degree at most `d`, with differentiable coefficients and `P_t, Q_t` coprime at the base point, lies in `T_f` ([`exists_mem_vectorFieldsAlong_forall_hasDerivAt`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/VectorFieldsAlong/Analytic.html#RatFunc.exists_mem_vectorFieldsAlong_forall_hasDerivAt)). Conversely, every element of `T_f` is the derivative of the family `(P + ta)/(Q + tb)` ([`exists_forall_hasDerivAt_of_mem_vectorFieldsAlong`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/VectorFieldsAlong/Analytic.html#RatFunc.exists_forall_hasDerivAt_of_mem_vectorFieldsAlong)).
- **Characterization of holomorphic vector fields along `f`.** Gives a criterion for a function to be the restriction of an element of `T_f`, as in §1.1 ([`exists_mem_vectorFieldsAlong_eq_eval_iff`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/VectorFieldsAlong/Analytic.html#RatFunc.exists_mem_vectorFieldsAlong_eq_eval_iff)).

### Notable definitions and infrastructure

- **The space `T_f`** ([`vectorFieldsAlong`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/VectorFieldsAlong/Basic.html#RatFunc.vectorFieldsAlong)) is defined as the fractions `N/Q²` with `deg N ≤ 2d`, and it is [independent of the coprime pair](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/VectorFieldsAlong/Basic.html#RatFunc.mem_vectorFieldsAlong_div_iff). It is the target of the deformation map `D_f` and of the dimension count `dim V × 𝔰 > dim T_f` that drives the dimension bound.
- **Bézout's identity with degree bounds** ([`exists_mul_sub_mul_eq_of_isCoprime`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/FieldDivision.html#Polynomial.exists_mul_sub_mul_eq_of_isCoprime)) says that for coprime `p, q` of degree at most `d`, every polynomial of degree at most `2d` is `aq − pb` with `deg a, deg b ≤ d`. Together with [parameter derivatives of polynomial families](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Deriv/Polynomial.html#Polynomial.hasDerivAt_eval_of_hasDerivAt_coeff), it is what makes the description of `T_f` by families work.

### Roadmap coverage

Layer 1 is partial. In §1.1, the dimension, the independence of the coprime pair, the characterization and both directions of the families statement are in place; only the Möbius changes of coordinates `T_f → T_g` remain. A search of the tree finds nothing for §1.2 (the coboundary `δ_f`, its cocycle rule and conjugation formula) or §1.3 (vanishing of trivial deformations on the Julia set, and injectivity of `δ_f` on `𝔰`). The tree also holds no Julia or Fatou set for rational maps under the supplier names `juliaSet` and `fatouSet`, which §1.3 needs. Layers 2, 3, 4 and 5 are untouched: the tree has no invariant-coefficient space `M(f)`, grand-orbit spreading, deformation map, polynomial-like maps, hybrid equivalence or Fatou-component statements in this roadmap's homes.

## The frontier

- **Möbius naturality of `T_f`.** This is the last item of §1.1: for Möbius maps `A` and `B`, the isomorphism `T_f → T_g` with `g = B ∘ f ∘ A⁻¹`. It is purely algebraic and needs nothing new.
- **The coboundary `δ_f`** (§1.2). This means the definition `v ∘ f − f′ v`, the cocycle rule along compositions, and `δ_f a ∈ T_f` for `a ∈ 𝔰`. Now that `T_f` exists, the last of these is a direct computation, and the conjugation formula and continuity at poles follow.
- **Trivial deformations vanish on the Julia set** (§1.3). This needs the Julia set of a rational map, together with density of repelling periodic points and perfectness from ArithmeticDynamics. None of these appear in the tree under the names the roadmap expects, so this item waits on that supplier.
- **Invariant coefficients and the dimension bound** (Layer 2). This needs the pullback of Beltrami coefficients and the solution operator `v_μ` of `∂̄v = μ` from PlanarQuasiconformalMaps, as well as §§1.2 and 1.3.
- **The disc lemma of §5.1.** It needs only weak `∂̄`-derivatives, Green's formula on a disc and the maximum principle, so it could be done in parallel with Layer 1. Nothing for it is in the tree yet.

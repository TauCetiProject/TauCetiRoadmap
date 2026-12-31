<!--tauceti-status:v1 {"roadmap":"QuasiconformalDeformationsOfRationalMaps","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Möbius naturality and continuity of δ_f (§1.2); vanishing on J(f) and injectivity of δ_f on 𝔰 (§1.3), waiting on a Julia set for rational maps","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§§5.2–5.5: the wandering-component contradiction, Sullivan's theorem, Herman rings and the structure theorem","state":"partial"}],"readme_sha":"f3b0a05a0200fb9aaedc9d6d8d5d7ac7570838336cb2dcdec57040f01dfc34bc","roadmap":"QuasiconformalDeformationsOfRationalMaps","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: QuasiconformalDeformationsOfRationalMaps

This file documents the status of the QuasiconformalDeformationsOfRationalMaps roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly done. The space `T_f` (§1.1) is complete with its Möbius naturality. The coboundary of §1.2 has its cocycle rule, holomorphic fields and conjugation formula. The core periodic-point step of §1.3 is in place, but its Julia-set conclusion is not. Layer 5 has its disc lemma (§5.1). Layers 2, 3 and 4 have not begun.

### Named results

- **The dimension of `T_f`.** The holomorphic vector fields along a rational map of degree `d` form a space of dimension `2d + 1`, the number of parameters of such a map ([`finrank_vectorFieldsAlong`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/VectorFieldsAlong/Basic.html#RatFunc.finrank_vectorFieldsAlong)). They are exactly the parameter derivatives of families `P_t/Q_t` ([`exists_mem_vectorFieldsAlong_forall_hasDerivAt`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/VectorFieldsAlong/Analytic.html#RatFunc.exists_mem_vectorFieldsAlong_forall_hasDerivAt), [`exists_forall_hasDerivAt_of_mem_vectorFieldsAlong`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/VectorFieldsAlong/Analytic.html#RatFunc.exists_forall_hasDerivAt_of_mem_vectorFieldsAlong)).
- **Möbius changes of coordinates.** Linear fractional transformations on the source and the target give a linear isomorphism `T_f ≃ T_{B ∘ f ∘ A}` ([`vectorFieldsAlongMobiusEquiv`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/VectorFieldsAlong/Mobius.html#RatFunc.vectorFieldsAlongMobiusEquiv)).
- **The coboundary is the variation of conjugates.** If maps `g_t` are conjugated to `f` by `φ_t = id + t v + o(t)`, then `∂_t g_t` at `t = 0` is `δ_f v` ([`hasDerivAt_coboundary_of_semiconj`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/Coboundary.html#TauCeti.hasDerivAt_coboundary_of_semiconj)). For a holomorphic field `a` on the sphere, `δ_f a` lies in `T_f` ([`exists_mem_vectorFieldsAlong_coboundary_eq`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/Coboundary.html#RatFunc.exists_mem_vectorFieldsAlong_coboundary_eq)).
- **Invariant fields vanish at non-parabolic periodic points.** A field with `δ_f v = 0` along a cycle whose multiplier is not 1 vanishes on the cycle ([`apply_eq_zero_of_isPeriodicPt_of_coboundary_eq_zero`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/Coboundary.html#TauCeti.apply_eq_zero_of_isPeriodicPt_of_coboundary_eq_zero)). This is the step of §1.3 that repelling cycles feed into.
- **Recognition of triviality on a disc.** Suppose a combination `∑ c_k ν_k` of the disc coefficients of §5.1 is `∂̄v` on a bounded open `U`, for some continuous `v` vanishing on `∂U`. Then every `c_k` is zero ([`eq_zero_of_hasWeakConjWirtingerDerivOn`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/FatouComponent/DiscCoefficient.html#TauCeti.eq_zero_of_hasWeakConjWirtingerDerivOn)). This is the analytic heart of Sullivan's theorem.

### Notable definitions and infrastructure

- **The space `T_f`** ([`vectorFieldsAlong`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/VectorFieldsAlong/Basic.html#RatFunc.vectorFieldsAlong)) consists of the fractions `N/Q²` with `deg N ≤ 2d`, and it does not depend on the coprime pair. It is the target of the deformation map `D_f` and of the dimension count behind the bound `2d − 2`.
- **The coboundary** ([`coboundary`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/Coboundary.html#TauCeti.coboundary)) is `v ∘ f − f′ · v` for an arbitrary map, with the [cocycle rule](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/Deformation/Coboundary.html#TauCeti.coboundary_comp) along compositions. The deformation map `D_f(μ) = δ_f(v_μ)` of Layer 2 is built from it.
- **The explicit solutions `u_k`** ([`conjPowSolution`](https://taucetiproject.org/docs/TauCeti/Dynamics/RationalMap/FatouComponent/DiscCoefficient.html#TauCeti.conjPowSolution)) of `∂̄u = ν_k` are continuous, holomorphic off the disc and zero at infinity. The general gluing of weak `∂̄`-derivatives across a circle ([`hasWeakConjWirtingerDerivOn_piecewise_closedBall`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Wirtinger/Weak/ClosedBall.html#TauCeti.hasWeakConjWirtingerDerivOn_piecewise_closedBall)) is what makes them work.

### Roadmap coverage

**Layer 1 is partial.**

- §1.1 is done.
- In §1.2, the definition, the cocycle rule and its iterate form, `δ_f(𝔰) ⊆ T_f` and the conjugation formula are in place. A search of the tree finds neither the Möbius naturality of `δ_f` nor the continuity of `δ_f v` at poles and at `∞` for fields continuous on the sphere.
- In §1.3, only the periodic-point step is in place. The tree has no `juliaSet` (or any Julia set of a rational map), no `apply_eq_zero_of_mem_juliaSet` and no `eq_zero_of_coboundary_eq_zero` (injectivity of `δ_f` on `𝔰`).

**Layer 5 is partial.** §5.1 is done, and §§5.2 onward (the wandering-component contradiction, Sullivan's theorem, Herman rings, the structure theorem) are not in the tree.

**Layers 2, 3 and 4 are untouched.** The tree has no invariant-coefficient space, pullback of Beltrami coefficients, spreading along grand orbits, deformation map, polynomial-like maps or hybrid equivalence.

## The frontier

- **The rest of §1.2.** This is Möbius naturality of `δ_f` under the isomorphism of §1.1, now that both exist, and continuity of `δ_f v` in the charts at poles and at `∞`. Both are direct computations.
- **Injectivity of `δ_f` on `𝔰`** (§1.3). It needs only that `J(f)` is infinite and that a nonzero quadratic has at most two zeros. So it waits on the same Julia set supplier as the next item, but on none of the density results.
- **Trivial deformations vanish on the Julia set** (§1.3). The periodic-point step is done. What remains is the Julia set of a rational map, the density of repelling cycles and perfectness, all from ArithmeticDynamics, and none of them is in the tree.
- **Invariant coefficients and spreading** (§§2.1–2.2). This needs the pullback `f^*μ` from PlanarQuasiconformalMaps, which is not in the tree under `pullbackCoefficient`.
- **The dimension bound and §5.2.** These need the solution operator `v_μ` of `∂̄v = μ` (`qcVectorField`, PlanarQuasiconformalMaps §5.1), which is absent. With it and Layer 2, §5.1 then gives the no-wandering contradiction directly.

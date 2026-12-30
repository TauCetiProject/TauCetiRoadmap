<!--tauceti-status:v1 {"roadmap":"KineticHypocoercivity","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the Lyapunov growth-bound lemma, entropy dissipation with the admissible weight, and the abstract hypocoercivity theorem","state":"untouched"},{"id":"Layer 3","remaining":"Villani's twisted-norm inequality with explicit weights, and the coercive form with norm equivalence","state":"untouched"},{"id":"Layer 4","remaining":"microscopic coercivity, Gibbs essential self-adjointness, the weighted elliptic estimate, and the Langevin growth bound","state":"untouched"},{"id":"Layer 5","remaining":"the friction-rate obstruction for the quadratic potential","state":"untouched"}],"readme_sha":"0a105a4800621cd50458740e3503243ffc0c409d14d135bb8852185a0a4dfe1e","roadmap":"KineticHypocoercivity","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: KineticHypocoercivity

This file documents the status of the KineticHypocoercivity roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the auxiliary operator and all of its bounds, is done. The Lyapunov lemma and abstract decay theorem (Layer 2), Villani's twisted-norm inequality (Layer 3), the Langevin verification (Layer 4) and the quadratic-potential obstruction (Layer 5) have not begun: the tree index holds none of their declarations.

### Named results

- **Existence and uniqueness of the auxiliary operator.** A closed operator between Hilbert spaces has exactly one auxiliary operator, defined variationally on the graph space, and it has norm at most `1/2` ([`IsClosed.existsUnique_isAuxiliaryOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/AuxiliaryOperator/Basic.html#LinearPMap.IsClosed.existsUnique_isAuxiliaryOperator), [`norm_le_half`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/AuxiliaryOperator/Basic.html#LinearPMap.IsAuxiliaryOperator.norm_le_half)).
- **The resolvent formula.** For densely defined `T`, the auxiliary operator agrees with `(I + T†T)⁻¹T†` on the domain of `T†` ([`mem_graph_adjointComp`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/AuxiliaryOperator/Basic.html#LinearPMap.IsAuxiliaryOperator.mem_graph_adjointComp)).
- **The Grothaus–Stilgenbauer criteria for the auxiliary bounds.** These are the two bounds `c₁` and `c₂` that the abstract theorem takes as hypotheses. The first holds when `PAS` is a multiple of `PA`, and the second when `PA²P` is essentially self-adjoint with `‖A²Px‖ ≤ c‖x − PA²Px‖` ([first](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/AuxiliaryOperator/Projection.html#LinearPMap.IsAuxiliaryOperator.norm_apply_le_of_starProjection_eq_smul), [second](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/AuxiliaryOperator/Projection.html#LinearPMap.IsAuxiliaryOperator.norm_apply_le_mul_of_dense)).
- **Macroscopic coercivity on the generator's scale.** From `ΛM‖Px‖² ≤ ‖APx‖²` on a core, `(ΛM/(1 + ΛM))‖Px‖² ≤ ⟨B APx, Px⟩` for every `x` with `Px` in the domain of `A`. This is the source of the rate `μ` in the decay theorem ([`le_re_inner_apply_starProjection`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/AuxiliaryOperator/Projection.html#LinearPMap.IsAuxiliaryOperator.le_re_inner_apply_starProjection)).

### Notable definitions and infrastructure

- **The auxiliary operator as a predicate** ([`IsAuxiliaryOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/AuxiliaryOperator/Basic.html#LinearPMap.IsAuxiliaryOperator)). It is stated for any operator through the variational identity `⟨Bh, g⟩ + ⟨T Bh, Tg⟩ = ⟨h, Tg⟩`, so Layer 2 can use it without density of the domain or von Neumann's theorem.
- **The estimates for `A ∘ P`.** When `PAP = 0` on a dense set, `B` takes values in the macroscopic subspace `K` and depends only on `(I − P)h`. It obeys `‖Bh‖ ≤ ½‖(I − P)h‖` and `‖A Bh‖ ≤ ‖(I − P)h‖` ([`norm_apply_le_norm_sub_starProjection`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/AuxiliaryOperator/Projection.html#LinearPMap.IsAuxiliaryOperator.norm_apply_le_norm_sub_starProjection)). These are exactly the bounds the entropy-dissipation estimate of §2.2 consumes.

### Roadmap coverage

Layer 1 (§§1.1–1.4) is done. Its declarations carry different names from the README's (`norm_comp_sym_le`, `norm_comp_anti_le` and `inner_comp_anti_proj_ge` are realised by the lemmas above), and the first criterion is stated pointwise, for `y` with `PAy = c·PAx`, rather than for a symmetric `S` on a core. Layers 2–5 are untouched. Searching the tree index found nothing for the Lyapunov growth-bound lemma, the hypocoercivity hypotheses, the twisted form, the Langevin operators, the Gibbs generator or the friction rate.

## The frontier

- **The Lyapunov lemma for growth bounds (§2.1).** Nothing is in place yet: a form `M` with `a‖x‖² ≤ ⟨Mx, x⟩ ≤ b‖x‖²` that dissipates along the generator should give the growth bound `(−λ, √(b/a))`. It depends only on Tau Ceti's semigroup orbit derivative, not on Layer 1, so it can start now.
- **Entropy dissipation and the abstract theorem (§§2.2–2.3).** The hypothesis structure, the admissible weight `ε₀` and the dissipation inequality are still to do, followed by the growth bound `(−εμ/(2(1+ε)), √((1+ε)/(1−ε)))`. All of the Layer 1 inputs are now available. The theorem also needs §2.1.
- **Villani's twisted-norm inequality (§§3.1–3.2).** This is purely algebraic and independent of the other layers. The inequality `((h, Lh)) ≥ (s⁶/2)(‖Ah‖² + ‖Ch‖²)` with explicit weights and the coercive form with norm equivalence are both still to do.
- **The Langevin ingredients (§§4.1–4.3).** Still to do are microscopic coercivity from the Gaussian Poincaré inequality, the density statements for the Gibbs and macroscopic operators for `C¹` potentials, and the weighted elliptic estimate. These are independent of Layers 1–3. The Gaussian Poincaré inequality they rest on is already in the tree ([`poincareInequality_stdGaussian`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Poincare/Gaussian/Basic.html#TauCeti.Probability.poincareInequality_stdGaussian)).
- **Langevin decay and the friction obstruction (§§4.4, 5.1).** These are the summit theorems. They need everything above, with the essential m-dissipativity of the Langevin operator kept as a hypothesis.

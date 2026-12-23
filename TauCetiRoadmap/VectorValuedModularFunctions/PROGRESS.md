# Progress log: VectorValuedModularFunctions

An append-only record of what landed on the VectorValuedModularFunctions roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"fdcefc0b4537f7c208313b83e261bee3ca27c738","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#15873"],"roadmap":"VectorValuedModularFunctions","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
## VectorValuedModularFunctions: 2026-12-17 to 2026-12-17 (`fdcefc0` to `065d36b`)

The roadmap's first result is its scalar-Sturm comparison: [two vector-valued forms with a congruence kernel agree once finitely many Laurent coefficients match](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/VectorValued/SturmBound.html#TauCeti.VectorValuedModularForm.eq_of_sturm_bound) (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/15873). Let ρ be trivial on Γ(N) ≤ Γ, and let F and G transform under ρ in integral weight k, with holomorphic components of at most exponential growth at every cusp. Suppose every component of (F − G)Δᵐ is bounded at every cusp. If the components' q_N-Laurent coefficients at i∞ agree for −mN ≤ ℓ ≤ B − mN, where B is the Sturm bound in weight k + 12m (taken to be zero when that weight is negative), then F = G. This is the README's §4.2 acceptance statement.

The proof reduces to scalars. On the kernel, [each component is a scalar weak form](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/VectorValued/SturmBound.html#TauCeti.VectorValuedModularForm.isWeakForm_apply). A new [Sturm test for weak forms on Γ(N)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/WeakForm/SturmBound.html#TauCeti.IsWeakForm.eq_zero_of_sturm_bound) then clears the poles with Δᵐ. It uses the fact that [Δᵐ has order mN in q_N, with leading coefficient 1](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/QExpansion.html#TauCeti.ModularForm.orderTop_laurentQExpansion_discriminant_pow). Two pieces are still missing. One is §4.2's conversion from shifted eigencomponent coefficients to these scalar q_N coefficients, which depends on Layer 2. The other is everything in Layers 1–3.

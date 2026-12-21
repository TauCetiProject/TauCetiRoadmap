# Progress log: TypeCotype

An append-only record of what landed on the TypeCotype roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"207d154983255a57b9faa2c62f8869a2f5646b2e","prs":[61653],"roadmap":"TypeCotype","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
## TypeCotype: 2026-12-17 to 2026-12-17 (`207d154` to `b31dc62`)

The first piece of this roadmap is the evaluation formula for weak ℓᵖ norms inside C(K), a §2.1 step that Pisier's factorization of operators on C(K) will need. When a space sits isometrically inside C(K, 𝕜), the weak ℓᵖ norm of a finite family (xᵢ) equals the supremum over points t of K of the ℓᵖ norm of the scalars (xᵢ(t)) ([`LinearIsometry.weakLpNorm_eq_iSup_norm_toLp`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/WeakLpNorm.html#LinearIsometry.weakLpNorm_eq_iSup_norm_toLp)). When K is nonempty and compact, some point attains this supremum ([`LinearIsometry.exists_norm_toLp_apply_eq_weakLpNorm`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/WeakLpNorm.html#LinearIsometry.exists_norm_toLp_apply_eq_weakLpNorm)), so the supremum is a maximum, as the roadmap asks (TauCeti#61653). The proof rests on the fact that linear isometric embeddings preserve weak ℓᵖ norms, including at p = ∞ ([`LinearIsometry.weakLpNorm_comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Lp/Weak/Isometry.html#LinearIsometry.weakLpNorm_comp)). The same work also states the formula as the uniform norm of the pointwise ℓᵖ norms and as a test for bounding the weak norm.

The rest of the roadmap is still open. That includes the type and cotype constants at a prescribed moment and law, the summing norms with two exponents, and the Lorentz-space factorization that this formula serves.

# Progress log: CompressedSensingRecovery

An append-only record of what landed on the CompressedSensingRecovery roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"947c3088c0e3890989f879690b00d5fba1d86a15","prs":[53880],"roadmap":"CompressedSensingRecovery","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## CompressedSensingRecovery: 2026-12-05 to 2026-12-05 (`947c308` to `2b41f50`)

The first work on this roadmap covers most of its opening layer on the null space of a measurement matrix (TauCeti#53880). It proves that exact recovery of every s-sparse vector needs [at least 2s measurements](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/StableNullspace.html#Matrix.two_mul_le_of_hasRestrictedNullspace): under the null space property for all sets of size at most s, with 2s ≤ N, the matrix has at least 2s rows. It also defines the [stable null space property](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/StableNullspace.html#Matrix.HasStableNullspace) and proves [the comparison inequality](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/StableNullspace.html#Matrix.hasStableNullspace_iff) equivalent to it, for any constant −1 ≤ ρ < 1, slightly wider than the roadmap's 0 ≤ ρ. From that comes the [ℓ¹ stability of basis pursuit](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/StableNullspace.html#Matrix.restrictedL1Norm_sub_le_of_hasStableNullspace), an error of at most 2(1 + ρ)/(1 − ρ) times the best s-term error. Finally, [exact recovery gives stability for free](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/StableNullspace.html#Matrix.exists_hasStableNullspace): the plain null space property for a set yields the stable one with some ρ < 1.

The supporting work is a pair of restricted ℓ¹ norm lemmas for sparse vectors. The existing ℓ¹ error bound under the ℓ²-robust null space property, which comes from the high-dimensional statistics supplier, was also reworked. The per-set robust null space property and its noisy ℓ¹ error bound, the rest of Layer 1, have not landed, and nothing yet exists for the later layers.

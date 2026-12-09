# Progress log: ExpanderConstructions

An append-only record of what landed on the ExpanderConstructions roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"957b0f96c1706a7672900f760d89a2d713416693","prs":[52971,53183],"roadmap":"ExpanderConstructions","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## ExpanderConstructions: 2026-12-04 to 2026-12-05 (`957b0f9` to `2b41f50`)

The spectral parameter of a rotation map now exists. [`secondEigenvalue`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Spectral.html#TauCeti.secondEigenvalue) is defined, as the roadmap asks, as the supremum of `|xᵀ M x|` over zero-sum vectors of norm at most one, with `M` the normalized adjacency matrix (TauCeti#53183). Its first API comes with it: the supremum is [nonnegative](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Spectral.html#TauCeti.secondEigenvalue_nonneg), [bounds the quadratic form](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Spectral.html#TauCeti.abs_dotProduct_normAdj_mulVec_le_secondEigenvalue) on every admissible vector, and has an [upper-bound characterization](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Spectral.html#TauCeti.secondEigenvalue_le_iff). The rest of the spectral layer is still to come: there is no bound `λ ≤ 1`, no operator-norm estimate, and no proof yet that `λ` is the second-largest absolute eigenvalue for an involutive map.

Separately, the [compression formula](https://taucetiproject.org/docs/TauCeti/Combinatorics/Expanders/RotationMap/Basic.html#Equiv.Perm.normAdj_mulVec_eq_compression_permMatrix) landed. It writes the normalized adjacency matrix as the permutation matrix on vertex-port pairs, applied after lifting a vertex function constantly across ports and followed by averaging over ports, and it needs neither involutivity nor a nonempty port set. This is the identity from Reingold–Vadhan–Wigderson's Claim 4.2 that the zig-zag theorem will use to reduce the cloud-constant part of a vector to the large graph.

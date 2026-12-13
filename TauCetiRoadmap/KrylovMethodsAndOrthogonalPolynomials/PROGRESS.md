# Progress log: KrylovMethodsAndOrthogonalPolynomials

An append-only record of what landed on the KrylovMethodsAndOrthogonalPolynomials roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"4d58b8d32e57cca6f87f5555b8b70707e5d34b3e","prs":[53013],"roadmap":"KrylovMethodsAndOrthogonalPolynomials","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## KrylovMethodsAndOrthogonalPolynomials: 2026-12-04 to 2026-12-05 (`4d58b8d` to `2b41f50`)

The one contribution in this window is in Layer 1: the support of the spectral measure. For a Hermitian matrix `A` and a vector `b`, the support of the scalar spectral measure is now [characterized](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Support.html#Matrix.IsHermitian.mem_support_vectorSpectralMeasure_iff) as the set of eigenvalues of `A` whose eigenspace is not orthogonal to `b`, and it is [finite](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Support.html#Matrix.IsHermitian.finite_support_vectorSpectralMeasure) (TauCeti#53013). This is the support bullet of milestone 1.1. Its cardinality is the grade of `b`, which every later layer counts with.

The proof goes through [a coordinate version](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/SpectralMeasure/Support.html#Matrix.IsHermitian.mem_support_vectorSpectralMeasure_iff_exists_eigenvectorBasis_repr_ne_zero): a point is in the support exactly when it is an eigenvalue and `b` has a nonzero coordinate along some eigenbasis vector for it. Behind that is a small lemma about orthonormal eigenbases, [which says that](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Orthonormal/Coordinates.html#OrthonormalBasis.eq_of_repr_ne_zero_of_apply_eq_smul) a nonzero coordinate of an eigenvector pins down the eigenvalue of that basis vector. These statements are about Tau Ceti's existing `vectorSpectralMeasure`, not a new definition under the roadmap's name `spectralMeasure`. The moment identity, the grade formula, the spectral bound and the comparison with the diagonal measure did not land in this window.

# Progress log: GrossZagierAndArithmeticHeightsPartII

An append-only record of what landed on the GrossZagierAndArithmeticHeightsPartII roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"24453b120bdf7a688416f99cb0feef1753a1f46a","prs":[65445],"roadmap":"GrossZagierAndArithmeticHeightsPartII","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
## GrossZagierAndArithmeticHeightsPartII: 2026-12-22 to 2026-12-22 (`24453b1` to `4439b07`)

This first window for the roadmap brought one piece of groundwork, the counting part of the sign-convention comparison in §0.1. The special Hom form on which Li–Zhang build is linear in its first variable, while the hermitian lattice theory it draws on is conjugate-linear there. TauCeti#65445 shows that the linear-first Gram equation is the conjugate-first equation for the transposed forms, with the same representing matrix ([`Matrix.transpose_mul_mul_map_star_eq_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/ConjTranspose.html#Matrix.transpose_mul_mul_map_star_eq_iff)). From that it follows that hermitian representation and embedding counts agree under either convention ([`LinearMap.hermitianRepresentationCount_toMatrix₂_linearFirst`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hermitian/LinearFirst.html#LinearMap.hermitianRepresentationCount_toMatrix₂_linearFirst)), and that on Gram matrices these counts are exactly the numbers of form-preserving linear maps, and of injective ones, between the two modules ([`LinearMap.hermitianRepresentationCount_toMatrix₂`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hermitian/RepresentationCount.html#LinearMap.hermitianRepresentationCount_toMatrix₂)).

That is all of §0.1 so far. The special Hom space of a Rapoport–Zink space is still missing, as are the comparison of local densities and the change of signature from (1,n−1) to (n−1,1). Nothing has landed toward the special cycles, the density side or the global layers.

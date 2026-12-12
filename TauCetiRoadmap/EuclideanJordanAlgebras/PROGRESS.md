# Progress log: EuclideanJordanAlgebras

An append-only record of what landed on the EuclideanJordanAlgebras roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"a6cfebfc88477d68b0d9ab4d8d6f0de037bff0c1","prs":[52770,52896],"roadmap":"EuclideanJordanAlgebras","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## EuclideanJordanAlgebras: 2026-12-04 to 2026-12-05 (`a6cfebf` to `2b41f50`)

The first result for this roadmap is the polarization lemma behind Jordan homomorphisms. [`AddHomClass.map_mul_of_map_mul_self`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/Hom.html#AddHomClass.map_mul_of_map_mul_self) says that an additive map between commutative products, distributive on both sides, that preserves squares preserves all products, provided addition in the target is cancellative and doubling is injective. It goes through [`AddHomClass.map_mul_add_mul_of_map_mul_self`](https://taucetiproject.org/docs/TauCeti/Algebra/Ring/Hom.html#AddHomClass.map_mul_add_mul_of_map_mul_self), which recovers the anticommutator `xy + yx` from the squares of `x`, `y` and `x + y`. The same pull request also revises the existing self-adjoint version, [`AddMonoidHom.map_mul_add_mul_of_isSelfAdjoint`](https://taucetiproject.org/docs/TauCeti/Algebra/Star/SelfAdjoint.html#AddMonoidHom.map_mul_add_mul_of_isSelfAdjoint).

This proves the first statement of Layer 0, that a linear map preserving squares preserves the Jordan product, and it is more general than the roadmap asks. The rest of §0.1 has not landed: Jordan homomorphisms are not yet a notion, and subalgebras, finite products and the matrix and spin-factor models are still to come. The window's other pull request added no declarations.

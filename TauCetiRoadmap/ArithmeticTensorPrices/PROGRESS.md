# Progress log: ArithmeticTensorPrices

An append-only record of what landed on the ArithmeticTensorPrices roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"7dd21df9e52e4427dbdea2c8b114c3ac6ed009c5","prs":[66509,66517],"roadmap":"ArithmeticTensorPrices","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
## ArithmeticTensorPrices: 2026-12-23 to 2026-12-23 (`7dd21df` to `ab545a0`)

The roadmap's first work is a start on two steps of the transference theorem of Layer 1, which says that if ⟨y, x⟩ lies within 1/8 of ℤ for every short dual vector y of an additive subgroup Γ, then x lies close to Γ. The first is the case where Γ does not span. Dual tests of radius H and tolerance ε < 1/2 bound the component of x perpendicular to any subspace containing Γ by ε/H ([`norm_orthogonalProjectionOnto_orthogonal_le_of_forall_dual`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/Transference/NonSpanning.html#ZLattice.norm_orthogonalProjectionOnto_orthogonal_le_of_forall_dual)), and that reduces approximation by Γ to approximation inside the subspace ([`exists_mem_norm_sub_sq_le_of_forall_dual_of_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/Transference/NonSpanning.html#ZLattice.exists_mem_norm_sub_sq_le_of_forall_dual_of_le)) (TauCeti#66509).

The second is the "multiples" step of the induction. Once the pairing with a dual vector is small, every tested natural multiple also has a small pairing, with no integer subtracted ([`abs_inner_nsmul_le_of_forall_dual`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/Transference/Multiples.html#ZLattice.abs_inner_nsmul_le_of_forall_dual)). Translating by subgroup elements preserves the tests. When a short dual vector pairs to one with an element of Γ, some translate of x has its normal component bounded by twice the tolerance over the test radius ([`exists_mem_abs_inner_sub_le_of_forall_dual`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/Transference/Multiples.html#ZLattice.exists_mem_abs_inner_sub_le_of_forall_dual)) (TauCeti#66517).

The transference theorem itself has not landed. Still missing are the lattice case, where Blichfeldt and Minkowski produce a short primitive dual vector, the assembled induction, and its sup-norm, ellipsoid, Gaussian and mesh forms. Nothing has landed yet for Layers 2–12.

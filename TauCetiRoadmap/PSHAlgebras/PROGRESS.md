# Progress log: PSHAlgebras

An append-only record of what landed on the PSHAlgebras roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"d4a6c8ced4cd7210578b46e48cc760b338c22bdc","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#17031"],"roadmap":"PSHAlgebras","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
## PSHAlgebras: 2026-12-19 to 2026-12-19 (`d4a6c8c` to `9c8134d`)

The roadmap's first contribution is the definition of a [positive self-adjoint Hopf algebra](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Basic.html#TauCeti.PSHAlgebra) of finite type over ℤ, together with the first of Zelevinsky's structural theorems: every PSH-algebra is automatically [commutative](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Basic.html#TauCeti.PSHAlgebra.isMulCommutative) and [cocommutative](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Basic.html#TauCeti.PSHAlgebra.isCocomm), with no commutativity assumed in the axioms (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/17031).

Around this sits the basic apparatus: the bilinear form that makes the distinguished basis orthonormal, shown symmetric and [positive definite](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Basic.html#TauCeti.PSHAlgebra.inner_self_eq_zero_iff), its tensor square on H ⊗ H, the [self-adjointness identity](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Basic.html#TauCeti.PSHAlgebra.inner_mul) ⟨xy, z⟩ = ⟨x ⊗ y, Δz⟩, and the finite degree layers Ω_n with connectedness in degree 0. The rest of Layer 1 has not started: there is no antipode yet, no adjoint operators ρ* or primitive basis elements, and no decomposition into universal components.

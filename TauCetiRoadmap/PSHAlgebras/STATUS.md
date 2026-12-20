<!--tauceti-status:v1 {"roadmap":"PSHAlgebras","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the antipode (§1.1(2)), primitives and the adjoint operators ρ* (§1.2), and Zelevinsky's decomposition H ≅ ⊗ H(ρ) (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"52fc02a1ce04e8422671e54db09c679680046c8504308ad8a65581643bc52501","roadmap":"PSHAlgebras","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: PSHAlgebras

This file documents the status of the PSHAlgebras roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has begun: the PSH-algebra axioms are in place and Zelevinsky's automatic commutativity and cocommutativity are proved. The antipode, the primitive adjoint operators and the decomposition theorem are still open, and nothing from Layers 2 or 3 has landed.

### Named results

- **Zelevinsky's commutativity theorem** — multiplication in every PSH-algebra is commutative, even though the axioms do not ask for it ([`TauCeti.PSHAlgebra.isMulCommutative`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Basic.html#TauCeti.PSHAlgebra.isMulCommutative)).
- **Zelevinsky's cocommutativity theorem** — every PSH-algebra is cocommutative as a coalgebra, the self-dual counterpart of the theorem above ([`TauCeti.PSHAlgebra.isCocomm`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Basic.html#TauCeti.PSHAlgebra.isCocomm)).

### Notable definitions and infrastructure

- **PSH-algebras of finite type** — a ℤ-bialgebra with a homogeneous basis with finite layers, connected in degree 0, whose multiplication and comultiplication have the same nonnegative structure constants. It follows the roadmap's conventions and is built on Mathlib's `Bialgebra` ([`TauCeti.PSHAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Basic.html#TauCeti.PSHAlgebra)).
- **The orthonormalising form** — the symmetric, positive-definite form making the basis orthonormal, with its tensor square on H ⊗ H and the self-adjointness identity ⟨xy, z⟩ = ⟨x ⊗ y, Δz⟩. Every later step (the adjoints ρ*, the primary components and the rigidity arguments) is phrased through this form ([`TauCeti.PSHAlgebra.inner_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/PSH/Basic.html#TauCeti.PSHAlgebra.inner_mul)).

### Roadmap coverage

Layer 1 is partial. In §1.1 the axioms and automatic (co)commutativity are done, but the antipode is not. A search of the tree finds no `HopfAlgebra` structure on a PSH-algebra. §1.2 (primitives, the adjoints ρ* as derivations, the Heisenberg relations, exhaustion) and §1.3 (Zelevinsky's decomposition H ≅ ⊗ H(ρ)) have not begun. Layer 2 (canonical sequences x_n and y_n, Jacobi–Trudi classification, rigidity and the isomorphism with Λ_ℤ) and Layer 3 (PSH structure on R(S_*) and R(G ≀ S_*), the parametrisation of Irr(G ≀ S_n) and its degree formula) are untouched.

## The frontier

- **Antipode (§1.1(2))** — give every PSH-algebra its unique antipode from connectedness, making it a Mathlib `HopfAlgebra ℤ H`.
- **Primitives and the adjoint operators ρ* (§1.2)** — define x* through the form, characterise primitive basis elements by vanishing structure constants, and prove ρ* is a derivation satisfying the Heisenberg relations. The commutativity theorem already supplies what is needed to bundle ρ* as a Mathlib `Derivation`.
- **Zelevinsky's decomposition theorem (§1.3)** — build the primary components H(ρ) and the multiplication isomorphism ⊗_ρ H(ρ) ≃ H. This needs §1.2.
- **Canonical sequences in the universal case (§2.1)** — construct x_n and y_n, their coproduct formulas and the alternating relation, and show polynomial generation. This needs Layer 1.
- **Wreath-product Mackey theory (§3.2)** — block embeddings G_m × G_n ↪ G_{m+n} and the double-coset parametrisation. This depends only on the existing wreath-product library, so it can proceed alongside Layer 1, but the PSH structure itself needs §1.1.

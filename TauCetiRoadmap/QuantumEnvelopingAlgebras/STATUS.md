<!--tauceti-status:v1 {"roadmap":"QuantumEnvelopingAlgebras","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the statement that the reflections generate a Coxeter group with the given braid lengths","state":"partial"},{"id":"Layer 1","remaining":"coproduct r and braided antipode on f, J = I_S, triangular decomposition of U, rank-one embedding, pairings and double (1.4-1.5)","state":"partial"},{"id":"Layer 2","remaining":"the braid automorphisms themselves, braid relations, root vectors, category O and the character formula","state":"partial"},{"id":"Layer 3","remaining":"toral basis of U_A, stability under T_i, the base-change isomorphism, integral PBW basis and the v = 1 Kostant comparison","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the reduction of halves and modified forms in 5.1, and the Frobenius maps and sequences of 5.2-5.4","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"action over the roadmap's U, simplicity of degree-n parts, the v = 1 comparison, integral monomial lattices and root-of-unity sequences","state":"partial"}],"readme_sha":"fc27540b156f7020ec63f25aad731cff805e1808d7f0a7e9ad30af2dad0d2b56","roadmap":"QuantumEnvelopingAlgebras","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: QuantumEnvelopingAlgebras

This file documents the status of the QuantumEnvelopingAlgebras roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The generic Drinfeld–Jimbo algebra exists, as the Serre presentation on the full `Y`, with its Hopf structure, and the algebra `f = T/J` has its pairing and skew derivatives. The Serre presentation theorem `J = I_S`, the triangular decomposition of `U`, the pairings and double are still open. Layers 2, 3 and 5 have begun with braid-operator values, the integral form and the modified datum. Layers 4, 6 and 7 have not begun.

### Named results

- **The Hopf structure of the Drinfeld–Jimbo algebra** — whenever the Serre quantum factorials `[1 − aᵢⱼ]_(qᵢ)!` are nonzero, `U` is a Hopf algebra with `Δ(Eᵢ) = Eᵢ ⊗ 1 + Kᵢ ⊗ Eᵢ` and the companion formulas. The divided-power coproduct and antipode formulas of §1.2 hold too ([`hopfAlgebra`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Hopf.html#TauCeti.QuantizedEnvelopingAlgebra.hopfAlgebra)).
- **Linear independence of the full torus** — the `K_y`, `y ∈ Y`, are linearly independent in `U`, so central toral directions survive ([`linearIndependent_k`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Torus.html#TauCeti.QuantizedEnvelopingAlgebra.linearIndependent_k)).
- **The Serre elements lie in the radical** — every divided-power Serre element `Sᵢⱼ` lies in the radical `J` of Lusztig's form, so `T/I_S` maps onto `f`. This is half of the Serre presentation theorem ([`serreSum_mem_halfRadical`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Serre.html#TauCeti.serreSum_mem_halfRadical)).
- **Hopf stability of the integral form** — Lusztig's `U_A`, with its full-lattice toral binomials, is stable under `Δ`, `ε` and `S` ([`isStableUnderHopfOps_integralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Coproduct.html#TauCeti.QuantizedEnvelopingAlgebra.isStableUnderHopfOps_integralForm)).
- **The quantum Lucas theorem for signed Laurent Gaussians** — when `ζ²` is a primitive `l`-th root of unity, `[m₁l + m₀ choose r₁l + r₀]_ζ` is a sign times `[m₀ choose r₀]_ζ` times `binom(m₁, r₁)`, for every integer `m₁` ([`laurentEval_signedLaurentQuantumBinomial_mul_add_mul_add`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Laurent/Lucas.html#TauCeti.laurentEval_signedLaurentQuantumBinomial_mul_add_mul_add)).

### Notable definitions and infrastructure

- **The Drinfeld–Jimbo algebra** [`QuantizedEnvelopingAlgebra`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Basic.html#TauCeti.QuantizedEnvelopingAlgebra) — `Eᵢ`, `Fᵢ` and `K_y` for every `y ∈ Y`, modulo the torus, mixed and quantum Serre relations, with a universal property and a root-lattice grading. It is the roadmap's `DJPresentation`; it becomes the radical-defined `U` once `J = I_S`.
- **The algebra `f`** [`Half`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Basic.html#TauCeti.Half) — the free algebra modulo the radical, with a nondegenerate symmetric pairing and descended skew derivatives and torus scalings. This is what lets `U` act on `f ⊗ K[Y]`.
- **Lusztig's modified datum** [`modifiedDatum`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/Frobenius/ModifiedDatum.html#TauCeti.CartanDatum.modifiedDatum) — `(X*, Y*)` with roots `ℓᵢαᵢ` and symmetrizer `ℓᵢ²dᵢ`, the target of quantum Frobenius. In indecomposable finite type it [has the same type or the dual type](https://taucetiproject.org/docs/TauCeti/QuantumGroups/Frobenius/FiniteType.html#TauCeti.SymmetrizableDatum.modifiedDatum_cartan_eq_self_or_transpose).

### Roadmap coverage

Layer 0 is partial, but only the Coxeter-group statement for the reflections remains. The comparison with realizations is now proved. Layer 1 is partial:

- §1.0 has `f`, its pairing, derivatives and torus, and the containment `I_S ⊆ J`. It lacks the coproduct `r`, the braided antipode and finite-dimensionality.
- §§1.1–1.2 are done for the Serre-presented algebra, except the rank-one embedding of `U_q(sl₂)`.
- In §1.3 only torus independence is proved for `U`. The source also proves that the triangular map is bijective for the algebra without Serre relations.
- §1.3a is under way, and §§1.4–1.5 are untouched.

Layer 2 is partial: the braid-operator values respect the relations involving `i`, but there are no automorphisms, braid relations, root vectors or category `O`. Layer 3 is partial: `U_A` exists and is Hopf-stable, but its toral basis, `Tᵢ`-stability, PBW basis and `v = 1` comparison are missing. In Layer 5, the order data and modified datum of §5.1 are done except for the reduction of the halves and modified forms. §§5.2–5.4 are untouched. Layers 4, 6 and 7 are untouched. Layer 8 is still partial: the quantum plane is a module algebra over the rank-one `U_q(sl₂)` of QuantumGroups, not over this roadmap's `U`.

## The frontier

- **The Serre presentation theorem `J = I_S` (§1.3a)** — the decomposition `T/I_S = ⊕ₙ Cᵢθᵢⁿ` and the rank-one bound are proved. What remains is the least-height primitive argument with `S_H²`, followed by the integral form over `R` and the identification of `U` with the radical-defined algebra.
- **The triangular decomposition of `U` (§1.3)** — carry the bijectivity for the algebra without Serre relations to `U` through the ideal `I_S`, then `J`.
- **The coproduct `r` and braided antipode on `f` (§1.0)** — build them on the new braided tensor product, show that `J` is a coideal, and descend them.
- **The braid automorphisms (§2.1)** — check the Serre relations for pairs not containing `i`, assemble `Tᵢ` and its inverse, and prove the braid relations. Layer 3's PBW basis waits on this.
- **The toral basis of `U_A` (§3.1)** — the toral-binomial coproduct and `q`-Vandermonde identity are in place. The basis `K^ε ∏[K_(y_j); 0 choose n_j]` and `K ⊗_A U_A ≅ U_v` remain, and §5.2 depends on them.

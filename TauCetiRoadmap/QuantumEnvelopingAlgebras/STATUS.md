<!--tauceti-status:v1 {"roadmap":"QuantumEnvelopingAlgebras","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"perfection of the integral pairing on f_R over every residue field (§1.3a); the toral radical R_b of §1.5 was not found","state":"partial"},{"id":"Layer 2","remaining":"braid relations with a third node, integral Tanisaki factorizations, root vectors and PBW basis, assembled Ω, Tᵢ intertwining on modules, character formula","state":"partial"},{"id":"Layer 3","remaining":"the finite-type integral PBW basis (§3.2), hence flatness of U_A, and the Kostant comparison at v = 1 beyond the torus (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"freeness of V_A(λ) of rank dim V(λ) beyond rank one, and the integral specialization at v = 1 (§4.2)","state":"partial"},{"id":"Layer 5","remaining":"the modified-form reduction in 5.1, the modified form dot U_A with its sign comparison, and the Frobenius maps and sequences of 5.2-5.4","state":"partial"},{"id":"Layer 6","remaining":"Weyl modules Δ_ζ(λ), simple heads, Frobenius pullback and the Steinberg isomorphism; only the decomposition λ = λ₀ + Lλ₁ exists","state":"partial"},{"id":"Layer 7","remaining":"the U_ℤ ⊗ R-module M^(L) with its Kostant relations and the 7.2 comparisons; only linear contraction of gradings exists","state":"partial"},{"id":"Layer 8","remaining":"§8.2: integral monomial lattices, the Weyl-to-dual comparison and root-of-unity extensions","state":"partial"}],"readme_sha":"960d42760c5febd1c815079ec3c1cbf314523c5ce92f6fb0a5abfd25680555dc","roadmap":"QuantumEnvelopingAlgebras","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: QuantumEnvelopingAlgebras

This file documents the status of the QuantumEnvelopingAlgebras roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. Layer 1 lacks only perfection of the integral pairing. Layer 8 lacks only §8.2. Layers 2–5 are partial: they have braid automorphisms without the general braid relations, an integral form without a PBW basis, Weyl lattices not yet known to be free, and no Frobenius map. Layers 6 and 7 hold only preparatory results.

### Named results

- **The Drinfeld–Jimbo presentation** — for generic nonzero `qᵢ`, the algebra presented by the torus, mixed and quantum Serre relations is isomorphic to `U` as a bialgebra ([`serrePresentationEquiv`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Serre/Presentation.html#TauCeti.QuantizedEnvelopingAlgebra.serrePresentationEquiv)).
- **`U` as the double of its Borel subalgebras** — once the two copies of each `K_y` are identified, the double of the Borel pairing is isomorphic to `U` by `a ⊗ b ↦ ab` ([`borelDoubleQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Borel/Double/Quotient.html#TauCeti.QuantizedEnvelopingAlgebra.borelDoubleQuotientEquiv)).
- **Lusztig's braid operators** — for generic `q`, each `Tᵢ` is an automorphism of `U` carrying `U_β` onto `U_(sᵢβ)` ([`exists_braidOperator`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/BraidOperator.html#TauCeti.QuantizedEnvelopingAlgebra.exists_braidOperator)); it also [acts on modules](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/BraidOperator.html#TauCeti.QuantizedEnvelopingAlgebra.moduleBraidOperator) integrable along `i`, carrying `M_λ` onto `M_(sᵢλ)`.
- **The integral Serre presentation** — over `R = ℤ[v, v⁻¹, (vⁿ − 1)⁻¹]` the divided-power Serre relations present `f_R`, which specializes to `f` over every field under `R` ([`halfSerreEquivHalfIntegralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Serre/Integral/Comparison.html#TauCeti.SerreCoefficientRing.halfSerreEquivHalfIntegralForm)).
- **The quantum Lucas theorem** — at a root of unity, `[m₁l + m₀ choose r₁l + r₀]` is a sign times `[m₀ choose r₀]` times `binom(m₁, r₁)` ([`laurentEval_signedLaurentQuantumBinomial_mul_add_mul_add`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Laurent/Lucas.html#TauCeti.laurentEval_signedLaurentQuantumBinomial_mul_add_mul_add)), and also [at even order](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Lucas/EvenOrder.html#TauCeti.quantumBinomial_mul_add_mul_add_of_isPrimitiveRoot_two_mul).

### Notable definitions and infrastructure

- **Lusztig's integral form** [`integralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm.html#TauCeti.QuantizedEnvelopingAlgebra.integralForm). Its base changes [`U_R = R ⊗_A U_A`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Hopf.html#TauCeti.QuantizedEnvelopingAlgebra.instHopfAlgebraBaseChange) are Hopf algebras under a descent condition proved for `ℚ`-algebras and Dedekind localizations of `A`. Its weight quotients `U_R 1_μ` have the [universal property](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Weight/Quotient.html#TauCeti.QuantizedEnvelopingAlgebra.weightQuotientHomEquiv) `Hom(U_R 1_μ, M) = M_μ`.
- **Simple-root factorizations** — over the field, multiplication gives [`(U⁺ ∩ TᵢU⁺) ⊗ K[Eᵢ] ≅ U⁺`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/BraidOperator/SimpleRootFactorization.html#TauCeti.QuantizedEnvelopingAlgebra.positiveSimpleRootEquiv) and its analogues, the input root vectors need.
- **Highest-weight modules** — `V(λ)` is [finite-dimensional](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/IrreducibleIntegrable/FiniteDimensional.html#TauCeti.QuantizedEnvelopingAlgebra.finite_irreducibleIntegrable) in finite type for generic `q`. The [Weyl lattice](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/WeylLattice.html#TauCeti.QuantizedEnvelopingAlgebra.weylLattice) `V_A(λ) = U_A · v_λ` is weight-graded and recovers `V(λ)` by base change.

### Roadmap coverage

- **Layer 0** is done.
- **Layer 1** is partial. §1.5 has its isomorphism, and only perfection of the pairing on `f_R` over every residue field remains, from §1.3a. The README's computation of the toral radical `R_b` was not found in the index.
- **Layer 2** is partial.
  - §2.1 has the automorphisms and the field-level simple-root factorizations. It lacks the braid relations when a third node is joined, and the factorizations over `U_R`.
  - §2.2 has no root vectors and no PBW basis.
  - §2.3 has `O(U)`, Verma multiplicities, the components `Ω_γ` and `Tᵢ` on integrable modules. It lacks the assembled `Ω`, the intertwining of `Tᵢ` with the action, Weyl invariance of characters and the character formula.
- **Layer 3** is partial. §3.1 is done. §3.2 has the Hopf structure on `U_R` under descent, but no PBW basis. §3.3 has only toral groundwork.
- **Layer 4** is partial. `V(λ)` is finite-dimensional, but `V_A(λ)` is known to be free only in rank one, and §4.2 has not begun beyond rank one.
- **Layer 5** is partial. §5.1 lacks the modified-form reduction. Of §§5.2–5.4 there are only the weight quotients and a sign comparison for `U`, with no `dot U_A` and no Frobenius map.
- **Layers 6 and 7** are partial, with preparatory results only: the decomposition `λ = λ₀ + Lλ₁`, and the linear contraction of gradings, now including tensor products.
- **Layer 8** is partial: §8.1 is done, and §8.2 has not begun.

## The frontier

- **The integral pairing (§1.3a)**: show that the pairing on each `f_(R,ν)` is perfect over every residue field.
- **The general braid relations (§2.1)**: these hold on the rank-two generators. Agreement on `Eₗ` and `Fₗ` is still needed when a third node `l` is joined to `i` or `j`.
- **`Tᵢ` on modules and the character formula (§2.3)**: show that the module operator intertwines `u·m` with `Tᵢ(u)·Tᵢ(m)`, deduce Weyl invariance of characters, then the character formula. The [alternating-sum lemma for the dot action](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Datum/Dot/Alternating/Sum.html#TauCeti.CartanDatum.finsum_smul_eq_finsum_weylGroup) is ready for the last step.
- **Root vectors and the PBW basis (§§2.2, 3.2)**: define `E_β` from reduced words of `w₀` using the simple-root factorizations, and prove the generic and then the integral PBW basis. This gives flatness of `U_A`.
- **The quantum Casimir (§2.3)**: assemble the `Ω_γ` into `Ω`, and prove that it commutes with `U` on `O(U)` and acts on highest-weight modules by `q^(f_C(λ))`.

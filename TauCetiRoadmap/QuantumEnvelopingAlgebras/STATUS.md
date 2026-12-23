<!--tauceti-status:v1 {"roadmap":"QuantumEnvelopingAlgebras","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the factorization of U_R and k ⊗_R U_R ≅ U; perfection of the integral pairing; identifying the tori in the Borel double and its isomorphism with U ⊗ K′","state":"partial"},{"id":"Layer 2","remaining":"braid relations with a third node joined, Tanisaki factorizations, root vectors and generic PBW basis, the quantum Casimir and the character formula","state":"partial"},{"id":"Layer 3","remaining":"the finite-type integral PBW basis and Hopf structure of U_R (§3.2), and the v = 1 comparison (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"finite-dimensionality of V(λ) and freeness of V_A(λ) beyond rank one, and the integral specialization at v = 1","state":"partial"},{"id":"Layer 5","remaining":"the reduction of halves and modified forms in 5.1, and the Frobenius maps and sequences of 5.2-5.4","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"action over the roadmap's U, simplicity of degree-n parts, the v = 1 comparison, integral monomial lattices and root-of-unity sequences","state":"partial"}],"readme_sha":"cadba5882e4db3a14ed44c50dc4d9d907d3781089f7d275cf852f50fcf26a9d0","roadmap":"QuantumEnvelopingAlgebras","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: QuantumEnvelopingAlgebras

This file documents the status of the QuantumEnvelopingAlgebras roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done, and Layer 1 lacks only two integral items of §1.3a and the double comparison of §1.5. Layers 2–5 and 8 are partial: there are braid automorphisms without the general braid relations, a complete §3.1 integral form, and Weyl lattices `V_A(λ)` without freeness. Layers 6 and 7 have not begun.

### Named results

- **The Drinfeld–Jimbo presentation** — for generic nonzero `qᵢ`, the algebra presented by the torus, mixed and quantum Serre relations is isomorphic to `U` as bialgebras ([`serrePresentationEquiv`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Serre/Presentation.html#TauCeti.QuantizedEnvelopingAlgebra.serrePresentationEquiv)).
- **Lusztig's braid automorphisms** — for generic `q`, each `Tᵢ` is an automorphism of `U` with the roadmap's generator values, carrying `U_β` onto `U_(sᵢβ)` ([`exists_braidOperator`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/BraidOperator.html#TauCeti.QuantizedEnvelopingAlgebra.exists_braidOperator)). Both `Tᵢ` and `Tᵢ⁻¹` [map Lusztig's integral form onto itself](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/BraidOperator.html#TauCeti.QuantizedEnvelopingAlgebra.map_braidOperator_integralForm).
- **The integral Serre presentation** — over `R = ℤ[v, v⁻¹, (vⁿ − 1)⁻¹]` the divided-power Serre relations present the integral form `f_R`, and this specializes to `f` over every field under `R` ([`halfSerreEquivHalfIntegralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Serre/Integral/Comparison.html#TauCeti.SerreCoefficientRing.halfSerreEquivHalfIntegralForm)).
- **The Borel pairing** — `φ(E(x)K_y, F(z)K_w) = B(x, z) β(y, w)`, combining a pairing `B` on `f` with a toral bicharacter `β`, is a skew-Hopf pairing of `B₊` and `B₋` ([`borelSkewHopfPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Borel/Pairing.html#TauCeti.QuantizedEnvelopingAlgebra.borelSkewHopfPairing)).
- **Weight multiplicities of Verma modules** — for generic `q`, `dim M(λ)_(λ−γ) = dim f_γ`, because `M(λ)` is free of rank one over `U⁻` ([`VermaModule.finrank_weightSpace`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/Verma.html#TauCeti.QuantizedEnvelopingAlgebra.VermaModule.finrank_weightSpace)).

### Notable definitions and infrastructure

- **Lusztig's integral form** [`integralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm.html#TauCeti.QuantizedEnvelopingAlgebra.integralForm). It is stable under the Hopf maps and the braid operators, has a toral basis for every basis of `Y`, and off roots of unity is spanned by `U_A⁻U_A⁰U_A⁺`: the starting point for the PBW basis.
- **The double of a skew-Hopf pairing** [`SkewHopfPairing.Double`](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/SkewHopfPairing/Double.html#TauCeti.SkewHopfPairing.Double), the algebra on `A ⊗ B` with the cross rule, with a [universal property](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/SkewHopfPairing/Double.html#TauCeti.SkewHopfPairing.Double.liftEquiv) for maps out of it: the tool for comparing the Borel double with `U`.
- **The Weyl lattice** [`weylLattice`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/WeylLattice.html#TauCeti.QuantizedEnvelopingAlgebra.weylLattice) `V_A(λ) = U_A · v_λ` in the highest-weight module `V(λ)`. Off roots of unity it is `U_A⁻ · v_λ` with a [weight grading](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/WeylLattice.html#TauCeti.QuantizedEnvelopingAlgebra.weylLatticeGrading), and [`K ⊗_A V_A(λ) ≅ V(λ)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/WeylLattice.html#TauCeti.QuantizedEnvelopingAlgebra.weylLatticeBaseChangeEquiv).

### Roadmap coverage

- **Layer 0** is done.
- **Layer 1** is partial.
  - §§1.0–1.4 are done except two integral items in §1.3a: the factorization of `U_R` with `k ⊗_R U_R ≅ U`, and perfection of the integral pairing.
  - In §1.5 the Borel pairing, the general double and the radical of the toral bicharacter exist. Not done: identifying the two tori, and the isomorphism of the double with `U ⊗ K′`.
- **Layer 2** is partial.
  - §2.1 has the automorphisms. The braid relations hold on the rank-two generators of every pair, but in full only when no third node is joined to the pair. The Tanisaki factorizations are absent.
  - §2.2 is untouched.
  - §2.3 has Verma modules, integrable modules and `O_int`, closed under tensor products, but not the Casimir, `Tᵢ` on modules, or the character formula.
- **Layer 3** is partial. §3.1 is now done. §3.2's PBW basis and the Hopf structure of `U_R` are missing, and §3.3 is untouched.
- **Layer 4** is partial.
  - §4.1 has `V_A(λ)` with its weight decomposition, generation by `U_A⁻`, toral action and base change. Its weight pieces are finitely generated, but freeness and finite-dimensionality of `V(λ)` are proved only in rank one.
  - §4.2 is untouched.
- **Layers 5 and 8** are partial. Layer 5 has the order data and the modified datum, and Layer 8 has the quantum plane over the rank-one algebra over `ℂ`.
- **Layers 6 and 7** are untouched.

## The frontier

- **The general braid relations (§2.1)** — they hold on `Eᵢ`, `Eⱼ`, `Fᵢ`, `Fⱼ`. What remains is agreement on `Eₗ` and `Fₗ` for a third node `l` joined to `i` or `j`. Root vectors (§2.2) wait on this.
- **The Borel double and `U` (§1.5)** — use the double's universal property to identify the two copies of `K[Y]`, then prove the generator map to `U ⊗ K′` an isomorphism.
- **Free lattices `V_A(λ)` and finite-dimensional `V(λ)` (Layer 4)** — prove `V(λ)` finite-dimensional in finite type beyond rank one, and each `V_A(λ)_μ` free of rank `dim V(λ)_μ`.
- **The PBW basis (§3.2)** — with `U_A` now stable under the `Tᵢ`, the integral PBW basis needs the root vectors of §2.2 and an upgrade of triangular spanning to a tensor factorization.
- **The character formula (§2.3)** — the Verma multiplicities and a dot-action alternation lemma are in place. Still needed: the quantum Casimir, `Tᵢ` on integrable modules, and Weyl-group invariance of characters.

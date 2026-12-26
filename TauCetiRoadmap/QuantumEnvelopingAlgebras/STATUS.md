<!--tauceti-status:v1 {"roadmap":"QuantumEnvelopingAlgebras","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the toral radical R_b of §1.5 and the statement that the toral pairing has exactly this radical","state":"partial"},{"id":"Layer 2","remaining":"braid relations with a third node, integral factorizations, root vectors and PBW basis, Tᵢ intertwining beyond V(λ), Weyl invariance and the character formula","state":"partial"},{"id":"Layer 3","remaining":"the finite-type integral PBW basis (§3.2), hence flatness of U_A, and the Kostant comparison at v = 1 beyond the torus (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"freeness of V_A(λ) over ℤ[v, v⁻¹] beyond rank one (ranks are known), and the integral specialization at v = 1 (§4.2)","state":"partial"},{"id":"Layer 5","remaining":"the modified-form reduction in 5.1, the modified form dot U_A with its sign comparison, and the Frobenius maps and sequences of 5.2-5.4","state":"partial"},{"id":"Layer 6","remaining":"Weyl modules Δ_ζ(λ), simple heads, Frobenius pullback and the Steinberg isomorphism; only the decomposition λ = λ₀ + Lλ₁ exists","state":"partial"},{"id":"Layer 7","remaining":"the U_ℤ ⊗ R-module M^(L) with its Kostant relations and the 7.2 comparisons; only linear contraction of gradings exists","state":"partial"},{"id":"Layer 8","remaining":"§8.2: integral monomial lattices, the Weyl-to-dual comparison and root-of-unity extensions","state":"partial"}],"readme_sha":"960d42760c5febd1c815079ec3c1cbf314523c5ce92f6fb0a5abfd25680555dc","roadmap":"QuantumEnvelopingAlgebras","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: QuantumEnvelopingAlgebras

This file documents the status of the QuantumEnvelopingAlgebras roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. Layer 1 lacks only the toral radical `R_b` of §1.5, and Layer 8 lacks only §8.2. Layers 2–5 are partial: braid automorphisms without the general braid relations, an integral form without a PBW basis, Weyl lattices of the right rank not yet shown free, and no Frobenius map. Layers 6 and 7 are preparatory.

### Named results

- **The Drinfeld–Jimbo presentation**: for generic nonzero `qᵢ`, the algebra presented by the torus, mixed and quantum Serre relations is isomorphic to `U` as a bialgebra ([`serrePresentationEquiv`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Serre/Presentation.html#TauCeti.QuantizedEnvelopingAlgebra.serrePresentationEquiv)).
- **The integral Serre theorem**: over `R = ℤ[v, v⁻¹, (vⁿ − 1)⁻¹]` the divided-power Serre relations present `f_R` ([`halfSerreEquivHalfIntegralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Serre/Integral/Comparison.html#TauCeti.SerreCoefficientRing.halfSerreEquivHalfIntegralForm)). Lusztig's form on it is [perfect in every multidegree](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Serre/Integral/Pairing.html#TauCeti.SerreCoefficientRing.isPerfPair_halfPairingWithNorms_restrict_ringInverse), and each piece specializes to `f` over every field under `R`.
- **`U` as the double of its Borel subalgebras**: with the two copies of each `K_y` identified, the double of the Borel pairing is `U`, by `a ⊗ b ↦ ab` ([`borelDoubleQuotientEquiv`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Borel/Double/Quotient.html#TauCeti.QuantizedEnvelopingAlgebra.borelDoubleQuotientEquiv)).
- **Lusztig's braid operators**: for generic `q`, each `Tᵢ` is an automorphism of `U` carrying `U_β` onto `U_(sᵢβ)` ([`exists_braidOperator`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/BraidOperator.html#TauCeti.QuantizedEnvelopingAlgebra.exists_braidOperator)). It also [acts on modules](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/BraidOperator.html#TauCeti.QuantizedEnvelopingAlgebra.moduleBraidOperator) integrable along `i`.
- **The quantum Lucas theorem**: at a root of unity, `[m₁l + m₀ choose r₁l + r₀]` is a sign times `[m₀ choose r₀]` times `binom(m₁, r₁)` ([`laurentEval_signedLaurentQuantumBinomial_mul_add_mul_add`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Laurent/Lucas.html#TauCeti.laurentEval_signedLaurentQuantumBinomial_mul_add_mul_add)).

### Notable definitions and infrastructure

- **Lusztig's integral form** [`integralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm.html#TauCeti.QuantizedEnvelopingAlgebra.integralForm). Its base changes [`U_R = R ⊗_A U_A`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Hopf.html#TauCeti.QuantizedEnvelopingAlgebra.instHopfAlgebraBaseChange) are Hopf algebras under a descent condition proved for `ℚ`-algebras and Dedekind localizations of `A`. Its halves are [`U_A ∩ U^±`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Halves.html#TauCeti.QuantizedEnvelopingAlgebra.integralForm_inf_adjoin_e) when `v` is not a root of unity.
- **Weyl lattices**: [`V_A(λ) = U_A · v_λ`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/WeylLattice.html#TauCeti.QuantizedEnvelopingAlgebra.weylLattice) is weight-graded, and its weight pieces have [rank `dim V(λ)_μ`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/WeylLattice/Rank.html#TauCeti.QuantizedEnvelopingAlgebra.finrank_weylLatticeWeight). In characteristic zero every specialization of `v` keeps these multiplicities.
- **The quantum Casimir operator** [`casimirOperator`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Casimir/Operator.html#TauCeti.QuantizedEnvelopingAlgebra.casimirOperator) is `U`-linear on type-1 weight modules with locally finite positive action, and is `q^(φ(λ))` on highest-weight vectors.

### Roadmap coverage

- **Layer 0** is done.
- **Layer 1** is partial: everything is done except the toral radical `R_b` of §1.5, which was not found in the index.
- **Layer 2** is partial.
  - §2.1 lacks the braid relations when a third node is joined, and the simple-root factorizations over `U_R`.
  - §2.2 has the positive roots indexed by a reduced word of `w₀`, but no root vectors or PBW basis.
  - §2.3 has `O(U)`, Verma modules, the Casimir and `Tᵢ` on integrable modules, intertwining the action only on `V(λ)`. Weyl invariance of characters and the character formula are missing.
- **Layer 3** is partial. §3.1 is done. §3.2 has the Hopf structure on `U_R` under descent and the integral halves, but no PBW basis. §3.3 has only toral groundwork and Kostant-form generation by simple root vectors.
- **Layer 4** is partial. `V(λ)` is finite-dimensional and `V_A(λ)` has the right ranks, but is shown free only in rank one or over principal ideal rings. §4.2 has not begun.
- **Layer 5** is partial. §5.1 lacks the reduction to the normalized symmetrizer. Toward §§5.2–5.4 there are the Serre relations for the `Eᵢ^(ℓᵢ)`, the weight quotients and a sign comparison for `U`, but no `dot U_A` and no Frobenius map.
- **Layers 6 and 7** are partial, with only the decomposition `λ = λ₀ + Lλ₁` and the linear contraction of gradings.
- **Layer 8** is partial: §8.1 is done and §8.2 has not begun.

## The frontier

- **The toral radical (§1.5)**: compute `R_b` and show that it is exactly the radical of the toral pairing, the last item of Layer 1.
- **The general braid relations (§2.1)**: [the relations reduce to `Eₗ` and `Fₗ`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/BraidOperator/Relation.html#TauCeti.QuantizedEnvelopingAlgebra.isLiftable_iff), which hold on the rank-two generators; a third node `l` joined to `i` or `j` remains.
- **Weyl invariance and the character formula (§2.3)**: on `V(λ)` the twisted operators already [carry `V(λ)_μ` onto `V(λ)_(wμ)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/BraidOperator/Twist.html#TauCeti.QuantizedEnvelopingAlgebra.IrreducibleIntegrable.map_list_prod_map_braidMap_weightSpace). Intertwining on all integrable modules, Weyl invariance of characters and the character formula remain; the [alternating-sum lemma](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Datum/Dot/Alternating/Sum.html#TauCeti.CartanDatum.finsum_smul_eq_finsum_weylGroup) is ready for the last.
- **Root vectors and the PBW basis (§§2.2, 3.2)**: define `E_β` along a reduced word of `w₀`, whose positions [index the positive roots](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Datum/FiniteType/PositiveRoots.html#TauCeti.CartanDatum.IsFiniteType.rootSeqEquiv). Then prove the generic and integral PBW bases; the latter gives flatness of `U_A`, hence the Hopf structure on every `U_R`.
- **Freeness of `V_A(λ)` (§4.1) and the specialization at `v = 1` (§4.2)**: the weight pieces have the right rank and are free after localizing at height-one primes. Freeness over `ℤ[v, v⁻¹]` remains, then the comparison `Φ_λ`, which also needs §3.3.

<!--tauceti-status:v1 {"roadmap":"QuantumEnvelopingAlgebras","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the factorization of U_R and k ⊗_R U_R ≅ U; perfection of the integral pairing; identifying the tori in the Borel double and injectivity of its map to U","state":"partial"},{"id":"Layer 2","remaining":"braid relations with a third node joined, Tanisaki factorizations, root vectors and generic PBW basis, the quantum Casimir, Tᵢ on modules and the character formula","state":"partial"},{"id":"Layer 3","remaining":"the finite-type integral PBW basis and Hopf structure of U_R (§3.2), and the v = 1 comparison (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"finite-dimensionality of V(λ) and freeness of V_A(λ) beyond rank one, and the integral specialization at v = 1","state":"partial"},{"id":"Layer 5","remaining":"the modified-form reduction in 5.1, and the Frobenius maps and sequences of 5.2-5.4","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"simplicity of degree-n parts, the v = 1 comparison, integral monomial lattices and root-of-unity sequences","state":"partial"}],"readme_sha":"960d42760c5febd1c815079ec3c1cbf314523c5ce92f6fb0a5abfd25680555dc","roadmap":"QuantumEnvelopingAlgebras","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: QuantumEnvelopingAlgebras

This file documents the status of the QuantumEnvelopingAlgebras roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. Layer 1 lacks only two integral items of §1.3a and the injectivity half of the double comparison in §1.5. Layers 2–5 and 8 are partial: there are braid automorphisms without the general braid relations, a complete §3.1 integral form with no PBW basis, Weyl lattices `V_A(λ)` without freeness, and order data at roots of unity with no Frobenius map. Layers 6 and 7 have not begun.

### Named results

- **The Drinfeld–Jimbo presentation**: for generic nonzero `qᵢ`, the algebra presented by the torus, mixed and quantum Serre relations is isomorphic to `U` as a bialgebra ([`serrePresentationEquiv`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Serre/Presentation.html#TauCeti.QuantizedEnvelopingAlgebra.serrePresentationEquiv)).
- **Lusztig's braid automorphisms**: for generic `q`, each `Tᵢ` is an automorphism of `U` carrying `U_β` onto `U_(sᵢβ)` ([`exists_braidOperator`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/BraidOperator.html#TauCeti.QuantizedEnvelopingAlgebra.exists_braidOperator)). Both `Tᵢ` and `Tᵢ⁻¹` [preserve Lusztig's integral form](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/BraidOperator.html#TauCeti.QuantizedEnvelopingAlgebra.map_braidOperator_integralForm).
- **The integral Serre presentation**: over `R = ℤ[v, v⁻¹, (vⁿ − 1)⁻¹]` the divided-power Serre relations present `f_R`, which specializes to `f` over every field under `R` ([`halfSerreEquivHalfIntegralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Serre/Integral/Comparison.html#TauCeti.SerreCoefficientRing.halfSerreEquivHalfIntegralForm)).
- **Weight multiplicities of Verma modules**: for generic `q`, `dim M(λ)_(λ−γ) = dim f_γ`, because `M(λ)` is free of rank one over `U⁻` ([`VermaModule.finrank_weightSpace`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/Verma.html#TauCeti.QuantizedEnvelopingAlgebra.VermaModule.finrank_weightSpace)).
- **The roots of a reduced word are its inversions**: for a reduced word of `w`, the roots `β_k = s_(i₁) ⋯ s_(i_(k−1)) α_(i_k)` are exactly the positive real roots made negative by `w⁻¹` ([`mem_rootSeq_iff_mem_inversionSet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Datum/RootSequence.html#TauCeti.CartanDatum.mem_rootSeq_iff_mem_inversionSet)). In finite type the [longest element](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Datum/FiniteType/LongestElement.html#TauCeti.CartanDatum.IsFiniteType.length_longestElement) has length `|Φ⁺|`.

### Notable definitions and infrastructure

- **Lusztig's integral form** [`integralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm.html#TauCeti.QuantizedEnvelopingAlgebra.integralForm). It is stable under the Hopf maps and the braid operators, has a toral basis for every basis of `Y`, and is functorial in morphisms of data. Its halves for `c · d₀` are [extensions along `v ↦ v^c`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/SymmetrizerReduction.html#TauCeti.QuantizedEnvelopingAlgebra.isPowerExtension_integralFormPositiveRescale) of those for `d₀`.
- **The Borel double and its map to `U`**. The [`borelSkewHopfPairing`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Borel/Pairing.html#TauCeti.QuantizedEnvelopingAlgebra.borelSkewHopfPairing) of `B₊` and `B₋` gives a [double](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/SkewHopfPairing/Double.html#TauCeti.SkewHopfPairing.Double), whose generator map to `U` is [surjective](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Borel/Double.html#TauCeti.QuantizedEnvelopingAlgebra.borelDoubleHom_surjective).
- **The Weyl lattice** [`weylLattice`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/WeylLattice.html#TauCeti.QuantizedEnvelopingAlgebra.weylLattice) `V_A(λ) = U_A · v_λ`. Off roots of unity it is weight-graded and recovers `V(λ)` by [base change](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/WeylLattice.html#TauCeti.QuantizedEnvelopingAlgebra.weylLatticeBaseChangeEquiv).

### Roadmap coverage

- **Layer 0** is done.
- **Layer 1** is partial.
  - §§1.0–1.4 are done except two integral items of §1.3a: the factorization of `U_R` with `k ⊗_R U_R ≅ U`, and perfection of the integral pairing.
  - §1.5 has the pairing and the double, with a surjective map onto `U`. Not done: identifying the two tori, and injectivity.
- **Layer 2** is partial.
  - §2.1 has the automorphisms, and braid relations only where no third node is joined to the pair. The Tanisaki factorizations are absent.
  - §2.2 has its Weyl-group input: root sequences, inversion sets and `w₀`. It has no root vectors `E_β` and no generic PBW basis.
  - §2.3 has Verma modules, `O_int`, the [Casimir exponent](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Datum/CasimirExponent.html#TauCeti.CartanDatum.exists_isCasimirExponent) and the canonical elements `Θ_ν` of `f`. It lacks `Ω`, `Tᵢ` on modules and the character formula.
- **Layer 3** is partial. §3.1 is done, while §3.2 and §3.3 have not begun.
- **Layer 4** is partial. §4.1 lacks freeness of `V_A(λ)` and finite-dimensionality of `V(λ)` beyond rank one, and §4.2 has not begun.
- **Layer 5** is partial. §5.1 is done except the reduction for modified forms, which needs `dot U_A`. §§5.2–5.4 have not begun.
- **Layer 8** is partial. The quantum plane is a [module algebra over `U`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumPlane/CartanDatum.html#TauCeti.QuantumPlane.datumModuleAlgebra) for a rank-one datum. Simplicity of its degree-`n` parts, the `v = 1` comparison and all of §8.2 are missing.
- **Layers 6 and 7** have not begun.

## The frontier

- **The Borel double and `U` (§1.5)**: the generator map is now surjective. What remains is identifying the two copies of `K[Y]` and proving the map injective, which gives the isomorphism with `U ⊗ K′`.
- **The general braid relations (§2.1)**: they hold on `Eᵢ`, `Eⱼ`, `Fᵢ`, `Fⱼ`. Agreement on `Eₗ` and `Fₗ` is still needed for a third node `l` joined to `i` or `j`.
- **Root vectors (§2.2)**: the indexing by reduced words of `w₀` is in place. What remains is to define `E_β`, prove its homogeneity and the straightening relations, and prove the generic PBW basis. These feed §3.2.
- **The quantum Casimir and character formula (§2.3)**: the exponent `f_C` and the canonical elements `Θ_ν` exist. What remains is to assemble `Ω`, prove it central, construct `Tᵢ` on integrable modules and prove the alternating-sum formula.
- **Free lattices `V_A(λ)` (Layer 4)**: show that `V(λ)` is finite-dimensional in finite type beyond rank one, and that each `V_A(λ)_μ` is free of rank `dim V(λ)_μ`.

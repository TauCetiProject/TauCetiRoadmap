<!--tauceti-status:v1 {"roadmap":"QuantumEnvelopingAlgebras","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the factorization of U_R and k ⊗_R U_R ≅ U; perfection of the integral pairing; identifying the tori in the Borel double and injectivity of its map to U","state":"partial"},{"id":"Layer 2","remaining":"braid relations with a third node joined, Tanisaki factorizations, root vectors and generic PBW basis, the quantum Casimir, Tᵢ on modules and the character formula","state":"partial"},{"id":"Layer 3","remaining":"the finite-type integral PBW basis (§3.2) and the Kostant comparison at v = 1 beyond the torus (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"finite-dimensionality of V(λ) and freeness of V_A(λ) beyond rank one, and the integral specialization at v = 1","state":"partial"},{"id":"Layer 5","remaining":"the modified-form reduction in 5.1, and the Frobenius maps and sequences of 5.2-5.4","state":"partial"},{"id":"Layer 6","remaining":"Weyl modules Δ_ζ(λ), simple heads, Frobenius pullback and the Steinberg isomorphism; only the decomposition λ = λ₀ + Lλ₁ exists","state":"partial"},{"id":"Layer 7","remaining":"the U_ℤ ⊗ R-module M^(L) with its Kostant relations and the 7.2 comparisons; only the linear contraction of gradings exists","state":"partial"},{"id":"Layer 8","remaining":"simplicity of degree-n parts, the v = 1 comparison, integral monomial lattices and root-of-unity sequences","state":"partial"}],"readme_sha":"960d42760c5febd1c815079ec3c1cbf314523c5ce92f6fb0a5abfd25680555dc","roadmap":"QuantumEnvelopingAlgebras","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: QuantumEnvelopingAlgebras

This file documents the status of the QuantumEnvelopingAlgebras roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. Layer 1 lacks two integral items of §1.3a and the isomorphism of the Borel double with `U`. Every later layer is partial: braid automorphisms without the general braid relations, an integral form with no PBW basis, Weyl lattices not yet known to be free, and order data at roots of unity with no Frobenius map. Layers 6 and 7 hold only preparatory results.

### Named results

- **The Drinfeld–Jimbo presentation**: for generic nonzero `qᵢ`, the algebra presented by the torus, mixed and quantum Serre relations is isomorphic to `U` as a bialgebra ([`serrePresentationEquiv`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Serre/Presentation.html#TauCeti.QuantizedEnvelopingAlgebra.serrePresentationEquiv)).
- **Lusztig's braid automorphisms**: for generic `q`, each `Tᵢ` is an automorphism of `U` carrying `U_β` onto `U_(sᵢβ)` ([`exists_braidOperator`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/BraidOperator.html#TauCeti.QuantizedEnvelopingAlgebra.exists_braidOperator)). Both `Tᵢ` and `Tᵢ⁻¹` [preserve Lusztig's integral form](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/BraidOperator.html#TauCeti.QuantizedEnvelopingAlgebra.map_braidOperator_integralForm).
- **The integral Serre presentation**: over `R = ℤ[v, v⁻¹, (vⁿ − 1)⁻¹]` the divided-power Serre relations present `f_R`, which specializes to `f` over every field under `R` ([`halfSerreEquivHalfIntegralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Serre/Integral/Comparison.html#TauCeti.SerreCoefficientRing.halfSerreEquivHalfIntegralForm)).
- **The quantum Lucas theorem**: at a root of unity, `[m₁l + m₀ choose r₁l + r₀]` is a sign times `[m₀ choose r₀]` times `binom(m₁, r₁)`, for signed Laurent Gaussians ([`laurentEval_signedLaurentQuantumBinomial_mul_add_mul_add`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Laurent/Lucas.html#TauCeti.laurentEval_signedLaurentQuantumBinomial_mul_add_mul_add)) and now [at even order](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Lucas/EvenOrder.html#TauCeti.quantumBinomial_mul_add_mul_add_of_isPrimitiveRoot_two_mul).
- **Weight multiplicities of Verma modules**: for generic `q`, `dim M(λ)_(λ−γ) = dim f_γ`, because `M(λ)` is free of rank one over `U⁻` ([`VermaModule.finrank_weightSpace`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/Verma.html#TauCeti.QuantizedEnvelopingAlgebra.VermaModule.finrank_weightSpace)).

### Notable definitions and infrastructure

- **Lusztig's integral form** [`integralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm.html#TauCeti.QuantizedEnvelopingAlgebra.integralForm). It is stable under the Hopf maps and the braid operators and recovers `U` by base change. Its torus `U_A^0` is a [Hopf algebra over `ℤ[v, v⁻¹]`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Torus/Hopf.html#TauCeti.QuantizedEnvelopingAlgebra.instHopfAlgebraIntegralFormTorus). At `v = 1` this torus has a [binomial basis](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Torus/AtOne.html#TauCeti.ToralAtOne.basis), the toral input for §3.3.
- **The Borel double and its map to `U`**. The Borel pairing gives a [double](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/SkewHopfPairing/Double.html#TauCeti.SkewHopfPairing.Double), whose algebra maps out are [characterized by explicit relations](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Borel/Double.html#TauCeti.QuantizedEnvelopingAlgebra.isCompatible_borelSkewHopfPairing_iff), and whose generator map to `U` is [surjective](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Borel/Double.html#TauCeti.QuantizedEnvelopingAlgebra.borelDoubleHom_surjective).
- **The Weyl lattice** [`weylLattice`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/WeylLattice.html#TauCeti.QuantizedEnvelopingAlgebra.weylLattice) `V_A(λ) = U_A · v_λ`. Off roots of unity it is weight-graded and recovers `V(λ)` by [base change](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/WeylLattice.html#TauCeti.QuantizedEnvelopingAlgebra.weylLatticeBaseChangeEquiv).

### Roadmap coverage

- **Layer 0** is done.
- **Layer 1** is partial.
  - §§1.0–1.4 are done except, in §1.3a, the factorization of `U_R` with `k ⊗_R U_R ≅ U` and perfection of the integral pairing.
  - §1.5 lacks only the identification of the two tori and injectivity of the map onto `U`.
- **Layer 2** is partial.
  - §2.1 has the automorphisms, and braid relations only where no third node is joined to the pair.
  - §2.2 has its Weyl-group input, but no root vectors `E_β` and no PBW basis.
  - §2.3 has Verma modules, [`O(U)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/CategoryO.html#TauCeti.QuantizedEnvelopingAlgebra.IsCategoryO), `O_int`, the Casimir exponent and the canonical elements `Θ_ν`. It lacks `Ω`, `Tᵢ` on modules and the character formula.
- **Layer 3** is partial. §3.1 is done. §3.2 has not begun. §3.3 has only the toral groundwork at `v = 1`.
- **Layer 4** is partial. §4.1 has `V_A(λ)` with its grading, but freeness and finite-dimensionality of `V(λ)` only in rank one. §4.2 has not begun beyond the classical rank-one lattice `U_ℤ · v₀`.
- **Layer 5** is partial. §5.1 is done except the reduction for modified forms, which needs `dot U_A`. §§5.2–5.4 have not begun.
- **Layer 6** is partial. Only the [decomposition `λ = λ₀ + Lλ₁`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Datum/RestrictedWeight.html#TauCeti.CartanDatum.existsUnique_isRestricted_add_nsmul) of §6.2 is there.
- **Layer 7** is partial. Only an [exact contraction](https://taucetiproject.org/docs/TauCeti/Algebra/Module/GradedModule/Contraction.html#LinearMap.exact_contractMap) of graded linear maps is there, with no module structure, plus contragredient duals of type-1 weight modules.
- **Layer 8** is partial. The quantum plane is a [module algebra over `U`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumPlane/CartanDatum.html#TauCeti.QuantumPlane.datumModuleAlgebra) for a rank-one datum. Simplicity of its degree-`n` parts, the `v = 1` comparison and all of §8.2 are missing.

## The frontier

- **The Borel double and `U` (§1.5)**: identify the two copies of `K[Y]` and prove the surjective generator map injective.
- **The general braid relations (§2.1)**: they hold on the rank-two generators. Agreement on `Eₗ` and `Fₗ` is still needed when a third node `l` is joined to `i` or `j`.
- **Root vectors (§2.2)**: with reduced words of `w₀` in place, define `E_β`, prove the straightening relations and the generic PBW basis, which feed §3.2.
- **Free lattices `V_A(λ)` (Layer 4)**: show beyond rank one that `V(λ)` is finite-dimensional in finite type and that each `V_A(λ)_μ` is free of rank `dim V(λ)_μ`.
- **The Kostant comparison at `v = 1` (§3.3)**: the torus side is ready. The full isomorphism `U_1/(K_μ − 1) ≅ U_ℤ` waits on the PBW basis of §3.2.

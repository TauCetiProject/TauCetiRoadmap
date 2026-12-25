<!--tauceti-status:v1 {"roadmap":"QuantumEnvelopingAlgebras","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"perfection of the integral pairing on f_R; identifying the tori in the Borel double and injectivity of its map to U","state":"partial"},{"id":"Layer 2","remaining":"braid relations with a third node joined, Tanisaki factorizations, root vectors and generic PBW basis, the assembled Casimir Ω, Tᵢ on modules and the character formula","state":"partial"},{"id":"Layer 3","remaining":"the finite-type integral PBW basis (§3.2), hence flatness of U_A, and the Kostant comparison at v = 1 beyond the torus (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"finite-dimensionality of V(λ) and freeness of V_A(λ) beyond rank one, and the integral specialization at v = 1","state":"partial"},{"id":"Layer 5","remaining":"the modified-form reduction in 5.1, and the Frobenius maps and sequences of 5.2-5.4","state":"partial"},{"id":"Layer 6","remaining":"Weyl modules Δ_ζ(λ), simple heads, Frobenius pullback and the Steinberg isomorphism; only the decomposition λ = λ₀ + Lλ₁ exists","state":"partial"},{"id":"Layer 7","remaining":"the U_ℤ ⊗ R-module M^(L) with its Kostant relations and the 7.2 comparisons; only the linear contraction of gradings exists","state":"partial"},{"id":"Layer 8","remaining":"simplicity of degree-n parts, the v = 1 comparison, integral monomial lattices and root-of-unity sequences","state":"partial"}],"readme_sha":"960d42760c5febd1c815079ec3c1cbf314523c5ce92f6fb0a5abfd25680555dc","roadmap":"QuantumEnvelopingAlgebras","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: QuantumEnvelopingAlgebras

This file documents the status of the QuantumEnvelopingAlgebras roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. Layer 1 lacks only perfection of the integral pairing and the isomorphism of the Borel double with `U`. Every later layer is partial: braid automorphisms without the general braid relations, an integral form with no PBW basis, Weyl lattices not yet known to be free, and no Frobenius map. Layers 6 and 7 hold only preparatory results.

### Named results

- **The Drinfeld–Jimbo presentation**: for generic nonzero `qᵢ`, the algebra presented by the torus, mixed and quantum Serre relations is isomorphic to `U` as a bialgebra ([`serrePresentationEquiv`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Serre/Presentation.html#TauCeti.QuantizedEnvelopingAlgebra.serrePresentationEquiv)).
- **Lusztig's braid automorphisms**: for generic `q`, each `Tᵢ` is an automorphism of `U` carrying `U_β` onto `U_(sᵢβ)` ([`exists_braidOperator`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/BraidOperator.html#TauCeti.QuantizedEnvelopingAlgebra.exists_braidOperator)). Both `Tᵢ` and `Tᵢ⁻¹` [preserve Lusztig's integral form](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/BraidOperator.html#TauCeti.QuantizedEnvelopingAlgebra.map_braidOperator_integralForm).
- **The integral Serre presentation**: over `R = ℤ[v, v⁻¹, (vⁿ − 1)⁻¹]` the divided-power Serre relations present `f_R`, which specializes to `f` over every field under `R` ([`halfSerreEquivHalfIntegralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Serre/Integral/Comparison.html#TauCeti.SerreCoefficientRing.halfSerreEquivHalfIntegralForm)).
- **Specialization of the localized integral form**: `U_R` factors as `f_R ⊗ R[Y] ⊗ f_R` ([`localizedTriangularEquiv`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Localized/Triangular.html#TauCeti.QuantizedEnvelopingAlgebra.localizedTriangularEquiv)), and `L ⊗_R U_R ≅ U_L` for every field `L` under `R` ([`localizedFormBaseChangeEquiv`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Localized/Specialization.html#TauCeti.QuantizedEnvelopingAlgebra.localizedFormBaseChangeEquiv)).
- **The quantum Lucas theorem**: at a root of unity, `[m₁l + m₀ choose r₁l + r₀]` is a sign times `[m₀ choose r₀]` times `binom(m₁, r₁)`, for signed Laurent Gaussians ([`laurentEval_signedLaurentQuantumBinomial_mul_add_mul_add`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Laurent/Lucas.html#TauCeti.laurentEval_signedLaurentQuantumBinomial_mul_add_mul_add)) and [at even order](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Lucas/EvenOrder.html#TauCeti.quantumBinomial_mul_add_mul_add_of_isPrimitiveRoot_two_mul).

### Notable definitions and infrastructure

- **Lusztig's integral form** [`integralForm`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm.html#TauCeti.QuantizedEnvelopingAlgebra.integralForm). It is stable under the Hopf maps and the braid operators. Its base changes [`U_R = R ⊗_A U_A`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/Hopf.html#TauCeti.QuantizedEnvelopingAlgebra.instHopfAlgebraBaseChange) are Hopf algebras, functorially in `R`. This needs a descent condition, proved for `ℚ`-algebras and Dedekind localizations of `A`.
- **The Borel double and its map to `U`**. The Borel pairing gives a [double](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/SkewHopfPairing/Double.html#TauCeti.SkewHopfPairing.Double), and its generator map to `U` is [surjective](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Borel/Double.html#TauCeti.QuantizedEnvelopingAlgebra.borelDoubleHom_surjective).
- **The Weyl lattice** [`weylLattice`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/WeylLattice.html#TauCeti.QuantizedEnvelopingAlgebra.weylLattice) `V_A(λ) = U_A · v_λ`. Off roots of unity it is weight-graded, and it recovers `V(λ)` by [base change](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/WeylLattice.html#TauCeti.QuantizedEnvelopingAlgebra.weylLatticeBaseChangeEquiv).

### Roadmap coverage

- **Layer 0** is done.
- **Layer 1** is partial.
  - §§1.0–1.4 are done except one item of §1.3a: perfection of the pairing on `f_R` over every residue field,.
  - §1.5 lacks only the identification of the two tori and injectivity of the map onto `U`.
- **Layer 2** is partial.
  - §2.1 has the automorphisms. Its braid relations hold only on the rank-two generators, and it has no Tanisaki factorizations.
  - §2.2 has its Weyl-group input, but no root vectors `E_β` and no PBW basis.
  - §2.3 has [`O(U)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/CategoryO.html#TauCeti.QuantizedEnvelopingAlgebra.IsCategoryO), containing Verma and highest-weight modules, and the Verma weight multiplicities `dim f_γ`. It has `Θ_ν` and the Casimir components `Ω_γ`, but lacks the assembled `Ω`, `Tᵢ` on modules and the character formula.
- **Layer 3** is partial. §3.1 is done. §3.2 has the Hopf structure on `U_R` under the descent condition, but no PBW basis. §3.3 has only the toral groundwork at `v = 1`.
- **Layer 4** is partial. §4.1 has `V_A(λ)` with its grading, but freeness and finite-dimensionality of `V(λ)` only in rank one. §4.2 has not begun beyond the classical rank-one lattice `U_ℤ · v₀`.
- **Layer 5** is partial. §5.1 is done except the reduction for modified forms. §§5.2–5.4 have not begun.
- **Layers 6 and 7** are partial with preparatory results only. Layer 6 has the [decomposition `λ = λ₀ + Lλ₁`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Cartan/Datum/RestrictedWeight.html#TauCeti.CartanDatum.existsUnique_isRestricted_add_nsmul). Layer 7 has a linear [contraction](https://taucetiproject.org/docs/TauCeti/Algebra/Module/GradedModule/Contraction.html#LinearMap.exact_contractMap) of gradings and contragredient duals of type-1 modules.
- **Layer 8** is partial. The quantum plane is a [module algebra over `U`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumPlane/CartanDatum.html#TauCeti.QuantumPlane.datumModuleAlgebra) in rank one, without simplicity of its degree-`n` parts, the `v = 1` comparison or §8.2.

## The frontier

- **The integral pairing (§1.3a)**: the last item of §1.3a. Show the pairing on each `f_(R,ν)` is perfect over every residue field.
- **The Borel double and `U` (§1.5)**: identify the two copies of `K[Y]` and prove the surjective generator map injective.
- **The general braid relations (§2.1)**: they hold on the rank-two generators. Agreement on `Eₗ` and `Fₗ` is still needed when a third node `l` is joined to `i` or `j`.
- **Root vectors and the PBW basis (§§2.2, 3.2)**: define `E_β` from reduced words of `w₀` and prove the generic and then the integral PBW basis. This would give flatness of `U_A`, removing the descent hypothesis on `U_R`, and feeds the Kostant comparison of §3.3.
- **The quantum Casimir (§2.3)**: assemble the `Ω_γ` into `Ω`, prove it commutes with `U` on `O(U)` and acts on highest-weight modules by `q^(f_C(λ))`. This is the next step towards the character formula.

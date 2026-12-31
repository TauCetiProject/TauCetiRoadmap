<!--tauceti-status:v1 {"roadmap":"KacMoodyPartII","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db","ts":"2026-12-30T07:02:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.2 on ℚ(v) itself (scalar rings exist only over a general K(T)), with A₀ ∩ A_∞ = ℚ corrected to A_ℚ ∩ A₀ ∩ A_∞ = ℚ","state":"partial"},{"id":"Layer 1","remaining":"classical and path-count tensor multiplicities (1.3); semisimplicity and classification of signed modules with the transported Casimir (1.5)","state":"partial"},{"id":"Layer 2","remaining":"crystal bases of V(λ) beyond rank one (2.2); the tensor product theorem (2.3)","state":"partial"},{"id":"Layer 3","remaining":"the grand loop (3.3); 3.4 for V(λ) and its consequences; *, Ψᵢ on B(∞) (3.5)","state":"partial"},{"id":"Layer 4","remaining":"closedness of {B(λ)} and {B_path(λ)} and the isomorphism B_path(λ) ≅ B(λ) (4.2); consequences (4.3)","state":"partial"},{"id":"Layer 5","remaining":"5.1 on ℚ(v) itself; global bases beyond rank one (5.3) onward; L(∞)‾ as Lusztig's lattice (5.4); 5.6 applied to G(b)","state":"partial"},{"id":"Layer 6","remaining":"Saito's Sᵢ on modules, braid relations, extremal vectors (6.1); PBW theorem (6.2) onward","state":"partial"},{"id":"Layer 7","remaining":"bases at ∞ (7.1–7.2), ψ on U̇, based structure on V(λ) in general, Θ and Ψ on modules (7.5), 7.6 onward","state":"partial"}],"readme_sha":"838ae06fc0e4944ca099498e1c8751edd17b5631ca0fa07447ae21d01a0716c5","roadmap":"KacMoodyPartII","to_sha":"454fb9bf9e66b47ee768e8cc4761c5f3cf6741db"}-->
# Status: KacMoodyPartII

This file documents the status of the KacMoodyPartII roadmap up until `454fb9b` (2026-12-30T07:02:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's theory of `O_int` is nearly complete. It lacks only the classical tensor multiplicities and the signed modules of 1.5. Every layer has begun, but several parts have not: the grand loop (3.3) and 3.5, crystal bases of `V(λ)` beyond rank one, the tensor product theorem, global bases beyond rank one, the PBW theorem, and canonical bases of tensor products.

### Named results

- **Simplicity and uniqueness of `V(λ)`**: for generic `q` and dominant `λ`, `V(λ)` is simple, and every simple module in `O_int` is isomorphic to exactly one `V(λ)` ([`isSimpleModule_irreducibleIntegrable`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/IrreducibleIntegrable/Simple.html#TauCeti.QuantizedEnvelopingAlgebra.isSimpleModule_irreducibleIntegrable)).
- **Complete reducibility of `O_int`**: for generic `q` and finitely many simple roots, every module in `O_int` is a direct sum of `V(λ)`'s, and the quantum Casimir separates the summands ([`InOint.isSemisimpleModule`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/CompleteReducibility.html#TauCeti.QuantizedEnvelopingAlgebra.InOint.isSemisimpleModule)).
- **The character determines the module**: two semisimple modules in `O_int` with finite-dimensional weight spaces are isomorphic exactly when their weight multiplicities agree ([`InOint.nonempty_linearEquiv_iff_forall_finrank_weightSpace_eq`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/Character.html#TauCeti.QuantizedEnvelopingAlgebra.InOint.nonempty_linearEquiv_iff_forall_finrank_weightSpace_eq)).
- **Uniqueness and inversion of the quasi-R-matrix**: for `q ≠ 0` with no `qᵢ² = 1`, the components `Θ_ν` are determined by `Θ₀ = 1` and the intertwining identity, and `Θ⁻¹` is the image of `Θ` under `ψ ⊗ ψ`, degree by degree ([`eq_lusztigQuasiRComponent`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/QuasiRMatrix/Inverse.html#TauCeti.QuantizedEnvelopingAlgebra.eq_lusztigQuasiRComponent)).
- **Joseph's uniqueness theorem**: any two closed families of crystals are isomorphic. This is the abstract half of `B_path(λ) ≅ B(λ)` ([`existsUnique_strictIso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Crystal/Kashiwara/ClosedFamily/Uniqueness.html#TauCeti.KashiwaraCrystal.IsClosedFamily.existsUnique_strictIso)).

### Notable definitions and infrastructure

- **Kashiwara's lattices and sets**: [`L(λ)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/Crystal/Lattice.html#TauCeti.QuantizedEnvelopingAlgebra.crystalLattice) and [`L(∞)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Crystal/Lattice.html#TauCeti.halfCrystalLattice) are the spans of the lowering words on `u_λ` and on `1`. They are free over a valuation ring. [`B(λ)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/Crystal/Lattice.html#TauCeti.QuantizedEnvelopingAlgebra.crystalClasses) and [`B(∞)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Crystal/Lattice.html#TauCeti.halfCrystalClasses) are the nonzero classes of these words, and each spans its quotient. `π_λ : f → V(λ)` [has kernel `Σᵢ f θᵢ^(⟨λ,hᵢ⟩+1)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/IrreducibleIntegrable/KashiwaraEmbedding.html#TauCeti.QuantizedEnvelopingAlgebra.ker_kashiwaraEmbeddingSMul_highestVector).
- **Crystal bases of modules**: an abstract [crystal basis](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Crystal/Basis/Basic.html#TauCeti.IsCrystalBasis) of an integrable module carries a seminormal crystal. On `⨁ V_λ ⊗ H_λ` they are [unique up to the multiplicity spaces](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Crystal/Basis/Isotypic.html#TauCeti.IsCrystalBasis.exists_basis_of_isotypic), which is the abstract core of 3.4.
- **Balanced triples**: [Kashiwara's balanced triples](https://taucetiproject.org/docs/TauCeti/FieldTheory/RatFunc/BalancedTriple/Basic.html#TauCeti.IsBalancedTriple) over a general `K(T)` have the two-out-of-three lemma, duality and nesting. With one simple root they already give [the global basis of `f` as the divided powers](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/GlobalBasis/RankOne.html#TauCeti.globalBasis_quantumDividedPower_of_subsingleton).

### Roadmap coverage

All eight layers are partial.

- **Layer 0** lacks only 0.2 on `ℚ(v)` itself. The scalar rings exist over a general `K(T)`.
- **Layer 1** has 1.1, 1.2 and 1.4. Section 1.3 has complete reducibility, isotypic decompositions, the filtration `W_λ`, and characters that determine modules. Tensor multiplicities are independent of the parameter but not yet compared with the classical and path counts. Section 1.5 has only the decomposition into sign components.
- **Layer 2** has 2.1, and 2.2 except crystal bases of `V(λ)` beyond rank one. Section 2.3 has only groundwork.
- **Layer 3** has 3.1 and 3.2, and the abstract uniqueness step of 3.4. Sections 3.3 and 3.5 have not begun.
- **Layer 4** has 4.1, the path model as a strict isomorphism, and similarity maps, but no family has been shown to be closed.
- **Layer 5** has 5.1 over `K(T)`, the bar involutions and Weyl lattices of 5.2, and two of 5.4's statements. Section 5.3 holds only in rank one, and 5.6 has only abstract almost-orthonormality lemmas.
- **Layer 6** has Saito's `Tᵢ^S` on `U` and its comparison on `f`. The kernels of both skew derivatives are described by braid operators in both normalizations. Saito's `Sᵢ` on modules is not defined.
- **Layer 7** has based modules closed under direct sums and the Chevalley twist, based maps, Lusztig's operators, 7.3's lowest-weight facts, and 7.5's uniqueness and `ΘΘ̄ = 1`.

## The frontier

- **The grand loop (3.3)**: `L(λ)`, `L(∞)`, `B(λ)` and `B(∞)` are all defined. What remains is Kashiwara's induction proving they give crystal bases matched by `π_λ`. It needs 2.3.
- **The tensor product theorem (2.3)**: Lemma 4.1 for crystals and rank-one crystal bases are in place; what remains is to show that `L₁ ⊗ L₂` with `B₁ ⊗ B₂` is a crystal basis obeying Kashiwara's rule.
- **Global bases beyond rank one (5.3)**: the rank-one triple is balanced. Balancedness of `(V_ℚ(λ), L(λ), L(λ)‾)` and `(f_(A_ℚ), L(∞), L(∞)‾)` in general waits on 3.3.
- **Classical tensor multiplicities (1.3)**: multiplicities are now independent of the generic parameter and equal `dim Hom_U(V(ν), M)`. What remains is to match them with KacMoody's classical count and with paths.
- **`Θ` on modules (7.5)**: the identities hold in `U ⊗ U` degree by degree. What remains is its action on `M ⊗ M'` and the bar involution `Ψ = Θ ∘ (ψ_M ⊗ ψ_(M'))`.

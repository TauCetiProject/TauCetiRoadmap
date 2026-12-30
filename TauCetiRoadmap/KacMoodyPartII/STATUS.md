<!--tauceti-status:v1 {"roadmap":"KacMoodyPartII","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.2 on ℚ(v) itself (scalar rings exist only over a general K(T)), with A₀ ∩ A_∞ = ℚ corrected to A_ℚ ∩ A₀ ∩ A_∞ = ℚ","state":"partial"},{"id":"Layer 1","remaining":"classical and path-count tensor multiplicities (1.3); semisimplicity and classification of signed modules with the transported Casimir (1.5)","state":"partial"},{"id":"Layer 2","remaining":"crystal bases of V(λ) beyond rank one (2.2); the tensor product theorem (2.3)","state":"partial"},{"id":"Layer 3","remaining":"the sets B(λ), B(∞) (3.2); the grand loop (3.3); 3.4 for V(λ) and its consequences; *, Ψᵢ on B(∞) (3.5)","state":"partial"},{"id":"Layer 4","remaining":"closedness of {B(λ)} and {B_path(λ)} and the isomorphism B_path(λ) ≅ B(λ) (4.2); consequences (4.3)","state":"partial"},{"id":"Layer 5","remaining":"5.1 on ℚ(v) itself; global bases (5.3) onward; L(∞)‾ as Lusztig's lattice (5.4)","state":"partial"},{"id":"Layer 6","remaining":"Saito's Sᵢ on modules, braid relations, extremal vectors (6.1); PBW theorem (6.2) onward","state":"partial"},{"id":"Layer 7","remaining":"bases at ∞ (7.1–7.2), ψ on U̇, based structure on V(λ) in general, Θ and Ψ on modules (7.5), 7.6 onward","state":"partial"}],"readme_sha":"838ae06fc0e4944ca099498e1c8751edd17b5631ca0fa07447ae21d01a0716c5","roadmap":"KacMoodyPartII","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: KacMoodyPartII

This file documents the status of the KacMoodyPartII roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's theory of `O_int` is nearly complete. It lacks only classical tensor multiplicities and the signed modules of 1.5. Every layer has begun, but the grand loop (3.3–3.5), crystal bases of `V(λ)` beyond rank one, the tensor product theorem, global bases (5.3 onward), the PBW theorem and canonical bases of tensor products have not.

### Named results

- **Simplicity and uniqueness of `V(λ)`**: for generic `q` and dominant `λ`, `V(λ)` is simple, and every simple module in `O_int` is isomorphic to exactly one `V(λ)` ([`isSimpleModule_irreducibleIntegrable`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/IrreducibleIntegrable/Simple.html#TauCeti.QuantizedEnvelopingAlgebra.isSimpleModule_irreducibleIntegrable)).
- **Complete reducibility of `O_int`**: for generic `q` and finitely many simple roots, every module in `O_int` is a direct sum of `V(λ)`'s, with the summands separated by the quantum Casimir ([`InOint.isSemisimpleModule`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/CompleteReducibility.html#TauCeti.QuantizedEnvelopingAlgebra.InOint.isSemisimpleModule)).
- **The character determines the module**: two semisimple modules in `O_int` with finite-dimensional weight spaces are isomorphic exactly when their weight multiplicities agree ([`InOint.nonempty_linearEquiv_iff_forall_finrank_weightSpace_eq`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/Character.html#TauCeti.QuantizedEnvelopingAlgebra.InOint.nonempty_linearEquiv_iff_forall_finrank_weightSpace_eq)).
- **Uniqueness and inversion of the quasi-R-matrix**: for `q ≠ 0` with no `qᵢ² = 1`, the components `Θ_ν` are determined by `Θ₀ = 1` and the intertwining identity ([`eq_lusztigQuasiRComponent`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/QuasiRMatrix/Inverse.html#TauCeti.QuantizedEnvelopingAlgebra.eq_lusztigQuasiRComponent)), and the inverse of `Θ` is its image under `ψ ⊗ ψ`, degree by degree ([`sum_lusztigQuasiRComponent_mul_tensorBar`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/QuasiRMatrix/Bar.html#TauCeti.QuantizedEnvelopingAlgebra.sum_lusztigQuasiRComponent_mul_tensorBar)).
- **Joseph's uniqueness theorem**: any two closed families of crystals are isomorphic, by unique strict isomorphisms that match the distinguished elements. This is the abstract half of `B_path(λ) ≅ B(λ)` ([`existsUnique_strictIso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Crystal/Kashiwara/ClosedFamily/Uniqueness.html#TauCeti.KashiwaraCrystal.IsClosedFamily.existsUnique_strictIso)).

### Notable definitions and infrastructure

- **Kashiwara crystals**: [crystals over a Cartan datum](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Crystal/Kashiwara/Basic.html#TauCeti.KashiwaraCrystal) come with tensor products, whose highest elements are now described by Kashiwara's Lemma 4.1, along with closed families, similarity maps and `Ψᵢ`.
- **Crystal bases of modules**: an abstract [crystal basis](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Crystal/Basis/Basic.html#TauCeti.IsCrystalBasis) of an integrable module carries a seminormal crystal. Such bases restrict to `U_J`, are closed under direct sums, and in rank one give the string `B(n)`. On `⨁ V_λ ⊗ H_λ` they are [unique up to the multiplicity spaces](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Crystal/Basis/Isotypic.html#TauCeti.IsCrystalBasis.exists_basis_of_isotypic), which is the abstract core of 3.4.
- **Kashiwara's lattices and `π_λ`**: [`L(λ)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/Crystal/Lattice.html#TauCeti.QuantizedEnvelopingAlgebra.crystalLattice) and [`L(∞)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Crystal/Lattice.html#TauCeti.halfCrystalLattice) are the spans of lowering words on `u_λ` and `1`, and `π_λ : f → V(λ)` [has kernel `Σᵢ f θᵢ^(⟨λ,hᵢ⟩+1)`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/IrreducibleIntegrable/KashiwaraEmbedding.html#TauCeti.QuantizedEnvelopingAlgebra.ker_kashiwaraEmbeddingSMul_highestVector).

### Roadmap coverage

All eight layers are partial.

- **Layer 0** lacks only 0.2 on `ℚ(v)` itself. The scalar rings exist over a general `K(T)`, and `A₀ ∩ A_∞ = ℚ` holds only in the corrected form `A_ℚ ∩ A₀ ∩ A_∞ = ℚ`.
- **Layer 1** has 1.1, 1.2 and 1.4. Section 1.3 has complete reducibility, [the isotypic decomposition](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Module/Isotypic.html#TauCeti.QuantizedEnvelopingAlgebra.InOint.isotypicEquiv), the filtration `W_λ` with `Gr_λ^W ≅ I_λ`, and characters that are additive and determine the module. It lacks only the comparison of tensor multiplicities with the classical and path counts. Section 1.5 has not begun.
- **Layer 2** has 2.1, and 2.2 except crystal bases of `V(λ)` beyond rank one. 2.3 has only groundwork.
- **Layer 3** has 3.1, and 3.2 except the sets `B(λ)` and `B(∞)`. Section 3.4 has its abstract uniqueness step, and 3.3 and 3.5 have not begun.
- **Layer 4** has 4.1, the path model as a strict isomorphism, and similarity maps, but no closed family.
- **Layer 5** has 5.1 over `K(T)` and the bar involutions and Weyl lattices of 5.2, both bar maps preserving `V_A(λ)`. It also has two of 5.4's statements. Nothing from 5.3 on has begun.
- **Layer 6** has Saito's `Tᵢ^S` on `U` and its comparison on `f`, but not `Sᵢ` on modules.
- **Layer 7** has based modules, closed under direct sums and the Chevalley twist (whose crystal is the dual), based maps, Lusztig's operators, 7.3's lowest-weight facts, and 7.5's uniqueness and `ΘΘ̄ = 1`.

## The frontier

- **`B(λ)`, `B(∞)` and the grand loop (3.2–3.3)**: define the sets of classes modulo `vL` and run Kashiwara's induction, which needs the tensor product theorem.
- **The tensor product theorem (2.3)**: Lemma 4.1 for abstract crystals and rank-one crystal bases are in place. What remains is to show that `L₁ ⊗ L₂` with `B₁ ⊗ B₂` is a crystal basis obeying Kashiwara's rule.
- **`Θ` on modules (7.5)**: the identities hold in `U ⊗ U` degree by degree. What remains is the action on `M ⊗ M'`, the operator identities there, and the bar involution `Ψ = Θ ∘ (ψ_M ⊗ ψ_(M'))`.
- **Classical tensor multiplicities (1.3)**: characters are multiplicative and determine modules, so what remains is to match the multiplicity of `V(ν)` in `V(λ) ⊗ V(μ)` with KacMoody's classical count and with paths.
- **The path family is closed (4.2)**: closedness of `{B_path(λ)}` remains; that of `{B(λ)}` needs 2.3 and 3.4.

<!--tauceti-status:v1 {"roadmap":"ModularCategoryCongruenceAndGalois","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"S_D = CS, Θ = T⁻¹, β_D = β_B∘ι and Gauss-sum identities (§0.1); all ordinary lifts (§0.2); generalized indicators and FS exponent (§0.3)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"signed-permutation G_σ, the square Galois law and the formula for G_(σ_a); only the diagonal word's representative independence exists","state":"partial"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"cebcd8656457b93a4c124e5d51fea5a29edaff9b62e6c3daebce8f82ff414416","roadmap":"ModularCategoryCongruenceAndGalois","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: ModularCategoryCongruenceAndGalois

This file documents the status of the ModularCategoryCongruenceAndGalois roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Nothing categorical has been proved yet. What exists is a small piece of the modular-group side: congruence subgroups are stable under the coordinate reflection, and the diagonal word behind the Galois-twist formula is now defined. The convention adapter, the ordinary lifts, the generalized indicators, the projective congruence theorem, the all-lift level bound N | n | 12N, cyclotomic rationality and the square Galois law have not begun.

### Notable definitions and infrastructure

- **The diagonal word**: [`modularDiagonalWord`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/DiagonalWord.html#TauCeti.modularDiagonalWord) is the word in s and t that reduces to diag(a, b) whenever ab ≡ 1. In any representation killing Γ(n), its value does not depend on the choice of inverse b ([`modularDiagonalWord_eq_of_Gamma_le_ker`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Modular/DiagonalWord.html#MonoidHom.modularDiagonalWord_eq_of_Gamma_le_ker)), and the reflection fixes it. This is the group-theoretic half of the Layer 4 formula for G_(σ_a).
- **Reflection and congruence kernels**: Γ(n) is fixed by g ↦ jgj⁻¹ ([`comap_conjJMulAut_Gamma`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Basic.html#CongruenceSubgroup.comap_conjJMulAut_Gamma)). Composing a representation with the reflection preserves every containment Γ(L) ≤ ker ρ, so it preserves the exact level ([`Gamma_le_ker_comp_conjJ_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Basic.html#MonoidHom.Gamma_le_ker_comp_conjJ_iff)). This lets the Dong–Lin–Ng action β_D and the supplier's action β_B = β_D ∘ ι be compared level by level once both exist.
- **Supplier matrices already in place**: the categorical [S-matrix](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/Modular/SMatrix.html#TauCeti.sMatrix) and the inverse-twist [T-matrix](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Braided/Modular/SMatrix.html#TauCeti.tMatrix), together with fusion-character identities, are owned elsewhere. The §0.1 adapter will be built on them. The level-comparison tools that Layer 2 consumes also exist: the Wohlfahrt-type [`Gamma_le_of_normal_of_T_pow_mem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Wohlfahrt.html#CongruenceSubgroup.Gamma_le_of_normal_of_T_pow_mem) and finite image from a congruence kernel.

### Roadmap coverage

Layer 0 is partial, and only in §0.1's modular-group clauses: ι-stability of Γ(L) and ι-invariance of the diagonal word modulo n are proved. The matrix conventions S_D = C S and Θ = T⁻¹ remain. So do the Gauss-sum relations (S_D Θ)³ = p₊ S_D² and S_D² = p₊p₋ C, the identity β_D = β_B ∘ ι, all of §0.2 (the lifts ρ_ζ,x) and all of §0.3 (generalized indicators, center modularity, the Frobenius–Schur exponent N = ord Θ). Layer 4 is partial only in the weakest sense: independence of the representative b has landed for the group word, but nothing about signed permutations or Galois conjugation has. Layers 1, 2, 3 and 5 are untouched. Searches for generalized indicators, a Frobenius–Schur exponent, the SL₂(ℤ/L) Schur multiplier, Γ(12) ≤ SL₂(ℤ)′ and cyclotomic entry witnesses found nothing.

## The frontier

- **The §0.1 convention adapter**: define S_D and Θ from the supplier's sMatrix and tMatrix, prove S_D = C S, Θ = T⁻¹ and β_D = β_B ∘ ι, and derive the three ordered Gauss-sum identities. This depends on the general-k Gauss-sum and S² = dim(A)·C identities from BraidedFusionAndModularData §3.3. The tree index shows only the S-matrix, the T-matrix and character identities there so far.
- **All ordinary lifts (§0.2)**: construct ρ_ζ,x for sixth roots ζ of p₊/p₋ and twelfth roots x, and prove that every lift has this form. It needs §0.1's relations first.
- **Generalized indicators and the exponent (§0.3)**: the operators E_(m,l), their power laws, the center modular action and FSexp(A) = ord(Θ_A). Nothing of this exists yet, and it is the main prerequisite of Layers 1 and 3.
- **Γ(12) in the commutator subgroup and the SL₂(ℤ/L) multiplier**: these are Layer 2's arithmetic inputs. Both are independent of the categorical layers and could be started now. Neither appears in the tree index.

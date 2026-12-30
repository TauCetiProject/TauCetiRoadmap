<!--tauceti-status:v1 {"roadmap":"KTheoryFiniteLocalFields","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"KU0(BG) = Z + C_G via the supplied completion theorem and the stable BGL conclusion of 0.1; Adams operations, Eilenberg-Moore, height-one realization, Burnside (0.2-0.5)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Merkurjev's U(E)[p]=0 in mixed characteristic; Izhboldin for general fields and the log Witt extension; motivic complexes of 3.0a; tame kernel vs Quillen K2(O)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"log de Rham-Witt complex of 5.2a and the FdV identity of 5.3; all of 5.1 and 5.4 onward","state":"partial"},{"id":"Layer 6","remaining":"completion exact sequence of 6.2; mixed-characteristic p-part of 6.10 and the Chern-map transfer; 6.3 onward","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"7f99965742a351428be5799979bf616a17feed86a8ffa386fab3f240e7bed24d","roadmap":"KTheoryFiniteLocalFields","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: KTheoryFiniteLocalFields

This file documents the status of the KTheoryFiniteLocalFields roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Moore's theorem on K₂ of a local field is proved in equal characteristic. In mixed characteristic it lacks only the absence of p-torsion in the norm-residue kernel. Around it, Layer 3's symbol calculus is essentially complete. Layers 0, 5 and 6 each have substantial pieces. Layers 1, 2, 4 and 7 have not begun.

### Named results

- **Moore's theorem in characteristic p**: for a local field K of characteristic p, K₂(K) is the [direct sum](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/Moore.html#TauCeti.SymbolGroup.isCompl_normResidueKernel_torsion_of_charP) of the uniquely divisible norm-residue kernel U(K) and its torsion. The norm-residue map [identifies that torsion with μ(K)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/Moore.html#TauCeti.SymbolGroup.bijective_normResidueHom_comp_subtype_torsion_of_charP).
- **U(K) is the divisible part of K₂(K)**: for every local field, U(K) is the [maximal divisible subgroup](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/MaxDivisible.html#TauCeti.SymbolGroup.maxDivisible_eq_normResidueKernel) and equals wK₂(K). As a result, K₂(K) ≅ Div ⊕ ℤ/w [noncanonically](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/MaxDivisible.html#TauCeti.SymbolGroup.nonempty_addEquiv_maxDivisible_prod_zmod).
- **The Bloch–Kato–Gabber theorem for p-rank at most one**: if [k : kᵖ] ≤ p, the differential symbol gives an [isomorphism Kₙᴹ(k)/p ≅ ν(n)](https://taucetiproject.org/docs/TauCeti/FieldTheory/MilnorK/DifferentialSymbol/Bijective.html#TauCeti.MilnorK.bijective_dlogModP_of_rank_le). Its [surjective half](https://taucetiproject.org/docs/TauCeti/FieldTheory/MilnorK/DifferentialSymbol/Surjective.html#TauCeti.MilnorK.surjective_dlogModP) holds for every field of characteristic p.
- **The tame decomposition of K₂**: K₂(K) is the [tame kernel plus a cyclic group of order q − 1](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/Tame/Boundary.html#TauCeti.SymbolGroup.isCompl_tameKernel_range_tameSection). This cyclic group is the image of the unique section of the tame boundary, and U(K) has [index #μ_(p^∞)(K)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/Tame/Kernel.html#TauCeti.SymbolGroup.relIndex_normResidueKernel_tameKernel) in the tame kernel.
- **Uncountability of Milnor K-groups**: every positive-degree Milnor K-group of an uncountable field is [uncountable](https://taucetiproject.org/docs/TauCeti/FieldTheory/MilnorK/AlgebraicIndependent.html#TauCeti.MilnorK.uncountable_degree), and this gives the uncountability of U(K).

### Notable definitions and infrastructure

- [Serre's map](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorK/Residue.html#Valuation.serreMap) and its rigidity give unique divisibility away from p without Layer 2's Quillen K-theory.
- The [completed representation ring](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/RepresentationRing/Completion/Basic.html#TauCeti.completedRepRing) splits as [ℤ × C_G](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/RepresentationRing/Completion/Basic.html#TauCeti.completedRepRingEquivProd) with C_G compact. Its towers have [vanishing lim¹](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/RepresentationRing/Completion/Tower.html#TauCeti.subsingleton_limOne_completedRepRingTower), which is the algebraic half of §0.1.
- The [modified Verschiebung](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/ModP/ModifiedVerschiebung.html#TauCeti.TruncatedWittVector.modifiedVerschiebung) and the [residue coefficient map](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/ModP/ResidueCoefficient.html#TauCeti.TruncatedWittVector.residueCoeffHom) give Wₙ(A)/p its [basis of size ne](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/ModP/DiscreteValuationRing.html#TauCeti.TruncatedWittVector.uniformizerBasis).

### Roadmap coverage

**Layer 0 is partial.**
- §0.0 is done.
- §0.1 has lim¹ vanishing for compact towers and the whole representation-ring side: finite I_G/I_G², compact C_G, the ℤ × C_G splitting and lim¹ for towers. It does not yet identify KU⁰(BG) with ℤ ⊕ C_G, and it lacks the stable BGL conclusion.
- §§0.2–0.5 are untouched.

**Layer 3 is partial.**
- §3.0 has the differential symbol, the Bloch–Kato–Gabber theorem for p-rank at most one, and surjectivity in general. It lacks injectivity and Izhboldin's theorem for general fields, and the logarithmic Witt extension.
- §3.0a has not begun.
- §§3.1–3.3 are done, except the comparison of the tame kernel with Quillen K₂(O).
- §3.4 is done away from p and in characteristic p. In mixed characteristic it has p-divisibility of U(E) but not U(E)[p] = 0.
- §3.5 is done in characteristic p. In mixed characteristic it has U = Div = wK₂ and the noncanonical splitting, but not the canonical torsion identification.

**Layer 5 is partial.**
- §5.2 has Dwork's criterion, the Teichmüller congruences and the Eisenstein presentation over a complete base. It also has the [Eisenstein polynomial over W(k)](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Eisenstein.html#TauCeti.WittVector.exists_minpoly_eq_X_pow_add_C_natCast_mul) for any W(k)-algebra structure onto the residue field.
- §5.3 is done, except the log-Witt identity FdVπ(a) = θ_K([π])ᵖda.
- §§5.1, 5.2a and 5.4 onward are untouched.

**Layer 6 is partial.**
- §6.2 has its Tate-module algebra.
- §6.10 has uncountability and unique divisibility of Kₙᴹ(E) for n ≥ 3 in characteristic p. In mixed characteristic it has divisibility and prime-to-p uniqueness. The Chern-map transfer to Quillen Kₙ is missing.
- §6.3 onward is untouched.

**Layers 1, 2, 4 and 7 are untouched.**

## The frontier

- **Moore's theorem in mixed characteristic (§3.4–3.5)**: what remains is Merkurjev's U(E)[p] = 0. With it, the canonical splitting and the torsion isomorphism follow as they did in characteristic p, and so does the p-part of §6.10. The roadmap's route goes through Merkurjev–Suslin, which needs §3.0a.
- **Izhboldin's theorem (§3.0)**: injectivity of Kₙᴹ(F)/p → ν(n) for fields of arbitrary p-rank, the length-ν logarithmic Witt extension, and Kₙᴹ(F)[p] = 0 in general.
- **KU⁰ of classifying spaces (§0.1)**: transport the completed-representation-ring results through the supplied completion theorem to KU⁰(BG) ≃ ℤ ⊕ C_G. Then take Gₙ = GLₙ(𝔽q) and apply the telescope Milnor sequence.
- **The logarithmic de Rham–Witt complex (§5.2a)**: the universal absolute log Witt complex and its filtration. This also unlocks the remaining §5.3 identity and §5.4.
- **K₂ of the integer ring (§3.3, §3.5)**: identify the tame kernel with Quillen K₂(O) through Layer 2's localization sequence.

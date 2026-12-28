<!--tauceti-status:v1 {"roadmap":"KTheoryFiniteLocalFields","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"KU0(BG) tower of 0.1 (finite I_G/I_G^s, compact C_G, lim1 for BGL_n); Adams operations, Eilenberg-Moore, height-one realization, Burnside transfer (0.2-0.5)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Izhboldin and the dlog isomorphism onto nu(n); motivic complexes; tame coordinate formula; p-part of U(E) divisibility; Moore's assembly","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"coefficient embedding W(k) -\u003e A for 5.2; log de Rham-Witt complex of 5.2a; all of 5.1 and 5.3 onward","state":"partial"},{"id":"Layer 6","remaining":"completion exact sequence of 6.2; p-part of 6.10 and the Chern-map transfer; 6.3 onward","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"7f99965742a351428be5799979bf616a17feed86a8ffa386fab3f240e7bed24d","roadmap":"KTheoryFiniteLocalFields","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: KTheoryFiniteLocalFields

This file documents the status of the KTheoryFiniteLocalFields roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The abelian-group algebra of §0.0 is complete. In Layer 3, the split norm-residue sequence 0 → U(E) → K₂(E) → μ(E) → 0 is proved, along with the uncountability of U(E) and its unique divisibility away from the residue characteristic. Moore's theorem still needs the p-primary part. Izhboldin's theorem has the differential side but not the comparison isomorphism. Layers 5 and 6 each have pieces in place. Layers 1, 2, 4 and 7 have not begun.

### Named results

- **The split norm-residue sequence**: for a local field E, the norm-residue map K₂(E) → μ(E) is onto. Its kernel U(E) gives an [exact sequence](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.exact_subtype_normResidueHom), which splits through η ↦ {η, x} for a well-chosen x ([`exists_normResidueHom_comp_eq_id`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.exists_normResidueHom_comp_eq_id)).
- **Unique divisibility of U(E) away from p**: if m is invertible in the residue field, multiplication by m is bijective on U(E) ([`bijective_nsmul_normResidueKernel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/Divisibility.html#TauCeti.SymbolGroup.bijective_nsmul_normResidueKernel)). The same holds for Kₙᴹ(E) when n ≥ 3 ([`bijective_nsmul_degree_of_isNonarchimedeanLocalField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/Divisibility.html#TauCeti.MilnorK.bijective_nsmul_degree_of_isNonarchimedeanLocalField)).
- **Uncountability of Milnor K-groups**: every positive-degree Milnor K-group of an uncountable field is uncountable ([`uncountable_degree`](https://taucetiproject.org/docs/TauCeti/FieldTheory/MilnorK/AlgebraicIndependent.html#TauCeti.MilnorK.uncountable_degree)). The proof uses the linear independence of symbols of algebraically independent units, and it shows that [U(E) is uncountable](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.uncountable_normResidueKernel).
- **Classification of divisible abelian groups**: a divisible abelian group is a direct sum of copies of ℚ and of ℚ_p/ℤ_p, with intrinsic multiplicities ([`exists_addEquiv_rat_padicQuotientSum`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Divisible/Padic.html#Module.Basis.exists_addEquiv_rat_padicQuotientSum)).
- **The Eisenstein presentation**: for a totally ramified extension A of a complete discrete valuation ring R, A ≅ R[X]/(φ), where φ is the Eisenstein minimal polynomial of a uniformizer ([`adjoinRootMinpolyEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/TotallyRamified.html#TauCeti.IsDiscreteValuationRing.adjoinRootMinpolyEquiv)).

### Notable definitions and infrastructure

- [Serre's map](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorK/Residue.html#Valuation.serreMap) sends Milnor K-theory of a valued field to Serre's algebra over the residue field, and it satisfies [rigidity modulo q](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorK/Rigidity.html#Valuation.serreMapModNEquiv) for henselian valuations. This is what let the prime-to-p divisibility of §3.4 bypass Layer 2's Quillen K-theory.
- The [maximal divisible subgroup](https://taucetiproject.org/docs/TauCeti/GroupTheory/Divisible/MaxDivisible.html#TauCeti.AddCommGroup.maxDivisible) comes with the stabilization criterion that Moore's assembly will use: if wA = (wk)A for every k ≠ 0, then wA = Div(A).
- The [inverse Cartier operator](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/InverseCartier.html#TauCeti.KaehlerDeRham.inverseCartier) and the [logarithmic forms](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/InverseCartier.html#TauCeti.KaehlerDeRham.logarithmicForms) ν(n) form the target of Izhboldin's comparison, and every differential symbol lands in ν(n).

### Roadmap coverage

**Layer 0 is partial.** §0.0 is done, including the completion of rank-t modules over the integers localized at p. §0.1 has only vanishing lim¹ for compact towers. §§0.2–0.5 are untouched.

**Layer 3 is partial.**
- §3.0 has dlog into ν(n) but lacks Kₙᴹ(F)/p ≅ ν_F(n) and Izhboldin's theorem.
- §3.0a has not begun.
- §§3.1 and 3.3 are done except for the comparison with K₂(O).
- §3.2's coordinate formula is open.
- §3.4 is done away from p.
- Of §3.5, only uncountability is done.

**Layer 5 is partial.** §5.2 has Dwork's criterion, the Teichmüller congruences and the Eisenstein presentation over a complete base with the same residue field. §5.2a and §5.3 onward are untouched.

**Layer 6 is partial.** It has the Tate-module algebra of §6.2, and §6.10 has uncountability of Kₙᴹ(E) and its unique divisibility away from p for n ≥ 3.

**Layers 1, 2, 4 and 7 are untouched.**

## The frontier

- **Divisibility of U(E) at p (§3.4)**: in characteristic p, Bass–Tate [p-divisibility](https://taucetiproject.org/docs/TauCeti/FieldTheory/MilnorK/PDivisible.html#TauCeti.MilnorK.surjective_nsmul_degree_of_rank_le) for fields with [F : Fᵖ] ≤ p is in the tree. What remains there is K₂(E)[p] = 0, which waits on Izhboldin. In mixed characteristic it needs Merkurjev–Suslin and Merkurjev's U(E)[p] = 0.
- **Moore's theorem (§3.5)**: once the p-part of §3.4 is in, what remains is the assembly K₂(E) = U(E) ⊕ μ(E) with U(E) = Div(K₂(E)). The Div side is ready from §0.0.
- **Izhboldin's theorem (§3.0)**: what remains is bijectivity of Kₙᴹ(F)/p → ν_F(n), then the logarithmic Witt extension, then the norm-obstruction induction for Kₙᴹ(F)[p] = 0.
- **The Eisenstein presentation over W(k) (§5.2)**: the presentation over a complete base is done. What remains is the coefficient embedding W(k) → A for a perfect residue field, and then the logarithmic de Rham–Witt complex of §5.2a.
- **Unique divisibility of Kₙᴹ(E) at p (§6.10)**: the prime-to-p case for n ≥ 3 is done. The p-part and the transfer to Quillen Kₙ(E) through the diagonal Chern map remain.

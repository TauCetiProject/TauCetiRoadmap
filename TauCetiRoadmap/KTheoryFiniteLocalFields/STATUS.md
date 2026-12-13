<!--tauceti-status:v1 {"roadmap":"KTheoryFiniteLocalFields","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rank-t coordinates in 0.0; KU0(BG) tower in 0.1; Adams operations, Eilenberg-Moore, height-one realization, Burnside transfer (0.2-0.5)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"dlog isomorphism onto nu(n) and Izhboldin; motivic complexes; tame coordinate formula; divisibility of U(E), Merkurjev, uncountability, Moore","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Eisenstein presentation in 5.2, log de Rham-Witt complex and all of 5.1, 5.3 onward","state":"partial"},{"id":"Layer 6","remaining":"the K-theory completion exact sequence of 6.2 and all of 6.3 onward","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"2493437dc5d9313e2946bff4990b47515e8fa97c771124162937cb8ff9e76a8c","roadmap":"KTheoryFiniteLocalFields","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: KTheoryFiniteLocalFields

This file documents the status of the KTheoryFiniteLocalFields roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The abelian-group algebra of §0.0 is essentially done. In Layer 3, the norm-residue side of Moore's theorem is in place: the exact, split sequence 0 → U(E) → K₂(E) → μ(E) → 0. So is the differential side of Izhboldin's theorem up to the comparison isomorphism. Neither headline theorem is proved yet. Layers 0, 5 and 6 each have one finished algebraic piece. Layers 1, 2, 4 and 7 have not begun.

### Named results

- **Classification of divisible abelian groups** — a divisible abelian group is a direct sum of copies of ℚ and of ℚ_p/ℤ_p, with intrinsic multiplicities given by the torsion-free quotient and the p-torsion ([`Module.Basis.exists_addEquiv_rat_padicQuotientSum`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Divisible/Padic.html#Module.Basis.exists_addEquiv_rat_padicQuotientSum)).
- **The stabilization criterion for the maximal divisible subgroup** — if wA = (wk)A for every k ≠ 0, then wA = Div(A) = ⋂ mA, and A ≅ Div(A) × ℤ/w when A/wA is cyclic of order w. ([`range_nsmul_eq_maxDivisible`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Divisible/MaxDivisible.html#TauCeti.AddCommGroup.range_nsmul_eq_maxDivisible), [`nonempty_addEquiv_maxDivisible_prod_zmod`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Divisible/MaxDivisible.html#TauCeti.AddCommGroup.nonempty_addEquiv_maxDivisible_prod_zmod)).
- **The split norm-residue sequence** — for a local field, the norm-residue map K₂(E) → μ(E) is onto, its kernel U(E) gives an [exact sequence](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.exact_subtype_normResidueHom), and η ↦ {η, x} is a section for a well-chosen x ([`exists_normResidueHom_comp_eq_id`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.exists_normResidueHom_comp_eq_id); TauCeti#53341).
- **Differential symbols are logarithmic** — in characteristic p, every dlog{u₁,…,uₙ} is a closed form whose class is fixed by the inverse Cartier operator, so the differential symbol maps Kₙᴹ into ν(n) in every degree ([`dlog_mem_logarithmicForms`](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorK/DifferentialSymbol.html#TauCeti.MilnorK.dlog_mem_logarithmicForms)). On K₁ its kernel is exactly p K₁ ([`dlog_eq_zero_iff_exists_nsmul_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorK/DifferentialSymbol.html#TauCeti.MilnorK.dlog_eq_zero_iff_exists_nsmul_eq)).
- **Dwork's criterion** — when the ring has a Frobenius lift, a sequence is a ghost sequence of a Witt vector of finite length exactly when the expected congruences hold ([`TruncatedWittVector.exists_ghostComponent_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Dwork.html#TruncatedWittVector.exists_ghostComponent_eq_iff)). Over p-torsion-free rings it detects divisibility by p ([`WittVector.natCast_dvd_iff_dvd_ghostComponent`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Dwork.html#WittVector.natCast_dvd_iff_dvd_ghostComponent)).

### Notable definitions and infrastructure

- The [norm-residue map](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.normResidueHom) descends the Hilbert symbol along the Matsumoto presentation. Changing the exponent from m to a divisor n composes it with the power map. Its [kernel U(E)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.normResidueKernel) contains wK₂(E), and is the group Moore's theorem identifies with Div(K₂(E)).
- The [inverse Cartier operator](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/InverseCartier.html#TauCeti.KaehlerDeRham.inverseCartier) is a ring map from forms to de Rham cohomology in characteristic p and is characterized uniquely. With the [logarithmic forms](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/InverseCartier.html#TauCeti.KaehlerDeRham.logarithmicForms) ν(n), it supplies the target of the comparison in Izhboldin's theorem.
- The [maximal divisible subgroup](https://taucetiproject.org/docs/TauCeti/GroupTheory/Divisible/MaxDivisible.html#TauCeti.AddCommGroup.maxDivisible) has the full §0.0 API.

### Roadmap coverage

**Layer 0 is partial.** §0.0 is done apart from the explicit rank-t coordinate statements T/p^νT ≅ (ℤ/p^ν)^t and T^∧ ≅ ℤ_p^t. §0.1 has only [vanishing lim¹ for compact towers](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/Tower/Compact.html#TauCeti.ModuleTower.subsingleton_limOne_of_compactSpace), and §§0.2–0.5 are untouched.

**Layer 3 is partial.**
- §3.0 has the inverse Cartier operator, ν(n) and dlog into ν(n). It lacks the isomorphism Kₙᴹ(F)/p ≅ ν_F(n), the length-ν extension and Izhboldin's theorem.
- §3.0a's cycle complexes have not begun.
- §3.1 and §3.3 are done: the map, exponent change, surjectivity, kernel, exact sequence and section. The exception is the comparison with the tame kernel K₂(O).
- §3.2's coordinate formula on K₂ and all of §§3.4–3.5 are open.

**Layer 5 is partial.** Only §5.2's Witt-vector congruences are in: Dwork's criterion, ghost divisibility, V(1) ≡ [−p], [−1] = −1 and additivity of p-th powers modulo p.

**Layer 6 is partial.** Only the Tate-module algebra of §6.2 is in.

**Layers 1, 2, 4 and 7 are untouched.**

## The frontier

- **Izhboldin's theorem (§3.0)**: dlog maps into ν_F(n) in every degree. What remains is to prove that Kₙᴹ(F)/p → ν_F(n) is bijective, then the logarithmic Witt extension, then the norm-obstruction induction for Kₙᴹ(F)[p] = 0. Suggested.lean's `milnor_no_p_torsion` lives on its own tensor-power carrier, so the landed Milnor ring must also be identified with that carrier.
- **Divisibility of U(E) (§3.4)**: the sequence is in place, but U(E) is not yet shown to be uniquely divisible. Away from p this needs Layer 2's rigidity, which is untouched. In characteristic p it needs Izhboldin and Bloch–Gabber–Kato. In mixed characteristic it needs Merkurjev–Suslin and Merkurjev's U(E)[p] = 0.
- **Moore's theorem (§3.5)**: after §3.4, what remains is uncountability of U(E) and the assembly K₂(E) = U(E) ⊕ μ(E) = Div ⊕ torsion.
- **Ramification data and log de Rham–Witt (§§5.2–5.2a)**: the Witt congruences are done. What remains of §5.2 is the Eisenstein presentation A ≃ W(k)[X]/(φ_K) over the coefficient lifting, followed by the universal absolute logarithmic de Rham–Witt complex.
- **The KU⁰(BG) tower (§0.1)**: the compact lim¹ lemma is ready. What remains is finiteness of I_G/I_G^s, compactness of C_G, KU⁰(BG) ≅ ℤ ⊕ C_G, and lim¹ KU⁰(BGLₙ(𝔽_q)) = 0.

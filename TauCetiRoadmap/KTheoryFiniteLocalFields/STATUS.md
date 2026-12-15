<!--tauceti-status:v1 {"roadmap":"KTheoryFiniteLocalFields","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"KU0(BG) tower of 0.1 (finite I_G/I_G^s, compact C_G, lim1 for BGL_n); Adams operations, Eilenberg-Moore, height-one realization, Burnside transfer (0.2-0.5)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"dlog isomorphism onto nu(n) and Izhboldin; motivic complexes; tame coordinate formula; divisibility of U(E), Merkurjev, uncountability, Moore","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"Eisenstein presentation in 5.2, log de Rham-Witt complex and all of 5.1, 5.3 onward","state":"partial"},{"id":"Layer 6","remaining":"the K-theory completion exact sequence of 6.2 and all of 6.3 onward","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"7f99965742a351428be5799979bf616a17feed86a8ffa386fab3f240e7bed24d","roadmap":"KTheoryFiniteLocalFields","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: KTheoryFiniteLocalFields

This file documents the status of the KTheoryFiniteLocalFields roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The abelian-group algebra of §0.0 is now complete, including the rank-t coordinates and completion lattice for torsion-free modules over the integers localized at p. In Layer 3 the norm-residue side of Moore's theorem is in place: the exact, split sequence 0 → U(E) → K₂(E) → μ(E) → 0. So is the differential side of Izhboldin's theorem, up to the comparison isomorphism. Neither headline theorem is proved yet. Layers 5 and 6 each have one finished algebraic piece. Layers 1, 2, 4 and 7 have not begun.

### Named results

- **Classification of divisible abelian groups**: a divisible abelian group is a direct sum of copies of ℚ and of ℚ_p/ℤ_p, and the multiplicities are intrinsic: they are given by the torsion-free quotient and the p-torsion ([`Module.Basis.exists_addEquiv_rat_padicQuotientSum`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Divisible/Padic.html#Module.Basis.exists_addEquiv_rat_padicQuotientSum)).
- **Completion of a rank-t module**: if T is p-torsion-free over the integers localized at p and T/pT has dimension t, then T^∧ ≅ ℤₚᵗ in coordinates given by lifts of a residue basis ([`Module.Basis.adicCompletionEquivPiPadicInt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/PadicInt/CompletionAtPrime.html#Module.Basis.adicCompletionEquivPiPadicInt)). The kernel of completion is exactly Div(T) ([`maxDivisible_eq_ker_adicCompletionOf`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Divisible/AdicCompletion.html#TauCeti.AddCommGroup.maxDivisible_eq_ker_adicCompletionOf)).
- **The split norm-residue sequence**: for a local field E, the norm-residue map K₂(E) → μ(E) is onto. Its kernel U(E) gives an [exact sequence](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.exact_subtype_normResidueHom), and η ↦ {η, x} is a section for a well-chosen x ([`exists_normResidueHom_comp_eq_id`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.exists_normResidueHom_comp_eq_id); TauCeti#53341).
- **Differential symbols are logarithmic**: in characteristic p, every dlog{u₁,…,uₙ} is a closed form whose class is fixed by the inverse Cartier operator. So the differential symbol maps Kₙᴹ into ν(n) in every degree ([`dlog_mem_logarithmicForms`](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorK/DifferentialSymbol.html#TauCeti.MilnorK.dlog_mem_logarithmicForms)).
- **Dwork's criterion**: when the ring has a Frobenius lift, a sequence is the ghost sequence of a Witt vector of finite length exactly when the expected congruences hold ([`TruncatedWittVector.exists_ghostComponent_eq_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Dwork.html#TruncatedWittVector.exists_ghostComponent_eq_iff)).

### Notable definitions and infrastructure

- The [norm-residue map](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.normResidueHom) descends the Hilbert symbol along the Matsumoto presentation. Its [kernel U(E)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/SymbolGroup.html#TauCeti.SymbolGroup.normResidueKernel) contains wK₂(E). Moore's theorem identifies this kernel with Div(K₂(E)).
- The [inverse Cartier operator](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/InverseCartier.html#TauCeti.KaehlerDeRham.inverseCartier) is characterized uniquely. Together with the [logarithmic forms](https://taucetiproject.org/docs/TauCeti/RingTheory/Kaehler/DeRham/InverseCartier.html#TauCeti.KaehlerDeRham.logarithmicForms) ν(n), it supplies the target of the comparison in Izhboldin's theorem.
- The [maximal divisible subgroup](https://taucetiproject.org/docs/TauCeti/GroupTheory/Divisible/MaxDivisible.html#TauCeti.AddCommGroup.maxDivisible) comes with the stabilization criterion that Moore's theorem needs: if wA = (wk)A for every k ≠ 0, then wA = Div(A) ([`range_nsmul_eq_maxDivisible`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Divisible/MaxDivisible.html#TauCeti.AddCommGroup.range_nsmul_eq_maxDivisible)).

### Roadmap coverage

**Layer 0 is partial.** §0.0 is done. §0.1 has only [vanishing lim¹ for compact towers](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/Tower/Compact.html#TauCeti.ModuleTower.subsingleton_limOne_of_compactSpace), and §§0.2–0.5 are untouched.

**Layer 3 is partial.**
- §3.0 has the inverse Cartier operator, ν(n) and dlog into ν(n). It lacks the isomorphism Kₙᴹ(F)/p ≅ ν_F(n), the length-ν extension and Izhboldin's theorem.
- §3.0a's cycle complexes have not begun.
- §§3.1 and 3.3 are done, except for the comparison with the tame kernel K₂(O).
- §3.2's coordinate formula and all of §§3.4–3.5 are open.

**Layer 5 is partial.** Only §5.2's Witt-vector congruences are in.

**Layer 6 is partial.** Only the Tate-module algebra of §6.2 is in.

**Layers 1, 2, 4 and 7 are untouched.**

## The frontier

- **Izhboldin's theorem (§3.0)**: what remains is bijectivity of Kₙᴹ(F)/p → ν_F(n), then the logarithmic Witt extension, then the norm-obstruction induction for Kₙᴹ(F)[p] = 0. Suggested.lean's `milnor_no_p_torsion` lives on its own tensor-power carrier, so the Milnor ring that has landed must also be identified with that carrier.
- **Divisibility of U(E) (§3.4)**: U(E) is not yet shown to be uniquely divisible. Away from p this needs Layer 2's prime-to-p splitting, which is untouched. In characteristic p it needs Izhboldin and Bloch–Gabber–Kato, and in mixed characteristic it needs Merkurjev–Suslin and Merkurjev's U(E)[p] = 0.
- **Moore's theorem (§3.5)**: after §3.4, what remains is uncountability of U(E) and the assembly K₂(E) = U(E) ⊕ μ(E) = Div ⊕ torsion. The Div side of the assembly is ready from §0.0.
- **Ramification data and log de Rham–Witt (§§5.2–5.2a)**: what remains of §5.2 is the Eisenstein presentation A ≃ W(k)[X]/(φ_K), followed by the universal absolute logarithmic de Rham–Witt complex.
- **The KU⁰(BG) tower (§0.1)**: the compact lim¹ lemma is ready. What remains is finiteness of I_G/I_G^s, compactness of C_G, KU⁰(BG) ≅ ℤ ⊕ C_G and lim¹ KU⁰(BGLₙ(𝔽_q)) = 0.

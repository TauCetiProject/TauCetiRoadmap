<!--tauceti-status:v1 {"roadmap":"KTheoryFiniteLocalFields","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"KU0(BG) = Z + C_G and the stable BGL conclusion of 0.1; Adams operations, Eilenberg-Moore, height-one realization (0.2-0.4); Burnside module of 0.5","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Merkurjev's U(E)[p]=0 in mixed characteristic; Izhboldin for general fields; motivic complexes and general Merkurjev-Suslin (3.0a); tame kernel vs Quillen K2(O)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"log de Rham-Witt complex of 5.2a, FdV identity of 5.3, rest of 5.4, the module hW of 5.5; 5.1 and 5.6 onward","state":"partial"},{"id":"Layer 6","remaining":"completion exact sequence of 6.2; dyadic case of 6.3; mixed-characteristic p-part of 6.10 and the Chern-map transfer; 6.4 onward","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"7f99965742a351428be5799979bf616a17feed86a8ffa386fab3f240e7bed24d","roadmap":"KTheoryFiniteLocalFields","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: KTheoryFiniteLocalFields

This file documents the status of the KTheoryFiniteLocalFields roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Moore's theorem on K₂ of a local field is proved in equal characteristic. In mixed characteristic only Merkurjev's theorem that the norm-residue kernel has no p-torsion is missing. Layers 0, 3, 5 and 6 are partial, and Layers 1, 2, 4 and 7 have not begun.

### Named results

- **Moore's theorem in characteristic p** — for a local field K of characteristic p, K₂(K) is the [direct sum](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/Moore.html#TauCeti.SymbolGroup.isCompl_normResidueKernel_torsion_of_charP) of the uncountable, uniquely divisible kernel U(K) and its torsion, and the norm-residue map [identifies that torsion with μ(K)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/Moore.html#TauCeti.SymbolGroup.bijective_normResidueHom_comp_subtype_torsion_of_charP).
- **U(K) is the divisible part of K₂(K)** — for every local field, U(K) is the [maximal divisible subgroup](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/MaxDivisible.html#TauCeti.SymbolGroup.maxDivisible_eq_normResidueKernel) and equals wK₂(K). Hence K₂(K) ≅ Div ⊕ μ(K) [with the norm-residue map as second coordinate](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/MaxDivisible.html#TauCeti.SymbolGroup.exists_addEquiv_maxDivisible_prod_rootsOfUnity).
- **Tate's local isomorphism** — for a local field K and n invertible in K, the Galois symbol [K₂(K)/n → H²(G_K, μₙ^⊗2) is bijective](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/NormResidueSymbol/GaloisSymbol.html#TauCeti.galoisSymbolMod_two_bijective_of_isNonarchimedeanLocalField). It is the local input §3.4 needs.
- **The Bloch–Kato–Gabber theorem for p-rank at most one** — if [k : kᵖ] ≤ p, the differential symbol gives an [isomorphism Kₙᴹ(k)/p ≅ ν(n)](https://taucetiproject.org/docs/TauCeti/FieldTheory/MilnorK/DifferentialSymbol/Bijective.html#TauCeti.MilnorK.bijective_dlogModP_of_rank_le). Its [surjective half](https://taucetiproject.org/docs/TauCeti/FieldTheory/MilnorK/DifferentialSymbol/Surjective.html#TauCeti.MilnorK.surjective_dlogModP) holds for every field of characteristic p.
- **Merkurjev–Suslin when K₂/p = 0** — if every finite extension of F has p-power degree and K₂(F) is p-divisible, the Galois symbol on K₂(F)/p is [bijective](https://taucetiproject.org/docs/TauCeti/FieldTheory/GaloisCohomology/GaloisSymbol/PSpecial.html#TauCeti.galoisSymbolMod_two_bijective_of_surjective_nsmul).

### Notable definitions and infrastructure

- [Serre's map](https://taucetiproject.org/docs/TauCeti/RingTheory/MilnorK/Residue.html#Valuation.serreMap) and its rigidity give unique divisibility away from p without Layer 2's Quillen K-theory.
- The [completed representation ring](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/RepresentationRing/Completion/Basic.html#TauCeti.completedRepRing) splits as ℤ × C_G with C_G compact, and its towers have vanishing lim¹: the algebraic half of §0.1.
- The [modified Verschiebung](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/ModP/ModifiedVerschiebung.html#TauCeti.TruncatedWittVector.modifiedVerschiebung) gives Wₙ(A)/p its basis of size ne. With the [twisted derivation F^m d](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/GhostDerivation.html#Derivation.ghostDeriv), it supplies Layer 5's basic operators.

### Roadmap coverage

**Layer 0 is partial.** §0.0 is done. §0.1 has the representation-ring side but not KU⁰(BG) ≅ ℤ ⊕ C_G or the stable BGL conclusion. §0.5 has only the [graph-coset classification](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupAction/RightFreeBiset.html#TauCeti.exists_equiv_quotient_partialGraph_iff) of right-free bisets; the Burnside module A(G,H) was not found. §§0.2–0.4 are untouched.

**Layer 3 is partial.**
- §3.0 has the differential symbol, Bloch–Kato–Gabber for p-rank at most one, and surjectivity in general. Injectivity passes to rational function fields, but Izhboldin's theorem for general fields and the logarithmic Witt extension are missing.
- §3.0a has only the cubical cycle complex in degree zero; the motivic comparison has not begun.
- §§3.1–3.3 are done, except the comparison of the tame kernel with Quillen K₂(O).
- §3.4 is done away from p and in characteristic p. In mixed characteristic it has p-divisibility of U(E) but not U(E)[p] = 0.
- §3.5 is done in characteristic p. In mixed characteristic it has U = Div = wK₂ and a splitting along the norm-residue map, but not the canonical torsion identification.

**Layer 5 is partial.**
- §5.2 is done, including the Eisenstein presentation over W(k).
- §5.3 is done, except the identity FdVπ(a) = θ_K([π])ᵖda.
- §5.4 has the residue sequence, the relative module over W(k) as cyclic on dlog π, and the tame criterion. It lacks the absolute module, unique divisibility of ωⁱ for i ≥ 2, and the base-change criterion.
- §5.5 has the twisted derivation but not the module hWₙω.
- §§5.1, 5.2a and 5.6 onward are untouched.

**Layer 6 is partial.** §6.2 has only its Tate-module algebra. §6.3 is done for odd primes, with [w_i(F) = (q^|i| − 1) times its p-primary part](https://taucetiproject.org/docs/TauCeti/NumberTheory/Cyclotomic/WInvariant/LocalField.html#TauCeti.wInvariant_eq_mul_natCard_primary_ringChar), but the dyadic case is missing. §6.10 has uncountability and unique divisibility in characteristic p, and divisibility with prime-to-p uniqueness in mixed characteristic. It lacks the Chern-map transfer. §6.4 onward is untouched.

**Layers 1, 2, 4 and 7 are untouched.**

## The frontier

- **Moore's theorem in mixed characteristic (§§3.4–3.5)**: only Merkurjev's U(E)[p] = 0 remains. The canonical splitting, the torsion isomorphism and the p-part of §6.10 would follow as in characteristic p.
- **Izhboldin's theorem (§3.0)**: injectivity of Kₙᴹ(F)/p → ν(n) for arbitrary p-rank, the length-ν log Witt extension, and Kₙᴹ(F)[p] = 0.
- **Merkurjev–Suslin in general (§3.0a)**: only the case K₂/p = 0 is proved. The roadmap's route needs the motivic complexes and the norm-residue comparison.
- **The logarithmic de Rham–Witt complex (§5.2a)**: the universal absolute log Witt complex and its filtration. It also unlocks the §5.3 identity and hWₙω of §5.5.
- **KU⁰ of classifying spaces (§0.1)**: transport the completed-representation-ring results through the supplied completion theorem to KU⁰(BG) ≅ ℤ ⊕ C_G, then apply the telescope Milnor sequence to GLₙ(𝔽q).

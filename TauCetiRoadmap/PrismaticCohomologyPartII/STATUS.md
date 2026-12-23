<!--tauceti-status:v1 {"roadmap":"PrismaticCohomologyPartII","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 3","remaining":"twist invertibility, Frobenius, base change; flat transfer of transversality; general twists (3.7, 3.9, 3.11); derived Nygaard theory, decalage, Leta, completion","state":"partial"},{"id":"Layer 4","remaining":"everything, starting from the Cartier-Witt stack and quasi-coherent complexes on it","state":"untouched"},{"id":"Layer 5","remaining":"Laurent q-integers, q-PD pairs and envelopes, framed q-de Rham complexes, and all q-crystalline comparisons","state":"partial"}],"readme_sha":"1a349828309b3ba5f840df88ef9bc614cf53df97630d280881f6d0e310c8e9f6","roadmap":"PrismaticCohomologyPartII","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: PrismaticCohomologyPartII

This file documents the status of the PrismaticCohomologyPartII roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 has its ring-level foundations: transversal prisms with their ideals I_r, now including completeness, and the Nygaard filtration with its divided Frobenius. The Breuil–Kisin twist of a transversal prism is defined but lacks invertibility and Frobenius. Layer 5 has its q-integers and q-divided powers. All derived and cohomological statements are unbegun, as is the whole of Layer 4.

### Named results

- **The Breuil–Kisin twist of a transversal prism** — [A{1}](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/BKTwist/Transversal.html#TauCeti.Prism.IsTransversal.twist) = lim I_r/I_r² along the divided transitions c_r has surjective projections, a universal lifting property and [no p-torsion](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/BKTwist/Transversal.html#TauCeti.Prism.IsTransversal.isSMulRegular_twist). Over the q-de Rham prism the classes of [p^r]_q give [an element of it](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/BKTwist/Transversal.html#TauCeti.Prism.IsTransversal.qIntegerTwist).
- **Completeness of a transversal prism** — A is [complete and separated for the ideals I_r](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Transversal/Complete.html#TauCeti.Prism.IsTransversal.isCompleteFiltration_Ir) and [for the ideals φ(I_r)A](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Transversal/Complete.html#TauCeti.Prism.IsTransversal.isCompleteFiltration_map_Ir), so A = lim A/I_r = lim A/φ(I_r)A (Bhatt–Lurie §2.2).
- **The divided cotangent transitions** — for a transversal prism, the inclusion I_(r+1)/I_(r+1)² → I_r/I_r² is p times a [surjection c_r](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Transversal.html#TauCeti.Prism.IsTransversal.cotangentTransition_surjective). [Its kernel](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Transversal.html#TauCeti.Prism.IsTransversal.ker_cotangentTransition) gives I_(r+1)/I_r·I_(r+1) ≅ I_r/I_r². It rests on p-regularity of [A/I_r](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Transversal.html#TauCeti.Prism.IsTransversal.isLeftRegular_natCast_quotient_Ir) and on [I_r being the intersection](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Transversal.html#TauCeti.Prism.IsTransversal.Ir_eq_iInf) of the φ^s(I)A.
- **Good filtrations are Nygaard** — a family of ideals that starts at B and satisfies φ(M^i) ⊆ d^i·B [is the Nygaard filtration exactly when](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/GoodFiltration.html#TauCeti.Prismatic.Nygaard.eq_fil_iff_grDividedFrobeniusOfLE_injective) the divided Frobenius is injective on every graded piece. This is the ring-level core of §3.3.
- **The calculus of q-divided powers** — γ(x) = φ(x)/[p]_q − δ(x) satisfies the [sum rule](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDividedPower.html#TauCeti.QCrys.gamma_add) and the [product rule](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDividedPower.html#TauCeti.QCrys.gamma_mul), and it [reduces to pγ(x) = x^p at q = 1](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDividedPower.html#TauCeti.QCrys.natCast_mul_gamma_of_eq_one).

### Notable definitions and infrastructure

- The [Nygaard filtration](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Nygaard.html#TauCeti.Prismatic.Nygaard.fil) Fil^i_N B = φ⁻¹(J^i) is defined for any endomorphism and ideal. Its [divided Frobenius](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Nygaard.html#TauCeti.Prismatic.Nygaard.dividedFrobenius) φ/d^i [embeds each graded piece](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Nygaard.html#TauCeti.Prismatic.Nygaard.grDividedFrobenius_injective) into B/d.
- The [Frobenius product ideals I_r](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FrobeniusIdeal.html#TauCeti.Prismatic.BKTwist.Ir) satisfy [I_r = ([p^r]_q)](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FrobeniusIdeal.html#TauCeti.Prismatic.BKTwist.Ir_span_qInteger) over the q-de Rham prism. They feed both the twist and its q-de Rham generator.
- [Quotients of derived-complete modules](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Quotient.html#TauCeti.IsDerivedComplete.quotient_of_fg) by finitely generated submodules are derived complete, and [filtrations inside the powers of an ideal](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/CompleteFiltration.html#TauCeti.IsDerivedComplete.isCompleteFiltration_of_le_pow) are complete. Together they turn derived completeness into honest inverse limits.

### Roadmap coverage

- **Layer 3 is partial.**
  - §3.1 is done at the ring level, apart from its quasiregular-semiperfectoid specialisation. §3.3 has only the criterion above.
  - §3.6 is nearly done. It has p-regularity of A/I_r and of each A/φ^k(I)A, product equals intersection, φ^r(I)A ∩ I_r = I_(r+1), c_r with its kernel, J_r = I_rB under maps, and completeness. I_r mod p = I^((p^r−1)/(p−1)) is proved for principal I, and only as an inclusion in general. Flat transfer of transversality is not established.
  - §3.8 has the limit, its projections, lifting, extensionality and p-torsion-freeness. It lacks ker π_r = I_r·A{1} (only one inclusion is proved), invertibility, Frobenius and base change.
  - §3.10 has only the oriented divided Frobenius.
  - The rest of Layer 3 is untouched: décalage, the key case, §§3.7, 3.9 and 3.11, relative Nygaard theory, the Lη_I factorisation, and completion.
- **Layer 4 is untouched.**
- **Layer 5 is partial.** §5.1 is done except for the Laurent q-integers, and §5.0 has only the polynomial q-derivative. q-PD pairs, envelopes and all comparisons are untouched.

These results are stated under `TauCeti.Prism.IsTransversal`, not under the README's `Prismatic.BKTwist.transversal*` names.

## The frontier

- **Invertibility of the transversal twist (§3.8)** — A{1} is p-torsion-free, and A is now complete for the I_r. What remains is ker π_r = I_r·A{1}, invertibility via A{1}/p (Bhatt–Lurie Proposition 2.2.12), Frobenius from φ*I_r ≃ I⁻¹I_(r+1), and base change.
- **The q-de Rham generator (§3.11)** — show that the [p^r]_q element generates A{1} and that φ(e) = [p]_q⁻¹e. This needs invertibility and Frobenius from the item above.
- **Close out §3.6** — prove that flat prism maps preserve transversality and faithfully flat ones reflect it, and that I_r mod p equals the power of I for non-principal I. Flat and faithfully flat prism maps are already defined, and §3.7 needs these facts.
- **Transversal approximation and general twists (§§3.7, 3.9)** — prismification and the sifted category of transversal prisms over a prism come first. Only then can A{n} and the twisted divided Frobenius of §3.10 be stated.
- **q-PD pairs (§5.2)** and **Cartier–Witt geometry (Layer 4)** — q-PD pairs are the next Layer 5 step. Layer 4 waits on generalized Cartier divisors and on quasi-coherent complexes on stacks.

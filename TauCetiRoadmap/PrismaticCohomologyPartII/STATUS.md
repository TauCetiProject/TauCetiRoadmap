<!--tauceti-status:v1 {"roadmap":"PrismaticCohomologyPartII","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 3","remaining":"invertibility, Frobenius, base change of the transversal twist; twists of general prisms (3.7, 3.9, 3.11); all derived Nygaard theory, decalage, Leta, completion","state":"partial"},{"id":"Layer 4","remaining":"everything, starting from the Cartier-Witt stack and quasi-coherent complexes on it","state":"untouched"},{"id":"Layer 5","remaining":"Laurent q-integers, q-PD pairs and envelopes, framed q-de Rham complexes, and all q-crystalline comparisons","state":"partial"}],"readme_sha":"c77b03b46309961b2233ffb02ba9347232a6ac24c3dff3f5cac4ce0ec623ad4a","roadmap":"PrismaticCohomologyPartII","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: PrismaticCohomologyPartII

This file documents the status of the PrismaticCohomologyPartII roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two Layer 3 pieces are in place at the ring level: the theory of transversal prisms, and the Nygaard filtration with its divided Frobenius. The Breuil–Kisin twist of a transversal prism is defined but lacks invertibility and Frobenius. Layer 5 has its q-integers and q-divided powers. All derived and cohomological statements are unbegun, as is the whole of Layer 4.

### Named results

- **The Breuil–Kisin twist of a transversal prism** — [A{1}](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/BKTwist/Transversal.html#TauCeti.Prism.IsTransversal.twist) = lim I_r/I_r² along the divided transitions c_r has surjective projections and a universal lifting property, and it [has no p-torsion](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/BKTwist/Transversal.html#TauCeti.Prism.IsTransversal.isSMulRegular_twist). Over the q-de Rham prism the classes of [p^r]_q give [an element of it](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/BKTwist/Transversal.html#TauCeti.Prism.IsTransversal.qIntegerTwist).
- **The divided cotangent transitions** — for a transversal prism, the inclusion I_(r+1)/I_(r+1)² → I_r/I_r² is p times a [surjection c_r](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Transversal.html#TauCeti.Prism.IsTransversal.cotangentTransition_surjective). [Its kernel](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Transversal.html#TauCeti.Prism.IsTransversal.ker_cotangentTransition) gives I_(r+1)/I_r·I_(r+1) ≅ I_r/I_r² (Bhatt–Lurie §2.2). This rests on p-regularity of [A/I_r](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Transversal.html#TauCeti.Prism.IsTransversal.isLeftRegular_natCast_quotient_Ir) and on [I_r being the intersection](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Transversal.html#TauCeti.Prism.IsTransversal.Ir_eq_iInf) of the φ^s(I)A.
- **The divided Frobenius embeds the Nygaard graded pieces** — for a nonzerodivisor d, φ_i = φ/d^i induces an [injective map](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Nygaard.html#TauCeti.Prismatic.Nygaard.grDividedFrobenius_injective) gr^i_N B → B/d.
- **Good filtrations are Nygaard** — a family of ideals that starts at B and satisfies φ(M^i) ⊆ d^i·B [is the Nygaard filtration exactly when](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/GoodFiltration.html#TauCeti.Prismatic.Nygaard.eq_fil_iff_grDividedFrobeniusOfLE_injective) the divided Frobenius is injective on every graded piece. This is the ring-level core of §3.3.
- **The calculus of q-divided powers** — γ(x) = φ(x)/[p]_q − δ(x) satisfies the [sum rule](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDividedPower.html#TauCeti.QCrys.gamma_add) and the [product rule](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDividedPower.html#TauCeti.QCrys.gamma_mul), and it [reduces to pγ(x) = x^p at q = 1](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDividedPower.html#TauCeti.QCrys.natCast_mul_gamma_of_eq_one).

### Notable definitions and infrastructure

- The [Nygaard filtration](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Nygaard.html#TauCeti.Prismatic.Nygaard.fil) Fil^i_N B = φ⁻¹(J^i) is defined for any endomorphism and ideal. On a perfect prism it is [the e-adic filtration](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Nygaard.html#TauCeti.Prismatic.Nygaard.fil_span_singleton_of_ringEquiv).
- The [Frobenius product ideals I_r](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FrobeniusIdeal.html#TauCeti.Prismatic.BKTwist.Ir) satisfy [I_r = ([p^r]_q)](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FrobeniusIdeal.html#TauCeti.Prismatic.BKTwist.Ir_span_qInteger) over the q-de Rham prism. They feed both the twist and its q-de Rham generator.
- The [polynomial q-derivative](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/QDerivative.html#Polynomial.qDerivative) ∇_q has the twisted Leibniz rule. It is the polynomial case of the q-de Rham differentials of §5.0.

### Roadmap coverage

- **Layer 3 is partial.**
  - §3.1 is done at the ring level, apart from its quasiregular-semiperfectoid specialisation.
  - §3.3 has only the ring-level criterion above.
  - §3.6 has the following in place: p-regularity of A/I_r and of each A/φ^k(I)A, product equals intersection, φ^r(I)A ∩ I_r = I_(r+1), and c_r with its kernel. Not established here: A = lim A/I_r, I_r mod p = I^((p^r−1)/(p−1)), and flat descent of transversality.
  - §3.8 has the limit, its projections, lifting, extensionality and p-torsion-freeness. It lacks ker π_r = I_r·A{1} (only one inclusion is proved), invertibility, Frobenius and base change.
  - §3.10 has only the oriented divided Frobenius.
  - The rest of Layer 3 is untouched: décalage, the key case, §§3.7, 3.9 and 3.11, relative Nygaard theory, the Lη_I factorisation, and completion.
- **Layer 4 is untouched.**
- **Layer 5 is partial.**
  - §5.1 is done except for the Laurent q-integers.
  - §5.0 has only the polynomial q-derivative.
  - q-PD pairs, envelopes and all comparisons are untouched.

These results are stated under `TauCeti.Prism.IsTransversal`, not under the README's `Prismatic.BKTwist.transversal*` names.

## The frontier

- **Finish the transversal twist (§3.8)** — what remains is ker π_r = I_r·A{1}, invertibility of A{1} (via A{1}/p, Bhatt–Lurie Proposition 2.2.12), the Frobenius from φ*I_r ≃ I⁻¹I_(r+1), and base change along transversal prism maps.
- **The q-de Rham generator (§3.11)** — show that the [p^r]_q element generates A{1} and that φ(e) = [p]_q⁻¹e. This needs invertibility and Frobenius from the item above.
- **Close out §3.6** — prove completeness A = lim A/I_r, the reduction of I_r modulo p, and that flat maps preserve transversality and faithfully flat maps reflect it. Flatness is needed for §3.7.
- **Transversal approximation and general twists (§§3.7, 3.9)** — prismification and the sifted category of transversal prisms over a prism come first. Only then can A{n} and the twisted divided Frobenius of §3.10 be stated.
- **q-PD pairs (§5.2)** and **Cartier–Witt geometry (Layer 4)** — q-PD pairs are the next Layer 5 step. Layer 4 waits on generalized Cartier divisors (SchemeAndStackFoundations §1.21) and on quasi-coherent complexes on stacks.

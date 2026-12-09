<!--tauceti-status:v1 {"roadmap":"PrismaticCohomologyPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 3","remaining":"BK twists A{1} and A{n} (3.7-3.9), cotangent transitions for I_r, and all derived Nygaard theory: decalage, relative filtration, L-eta factorisation, completion","state":"partial"},{"id":"Layer 4","remaining":"everything, starting from the Cartier-Witt stack and quasi-coherent complexes on it","state":"untouched"},{"id":"Layer 5","remaining":"Laurent q-integers, q-PD pairs and envelopes, framed q-de Rham complexes, and all q-crystalline comparisons","state":"partial"}],"readme_sha":"c77b03b46309961b2233ffb02ba9347232a6ac24c3dff3f5cac4ce0ec623ad4a","roadmap":"PrismaticCohomologyPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: PrismaticCohomologyPartII

This file documents the status of the PrismaticCohomologyPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The underived ring-level foundations have started in two places: the Nygaard filtration and divided Frobenius of a ring with an endomorphism (Layer 3), and the q-integers and q-divided powers (Layer 5). The Breuil–Kisin twists, all derived and cohomological statements, and the whole of the absolute theory on the Cartier–Witt stack (Layer 4) have not begun.

### Named results

- **The divided Frobenius embeds the Nygaard graded pieces** — for a nonzerodivisor d, the divided Frobenius φ_i = φ/d^i induces an [injective map](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Nygaard.html#TauCeti.Prismatic.Nygaard.grDividedFrobenius_injective) from gr^i_N B to B/d. The README's check of §3.10 is proved at the ring level.
- **The Nygaard filtration of a perfect prism** — when φ is an automorphism with φ(e) = d, the Nygaard filtration of (d) is [the e-adic filtration](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Nygaard.html#TauCeti.Prismatic.Nygaard.fil_span_singleton_of_ringEquiv), Fil^i = (e^i).
- **The ideals I_r over the q-de Rham prism** — if φ(q) = q^p and I = ([p]_q), then [I_r = ([p^r]_q)](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FrobeniusIdeal.html#TauCeti.Prismatic.BKTwist.Ir_span_qInteger), and [[p^{r+1}]_q ≡ p[p^r]_q modulo I_r²](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FrobeniusIdeal.html#TauCeti.Prismatic.BKTwist.qInteger_pow_succ_sub_mem_Ir_sq). This congruence gives the compatible system that will generate the q-de Rham Breuil–Kisin twist.
- **Transversal prisms are p-torsion-free** — a prism whose quotient A/I has no p-torsion [has none itself](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Prism.html#TauCeti.Prism.IsTransversal.isLeftRegular_natCast) (Bhatt–Lurie, Remark 2.1.7). The proof uses a [derived Nakayama lemma](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/DerivedComplete/Module.html#TauCeti.IsDerivedComplete.subsingleton_of_smul_top_eq_top) for finitely generated ideals.
- **The calculus of q-divided powers** — on N(D) = φ⁻¹([p]_q D) the operation γ(x) = φ(x)/[p]_q − δ(x) satisfies the [sum rule](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDividedPower.html#TauCeti.QCrys.gamma_add) and the [product rule](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDividedPower.html#TauCeti.QCrys.gamma_mul), and specialises to [pγ(x) = x^p at q = 1](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDividedPower.html#TauCeti.QCrys.natCast_mul_gamma_of_eq_one). The congruence [δ([p]_q) ≡ 1 modulo [p]_q](https://taucetiproject.org/docs/TauCeti/RingTheory/DeltaRing/QDividedPower.html#TauCeti.QCrys.delta_pAnalog_sub_one_mem) is also proved.

### Notable definitions and infrastructure

- The [Nygaard filtration](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Nygaard.html#TauCeti.Prismatic.Nygaard.fil) Fil^i_N B = φ⁻¹(J^i) is defined for any ring endomorphism and ideal. It is the object that the Nygaard completion and syntomic complexes of the next part are built on.
- The [Frobenius product ideals I_r](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FrobeniusIdeal.html#TauCeti.Prismatic.BKTwist.Ir) come with their recursions, functoriality, and reductions modulo p for a Frobenius lift. They are the raw material for A{1} = lim I_r/I_r².
- The [polynomial q-derivative](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/QDerivative.html#Polynomial.qDerivative) ∇_q has the twisted Leibniz rule, the chain rule for X ↦ X^m, and ∇_1 = derivative. This is the polynomial case of the q-de Rham differentials in §5.0.

### Roadmap coverage

- **Layer 3 is partial.**
  - §3.1 is done at the ring level, apart from its quasiregular-semiperfectoid specialisation. The intersection of the steps is computed only under the hypothesis that the powers of J meet in zero.
  - §3.6 has the definitions and basic laws. It still lacks p-regularity of A/I_r, the equality of I_r with the intersection (only one inclusion is proved), and the cotangent transitions.
  - §3.10 has the oriented divided Frobenius, but not its intrinsic, twisted, or derived forms.
  - Everything else in Layer 3 is untouched: décalage, the key case, the relative Nygaard filtration, the Lη_I factorisation, the de Rham comparison, Nygaard completion, and the twists of §§3.7–3.9 and 3.11.
- **Layer 4 is untouched.**
- **Layer 5 is partial.**
  - §5.1 is done except for the Laurent q-integers.
  - §5.0 has only its polynomial q-derivative.
  - q-PD pairs, envelopes, q-crystalline cohomology, and every comparison theorem are untouched.

## The frontier

- **Finish transversal prisms (§3.6)** — prove that A/I_r is p-regular, that I_r is the intersection of the φ^s(I)A, and that the cotangent inclusion is p times a map c_r. Transversality is currently defined as `TauCeti.Prism.IsTransversal`, not under the README's `Prismatic.BKTwist` name.
- **The Breuil–Kisin twist of a transversal prism (§3.8)** — define A{1} as the limit of I_r/I_r² along the c_r, with its projections, invertibility and Frobenius. This depends on the item above.
- **Twists of arbitrary prisms (§§3.7, 3.9)** — this needs prismification and approximation by transversal prisms first. Only then can the twisted divided Frobenius of §3.10 be stated.
- **q-PD pairs and their envelopes (§5.2)** — with γ and its ideal-closure lemma in place, the next Layer 5 step is the q-PD pair notion. The Laurent extension of the q-integers in §5.1 is also still open.
- **Cartier–Witt geometry (Layer 4)** — this rests on the generalized Cartier divisors that SchemeAndStackFoundations §1.21 supplies, and on quasi-coherent complexes on stacks.

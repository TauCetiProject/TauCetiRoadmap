<!--tauceti-status:v1 {"roadmap":"AInfCohomology","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer AI.0","remaining":"ker θ_r = (ξ_r), the (μ) intersection, flatness of ℤ_p[[T]] → A_inf, coherence of W_r(O_C), the Witt almost ideal","state":"partial"},{"id":"Layer AI.1","remaining":"décalage along invertible ideals, derived Lη, monoidality, Bockstein, completion, base change and Koszul targets","state":"partial"},{"id":"Layer AI.2","state":"unassessed"},{"id":"Layer AI.3","state":"unassessed"},{"id":"Layer AI.4","state":"unassessed"},{"id":"Layer AI.5","state":"unassessed"},{"id":"Layer AI.6","state":"unassessed"},{"id":"Layer AI.7","state":"unassessed"}],"readme_sha":"471ae624eb3fa7e9af3bd7dd38be7ec8ac4baf307ada2dc1aa1d925b2a900870","roadmap":"AInfCohomology","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: AInfCohomology

This file documents the status of the AInfCohomology roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** AI.0.1 is done: it gives the cyclotomic coefficients `μ`, `ξ` and `ξ̃`, and principal generators for `ker θ` and `ker θ̃`. The rest of AI.0 is partial. It has the finite products `ξ_r`, a flatness criterion and coherence of `W_r` in characteristic `p`, but not the finite Witt kernels or coherence of `W_r(O_C)`. Décalage (AI.1) has only scattered pieces. No work on AI.2–AI.7 appears in the evidence available here.

### Named results

- **The cyclotomic generators of Fontaine's kernels** — on the valuation ring of a complete perfectoid field, `ker θ = (ξ)` with `ξ = Σ_{j<p} [ε^{1/p}]^j` ([`PreTilt.ker_fontaineTheta_eq_span_xi`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Period.html#PreTilt.ker_fontaineTheta_eq_span_xi)). The shifted map has `ker(θ ∘ φ⁻¹) = (ξ̃)` ([`PreTilt.ker_fontaineThetaShifted_one_eq_span_xiTilde`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Period.html#PreTilt.ker_fontaineThetaShifted_one_eq_span_xiTilde)). This is BMS1, Example 3.16 and Proposition 3.17.
- **Regularity of the integral periods** — `(p, μ)`, `(p, ξ)`, `(p, ξ̃)` and `(p, ξ_r)` are regular sequences in `A_inf` ([`PreTilt.isRegular_natCast_mu`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Regular.html#PreTilt.isRegular_natCast_mu), [`PreTilt.isRegular_natCast_xiLevel`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Regular.html#PreTilt.isRegular_natCast_xiLevel)).
- **Coherence of truncated Witt vectors in characteristic `p`** — if `A` is a coherent perfect ring of characteristic `p`, then every `W_n(A)` is coherent ([`TruncatedWittVector.isCoherentRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Truncated/Coherent.html#TruncatedWittVector.isCoherentRing)). This is the characteristic-`p` case of BMS1, Proposition 3.24. Bézout domains are coherent ([`IsBezout.isCoherentRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Coherent/Bezout.html#IsBezout.isCoherentRing)), so the result covers `W_r(O_C^♭)`.
- **Coherence from Artin–Rees and two charts** — suppose `f` is regular, `(f)` has the Artin–Rees property, and `R[1/f]` and `R/f` are coherent. Then `R` is coherent ([`TauCeti.IsCoherentRing.of_isArtinRees`](https://taucetiproject.org/docs/TauCeti/RingTheory/Coherent/ArtinRees.html#TauCeti.IsCoherentRing.of_isArtinRees)). This is BMS1, Lemma 3.27.
- **Flatness from flatness modulo one element** — let `R` be noetherian and `M` an `x`-adically complete `R`-module on which `x` is a nonzerodivisor. Then `M` is flat if and only if `M/xM` is flat over `R/(x)` ([`Module.flat_quotSMulTop_iff_flat_of_isAdicComplete`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/AdicComplete.html#Module.flat_quotSMulTop_iff_flat_of_isAdicComplete)). This is BMS1, Remark 4.31.

### Notable definitions and infrastructure

- **The cyclotomic periods and their finite Frobenius products**: [`TauCeti.Perfectoid.mu`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Period.html#TauCeti.Perfectoid.mu), [`TauCeti.Perfectoid.xi`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Period.html#TauCeti.Perfectoid.xi) and `ξ_r = ∏_{j<r} φ^{−j}(ξ)` ([`TauCeti.Perfectoid.xiLevel`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Level.html#TauCeti.Perfectoid.xiLevel)). These are the generators the finite Witt kernel theorems need. A parallel copy of these elements lives under `TauCeti.WittVector` ([`TauCeti.WittVector.cyclotomicXi`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Cyclotomic.html#TauCeti.WittVector.cyclotomicXi)), so later layers will have to settle on one normalization.
- **Witt quotients of perfect rings**: for a perfect ring `A`, `W(A)/(p^n) ≅ W_n(A)` ([`WittVector.quotientPPowEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Truncated/Basic.html#WittVector.quotientPPowEquiv)). It came with the result that coherence of `R/(f)` passes to every `R/(f^n)` for a nonzerodivisor `f`.
- **Principal décalage composition**: décalage by `f` followed by décalage by `g` is naturally isomorphic to décalage by `fg` ([`CochainComplex.principalDecalageMulIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Decalage/PrincipalComposition.html#CochainComplex.principalDecalageMulIso)). This is the principal case of the AI.1.2 composition law.

### Roadmap coverage

- **AI.0 is partial.**
  - **AI.0.1** is done.
  - **AI.0.2** has the finite products, the regular pairs, the containment `(μ) ⊆ (ξ_r)` and the Remark 4.31 flatness criterion. It lacks the finite maps `θ_r` with their Verschiebung compatibility, `ker θ_r = (ξ_r)`, the intersection theorem for `(μ)`, and flatness of `ℤ_p[[T]] → A_inf` itself.
  - **AI.0.3** has the square-zero and Artin–Rees coherence lemmas, and coherence of `W_r` over coherent perfect rings of characteristic `p`. It lacks Artin–Rees under a bounded isogeny, coherence of `W_r(O_C)`, the Witt almost ideal, the polynomial decomposition and the absence of almost-zero sections.
- **AI.1 is partial.** It has principal décalage and its composition law; the extent of AI.1.1 coverage is not established here.
- **AI.2 through AI.7** have nothing in the available evidence. Earlier reports covered only recent work, so these are unassessed rather than untouched.

## The frontier

- **Coherence of `W_r(O_C)` (AI.0.3)** — the tilt side is now covered. For the mixed-characteristic ring, what remains is Artin–Rees under a bounded isogeny (BMS1, Lemma 3.28) and the induction on `r` through the two-chart lemma.
- **Flat cyclotomic power-series specialization (AI.0.2)** — the criterion is in place. It remains to apply it to `T ↦ [ε^{1/p^j}] − 1`, using flatness of `𝔽_p[[T]] → O_C^♭` modulo `p`, then deduce faithfulness from locality.
- **Finite Witt kernels (AI.0.2)** — the targets are `ker θ_r = (ξ_r)` and `ker θ̃_r = (ξ̃_r)`. Both wait on the finite Fontaine maps of PerfectoidQuotients §0.2 and the kernel theorem of CrystallineCohomology §CR.4.4.
- **Infinite Witt specialization kernel (AI.0.2)** — what remains is the reverse inclusion: the ideals `(ξ_r)` intersect in `(μ)` (BMS1, Lemma 3.23). Only `(μ) ⊆ (ξ_r)` is proved ([`TauCeti.Perfectoid.span_mu_le_span_xiLevel`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Level.html#TauCeti.Perfectoid.span_mu_le_span_xiLevel)).
- **Décalage along an invertible ideal (AI.1.2)** — the composition law beyond the principal case, and the derived functor `Lη_I`. Every later layer applies `Lη_μ`.

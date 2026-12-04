<!--tauceti-status:v1 {"roadmap":"AInfCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer AI.0","remaining":"finite Witt kernels ker θ_r = (ξ_r), the (μ) intersection, flat ℤ_p[[T]] → A_inf, coherence of W_r(O_C), the Witt almost ideal","state":"partial"},{"id":"Layer AI.1","remaining":"décalage along invertible ideals, derived Lη, monoidality, Bockstein, completion, base change and Koszul targets","state":"partial"},{"id":"Layer AI.2","state":"unassessed"},{"id":"Layer AI.3","state":"unassessed"},{"id":"Layer AI.4","state":"unassessed"},{"id":"Layer AI.5","state":"unassessed"},{"id":"Layer AI.6","state":"unassessed"},{"id":"Layer AI.7","state":"unassessed"}],"readme_sha":"8c9fcc7b020b98902a7819566cc0aa1c538a275ad1e898213bd556af9f3e9cd9","roadmap":"AInfCohomology","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: AInfCohomology

This file documents the status of the AInfCohomology roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The cyclotomic coefficients of AI.0.1 are done: `μ`, `ξ`, `ξ̃` and the principal generators of `ker θ` and `ker θ̃`. The rest of AI.0 is partial: the finite products `ξ_r`, the regular pairs and the general coherence lemmas are in, but the finite Witt kernels and coherence of `W_r(O_C)` are not. Décalage (AI.1) has only scattered pieces. No work on Breuil–Kisin–Fargues modules, `AΩ`, its specializations or Breuil–Kisin cohomology (AI.2–AI.7) appears in the evidence available here.

### Named results

- **The cyclotomic generator of Fontaine's kernel** — on the valuation ring of a complete perfectoid field, `ker θ = (ξ)` with `ξ = Σ_{j<p} [ε^{1/p}]^j` ([`PreTilt.ker_fontaineTheta_eq_span_xi`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Period.html#PreTilt.ker_fontaineTheta_eq_span_xi)). This is Bhatt–Morrow–Scholze, Example 3.16 and Proposition 3.17. It is also proved for perfectoid Tate rings ([`ker_fontaineTheta_eq_span_cyclotomicXi`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Basic.html#TauCeti.Huber.IsRingOfIntegralElements.ker_fontaineTheta_eq_span_cyclotomicXi)).
- **The kernel of the shifted Fontaine map** — `ker(θ ∘ φ⁻¹) = (ξ̃)` with `ξ̃ = φ(ξ)` ([`PreTilt.ker_fontaineThetaShifted_one_eq_span_xiTilde`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Period.html#PreTilt.ker_fontaineThetaShifted_one_eq_span_xiTilde)). All four of the roadmap's normalization checks are proved: `θ(μ) = 0`, `θ(ξ̃) = p`, `θ̃(μ) = ζ_p − 1` and `θ̃(ξ̃) = 0`.
- **Regularity of the integral periods** — `(p, μ)`, `(p, ξ)`, `(p, ξ̃)` and `(p, ξ_r)` are regular sequences in `A_inf` ([`PreTilt.isRegular_natCast_mu`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Regular.html#PreTilt.isRegular_natCast_mu), [`PreTilt.isRegular_natCast_xiLevel`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Regular.html#PreTilt.isRegular_natCast_xiLevel)).
- **Coherence from Artin–Rees and two charts** — if `f` is regular, `(f)` has the Artin–Rees property, and `R[1/f]` and `R/f` are coherent, then `R` is coherent ([`TauCeti.IsCoherentRing.of_isArtinRees`](https://taucetiproject.org/docs/TauCeti/RingTheory/Coherent/ArtinRees.html#TauCeti.IsCoherentRing.of_isArtinRees)). This is Bhatt–Morrow–Scholze, Lemma 3.27. The Artin–Rees lemma for noetherian rings ([`Ideal.isArtinRees_of_isNoetherianRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/ArtinRees.html#Ideal.isArtinRees_of_isNoetherianRing)) and coherence of square-zero extensions ([`TauCeti.IsCoherentRing.of_sq_eq_bot`](https://taucetiproject.org/docs/TauCeti/RingTheory/Coherent/SquareZero.html#TauCeti.IsCoherentRing.of_sq_eq_bot)) come with it.
- **Composition of principal décalage** — décalage by `f` followed by décalage by `g` is naturally isomorphic to décalage by `fg` when both act injectively ([`CochainComplex.principalDecalageMulIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/Decalage/PrincipalComposition.html#CochainComplex.principalDecalageMulIso)).

### Notable definitions and infrastructure

- **The finite Frobenius products** `ξ_r = ∏_{j<r} φ^{−j}(ξ)` ([`TauCeti.Perfectoid.xiLevel`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Level.html#TauCeti.Perfectoid.xiLevel)) and `ξ̃_r` ([`TauCeti.Perfectoid.xiTildeLevel`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Level.html#TauCeti.Perfectoid.xiTildeLevel)). Their recursions, the factorization `μ = ξ_r · φ^{−r}(μ)` and the nonzerodivisor property are proved. These are the elements the finite Witt kernel theorems of AI.0.2 need.
- **The cyclotomic periods** [`TauCeti.Perfectoid.mu`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Period.html#TauCeti.Perfectoid.mu) and [`TauCeti.Perfectoid.xi`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Period.html#TauCeti.Perfectoid.xi), defined without division in the Witt ring. A second, parallel set of the same elements lives under `TauCeti.WittVector` ([`TauCeti.WittVector.cyclotomicXi`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Cyclotomic.html#TauCeti.WittVector.cyclotomicXi)), so later layers will have to settle on one normalization.
- **Free modules over valuation rings**: a finitely generated torsion-free module over any valuation ring is free ([`Module.free_of_finite_of_isTorsionFree_of_valuationRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/ValuationRing/Free.html#Module.free_of_finite_of_isTorsionFree_of_valuationRing)). This is one of the AI.1.3 inputs to monoidality of décalage over a valuation ring.

### Roadmap coverage

AI.0 is partial:

- **AI.0.1** (cyclotomic periods and the shifted map) is done.
- **AI.0.2** has the finite products, the regular pairs, and the containment of `μ` in every `(ξ_r)`. It lacks:
  - the finite Fontaine maps `θ_r` with their Verschiebung compatibility,
  - `ker θ_r = (ξ_r)`,
  - the intersection of the `(ξ_r)` being `(μ)`,
  - flatness of `ℤ_p[[T]] → A_inf`.
- **AI.0.3** has the square-zero and Artin–Rees coherence lemmas. It lacks:
  - Artin–Rees under a bounded isogeny,
  - coherence of `W_r(O_C)` and `W_r(O_C^♭)`,
  - the Witt almost ideal,
  - the polynomial decomposition.

AI.1 is partial. A principal décalage of complexes already existed before this report and was extended with the principal composition law; how much of AI.1.1 that earlier code covers is not established here. AI.2 through AI.7 have nothing in this report's evidence. This is the first report and only covers recent work, so they are recorded as unassessed rather than untouched.

## The frontier

- **Finite Witt kernels (AI.0.2)** — `ker θ_r = (ξ_r)` and `ker θ̃_r = (ξ̃_r)`. The products and their regularity are in place. Both theorems wait on the finite Fontaine maps `θ_r` from PerfectoidQuotients §0.2 and on the kernel theorem of CrystallineCohomology §CR.4.4.
- **Infinite Witt specialization kernel (AI.0.2)** — the reverse inclusion: the intersection of the ideals `(ξ_r)` is `(μ)` (BMS1 Lemma 3.23). Only `(μ) ⊆ (ξ_r)` is proved ([`TauCeti.Perfectoid.span_mu_le_span_xiLevel`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Level.html#TauCeti.Perfectoid.span_mu_le_span_xiLevel)).
- **Coherence of `W_r(O_C)` (AI.0.3)** — the two-chart and square-zero lemmas are ready. What remains is Artin–Rees under a bounded isogeny and the induction on `r` (BMS1 Proposition 3.24).
- **Décalage along an invertible ideal (AI.1.2)** — the composition law beyond the principal case, and the derived functor `Lη_I`. Every later layer applies `Lη_μ`.
- **Diagonal presentations and Fitting ideals over valuation rings (AI.1.3)** — torsion finitely presented modules are known to be cokernels of square matrices ([`TauCeti.IsQuadraticallyPresented.of_isTorsion`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ValuationRing.html#TauCeti.IsQuadraticallyPresented.of_isTorsion)). The full cyclic decomposition and the multiplicativity of `Fitt_0` are still open.

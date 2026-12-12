<!--tauceti-status:v1 {"roadmap":"AInfCohomology","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer AI.0","remaining":"ker θ_r = (ξ_r), the (μ) intersection, coherence of W_r(O_C), Tor independence, the Witt almost ideal, polynomial decomposition","state":"partial"},{"id":"Layer AI.1","remaining":"décalage along invertible ideals, derived Lη, monoidality, Bockstein, completion, base change, Koszul products and continuous cochains","state":"partial"},{"id":"Layer AI.2","state":"unassessed"},{"id":"Layer AI.3","state":"unassessed"},{"id":"Layer AI.4","state":"unassessed"},{"id":"Layer AI.5","state":"unassessed"},{"id":"Layer AI.6","state":"unassessed"},{"id":"Layer AI.7","state":"unassessed"}],"readme_sha":"c4522765f41651cc74e046cf28ae51db1cd947795ac37ba938cb0fca160d66fa","roadmap":"AInfCohomology","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: AInfCohomology

This file documents the status of the AInfCohomology roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** AI.0.1 is done, and AI.0.2 now has its flatness theorem: the cyclotomic map `ℤ_p[[T]] → A_inf` is faithfully flat. The finite Witt kernels and coherence of `W_r(O_C)` are still missing. AI.1 is partial: it has principal décalage with its composition law and the décalage of Koszul complexes. Nothing for AI.2–AI.7 appears in the evidence available here.

### Named results

- **Faithful flatness of the cyclotomic specialization**: for a primitive root system `ε`, the map `ℤ_p[[T]] → A_inf`, `T ↦ [ε^{1/p^j}] − 1`, is faithfully flat over any `p`-adically complete domain, including `O_C` ([`PreTilt.IsPrimitiveRootSystem.faithfullyFlat_of_apply_X_eq_mu`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/PowerSeries.html#PreTilt.IsPrimitiveRootSystem.faithfullyFlat_of_apply_X_eq_mu)). It follows from BMS1, Remark 4.31 ([`Module.flat_quotSMulTop_iff_flat_of_isAdicComplete`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/AdicComplete.html#Module.flat_quotSMulTop_iff_flat_of_isAdicComplete)).
- **The cyclotomic generators of Fontaine's kernels**: on the valuation ring of a complete perfectoid field, `ker θ = (ξ)` and `ker(θ ∘ φ⁻¹) = (ξ̃)` ([`PreTilt.ker_fontaineTheta_eq_span_xi`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Period.html#PreTilt.ker_fontaineTheta_eq_span_xi), [`PreTilt.ker_fontaineThetaShifted_one_eq_span_xiTilde`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Period.html#PreTilt.ker_fontaineThetaShifted_one_eq_span_xiTilde)). This is BMS1, Example 3.16 and Proposition 3.17.
- **Décalage of Koszul complexes**: this is BMS1, Lemma 7.9. If one operator divides `f`, then `η_f` of the Koszul complex is acyclic ([`TauCeti.exactAt_principalDecalage_koszulCochainComplex`](https://taucetiproject.org/docs/TauCeti/RingTheory/KoszulComplex/Decalage.html#TauCeti.exactAt_principalDecalage_koszulCochainComplex)). If `f` divides every operator, then `η_f K(f h_i) ≅ K(h_i)` ([`TauCeti.principalDecalageKoszulCochainComplexIso`](https://taucetiproject.org/docs/TauCeti/RingTheory/KoszulComplex/Decalage.html#TauCeti.principalDecalageKoszulCochainComplexIso)). Both are proved with module coefficients.
- **Coherence of truncated Witt vectors in characteristic `p`**: if `A` is a coherent perfect ring of characteristic `p`, every `W_n(A)` is coherent ([`TruncatedWittVector.isCoherentRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Truncated/Coherent.html#TruncatedWittVector.isCoherentRing)). Valuation rings are coherent, so this covers `W_r(O_C^♭)`.
- **Coherence from Artin–Rees and two charts**: if `f` is regular, `(f)` has the Artin–Rees property, and `R[1/f]` and `R/f` are coherent, then `R` is coherent ([`TauCeti.IsCoherentRing.of_isArtinRees`](https://taucetiproject.org/docs/TauCeti/RingTheory/Coherent/ArtinRees.html#TauCeti.IsCoherentRing.of_isArtinRees)). This is BMS1, Lemma 3.27.

### Notable definitions and infrastructure

- **Bounded power torsion** ([`TauCeti.HasBoundedPowTorsion`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/BoundedPowTorsion.html#TauCeti.HasBoundedPowTorsion)) asks that one power of `f` kill all `f`-power torsion in every finitely generated module. It implies Artin–Rees, holds for `f`-adically separated valuation rings, and transfers in both directions along a bounded isogeny ([`TauCeti.hasBoundedPowTorsion_algebraMap_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/BoundedPowTorsion.html#TauCeti.hasBoundedPowTorsion_algebraMap_iff)). This does the work of BMS1, Lemma 3.28 for the mixed-characteristic coherence argument.
- **The Koszul cochain complex of commuting endomorphisms** ([`TauCeti.koszulCochainComplex`](https://taucetiproject.org/docs/TauCeti/RingTheory/KoszulComplex/CochainComplex.html#TauCeti.koszulCochainComplex)) is `ℤ`-indexed, so it feeds directly into principal décalage. Its cohomology is killed by `f` whenever some operator divides `f` among commuting endomorphisms ([`TauCeti.smul_homology_koszulCochainComplex_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/KoszulComplex/CochainComplex.html#TauCeti.smul_homology_koszulCochainComplex_eq_zero)).
- **The cyclotomic periods and their finite Frobenius products** `μ`, `ξ` and `ξ_r` ([`TauCeti.Perfectoid.xiLevel`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Level.html#TauCeti.Perfectoid.xiLevel)). These are the generators the finite Witt kernel theorems need. A parallel copy under `TauCeti.WittVector` still has to be reconciled with them.

### Roadmap coverage

- **AI.0 is partial.**
  - **AI.0.1** is done.
  - **AI.0.2** has the finite products, the regular pairs, the containment `(μ) ⊆ (ξ_r)` and now the faithfully flat cyclotomic specialization. It lacks the finite maps `θ_r` and the kernels `ker θ_r = (ξ_r)`, and the intersection theorem for `(μ)` is not proved.
  - **AI.0.3** has the coherence lemmas through Artin–Rees and coherence of `W_r` in characteristic `p`. It also has the bounded-isogeny transfer, in its bounded-power-torsion form. It lacks coherence of `W_r(O_C)`, Tor independence, the polynomial decomposition, the Witt almost ideal and the absence of almost-zero sections.
- **AI.1 is partial.** It has:
  - principal décalage and its composition law;
  - the criterion that `η_f C` is exact in degree `n` exactly when `f` kills `Hⁿ(C)`;
  - the Koszul complex and Lemma 7.9 in AI.1.7.

  It lacks décalage along invertible ideals and derived `Lη`, monoidality, the Bockstein complex, completion and base change, and the Koszul product and continuous-cochain targets.
- **AI.2 through AI.7** have nothing in the available evidence. Earlier reports covered only recent work, so these layers are unassessed rather than untouched.

## The frontier

- **Coherence of `W_r(O_C)` (AI.0.3)**: the inputs are now in place. These are the two-chart Artin–Rees lemma, bounded power torsion over valuation rings and its transfer along bounded isogenies, and the characteristic-`p` case. What remains is the induction on `r` that assembles them.
- **Infinite Witt specialization kernel (AI.0.2)**: the ideals `(ξ_r)` intersect in `(μ)` (BMS1, Lemma 3.23). Only `(μ) ⊆ (ξ_r)` is proved ([`TauCeti.Perfectoid.span_mu_le_span_xiLevel`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Cyclotomic/Level.html#TauCeti.Perfectoid.span_mu_le_span_xiLevel)).
- **Finite Witt kernels (AI.0.2)**: `ker θ_r = (ξ_r)` and `ker θ̃_r = (ξ̃_r)`. Both wait on the finite Fontaine maps of PerfectoidQuotients §0.2 and the kernel theorem of CrystallineCohomology §CR.4.4.
- **Koszul décalage with complex coefficients (AI.1.7)**: the README states Lemma 7.9 for `M ⊗ K(g_i)` with `M` a complex of `f`-torsion-free modules, but only the module case is proved. The cone description and the Koszul product formulas are also open.
- **Décalage along an invertible ideal (AI.1.2)**: this needs the composition law beyond the principal case and the derived functor `Lη_I`. Every later layer applies `Lη_μ`.

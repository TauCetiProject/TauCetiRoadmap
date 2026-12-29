<!--tauceti-status:v1 {"roadmap":"LocalUniformization","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944","ts":"2026-12-27T20:23:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.3 beyond real valuations: the trdeg term, the reductions and the equality clauses; §0.4 comparison; §0.5 centres on integral schemes","state":"partial"},{"id":"Layer 1","remaining":"§1.1 quotient statement and expansion lemma; §1.2 monomial valuations; §1.3 order valuation and Sally's theorem","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"314f584e9dcc70c21f2d31c649e47aba32a0d49ce814fdc9b194e9d652203e40","roadmap":"LocalUniformization","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
# Status: LocalUniformization

This file documents the status of the LocalUniformization roadmap up until `d89d081` (2026-12-27T20:23:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** In Layer 0, domination and composites (§0.1) and height against rational rank (§0.2) are done. The Abhyankar inequality for local rings (§0.3) is proved only for real valuations, and without its residue term. §§0.4–0.5 are open. In Layer 1 the tree has only the polynomial structure of the associated graded ring. Layers 2–7 have not begun.

### Named results

- **Domination descends along a composite** — this is Novacoski–Spivakovsky, Lemma 2.3. If a composite `W ∘ U` dominates `R` and `W` is centred at `p`, then `U ∩ κ(p)` dominates `R/p` ([`ValuationSubring.Dominates.comap_dominates_quotient`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Dominates.html#ValuationSubring.Dominates.comap_dominates_quotient)). In addition, `W` dominates the localization at its centre.
- **Rational rank of a real valuation is at most the dimension** — a valuation with archimedean value group that dominates a Noetherian local ring `R` has rational rank at most `dim R`. This is the base case of the roadmap's route to §0.3 ([`ValuationSubring.Dominates.rank_valueGroup_le_ringKrullDim`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Dominates/RationalRank.html#ValuationSubring.Dominates.rank_valueGroup_le_ringKrullDim)).
- **Height is at most rational rank** — the Krull dimension of a valuation ring is bounded by the rank over ℤ of its value group ([`ValuationSubring.ringKrullDim_le_rank_valueGroup`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/RationalRank.html#ValuationSubring.ringKrullDim_le_rank_valueGroup)).
- **Additivity of rational rank** — the composite `W ∘ V̄` has rational rank `rr(Γ_W) + rr(Γ_V̄)` ([`ValuationSubring.rank_valueGroup_comapResidue`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/RationalRank.html#ValuationSubring.rank_valueGroup_comapResidue)). The same additivity holds along a coarsening, for the convex kernel.
- **Polynomial growth of the Hilbert–Samuel function** — for a Noetherian local ring `A`, `ℓ(A/𝔪ⁿ⁺¹)` is eventually bounded by a polynomial of degree at most `dim A`. This supplies the length bound in the counting argument above ([`TauCeti.exists_natDegree_le_ringKrullDim_and_eventually_localQuotientHilbertSamuel_bot_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/HilbertSamuel.html#TauCeti.exists_natDegree_le_ringKrullDim_and_eventually_localQuotientHilbertSamuel_bot_le)).

### Notable definitions and infrastructure

- **Domination** — the roadmap's `Dominates V R` predicate. A dominating valuation [always exists](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Dominates.html#ValuationSubring.exists_dominates), and the predicate matches Mathlib's order on local subrings. It is what §0.3, §0.5 and the local blow-ups of Layer 2 are stated with ([`ValuationSubring.Dominates`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Dominates.html#ValuationSubring.Dominates)).
- **The dimension inequality** — Cohen's inequality (Stacks 10.113.1) is the input to §0.3's reduction for transcendental residue extensions. The previous snapshot did not find it, but it is in the tree ([`Ideal.height_add_trdeg_residueField_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/KrullDimension/DimensionInequality.html#Ideal.height_add_trdeg_residueField_le)).
- **The associated graded ring of a regular local ring is a polynomial ring** — this is the first statement of §1.1, and the input to well-definedness of monomial valuations in §1.2 ([`TauCeti.IsRegularLocalRing.associatedGradedEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/AssociatedGraded.html#TauCeti.IsRegularLocalRing.associatedGradedEquiv)).

### Roadmap coverage

**Layer 0 is partial.** §0.1 and §0.2 are done. §0.3 has only the real-valuation bound `rr(Γ_V) ≤ dim R`. Three parts of it are still missing:
- the residue transcendence-degree term;
- the reductions through transcendental residue extensions and through composites;
- the equality clauses: a free value group, a finitely generated residue field, and the lexicographic case.

Searches of the tree found nothing for §0.4 (comparison with the function-field inequality) or §0.5 (centres of local subrings on integral schemes).

**Layer 1 is partial.** For a regular local ring, `gr_𝔪 R` is a polynomial ring, and it is a domain. Still missing are:
- the statement for a prime generated by part of the parameters;
- the expansion lemma with unit coefficients;
- the monomial valuations of §1.2 (the tree has only a natural-weight monomial valuation on power series);
- the order valuation and Sally's theorem.

**Layers 2–7 are untouched.** The tree index has nothing for local blow-ups along a valuation, any form of local uniformization, Perron transforms, positive bases, quasi-monomial valuations, or the reduction to height one.

## The frontier

- **The Abhyankar inequality for local rings (§0.3)** — `rr(Γ_V) + trdeg(κ_V/κ_R) ≤ dim R` in general, and the equality clauses. The real-valuation base case, the composite lemma of §0.1, additivity from §0.2 and the dimension inequality are all available, so what remains is the induction. The equality case also needs the graded-ring count and DefectOfValuedFields §8.1.
- **Centres on integral schemes (§0.5)** — existence of a centre on an affine open, uniqueness on a separated scheme, and the affine local-ring bijection. It needs only §0.1 and Mathlib.
- **Expansions with unit coefficients (§1.1)** — the expansion lemma, and nonvanishing of the lowest-degree part of an admissible expansion. The polynomial structure of `gr_𝔪 R` that this rests on is already in the tree.
- **Monomial valuations (§1.2)** — existence, uniqueness and minimality of `val_{y,α}` for real weights in every residue characteristic. This waits on the §1.1 expansions.
- **Local blow-ups (§2.1)** — `IsLocalBlowup`, and its identification with the chart of a blow-up at the centre of `V`. Now that domination exists, nothing in Layer 0 blocks it.

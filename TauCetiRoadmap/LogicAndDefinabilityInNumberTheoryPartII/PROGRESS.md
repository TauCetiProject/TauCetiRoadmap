# Progress log: LogicAndDefinabilityInNumberTheoryPartII

An append-only record of what landed on the LogicAndDefinabilityInNumberTheoryPartII roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"0b1025e39408c105428c00f45752dcdde92b716f","prs":[53306],"roadmap":"LogicAndDefinabilityInNumberTheoryPartII","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## LogicAndDefinabilityInNumberTheoryPartII: 2026-12-04 to 2026-12-05 (`0b1025e` to `2b41f50`)

The roadmap's basic invariant now exists. The [Kronecker dimension](https://taucetiproject.org/docs/TauCeti/FieldTheory/KroneckerDimension.html#TauCeti.kroneckerDimension) of a field is its transcendence degree over the prime subfield, plus one in characteristic zero, so finite fields have dimension 0, ℚ and 𝔽_q(t) have dimension 1, and ℚ(s, t) has dimension 3. It takes values in cardinals, comes with lemmas unfolding it [in characteristic zero](https://taucetiproject.org/docs/TauCeti/FieldTheory/KroneckerDimension.html#TauCeti.kroneckerDimension_of_ringChar_eq_zero) and [in positive characteristic](https://taucetiproject.org/docs/TauCeti/FieldTheory/KroneckerDimension.html#TauCeti.kroneckerDimension_of_ringChar_ne_zero), and is [invariant under field isomorphism](https://taucetiproject.org/docs/TauCeti/FieldTheory/KroneckerDimension.html#RingEquiv.kroneckerDimension_eq). That invariance comes from a general fact added alongside it: [a field homomorphism cannot decrease transcendence degree over the prime subfields](https://taucetiproject.org/docs/TauCeti/RingTheory/AlgebraicIndependent/TranscendenceBasis.html#RingHom.trdeg_bot_le). A [universe-lifted version](https://taucetiproject.org/docs/TauCeti/RingTheory/AlgebraicIndependent/TranscendenceBasis.html#RingHom.lift_trdeg_bot_le) covers fields that live in different universes.

That is only the start of item 0.1. The constant field, the hypothesis H_d, and the facts that the dimension of a finitely generated field is a natural number equal to a Krull dimension have not landed yet. Nothing has landed for Layers 1–8.

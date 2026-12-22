# Progress log: RieszPotentialTheory

An append-only record of what landed on the RieszPotentialTheory roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"fc45c5f8d5fad7d324f52095d6261739d1ee7d1f","prs":[62826],"roadmap":"RieszPotentialTheory","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
## RieszPotentialTheory: 2026-12-19 to 2026-12-21 (`fc45c5f` to `08f33bc`)

The roadmap's first result is Landkof's bound off the support, [`rieszPotential_le_two_pow_mul`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszPotential/OffSupport.html#TauCeti.rieszPotential_le_two_pow_mul) (TauCeti#62826). If the Riesz potential of a measure is at most `M` on the measure's support, then it is at most `2^{n−α} M` everywhere. The proof compares distances to a nearest point of the support. A small supporting lemma came with it: an `ℝ≥0∞` power inequality, [`ENNReal.rpow_le_rpow_neg_mul_of_le_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Pow/NNReal.html#ENNReal.rpow_le_rpow_neg_mul_of_le_mul), which pulls a constant through a nonpositive power. This is one item of §1.1. Nothing has landed yet for the principle of descent, the Fourier transform of the kernel, the composition formula, the uniqueness theorem or the Kelvin transform of measures.

# Progress log: TopologicalMirrorSymmetryForHitchinSystems

An append-only record of what landed on the TopologicalMirrorSymmetryForHitchinSystems roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"c86be792a96938fed50612551e090d4a349e764c","prs":[70942],"roadmap":"TopologicalMirrorSymmetryForHitchinSystems","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
## TopologicalMirrorSymmetryForHitchinSystems: 2026-12-28 to 2026-12-28 (`c86be79` to `889d196`)

This roadmap's first result is the arithmetic input for §0.2: at a prime point, the way a finite-field count evaluates fractional Lefschetz powers does not depend on which roots of q are chosen. Over a cyclotomic field whose level is prime to p, [every binomial Xⁿ − p is irreducible](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Radicals.html#IsCyclotomicExtension.Rat.irreducible_X_pow_sub_C_of_not_dvd), and so [a single automorphism fixing the roots of unity carries any compatible system of roots of p to any other](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/Radicals.html#IsCyclotomicExtension.Rat.exists_algEquiv_compatibleRoots_of_not_dvd). The sharp form is [the characterization of the first power](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/FractionalPowers.html#IsCyclotomicExtension.Rat.forall_apply_eq_iff_apply_eq_iff_eq_one): among the positive powers of p, only p itself gives equality relations among fractional expressions that hold for every choice of roots. This is why the roadmap applies the transport only at prime residue fields, and matches its q = 4 warning (TauCeti#70942).

Supporting this, compatible systems of roots got a small API: any value can be prescribed at one level in a divisible group, and over an algebraically closed field, conjugacy of the roots level by level is the same as conjugacy by one automorphism. The points of the slope protorus are read as such systems. What §0.2 actually constructs, fractional Lefschetz powers adjoined to the equivariant scissor ring with their realizations, has not been started, and nothing has yet landed for the stringy invariants, gerbes or Higgs moduli.

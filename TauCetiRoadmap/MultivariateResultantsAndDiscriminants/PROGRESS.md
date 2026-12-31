# Progress log: MultivariateResultantsAndDiscriminants

An append-only record of what landed on the MultivariateResultantsAndDiscriminants roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"0b5a18f7a542e1ccc8451679a2e4bc3d68c17f6f","prs":[72999],"roadmap":"MultivariateResultantsAndDiscriminants","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
## MultivariateResultantsAndDiscriminants: 2026-12-29 to 2026-12-29 (`0b5a18f` to `400c973`)

The roadmap opened with the definitions its whole theory rests on, the ideal of inertia forms and its degree-zero part, Jouanolou's resultant ideal (TauCeti#72999). The [inertia ideal](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal/Inertia.html#MvPolynomial.inertiaIdeal) of a family of polynomials is the saturation of the ideal they generate by the ideal of the variables, and the [resultant ideal](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal/Inertia.html#MvPolynomial.resultantIdeal) collects the coefficients whose constants are inertia forms. The roadmap's membership criterion of §1.2 is proved as [`mem_inertiaIdeal_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal/Inertia.html#MvPolynomial.mem_inertiaIdeal_iff): in finitely many variables, a polynomial is an inertia form exactly when one common power of every variable multiplies it into the ideal of the family. It rests on new colon-ideal lemmas saying that saturation by a finitely generated ideal is detected by powers of its generators.

The first link to the existing binary theory is also in: [the binary resultant of two forms lies in their resultant ideal](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/Inertia.html#MvPolynomial.IsHomogeneous.binaryResultant_mem_resultantIdeal) when at least one degree is positive. This is the opening step of the route to the two-variable comparison of §5.2. That comparison is not proved, though, since the universal resultant itself has not been defined. Nothing of the generic forms, the homogeneity or primality of the inertia ideal, or Hurwitz's theorem has landed yet.

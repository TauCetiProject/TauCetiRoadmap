# Progress log: HomogeneousBorelWeilBott

An append-only record of what landed on the HomogeneousBorelWeilBott roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"03842bfba30bbc5091db57bef6462366f171f5cb","prs":[72012],"roadmap":"HomogeneousBorelWeilBott","to_sha":"d89d081dfa4866acdec50b435b954df4ebe3b944"}-->
## HomogeneousBorelWeilBott: 2026-12-27 to 2026-12-27 (`03842bf` to `d89d081`)

The first work on this roadmap proves the base change theorem of §0.5, cohomology and base change for complexes of flat modules (TauCeti#72012). For a bounded-above cochain complex of `R`-modules whose terms and homology are flat in all degrees above `i`, [homology in degree `i` commutes with base change](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/FlatQuotient.html#CochainComplex.homologyBaseChange_bijective_of_flat_homology_of_isStrictlyLE) to every `R`-algebra. The geometric form follows: for a quasi-coherent module flat over `R` on a quasi-compact `R`-scheme with affine diagonal, [`H^i` commutes with base change](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/BaseChange/FlatHigherCohomology.html#TauCeti.AlgebraicGeometry.bijective_cohomologyBaseChange_of_flat_cohomology) once the higher cohomology is flat. Affine diagonal is a weaker condition than the separatedness the roadmap asks for.

The proof follows the roadmap's route, a descending induction that carries flatness down through cycles, boundaries and the quotients by incoming boundaries. An example of these steps is that [the cycles in degree `i` are flat](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/FlatCycles.html#CochainComplex.flat_cycles_of_flat_homology_of_isStrictlyLE) when the later terms and homology are. Another is that [the ordered Čech complex consists of flat modules](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/Cech/Flat.html#TauCeti.AlgebraicGeometry.flat_orderedCechComplex_X_of_flat_stalk) when the stalks are flat. Nothing has yet landed for the `ℙ¹`-fibrations, the associated modules or the flag bundles themselves.

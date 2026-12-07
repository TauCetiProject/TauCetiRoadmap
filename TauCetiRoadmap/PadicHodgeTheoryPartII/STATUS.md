<!--tauceti-status:v1 {"roadmap":"PadicHodgeTheoryPartII","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§§0.2–0.7: Birkhoff degree sum transport, the sets V^{s,k}, decent fibre functor ω_s, rank-one objects, Chen's criterion, monodromy comparison","state":"partial"},{"id":"Layer 1","remaining":"§§1.1–1.6 and the representation-theoretic half of §1.7 (one-dimensional L(λ) factoring through G/G_der)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a6ed29f86077a30bef19bc5bd79dcd1c760466d4b5bd00bbcde0062898f54b23","roadmap":"PadicHodgeTheoryPartII","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: PadicHodgeTheoryPartII

This file documents the status of the PadicHodgeTheoryPartII roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the elementary groundwork has started. The filtration jump of §0.1 is complete, and the root-datum half of §1.7 (strict Hodge–Newton positivity) is proved. Nothing yet touches isocrystals, decent elements, generic flags or Galois representations, so neither main theorem (generic admissibility, generic monodromy containing G_der) has begun, and the period-point and torsor layers have not either.

### Named results

- **Strict Hodge–Newton positivity on simple coroots** — let λ be dominant and μ − ν a combination of simple coroots with every coefficient strictly positive. Then the inequality between the pairings of w₀λ with μ and with ν forces every simple coroot to vanish on λ. This is the sandwich argument at the end of the proof of GLX26 Theorem 5.8(2) ([`toLinearMap_smul_longestElement_le_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/LongestElement.html#TauCeti.toLinearMap_smul_longestElement_le_iff)).
- **Antidominant weights against positive coroot combinations** — an antidominant weight is nonpositive on any nonnegative combination of simple coroots. Against a strictly positive combination it is nonnegative only if every simple coroot kills it ([`toLinearMap_sum_smul_coroot_nonneg_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Chamber.html#RootPairing.toLinearMap_sum_smul_coroot_nonneg_iff)).
- **Existence and uniqueness of the jump** — for an exhaustive and separated decreasing filtration, every nonzero vector has exactly one jump ([`exists_hasFiltrationJump`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Filtration/Jump.html#TauCeti.exists_hasFiltrationJump), [`HasFiltrationJump.unique`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Filtration/Jump.html#TauCeti.HasFiltrationJump.unique)).
- **The ultrametric rule for jumps** — the jump of a nonzero sum is at least the smaller jump of its summands, and equals it when their jumps differ ([`filtrationJump_add_eq_min_of_ne`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Filtration/Jump.html#TauCeti.filtrationJump_add_eq_min_of_ne)).

### Notable definitions and infrastructure

- **The filtration jump** — the predicate [`HasFiltrationJump`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Filtration/Jump.html#TauCeti.HasFiltrationJump) and the value [`filtrationJump`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Filtration/Jump.html#TauCeti.filtrationJump), defined as a supremum, along with scaling, negation and pullback lemmas. They are what the degree sums of §0.2, the generic jumps of §1.1 and the Hodge degree estimates later on are measured with.
- **A second jump predicate** — [`Submodule.HasJump`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/Jump.html#Submodule.HasJump) encodes the same notion for submodule filtrations, with only membership and uniqueness. Downstream work will have to choose one of the two.

### Roadmap coverage

Layer 0 is partial: §0.1 is done, and §§0.2–0.7 (the Birkhoff degree sum, the sets V^{s,k}, the decent fibre functor ω_s, rank-one coefficient objects, Chen's invariant-line criterion and the monodromy comparison) have not started. Layer 1 is partial: of §1.7, only the root-system inequality is proved. Neither the one-dimensionality of the simple module nor its factoring through G/G_der is there, and §§1.1–1.6 have not started. Layers 2, 3 and 4 are untouched.

## The frontier

- **Full-period degree sum (§0.2)** — the transport lemma: a map that intertwines the self-maps and preserves degrees preserves every Birkhoff degree sum. It needs only Mathlib's `birkhoffSum` and the jump of §0.1.
- **Derived weights factor through G/G_der (§1.7, second half)** — from the vanishing of every ⟨λ, α^∨⟩, show that L(λ) is one-dimensional and so is a character trivial on G_der. This needs the highest-weight theory of ReductiveGroups Layer 10 (10B). The README says Tau Ceti already supplies the facts that characters vanish on the derived subgroup and on its base change.
- **The sets V^{s,k} and the Newton lowest-weight inequality (§§0.3, 1.6)** — these need decent representatives and Newton points from BunGAndNewtonStrata §1.9.
- **Generic filtrations and the threshold formula (§§1.1–1.5)** — these need flag varieties (ShimuraData §3.8). §§1.2 and 1.4 are also blocked on the supplier gap gap:quasisplit-highest-weights.
- **Layers 2–4** — these wait on Layer 0's fibre functor and Chen's criterion and on outside suppliers: admissible pairs and Colmez–Fontaine (PadicHodgeTheory §5.5), the admissible locus (HeckeStacksAndLocalShtukas), diamonds and their torsors (DiamondsAndVStacks), and Sen's openness theorem (gap:serre-sen-openness).

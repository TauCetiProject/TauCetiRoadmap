<!--tauceti-status:v1 {"roadmap":"PadicHodgeTheoryPartII","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.4 tensor structure, exactness, decent identification and H_cris,s; §§0.5–0.7 (rank-one objects, Chen's criterion, monodromy comparison)","state":"partial"},{"id":"Layer 1","remaining":"§§1.1–1.6 (generic filtrations through the Newton lowest-weight inequality); in §1.7, dim L(λ) = 1 from vanishing coroot pairings","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"§3.2 period point with open derived image, §3.3 Zariski density of open subgroups, §3.5 z-extension transfer","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a6ed29f86077a30bef19bc5bd79dcd1c760466d4b5bd00bbcde0062898f54b23","roadmap":"PadicHodgeTheoryPartII","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: PadicHodgeTheoryPartII

This file documents the status of the PadicHodgeTheoryPartII roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The linear-algebra base of Layer 0 is in place: filtration jumps, degree sums and the Newton–Hodge vector sets. Two isolated steps of Layer 3 are proved: generic points over finite extensions of Q̆_p, and the central lifting of derived containment. §1.7 is missing only its highest-weight step. Neither main theorem has begun. Nothing yet touches the fibre functor's tensor structure, Chen's criterion, generic filtrations, Galois representations or period torsors.

### Named results

- **Generic points over finite extensions of Q̆_p** — let X be an integral scheme locally of finite type over a finite extension of a p-adic field of characteristic zero. Then X has a point at its generic point over a finite extension of the completed maximal unramified extension. This is §3.1, without the smoothness or geometric integrality the roadmap assumes ([`MaxUnramifiedCompletion.exists_Spec_finite_genericPoint`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/GenericPoint.html#TauCeti.MaxUnramifiedCompletion.exists_Spec_finite_genericPoint)).
- **Central lifting of derived containment** — take a reductive group in characteristic zero and a central quotient of it. If the image of a closed subgroup contains the derived group below, the subgroup contains the derived group above. This is the lemma behind §3.4 ([`le_derivedDefiningIdeal_of_comap_le`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Derived/CentralQuotient.html#TauCeti.reductiveCommHopfAlgProperty.le_derivedDefiningIdeal_of_comap_le)).
- **Strict Hodge–Newton positivity on simple coroots** — suppose μ − ν is a combination of simple coroots with every coefficient strictly positive. Then the sandwich between the pairings of w₀λ with ν and with μ forces every simple coroot to vanish on λ. This is the root-datum half of §1.7 ([`toLinearMap_smul_longestElement_le_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/LongestElement.html#TauCeti.toLinearMap_smul_longestElement_le_iff)).
- **The derived subgroup acts trivially on one-dimensional representations** — the derived subgroup also fixes every weight vector, and the property descends along field extensions. This is the group-theoretic half of §1.7 ([`derivedDefiningIdeal_weightSpace_one_eq_top_of_finrank_eq_one`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Derived/WeightSpace.html#TauCeti.CommHopfAlgCat.derivedDefiningIdeal_weightSpace_one_eq_top_of_finrank_eq_one)).
- **Existence and uniqueness of the jump** — in an exhaustive, separated decreasing filtration, every nonzero vector has exactly one jump ([`exists_hasFiltrationJump`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Filtration/Jump.html#TauCeti.exists_hasFiltrationJump)).

### Notable definitions and infrastructure

- **Newton–Hodge vectors** — [`newtonHodgeVectors`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/NewtonHodge.html#LinearMap.newtonHodgeVectors) is the set V^{s,k} of §0.3, stated for any σ-semilinear Φ. Its members are the nonzero v with Φ^s v = π^k v whose full-period degree sum is k. It comes with scaling and transport along intertwining maps. It is the input to the tested lines of §§0.5–0.6 and to the inequalities of §§1.5–1.6.
- **The decent fibre** — [`decentFiber`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Fiber.html#LinearMap.decentFiber) is the K-span of the vectors with Φ^r x = π^c x, and it is functorial in intertwining maps. When a decent basis exists, [its scalar extension is the whole space](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Fiber.html#LinearMap.isBaseChange_decentFiber_subtype). It is the object-level part of ω_s in §0.4.
- **The filtration jump** — [`filtrationJump`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Filtration/Jump.html#TauCeti.filtrationJump) is defined along with the ultrametric rule. Every later degree is measured with it. The predicate [`Submodule.HasJump`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/Jump.html#Submodule.HasJump) duplicates it.

### Roadmap coverage

**Layer 0 is partial.**
- §0.1 is done.
- §0.2's transport lemma exists as [`Function.Semiconj.birkhoffSum_comp_apply`](https://taucetiproject.org/docs/TauCeti/Dynamics/BirkhoffSum/Semiconj.html#Function.Semiconj.birkhoffSum_comp_apply).
- §0.3 is done for an abstract semilinear map. Specialising it to ρ(b)σ awaits decent representatives.
- §0.4 has the fibre and its scalar-extension isomorphism. Its tensor structure, exactness and faithfulness, the decent identification and H_cris,s are not there.
- §§0.5–0.7 have not started.

**Layer 1 is partial.** §1.7 lacks only the step from vanishing coroot pairings to dim L(λ) = 1. A search found no generic filtration, so §§1.1–1.6 have not started.

**Layer 3 is partial.** §§3.1 and 3.4 are done, and §§3.2, 3.3 and 3.5 are open.

**Layers 2 and 4 are untouched.**

## The frontier

- **Finish §1.7** — show that a dominant λ orthogonal to every simple coroot has a one-dimensional L(λ). The derived-subgroup lemmas already here then finish §1.7. The step needs the highest-weight theory of ReductiveGroups 10B for algebraic groups.
- **Complete ω_s (§0.4)** — the remaining parts are the tensor isomorphisms, exactness and faithfulness, and the identification ω_s(F_{b,μ}(V)) = V⊗Q_{p^s} for decent b. Then comes the Tannakian group H_cris,s. These need VectorBundlesAndIsocrystals Layer 1 and MotivesAndAlgebraicCycles §§6.1–6.3.
- **Rank-one coefficient objects and Chen's criterion (§§0.5–0.6)** — both build on §0.4 and on weak admissibility and Harder–Narasimhan filtrations from PadicHodgeTheory §3.4.
- **Generic filtrations (§1.1)** — these need flag varieties (ShimuraData §3.8). The generic points they are evaluated at now exist. §§1.2 and 1.4 are further blocked on gap:quasisplit-highest-weights.
- **Open subgroups are Zariski dense (§3.3)** — a search found nothing for it, and it needs only the analytic charts of ReductiveGroupsPartII. §§3.2 and 3.5 wait on Layer 2 and on Sen's openness theorem (gap:serre-sen-openness).

<!--tauceti-status:v1 {"roadmap":"PadicHodgeTheoryPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.4 tensor-functor packaging, exactness, decent identification and H_cris,s; §§0.5–0.7 (rank-one objects, Chen's criterion, monodromy comparison)","state":"partial"},{"id":"Layer 1","remaining":"§§1.1–1.6 (generic filtrations through the Newton lowest-weight inequality); in §1.7, dim L(λ) = 1 from vanishing coroot pairings","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"§3.2 period point with open derived image, §3.3 Zariski density of open subgroups, §3.5 z-extension transfer","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a6ed29f86077a30bef19bc5bd79dcd1c760466d4b5bd00bbcde0062898f54b23","roadmap":"PadicHodgeTheoryPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: PadicHodgeTheoryPartII

This file documents the status of the PadicHodgeTheoryPartII roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 covers §§0.1–0.3. The decent fibre of §0.4 now has its tensor isomorphisms, faithfulness and subobjects, but not the decent identification or H_cris,s. Layer 3 has two isolated steps, generic points over finite extensions of Q̆_p and central lifting of derived containment. §1.7 lacks only its highest-weight step. Neither main theorem has begun, and nothing yet touches Chen's criterion, generic filtrations, Galois representations or period torsors.

### Named results

- **The tensor structure of the decent fibre** — given decent bases on N and N′, a valuation preserved by σ with v(π) ≠ 1, and σ^r-fixed elements of L that come from K, the map ω_r(N) ⊗ ω_r(N′) → ω_r(N ⊗ N′) is an isomorphism. So is the unit map, and the comparison is natural, associative and symmetric ([`decentFiberTensorMap_bijective`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Tensor.html#LinearMap.decentFiberTensorMap_bijective)).
- **Generic points over finite extensions of Q̆_p** — an integral scheme locally of finite type over a finite extension of a p-adic field of characteristic zero has a point at its generic point over a finite extension of the completed maximal unramified extension. This is §3.1, without the smoothness or geometric integrality the roadmap assumes ([`MaxUnramifiedCompletion.exists_Spec_finite_genericPoint`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/GenericPoint.html#TauCeti.MaxUnramifiedCompletion.exists_Spec_finite_genericPoint)).
- **Central lifting of derived containment** — take a reductive group in characteristic zero and a central quotient of it. If the image of a closed subgroup contains the derived group below, then the subgroup contains the derived group above. This is the lemma behind §3.4 ([`le_derivedDefiningIdeal_of_comap_le`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Derived/CentralQuotient.html#TauCeti.reductiveCommHopfAlgProperty.le_derivedDefiningIdeal_of_comap_le)).
- **Strict Hodge–Newton positivity on simple coroots** — suppose μ − ν is a combination of simple coroots with every coefficient strictly positive. Then the pairings of w₀λ with ν and with μ squeeze every simple coroot to vanish on λ, which is the root-datum half of §1.7 ([`toLinearMap_smul_longestElement_le_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/LongestElement.html#TauCeti.toLinearMap_smul_longestElement_le_iff)).
- **The derived subgroup acts trivially on one-dimensional representations** — it also fixes weight vectors, and the property descends along field extensions. This is the group-theoretic half of §1.7 ([`derivedDefiningIdeal_weightSpace_one_eq_top_of_finrank_eq_one`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Derived/WeightSpace.html#TauCeti.CommHopfAlgCat.derivedDefiningIdeal_weightSpace_one_eq_top_of_finrank_eq_one)).

### Notable definitions and infrastructure

- **The decent fibre** — [`decentFiber`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Fiber.html#LinearMap.decentFiber) is the K-span of the vectors with Φ^r x = π^c x. On morphisms it is given by [`decentFiberMap`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Fiber.html#LinearMap.decentFiberMap), which is faithful on objects with a decent basis. Its scalar extension recovers the space, and the same holds for Φ-stable subobjects and their quotients. It is the object- and morphism-level part of ω_s in §0.4. It is stated for semilinear maps, not as a functor on a category of isocrystals.
- **Newton–Hodge vectors** — [`newtonHodgeVectors`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/NewtonHodge.html#LinearMap.newtonHodgeVectors) is the set V^{s,k} of §0.3 for any σ-semilinear Φ, with scaling and transport along intertwining maps. It feeds the tested lines of §§0.5–0.6 and the inequalities of §§1.5–1.6.
- **The filtration jump** — [`filtrationJump`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Filtration/Jump.html#TauCeti.filtrationJump), with existence, uniqueness and the ultrametric rule, measures every later degree. The predicate [`Submodule.HasJump`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/Jump.html#Submodule.HasJump) duplicates it.

### Roadmap coverage

**Layer 0 is partial.** §§0.1–0.3 are done, with §0.3 for an abstract semilinear map: specialising it to ρ(b)σ awaits decent representatives. §0.4 has the following items:

- scalar extension;
- the tensor and unit isomorphisms with their coherences;
- faithfulness;
- subobjects, together with quotients.

Exactness is not stated as such. The decent identification ω_s(F_{b,μ}(V)) = V⊗Q_{p^s} and H_cris,s are missing. §§0.5–0.7 have not started.

**Layer 1 is partial.** §1.7 lacks only the step from vanishing coroot pairings to dim L(λ) = 1. A search found no generic filtration, so §§1.1–1.6 have not started.

**Layer 3 is partial.** §§3.1 and 3.4 are done. §§3.2, 3.3 and 3.5 are open.

**Layers 2 and 4 are untouched.**

## The frontier

- **Finish ω_s (§0.4)** — package the fibre as a tensor functor on Isoc^s and state exactness. Then prove the decent identification for s-decent b and build the Tannakian group H_cris,s. These need BunGAndNewtonStrata §1.9 and MotivesAndAlgebraicCycles §§6.1–6.3.
- **Finish §1.7** — show that a dominant λ orthogonal to every simple coroot has a one-dimensional L(λ). The tree has highest-weight results for GL_n and Lie algebras, but none for reductive groups. The step needs the highest-weight theory of ReductiveGroups 10B.
- **Rank-one coefficient objects and Chen's criterion (§§0.5–0.6)** — these build on §0.4 and on weak admissibility and Harder–Narasimhan filtrations from PadicHodgeTheory §3.4.
- **Generic filtrations (§1.1)** — these need flag varieties (ShimuraData §3.8). The generic points they are evaluated at now exist. §§1.2 and 1.4 are also blocked on gap:quasisplit-highest-weights.
- **Open subgroups are Zariski dense (§3.3)** — a search found nothing for it, and it needs only the analytic charts of ReductiveGroupsPartII. §§3.2 and 3.5 wait on Layer 2 and on Sen's openness theorem (gap:serre-sen-openness).

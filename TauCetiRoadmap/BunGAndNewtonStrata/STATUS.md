<!--tauceti-status:v1 {"roadmap":"BunGAndNewtonStrata","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rational filtered functors (0.2), families of G-isocrystals (0.8), profinite classifying stacks (0.9); B(G_m)=Z not stated explicitly","state":"partial"},{"id":"Layer 1","remaining":"straight Weyl comparison, general (nu, kappa) classification, algebraic J_b, reductive kappa and B(G,{mu}) as classes for reductive G","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a84a00ae988e1a049437933793dc8f38cd1f4eaa72b19621dbf08c9717b28e76","roadmap":"BunGAndNewtonStrata","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: BunGAndNewtonStrata

This file documents the status of the BunGAndNewtonStrata roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The GL_n arithmetic is done: σ-classes are classified by Newton vectors, and B(GL_n, {μ}) is a finite set of classes with a unique basic member. For a general affine group, B(G) and the Newton morphism exist. Layers 0 and 1 remain partial for reductive G, which still lacks the straight-element comparison, the (ν, κ) classification and an algebraic J_b. Layers 2–4 on Bun_G have not begun.

### Named results

- **The Newton classification for GL_n** — over an algebraically closed field of characteristic p, φ-conjugacy classes in GL_n of the Witt fraction field [correspond to Newton vectors](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/WittVector.html#TauCeti.WittVector.newtonVectorEquiv). The same holds [over the completed maximal unramified extension of a local field](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/LocalField.html#TauCeti.MaxUnramifiedCompletion.newtonVectorEquiv). This is `wittGL_newton_classification`, and it rests on the Dieudonné–Manin theorem that [every isocrystal has Newton slopes](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Existence.html#LinearMap.exists_hasNewtonSlopes).
- **The acceptable set B(GL_n, {μ})** — the classes satisfying [Kottwitz's two conditions](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/TwistedConjClasses/Acceptable.html#TauCeti.GeneralLinear.mem_acceptableClasses_iff_kottwitzInvariant) form a finite set with exactly one basic class. The Newton vector maps this set [bijectively onto the admissible Newton vectors](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/TwistedConjClasses/LocalField.html#TauCeti.MaxUnramifiedCompletion.bijOn_newtonVectorEquiv_acceptableClasses), and the basic class is its minimum.
- **The slope decomposition and the Newton morphism** — for every affine group G over E and every b ∈ G(Ĕ), each representation [is the direct sum of its slope spaces](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Representation/PointsAction/SlopeSpace/Existence.html#TauCeti.MaxUnramifiedCompletion.isInternal_slopeSpace_semilinearEndOfPoint). These are the weight spaces of a unique [Newton morphism](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SlopeProtorus/Newton/Existence.html#TauCeti.MaxUnramifiedCompletion.newtonHom) ν_b from the slope protorus, which the σ-centralizer of b centralizes.
- **B(T) for unramified tori** — the [Kottwitz map](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/KottwitzSet/Torus.html#TauCeti.MaxUnramifiedCompletion.torusKottwitzEquiv) identifies B(T) with the Frobenius coinvariants of the cocharacters, and the Newton point is the Frobenius average. For the norm-one torus, [the classes are the cocharacters mod 2](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/KottwitzSet/Torus.html#TauCeti.MaxUnramifiedCompletion.kottwitzSet_mk_eq_mk_iff_of_smul_eq_inv), and all of them have Newton point 0.
- **The unique maximum of acceptable Newton points** — for an Iwahori–Weyl datum whose Frobenius is an inner form of a based automorphism, the acceptable Newton points [have exactly one maximum](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/IwahoriWeyl/Acceptable.html#RootPairing.IsInnerFrobenius.existsUnique_acceptableNewtonPoints_forall_rootConeLE).

### Notable definitions and infrastructure

- **Kottwitz's set and its groupoid** ([`KottwitzSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/KottwitzSet.html#TauCeti.MaxUnramifiedCompletion.KottwitzSet), [`KottwitzGroupoid`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/KottwitzSet.html#TauCeti.MaxUnramifiedCompletion.KottwitzGroupoid)): these are B(G) for an affine group over a local field. The automorphisms of an object are its σ-stabilizer, where J_b will be built.
- **Twisting by bitorsors** ([`twistEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/NonabelianCohomology/Torsor/Bitorsor/Basic.html#CategoryTheory.Sheaf.Bitorsor.twistEquivalence)): on any site, a torsor P makes S ↦ Isom(S, P) an equivalence onto Aut(P)-torsors. This equivalence [commutes with restriction](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/NonabelianCohomology/Torsor/Bitorsor/Restrict.html#CategoryTheory.Sheaf.Bitorsor.twistFunctorRestrictIso), and it is what pure inner twisting on the curve will use.
- **The component coset** ([`componentCoset`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/ComponentCoset.html#RootPairing.componentCoset)): this is the affine set c_(b,μ) in the inertia coinvariants of π₁. It is nonempty exactly when the Γ-coinvariant classes agree, and its direction is the Frobenius-fixed subgroup.

### Roadmap coverage

**Layer 0 is partial.** §0.6 is done. B(G_m) ≅ ℤ follows from the rank-one GL_n and split-torus results but is not stated on its own. §0.7 is done on an arbitrary site, not yet specialized to the curve. I find nothing for rational filtered functors (§0.2), families of G-isocrystals (§0.8) or locally profinite classifying stacks (§0.9).

**Layer 1 is partial.** The following are done:
- the GL_n cases of §§1.11, 1.12, 1.22, 1.23 and 1.33;
- §§1.4, 1.5 and 1.9;
- §1.8 for abstract groups;
- §1.16;
- §1.36 for unramified tori;
- §1.42;
- parts 1–2 of §1.1, namely induced resolutions and the lifting of invariant cocharacters when H¹ vanishes;
- the root-datum form of §1.25.

The Newton morphism of §1.17 exists on G_Ĕ, but its descent to J_b does not. I find no straightness (§1.10), no general (ν, κ) injectivity, no algebraic J_b (§1.13), and no B(G, {μ}) of classes for reductive G.

**Layers 2, 3 and 4 are untouched.**

## The frontier

- **B(G, {μ}) and its maximum for reductive G** (§§1.23, 1.25): the maximum is proved on Iwahori–Weyl data, and the GL_n set is complete. Transporting both to classes needs §1.10.
- **Straight Weyl comparison** (§1.10): the Newton points, Kottwitz classes and length of the Iwahori–Weyl group are in place. Straightness and the bijection from straight classes to B(G) are not. This depends on ReductiveGroupsPartII RG2.3–RG2.4.
- **The algebraic σ-centralizer J_b** (§§1.13, 1.17): ν_b exists, and the points of the σ-centralizer centralize it. What remains is the group scheme representing g b = b σ(g) and the descent of ν_b to a central morphism of J_b.
- **κ on B(G) for reductive and ramified groups** (§§1.8, 1.36): the abstract invariant and the unramified torus computation exist. They still have to be applied to the reductive Kottwitz homomorphism of ReductiveGroupsPartII §RG2.1.5, and the torus case has to be extended beyond tori split over Ĕ.
- **The rest of Layer 0** (§§0.2, 0.8, 0.9): Layer 2's descent and uniformization need these.

<!--tauceti-status:v1 {"roadmap":"BunGAndNewtonStrata","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"explicit B(G_m)=Z; rational filtered functors (0.2), pure inner twisting (0.7), families of G-isocrystals (0.8), profinite classifying stacks (0.9)","state":"partial"},{"id":"Layer 1","remaining":"reductive kappa on B(G), straight Weyl comparison, general (nu, kappa) classification and decent representatives, algebraic J_b, acceptable sets of classes","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a84a00ae988e1a049437933793dc8f38cd1f4eaa72b19621dbf08c9717b28e76","roadmap":"BunGAndNewtonStrata","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: BunGAndNewtonStrata

This file documents the status of the BunGAndNewtonStrata roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The GL_n arithmetic is done: σ-classes are classified by Newton vectors, and the Newton side of the acceptable sets is known. B(G) exists for affine groups, with its groupoid. Layers 0 and 1 are still partial for general reductive G: there is no straight-element comparison, no (ν, κ) classification and no algebraic J_b. Layers 2–4 on Bun_G have not begun.

### Named results

- **The Newton classification for GL_n**: over an algebraically closed field of characteristic p, φ-conjugacy classes in GL_n of the Witt fraction field [correspond to Newton vectors of length n](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/WittVector.html#TauCeti.WittVector.newtonVectorEquiv), with the same statement [over the completed maximal unramified extension of a local field](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/LocalField.html#TauCeti.MaxUnramifiedCompletion.newtonVectorEquiv). This is the content of `wittGL_newton_classification` in `Suggested.lean`.
- **Existence of Newton slopes (Dieudonné–Manin)**: over a complete discrete valuation ring with algebraically closed residue field and a Frobenius lift fixing a uniformizer, [every isocrystal has a tuple of Newton slopes](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Existence.html#LinearMap.exists_hasNewtonSlopes). Its slope basis also makes the r-fold Frobenius norm diagonal, so it is the GL_n decent representative.
- **Isocrystals as σ-conjugacy classes**: over the Witt vectors of a perfect domain, an n-dimensional isocrystal [determines exactly one σ-conjugacy class](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/GeneralLinearGroup.html#TauCeti.WittVector.existsUnique_twistedConjClasses_forall_nonempty_equiv_iff) in GL_n. This is the content of `wittGL_isocrystal_classes`.
- **The basic member of the admissible set**: for a decreasing integral μ, the Newton vectors dominated by μ [form a finite set](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.finite_admissibleNewtonVectors) that [contains exactly one constant vector](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.existsUnique_const_mem_admissibleNewtonVectors), and that vector [is its minimum](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/NewtonVector.html#TauCeti.dominates_const_of_mem_admissibleNewtonVectors).
- **Abelian B(G) is the integral coinvariants**: for an abelian group with automorphism τ, [the τ-conjugacy classes are the integral τ-coinvariants](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Cyclic/ZPowers.html#AddEquiv.twistedConjClassesEquivCoinvariants), and this keeps the torsion that rational averaging loses.

### Notable definitions and infrastructure

- **Kottwitz's set and its groupoid** ([`KottwitzSet`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/KottwitzSet.html#TauCeti.MaxUnramifiedCompletion.KottwitzSet), [`KottwitzGroupoid`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/KottwitzSet.html#TauCeti.MaxUnramifiedCompletion.KottwitzGroupoid)): these are B(G) for an affine group over a local field, built on Hopf-algebra points. They are functorial in morphisms of coordinate rings and specialize to matrices for GL_n and to units for G_m. The [automorphisms of an object are its σ-stabilizer](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Groupoid/ActionCategory/TwistedConj.html#MonoidHom.TwistedConjGroupoid.fixedSubgroupMulEquivAut), which is where J_b will be built.
- **Newton orbits with rational dominance** ([`NewtonOrbit`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/NewtonOrbit.html#RootPairing.NewtonOrbit)): these are Γ-fixed Weyl orbits of rational cocharacters of a root datum. Each has a dominant representative, and the orbits are ordered by [nonnegative rational combinations of simple coroots](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/NewtonOrbit.html#RootPairing.NewtonOrbit.le_iff_exists_nonneg). They project to (π₁ ⊗ ℚ)^Γ, and inner twisting transports them.
- **Decent points** ([`IsDecentPoint`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/DecentPoint/Basic.html#TauCeti.IsDecentPoint)): a point is decent when b σ(b) ⋯ σ^{r−1}(b) = l(π) for a positive period r. Decent points allow period multiples and finite unramified descent, and they have Newton slopes on every representation.

### Roadmap coverage

**Layer 0 is partial.** §0.6 is done in the generic, Hopf-point and GL_n/G_m forms, except that B(G_m) ≅ ℤ is not stated as such. It follows from the rank-one case of the GL_n classification. I find nothing for rational filtered functors (§0.2), pure inner twisting (§0.7), families of G-isocrystals (§0.8) or locally profinite classifying stacks (§0.9).

**Layer 1 is partial.** Done:
- the GL_n cases of §§1.11–1.12 and the GL_n Newton side of §1.33;
- the slope protorus, with [Hom(D, T) = X_*(T) ⊗ ℚ](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SlopeProtorus/Torus.html#TauCeti.SlopeProtorus.rationalCocharacterAddEquiv) and its Galois-invariant form (§1.4);
- Newton orbits on root data (§1.5);
- κ on σ-classes, at the level of abstract groups (§1.8);
- decent points (§1.9);
- twisted centralizers as [centralizers of Frobenius norms](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Hopf/NormCentralizer.html#TauCeti.HopfAlgebra.tensorFixedSubgroupEquivCentralizer), on point functors (§1.16).

For Iwahori–Weyl σ-classes, the dominant Newton point and Kottwitz class exist and [agree in ℚ ⊗ π₁_Γ](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/IwahoriWeyl/NewtonPoint.html#RootPairing.Base.baseChange_hodgeSharp_twistedConjClassesNewtonPoint). I find no straight-class comparison (§1.10), no general (ν, κ) injectivity or decent-representative existence, no algebraic J_b (§1.13), and no acceptable sets B(G, {μ}) of classes.

**Layers 2, 3 and 4 are untouched.**

## The frontier

- **κ on B(G) for reductive G** (§1.8): the descended invariant and `KottwitzSet` both exist. What remains is to apply the invariant to the representative Kottwitz homomorphism of ReductiveGroupsPartII §RG2.1.5 and check B(G_m) ≅ ℤ.
- **Straight Weyl comparison** (§1.10): Newton points and Kottwitz classes of Iwahori–Weyl σ-classes are in place. What remains is straightness, the length criterion, and the bijection from straight classes to B(G). This depends on the Iwahori–Weyl group and Lang's theorem from ReductiveGroupsPartII RG2.3–RG2.4.
- **General (ν, κ) classification and decent representatives** (§§1.11–1.12): the GL_n cases are done. The general statements rest on §1.10.
- **The algebraic σ-centralizer J_b** (§1.13): the point-level stabilizer and the finite-norm comparison of §1.16 are proved. The group scheme and its central Newton morphism (§1.17) are not.
- **B(GL_n, {μ}) as classes**: the Newton-side results on admissible vectors can now be transported through the classification, but the transported statements are not yet stated.

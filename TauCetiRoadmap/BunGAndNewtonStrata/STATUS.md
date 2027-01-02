<!--tauceti-status:v1 {"roadmap":"BunGAndNewtonStrata","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"relative tensor torsors (0.2), v-stackification of isocrystal families (0.8), locally profinite classifying stacks (0.9)","state":"partial"},{"id":"Layer 1","remaining":"straight Weyl comparison with B(G), general (nu, kappa) and basic kappa classification, J_b as inner form of a Levi, B(G,{mu}) for reductive G","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"a84a00ae988e1a049437933793dc8f38cd1f4eaa72b19621dbf08c9717b28e76","roadmap":"BunGAndNewtonStrata","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: BunGAndNewtonStrata

This file documents the status of the BunGAndNewtonStrata roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The B(G) arithmetic for GL_n is done, and so is Kottwitz's description of B(T) for every torus over a local field. For a general affine group there are B(G), the Newton morphism, basic classes, decent representatives, the defect and the σ-centralizer J_b. Layers 0 and 1 are partial for reductive G: straight classes are not yet compared with B(G), and there is no (ν, κ) classification. Layers 2–4 on Bun_G have not begun.

### Named results

- **The Newton classification for GL_n**: φ-conjugacy classes in GL_n over the Witt fraction field, or over Ĕ, [correspond to Newton vectors](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/LocalField.html#TauCeti.MaxUnramifiedCompletion.newtonVectorEquiv). The proof rests on the Dieudonné–Manin theorem that [every isocrystal has Newton slopes](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/DecentBasis/Existence.html#LinearMap.exists_hasNewtonSlopes).
- **The acceptable set B(GL_n, {μ})**: the classes satisfying Kottwitz's two conditions form a finite set with exactly one basic class. The Newton vector maps this set [bijectively onto the admissible Newton vectors](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/TwistedConjClasses/LocalField.html#TauCeti.MaxUnramifiedCompletion.bijOn_newtonVectorEquiv_acceptableClasses).
- **Kottwitz's theorem for tori**: for every torus T over a nonarchimedean local field, [B(T) ≅ X_*(T)_Γ](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/KottwitzSet/NormCoinvariants.html#TauCeti.TorusCommHopfAlgCat.nonempty_kottwitzSet_mulEquiv_coinvariants), with Kottwitz's norm representative. H¹(E, T) [is the torsion subgroup of B(T)](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/KottwitzSet/Torus/GaloisCohomology.html#TauCeti.MaxUnramifiedCompletion.galoisH1MulEquivTorsion).
- **The slope decomposition and the Newton morphism**: for any affine G over E and b ∈ G(Ĕ), the slope spaces of each representation are the weight spaces of a unique [Newton morphism](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SlopeProtorus/Newton/Existence.html#TauCeti.MaxUnramifiedCompletion.newtonHom) ν_b. Unramified Galois cohomology maps [onto the classes with trivial ν_b](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/KottwitzSet/NewtonKernel.html#TauCeti.MaxUnramifiedCompletion.range_nonabelianH1ToKottwitzSet).
- **The structure of J_b**: over Ĕ, J_b [is the centralizer of ν_b](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/SigmaCentralizer/Newton.html#TauCeti.MaxUnramifiedCompletion.kerOfSurjective_toBaseChangeTwistedCentralizer) for every b. When b is basic, J_b [is the inner twist of G by b](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/SigmaCentralizer/InnerForm.html#TauCeti.MaxUnramifiedCompletion.scalarConj_sigmaCentralizerBaseChangeIsoOfIsBasic_hom), and B(J_b) ≅ B(G). It is reductive when G is, for basic b in every characteristic and otherwise in characteristic zero.

### Notable definitions and infrastructure

- **The algebraic σ-centralizer** ([`sigmaCentralizer`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/SigmaCentralizer/Basic.html#TauCeti.MaxUnramifiedCompletion.sigmaCentralizer)): this affine E-group represents A ↦ {g : g b = b σ(g)}. For GL_n it is [the unit group of the isocrystal's endomorphism algebra](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/SigmaCentralizer/GeneralLinear.html#TauCeti.MaxUnramifiedCompletion.sigmaCentralizerIsoUnitGroup).
- **The Newton kernel** ([`newtonKernel`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/SlopeProtorus/Newton/Kernel.html#TauCeti.MaxUnramifiedCompletion.KottwitzSet.newtonKernel)): these are the classes with trivial Newton morphism. For groups with finite center it consists of exactly the basic classes, and for tori it is the torsion.
- **Families of G-isocrystals with their class map** ([`isocrystalPrestack`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Unramified/IsocrystalFamily.html#TauCeti.MaxUnramifiedCompletion.isocrystalPrestack)): a prestack on perfect algebras whose geometric points have a class in B(G) classifying families with a section.

### Roadmap coverage

**Layer 0 is partial.** §§0.6 and 0.7 are done. §0.8 is done except for the v-stackification to LG/Ad_σ LG. I found nothing for relative tensor torsors (§0.2) or locally profinite classifying stacks (§0.9).

**Layer 1 is partial.** Done:
- §§1.4, 1.5, 1.9, 1.14, 1.15, 1.16, 1.17, 1.22, 1.30, 1.42 and 1.46;
- §1.12 for smooth G;
- the GL_n cases of §§1.11, 1.23 and 1.33;
- §1.8 for abstract groups;
- parts 1–2 of §1.1;
- the definition of §1.18 and its adjoint criterion;
- the basic and GL_n cases of §1.34;
- the root-datum form of §1.25.

§1.36 is done except that the Newton point is shown to be the Galois average only for unramified tori. §1.47 is done except for part 2, the comparison with the endoscopic invariant. §1.13 is done except for two things: the inner-form-of-a-Levi statement, and reductivity for non-basic b in positive characteristic. §1.10 separates straight classes by (ν, κ) on root data, but there is no map to B(G). I found no general (ν, κ) injectivity (§1.11), no B(G, {μ}) for reductive G, and no κ-bijection for basic classes (§1.18).

**Layers 2, 3 and 4 are untouched.**

## The frontier

- **Finishing J_b** (§1.13): show that J_b is an inner form of the Levi subgroup M_b of the quasi-split inner form G*. Also prove reductivity for non-basic b in positive characteristic.
- **Straight Weyl comparison** (§1.10): on root data, two straight elements are already conjugate exactly when ν and κ agree. The map from straight classes to B(G), and its bijectivity, are missing; both depend on ReductiveGroupsPartII RG2.3–RG2.4.
- **The (ν, κ) classification, basic classes by κ, and B(G, {μ})** (§§1.11, 1.18, 1.23): each needs §1.10, and §1.18 also needs the reductive Kottwitz homomorphism of ReductiveGroupsPartII §RG2.1.5. The identification of π₁ of inner forms [as Galois modules](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Reductive/AbsoluteRootData/InnerTwist.html#TauCeti.AbsoluteRootData.fundamentalGroupRepresentationEquiv) is in place.
- **Tori beyond the unramified case** (§§1.36, 1.47): show that the Newton point of a ramified torus class is the Γ-average of its cocharacter. Then match the relative invariant with the endoscopic invariant in H¹(E, T).
- **The rest of Layer 0** (§§0.2, 0.8, 0.9): v-stackification of the isocrystal prestack, relative tensor torsors, and locally profinite classifying stacks. Layer 2's descent and uniformization need all three.

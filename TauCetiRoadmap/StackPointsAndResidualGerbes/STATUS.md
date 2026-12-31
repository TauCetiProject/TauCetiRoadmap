<!--tauceti-status:v1 {"roadmap":"StackPointsAndResidualGerbes","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.1; 0.2: fppf-local clause, separated/DM; 0.3: open substacks inherit smooth-local P; 0.4 ideals in QCoh; 0.5","state":"partial"},{"id":"Layer 1","remaining":"1.1; 1.2: closed points are finite type; 1.3: Lemma 101.19.4 descent direction, pseudo-torsor lemma; 1.4","state":"partial"},{"id":"Layer 2","remaining":"2.1 rigidification; 2.2 flatness of G and the section; 2.3, 2.4, 2.6; 2.5 diagonal criterion and Lemma 101.28.14","state":"partial"},{"id":"Layer 3","remaining":"3.1, the locally Noetherian core of 3.2, and 3.3–3.5 residual gerbes","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"ab273b57204dbd28536e386ad4014ce5a6e0e1cb29e3c25b880b7b201689094f","roadmap":"StackPointsAndResidualGerbes","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: StackPointsAndResidualGerbes

This file documents the status of the StackPointsAndResidualGerbes roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Monomorphisms (0.2), immersions and substacks (0.3), field-valued points (1.2) and gerbes over a stack (2.1) are each done except for a few named lemmas. The automorphism group space (1.3) lacks two lemmas. Gerbes with a section are classifying stacks (2.2), and gerbes are universal homeomorphisms (part of 2.5). Nothing has begun on smooth-local properties, ideals and reductions, finite type points, residual gerbes, decency, residue fields or tangent spaces.

### Named results

- **Gerbes with a section are classifying stacks**: a gerbe `X → U` over an fppf sheaf with a section `x` is equivalent to `[U/Isom(x, x)]`, with the trivial torsor going to `x` (Lemma 101.28.6, [`classifyingEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Gerbe/Section.html#TauCeti.AlgebraicGeometry.StackInGroupoids.Hom.IsGerbeOver.classifyingEquiv)).
- **The presentation correspondence for substacks**: for a presentation `U → X`, `Z ↦ U ×_X Z` is an order isomorphism from closed (open, locally closed) substacks onto invariant closed (open, locally closed) subspaces of `U` (Lemma 100.9.11, [`closedSubspaceOrderIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Substack/Subsheaf.html#TauCeti.AlgebraicGeometry.Substack.closedSubspaceOrderIso)).
- **Open substacks are open subsets of points**: `𝒰 ↦ |𝒰|` is a bijection from open substacks of `X` to open subsets of `|X|` (Lemma 100.9.12, [`opensEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Substack/Opens.html#TauCeti.AlgebraicGeometry.Substack.opensEquiv)).
- **Rigidity of monomorphisms**: a monomorphism into a stack with a suitable field-valued point is either empty or an equivalence. The point's hypothesis is phrased as fppf-local essential surjectivity (Lemma 100.11.4, [`isFiberwiseEquiv_or_isEmpty`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Monomorphism/Rigidity.html#TauCeti.AlgebraicGeometry.StackInGroupoids.Hom.IsMonomorphism.isFiberwiseEquiv_or_isEmpty)).
- **Gerbes are universal homeomorphisms**: for a gerbe `X → Y` and any `Y' → Y`, `|Y' ×_Y X| → |Y'|` is a homeomorphism (Lemma 101.28.13, [`isHomeomorph_pointSetMap_fst`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/PointSet/Gerbe.html#TauCeti.AlgebraicGeometry.StackInGroupoids.twoFiberProduct.isHomeomorph_pointSetMap_fst)).

### Notable definitions and infrastructure

- **Substacks** ([`Substack`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Substack.html#TauCeti.AlgebraicGeometry.Substack)) are fppf-local, isomorphism-closed properties of objects. They now [descend to invariant substacks of any presentation](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Substack/Descent.html#TauCeti.AlgebraicGeometry.Substack.descentOrderIso). For a scheme atlas, closed substacks correspond to [invariant ideal sheaves](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Substack/Subscheme.html#TauCeti.AlgebraicGeometry.Substack.closedSubschemeOrderIso), which is the scheme-level half of 0.4.
- **The automorphism group as a group algebraic space** ([`groupSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/AutomorphismGroupSpace/GroupSpace.html#TauCeti.AlgebraicGeometry.StackInGroupoids.automorphismGroupSpace.groupSpace)): `G_x` carries its group law, is functorial and compatible with base change, and is [the stabiliser of a presentation](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/AutomorphismGroupSpace/Stabilizer.html#TauCeti.AlgebraicGeometry.StackInGroupoids.automorphismGroupSpace.groupSpaceIsoStabilizerAt) (Lemma 101.5.7).
- **The groupoid of isomorphisms** of a morphism `U → X` from an algebraic space ([`isomGroupoidSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/IsomGroupoid.html#TauCeti.AlgebraicGeometry.StackInGroupoids.Hom.isomGroupoidSpace)) is the groupoid in algebraic spaces behind both the classifying-stack equivalence and the stabiliser comparison.

### Roadmap coverage

- **Layer 0 is partial.** 0.2 lacks only the fppf-local clause of Lemma 100.8.4 and Lemma 101.4.15 (monomorphisms are separated and DM). 0.3 is done except for the bullet that open substacks inherit smooth-local properties, which waits on 0.1. I searched for 0.1, the ideal correspondence in `QCoh` of 0.4, and 0.5, and found nothing.
- **Layer 1 is partial.** 1.2 is done except that closed points are of finite type. 1.3 lacks Lemma 101.19.4 and the pseudo-torsor lemma. Only the pullback direction of 101.19.4 is in the tree. 1.1 and 1.4 have nothing.
- **Layer 2 is partial.** 2.1 lacks the comparison with rigidification. In 2.2 the equivalence is proved, but flatness of `G → U` and of the section are not. In 2.5 only the universal homeomorphism is proved. 2.3, 2.4 and 2.6 have nothing.
- **Layer 3 is partial.** The first half of 3.2 is proved. 3.1, the locally Noetherian core of 3.2, and 3.3–3.5 have nothing.
- **Layers 4–7 are untouched.**

## The frontier

- **Flatness of a gerbe with a section (2.2, 2.3)**: show that `G → U` and the section `U → X` are flat and locally of finite presentation, then the fppf-local description of gerbes. This needs gap:flat-groupoid-quotients.
- **Finishing `G_x` (1.3)**: prove the descent direction of Lemma 101.19.4, which needs gap:isomorphism-fpqc-local-spaces, and the pseudo-torsor lemma 101.5.4.
- **Smooth-local properties of stacks (0.1)**: define reduced, regular and locally Noetherian stacks through a smooth atlas. This unlocks the last bullet of 0.3, the reduction (0.5) and 2.6, and needs gap:reduced-regular-smooth-local.
- **Closed substacks and quasi-coherent ideals (0.4)**: the correspondence with invariant ideal sheaves on a scheme atlas is in place. Moving it to ideals in `Stacks.QCoh 𝒳` needs gap:qcoh-stacks-abelian-tensor.
- **The fppf-local criterion for monomorphisms (0.2)**: descent of representability by algebraic spaces is gap:stack-morphism-permanence. "Separated and DM" waits on gap:stack-separation-axioms.

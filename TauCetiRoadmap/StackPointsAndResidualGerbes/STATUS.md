<!--tauceti-status:v1 {"roadmap":"StackPointsAndResidualGerbes","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.2: fppf-local criterion, separated/DM; 0.3: topology of |i|, presentation correspondence, open substacks vs open subsets; 0.1, 0.4, 0.5","state":"partial"},{"id":"Layer 1","remaining":"1.1; 1.3: Lemma 101.19.4, stabiliser of a presentation, pseudo-torsor lemma; 1.4","state":"partial"},{"id":"Layer 2","remaining":"2.1: comparison with rigidification; 2.2–2.6","state":"partial"},{"id":"Layer 3","remaining":"3.1, the locally Noetherian core of 3.2, and 3.3–3.5 residual gerbes","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"ab273b57204dbd28536e386ad4014ce5a6e0e1cb29e3c25b880b7b201689094f","roadmap":"StackPointsAndResidualGerbes","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: StackPointsAndResidualGerbes

This file documents the status of the StackPointsAndResidualGerbes roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Monomorphisms (0.2), immersions and substacks (0.3) and gerbes over a stack (2.1) are each done except for a few named lemmas. Field-valued points (1.2) are done, and the automorphism group space (1.3) is done apart from three lemmas. Rigidity of monomorphisms, the first half of 3.2, is proved. Nothing has begun on smooth-local properties, closed substacks and reductions, finite type points, Layers 2.2–2.6, residual gerbes, decency, residue fields or tangent spaces.

### Named results

- **Monomorphisms are the fully faithful representable morphisms**: a morphism of stacks is a monomorphism exactly when it is representable by algebraic spaces and fully faithful on fibres. This is Stacks Lemma 100.8.4 without its fppf-local clause ([`isMonomorphism_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Monomorphism.html#TauCeti.AlgebraicGeometry.StackInGroupoids.Hom.isMonomorphism_iff)).
- **Rigidity of monomorphisms**: a monomorphism into a stack with a suitable field-valued point is either empty or an equivalence (Lemma 100.11.4). The point's hypothesis is phrased as fppf-local essential surjectivity ([`isFiberwiseEquiv_or_isEmpty`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Monomorphism/Rigidity.html#TauCeti.AlgebraicGeometry.StackInGroupoids.Hom.IsMonomorphism.isFiberwiseEquiv_or_isEmpty)).
- **Descent of gerbes**: if the base change of `𝒳 → 𝒴` along an fppf-locally essentially surjective map is a gerbe, then so is `𝒳 → 𝒴` (Lemma 101.28.5). Base change and composition of gerbes (Lemmas 101.28.3–4) are proved alongside it ([`isGerbeOver_of_fst`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Gerbe/Over.html#TauCeti.AlgebraicGeometry.StackInGroupoids.twoFiberProduct.isGerbeOver_of_fst)).
- **Immersions are inclusions of locally closed substacks**: every immersion factors, through a unique locally closed substack, as an equivalence onto it followed by its inclusion (Lemma 100.9.10). The open and closed cases hold too ([`existsUnique_isLocallyClosed_isFiberwiseEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Substack.html#TauCeti.AlgebraicGeometry.Substack.existsUnique_isLocallyClosed_isFiberwiseEquiv)).
- **The base of a gerbe**: the base `𝒳^♭` is the fppf sheafification of `T ↦ Ob 𝒳(T)/≅`. It is unique, and every map from `𝒳` to a sheaf factors uniquely through it (Lemma 101.28.2, [`moduliSheafIsoGerbeBase`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Gerbe.html#TauCeti.AlgebraicGeometry.StackInGroupoids.moduliSheafIsoGerbeBase)).

### Notable definitions and infrastructure

- **Representable properties of morphisms** ([`RepresentableProperty`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Representable/Property.html#TauCeti.AlgebraicGeometry.RepresentableProperty)) turn properties of morphisms of algebraic spaces into properties of morphisms of stacks. Monomorphisms and all three kinds of immersion are defined this way.
- **Substacks** ([`Substack`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Substack.html#TauCeti.AlgebraicGeometry.Substack)) are fppf-local, isomorphism-closed properties of objects. They give the range of any fully faithful morphism. This is the language in which closed substacks (0.4), the reduction (0.5) and residual gerbes will be stated.
- **The automorphism group space** ([`automorphismGroupSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/AutomorphismGroupSpace.html#TauCeti.AlgebraicGeometry.StackInGroupoids.automorphismGroupSpace)) `G_x` is the base change of the inertia, and it is compatible with base change. Its pointwise version, [`AutomorphismGroupHas`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/AutomorphismGroupSpace/Point.html#TauCeti.AlgebraicGeometry.StackInGroupoids.AutomorphismGroupHas), does not depend on the representative (Lemma 101.19.2) for properties invariant under field extension.

### Roadmap coverage

- **Layer 0 is partial.** 0.2 lacks only the fppf-local clause of Lemma 100.8.4 and Lemma 101.4.15 (monomorphisms are separated and DM). 0.3 has its definitions, base change, composition, fppf-locality on the target, the fact that immersions are monomorphisms and injective on points, and the unique factorisation through substacks. Four things are missing from 0.3: that `|i|` is a homeomorphism onto a locally closed subset, the correspondence with invariant subspaces of a presentation, open substacks as open subsets of `|𝒳|`, and the open-substack bullet that depends on 0.1. I searched for 0.1, 0.4 and 0.5 and found nothing.
- **Layer 1 is partial.** 1.2 is done except that closed points are of finite type. 1.3 lacks Lemma 101.19.4, the stabiliser of a general presentation and the pseudo-torsor lemma. 1.1 and 1.4 have nothing.
- **Layer 2 is partial.** 2.1 is done except the comparison with rigidification. Its descent clause is stated for fppf-locally essentially surjective maps, and for flat surjections that are representable by algebraic spaces. 2.2–2.6 have nothing.
- **Layer 3 is partial.** The first half of 3.2 is proved, and field-valued points are known to lift through monomorphisms when their point lies in the image. 3.1, the locally Noetherian core of 3.2, and 3.3–3.5 have nothing.
- **Layers 4–7 are untouched.**

## The frontier

- **Open substacks and points (0.3)**: show that `|i|` of an immersion is a homeomorphism onto a locally closed subset, and that open substacks correspond to open subsets of `|𝒳|`. The presentation correspondence also needs gap:flat-groupoid-quotients.
- **Gerbes with a section are classifying stacks (2.2)**: `BG` of an affine group scheme is now known to be a gerbe. The equivalence `[U/G] ≃ 𝒳` needs gap:flat-groupoid-quotients.
- **Finishing `G_x` (1.3)**: Lemma 101.19.4 and the pseudo-torsor lemma remain. The stabiliser of a presentation needs gap:inertia-of-presentations.
- **The fppf-local criterion for monomorphisms (0.2)**: full faithfulness now descends along fppf-locally essentially surjective maps. Descent of representability by algebraic spaces does not yet, and is gap:stack-morphism-permanence. "Separated and DM" waits on gap:stack-separation-axioms.
- **Comparison with rigidification (2.1)**: this needs AlgebraicModuliForArithmeticGeometry §5.1's rigidification, which I could not find in the tree.

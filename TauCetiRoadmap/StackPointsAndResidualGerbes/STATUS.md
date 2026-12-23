<!--tauceti-status:v1 {"roadmap":"StackPointsAndResidualGerbes","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.2: fppf-local criterion and separated/DM; 0.1, 0.3, 0.4 and 0.5 not begun","state":"partial"},{"id":"Layer 1","remaining":"1.1 finite type points; 1.3 independence of representative, presentation stabiliser, pseudo-torsor; 1.4","state":"partial"},{"id":"Layer 2","remaining":"2.1 gerbes over algebraic stacks with base change, composition, descent, rigidification; 2.2–2.6","state":"partial"},{"id":"Layer 3","remaining":"3.1, the locally Noetherian core of 3.2, and 3.3–3.5 residual gerbes","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"ab273b57204dbd28536e386ad4014ce5a6e0e1cb29e3c25b880b7b201689094f","roadmap":"StackPointsAndResidualGerbes","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: StackPointsAndResidualGerbes

This file documents the status of the StackPointsAndResidualGerbes roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Monomorphisms of algebraic stacks (0.2) are done except for the fppf-local criterion and the claim that they are separated and DM. Rigidity of monomorphisms (the first half of 3.2) is proved. Field-valued points (1.2) are done, and the automorphism group space `G_x` (1.3) and the base of a gerbe (2.1) exist with their core properties. Everything else is untouched: smooth-local properties, immersions and substacks, finite type points, classifying gerbes, residual gerbes, decency, residue fields and tangent spaces.

### Named results

- **Monomorphisms are the fully faithful representable morphisms**: a morphism of stacks in groupoids is a monomorphism exactly when it is representable by algebraic spaces and fully faithful on fibres. Equivalently, it is representable and its relative diagonal is an equivalence. This is Stacks Lemma 100.8.4 without its fppf-local clause ([`isMonomorphism_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Monomorphism.html#TauCeti.AlgebraicGeometry.StackInGroupoids.Hom.isMonomorphism_iff)).
- **Rigidity of monomorphisms**: a monomorphism into a stack with a suitable field-valued point is either empty or an equivalence (Lemma 100.11.4). The point's hypothesis is fppf-local essential surjectivity rather than flatness and finite presentation. The result rests on the rigidity of monomorphisms of algebraic spaces into `Spec k` (Lemma 67.10.8) ([`isFiberwiseEquiv_or_isEmpty`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Monomorphism/Rigidity.html#TauCeti.AlgebraicGeometry.StackInGroupoids.Hom.IsMonomorphism.isFiberwiseEquiv_or_isEmpty)).
- **The automorphism group space is the base change of the inertia**: for `x` over a scheme `T`, the sheaf `G_x` of automorphisms of pullbacks of `x` is `T ×_𝒳 I_𝒳`. It is an algebraic space when the diagonal is representable ([`isFiberwiseEquiv_toTwoFiberProduct`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/AutomorphismGroupSpace.html#TauCeti.AlgebraicGeometry.StackInGroupoids.automorphismGroupSpace.isFiberwiseEquiv_toTwoFiberProduct)).
- **Monomorphisms preserve automorphism groups**: a monomorphism `f` induces isomorphisms `G_x ≅ G_{f x}`, and so does any fiberwise fully faithful morphism ([`inducesIsoOnAutomorphismGroups`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/AutomorphismGroupSpace.html#TauCeti.AlgebraicGeometry.StackInGroupoids.Hom.IsMonomorphism.inducesIsoOnAutomorphismGroups)).
- **The base of a gerbe**: for a gerbe `𝒳`, the base `𝒳^♭` is the fppf sheafification of `T ↦ Ob 𝒳(T)/≅`. It is unique, and every map from `𝒳` to a sheaf factors uniquely through it. This is Lemma 101.28.2 ([`moduliSheafIsoGerbeBase`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Gerbe.html#TauCeti.AlgebraicGeometry.StackInGroupoids.moduliSheafIsoGerbeBase)).

### Notable definitions and infrastructure

- **Representable properties of morphisms** ([`RepresentableProperty`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/Representable/Property.html#TauCeti.AlgebraicGeometry.RepresentableProperty)) turn properties of morphisms of algebraic spaces into properties of morphisms of stacks that are stable under base change. Monomorphisms are defined this way, and immersions (0.3) will be too.
- **The field-valued point map** ([`pointOfObject`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/PointSet.html#TauCeti.AlgebraicGeometry.SchPseudofunctor.pointOfObject)) relates isomorphism classes of objects over fields to points of `|𝒳|`. Its image and its fibres are described.
- **Automorphisms in quotient stacks** ([`autMulEquivStabilizer`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Action/Quotient/Stabilizer.html#CategoryTheory.ModObj.actionQuotient.autMulEquivStabilizer)) identify the automorphisms of a point of `[X/G]` with its stabiliser. This makes the roadmap's checks on `BG` and `[𝔸¹/𝔾_m]` computable.

### Roadmap coverage

- **Layer 0 is partial.** 0.2 has its characterisations, rigidity into a field, base change, composition, injectivity on points, the diagonal square and the inertia statement. It lacks the fppf-local clause of Lemma 100.8.4 and Lemma 101.4.15 (monomorphisms are separated and DM). I searched the tree for 0.1, 0.3, 0.4 and 0.5 and found nothing.
- **Layer 1 is partial.** 1.2 is done, except the claim that closed points are of finite type. In 1.3, `G_x` exists with base change, the monomorphism clause and the quotient-stack stabiliser. Three things are missing there: independence of the representative under field extension (Lemmas 101.19.2 and 101.19.4), the stabiliser of a general presentation, and the pseudo-torsor lemma. 1.1 and 1.4 have nothing.
- **Layer 2 is partial.** 2.1 has gerbes over some algebraic space, the base and its uniqueness, and invariance under equivalence. It lacks gerbes over an algebraic stack with their base change, composition and descent, and the comparison with rigidification. 2.2–2.6 have nothing.
- **Layer 3 is partial.** The first half of 3.2 is done. The locally Noetherian core, 3.1 and 3.3–3.5 have nothing.
- **Layers 4–7 are untouched.**

## The frontier

- **Gerbes over an algebraic stack (2.1)**: specialise the site-level relative gerbe to morphisms of algebraic stacks. The site level already has [composition](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/RelativeGerbe/Composition.html#CategoryTheory.Pseudofunctor.StrongTrans.isRelativeGerbe_comp) and [base change](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/RelativeGerbe.html#CategoryTheory.Pseudofunctor.StrongTrans.isRelativeGerbe_twoFiberProduct_snd). Descent needs gap:stack-morphism-permanence.
- **Finishing `G_x` (1.3)**: prove the base change formula `G_{x'} = G_x ×_k k'` for field extensions and derive independence of the representative. This needs gap:isomorphism-fpqc-local-spaces. The stabiliser of a presentation needs gap:inertia-of-presentations.
- **Finishing monomorphisms (0.2)**: the fppf-local criterion waits on gap:stack-morphism-permanence, and "separated and DM" waits on gap:stack-separation-axioms.
- **Gerbes with a section are classifying stacks (2.2)**: `[U/G] ≃ 𝒳`. The quotient-stack stabiliser computation is in place. The equivalence needs gap:flat-groupoid-quotients.
- **Reduced one-point stacks and the locally Noetherian core (3.1, second half of 3.2)**: with rigidity proved, these are the next step toward residual gerbes. They need 0.1's reducedness and gap:flat-groupoid-quotients.

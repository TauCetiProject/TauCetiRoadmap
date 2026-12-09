<!--tauceti-status:v1 {"roadmap":"StackPointsAndResidualGerbes","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.2 representable monomorphisms, their equivalence with fiberwise full faithfulness, rigidity into a field; 0.1, 0.3, 0.4, 0.5","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"98842de62607b15c50bd249c9e73e7f825799a1fe734471223c3baae4609768d","roadmap":"StackPointsAndResidualGerbes","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: StackPointsAndResidualGerbes

This file documents the status of the StackPointsAndResidualGerbes roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This is the roadmap's first report. The only work it can see is the start of Layer 0.2, monomorphisms of algebraic stacks: a fiberwise fully faithful notion together with its diagonal criterion. No milestone of any layer is complete. The supplied material does not establish whether anything for Layers 1–7, or for the rest of Layer 0, landed before this report's window, so those layers are recorded as unassessed and not as untouched.

### Named results

- **The diagonal criterion for fully faithful morphisms** — a morphism of stacks in groupoids is fully faithful on every fibre exactly when its relative diagonal `X → X ×_Y X` is a fiberwise equivalence. This is the "fully faithful ⟺ diagonal is an equivalence" part of Stacks Lemma 100.8.4 ([`isFiberwiseFullyFaithful_iff_isFiberwiseEquiv_diagonal`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/FullyFaithful.html#TauCeti.AlgebraicGeometry.StackInGroupoids.Hom.isFiberwiseFullyFaithful_iff_isFiberwiseEquiv_diagonal)).
- **Checking full faithfulness after base change to schemes** — a morphism is fiberwise fully faithful exactly when its base change `T ×_Y X → T` along every morphism from a scheme is ([`isFiberwiseFullyFaithful_iff_forall_fst`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/FullyFaithful.html#TauCeti.AlgebraicGeometry.StackInGroupoids.Hom.isFiberwiseFullyFaithful_iff_forall_fst)). The property is also stable under 2-base change ([`isFiberwiseFullyFaithful_fst`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/FullyFaithful.html#TauCeti.AlgebraicGeometry.StackInGroupoids.twoFiberProduct.isFiberwiseFullyFaithful_fst)).
- **Agreement with monomorphisms of sheaves** — for a morphism of fppf sheaves, viewed as a morphism of stacks in setoids, being fiberwise fully faithful is the same as being a monomorphism ([`isFiberwiseFullyFaithful_ofSheafMap_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/FullyFaithful.html#TauCeti.AlgebraicGeometry.StackInGroupoids.Hom.isFiberwiseFullyFaithful_ofSheafMap_iff)).
- **The diagonal of a categorical pullback** — the diagonal functor `A ⥤ F ⊡ F` is an equivalence exactly when `F` is faithful and every isomorphism `F a ≅ F a'` comes from one `a ≅ a'`. When the target is a groupoid, this happens exactly when `F` is fully faithful ([`isEquivalence_diag_iff_of_isGroupoid`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Limits/Shapes/Pullback/Categorical/Diagonal.html#CategoryTheory.Limits.CategoricalPullback.isEquivalence_diag_iff_of_isGroupoid)).

### Notable definitions and infrastructure

- **Fiberwise fully faithful morphisms** ([`IsFiberwiseFullyFaithful`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Stack/FullyFaithful.html#TauCeti.AlgebraicGeometry.StackInGroupoids.Hom.IsFiberwiseFullyFaithful)) are the categorical half of the roadmap's monomorphism. They are what the four-way equivalence of 0.2 will compare against the representable definition.
- **The relative diagonal into a 2-fibre product** ([`twoFiberProduct.diagonal`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Bicategory/Functor/TwoFiberProduct/Diagonal.html#TauCeti.Stack.twoFiberProduct.diagonal)) is defined for any strong transformation, and its components are identified with diagonal functors into categorical self-pullbacks.

### Roadmap coverage

Layer 0 is partial. Of 0.2, the equivalence between fiberwise full faithfulness and the relative diagonal being an equivalence is proved. Still missing from 0.2 are the representable definition of a monomorphism, its equivalence with the fully faithful notion and with the fppf-local criterion, the rigidity of monomorphisms into a field, and the API (composition, inertia, separated and DM). Nothing for 0.1, 0.3, 0.4 or 0.5 is visible in the supplied material. Layers 1–7 are unassessed. This report's evidence covers one short window, and no earlier report exists to say what landed before it.

## The frontier

- **Monomorphisms of algebraic stacks (0.2)** — define the monomorphism as `RepresentableProperty` for monomorphisms of algebraic spaces, then prove it is equivalent to the fiberwise fully faithful notion now in place. The sheaf-level agreement result is the natural bridge. This needs the stack-morphism permanence gap named in the README (Lemmas 100.3.1 and 100.3.3).
- **Rigidity of monomorphisms into a field (0.2)** — a monomorphism from a nonempty algebraic space to `Spec k` is an isomorphism. The README's proof goes through fpqc descent of étaleness and an étale atlas. Layer 3.2's rigidity of monomorphisms into one-point stacks builds on it.
- **Reduced and regular algebraic stacks (0.1)** — smooth-local properties of stacks, independent of the atlas. They are blocked in part on the README's reduced-regular-smooth-local gap.
- **Immersions and substacks (0.3)** — once 0.2 is done, define open, closed and locally closed substacks, prove that immersions are monomorphisms, and give the description of substacks through a presentation.

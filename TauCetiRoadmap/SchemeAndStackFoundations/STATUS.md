<!--tauceti-status:v1 {"roadmap":"SchemeAndStackFoundations","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"integral-point descent (0.9), Néron–Popescu (0.15), Nagata for complete local rings (0.20), G-ring permanence (0.21), 0.23a without p = 0, 0.25–0.26","state":"partial"},{"id":"Layer 1","remaining":"étale quotient theorem without a representable-diagonal hypothesis (1.6), Artin's bootstrap (1.14a), Keel–Mori and most of 1.19–1.25","state":"partial"},{"id":"Layer 2","remaining":"compact-implies-perfect, perfect generation and Tor-independent base change (2.18), duality from 2.19 on","state":"partial"},{"id":"Layer 3","remaining":"Serre duality on Cohen–Macaulay curves (3.3), norm multiplicativity, pullback and composition (3.5), Picard stacks (3.7), 3.8 beyond Hopf algebras","state":"partial"},{"id":"Layer 4","remaining":"formal smoothness beyond affine maps (4.1), Schlessinger's theorem (4.4), flattening and domination (4.12), Grothendieck existence (4.9–4.10), nc_to_snc","state":"partial"},{"id":"Layer 5","remaining":"c_1 on Chow groups (5.3), surjectivity of p^* for vector bundles (5.2), Gysin maps (5.5) onward, Hodge index","state":"partial"}],"readme_sha":"507107fa1edb932f38422e6782e90c5f3b68e74651c69566d35632b84b0ce4c2","roadmap":"SchemeAndStackFoundations","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: SchemeAndStackFoundations

This file documents the status of the SchemeAndStackFoundations roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All six layers are partial, and none of the end theorems has been reached. Keel–Mori, coherent duality, Schlessinger's theorem, Grothendieck existence and Grothendieck–Riemann–Roch are all still open. Perfect complexes are now known to be compact, but perfect generation is not yet proved.

### Named results

- **Étale Hilbert 90**: [the Picard group of a scheme is `H¹(X_ét, 𝔾_m)`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Etale/Cohomology.html#AlgebraicGeometry.Scheme.hilbert90), and it agrees with the Zariski and fppf `H¹` of the units (§2.11; Stacks 03P8).
- **The base-change square on Chow groups**: [`f^* g_* = g'_* f'^*`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/BaseChange.html#TauCeti.AlgebraicGeometry.Chow.ChowGroup.flatPullback_properPushforward) holds for `f` flat and `g` proper (Fulton, Proposition 1.7; §5.2).
- **Presentations of algebraic spaces**: [every algebraic space is `U/R`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AlgebraicSpace/Presentation.html#TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace.exists_presentation) for an étale equivalence relation `R` on a scheme `U` (§1.6; Stacks 0262).
- **Fppf descent of quasi-finite morphisms**: a map from an fppf sheaf to a scheme is [representable by a separated, locally quasi-finite morphism](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Descent/QuasiFinite/Representable.html#TauCeti.AlgebraicGeometry.presheaf_locallyOfFiniteType_inf_locallyQuasiFinite_inf_isSeparated_of_isSheaf) as soon as it becomes so after an fppf base change (§1.2).
- **Proper curves are projective**: [an integral scheme of dimension one that is proper over a field is projective, even when it is singular](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/Projectivity.html#AlgebraicGeometry.Scheme.isProjectiveOver_of_isCurveOver) (§3.1).

### Notable definitions and infrastructure

- **Points of an algebraic space.** [The space `|F|`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AlgebraicSpace/Points/Basic.html#TauCeti.AlgebraicGeometry.Spaces.pointSet), made of field-valued points, has [the open subspaces as its open sets](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AlgebraicSpace/Points/Opens.html#TauCeti.AlgebraicGeometry.Spaces.opensEquiv) (§1.7).
- **Stacks and quotients.** Stackification of an arbitrary pseudofunctor [has its 2-categorical universal property](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/Descent/Stackification/OfPseudofunctor/Universal.html#TauCeti.Stack.stackificationOfPseudofunctorUniversal).
- **Compactness in `D_QCoh`.** [Brown representability](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Triangulated/Compact/BrownRepresentability.html#CategoryTheory.Functor.exists_bijective_of_isHomological) holds for compactly generated triangulated categories. On a quasi-compact quasi-separated scheme, [perfect objects are compact](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Perfect/Compact.html#AlgebraicGeometry.Scheme.Modules.isCompactForCoproducts_of_isPerfect) in `D_QCoh` (Stacks 36.17.1, one direction). On any affine scheme, [`D_QCoh` is the derived category of the global sections](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Derived/DQCoh/Affine.html#TauCeti.AlgebraicGeometry.Coherent.DQCoh.affineEquivOfIsAffine).

### Roadmap coverage

- **Layer 0 (partial)** has relative Proj, Hartogs, Noetherian approximation, henselization, excellent schemes, Chow's lemma and §0.23a in characteristic `p`. It also has local fibre dimension. Still open: integral-point descent (§0.9), Néron–Popescu (§0.15), Nagata for complete local rings (§0.20; only complete DVRs are done), G-ring permanence (§0.21), §0.23a without `p = 0`, and §§0.25–0.26.
- **Layer 1 (partial)** has fpqc and fppf descent, presentations and points of algebraic spaces, stackification, gerbes, quotient stacks and affine Galois descent. Still open: the étale quotient theorem without assuming a representable diagonal (§1.6), Artin's bootstrap (§1.14a), and Keel–Mori with most of §§1.19–1.25.
- **Layer 2 (partial)** has:
  - Leray, Serre vanishing, Hilbert 90, Kummer and Artin–Schreier exactness, and fppf cohomology;
  - cohomology with supports;
  - in §2.18, the affine comparison and the compactness of perfect objects.

  Still open: compact-implies-perfect, perfect generation and Tor-independent base change (§2.18), and duality from §2.19 on.
- **Layer 3 (partial)** has:
  - §3.1;
  - period and index in genus zero;
  - degrees of determinants, duals, tensor products and finite flat pullbacks,, and Stacks 0AYV;
  - norms of line-bundle classes with base change and degree preservation.

  Still open: Serre duality on Cohen–Macaulay curves (§3.3), multiplicativity, pullback and composition of norms (§3.5), Picard stacks (§3.7), and §3.8 beyond the affine Hopf-algebra case.
- **Layer 4 (partial)** has thickenings, `Spf`, coherent formal modules, generic flatness and Chow's lemma. Still open: §4.1 beyond affine maps, Schlessinger's theorem, flattening and domination (§4.12), formal functions, Grothendieck existence and `nc_to_snc`.
- **Layer 5 (partial)** has §5.2 apart from the vector-bundle surjectivity, `c₁` on cycles with its projection formula, normal cones, and surface Riemann–Roch without `K`. Still open: `c₁` on Chow groups, Gysin maps (§5.5) and the Hodge index theorem.

## The frontier

- **Perfect generation of `D_QCoh` (§2.18).** Perfect objects are compact, and Brown representability is available. What remains is the converse, that compact objects are perfect, and the existence of a single perfect generator on a quasi-compact quasi-separated scheme (Stacks 09IS).
- **The étale quotient theorem (§1.6).** `U/R` is [an algebraic space exactly when its diagonal is representable](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AlgebraicSpace/QuotientSheaf/Space.html#TauCeti.AlgebraicGeometry.Spaces.quotientSpace.isAlgebraicSpace_iff). What remains is to prove that the diagonal is representable by schemes, as in Stacks 02WW.
- **The first Chern class on Chow groups (§5.3).** [`c₁(L) ∩ −`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/FirstChernClass.html#TauCeti.AlgebraicGeometry.Chow.cyclesC1) is defined on cycles. What remains is to show that it kills rationally trivial cycles, then commutativity and compatibility with flat pullback.
- **Pullback along vector bundles (§5.2).** For a bundle of rank `r`, what remains is the vanishing of `CH_j(𝔸^r_κ)` for `j < r`. Only [codimension one](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/AffineSpace.html#TauCeti.AlgebraicGeometry.Chow.subsingleton_chowGroup_affineSpace) and `CH_0(𝔸¹)` are in place.
- **Norms of line bundles (§3.5).** Norms have base change, the determinant identity and degree preservation. Still missing: `Norm(L ⊗ M) = Norm L ⊗ Norm M`, `Norm(π^* N) = N^{⊗ d}` and `Norm_{π∘ρ} = Norm_π ∘ Norm_ρ`.

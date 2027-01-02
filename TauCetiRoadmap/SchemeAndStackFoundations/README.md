# Roadmap: scheme, stack, cohomology and intersection foundations

**Summary.** This roadmap is the general algebraic geometry that the arithmetic roadmaps stand on: relative Proj, henselian pairs and excellent rings; descent, algebraic spaces, torsors and algebraic stacks; cohomology on the Zariski, Nisnevich, étale, fppf and pro-étale sites with coherent duality and Brauer groups; curves, divisors and Picard functors; deformations, formal schemes, algebraization and de Jong's alterations; and Chow groups with Chern classes, Riemann–Roch and the Hodge index theorem. We want it because Mathlib provides schemes, their morphisms and much of the abstract categorical infrastructure, but the stacks, site cohomology, duality and alterations needed for Shimura varieties, moduli of curves and abelian varieties, Galois representations in étale cohomology and the comparison theorems of p-adic Hodge theory still require substantial shared development. Rather than let each arithmetic roadmap rebuild a private version, this roadmap fixes one set of carriers and statements that the others import and cite.

This roadmap builds the general algebraic geometry that the arithmetic roadmaps of Tau Ceti stand
on and that neither Mathlib nor another Tau Ceti roadmap owns. From Mathlib's `AlgebraicGeometry.Scheme`,
its morphism classes and its big and small sites, and from the Tau Ceti library's quasi-coherent
algebras, line-bundle classes, divisors and models of curves, it builds six layers: the
scheme-theoretic base (relative Proj, extension of coherent sheaves, the local structure of morphisms
locally of finite type, henselian pairs, excellent rings, perfect schemes, ideal sheaves);
descent, algebraic spaces, torsors, quotients and algebraic stacks; sheaf cohomology on sites with
the comparison of the Zariski, Nisnevich, étale, fppf and pro-étale topologies, coherent Grothendieck
duality, Brauer groups and equivariant cohomology; the curve, divisor and Picard theory that glues the
existing curve roadmaps together; infinitesimal deformations, formal schemes and algebraization,
modifications, the moduli stack of stable pointed curves and de Jong's alterations; and Chow groups
with Chern classes, intersection products, Riemann–Roch and the Hodge index theorem. Its end theorems
are that complete Noetherian local rings and quasi-excellent rings are Nagata, and linear Noether
normalization in prescribed generators (Layer 0), Artin's bootstrap theorem and the Keel–Mori theorem (Layer 1), coherent Grothendieck duality
and the Brauer class of an Azumaya algebra (Layer 2), the Picard torsors of a curve without a rational point (Layer 3), Schlessinger's
theorem, Grothendieck's existence theorem for coherent modules, algebraization of compatible
morphisms and de Jong's alteration theorems
(Layer 4), and Grothendieck–Riemann–Roch, the Hodge index theorem and the Weil bound for curves over
finite fields (Layer 5). Every object is defined on Mathlib's `Scheme`; every theorem names its
hypotheses.

| Layer | Title | What it delivers |
|---|---|---|
| [0](#layer-0-schemes-and-morphisms) | Schemes and morphisms | direct-image algebras and the comparisons of the relative Proj, coherent extension and Hartogs, dimension theory and limits, good reduction at almost all primes and Zariski density of infinite families of divisors (§§0.9a–0.9b), henselian pairs, unibranch criteria, the Hartogs characterisation of `(S_2)`, CM- and `(S_n)`-quasi-excellence, Nagata, J-2 and excellent rings, the perfection of schemes, étale topological invariance (§0.23a), ideal-sheaf comparisons; over Tau Ceti's catenary, Cohen–Macaulay, Japanese and Nagata, universal-homeomorphism, perfect-scheme, Frobenius (§0.29) and normal-scheme (§0.30) packages |
| [1](#layer-1-descent-algebraic-spaces-and-stacks) | Descent, algebraic spaces and stacks | fpqc/fppf descent, algebraic spaces, group spaces, groupoids, torsors and quotients, algebraic and Deligne–Mumford stacks, moduli spaces, Galois gerbs |
| [2](#layer-2-sites-and-scheme-cohomology) | Sites and scheme cohomology | site cohomology and torsors, quasi-coherent cohomology and supports, topology comparisons, the Nisnevich site, pro-étale site foundations, coherent duality, Brauer groups, equivariant cohomology |
| [3](#layer-3-curves-divisors-and-picard-objects) | Curves, divisors and Picard objects | genus checks, degrees and duality for vector bundles on curves, Picard groups, groupoids, norms and torsors, Picard stacks and Abel maps |
| [4](#layer-4-deformations-formal-schemes-models-and-alterations) | Deformations, formal schemes, models and alterations | thickenings and lifting, deformation functors, hulls and obstruction theories, adic thickening systems and algebraization, strict transforms of Tau Ceti's modifications, stable pointed curves, alterations |
| 5 | Intersection theory and Riemann–Roch | Chow groups, pushforward and pullback, Chern classes, Gysin maps and intersection products, K-theoretic pushforward and Riemann–Roch, surfaces and the Weil bound |

Construction follows the `*Needs:*` clauses rather than subsection numbers. The prerequisite
stages include §0.17 before §0.6;
§0.21 before §§0.15,0.19; §0.29 before §§0.24–0.26; and §1.3 before §1.2.
Build the site and cohomology inputs §§2.1–2.3,2.6,2.9,2.12,2.10–2.11 before
§1.15's torsor-class and Picard comparisons. In §4.11, the remaining modification API precedes
§4.12's Chow lemma; its strict-transform package uses
supported sections and the existing blow-up API. In Layer 5, build pushforward, flat
pullback and localization (§5.2), then projective bundles (§5.4), then the affine-bundle
isomorphism of §5.13, then Gysin maps and products (§§5.5–5.6). The blow-up decomposition
of §5.7 precedes GRR (§5.8).

## How to read the build

The layer numbers organize the subject; the prerequisite stages above and each `*Needs:*`
clause give the construction order. Layer 0 is scheme theory and commutative algebra on
Mathlib's carriers and supplies every later layer. Layer 1 builds algebraic spaces on the big
fppf site, then group spaces, torsors,
quotients and stacks; it needs Layer 0 for quasi-affine morphisms (§0.2a, used by §§1.1a and 1.9a),
for flat base change of direct-image algebras (§0.1, used by §1.1a) and for the henselian and excellent packages used in its examples. Layer 2 is the cohomology layer: its first half (§§2.1–2.17) is site-theoretic and needs
Layer 1 only through the torsor carrier, its second half (§§2.18–2.23) is coherent and needs Layer 0's
Cohen–Macaulay package (§§0.17–0.19). Layer 3 assembles the curve roadmaps and adds what they lack;
it needs Layer 2's Hilbert 90 and duality. Layer 4 needs Layer 0 (excellence, henselian pairs), Layer 1
(stacks, for the moduli of stable curves), Layer 2 (Ext groups and torsors of lifts) and Layer 3
(Picard schemes of curves). Layer 5 needs Layer 0's relative Proj, Layer 2's coherent duality,
Layer 3's degrees and Layer 4's blow-ups and deformation to the normal cone. Construction
prerequisites can have higher subsection numbers; comparison-only references are identified
as comparisons. In particular, construct groupoids before quotients, the Nisnevich site
before topology comparisons, and homotopy invariance before refined Gysin maps.

## Conventions

1. Rings are commutative with identity; the zero ring is allowed unless a target excludes it.
   Schemes, morphisms and opens are Mathlib's `Scheme`, `Scheme.Hom`, `Scheme.Opens` in a fixed
   universe `u`; "Noetherian", "separated", "proper" and "smooth" are hypotheses written on the
   target that needs them, never folded into a definition.
2. Big sites are Mathlib's `zariskiTopology ≤ etaleTopology ≤ fppfTopology ≤ fpqcTopology` on the
   category of schemes (slices `Over S` for a base); small sites are `X.Etale` with
   `Scheme.smallEtaleTopology`, and `X.ProEt` with `Scheme.ProEt.topology`. Cohomology is Mathlib's
   `Sheaf.H`; for `O_X`-modules it is Tau Ceti's `Scheme.Modules.Cohomology`. Every cohomological
   statement says which coefficient regime it is in (`𝔾_m` and smooth groups, `p`-torsion in
   characteristic `p`, quasi-coherent, arbitrary abelian sheaves) and never transports a result across
   regimes without a named comparison. Finite and adic coefficient extensions are downstream
   consumers; their comparisons retain finite Tor amplitude and coherent derived reductions.
3. Stacks are pseudofunctors with Mathlib's `IsStack`; representability of a morphism of presheaves
   means by schemes, of stacks by algebraic spaces; torsors are fppf torsors; group actions are on the
   left; group objects are `GrpObj` in the cartesian monoidal categories `Over S` (schemes) and
   `Over h_S` (algebraic spaces).
4. The genus of a proper curve is `dim H¹(X, O_X)`; the degree of a locally free sheaf of rank `r` is
   `χ(E) − r·χ(O_X)`. Thickenings are closed immersions surjective on points; modifications are
   proper birational, alterations proper dominant and generically finite. Chow groups are graded by
   dimension, measured by `Order.height x` for the closure of a scheme point `x`;
   `Order.coheight x` measures codimension. Intersection products on smooth varieties are graded
   by codimension.
5. Names live under `TauCetiRoadmap.SchemeAndStackFoundations`, in namespaces named after the
   strand (`Excellence`, `IdealPullback`, `Spaces`, `Groups`, `Torsor`,
   `Nisnevich`, `Coherent`, `Brauer`, `Curve`, `Picard`, `Formal`, `Deformation`, `IsAlteration`,
   `Chow`, among others); the names proposed for the library are the ones in the subsections
   below, under `AlgebraicGeometry` for direct extensions of Mathlib objects (relative Proj,
   thickenings, adic thickening systems, alterations) and under `TauCeti` for the ring-theoretic
   and curve strands. `Suggested.lean` contains the key definitions with real bodies and the
   headline theorems that are statable at the pins, and no `example`s; each
   subsection lists its declarations there on a *Lean:* line. This document names every API item
   and every test; every target or test named here and absent from `Suggested.lean` is specified
   in this README only and is equally required. Proposed names of such README-only items inside
   the strands of `Suggested.lean` are set in italics (for example *Torsor.hom_isIso*), so that
   they are not mistaken for declarations of that file. Where a carrier named here is pinned in
   Tau Ceti, its section records the name other roadmaps cite and the pinned declaration it denotes.
6. Every definition subsection lists its unit tests under **Checks**: a genuine construction that
   satisfies the definition, a degenerate or edge case, a false positive obtained by dropping one
   essential clause of the definition, and, where a carrier is shared with a library or another
   roadmap, a compatibility test against that carrier. A wrong definition fails at least one of them.

## Layer 0: schemes and morphisms

The scheme-theoretic base of the roadmap, following the Stacks Project's chapters on constructions,
morphisms and commutative algebra. Mathlib provides schemes, affine schemes, quasi-coherent modules,
gluing, fibre products and the named morphism classes with their base-change stability; Tau Ceti and
AlgebraicVectorBundles provide quasi-coherent algebras, the relative spectrum and graded algebras.
Tau Ceti also provides the relative Proj, pseudo-coherence, the unibranch predicates and the
strict henselization, catenary, Cohen–Macaulay, Japanese and Nagata rings, the first excellence
predicates, universal homeomorphisms, flat base change of annihilators, scheme Frobenius and normal
schemes; each subsection names what it uses. Layer 0 adds the sheaf comparison and direct-image
algebras, the comparisons of the relative Proj with base change and StableReduction's finitely
generated case, extension of coherent sheaves and Hartogs statements, the dimension theory and limit
theory of morphisms locally of finite type, the strict local rings of schemes and henselian pairs
over Tau Ceti's henselization, the unibranch criteria, the Nagata, J-2 and excellence theorems, the
perfection of schemes, étale topological invariance, and the ideal-sheaf comparison API that closed
immersions need.

**Conventions of this layer.** `S_aff` is Mathlib's small affine Zariski site `S.AffineZariskiSite`.
A quasi-coherent algebra is Tau Ceti's `TauCeti.AlgebraicGeometry.QuasicoherentAlgebra` (a commutative
monoid in `S.Modules` with quasi-coherent underlying module), a graded one is AlgebraicVectorBundles
L2A's `GradedQuasicoherentAlgebra`; gradings are indexed by `ℕ`, and the degree-zero part `A_0` is an
`O_S`-algebra through the unit `O_S → A_0`, which is an isomorphism only where a target says so. Henselian
pairs are Mathlib's `HenselianRing R I`, and the henselization `(R^h, I^h)` of a pair `(R, I)` is Tau
Ceti's `(TauCeti.Henselization.algebra I, TauCeti.Henselization.extended I)`; for a local ring
`(A, 𝔪)`, `A^h` is `TauCeti.Henselization.algebra 𝔪`. Regular rings are `IsRegularRing`; regular sequences are
`RingTheory.Sequence.IsRegular`. Perfection of an `𝔽_p`-algebra is Mathlib's colimit-along-Frobenius
`PerfectClosure`, never the inverse-limit `Perfection`. Weil restriction, miracle flatness and the
openness of the regular locus are ModularCurves' (0F, 4D) and are not used here; the strict
henselization of a local ring is Tau Ceti's `TauCeti.StrictHenselization.algebra` (§0.10); coherent
sheaves are Tau Ceti's `TauCeti.AlgebraicGeometry.FinitelyPresentedSheaf`
(`TauCeti/AlgebraicGeometry/FinitelyPresentedSheaf/Basic.lean:48`).

### 0.1 Quasi-coherent algebras as sheaves of algebras, and direct-image algebras

Construct, for a quasi-coherent `O_S`-algebra `A`, the coequifibered presheaf of rings on `S_aff`
that Mathlib's relative gluing consumes, `U ↦ A(U)` with the localisation maps
`CommMon.isLocalization_basicOpen`, and prove the comparison `sectionsPresheaf_iso`: the sheaf of
algebras it generates is `A` itself as a sheaf of `O_S`-algebras, naturally in `A` (Stacks, Situation
27.3.1 (01LM), Lemma 27.3.2 (01LN)). The direct image `f_* O_X` as an algebra is Tau Ceti's
`AlgebraicGeometry.Scheme.Hom.pushforwardStructureAlgebra f`
(`TauCeti/AlgebraicGeometry/Modules/Algebra/RegularFunctions.lean:53`), quasi-coherent for `f`
quasi-compact and quasi-separated by `AlgebraicGeometry.Scheme.Modules.isQuasicoherent_pushforward`
(`TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/QuasiSeparated.lean:107`; Stacks, Lemma
26.24.1 (01LC)), and for `f` affine it is the object of `TauCeti.AlgebraicGeometry.affineFunctions`
(`TauCeti/AlgebraicGeometry/RelativeSpec/AffineFunctions.lean:65`) by definition
(`TauCeti.AlgebraicGeometry.affineFunctions_obj_unop_obj`); citations of
*pushforwardAlgebra* and *pushforwardAlgebra_affine* to §0.1 resolve to these. Prove
`pushforwardAlgebra_baseChange`: for `f : X → S` quasi-compact and quasi-separated and a flat
`g : S' → S` with base change `f' : X' → S'`, the base change map `g^* f_* O_X → f'_* O_{X'}` is an
isomorphism of `O_{S'}`-algebras (Stacks, Lemma 30.5.2 (02KH), p. 2591, the case `i = 0`); over
affine opens of `S` and `S'` this is Tau Ceti's
`AlgebraicGeometry.Scheme.Hom.isBaseChange_pullbackSections_of_isQuasiSeparated` applied to `O_X`.
*Needs:* Tau Ceti `QuasicoherentAlgebra`, `CommMon.sectionsPresheaf`,
`Scheme.Hom.pushforwardStructureAlgebra`, `Scheme.Modules.isQuasicoherent_pushforward`,
`Scheme.Hom.isBaseChange_pullbackSections_of_isQuasiSeparated`; AlgebraicVectorBundles L1A;
Mathlib `QuasiCompact`, `QuasiSeparated`, `Flat`.

**Checks.**
- For `A = O_S` the presheaf is `U ↦ Γ(U, O_S)` and the
  comparison is the identity.
- `(𝟙 S)_* O_S = O_S` as algebras.
- For the open immersion `𝔸² ∖ {0} → 𝔸²` over a field,
  the direct image is `O_{𝔸²}` by Hartogs and hence is quasi-coherent.
- Over every field `k`, let
  `f : ⨿_{n≥0} Spec k → Spec k[t]` send `t` to `n`. Its direct image is quasi-coherent:
  the global module is `M = ∏_n k`, with `t` acting by `(n)_n`, and on each `D(g)` the
  canonical localization map `M_g → ∏_{g(n)≠0} k` is an isomorphism, compatible with
  restriction. Extend a tuple by zero to obtain surjectivity; a tuple supported on
  `g(n)=0` is killed by one multiplication by `g`, giving injectivity.
- Over every field `k`,
  put `A = k[t]` and take `f : ⨿_{n≥1} Spec(A/(t^n)) → Spec A`. Its global module is
  `M = ∏_{n≥1} A/(t^n)`, whereas `f⁻¹D(t)` is empty and the sections there are zero.
  In `M_t` the unit tuple survives: for every `r`, the coordinate `n=r+1` of
  `t^r · (1)_n` is nonzero. Thus `M_t ≠ 0` and `f_*O` is not quasi-coherent.
- For the finite family
  `1 ≤ n ≤ N`, `f_*O` is quasi-coherent and `t^N` kills the whole global product,
  whose localization at `t` is zero, agreeing with the sections on `D(t)`.
  This includes the empty family `N=0`.
- Base change needs `f` quasi-compact. Over a field `k`, take `f : ⨿_{n≥0} Spec k → Spec k`
  (separated, not quasi-compact) and the flat `g : Spec k(s) → Spec k`, with `k(s)` the rational
  function field. Then `g^* f_* O = (∏_n k) ⊗_k k(s)` and `f'_* O = ∏_n k(s)`. The tuple `(sⁿ)_n`
  is not in the image: an element `Σ_{i≤m} a_i ⊗ c_i` maps to a tuple whose coordinates lie in the
  `k`-span of `c_1, …, c_m`, and `1, s, s², …` span an infinite-dimensional `k`-subspace. For the
  finite family `⨿_{n≤N} Spec k`, both sides are `k(s)^{N+1}` and the map is the identity.

These localization comparisons use the affine quasi-coherence criterion
([Stacks, §26.7 (01I6)](https://stacks.math.columbia.edu/tag/01I6)); the qcqs
pushforward theorem is [Lemma 26.24.1 (01LC)](https://stacks.math.columbia.edu/tag/01LC).

### 0.2 Morphism properties of relative spectra and modules on them

For `p : Spec_S(A) → S` the relative spectrum of a quasi-coherent algebra, Tau Ceti proves that `p`
is affine (`CategoryTheory.CommMon.isAffineHom_relativeSpecToBase`,
`TauCeti/AlgebraicGeometry/RelativeSpec/Basic.lean:462`), with `p_* O = A`
(`relativeSpecPushforwardIso`, `RelativeSpec/Unit.lean:179`; Stacks, Lemma 27.4.6 (01LX)), and that
`p` is of finite type, of finite presentation, finite, étale, integral, a closed immersion,
respectively, iff `A` is so on every affine open (`relativeSpec_finiteType_iff`,
`relativeSpec_finitePresentation_iff`, `relativeSpec_finite_iff`, `relativeSpec_etale_iff`,
`relativeSpec_integral_iff`, `relativeSpec_isClosedImmersion_iff`,
`RelativeSpec/MorphismProperties.lean:69`, `:82`, `:94`, `:108`, `:120`, `:132`). Over an affine open
`U ⊆ S` the preimage
is `Spec A(U)`, so each equivalence is the affine-local description of the morphism property:
Stacks, Lemma 29.15.2 (01T2) for finite type and Lemma 29.22.2 (01TQ) for finite presentation, each
with Lemma 29.11.2 (01S7) (an affine morphism is quasi-compact and separated); Lemma 29.45.2 (02K8)
for integral; Lemma 29.45.3 (01WI) for finite; Lemma 29.2.1 (01QO) for closed immersions. Prove
`relativeSpec_modulesEquiv`: quasi-coherent `O_{Spec_S(A)}`-modules are equivalent to
quasi-coherent `O_S`-modules with an `A`-module structure, by `p_*`, with quasi-inverse
`G ↦ p^*G ⊗_{p^*A} O_{Spec_S A}` using the canonical algebra map `p^*A → O_{Spec_S A}` (Stacks,
Lemma 29.11.7 (01SB)). *Needs:* §0.1; Tau Ceti `CommMon.relativeSpec`, `relativeSpecPushforwardIso`;
AlgebraicVectorBundles L1B.

**Checks.**
- For `S = Spec k`, `A = k[t]`, `F = O`, ordinary
  `p^*p_*F` has module `A ⊗_k A`; multiplication has nonzero kernel element
  `t ⊗ 1 − 1 ⊗ t`. Extension over `p^*A` recovers `A`.
- For `A = O_S`, the inverse is the identity.
- The inverse sends the zero module to zero.

### 0.2a Quasi-affine morphisms

Mathlib has quasi-affine schemes, `AlgebraicGeometry.Scheme.IsQuasiAffine X` (quasi-compact with
`X.toSpecΓ` an immersion, then an open immersion; `Mathlib/AlgebraicGeometry/QuasiAffine.lean`,
Stacks, Definition 28.19.1 (01P6)), but no quasi-affine morphisms. Define
*AlgebraicGeometry.IsQuasiAffineHom* `f` for `f : X ⟶ S`: the preimage of every affine open of `S`
is a quasi-affine scheme (Stacks, Definition 29.13.1 (01SK)), shaped like Mathlib's `IsAffineHom`,
with a `HasAffineProperty` instance for the property `X.IsQuasiAffine` of the preimages, so that it
is local on the target.

For `f` quasi-compact and quasi-separated, define the canonical morphism
*Scheme.Hom.toRelativeSpec* `f : X ⟶ f.pushforwardStructureAlgebra.relativeSpec` over `S`, the
morphism corresponding to the identity of `f_* O_X` under Tau Ceti's universal property of relative
Spec, `CommMon.relativeSpecLift (𝟙 f.pushforwardStructureAlgebra)`
(`TauCeti/AlgebraicGeometry/RelativeSpec/UniversalProperty.lean:138`; the algebra is Tau Ceti's
`Scheme.Hom.pushforwardStructureAlgebra`, quasi-coherent by
`Scheme.Modules.isQuasicoherent_pushforward`, §0.1) (Stacks, Lemma 27.4.7 (01LY)). For `S` affine
it is Mathlib's `X.toSpecΓ` under the identification of the relative spectrum over `S` with
`Spec Γ(X, ⊤)`; for `f` affine it is the inverse of Tau Ceti's
`Scheme.Hom.relativeSpecFunctionsToScheme` (`TauCeti/AlgebraicGeometry/RelativeSpec/Counit.lean:78`).

Prove:

- *isQuasiAffineHom_iff*: the conditions of Stacks, Lemma 29.13.3 (01SM) are equivalent: `f` is
  quasi-affine; the preimages of the members of some affine open cover of `S` are quasi-affine; `f`
  is quasi-compact and quasi-separated and its canonical morphism to the relative spectrum is a
  quasi-compact open immersion; there is a quasi-coherent algebra `A` on `S` and a quasi-compact
  open immersion `X ⟶ A.relativeSpec` over `S`.
- The stability instances: a quasi-affine morphism is quasi-compact and separated (Lemma 29.13.2
  (01SL)); composites (Lemma 29.13.4 (01SN)) and base changes (Lemma 29.13.5 (01SO)) of quasi-affine
  morphisms are quasi-affine; quasi-compact immersions (Lemma 29.13.6 (02JR)) and affine morphisms
  are quasi-affine; a morphism from an affine scheme is quasi-affine iff it is quasi-compact (Lemma
  29.13.7 (01SP)); if `g ≫ h` is quasi-affine and `h` quasi-separated then `g` is quasi-affine
  (Lemma 29.13.8 (054G)); over an affine `S`, `f` is quasi-affine iff `X.IsQuasiAffine`.
- *IsQuasiAffineHom.of_locallyQuasiFinite*: a separated, quasi-compact morphism that is locally of
  finite type and `LocallyQuasiFinite` is quasi-affine (Stacks, Lemma 37.43.2 (02LR)). This is
  Mathlib's Zariski's Main Theorem: under these hypotheses `f.toNormalization` is an open immersion
  (the instance in `Mathlib/AlgebraicGeometry/ZariskisMainTheorem.lean`), quasi-compact (instance in
  `Mathlib/AlgebraicGeometry/Normalization.lean`), and `f.fromNormalization` is integral, hence
  affine.
- Descent of properties along fpqc morphisms, as instances of Mathlib's
  `MorphismProperty.DescendsAlong P (@Surjective ⊓ @Flat ⊓ @QuasiCompact)` for `P` among
  `@QuasiCompact` (Stacks, Lemma 35.23.1 (02KQ)), `@IsSeparated` (Lemma 35.23.6 (02KU), from
  Mathlib's descent of universally closed morphisms) and quasi-affineness (Lemma 35.23.22 (02L7): by
  flat base change of `f_* O_X`, §0.1's `pushforwardAlgebra_baseChange`, the canonical morphism to
  the relative spectrum base-changes to the canonical morphism, and quasi-compact open immersions
  descend). All three are local on the target, so Mathlib's instance deducing fppf descent from
  fpqc descent (`Mathlib/AlgebraicGeometry/Morphisms/FlatDescent.lean`) gives the fppf forms.

The effective descent of quasi-affine morphisms is §1.1a's.

*Needs:* §0.1, §0.2, §0.6 (for the Hartogs Check); Tau Ceti `CommMon.relativeSpecLift`,
`Scheme.Hom.pushforwardStructureAlgebra`, `Scheme.Modules.isQuasicoherent_pushforward`,
`Scheme.Hom.relativeSpecFunctionsToScheme`; Mathlib `Scheme.IsQuasiAffine`, `IsAffineHom`,
`HasAffineProperty`, `MorphismProperty.DescendsAlong`, `Scheme.Hom.toNormalization`,
`Scheme.Hom.fromNormalization`, `LocallyQuasiFinite`.

**Checks.**
- Over a field `k`, `𝔸²_k ∖ {0} → Spec k` is quasi-affine and not affine: its global functions are
  `k[x, y]` (Hartogs, §0.6), and its canonical morphism to the relative spectrum is the open
  immersion into `𝔸²_k`, not an isomorphism.
- `ℙ¹_k → Spec k` is quasi-compact and separated and not quasi-affine: its global functions are
  `k`, so its canonical morphism to the relative spectrum is `ℙ¹_k → Spec k`, which is not an
  immersion.
- The affine line with doubled origin over `𝔸¹_k` is quasi-compact, étale (so locally of finite
  type and `LocallyQuasiFinite`) and not quasi-affine, since it is not separated.
- `∐_{n ∈ ℕ} Spec k → Spec k` is separated, locally of finite type and `LocallyQuasiFinite` and not
  quasi-affine, since it is not quasi-compact. §1.1a handles such morphisms by gluing.

### 0.3 Proj, base change and the relative Proj

Base change of `Proj` and the construction of the relative Proj are Tau Ceti's.
`AlgebraicGeometry.Proj.isPullback_baseChange` (`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/BaseChange.lean:178`)
makes `Proj (𝒜 ⊗_R S)` the base change of `Proj 𝒜` along `Spec S → Spec R` for any `R → S`, with no
flatness or finite generation (Stacks, Lemma 27.11.6 (01N2)); `isPullback_map_of_isBaseChange` (`:251`)
is the form for a graded map exhibiting a base change. For `A` a commutative monoid in `ℕ`-graded
`X.Modules` with quasi-coherent pieces (AlgebraicVectorBundles L2A's `GradedQuasicoherentAlgebra`),
whose degree-zero part `A_0` is an `O_S`-algebra through the unit and need not be `O_S` (Stacks,
Situation 27.15.1 (01NN)), `CategoryTheory.CommMon.relativeProj` and `relativeProjToBase`
(`TauCeti/AlgebraicGeometry/RelativeProj/Basic.lean:221`, `:226`) are the scheme over `S` glued from
`Proj A(U)` over the affine opens `U` (Stacks, Lemmas 27.15.2–27.15.4 (01NO, 01NP, 01NQ)), with the
cartesian chart squares `isPullback_relativeProjCover` (`:266`), `isSeparated_relativeProjToBase`
(`RelativeProj/Proper.lean:81`), `quasiCompact_relativeProjToBase` (`:88`, when every `A(U)` is of
finite type over `A_0(U)`), `locallyOfFiniteType_relativeProjToBase` (`:103`, when every `A(U)` is of
finite type over `O_S(U)`) and `isProper_relativeProjToBase` (`:118`, when moreover every `A_0(U)` is
a finite `O_S(U)`-module), the twisting sheaves `relativeProjTwistingSheaf n`, `n ∈ ℤ`
(`RelativeProj/TwistingSheaf.lean:120`), restricting on the chart over `U` to the twisting sheaf of
`Proj A(U)` (`restrictRelativeProjTwistingSheafIso`, `:146`), and
`isInvertible_relativeProjTwistingSheaf` (`:268`): when every `A(U)` is generated by `A_1(U)` as an
`A_0(U)`-algebra (*generated in degree one*), `O(n)` is invertible (Stacks, Lemma 27.16.11 (01O4)).
Generation by `A_1` as an `O_S`-algebra is a stronger condition, forcing `O_S → A_0` to be surjective.

Prove *relativeProjTwistingSheaf_isQuasicoherent* (each `O(n)` is quasi-coherent; on a chart it is
Tau Ceti's `Proj.twistingSheaf`, which is), the graded map *relativeProj_gradedSections*
`A → ⊕_{n ≥ 0} (relativeProjToBase)_* O(n)` (Stacks, Lemma 27.15.5 (01NR)), and, when `A` is generated
in degree one, *relativeProjTwistingSheaf_pow*: multiplication gives `O(n) ≅ O(1)^{⊗n}` (Lemma 27.16.11
(01O4); for `Proj` of a graded ring this is Tau Ceti's `Proj.lineBundleClass_twistingSheaf_eq_zpow`,
`ProjectiveSpectrum/TwistingSheaf/TensorProduct.lean:257`). Prove the affine comparison
`relativeProj_affine_iso : relativeProj A ≅ Proj A(S)` over `S` for affine `S`, from the chart square
`isPullback_relativeProjCover` on the open `S` itself. Prove
`relativeProj_baseChange`: formation of `relativeProj` commutes with arbitrary base change
`g : S' → S`, with degree-zero part `g^* A_0`, compatibly with `O(n)` (Stacks, Lemma 27.16.10
(01O3)). Prove `relativeProj_veronese`: for `d ≥ 1` the Veronese subalgebra `A^{(d)} = ⊕_k A_{dk}`,
which has the same degree-zero part `A_0`, satisfies `relativeProj A^{(d)} ≅ relativeProj A` over
`S`, with `O(n)` corresponding to `O(dn)` (Stacks, Lemma 27.11.8 (0B5J), on affine charts). Prove
`relativeProj_closedImmersion`: if `A_1` is of finite type and `A` is generated in degree one, the
graded map `Sym_{O_S} A_1 → A` is surjective in every positive degree and induces a closed
immersion `relativeProj A → relativeProj (Sym_{O_S} A_1)` over `S` pulling `O(1)` back to `O(1)`
(Stacks, Lemmas 27.11.3 and 27.11.5 (01N0, 01N1), on affine charts), so `relativeProj A → S` is
projective. When the unit `O_S → A_0` is an isomorphism, as for symmetric algebras and §5.4's
projective bundles, these are the same constructions, not a second carrier. Prove the compatibility
`relativeProj_eq_stableReduction`: on a graded algebra that is finitely generated in the sense of
StableReduction Layer 2, whatever its degree-zero part, `relativeProj A` is StableReduction's
relative Proj, by an isomorphism over `S` compatible with `O(1)` and with base change; the finitely
generated construction is the special case, not a second carrier. *Needs:* Tau Ceti
`TauCeti/AlgebraicGeometry/RelativeProj/`, `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/`;
AlgebraicVectorBundles L2A; StableReduction Layer 2; Mathlib `Proj`, `Proj.toSpecZero`,
`GradedAlgebra`, `CommMon`, `GradedObject`, gluing.

**Checks.**
- For `A = O_S[T_0, …, T_n]` (the symmetric algebra of `O_S^{n+1}`),
  `relativeProj A` is `ℙ^n_S`, that is `Proj ℤ[T_0..T_n] ×_ℤ S`.
- For `A = O_S` concentrated in degree zero, `relativeProj A` is empty.
- For `A = O_S[T]` with `T` in degree two, `relativeProj A`
  is `S` but `O(1)` is not invertible; invertibility of `O(1)` needs generation in degree one.
- Over `S = Spec k`, let `A = k[x, y] × k[x, y]`, so
  `A_0 = k × k ≠ k`. Then `relativeProj A = ℙ¹_k ⊔ ℙ¹_k`, its structure morphism factors through
  `Spec (k × k)`, and `O(1)` is invertible, restricting to `O(1)` on each component: `A` is generated
  in degree one over `A_0`, although the `k`-subalgebra generated by `A_1` has degree-zero part `k`.
  `relativeProj_closedImmersion` embeds it in `ℙ³_k` as two disjoint lines, and every Veronese
  subalgebra of `A` again has degree-zero part `k × k`.
- The comparison iso is the identity on `ℙ^n_S`.

The comparisons above are specified in this README only. Citations of `Proj.isPullback_baseChange`
to §0.3 resolve to Tau Ceti's `AlgebraicGeometry.Proj.isPullback_baseChange`, and of `relativeProj A`
and *relativeProj.toBase* to `CategoryTheory.CommMon.relativeProj` and `relativeProjToBase`.

### 0.4 Direct images and extension of quasi-coherent and coherent modules

Kernels, cokernels, images, direct sums and colimits of quasi-coherent modules are quasi-coherent, and
for `f : X → Y` quasi-compact and quasi-separated `f_*` sends quasi-coherent modules to quasi-coherent
modules, by Tau Ceti's `isQuasicoherent_kernel`, `isQuasicoherent_cokernel`, `isQuasicoherent_image`,
`isQuasicoherent_sigma`, `TauCeti.AlgebraicGeometry.isQuasicoherent_of_isColimit` and
`isQuasicoherent_pushforward` (`TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Kernels.lean:60`,
`Cokernels.lean:84`, `Images.lean:37`, `Colimits.lean:128`, `Colimits.lean:102`,
`Pushforward/QuasiSeparated.lean:107`; Stacks, Section 26.24 (01LA), Lemma
26.24.1 (01LC)); citations of *qcoh_pushforward* to §0.4 resolve to these. Prove `qcoh_extension`: for `j : U → X` a quasi-compact open immersion into
a quasi-compact quasi-separated scheme, every quasi-coherent `O_U`-module `F` is `j^*G` for a
quasi-coherent `G` on `X` (Stacks, Lemma 28.23.1 (01PE), part (1)); for a quasi-coherent `G` on `X`,
every quasi-coherent submodule of `j^*G` is `j^*G'` for a quasi-coherent submodule `G' ⊆ G`
(Lemma 28.23.1 (01PE), part (2)); these two parts hold for every quasi-compact open immersion `j`,
with no hypothesis on `X`, and are Tau Ceti's
`AlgebraicGeometry.Scheme.Modules.exists_isQuasicoherent_restrict_iso` (with `G = j_*F`) and
`AlgebraicGeometry.Scheme.Modules.exists_mono_restrict_iso_of_isQuasicoherent` (with `G'` equal to
`G` over every open where the submodule is all of `j^*G`)
(`TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Extension/Basic.lean:61`, `:72`). A finite-type
quasi-coherent submodule of `j^*G` is `j^*G'`
for a finite-type quasi-coherent submodule `G' ⊆ G` (Lemma 28.23.2 (01PF)); a finite-type
quasi-coherent `F` extends to a finite-type quasi-coherent `G`, and a finitely presented `F` to a
finitely presented `G` (Lemma 28.23.5 (0G41)), and a map from a finitely presented `F` to `j^*H`,
for `H` quasi-coherent on `X`, extends to a map from a finitely presented extension of `F` to `H`
(Lemma 28.23.4 (01PI)). Prove `coherent_extension`: on a Noetherian scheme, where coherent means
quasi-coherent of finite type (Stacks, Lemma 30.9.1 (01XZ)), every coherent `O_U`-module on an open
`U` is the restriction of a coherent `O_X`-module (EGA I 9.4.7; Stacks, Lemma 28.23.5 (0G41), part
(1)), and for a coherent `G` on `X` a coherent subsheaf of `j^*G` is the restriction of a coherent
subsheaf of `G` (Stacks, Lemma 28.23.2 (01PF)). Prove
`locallyFree_coherent_extension`: a finite locally free sheaf on an open `U` of a Noetherian scheme
extends to a coherent sheaf on `X` (Stacks, Lemma 28.23.5 (0G41)); it need not extend to a locally
free one, which is the content of §0.6's reflexive hull. *Needs:* Mathlib `QuasiCompact`,
`QuasiSeparated`, `SheafOfModules.IsQuasicoherent`, `IsFinitePresentation`; Tau Ceti
`FinitelyPresentedSheaf`.

### 0.5 Pseudo-coherent modules

Pseudo-coherence is Tau Ceti's. For modules, `TauCeti.Huber.IsPseudoCoherentOver R M m`
(`TauCeti/Algebra/Module/PseudoCoherent/Basic.lean:89`) is `m`-pseudo-coherence, and `m = ⊤` is a
resolution `⋯ → R^{a_1} → R^{a_0} → M → 0` by finite free modules (Stacks, Definition 15.66.1 (064Q);
the chain-complex form is `exists_quasiIso_single₀`, `ChainComplex.lean:41`), with, in `Basic.lean`,
`finite` (`:127`), `zero_iff` (`:133`; `0`-pseudo-coherent is finite), `one_iff` (`:205`;
`1`-pseudo-coherent is finitely presented), `finitePresentation` (`:217`; Lemma 15.66.4 (064T)),
`of_isNoetherianRing` (`:391`; with `finite`, over a Noetherian ring pseudo-coherent is finite,
Lemma 15.66.17 (066E)), `baseChange` along flat maps (`BaseChange.lean:42`), the two-out-of-three
statements `extension`, `cokernel`, `kernel` (`TwoOutOfThree.lean:109`, `:125`, `:143`; Lemma 15.66.6
(064V)), faithfully flat descent `of_baseChange` and locality on `Spec R`, `of_localizationSpan`
(`Descent.lean:121`, `:164`). For module sheaves,
`AlgebraicGeometry.Scheme.Modules.IsPseudoCoherent F` (`TauCeti/AlgebraicGeometry/Modules/PseudoCoherent/Basic.lean:81`)
asks for finite free resolutions on an open neighbourhood of every point (Stacks, §36.10 (08E4)), with
`IsPseudoCoherent.isQuasicoherent` and `.isFinitePresentation` (`FinitePresentation.lean:81`, `:69`),
`isPseudoCoherent_tilde` (`Basic.lean:229`), `isPseudoCoherent_free` (`:201`), `.restrict` (`:171`),
`.of_iso` (`:167`) and `IsPseudoCoherent.of_isZero` (`:206`).

`Suggested.lean` states the affine criterion on Tau Ceti's predicates. Prove
`PseudoCoherence.isPseudoCoherentSheaf_iff_affineOpens`: `Scheme.Modules.IsPseudoCoherent F` is
equivalent to quasi-coherence of `F` **together with** `TauCeti.Huber.IsPseudoCoherentOver Γ(X, U) Γ(F, U) ⊤`
for every affine open `U`; a condition on sections alone is insufficient (Stacks, Lemmas
36.10.1 (08E5) and 36.10.2 (08E7)). `PseudoCoherence.IsPseudoCoherentModule A M` is
`TauCeti.Huber.IsPseudoCoherentOver A M ⊤` for a bundled `M : ModuleCat A`, by definition; it is the
name under which AdicEtaleGeometry consumes this predicate. Tau Ceti has the
quasi-coherence and the converse on `Spec` (`isPseudoCoherent_tilde`); the forward direction on
sections is the target. Prove *IsPseudoCoherent.pullback*: the pullback of a pseudo-coherent module
sheaf along a flat morphism is pseudo-coherent (pullback along a flat morphism is exact, so it
carries local finite free resolutions to local finite free resolutions). Hypotheses: `A` any
commutative ring; `X` any scheme. *Needs:* Tau Ceti `TauCeti/Algebra/Module/PseudoCoherent/`,
`TauCeti/AlgebraicGeometry/Modules/PseudoCoherent/`; Mathlib `SheafOfModules.free`,
`Scheme.Modules.restrictFunctor`, `ChainComplex`, `Scheme.Modules.pullback`.

**Checks.**
- For every scheme `X` and `n`, `O_X^n` is pseudo-coherent (the constant resolution).
- For `A = k[ε]/(ε²)` and `M = A/(ε) = k`, the periodic resolution
  `⋯ → A → A → A → k → 0` by multiplication by `ε` witnesses pseudo-coherence; the resolution never
  terminates, so `k` is pseudo-coherent of infinite projective dimension.
- For `A = k[x_1, x_2, …]` in countably many variables and
  `M = A/(x_1, x_2, …)`, `M` is finite but not finitely presented, hence not pseudo-coherent.
- Over `ℤ`, a module is pseudo-coherent iff it is finitely generated.

**Checks for the affine criterion.**
- Finite free modules have a resolution concentrated in degree zero.
- The zero module has the zero resolution.
- A module that is not finitely presented cannot
  have such a resolution; apply this to the infinitely generated-ideal quotient above.
- `O_X^n` has a finite free resolution concentrated in degree zero.
- The zero sheaf satisfies the local resolution condition.
- For a nonfield DVR `R`, fraction field `K`, and the
  generic open immersion `j`, the sheaf `j_!O` has zero global sections and restriction `O_{Spec K}`,
  and fails the predicate. These two restrictions determine
  the sheaf on the two-point space `Spec R`. Its affine section modules `0` and `K` are
  pseudo-coherent, so they do not detect this failure: the quasi-coherence clause does
  (`j_!O` is not quasi-coherent, its sections over `Spec R` being `0` and not generating its stalk `K`).

*Lean:* `PseudoCoherence.isPseudoCoherentSheaf_iff_affineOpens` (on Tau Ceti's
`Scheme.Modules.IsPseudoCoherent` and `TauCeti.Huber.IsPseudoCoherentOver _ _ ⊤`) and
`PseudoCoherence.IsPseudoCoherentModule` (Tau Ceti's module predicate on bundled modules).
*IsPseudoCoherent.pullback* is specified in this README only. Citations of *Module.IsPseudoCoherent*
and *isPseudoCoherentSheaf_quasicoherent* to §0.5 resolve to `TauCeti.Huber.IsPseudoCoherentOver R M ⊤`
and `Scheme.Modules.IsPseudoCoherent.isQuasicoherent`.

### 0.6 Reflexive sheaves, reflexive hulls and Hartogs

Define `Scheme.Modules.IsReflexive F` for a coherent `F` on a locally Noetherian `X`: the evaluation
map `ev_F : F → F^{∨∨}` of Tau Ceti's `SheafOfModules.dual` is an isomorphism (Stacks, Definition
31.13.1 (0AVU), stated there for integral `X`; here the same evaluation-map definition is made on
every locally Noetherian `X`). API: `isReflexive_iff_forall_affine` (affine-locally,
`Module.IsReflexive` of the sections; Lemma 31.13.2 (0AY0), stated there for integral `X`),
`isReflexive_iff_forall_stalk` (reflexivity of every stalk, equivalently of the stalks at closed
points; Lemma 31.13.5 (0AY3), stated there for integral `X`; both criteria hold on every locally
Noetherian `X`, because the stalk of `F^{∨∨}` at `x` is `(F_x)^{∨∨}` (Lemma 17.22.4 (01CP), applied
to `F` and to the coherent `F^∨`), double duals of finite modules over a Noetherian ring commute
with localisation (Lemma 10.10.2 (0583)), and every point specialises to a closed point (Lemma
28.5.9 (02IL)), none of which uses integrality),
`IsReflexive.locallyFree` (finite locally free sheaves are reflexive), `IsReflexive.dual` (the dual
of a coherent sheaf on an integral locally Noetherian scheme is reflexive; Lemma 31.13.8 (0AY4)
with target `O_X`, which is reflexive), `reflexiveHull F := F^{∨∨}` for `X` integral with
`reflexiveHull_isReflexive` (Lemma 31.13.8 (0AY4) again), `reflexiveHull.unit : F → reflexiveHull F`
(injective exactly when `F` is torsion free, Lemma 31.13.4 (0AY2); an isomorphism on the open where
`F` is locally free, by `IsReflexive.locallyFree` on that open) and `reflexiveHull.lift` (its
universal property among maps to reflexive sheaves: the hull is left adjoint to the inclusion of
coherent reflexive sheaves into coherent sheaves; Remark 31.13.9 (0EBH)). Hypotheses: `X` locally
Noetherian; `F` coherent; the dual and hull statements assume `X` integral, as Lemmas 0AY4 and 0AY2 and
Remark 0EBH do; only the extension, `(S_2)` and generic-fibre statements below assume `X` normal. Prove `reflexive_extension_normal`:
on a normal locally Noetherian scheme `X`, a reflexive sheaf on an open `U` whose complement has
codimension `≥ 2` extends uniquely to a reflexive sheaf `j_* F` on `X` (Stacks, Lemma 31.13.12 (0EBJ):
for integral `X` with depth `≥ 2` at every point of the complement, `j^*` and `j_*` are inverse
equivalences between coherent reflexive sheaves on `X` and on `U`; on a normal `X` codimension `≥ 2`
gives that depth, and `X` is the disjoint union of its integral components), and for coherent
torsion-free `F` on a normal integral locally Noetherian `X`, `F^{∨∨} = j_* (F|_U)` when `F|_U` is
finite locally free and every point of `X ∖ U` has codimension at least two (Lemma 31.13.12 (0EBJ)
applied to `F^{∨∨}`, and Lemma 31.13.14 (0AY7), which decides whether a map on generic fibres extends
to a map into `F^{∨∨}` by a condition at the codimension-one points), with the `S_2` description of
reflexive sheaves: on a normal integral locally Noetherian `X`, `F` is reflexive iff it is torsion
free and `(S_2)`, iff `F = j_* j^* F` for some open `j : U → X` with complement of codimension `≥ 2`
on which `F` is finite locally free (Lemma 31.13.13 (0AY6)); and a reflexive sheaf has depth `≥ 2`
at every point where `O_X` does, so it is `(S_2)` when `X` is (Lemma 31.13.11 (0EBI)). Prove `coherent_hartogs`: for a coherent `F` on a locally Noetherian `X` and a closed `Z`
such that `depth F_x ≥ 2` at every point of `Z`, restriction `F(X) → F(X ∖ Z)` is an isomorphism
(Stacks, Lemma 31.5.11 (0E9I)).

Without integrality: prove `IsReflexive.two_le_depth_stalk`: for a coherent reflexive `F` on a
locally Noetherian `X` and a point `x` with `depth O_{X,x} ≥ 2`, `depth F_x ≥ 2` (Lemma 31.13.11
(0EBI), part (1), stated there for integral `X`; `F_x` is `Hom(Hom(F_x, O_{X,x}), O_{X,x})`, so
§0.17 `depth_hom_ge` applies, and the argument uses no integrality). Prove
`reflexive_extension_of_depth`: for a locally Noetherian `X` and an open `j : U → X` with
`depth O_{X,x} ≥ 2` at every `x ∉ U`, `j^*` and `j_*` are inverse equivalences between coherent
reflexive `O_X`-modules and coherent reflexive `O_U`-modules (Lemma 31.13.12 (0EBJ), stated there
for integral `X`; reflexive is `Scheme.Modules.IsReflexive` above). The proof is affine-local.
For a coherent reflexive `F` on `X`, `F → j_* j^* F` is an isomorphism by
`IsReflexive.two_le_depth_stalk` and `coherent_hartogs` applied on every open of `X` (the sheaf
form of 0E9I). For a coherent reflexive `G` on `U`,
extend it to a coherent `F` on `X` (§0.4 `coherent_extension`). Then `F^{∨∨}` restricts to
`G^{∨∨} = G` and has depth `≥ 2` at every point of `X ∖ U` (§0.17 `depth_hom_ge`), so
`F^{∨∨} = j_* G` by `coherent_hartogs` on every open of `X`, and `j_* G` is coherent. Its evaluation map
`F^{∨∨} → F^{∨∨∨∨}` is an isomorphism over `U`. At a point of `X ∖ U` both sides have depth
`≥ 2`, so the target has no associated prime there, and §0.17's `LinearMap.bijective_of_depth`
makes the map an isomorphism. On a normal `X` the codimension-two hypothesis of
`reflexive_extension_normal` gives this depth hypothesis. *Needs:* §0.4, §0.17 (depth,
`depth_hom_ge`, `LinearMap.bijective_of_depth`); Tau Ceti `SheafOfModules.dual`; Mathlib
`Module.IsReflexive`, `Module.Dual.eval`, `Scheme.Modules.restrictFunctor`,
`Scheme.Modules.pushforward`.

**Checks.**
- On `Spec k[t]`, `F = k[t] ⊕ k[t]/(t)`
  has double dual `k[t]`, whereas extension from its free locus `D(t)` gives
  `k[t,t⁻¹]`. This `F` has torsion and the omitted origin has codimension one.
- For every locally Noetherian `X`, `O_X` is reflexive.
- On `X = Spec ℤ`, the tilde of `ℤ/2` has zero double dual, so it is not reflexive
  and its hull is `0`.
- On `X = Spec k[x, y]`, the ideal sheaf `I` of the origin is torsion-free with
  `I^{∨∨} = O_X ≠ I`; a torsion-free sheaf need not be reflexive.
- On the cusp `X = Spec A`, `A = k[t², t³]`, which is integral and not normal, the maximal ideal
  `m = (t², t³) = t²k[t]` has dual `(A : m) = k[t]` and double dual `(A : k[t]) = t²k[t] = m`. So
  the dual `k[t]` is reflexive, as the integral case of the dual statement says, and the reflexive
  hull of `m` is `m` itself with the evaluation map an isomorphism, although `m` is not locally free
  at the origin (`dim_k m/m² = 2` for a module of rank one). Hull statements restricted to normal `X`
  would not cover this example; on the normal `Spec k[t]` every torsion-free coherent sheaf is
  locally free.
- `Γ(𝔸² ∖ {0}, O) = k[x, y]` by `coherent_hartogs`; on `𝔸¹`, removing the
  origin gives `k[x, x^{-1}]`, so the depth hypothesis is essential.
- Over a field `k`, `X = Spec k[x, y, z, w]/(xw)` is reducible
  and Cohen–Macaulay of dimension three, so `depth O_{X,0} = 3`; for `U = X ∖ {0}`,
  `reflexive_extension_of_depth` gives `j_* O_U = O_X`. Lemma 31.13.12 (0EBJ) does not apply, as `X`
  is not integral. This exercises only the direction `F → j_* j^* F` for `F = O_X`, which is
  `coherent_hartogs`; the `j_*` direction for a reflexive sheaf on `U` that does not extend as a
  locally free sheaf is not exercised by a check here.
- For `X` the union of the planes `V(x, y)` and `V(z, w)` in
  `𝔸⁴_k`, meeting at the origin, `depth O_{X,0} = 1`, and for `U = X ∖ {0}` the sheaf `j_* O_U` is
  the direct image of the structure sheaf of the disjoint union of the two planes, not `O_X`; the
  depth hypothesis of `reflexive_extension_of_depth` is needed.

### 0.7 Local dimension and dimension theory of schemes of finite type over a field

Local dimension and the dimension theory of schemes locally of finite type over a field are Tau
Ceti's: `TauCeti.topologicalKrullDimAt X x` (`TauCeti/Topology/KrullDimension/Local.lean:46`, the
infimum of `topologicalKrullDim U` over open neighbourhoods, valued in `WithBot ℕ∞`; Stacks,
Definition 5.10.1 (0055)) with `topologicalKrullDimAt_le_of_isOpen` (`:56`),
`topologicalKrullDimAt_le` (`:61`), `topologicalKrullDimAt_nonneg` (`:68`),
`iSup_topologicalKrullDimAt` (`:75`), `Topology.IsOpenEmbedding.topologicalKrullDimAt_eq` (`:96`),
`topologicalKrullDimAt_of_isHomeomorph` (`:119`) and
`topologicalKrullDimAt_eq_zero_of_isOpen_singleton` (`:125`); for `X` locally of finite type over
`k` (`[X.Over (Spec k)]` with `LocallyOfFiniteType (X ↘ Spec k)`),
`TauCeti.AlgebraicGeometry.topologicalKrullDimAt_eq_ringKrullDim_stalk_add_toNat_trdeg_residueField`
(`TauCeti/AlgebraicGeometry/Scheme/LocalDimension.lean:105`, `dim_x X = dim O_{X,x} + trdeg_k κ(x)`),
`topologicalKrullDim_closure_singleton_eq_toNat_trdeg_residueField` (`:76`,
`dim {x}⁻ = trdeg_k κ(x)`), `topologicalKrullDimAt_eq_iSup_topologicalKrullDim_irreducibleComponents`
(`:133`, `dim_x X` is the supremum of the dimensions of the irreducible components through `x`),
`topologicalKrullDimAt_eq_iSup_toNat_trdeg_residueField` (`:168`, the maximum of `trdeg_k κ(ξ)` over
generic points of components through `x`) and `topologicalKrullDim_pullback_Spec_map_of_field`
(`TauCeti/AlgebraicGeometry/Scheme/KrullDimension.lean:181`, `dim X = dim X_{k'}`) (Stacks, Lemmas
10.116.1 (00P0), 10.116.2 (06RP), 10.116.3 (00P1), 10.116.5 (00P3), 10.116.6 (00P4)). Define
`fiberDimAt` for a morphism `f : X → Y`: at `x`, the local dimension `dim_x X_{f(x)}` of the fibre,
computed on Mathlib's scheme-theoretic fibre `Scheme.Hom.fiber f (f x)` at its point
`Scheme.Hom.asFiber f x` over `x`. Citations of *topologicalKrullDimAt_eq_stalk*,
*topologicalKrullDimAt_of_isOpenEmbedding* and *dimension_theory_finiteType* to §0.7 resolve to the
declarations above.
Prove
`geometric_irreducible_components`: for a scheme `X` of finite type over `k` and a field extension
`k'/k`, the irreducible components of `X_{k'}` map onto those of `X` (Stacks, Lemma 33.8.11 (04KX)),
bijectively when `k` is separably closed (Lemma 33.8.8 (038H)); the number of irreducible components
of `X_{k'}` equals that of `X` for every separable extension `k'/k` exactly when every irreducible
component of `X` is geometrically irreducible (over a separable closure the fibres of the component
map are the Galois orbits, Lemma 33.8.14 (04KY), and some finite separable extension makes every
component geometrically irreducible, Lemma 33.8.16 (054R)); and `X` is geometrically irreducible iff
`X_{k^s}` is irreducible for a separable closure `k^s` (Lemma 33.8.9 (038I); over a separably closed
field an irreducible scheme is geometrically irreducible, Lemma 33.8.3 (020J), and for irreducible
`X` the test can be made on the residue field of the generic point, Lemma 33.8.6 (054Q)). Prove
`fibre_dimension_semicontinuity`: for `f : X → Y` locally of finite type, `x ↦ dim_x X_{f(x)}` is
upper semicontinuous, that is the loci `{ x : dim_x X_{f(x)} ≤ n }` are open (Stacks, Lemma 29.29.4
(02FZ)), and its value at `x` is that of the base change `X ×_Y Y' → Y'` along any `Y' → Y` at any
point over `x` (Lemma 29.29.3 (02FY)); for `f` locally of finite presentation these opens are
retrocompact (Lemma 29.29.6 (02G0)), and for `f` of finite type with `Y` quasi-compact the
fibre dimensions are bounded (Lemma 29.29.5
(0A3V)). Prove `fibre_dimension_formula`: for a dominant morphism `f : X → Y` of integral
schemes of finite type over `k`, `dim_x X_{f(x)} ≥ dim X − dim Y` for every `x`, with equality on a
dense open (Stacks, Lemma 33.20.4 (0B2L)). *Needs:* Mathlib `topologicalKrullDim`,
`topologicalKrullDim_subspace_le`, `ringKrullDim`, `Algebra.trdeg`, `LocallyOfFiniteType`,
`Scheme.Hom.fiber`.

**Checks.**
- For `X = Spec(k[s, t] × k[u])` over a field, the local
  dimension is `2` at points of the plane and `1` at points of the line, while `dim X = 2`.
- If `{x}` is open then `dim_x X = 0`.
- For `𝔸²_k → 𝔸¹_k`, every fibre has dimension `1` at every
  point.
- The empty space has local dimension `⊥` nowhere, and `dim ∅ = ⊥`.

### 0.7a Linear Noether normalization for a prescribed affine presentation

For a field `k` and a nonzero commutative `k`-algebra `A` generated by a finite tuple
`x₁, …, x_n`, Mathlib's `exists_integral_inj_algHom_of_fg` and `exists_finite_inj_algHom_of_fg`
(`Mathlib/RingTheory/NoetherNormalization.lean`) give an injective finite map
`k[T₁, …, T_s] → A` over every field, with no domain or reducedness hypothesis (Stacks,
Lemma 10.115.4 (00OY), where `s = dim A`). Their parameters come from Nagata's substitution
`x_i ↦ x_i + x_n^e` and are in general not linear in the `x_j`; applied to the homogeneous
coordinate ring of a projective scheme they give no graded normalization, and the general linear
projection of §4.18 (`generic_projection`) needs parameters that are linear forms in the given
coordinates. This subsection supplies the linear form of the theorem. Use native `Algebra.adjoin`,
`AlgebraicIndependent` (injectivity of `MvPolynomial.aeval` on the family), `AlgHom.Finite` and
`Matrix`; the tuple-generating hypothesis is `Algebra.adjoin k (Set.range x) = ⊤`.

Prove `exists_linear_normalization`: for `k` infinite and `A ≠ 0` generated by `x : Fin n → A`,
there are `d ≤ n` and a `d × n` matrix `C` over `k` such that the elements `y_i = Σ_j C_ij x_j`
are algebraically independent over `k`, the evaluation map `k[T₁, …, T_d] → A`, `T_i ↦ y_i`, is
module-finite, and `ringKrullDim A = d` (Milne AG 2024, Theorem 2.45 and Lemma 2.46, pp. 52–53,
which use only that `k` is infinite and assume neither reducedness nor algebraic closure;
Remark 2.47, p. 53, for the coefficient matrix; Milne CA 2020, Remark 8.4, p. 35). The dimension
clause is `TauCeti.ringKrullDim_eq_of_injective_of_isIntegral_mvPolynomial`
(`TauCeti/RingTheory/KrullDimension/FiniteType.lean`) applied to the injective integral map, not
a new dimension theorem. The rows of `C` are linearly independent, since a linear relation among
the `y_i` is a nonzero linear polynomial vanishing at `y`. Reducible and nonreduced algebras are
retained. For `n = 0` the generating hypothesis forces `A = k` and `d = 0`; for a
finite-dimensional `k`-algebra, reduced or not, `d = 0` as well.

The elimination step (Milne AG 2024, Lemma 2.43, p. 52). Let `f ∈ k[X₁, …, X_r, T]` be a nonzero
polynomial vanishing at `(x₁, …, x_r, x_(r+1))`; it is nonconstant because `A ≠ 0`. Its top
homogeneous part `f_D`, of degree `D > 0`, is nonzero, so the dehomogenization
`P(a₁, …, a_r) = f_D(a₁, …, a_r, 1)` is a nonzero polynomial in `r` variables and, `k` being
infinite, takes a nonzero value at some `a ∈ k^r` (Mathlib `MvPolynomial.funext`,
`Mathlib/Algebra/MvPolynomial/Funext.lean`, over an infinite domain). The `k`-algebra automorphism
`X_i ↦ X_i + a_i T`, `T ↦ T` of the polynomial ring sends `f` to a polynomial of `T`-degree `D`
with leading coefficient `P(a) ∈ k^×`; dividing by `P(a)` gives a monic relation for `x_(r+1)`
over `k[z₁, …, z_r]` with `z_i = x_i − a_i x_(r+1)`, so `k[x₁, …, x_(r+1)]` is module-finite over
`k[z₁, …, z_r]`. Every `a` with `P(a) ≠ 0` works; these form a nonempty principal open of `𝔸^r_k`.
Iterate inside the subalgebra generated by the current tuple and compose the substitutions to
obtain `C`: module-finiteness composes (`Module.Finite.trans`) and a composite of linear
substitutions is linear. No reduced quotient and no change of the given presentation enters. What
the leading coefficient controls is the `T`-degree of the substituted polynomial, not its total
degree.

Geometric form. For the closed immersion `Spec A ↪ 𝔸ⁿ_k` given by the tuple, the morphism
`Spec A → 𝔸ᵈ_k` induced by the `y_i` is the restriction of the linear projection
`𝔸ⁿ_k → 𝔸ᵈ_k` with matrix `C`. It is finite (`AlgebraicGeometry.IsFinite.SpecMap_iff`,
`Mathlib/AlgebraicGeometry/Morphisms/Finite.lean`, from the finite algebra map) and surjective by
lying over for the injective integral map `k[T₁, …, T_d] → A` (Stacks, Lemma 10.36.17 (00GQ);
Mathlib `Ideal.exists_ideal_over_prime_of_isIntegral`, `Mathlib/RingTheory/Ideal/GoingUp.lean`),
and its fibres are finite because a finite ring map has finite fibres (Stacks, Lemma 10.36.21
(05DR)); this is the finite surjective map to affine space of Milne AG 2024, Theorem 2.44, p. 52.
For a field extension `k'/k` the same matrix `C` normalizes `A ⊗_k k'` with the tuple `x_j ⊗ 1`:
finiteness is preserved by base change (Mathlib `Module.Finite.base_change`), and the `y_i ⊗ 1`
are algebraically independent over `k'` because `k'[T₁, …, T_d] → A ⊗_k k'` is the base change
of an injective map along the flat extension `k'/k`. Finiteness of the fibres is a consequence of
module-finiteness, not the definition of a finite morphism. Over a finite field the general-field
normalization above remains available, and the Checks show that the linear one can fail.
*Needs:* §0.7 (for `dim Spec A = ringKrullDim A`); Mathlib `exists_finite_inj_algHom_of_fg`,
`exists_integral_inj_algHom_of_fg`, `Algebra.adjoin_range_eq_range_aeval`, `AlgebraicIndependent`,
`MvPolynomial.aeval`, `MvPolynomial.funext`, `AlgHom.Finite`, `Module.Finite.trans`,
`Module.Finite.base_change`, `RingHom.IsIntegral.to_finite`,
`Ideal.exists_ideal_over_prime_of_isIntegral`, `AlgebraicGeometry.IsFinite.SpecMap_iff`, `Matrix`;
Tau Ceti `TauCeti.ringKrullDim_eq_of_injective_of_isIntegral_mvPolynomial`.

**Checks.**
- For `A = k[X₁, …, X_n]` with its coordinate tuple, `d = n` and `C` is the identity matrix; the
  projection is the identity of `𝔸ⁿ_k`. A matrix with a zero row gives `y_i = 0`, which is not
  algebraically independent, so the independence clause excludes it.
- For `A = k[X, E]/(E²)` with the tuple `(X, E)`, `d = 1`, `C = (1 0)` and `y = X`; `A` is free of
  rank `2` over `k[X]` with basis `1, E`, and `dim A = 1`. Reducedness is not needed. The matrix
  `(0 1)` fails: `E` is nilpotent, so `T ↦ E` is not injective.
- Over `k = 𝔽₂` let `A = k[X, Y]/(XY(X + Y))` with residue classes `x, y`. The nonzero linear
  forms in `x, y` are `x`, `y` and `x + y`, and each divides `XY(X + Y)`, so `A/(x) = k[Y]`,
  `A/(y) = k[X]` and `A/(x + y) ≅ k[X]` are polynomial rings in one variable; `A` is therefore not
  module-finite over `k[ℓ]` for any of them, as `A/(ℓ)` would then be finite-dimensional over `k`.
  The zero form fails too, since `A` surjects onto `k[X]`. Here `dim A = 1`. The infinite-field
  hypothesis cannot be dropped while the parameters stay linear in the given tuple.
- For the same `A` over `𝔽₂`, the non-linear element `z = x² + xy + y²` gives an injective
  module-finite map `k[T] → A`, `T ↦ z`: `x³ − zx = −xy(x + y) = 0` and `y³ − zy = −xy(x + y) = 0`,
  so `x` and `y` satisfy monic cubics over `k[z]` and the nine monomials `x^i y^j` with
  `0 ≤ i, j ≤ 2` span `A` over `k[z]`; the quotient `y ↦ 0` maps `A` onto `k[X]` and sends `z` to
  `X²`, so `k[T] → A` is injective. This is the general-field normalization, with a parameter that
  is not linear in `x, y`.
- The zero algebra is excluded: `k → 0` is not injective, so no polynomial ring embeds in `0`, and
  `ringKrullDim 0 = ⊥`. Keep the nonzero-algebra hypothesis explicit.
- For `A = k` with the tuple `(0)`, so `n = 1`, the only possibility is `d = 0`: a one-row matrix
  `(c)` gives `y = 0`, which is not algebraically independent; this agrees with `dim k = 0`.

*Lean:* `LinearNormalization.exists_linear_normalization` in `Suggested.lean` states the theorem on
native polynomial, algebraic-independence, matrix and finite-map carriers; the Checks are
specified here only.

### 0.8 Flatness over Dedekind bases, spreading out, étale coordinates and quasi-sections

Prove `flat_over_dedekind`: a morphism `X → S` to a Dedekind scheme with `X` reduced and every
irreducible component of `X` dominating `S` is flat. Here a Dedekind scheme is integral, locally Noetherian, normal and of dimension at most
one; equivalently its nonempty affine opens are spectra of Dedekind domains. The stalk modules
are torsion-free over the base stalks, hence flat
([Stacks, Lemma 15.22.11](https://stacks.math.columbia.edu/tag/0AUW)). Pure relative dimension is a
separate hypothesis in §5.2, including for finite-type morphisms. Prove
`generic_fibre_spreading`: for `f : X → S` of finite presentation with `S` integral and the generic
fibre `X_η` geometrically reduced (geometrically irreducible, integral, connected, normal; smooth),
the same holds for the fibres over a dense open of `S`; and `fibre_locus_constructible`: the locus
of `s` where `X_s` has a given one of these properties is locally constructible. The locators, property by property
(dense open, then locus): geometrically reduced, Stacks, Lemmas 37.26.4 (0578) and 37.26.5 (0579);
geometrically irreducible, Lemmas 37.27.5 (0559) and 37.27.7 (055B) with `n = 1`; geometrically
connected, Lemmas 37.28.4 (055G) and 37.28.6 (055I) with `n = 1`; geometrically integral, EGA IV₃,
Theorem 9.7.7 (iv), p. 79; geometrically normal and smooth, EGA IV₃, Proposition 9.9.4 (iii) and (i),
p. 93, and Corollary 9.9.5, p. 94 (a fibre is smooth iff it is geometrically regular at every point).
In the last three cases the dense open follows from the locus statement: on a nonempty affine open
`U ⊆ S` the locus is constructible (Stacks, Properties, Lemma 28.2.1 (054C)) and contains the
generic point `η` of the irreducible space `U`, so it contains a dense open of `U` (Topology, Lemma
5.15.15 (005K), which needs a finite union of locally closed subsets, as a constructible subset of
`U` is), and a nonempty open of the irreducible `S` is dense in `S`. Prove `flat_proper_fibre_loci`: for `f` proper and flat of finite presentation, the
loci where the fibre is geometrically reduced, respectively geometrically integral, are open (EGA
IV₃, Theorem 12.2.4 (v) and (viii), p. 183). Prove `fibre_power_irreducible`: for `f : X → S` flat of
finite presentation with geometrically irreducible fibres, every fibre power `X ×_S ⋯ ×_S X` has
geometrically irreducible fibres over `S` (its fibre over `s` is a fibre power of `X_s` over `κ(s)`,
and the projection from a product with a geometrically irreducible factor is a bijection on
irreducible components, Stacks, Lemma 33.8.4 (038F)) and is irreducible when `S` is (the fibre power is flat of
finite presentation over `S`, hence open by Lemma 29.26.10 (01UA), and a space with an open map onto
an irreducible space with irreducible fibres is irreducible, Topology, Lemma 5.8.14 (004Z)). Étale
coordinates, `etale_coordinates`: a morphism `f : X → S` smooth at `x` of relative dimension `d`
admits, on an open neighbourhood `U` of `x`, an étale morphism `U → 𝔸^d_S` over `S` (Stacks, Lemma
29.37.21 (054L)). This is Tau Ceti's
`AlgebraicGeometry.SmoothOfRelativeDimension.exists_etale_affineSpace`
(`TauCeti/AlgebraicGeometry/Morphisms/Smooth/EtaleCoordinates.lean:86`: for `f` smooth of relative
dimension `d`, every point has an affine open neighbourhood with an étale map to `𝔸^d_S` over `S`),
applied to the restriction of `f` to an open neighbourhood of `x` on which it is smooth of relative
dimension `d`; `AlgebraicGeometry.Smooth.exists_etale_affineSpace` (`:98`) is the same for smooth
`f`, with `d` depending on the point. Citations of `etale_coordinates` to §0.8 resolve to these.
Prove `rational_point_component`: a connected scheme smooth over a field with a
rational point is geometrically integral: it is geometrically connected because it is connected
with a rational point (Stacks, Lemma 33.7.14 (04KV)), geometrically normal and geometrically reduced
because it is smooth (Lemma 33.25.4 (056T)), so every `X_{k'}` is connected, normal and locally
Noetherian, hence integral (Properties, Lemma 28.7.7 (033N)). Prove `quasi_sections`: for
`f : X → S` smooth and surjective there is an étale surjective `S' → S` with a section of `X_{S'}`,
and for `f` smooth at `x`, with `x` closed in its fibre and
`κ(x)/κ(f(x))` separable, there is an étale map `S' → S` and a point `s'`
over `f(x)`, with `κ(s') ≅ κ(x)` over `κ(f(x))`, and a section whose value
at `s'` maps to `x` (Stacks, Lemmas 37.38.5 (057G), 37.38.6 (055U)). *Needs:* §0.7; Tau Ceti
`Smooth.exists_etale_affineSpace`; Mathlib `Flat`, `Smooth`, `SmoothOfRelativeDimension`, `Etale`,
`AffineSpace`, `IsProper`, `GeometricallyIntegral`.

**Checks.**
- Over `S = Spec k[t]`, the morphism
  `S ⊔ A¹_S → S` is flat and finite type, its source is reduced, and both components dominate `S`.
  Every fibre is `Spec κ(s) ⊔ A¹_{κ(s)}`; no single `d` satisfies the native
  `PureRelativeDimension d f`. This is the negative control for a purity conclusion.
- The generic point of `𝔸¹_k → Spec k` has residue
  field `k(t)` and is not closed in its fibre. An étale field neighbourhood of `k`
  cannot carry a section through it.
- A rational point of `𝔸¹_k` lies on a constant section.
- A closed point with finite separable residue field `L`
  lies on a section after the étale extension `Spec L → Spec k`.

*Lean:* `flat_over_dedekind` (the Dedekind hypothesis is that every nonempty affine open is the
spectrum of a Dedekind domain). The
other theorems of this subsection are specified in this README only.

### 0.9 Limits of schemes, Noetherian approximation and spreading out

Prove `affine_transition_limits`: a cofiltered diagram of schemes with affine transition maps has a
limit, computed affine-locally on any member, with `|lim X_i| = lim |X_i|` and the limit of
quasi-compact separated schemes quasi-compact and separated (Stacks, Lemmas 32.2.1 (01YW), 32.2.2
(01YX), 32.2.3 (01YZ); the underlying space of the limit is the limit of the underlying spaces by
Lemma 32.4.2 (0CUF), and since each projection to a member is affine, Lemma 32.2.2 (01YX), the limit
of quasi-compact separated schemes is quasi-compact and separated by Morphisms, Lemma 29.11.2
(01S7)). Prove `noetherian_approximation`: every quasi-compact quasi-separated scheme
is a cofiltered limit, with affine transition maps, of schemes of finite presentation over `ℤ`
(Stacks, Lemmas 32.5.1 (01Z7), 32.5.2 (01Z9), 32.5.3 (07RN), Proposition 32.5.4 (01ZA)). Prove
`finite_presentation_limits`: for `S = lim S_i` as above with every `S_i` quasi-compact and
quasi-separated, every scheme of finite presentation over `S` descends to some `S_i`, and morphisms
between descended schemes descend after enlarging `i` (Stacks, Lemma 32.10.1 (01ZM)), and the
properties flat, smooth, étale, proper, finite, closed immersion, open immersion, isomorphism of a
morphism over `S` are inherited from a finite stage (Lemmas 32.8.7 (04AI), 32.8.9 (0C0C), 32.8.10
(07RP), 32.13.1 (081F), 32.8.3 (01ZO), 32.8.5 (01ZP), 32.8.12 (0EUU), 32.8.11 (081E), respectively).
Prove `spreading_out_models`: for `S` integral with generic point `η` and `X_η` of finite
presentation over `κ(η)` with one of those properties, there is a dense open `U ⊆ S` and a model
`X_U → U` of finite presentation with the same property: for an affine open `Spec A ⊆ S`, `Spec κ(η)`
is the limit of the principal opens `D(f)`, `0 ≠ f ∈ A`, with affine transition maps (Lemma 32.2.1
(01YW), since the colimit of the `A_f` is the fraction field of `A`), so `finite_presentation_limits`
applied to this system gives the model and its property over some `D(f)`. Prove `integral_point_descent`: for `X → S`
separated of finite type with `S` Noetherian, normal and integral, an `S'`-point of `X` for `S'`
the integral closure of `S` in a finite extension of its function field `K` that is defined over
`K` is an `S`-point. Route: the closure `Z` of the `K`-point in `X` is the image of `S'`, which is
integral over `S`, so `Z → S` is proper (Stacks, Lemma 29.42.9 (03GN); Mathlib
`UniversallyClosed.of_comp_surjective`, applied to the surjection `S' → Z` and the integral
`S' → S`) and quasi-finite (residue fields of points of `Z`, like those of `S'`, are algebraic over
those of `S`), hence finite (EGA IV₃, Theorem 8.11.1, p. 41; Mathlib
`IsFinite.of_isProper_of_locallyQuasiFinite`) and birational, hence an isomorphism as `S` is normal.
Klevdal–Patrikis 2024, footnote 8 to Lemma 3.9, p. 21, treats the case `S = Spec O_E[1/N]` for a
number field `E` and a Galois extension of `E`. Prove
`projectiveLine_to_affine_constant`: every `S`-morphism from `ℙ^1_S` to an affine `S`-scheme factors
through `S` (Stacks, Lemma 30.8.1 (01XT), case `q = 0, d = 0`: `Γ(ℙ^1_S, O) = Γ(S, O)`). *Needs:*
§0.4; Mathlib `Limits`, `LocallyOfFinitePresentation`, `Scheme.Hom.normalization`,
`UniversallyClosed.of_comp_surjective`, `IsFinite.of_isProper_of_locallyQuasiFinite`.

### 0.9a Good reduction at almost all primes

This subsection turns §0.8's fibre loci and §0.9's limit descent into the statements used over
number fields: a variety over the fraction field of an arithmetic ring has a model over a principal
localization, the model's fibres keep the variety's properties at all but finitely many primes, and
the same holds for morphisms, finitely many subschemes and finitely many open conditions. It ends
with complete intersections in projective space, hypersurfaces among them, where an explicit
certificate built from the maximal minors of the Jacobian names the bad primes. It owns no new carrier:
models are schemes over `Spec R_f`, fibres are Mathlib's `Scheme.Hom.fiber`, and the reduction
properties are Mathlib's morphism properties of `Scheme.Hom.fiberToSpecResidueField`.

**Conventions of this subsection.** `R` is a Noetherian domain with fraction field `K`
(`IsFractionRing R K`); the cases of interest are a Dedekind domain (the ring of integers
`NumberField.RingOfIntegers K` of a number field, or its localization `O_{K,S}`) and a domain of
finite type over `ℤ`. For `0 ≠ f ∈ R`, `R_f` is `Localization.Away f`, and `Spec R_f` is the open
`D(f)` of `Spec R`. A *model* of a `K`-scheme `X` of finite type over `R_f` is a scheme
`q : 𝒳 → Spec R_f` of finite presentation with an isomorphism `𝒳 ×_{R_f} K ≅ X` over `K`. For a
point `s` of the base, the *reduction* of the model at `s` is the fibre `𝒳_s = q.fiber s` over
`κ(s)`, through `q.fiberToSpecResidueField s`; the model has *good reduction at `s` for a property
`P`* when `P (q.fiberToSpecResidueField s)`, and `s` is then a *good point*; the others are *bad*.
At a maximal ideal `𝔭` of `O_K` above `p` this is reduction modulo `𝔭`. These words are relative
to a chosen model. Absolute good reduction of a curve over the fraction field of a discrete
valuation ring is the existence of a smooth proper model; for Weierstrass equations it is Mathlib's
`WeierstrassCurve.HasGoodReduction` of a minimal equation (`W.minimal R`). The HyperellipticCurves
roadmap (§3.5), a consumer of this roadmap, identifies it with its own HasGoodReduction for
hyperelliptic equations of positive genus.
SieveMethodsAndPrimePatterns §5.4 says "bad-reduction primes" for the bad maximal ideals of a fixed
integral model, as here; its Lang–Weil estimate for a fixed model over `O[1/m]` rests on §0.8's
`generic_fibre_spreading`, of which `exists_good_model` below is the form for models.

Prove `exists_model` (spreading out): every `K`-scheme `X` of finite type has a model over some
`R_f`; any two models become isomorphic over some `R_{ff'}`, compatibly with the identifications
of their generic fibres; and every `K`-morphism `φ : X → Y` extends to a morphism of models over
some `R_{ff'}`, uniquely after further shrinking. `Spec K` is the limit of the affine schemes
`Spec R_f`, `0 ≠ f ∈ R`, along the localization maps, which are affine (Stacks, Lemma 32.2.1
(01YW)), so this is §0.9's `finite_presentation_limits` (Stacks, Lemma 32.10.1 (01ZM)); it is
§0.9's `spreading_out_models` with `U = D(f)` principal. Prove `model_inherits`: if `φ` (or the
structure morphism `X → Spec K`) is affine, finite, unramified, a closed immersion, separated,
flat, finite locally free, smooth, étale, an isomorphism, an open immersion, an immersion, a
monomorphism, surjective, syntomic, proper, quasi-finite, or of relative dimension `d`, then so is
its extension over some `R_{ff'}` (Stacks, Lemmas 32.8.2 (01ZN), 32.8.3 (01ZO), 32.8.4 (0C4W),
32.8.5 (01ZP), 32.8.6 (01ZQ), 32.8.7 (04AI), 32.8.8 (06AC), 32.8.9 (0C0C), 32.8.10 (07RP),
32.8.11 (081E), 32.8.12 (0EUU), 32.8.13 (0GTB), 32.8.14 (07RQ), 32.8.15 (07RR), 32.8.16 (0C3L),
32.13.1 (081F), 32.18.2 (094M), 32.18.4 (0EY2), respectively). Smooth of relative dimension `d`
is smooth together with relative dimension `d`. Each of these properties is stable under base
change, so the extension's reduction at every point of `Spec R_{ff'}` has it.

Geometric properties of the fibres are not limit properties of the morphism; they come from
§0.8. Prove `exists_good_model`: for `X` of finite type over `K` that is geometrically reduced,
geometrically irreducible, geometrically connected, geometrically integral, geometrically normal,
smooth, of dimension `n`, smooth of relative dimension `d`, or proper (any finite conjunction),
there is a model over some `R_f` all of whose reductions have the same properties. The first six
are §0.8's `generic_fibre_spreading`, applied to a model: on an integral base the locus where the
fibre has the property is constructible and contains the generic point, hence contains a dense
open (Stacks, Topology, Lemma 5.15.15 (005K)), which contains a principal open `D(f)` of the
affine base. Dimension is Stacks, Lemma 37.30.1 (05F7). Properness and smoothness of relative
dimension `d` are `model_inherits`.

On a Dedekind base the dense opens are the cofinite ones. Prove `finite_compl_of_isOpen`: for
`R` a Dedekind domain, a nonempty open subset of `Spec R` contains the generic point and all but
finitely many maximal ideals. Its complement is `V(I)` with `I ≠ 0`, since the nilradical of a
domain is `0` and `Spec R` is irreducible, and a nonzero ideal of a Dedekind domain lies in only
finitely many primes (Mathlib `Ideal.finite_factors`, or Krull dimension at most one with the
Noetherian finiteness of minimal primes over `I`). Consequently (`goodReduction_almost_all`): for a
number field `K`, a variety `X` over `K` with one of the properties of `exists_good_model` has a
model over `O_K[1/f]`, and for all but finitely many rational primes `p` and every prime `𝔭 ∣ p` of
`O_K` the reduction `X_𝔭` over the finite field `O_K/𝔭` has that property. In particular a smooth,
proper, geometrically integral `K`-variety of dimension `n` has, for all but finitely many `𝔭`, a
smooth, proper, geometrically integral reduction of dimension `n`. On the Lean side,
`finite_setOf_not_good` states the smooth geometrically integral case for a scheme of finite
presentation over a Dedekind domain. Prove `hasGoodReduction_of_model`: if `X` has a smooth proper
model over `R_f`, `R` Dedekind, then for every maximal `𝔭 ∌ f` the base change of the model to the
discrete valuation ring `R_𝔭` is a smooth proper model of `X`; for a Weierstrass equation `W` over `R` whose
discriminant `Δ(W)` is a unit of `R_f`, `W` is minimal at every `𝔭 ∌ f` (its discriminant has
valuation `0`) and satisfies Mathlib's `WeierstrassCurve.HasGoodReduction` there.

Over a domain of finite type over `ℤ` the dense opens are not cofinite, but every large prime
still appears in them. Prove `good_primes_of_finiteType`: for `R` a domain of finite type over
`ℤ` with `ℤ → R` injective and a nonempty open `U ⊆ Spec R`, for all but finitely many primes `p`
there is a maximal ideal `𝔪 ∈ U` with `p ∈ 𝔪` and `R/𝔪` a finite field of characteristic `p`. Route:
`U` is quasi-compact (`R` is Noetherian), so its image in `Spec ℤ` is constructible (Chevalley,
Stacks, Theorem 29.23.3 (054K); Mathlib `Scheme.Hom.isConstructible_image`) and contains the generic
point, hence is cofinite by `finite_compl_of_isOpen`; for `p` in the image the fibre `U_p` is
nonempty of finite type over `𝔽_p`, a closed point of `U_p` is closed in `Spec R` because `Spec R`
is Jacobson and `U_p` is locally closed (Stacks, Topology, Lemma 5.18.5 (005X); Mathlib
`IsJacobsonRing`), and its residue field is finite over `𝔽_p` (Mathlib
`finite_of_finite_type_of_isJacobsonRing`). The pairs `(p, 𝔪)` are the "good reduction at a common
prime `p`" of a finite collection of models over `R`.

Morphisms of varieties. Prove `goodReduction_morphism`: for models `𝒳, 𝒴` of `K`-varieties `X, Y` and
`φ : X → Y` over `K`, the extension `φ_f : 𝒳 → 𝒴` over some `R_f` has, at every point `s` of
`Spec R_f`, a reduction `φ_s : 𝒳_s → 𝒴_s` with every property of `model_inherits` that `φ` has; if
`X` and `Y` are geometrically integral and `φ` is dominant, then after shrinking every `φ_s` is
dominant; and if the generic fibre of `φ` has dimension `e` at its generic point (`e = dim X − dim
Y` by §0.7's `fibre_dimension_formula`), so does that of `φ_s`. Dominance: the image of `φ_f` is
constructible and contains the generic point of `𝒴`, so contains an open `V` meeting the generic
fibre of `𝒴`; the image of `V` in `Spec R_f` is constructible and contains the generic point, so
for `s` in a dense open `V_s` is a nonempty open of the irreducible `𝒴_s`, contained in the image
of `φ_s`. The fibre dimension is Stacks, Lemma 37.30.1 (05F7), applied to `φ_f` over `𝒴`.

Finitely many subschemes and open conditions. Prove `goodReduction_configuration`: let `Z_1, …,
Z_r ⊆ X` be closed subschemes, `U_1, …, U_t ⊆ X` opens and `x_1, …, x_u ∈ X(K)`. After shrinking
there are a closed subscheme `𝒵_j ⊆ 𝒳` and an open `𝒰_l ⊆ 𝒳` with generic fibres `Z_j` and `U_l`
(Lemmas 32.8.5 (01ZP) and 32.8.12 (0EUU) applied to the inclusions), each `𝒵_j` with the
properties of `exists_good_model` that `Z_j` has, and sections `σ_i : Spec R_f → 𝒳` extending the
`x_i`; and every relation among them of the following kinds that holds over `K` holds in every
reduction: `Z_j ⊆ Z_k`, `Z_j ∩ Z_k = ∅`, `Z_j ∩ U_l ≠ ∅`, `x_i ∈ U_l`, `x_i ∉ Z_j`, `x_i ≠ x_{i'}`,
and more generally emptiness or nonemptiness of any finite Boolean combination of the `Z_j` and
`U_l`. The general statement is `exists_nonempty_open_fiber_nonempty_iff`: for `q : 𝒳 → S` quasi-compact and locally of
finite presentation over an irreducible quasi-compact quasi-separated `S` and a constructible
`E ⊆ 𝒳`, there is a nonempty open `U ⊆ S` with `E_s ≠ ∅ ⟺ E_η ≠ ∅` for every `s ∈ U`. Route: the
image `q(E)` is constructible (Chevalley, Lemma 29.23.2 (054J)); if it contains `η` it contains a
dense open (Lemma 5.15.15 (005K)), and otherwise its complement does. A Boolean combination of
closed and open subschemes of finite presentation is constructible, as is the preimage `σ_i^{-1}`
of one (Lemma 29.23.1 (054I)). Over a Dedekind base the relations therefore hold at all but finitely
many primes.

Constructibility of the good locus. Prove `goodLocus_constructible`: for `q : 𝒳 → S` of finite
presentation, the set of `s ∈ S` at which `𝒳_s` is geometrically reduced, geometrically
irreducible, geometrically connected, geometrically integral, geometrically normal, or smooth is
locally constructible (§0.8's `fibre_locus_constructible`; EGA IV₃, Théorème 9.7.7, p. 79,
Proposition 9.9.4, p. 93, and Corollaire 9.9.5, p. 94), as are the level sets of `s ↦ dim 𝒳_s` (Stacks, Lemma 37.30.3 (05F9)),
of the number of geometrically irreducible components (Lemma 37.27.7 (055B)) and of the number of
geometrically connected components (Lemma 37.28.6 (055I)), and the set where `𝒳_s` is smooth of
relative dimension `d`. For the last, the sets
`U_e = {x ∈ 𝒳 : dim_x 𝒳_{q(x)} ≤ e}` are open (Stacks, Morphisms, Lemma 29.29.4 (02FZ); EGA IV₃,
Théorème 13.1.3) and retrocompact, `q` being locally of finite presentation (Lemma 29.29.6 (02G0)),
so `U_{d−1} ∪ (𝒳 ∖ U_d)` (with `U_{−1} = ∅`) is locally constructible; the set is the smooth-fibre
locus minus its image under `q`, which is locally constructible by Chevalley (Lemma 29.23.2
(054J), applied over the affine opens of `S`). The smooth locus of `q` cannot replace the
`U_e`: for `k[t, x] ⧸ (tx)` over `k[t]` every fibre is smooth, while `q` is smooth only over
`t ≠ 0`. A finite intersection of these sets is locally
constructible. For `S = Spec R` with `R` Dedekind, a constructible subset of `S` is either a
finite set of maximal ideals or contains the generic point and is cofinite; so the set of good
primes for any such property is finite or cofinite; it contains the generic point exactly when
the generic fibre is good, and is then cofinite. (Over `ℤ_(p)`, the closed point
`Spec 𝔽_p → Spec ℤ_(p)` has good set for geometric integrality the closed point, which is
cofinite, and empty generic fibre.)

Complete intersections with an explicit certificate. Fix `c ≤ n` and homogeneous
`F = (F_1, …, F_c)` in `R[X₀, …, Xₙ]` of degrees `d_1, …, d_c`. The *projective complete
intersection* `projectiveCompleteIntersection hF` is `Proj (R[X₀, …, Xₙ] ⧸ (F_1, …, F_c))`, graded by
total degree; it is proper over `Spec R` (Tau Ceti's instance
`IsProper (Proj I.quotientGrading ↘ Spec (.of R))`,
`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/Polynomial/Quotient.lean`), and its base change
along `R → k` is the scheme of the `F_a` mapped to `k` (Tau Ceti's `Proj.isPullback_baseChange`,
§0.3, with `R[X] ⧸ (F) ⊗_R k ≅ k[X] ⧸ (F_k)`). The name records the intended case; no regularity
is assumed in the definition. Write `Jac(F)` for the `c × (n + 1)` Jacobian matrix
`(∂F_a/∂X_j)` and `Δ_e(F) = det (Jac(F) restricted to the columns e)` for an injection
`e : Fin c ↪ Fin (n + 1)`, its maximal minors. A *smoothness certificate* `SmoothnessCertificate F`
is an element `N ∈ R`, an exponent `m` and explicit polynomials `a_{ia}, b_{ie} ∈ R[X]` with
`N · X_i^m = Σ_a a_{ia} F_a + Σ_e b_{ie} Δ_e(F)` for every `i`; it is checked by expanding
polynomials, with no field arithmetic. The *hypersurface* case is `c = 1`: `Δ_e(F)` is then the
partial derivative `∂F/∂X_{e 0}`, `projectiveHypersurface hF` (`Proj (R[X] ⧸ (F))`) agrees with
`projectiveCompleteIntersection` of `![F]`, as schemes over `Spec R`, because the ideals agree
(`hypersurfaceIdeal_eq_completeIntersectionIdeal`), and for `n = 2` it is by definition Tau Ceti's
`TauCeti.AlgebraicGeometry.projectivePlaneCurve hG`
(`TauCeti/AlgebraicGeometry/Curves/PlaneCurve/Basic.lean`). Prove:

- `SmoothnessCertificate.nonsingular`: for a ring map `φ : R → k` to a field with `φ(N) ≠ 0`,
  every nonzero common zero of the `F_{a,k}` in `L^{n+1}`, for any extension `L/k`, has a nonzero
  maximal minor `Δ_e(F_k)`, so `Jac(F_k)` has rank `c` there (evaluate the identity at the point).
- `smoothOfRelativeDimension_projectiveCompleteIntersection`: if `N` is a unit of `R`, the scheme
  is smooth of relative dimension `n − c` over `Spec R`. On the chart `D₊(X_i)`, setting `X_i = 1`
  in the certificate puts `N` in the ideal generated by `g_a = F_a|_{X_i = 1}` and the restricted
  minors. Euler's identity `d_a · F_a = Σ_j X_j ∂F_a/∂X_j` gives, on the chart,
  `(∂F_a/∂X_i)|_{X_i = 1} = d_a · g_a − Σ_{j ≠ i} x_j ∂g_a/∂x_j`, so modulo `(g_1, …, g_c)` the
  `i`-th column of `Jac(F)` is a combination of the others, and every restricted `Δ_e(F)` lies in
  the ideal generated by the `g_a` and the maximal minors of the affine Jacobian `(∂g_a/∂x_j)_{j ≠ i}`.
  These therefore generate the unit ideal. On the open where one affine minor, with columns
  `Λ ⊆ {j ≠ i}`, is invertible, the presentation with relations `g_a` and relation variables `Λ`
  is submersive of dimension `n − c`, and Tau Ceti's
  `Algebra.PreSubmersivePresentation.isStandardSmoothOfRelativeDimension_localizationAway`
  (`TauCeti/RingTheory/Smooth/Jacobian.lean`) applies. This is the `c`-equation form of Tau
  Ceti's `MvPolynomial.locally_isStandardSmoothOfRelativeDimension_quotient`
  (`TauCeti/RingTheory/Smooth/Hypersurface.lean`), which is the case `c = 1` and is used for
  plane curves in `TauCeti.AlgebraicGeometry.projectivePlaneCurve.smoothOfRelativeDimension`
  (`Curves/PlaneCurve/Smooth.lean`). The characteristic may divide the `d_a`.
- `geometricallyIntegral_projectiveCompleteIntersection_map`: for `c < n`, every `d_a ≥ 1` and
  `φ(N) ≠ 0`, the scheme of `F_k` is geometrically integral over `k`. Over an algebraically closed
  extension `Ω` it is nonempty (Tau Ceti's dimension theorem
  `MvPolynomial.exists_ne_zero_forall_aeval_eq_zero`,
  `TauCeti/RingTheory/MvPolynomial/CommonZero.lean`, as `c < n + 1`), every irreducible
  component has dimension at least `n − c` (Krull's height theorem), and by the previous items it
  is smooth of dimension `n − c` at every point; so it is equidimensional of dimension
  `n − c ≥ 1`, `F_{1,Ω}, …, F_{c,Ω}` is a regular sequence in `Ω[X]` (Cohen–Macaulayness of the
  polynomial ring), and the scheme is a complete intersection in `ℙⁿ_Ω`. A complete intersection of
  positive dimension in `ℙⁿ` is connected (Hartshorne 1977, III, Exercise 5.5(b), from the Koszul
  resolution and §2.6's `projectiveSpace_cohomology`: `H⁰(ℙⁿ, 𝒪) → H⁰(Y, 𝒪_Y)` is onto). A
  connected smooth scheme over a field is integral, its local rings being regular, hence normal
  domains, so that connected components are irreducible components. Since this holds for every
  `Ω`, the scheme over `k` is geometrically integral.
- `exists_smoothnessCertificate`: if over an algebraically closed extension of `K` every nonzero
  common zero of the `F_{a,K}` has a nonzero maximal minor, a certificate with `N ≠ 0` exists. The
  ideal `J = (F_a, Δ_e(F))` of `K[X]` has no zero outside the origin, so its radical contains every
  `X_i` (Mathlib `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`); clear the denominators of the
  coefficients.
- `smoothReduction_iff_certificate`: let `𝔡_F ⊆ R` be the ideal of those `N` admitting a
  certificate for some `m` (it is an ideal: raise exponents to a common `m` by multiplying by
  powers of `X_i`). For a prime `𝔭` of `R`, the reduction `V(F_{κ(𝔭)})` is smooth of relative
  dimension `n − c` over `κ(𝔭)` iff `𝔡_F ⊄ 𝔭`. The direction `⇐` is the first two items over `R_N`.
  For `⇒`, smoothness of dimension `n − c` makes the Jacobian of the chart equations have rank `c`
  at every point (the fibre of `Ω¹` has dimension `n − rank`), hence `Jac(F_{κ(𝔭)})` too, and as in
  the previous item `X_i^m ∈ J ⊗ κ(𝔭)` for some `m`; so every monomial of degree
  `m′ = (n + 1)(m − 1) + 1` lies in `J ⊗ κ(𝔭)`, and Nakayama over the local ring `R_𝔭`, applied to
  the finite `R_𝔭`-module `(R_𝔭[X] ⧸ J)_{m′}`, whose reduction is `0`, gives `X_i^{m′} ∈ J R_𝔭[X]`;
  clearing denominators gives a certificate with `N ∉ 𝔭`. Over `R = ℤ` or `O_K`, `𝔡_F` is a nonzero
  ideal exactly when the scheme over `K` is smooth of dimension `n − c`, and its prime factors are
  exactly the primes of bad reduction of this model.

Hypersurfaces are the instance `c = 1`: the certificate is `N · X_i^m = a_i F + Σ_j b_{ij} ∂F/∂X_j`,
the reduction at `𝔭 ∌ N` is smooth of relative dimension `n − 1`, and for `n ≥ 2`, `d ≥ 1`
geometrically integral (`smoothOfRelativeDimension_projectiveHypersurface`,
`geometricallyIntegral_projectiveHypersurface_map`; for `c = 1` irreducibility also follows from
Tau Ceti's `TauCeti.irreducible_of_isHomogeneous`, in the same file). For `n = 2` and
`d ≥ 1` a certificate therefore makes the reduction of the plane curve at every `𝔭 ∌ N` a smooth,
proper, geometrically integral curve, of genus `(d − 1)(d − 2)/2` by Tau Ceti's
`TauCeti.AlgebraicGeometry.projectivePlaneCurve.genus_eq` (`Curves/PlaneCurve/Genus.lean`),
whose hypotheses are the nonsingularity of the first item and the irreducibility of the third.
The certificate takes the place of the classical discriminant of a form: the roadmap does not
define the discriminant polynomial and does not need it. *Needs:* §§0.3, 0.7–0.9, 2.6; Tau
Ceti `projectivePlaneCurve`, `projectivePlaneCurve.smoothOfRelativeDimension`,
`projectivePlaneCurve.genus_eq`, `irreducible_of_isHomogeneous`,
`MvPolynomial.exists_ne_zero_forall_aeval_eq_zero`,
`MvPolynomial.locally_isStandardSmoothOfRelativeDimension_quotient`,
`Algebra.PreSubmersivePresentation.isStandardSmoothOfRelativeDimension_localizationAway`,
`Proj.isPullback_baseChange`; Mathlib `Scheme.Hom.fiber`, `Scheme.Hom.fiberToSpecResidueField`,
`Scheme.Hom.isConstructible_image`, `Topology.IsConstructible`, `SmoothOfRelativeDimension`,
`GeometricallyIntegral`, `IsProper`, `Localization.Away`, `IsDedekindDomain`, `IsJacobsonRing`,
`finite_of_finite_type_of_isJacobsonRing`, `MvPolynomial.pderiv`, `Matrix.det`,
`Matrix.submatrix`, `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical`,
`WeierstrassCurve.HasGoodReduction`.

**Checks.**
- The Fermat curve `X₀^d + X₁^d + X₂^d` over `ℤ` has the certificate `N = d`, `m = d − 1`,
  `d · X_i^{d−1} = ∂F/∂X_i`. For `p ∣ d` it is bad: modulo `p` every partial derivative vanishes
  identically and the curve is nonempty, so every point is singular (for `d = p` the reduction is
  the `p`-fold line `(X₀ + X₁ + X₂)^p`). So `√𝔡_F = √(d)`, and for `p ∤ d` the reduction is smooth
  of genus `(d − 1)(d − 2)/2`. The same holds for Fermat hypersurfaces in `ℙⁿ`.
- The Klein quartic `X₀³X₁ + X₁³X₂ + X₂³X₀` reduces to a smooth genus-three curve at every `p ≠ 7`
  and is singular at `(1 : 2 : 4)` modulo `7` (Tau Ceti's
  `TauCeti.forall_exists_aeval_pderiv_kleinQuartic_ne_zero_iff` and
  `projectivePlaneCurve.genus_kleinQuartic`); so `√𝔡_F = (7)`.
- The intersection of the diagonal quadrics `X₀² + X₁² + X₂² + X₃²` and
  `X₀² + 2X₁² + 3X₂² + 4X₃²` in `ℙ³` (`c = 2`, a genus-one curve) is smooth over `κ(𝔭)` exactly
  when the characteristic is not `2` and the four points `(1 : i)`, `i = 1, …, 4`, of `ℙ¹` stay
  distinct; so `√𝔡_F = (6)`: modulo `2` every partial derivative vanishes, and modulo `3` the
  points `(1 : 1)` and `(1 : 4)` coincide.
- The conic `X₀X₁ − X₂²` and the line `X₂` in `ℙ²` (`c = n = 2`) have the certificate `N = 1`
  and meet in the two points `(1 : 0 : 0)`, `(0 : 1 : 0)`: smooth of dimension `0` and not
  connected. The hypothesis `c < n` of the third item cannot be dropped.
- The binary form `X₀X₁` (`n = 1`) has the certificate `N = 1` and defines two points of `ℙ¹`:
  smooth everywhere and never geometrically integral, the hypersurface case of the previous
  check.
- The affine conic `x² − x = 0` satisfies `4(x² − x) − (2x − 1)² = −1`, so it is smooth over `ℤ`,
  and it is two points in every characteristic: an affine smoothness certificate gives no
  geometric integrality, which is why the integrality clause is stated for projective
  complete intersections of positive dimension.
- The elliptic curve `y² + y = x³ − x` has discriminant `37`; its Weierstrass model over `ℤ[1/37]`
  is smooth and proper, and Mathlib's `WeierstrassCurve.HasGoodReduction` holds at every
  `p ≠ 37`, as `hasGoodReduction_of_model` predicts.
- `R = ℤ[t]`, `U = D(t)`: the complement of `U` contains a closed point over every prime, so
  "cofinite" fails off Dedekind bases, while `good_primes_of_finiteType` still finds the point
  `(p, t − 1) ∈ U` above every `p`.
- `ℤ → ℤ[1/2]`: the scheme `Spec ℤ[1/2] → Spec ℤ` is of finite presentation with generic fibre a
  point; the fibre over `(2)` is empty. Nonemptiness of the reduction is a property that needs
  `exists_nonempty_open_fiber_nonempty_iff`, and it fails at exactly one prime.

*Lean:* `GoodReduction.finite_compl_of_isOpen`, `exists_nonempty_open_fiber_nonempty_iff`,
`finite_setOf_not_good`, `good_primes_of_finiteType`, `goodLocus_constructible` (the smooth,
geometrically integral case), `jacobianMinor`, the structure `SmoothnessCertificate` with
`nonsingular` and `exists_smoothnessCertificate`, the definitions `completeIntersectionIdeal` and
`projectiveCompleteIntersection` with `smoothOfRelativeDimension_projectiveCompleteIntersection`,
`geometricallyIntegral_projectiveCompleteIntersection_map` and `smoothReduction_iff_certificate`
(stated with "some certificate has `N ∉ 𝔭`" for `𝔡_F ⊄ 𝔭`), and the hypersurface instances
`hypersurfaceIdeal`, `projectiveHypersurface`, `hypersurfaceIdeal_eq_completeIntersectionIdeal`,
`smoothOfRelativeDimension_projectiveHypersurface` and
`geometricallyIntegral_projectiveHypersurface_map`. The names `exists_model`, `model_inherits`,
`exists_good_model`, `goodReduction_almost_all`, `hasGoodReduction_of_model`,
`goodReduction_morphism` and `goodReduction_configuration` are proposed names for theorems
specified here only: their statements need a carrier for models with an identified generic fibre,
which this subsection does not introduce.

### 0.9b Zariski density of infinite families of divisors, and specialization

The density statements are topological and rest on the finiteness of irreducible components of a
Noetherian space (Stacks, Topology, Lemma 5.9.2 (0052); Mathlib
`TopologicalSpace.NoetherianSpace.finite_irreducibleComponents`). Call an irreducible closed
`Z ⊊ X` *maximal* if the only irreducible closed subsets containing `Z` are `Z` and `X`. In an
irreducible scheme of finite type over a field these are the irreducible closed subsets of
codimension one, the prime divisors.

Prove `finite_setOf_disjoint`: in a Noetherian space `X`, given pairwise distinct maximal
irreducible closed subsets `Z_i` and a nonempty open `U`, only finitely many `Z_i` miss `U`. Route:
`X ∖ U` is a proper closed subset with finitely many irreducible components; a `Z_i` contained in
`X ∖ U` lies in one of them (Mathlib
`exists_mem_irreducibleComponents_subset_of_isIrreducible`), which is closed
(`isClosed_of_mem_irreducibleComponents`) and irreducible and not `X`, so by maximality equals
`Z_i`. Prove `dense_iUnion_maximal`: the union of infinitely many pairwise distinct maximal
irreducible closed subsets of a Noetherian space is dense (by the previous statement every
nonempty open meets all but finitely many of them). Prove `dense_iUnion_of_topologicalKrullDim`:
if `X` is Noetherian and irreducible of finite Krull dimension `n` and each `Z_i` is irreducible
closed of dimension `n − 1`, the `Z_i` are maximal, so infinitely many distinct ones have dense
union. Route: a chain in a closed `W ⊊ X` extends by `X`, so `dim W < dim X`; if `Z_i ⊊ W ⊊ X`
with `W` irreducible closed then `dim Z_i < dim W < n`, contradicting `dim Z_i = n − 1`. Prove
`dense_iUnion_curves`: on an integral surface `X` of finite type over a field (`dim X = 2`,
Noetherian because it is quasi-compact and locally of finite type over a field), infinitely many
pairwise distinct irreducible closed curves (`dim C_i = 1`) have dense union. More generally, an
infinite family of pairwise distinct prime divisors of an irreducible variety has dense union, and
any nonempty open meets all but finitely many of them. Distinctness is needed: one curve repeated
infinitely often is a single closed curve.

Images of countably many curves. Prove `dense_iUnion_image_fiber`: let `π : C → T` be dominant
and locally of finite presentation with `C` irreducible and `T` quasi-compact and
quasi-separated, and let `Φ : C → X` be dominant. For every dense `S ⊆ T`, the union of the images
`Φ(π^{-1}(t))`, `t ∈ S`, is dense in `X`. Route: for a nonempty open `U ⊆ X`, `Φ^{-1}(U)` is a
nonempty open of `C` (`Φ` dominant); choose a nonempty affine open `V ⊆ Φ^{-1}(U)`; `π(V)` is
constructible by Chevalley, the restriction of `π` to `V` being quasi-compact because `V` is
quasi-compact and `T` quasi-separated (Mathlib `quasiCompact_of_compactSpace`), and contains `π` of the generic point of `C`, which is the generic point
of `T` (`π` dominant, Tau Ceti's `Scheme.Hom.genericPoint_eq_of_isDominant`,
`TauCeti/AlgebraicGeometry/Morphisms/Dominant.lean`), so it contains a nonempty open of `T`,
which meets `S`. Taking `T` a curve, `π` a family of curves and `S` a countable dense set of closed
points (any infinite set of closed points of an irreducible curve) gives countably many curves
`Φ(C_t)` with dense union; for `X` a surface and `Φ(C_t)` of dimension one they are infinitely
many distinct curves unless `Φ` contracts the family, and `dense_iUnion_curves` applies directly.
This is the density step of a spread-out family of rational curves `Φ : ℙ¹ × T → X` on a surface
`X`, the kind of family argument made in the EllipticSurfacesAndUniruledness roadmap, §2.4.

Specialization. A nonempty Zariski open condition on a parameter space is met by some member of
any Zariski-dense family of points: this is `Dense.inter_open_nonempty` in Mathlib and is not
restated. Any infinite set of closed points of an irreducible curve is dense, since the proper
closed subsets of a curve are finite; for instance an infinite set of characters on the canonical
curve of a one-cusped hyperbolic knot complement (the GeometricTopologyPartII roadmap, Layer 3) meets every nonempty open
condition, such as the nonvanishing of a nonconstant peripheral trace function (its §§4.6, 7.5). Prove
`infinite_setOf_inter_nonempty`: if `S_i ⊆ X` is a family of sets, indexed for
example by primes, such that for every finite set `F` of indices `⋃_{i ∉ F} S_i` is dense, then
every nonempty open `U` meets `S_i` for infinitely many `i` (otherwise the union over the
complement of the finitely many `i` with `S_i ∩ U ≠ ∅` misses `U`). Combined with
`dense_iUnion_maximal` this gives the form used with §0.9a: if for each `i` the set `S_i` contains a
prime divisor `Z_i` and the `Z_i` are pairwise distinct, every nonempty open condition is met by
members of `S_i` for all but finitely many `i`. Combined with `good_primes_of_finiteType` and
`goodReduction_configuration`, a parameter of a nonempty open condition over `K`, together with a
model, has reductions meeting the reduced open condition at infinitely many primes. Over an
infinite field `k` the `k`-points of `𝔸ⁿ_k` are dense (a polynomial vanishing on `kⁿ` is zero,
Mathlib `MvPolynomial.funext`), so every nonempty open of `𝔸ⁿ_k` has a `k`-point. *Needs:* §0.7
(dimension of closed subsets), §0.9a (`exists_nonempty_open_fiber_nonempty_iff`); Mathlib
`TopologicalSpace.NoetherianSpace`, `irreducibleComponents`,
`exists_mem_irreducibleComponents_subset_of_isIrreducible`, `isClosed_of_mem_irreducibleComponents`,
`IsIrreducible`, `IsDominant`, `genericPoint`, `topologicalKrullDim`, `Dense.inter_open_nonempty`,
`Scheme.Hom.isConstructible_image`, `quasiCompact_of_compactSpace`, `MvPolynomial.funext`; Tau Ceti
`Scheme.Hom.genericPoint_eq_of_isDominant`.

**Checks.**
- In `𝔸²_k`, `k` infinite, the lines `x = c`, `c ∈ k`, are pairwise distinct prime divisors with
  dense union; the open `x ≠ 0` misses exactly one of them.
- The lines `x = c` for `c` in a finite set are not dense: their union is closed. The theorem needs
  infinitely many distinct members.
- In `𝔸³_k`, infinitely many distinct lines `x = y = c` are not dense: they lie in the plane
  `x = y`. Curves on a threefold are not divisors, and `dense_iUnion_maximal` does not apply.
- In `X = 𝔸²_k ⊔ 𝔸²_k` (reducible), infinitely many lines in the first copy are not dense. The
  maximality hypothesis fails there: a line is contained in the first copy, a proper irreducible
  closed subset other than the line.
- For `π = Φ = id : 𝔸¹ → 𝔸¹` and `S = ℤ ⊆ ℚ = k`, the fibres are the integer points, which are
  dense in `𝔸¹_ℚ` (an infinite set of closed points of an irreducible curve).

*Lean:* `ZariskiDensity.finite_setOf_disjoint`, `dense_iUnion_maximal`,
`dense_iUnion_of_topologicalKrullDim`,
`dense_iUnion_curves`, `dense_iUnion_image_fiber`, `infinite_setOf_inter_nonempty`.

### 0.10 Geometrically unibranch local rings and schemes

The unibranch predicates and the strict henselization are Tau Ceti's: `IsLocalRing.IsUnibranch A`
(`TauCeti/RingTheory/LocalRing/Unibranch.lean:57`; the reduction `A_red` is a domain and the
integral closure `A'` of `A_red` in its fraction field is local) and
`IsLocalRing.IsGeometricallyUnibranch A` (`:110`; moreover the residue field of `A'` is purely
inseparable over that of `A`, through the local map `A → A'` of
`IsLocalRing.isLocalHom_algebraMap_integralClosure`, `:97`; Stacks, Definition 15.108.1 (0BPZ)) with
`IsLocalRing.isUnibranch_iff_isLocalRing_integralClosure` (`:69`, for a domain `A`, unibranch iff the
integral closure of `A` in its fraction field is local),
`IsGeometricallyUnibranch.of_isIntegrallyClosed_quotient` (`:125`, `A_red` an integrally closed
domain) and `IsGeometricallyUnibranch.of_isIntegrallyClosed` (`:149`);
`Scheme.IsGeometricallyUnibranchAt X x` and the class `IsGeometricallyUnibranch X`
(`TauCeti/AlgebraicGeometry/Scheme/Unibranch.lean:43`, `:54`) with
`IsGeometricallyUnibranch.of_isNormalScheme` (`:64`); and the strict henselization
`TauCeti.StrictHenselization.algebra R Ω` (`TauCeti/RingTheory/StrictHenselization/Algebra.lean:75`)
of a local ring `(R, 𝔪, κ)` along `R → Ω`, the filtered colimit of the pointed étale neighbourhoods,
equivalently of the triples `(S, q, α)` with `R → S` étale, `q` over `𝔪` and `α : κ(q) → Ω`
(`TripleNeighbourhood`, `tripleCategoryEquivalence`, `Point.lean:40`, `:257`; Stacks, Lemma 10.155.2
(04GP), Definition 10.155.3 (04GQ)), which is a henselian local ring (`henselianLocalRing`,
`Henselian.lean:45`) with residue field `Ω` when `Ω` is a separable closure of `κ`
(`toTarget_surjective`, `Etale.lean:138`). Prove
*isUnibranch_iff_irreducible_henselization*: a local ring `A` is unibranch iff its henselization
`A^h` (Tau Ceti's `TauCeti.Henselization.algebra` along `𝔪`, §0.12) has a unique minimal prime
(Stacks, Lemma 15.108.3 (0BQ0), p. 1509); *isGeometricallyUnibranch_iff_irreducible_strictHenselization*:
`A` is geometrically unibranch iff `A^sh` has a unique minimal prime (Lemma 15.108.5 (06DM), p. 1511);
*IsGeometricallyUnibranch.of_etale* and *IsGeometricallyUnibranch.baseChange_sepClosed* (invariance
under étale maps and under separable field extension). Prove `unibranch_finite_components`: let `X` be locally Noetherian and let `p : Y → X`
represent a finite locally constant étale sheaf. Every connected component `C` of `Y` is open
and closed, and the composite `C ↪ Y → X` is finite étale. Use the existing finite étale
morphism predicates for the representing map, by [Stacks, Lemma 59.64.4
(03RV)](https://stacks.math.columbia.edu/tag/03RV); local Noetherianness makes `Y` locally
connected ([Stacks, Lemma 5.9.6 (04MF)](https://stacks.math.columbia.edu/tag/04MF)). The Lean
conclusion specifies an open `U` with underlying set `connectedComponent y`, its closedness,
and finiteness and étaleness of `U.ι ≫ p`. Geometric unibranchness is not needed for this
finite-sheaf statement. The locally constant
Isom-schemes in Česnavičius 2020, Lemma 5.1 and its proof, can have infinite fibres and require
the stronger component result used there over a Noetherian semilocal base. Prove
`jacobian_etale_algebra`: for polynomials `f_1, …, f_r ∈ R[x_1, …, x_r]`, the localisation of
`R[x]/(f)` at the Jacobian determinant is an étale finitely presented `R`-algebra; it is finite
étale, with degree bounded by the product of the degrees, only under the finiteness hypotheses
of Couveignes's construction (Couveignes 2019, Theorem 1 (p. 1) and Proposition 2 (p. 7)), not
from the Jacobian condition alone. *Needs:* Tau Ceti `TauCeti/RingTheory/LocalRing/Unibranch.lean`,
`TauCeti/AlgebraicGeometry/Scheme/Unibranch.lean`, `TauCeti/RingTheory/StrictHenselization/`,
`TauCeti.Henselization.algebra`, `TauCeti.AlgebraicGeometry.locallyConnectedSpace_of_isLocallyNoetherian`
(`TauCeti/AlgebraicGeometry/Noetherian.lean:39`, Stacks 04MF); Mathlib `Scheme.Hom.normalization`,
`IsIntegrallyClosed`, `IsPurelyInseparable`, `IsFinite`, `Etale`.

**Checks.**
- Let `A ⊆ (ℕ → 𝔽₂)` be the subring of
  eventually constant sequences and `q : A → 𝔽₂` their eventual value. Its kernel `m∞`
  consists of the finitely supported sequences; it is not finitely generated, since any
  finite set of generators misses some coordinate idempotent `e_j`. Thus `q` is surjective
  and not finitely presented. All stalks of `X = Spec A` are `𝔽₂`, so `X` is geometrically
  unibranch, and `id_X` is a finite étale one-sheet cover. The actual quotient inclusion
  `i : Spec 𝔽₂ → X` is finite and closed, with image the connected component `{m∞}`;
  this image is not open and `i` is not étale. Every neighbourhood of `m∞` contains all but
  finitely many coordinate points. Affineness and field stalks therefore do not replace the
  local-Noetherian hypothesis.
- For a finite family of fields `k_i`,
  `X = Spec (∏ i, k_i)` is locally Noetherian. Each coordinate projection induces an
  inclusion `Spec k_i → X` whose image is a connected component, open and closed, and whose
  composite with `id_X` is finite étale. The family may be empty, in which case `X` is empty
  and there are no component inclusions.
- For a nonzero ring `A` and `R = A[t]` and `f = t x − 1`, the Jacobian is `t`, already a
  unit in `R[x]/(t x − 1) = A[t, t⁻¹]`, which is étale over `A[t]` and not finite.
- For a field `k` of characteristic not `2`, the local ring of
  `k[x, y]/(y² − x²(x + 1))` at the origin is not unibranch (two branches).
- The local ring of `k[x, y]/(y² − x³)` at the origin
  is geometrically unibranch (normalisation `k[t]`, one point above the origin, residue field `k`).
- The local ring of
  `ℝ[x, y]/(x² + y²)` at the origin is unibranch (its normalisation `ℂ[t]` is local above it) but
  not geometrically unibranch (residue extension `ℂ/ℝ` is separable of degree `2`).
- Every field is geometrically unibranch.

*Lean:* `unibranch_finite_components` (for `p` finite and étale). The two criteria, the invariance
statements and `jacobian_etale_algebra` are specified in this README only.

### 0.11 Descent along field extensions, absolute integral closure, unramified morphisms

Prove `field_extension_descent`: for `X` a `k`-scheme and `k'/k` a field extension,
`Γ(X_{k'}, O) = Γ(X, O) ⊗_k k'` when `X` is quasi-compact and quasi-separated (Stacks, Lemma 30.5.2
(02KH), the case `i = 0` over `Spec k`); closed subschemes and morphisms equipped with descent data,
and the properties affine, quasi-affine, separated, finite type, proper, smooth, étale descend from
`X_{k'}` to `X`, and a morphism `X_{k'} → Y_{k'}` defined by Galois-invariant data descends when
`k'/k` is finite Galois. `Spec k' → Spec k` is an fpqc covering, and each of the seven properties is
fpqc local on the base: Stacks, Lemmas 35.23.20 (02L5) (affine), 35.23.22 (02L7) (quasi-affine),
35.23.6 (02KU) (separated), 35.23.14 (02KZ) (finite type), 35.23.16 (02L1) (proper), 35.23.29 (02VL)
(smooth), 35.23.31 (02VN) (étale).
Define `absoluteIntegralClosure X` for an integral scheme `X`: the relative normalisation of `X` in
an algebraic closure of its function field, with `absoluteIntegralClosure_integral` (integral over
`X`), `absoluteIntegralClosure_unique` (independent of the closure up to isomorphism over `X`) and
`absoluteIntegralClosure_affine` (`Spec A^+` for affine `X = Spec A`) (Bhatt–Ma–Patakfalvi et al.
2020, Convention 4.1, p. 35).

**Checks for `absoluteIntegralClosure`.**
- For algebraically closed `k`, the absolute integral closure of `Spec k` is `Spec k`.
- For a non-algebraically-closed field `k`, it is `Spec k̄`, integral and not isomorphic
  to `Spec k` over `k`.
- For `Spec k[t]`, it is `Spec k[t]^+` in an algebraic closure of `k(t)`; the element
  `t^(1/n)` is integral for every `n≥2` and is not in `k[t]`. The map need not be finite.

Prove `unramified_criteria`: a morphism locally of finite type is
unramified iff every fibre is a disjoint union of spectra of finite separable field extensions; an
unramified morphism is locally quasi-finite; `f` is unramified at `x` iff `Ω_{X/Y, x} = 0` iff the
diagonal is an open immersion near `x` (Stacks, Lemmas 29.36.10 (02V5), 29.36.11 (02G7), 29.36.12
(02G8), 29.36.13 (02GE), 29.36.14 (02GF)). Tau Ceti's
`AlgebraicGeometry.FormallyUnramified.iff_formallyUnramified_fiberToSpecResidueField`
(`TauCeti/AlgebraicGeometry/Morphisms/FormallyUnramified.lean:132`: a morphism locally of finite
type is formally unramified iff all its residue-field fibres are) reduces the fibre criterion to
schemes over a field, and Mathlib's instance
`AlgebraicGeometry.FormallyUnramified.isOpenImmersion_diagonal` (the diagonal of a formally
unramified morphism locally of finite type is an open immersion) is the global form of one direction
of the diagonal criterion. *Needs:* §0.2a (whose *IsQuasiAffineHom* is the "quasi-affine" of
`field_extension_descent`), §0.9; Tau Ceti
`FormallyUnramified.iff_formallyUnramified_fiberToSpecResidueField`; Mathlib `FormallyUnramified`,
`FormallyUnramified.isOpenImmersion_diagonal`, `LocallyQuasiFinite`, `Scheme.Hom.normalization`.

### 0.12 Étale neighbourhoods and the henselization of a pair

The henselization `(R^h, I^h)` of a pair is the filtered colimit of its étale neighbourhoods, the
étale `R`-algebras `B` with `R/I → B/IB` bijective, and the universal pair under `(R, I)` among
henselian pairs (Stacks, Lemma 15.12.1 (0A02), p. 1225); for a local ring it is the henselization of
the local ring (Lemma 15.12.3 (0A03)). This subsection describes the henselization of a local ring of
a ring or of a scheme by the étale neighbourhoods of a point, and the strict local rings of a scheme
at its geometric points.

Besides the carriers named in the scope, Tau Ceti's construction
(`TauCeti/RingTheory/Henselization/`) provides the neighbourhood lemmas
`TauCeti.Henselization.isNeighbourhood_self`, `isNeighbourhood_localization` (`R[1/x]` for `x` a
unit modulo `I`), `isNeighbourhood_tensor`, `exists_common_target` and `parallel_equalization`
(`Neighbourhood.lean`, `Filtered.lean`); the stage lemmas `stage_naturality`, `exists_stage_eq` and
`exists_stage_family` (finitely many elements of `R^h`, for instance the coefficients of a monic
polynomial, come from one stage; `Algebra.lean`), `mem_extended_iff_exists_stage` (`Residue.lean`),
`isUnit_quotient_stage_iff` and `exists_hom_isRoot_sub_mem` (units modulo `I^h`, and simple roots
modulo the extended ideal, are detected and realised at a stage; `Henselian.lean`); `eq_lift`,
`algHom_ext_of_map_le_jacobson` and `algEquivOfHenselianRing` (`Lift.lean`);
`nonempty_unique_algHom_of_isNeighbourhood` (an étale neighbourhood of a henselian pair `(S, J)` has
exactly one `S`-algebra map to `S`; Stacks, Lemma 15.11.6 (09XI), condition (2); `Section.lean`);
`TauCeti.Henselization.map_comp_algebraMap`, `TauCeti.Henselization.map_extended_le`,
`TauCeti.Henselization.map_unique` and `quotientMap_comp_reducedMap` (`Map.lean`); and, for a local ring, the instances `henselianLocalRing` and `isLocalHom_algebraMap`
with `residueField_map_bijective` (`Local.lean`).

Prove *henselization_at_prime*: for a ring `R` and a prime `p ⊂ R`, the pairs `(S, q)` with `R → S`
étale and `q ⊂ S` a prime over `p` with `κ(q) = κ(p)`, with the `R`-algebra maps `φ : S → S′` such
that `φ⁻¹(q′) = q`, form a filtered category, and `(R_p)^h` is canonically, as an `R`-algebra, the
colimit of the `S`, and also of the `S_q`, over it (Stacks, Lemma 10.155.7 (04GV), p. 858). For a
point `x` of a scheme `X`, the same holds for `O_{X,x}^h` with the étale neighbourhoods
`(U, u) → (X, x)`, `U` affine and `κ(u) = κ(x)`, in place of the pairs `(S, q)`: apply the ring
statement on an affine open `Spec R` containing `x`. Prove *henselization_padic*: `ℤ_{(p)}^h` is the
subring of `ℤ_p` of the elements algebraic over `ℚ`, and `ℤ_{(p)}^h ≠ ℤ_p`. A route:
`ℤ_{(p)}^h → ℤ_p` is the completion map (Lemma 15.12.4 (0AGV), p. 1226); every element of
`ℤ_{(p)}^h` comes from an étale `ℤ_{(p)}`-algebra and is algebraic over `ℚ`; conversely, if `x ∈ ℤ_p`
is a root of a nonzero `f ∈ ℤ_{(p)}[T]`, Artin approximation over the henselian G-ring
`ℤ_{(p)}^h` (Theorem 16.13.1 (07QY), p. 1626; G-rings by Lemma 15.51.8 (07QR) and Proposition
15.51.12 (07PX)) gives roots of `f` in `ℤ_{(p)}^h` arbitrarily close to `x`, and a root closer to `x`
than every other root of `f` is `x`; finally `ℤ_{(p)}^h` is countable and `ℤ_p` is not. *Needs:*
§0.21 (`IsGRing`); Tau Ceti `TauCeti.Henselization.algebra`, `existsUnique_isLocalHom`,
`completionEquiv`; Mathlib `Algebra.Etale`, `Localization.AtPrime`, `IsFiltered`,
`Scheme.presheaf.stalk`, `PadicInt`.

**Checks.**
- For `R = ℤ` and `p = (5)`, `(ℤ[i, 1/2], (2 + i))` is a pair: `T² + 1` has derivative `2T`, a unit
  once `2` is inverted, and `ℤ[i]/(2 + i) ≅ 𝔽_5`; so `i ∈ ℤ_{(5)}^h`. `(ℤ[√2, 1/2], (5))` is not a
  pair: `2` is not a square mod `5`, so the residue field is `𝔽_25`, and indeed `√2 ∉ ℤ_5`. The
  condition `κ(q) = κ(p)` is what excludes it; the strict henselization, whose residue field is
  `𝔽̄_5`, contains `√2`.
- For a field `k` and the point `x` of `Spec k`, an étale local `k`-algebra with residue field `k`
  is `k`, so `O^h_{Spec k, x} = k`, as it must be for a field, which is henselian.
- `ℤ_{(5)}^h/5 ≅ 𝔽_5` (Tau Ceti's `TauCeti.Henselization.quotient_pow_bijective` at `n = 1`), while
  `ℤ_{(5)}^h ≠ ℤ_5`: the henselization has the completion of `ℤ_{(5)}` but is not complete.

**Strict local rings of schemes.** For a scheme `S`, a separably closed field `Ω : Type u` and a
geometric point `s : Spec (.of Ω) ⟶ S`, unbundled as Mathlib's `Scheme.pointSmallEtale` takes it,
define *Scheme.strictLocalRing* `s : CommRingCat` as the fibre at `Scheme.pointSmallEtale s`
(Mathlib `GrothendieckTopology.Point.presheafFiber`) of the structure presheaf `U ↦ Γ(U, O_U)` on
`S.Etale`, that is, the colimit of the rings of the étale neighbourhoods of `s` (Stacks, Definition
59.33.2 (03PS)). Let `x` be the image of `s` and `κ^sep` the separable closure of `κ(x)` in `Ω`
(Mathlib `separableClosure`). Define *Scheme.stalkToStrictLocalRing*
`s : O_{S,x} → strictLocalRing s` (an open neighbourhood of `x` is an étale neighbourhood of `s`)
and *Scheme.strictLocalRingToField* `s : strictLocalRing s → κ^sep`, evaluation at the geometric
point: an étale neighbourhood maps to `Ω` through its lift of `s`, and the residue fields of the
points over `x` of an étale `S`-scheme are finite separable over `κ(x)`, so the values lie in
`κ^sep`; it is an `O_{S,x}`-algebra map through *Scheme.stalkToStrictLocalRing* `s`. Prove
*Scheme.isHenselization_strictLocalRing* `s`: there is exactly one isomorphism of
`O_{S,x}`-algebras from Tau Ceti's `TauCeti.StrictHenselization.algebra O_{S,x} κ^sep` to
`strictLocalRing s` compatible with `toTarget` and *Scheme.strictLocalRingToField* `s`, so that the
étale local ring is the strict henselization of the Zariski local ring (Stacks, Lemma 59.33.1
(04HX)); uniqueness is `TauCeti.StrictHenselization.existsUnique_lift`. Prove its consequences
*Scheme.henselianLocalRing_strictLocalRing* and *Scheme.isSepClosed_residueField_strictLocalRing*:
the étale local ring is a henselian local ring with separably closed residue field, that is,
strictly henselian (Stacks, Definition 59.32.6 (03QK)). Define *Scheme.strictLocalization* `s` as
`Spec (strictLocalRing s)` with its morphism to `S`, and prove
*Scheme.isLimitStrictLocalizationCone* `s`: it is the limit in schemes of the cofiltered diagram of
affine étale neighbourhoods of `s`, whose transition maps are affine (Stacks, Definition 59.33.2
(03PS) for the scheme, and §0.9's `affine_transition_limits`, Lemma 32.2.1 (01YW), for limits of
affine schemes). Prove, once for every presheaf `P` on `S.Etale` with values in a category with
colimits of size `u`, *Scheme.isIso_toPresheafFiber_of_strictlyHenselian*: if `S = Spec R` with `R`
a henselian local ring with separably closed residue field, and `s` is the closed point with `Ω` the
residue field, then the canonical map `P(S) → P_s` (Mathlib
`GrothendieckTopology.Point.toPresheafFiber` at the identity neighbourhood) is an isomorphism,
because the identity neighbourhood is cofinal (Stacks, Lemma 59.55.1 (03QO), stated there for
sheaves of sets). The case `R = Ω` identifies sections over a separably closed field with stalks,
for every coefficient category. *Needs:* §0.9; Tau Ceti `TauCeti.StrictHenselization.algebra`,
`toTarget`, `existsUnique_lift`; Mathlib `Scheme.pointSmallEtale`,
`GrothendieckTopology.Point.presheafFiber`, `GrothendieckTopology.Point.toPresheafFiber`,
`Scheme.Etale.forget`, `Scheme.Γ`, `separableClosure`, `IsSepClosed`.

**Checks for the strict local rings.**
- For `S = Spec 𝔽_p` and `s : Spec 𝔽̄_p → S`, `strictLocalRing s` is the separable closure `𝔽̄_p` of
  `𝔽_p`, while the henselization of the local ring is `𝔽_p`.
- For `S = Spec ℤ_(5)`, the Zariski stalk at the closed point is `ℤ_(5)`, which is not henselian
  (`x² + 1` has the simple roots `2, 3` modulo `5` and no root in `ℚ`); the étale local ring at a
  geometric closed point is henselian.
- For `R = ℤ_(5)^h` (residue field `𝔽_5`, not separably closed), `s : Spec 𝔽̄_5 → Spec R` through the
  closed point and `P` the sheaf represented by `Spec R[x]/(x² − 2)`, an étale `R`-scheme with no
  `R`-point because `2` is not a square modulo `5`, `P(S)` is empty while `P_s` is not: the
  separably closed residue field is needed for sections to be the stalk.

### 0.13 Ind-étale algebras and the properties of the henselization

An ind-étale `R`-algebra is Tau Ceti's `TauCeti.Algebra.IndEtale R S`
(`TauCeti/RingTheory/Etale/IndEtale.lean`): `S` is a small filtered colimit in `CommAlgCat R` of
étale `R`-algebras, with `R` and `S` in one universe (Stacks, Definition 61.7.1 (097I)), with
`IndEtale.of_isColimit`, `of_etale`, `of_equiv`, `flat` (Stacks, Lemma 10.39.3 (05UT)), `baseChange`,
`of_isLocalization`, `localization` and `TauCeti.Algebra.IndEtale.weaklyEtale` (flat with flat
multiplication map; `Etale/Weakly.lean`). The henselization of §0.12 is ind-étale over `R`
(`TauCeti.Henselization.indEtale`), hence flat, and faithfully flat when `I` lies in the Jacobson
radical (`TauCeti.Henselization.faithfullyFlat_of_le_jacobson`) (Stacks, Lemma 15.12.2 (0AGU)).
Prove *IndEtale.comp*: if `S` is ind-étale over `R` and `T` is ind-étale over `S`, then `T` is
ind-étale over `R` (Bhatt–Scholze 2014, Proposition 2.3.3 (4); by finite presentation, the
ind-étale algebras are the ind-objects of étale algebras). For the henselization `(R^h, I^h)` of a
pair prove *henselization_recognition*: let `S` be an ind-étale `R`-algebra such that `R/I → S/IS` is
bijective and `(S, IS)` is henselian; then the `R`-algebra map `R^h → S` given by Tau Ceti's
`existsUnique_lift` is an isomorphism (Clausen–Mathew–Morrow 2021, Remark 3.19, p. 22; flatness of `S`
is Tau Ceti's `IndEtale.flat` and is not a hypothesis). A route: ind-étaleness of `R → S` lifts the
composite `S → S/IS ≅ R/I → A/J` uniquely to `S → A` for every henselian pair `(A, J)` under
`(R, I)`, so `(S, IS)` has the universal property of `existsUnique_lift`;
*henselization_integral_base_change*: for an integral `R → R'`, the induced map
`R' ⊗_R R^h → R'^h`, with `R'^h` the henselization of `(R', IR')`, is an isomorphism (Stacks, Lemma
15.12.7 (0DYE), p. 1227); and *henselization_coprime_product*: for ideals `I_1, …, I_n` of `R` with
`I_i + I_j = R` for `i ≠ j`, the natural map from the henselization along `I_1 ∩ ⋯ ∩ I_n` to the
product of the henselizations along the `I_i` is an isomorphism (Lemma 15.12.8 (0H7Q), pp.
1227–1228). Prove *henselization_filtered_colimit*: henselization commutes with colimits of pairs
over a small filtered category, from the directed case, Tau Ceti's
`TauCeti.Henselization.directLimitEquiv` (Lemma 15.12.5 (0A04)). *Needs:* §0.12, §0.14
(*henselian_pair_permanence*, the integral case, for `R' ⊗_R R^h`); Tau Ceti
`TauCeti.Algebra.IndEtale`, `TauCeti.Henselization.indEtale`, `map`, `existsUnique_lift`,
`quotientBaseChangeEquiv`, `algEquivOfRadicalEq`, `directLimitEquiv`; Mathlib `CommAlgCat`,
`IsFiltered`, `Algebra.IsIntegral`.

**Checks.**
- `ℤ_{(5)}` is ind-étale over `ℤ` (a filtered colimit of
  localisations `ℤ[1/f]`), and so is `ℤ_{(5)}^h`, by *IndEtale.comp*. With `ℤ/5 → ℤ_{(5)}^h/5`
  bijective and `(ℤ_{(5)}^h, 5)` henselian, *henselization_recognition* identifies `ℤ_{(5)}^h` with
  the henselization of `(ℤ, (5))`.
- The henselian hypothesis of *henselization_recognition* cannot be dropped: for `(ℤ, (5))` and
  `S = ℤ`, `S` is ind-étale and `ℤ/5 → S/5S` is the identity, but `T² + 1` has the simple root `2`
  modulo `5` (its derivative `2T` is `4 ≠ 0` there) and no root in `ℤ`, so `(ℤ, 5ℤ)` is not
  henselian and `ℤ` is not the henselization of `(ℤ, (5))`.
- `ℤ/2` is not ind-étale over `ℤ`: it is not flat.
- `ℚ[T]` is not ind-étale over `ℚ`: its module of differentials is
  nonzero, while ind-étale algebras have `Ω = 0`.
- Integrality is needed in *henselization_integral_base_change*: for `R = ℤ_{(p)}`, `I = (p)` and
  `R' = R[T]`, the pair `(R^h[T], p)` is not henselian. `X² − X + pT` has the simple root `0` modulo
  `p` but no root in `R^h[T]`, since a root would give `(2X − 1)² = 1 − 4pT`, of odd degree in `T`.
  So `R' ⊗_R R^h = R^h[T]` is not `R'^h`.
- The henselization of `(ℤ, (6))` is `ℤ_{(2)}^h × ℤ_{(3)}^h` by *henselization_coprime_product*;
  along `(2) ∩ (4) = (4)`, where the ideals are not coprime, it is the local ring `ℤ_{(2)}^h`
  (Tau Ceti's `algEquivOfRadicalEq`), not a product.

### 0.14 Henselian pairs: characterisations, permanence, finite étale algebras, Elkik

Prove *henselian_pair_characterisations*: for an ideal `I ⊆ R` the following are equivalent:
`(R, I)` is henselian (Mathlib's `HenselianRing R I`); every `R`-algebra map from an étale `R`-algebra
to `R/I` lifts to `R`; for every finite `R`-algebra `S`, `S → S/IS` is bijective on idempotents; the
same for every integral `R`-algebra `S`; `I` lies in the Jacobson radical and every
`f = Tⁿ(T − 1) + a_n Tⁿ + ⋯ + a_1 T + a_0` with `a_i ∈ I` and `n ≥ 1` has a root in `1 + I`
(Stacks, Lemma 15.11.6 (09XI), pp. 1220–1221). The first two are equivalent by Tau Ceti's
`TauCeti.henselianRing_iff_forall_comp_surjective`, the lift being unique by
`TauCeti.HenselianRing.comp_bijective` (`TauCeti/RingTheory/Henselian/Section.lean`); and
`TauCeti.HenselianRing.bijOn_quotient_mk_isIdempotentElem` and
`TauCeti.HenselianRing.injOn_quotient_mk_map_isIdempotentElem` (`Idempotent.lean`) give, for `(R, I)`
henselian, bijectivity on idempotents for `S = R` and injectivity for every integral `S`. Prove
*henselian_pair_permanence*: for `(R, I)` henselian and `R → S` integral, `(S, IS)` is henselian
(Lemma 15.11.8 (09XK), p. 1222), and a colimit of henselian pairs over a small filtered category is
henselian, from the directed case `Ring.DirectLimit.henselianRing`; with Tau Ceti's cases of
quotients, arbitrary products, directed colimits (Lemma 15.11.13 (0FWT)), radicals and smaller ideals
(`RingHom.henselianRing_of_surjective` and the instance `Ideal.henselianRing_quotient`, the instance
`Ideal.henselianRing_pi` and `Ideal.henselianRing_pi_iff`, `Ring.DirectLimit.henselianRing`, the
instance `Ideal.henselianRing_radical` and `Ideal.henselianRing_radical_iff`,
`Ideal.henselianRing_of_le`) and Mathlib's `IsAdicComplete.henselianRing` for an `I`-adically
complete `R`, this is the permanence of henselian pairs (Stacks, Lemmas 15.11.2–15.11.4,
15.11.7–15.11.16). Permanence fails for non-filtered colimits: the coproduct `(ℤ_p ⊗_ℤ ℤ_p, p)` of
two copies of `(ℤ_p, (p))` is not henselian (Example 15.11.14 (0FWU)). Prove
*henselian_finiteEtale_equivalence*: for a henselian pair `(R, I)`, base change is an equivalence
from finite étale `R`-algebras to finite étale `R/I`-algebras (Stacks, Lemma 15.13.2 (09ZL),
p. 1229). Prove *henselian_local_finite_algebras*: for a henselian local ring `R`, every finite
`R`-algebra is a product of local rings, every quasi-finite `R`-algebra is a product of a finite
algebra and an algebra with empty closed fibre, and the three implications (8)⇒(10), (8)⇒(11),
(10)⇒(1) of Stacks, Lemma 10.153.3 (04GG), items (1), (8), (10), (11), (13), beyond what the pins
give: the section property `TauCeti.HenselianLocalRing.comp_bijective` and its relative form
`comp_bijective_of_algebra` (Lemma 10.153.11 (08HQ)), and over a strictly henselian local ring the
instance `TauCeti.IsFiniteEtaleSplit.of_henselianLocalRing` and
`Algebra.IsFiniteSplit.of_henselianLocalRing` (finite étale algebras split;
`TauCeti/RingTheory/Henselian/Etale.lean`). Prove *henselian_smooth_lifting* (Elkik): for a
henselian pair `(R, I)` and a smooth `R`-algebra `A`, every `R`-algebra map `A → R/I` lifts to
`A → R` (Stacks, Lemma 15.13.3 (0H74), p. 1229). *Needs:* §0.12; Tau Ceti
`TauCeti.henselianRing_iff_forall_comp_surjective`, `TauCeti.HenselianRing.comp_bijective`,
`TauCeti.HenselianRing.bijOn_quotient_mk_isIdempotentElem`,
`TauCeti.HenselianRing.injOn_quotient_mk_map_isIdempotentElem`,
`TauCeti.HenselianLocalRing.comp_bijective`, `comp_bijective_of_algebra`,
`TauCeti.IsFiniteEtaleSplit.of_henselianLocalRing`, `Algebra.IsFiniteSplit.of_henselianLocalRing`,
`RingHom.henselianRing_of_surjective`, `Ideal.henselianRing_quotient`, `Ideal.henselianRing_pi`,
`Ideal.henselianRing_pi_iff`, `Ring.DirectLimit.henselianRing`, `Ideal.henselianRing_radical`,
`Ideal.henselianRing_radical_iff`, `Ideal.henselianRing_of_le`; Mathlib `HenselianRing`,
`IsAdicComplete.henselianRing`, `Algebra.Etale`, `Algebra.Smooth`, `Module.Finite`, `IsLocalRing`.

### 0.15 Néron–Popescu desingularization

Prove `popescu_desingularization`: a regular ring map `R → S` (§0.21) between Noetherian rings
exhibits `S` as a filtered colimit of smooth `R`-algebras (Stacks, Theorem 16.12.1 (07GC)); and the
corollary `popescu_colimit_of_geometricallyRegular`: for a ring map `R → S` between Noetherian rings,
`S` is a filtered colimit of smooth `R`-algebras whenever `S` is flat over `R` and all fibres are
geometrically regular. *Needs:* §0.21; Mathlib
`Algebra.Smooth`, `IsFiltered`.

### 0.16 Catenary and universally catenary rings

Catenary and universally catenary rings are Tau Ceti's. The order-theoretic class
`TauCeti.Order.IsCatenary` (`TauCeti/Order/Catenary.lean:56`; fields `exists_length_le`, bounded
strict chains, and `length_eq_of_covBy`, saturated chains between two points of equal length; no
Noetherian, local or dimension hypothesis; `of_krullDimLE_one` `:143`) gives
`TauCeti.Excellence.IsCatenary R := Order.IsCatenary (PrimeSpectrum R)` (`TauCeti/RingTheory/Catenary.lean:56`;
Stacks, Definition 10.105.1 (00NI) with Lemma 10.105.2 (02IH)), with `RingEquiv.isCatenary` (`:82`),
`RingHom.isCatenary_of_surjective` (`:67`) and `Ideal.isCatenary_quotient` (`:93`, Lemma 10.105.7
(00NK)), `Submonoid.isCatenary_of_isLocalization` (`:106`, Lemma 10.105.4 (00NJ)) with the instance
`Submonoid.isCatenary_localization` (`:117`), `isCatenary_iff_forall_isMaximal` (`:155`, Lemma
10.105.6 (0AUN)) and `isCatenary_iff_forall_isPrime` (`:182`), `isCatenary_iff_forall_minimalPrimes`
(`:166`, Lemma 10.105.8 (0AUP)) and `isCatenary_iff_height_add_of_isNoetherianRing` (`:209`,
additivity of heights along chains; Topology, Lemma 5.11.6 (02I6), transported by Lemma 10.105.2
(02IH)).
`TauCeti.Excellence.IsUniversallyCatenary` (`TauCeti/RingTheory/UniversallyCatenary.lean:56`; Noetherian
with every finite-type algebra catenary, Definition 10.105.3 (00NL)) comes with
`isCatenary_of_finiteType` (`:72`), `of_essFiniteType` (`:92`), `isUniversallyCatenary_iff_mvPolynomial`
(`:105`), `RingHom.isUniversallyCatenary_of_surjective` (`:124`), `Ideal.isUniversallyCatenary_quotient`
(`:146`), `Submonoid.isUniversallyCatenary_of_isLocalization` (`:158`) with the instance
`Submonoid.isUniversallyCatenary_localization` (`:165`) and `isUniversallyCatenary_iff_forall_isMaximal`
(`:194`). A Noetherian ring all of whose
localisations at primes are Cohen–Macaulay is universally catenary:
`TauCeti.Excellence.isUniversallyCatenary_of_forall_isCohenMacaulay`
(`TauCeti/RingTheory/CohenMacaulay/Catenary.lean:141`; Lemma 10.105.9 (00NM)), whose hypothesis is
the field `isCohenMacaulay_localization` of `TauCeti.Ring.IsCohenMacaulay` (§0.17); in particular
Noetherian domains of dimension at most one are universally catenary
(`TauCeti.Excellence.isUniversallyCatenary_of_isDomain_of_krullDimLE_one`, `:151`), and so are
regular rings (the instance `IsRegularRing.isUniversallyCatenary`,
`TauCeti/RingTheory/RegularLocalRing/Catenary.lean:50`). Nothing of this
subsection remains to be built here; consumers cite these declarations, and the Checks below pin
their conventions.

Citations of *isCatenary_iff_of_isNoetherianRing*, *isCatenary_iff_forall_isMaximal*,
*isCatenary_iff_forall_minimalPrimes_quotient*, *Ring.IsUniversallyCatenary* and
*cohenMacaulay_universallyCatenary* to §0.16 resolve to `isCatenary_iff_height_add_of_isNoetherianRing`,
`isCatenary_iff_forall_isMaximal`, `isCatenary_iff_forall_minimalPrimes`,
`TauCeti.Excellence.IsUniversallyCatenary` and `isUniversallyCatenary_of_forall_isCohenMacaulay`;
citations of *Excellence.IsCatenary* resolve to `TauCeti.Excellence.IsCatenary`.

**Checks.**
- *IsCatenary.test_field*: every field is catenary (one prime).
- *IsCatenary.test_int*: `ℤ` is catenary: every saturated chain between `0` and `(p)` has length one.
- *IsCatenary.test_zero*: the zero ring is catenary (no primes).
- *IsUniversallyCatenary.test_field*, *test_int*: fields and `ℤ` are universally catenary.
- *IsUniversallyCatenary.test_dim_one_domain*: every Noetherian domain of dimension at most one is
  universally catenary: it is Cohen–Macaulay, and a Noetherian Cohen–Macaulay ring is universally
  catenary (Lemma 10.105.9 (00NM)).
- *IsCatenary.test_nagata*: the local domain `A[x]_{m'}` of §0.22, built from Nagata's local
  domain, is Noetherian and not catenary, so the predicate is not implied by Noetherianity.

### 0.17 Depth, Cohen–Macaulay modules and Serre's conditions

Depth is Mathlib's: `Ideal.depth I M` and `IsLocalRing.depth M` (`Mathlib/RingTheory/Depth/Basic.lean:73`,
`:78`), the least `n` with `Ext^n(R/I, M) ≠ 0`, so that the zero module has depth `⊤`; both are
cases of `ModuleCat.depth N M` (`:66`), over any commutative ring, with `ModuleCat.depth_eq_iff`,
`ModuleCat.depth_eq_top_iff` and `depth_eq_top_of_subsingleton` (`:124`, `:96`, `:102`). For `R`
Noetherian, `M` finite and `IM ≠ M`, Mathlib's `Ideal.depth_eq_sSup_length_isRegular` (`:337`) and,
for `I = m` and `M ≠ 0`, `IsLocalRing.depth_eq_sSup_length_isRegular` (`:369`) give the supremum of
the lengths of `M`-regular sequences in `I`, and `Ideal.depth_le_depth_of_le` (`:359`) makes depth
monotone in `I` (for `I ⊆ J` with `JM ≠ M`); the short-exact-sequence bounds of Lemma 10.72.6 (00LX)
are Mathlib's `ModuleCat.depth_min_snd_trd_add_one_le_fst_right`,
`ModuleCat.depth_min_snd_fst_sub_one_le_trd_right` and `ModuleCat.depth_min_fst_trd_le_snd_right`
(`:280`, `:301`, `:265`), over any commutative ring. Tau Ceti
identifies it with the supremum of lengths of weakly `M`-regular sequences in `I` for finite `M` over a
Noetherian ring (`Ideal.depth_eq_sSup_length_isWeaklyRegular`, `IsLocalRing.depth_eq_sSup_length_isWeaklyRegular`,
`TauCeti/RingTheory/Depth/WeaklyRegular.lean:119`, `:183`; Stacks, Definition 10.72.1 (00LI), Lemma
10.72.2 (0AUI)), and proves in `TauCeti/RingTheory/Depth/`: `IsLocalRing.depth_eq_top_iff`
(`WeaklyRegular.lean:173`), `depth_le_supportDim` (`Basic.lean:341`, nonzero finite `M` over a
Noetherian local ring; Lemma 10.72.3 (00LK)), `depth_eq_zero_iff_maximalIdeal_mem_associatedPrimes`
(`:470`), `depth_quotSMulTop_succ_eq_depth` (`:364`) and `depth_add_length_eq_depth_of_isRegular`
(`:399`, the same along an `M`-regular sequence), `depth_prod` and
`depth_eq_depth_self_of_free` (`:286`, `:297`), the three short-exact-sequence bounds
`depth_min_snd_trd_add_one_le_fst_of_exact`, `depth_min_snd_fst_sub_one_le_trd_of_exact`,
`depth_min_fst_trd_le_snd_of_exact` (`:247`, `:258`, `:269`; Lemma 10.72.6 (00LX)), with their
`Ideal.` forms over any commutative ring (`:204`, `:215`, `:225`), the linear-map forms of Mathlib's
`ModuleCat` bounds above, `depth_hom_ge`
(`:485`; More on Algebra, Lemma 15.24.10 (0AV5)), the localisation lemmas
`Ideal.depth_localizedModule_self`, `TauCeti.depth_localizedModule_eq_zero_iff` and
`TauCeti.one_le_depth_localizedModule_iff` (`:621`, `:637`, `:645`; the last two for `R` Noetherian,
not necessarily local: `depth M_p = 0` iff `p ∈ Ass M`), `depth_eq_iInf_localization_maximal`
(`Finite.lean:132`; Lemma 10.72.11 (0AUK)), `depth_tensorProduct_eq_add_of_flat` and
`depth_eq_add_of_flat` (`Flat.lean:148`, `:186`; Lemma 10.163.2 (0337)), and `LinearMap.bijective_of_depth`
(`Bijectivity.lean:120`; Lemma 15.24.13 (0AV8), for arbitrary `M`, `N` over a Noetherian ring:
the finiteness hypothesis on `M` there is not needed), with `LinearMap.injective_of_forall_localization`
(`TauCeti/RingTheory/Ideal/AssociatedPrime/Injectivity.lean:112`; Lemma 15.24.12 (0AV7)). Here and
below the depth of a localisation `M_p` is `IsLocalRing.depth` of `LocalizedModule p.primeCompl M`
over `Localization.AtPrime p`.

Cohen–Macaulay modules and rings are Tau Ceti's: `Module.IsCohenMacaulay R M`
(`TauCeti/RingTheory/CohenMacaulay/Basic.lean:67`; over a local ring, `M = 0` or
`depth M = dim Supp M`, Definition 10.103.1 (00N3); for a nonzero finite module over a Noetherian
local ring, `dim Supp M ≤ depth M` suffices, `Module.isCohenMacaulay_iff_supportDim_le_depth`,
`:95`) and `TauCeti.Ring.IsCohenMacaulay R`
(`CohenMacaulay/Ring.lean:40`; Noetherian with every `R_p` Cohen–Macaulay, Definition 10.103.12
(0AAH)), with `isCohenMacaulay_iff_of_isLocalRing` (`Ring.lean:68`), `isCohenMacaulay_iff_forall_isMaximal`
(`:84`), `IsCohenMacaulay.of_isRegularRing` (`:126`), the instance
`TauCeti.Ring.IsCohenMacaulay.localization` and `IsCohenMacaulay.of_isLocalization` (`:121`,
`:113`; localisations of Cohen–Macaulay rings), `IsCohenMacaulay.of_krullDimLE_zero`
(`:131`), `RingEquiv.isCohenMacaulay` (`:99`), `Module.IsCohenMacaulay.localizedModule`
(`Localization.lean:103`; Lemma 10.103.11 (0AAG)), `isCohenMacaulay_quotSMulTop_iff` and
`isCohenMacaulay_quotient_ofList_smul_iff` (`Basic.lean:176`, `:187`; Lemma 10.103.5 (0C6G)),
`Module.isCohenMacaulay_of_krullDimLE_zero` and
`Module.isCohenMacaulay_self_of_isDomain_of_krullDimLE_one` (`Basic.lean:197`, `:245`),
`IsCohenMacaulay.ringKrullDim_quotient_eq_supportDim` and `.associatedPrimes_eq_minimalPrimes`
(`:208`, `:219`; Lemma 10.103.7 (0BUS)),
`Module.IsCohenMacaulay.isRegular_iff_supportDim_add_length_eq_supportDim` and
`Module.IsCohenMacaulay.isRegular_of_le_radical` (`RegularSequence.lean:158`, `:187`: a sequence in
`m` is regular on a nonzero finite Cohen–Macaulay `M` iff it lowers `dim Supp M` by its length, so
systems of parameters are regular; Proposition 10.103.4 (00N6)),
`IsCohenMacaulay.height_add_ringKrullDim_quotient`
(`Height.lean:100`; Lemma 10.103.10 (0AAF)), `TauCeti.Excellence.length_eq_height_of_forall_isCohenMacaulay`
(`Catenary.lean:124`; Lemma 10.103.9 (0AAE)), `Module.isCohenMacaulay_self_iff_of_flat`
(`Flat.lean:74`: for a flat local homomorphism `R → S` of Noetherian local rings, `S` is
Cohen–Macaulay iff `R` and `S ⧸ m_R S` are; Lemma 10.163.3 (045J)) and
`Polynomial.isCohenMacaulay_localization_atPrime`, `MvPolynomial.isCohenMacaulay_localization_atPrime`
(`Flat.lean:158`, `:173`; Lemma 10.103.13 (0AAI)). For a Noetherian Cohen–Macaulay ring that is not
local, the local results apply in its localisations; they impose no common dimension on its
components (Check *cohenMacaulay_product_dimensions*). Serre's conditions are Tau Ceti's
`Module.SatisfiesSerreS n R M`
(`TauCeti/RingTheory/SerreCondition/Basic.lean:87`; `depth M_p ≥ min(n, dim Supp M_p)` at every prime,
compared in `WithBot ℕ∞`, so that `depth 0 = ⊤` and `dim ∅ = ⊥` make primes outside the support
impose nothing; Definition 10.157.1 (031P)) and `Ring.SatisfiesSerreR n R` (`:214`; every prime of
height `≤ n` lies in `TauCeti.Excellence.regularLocus R`, that is `R_p` is regular,
`satisfiesSerreR_iff` `:220`), with `satisfiesSerreS_zero`
(`:104`), `satisfiesSerreS_of_subsingleton` (`:109`), `SatisfiesSerreS.mono` (`:114`),
`forall_satisfiesSerreS_iff_forall_isCohenMacaulay` (`:120`) and
`Module.IsCohenMacaulay.satisfiesSerreS` (`:138`),
`satisfiesSerreS_one_iff` (`:146`; for finite `M` over a Noetherian ring, `(S_1)` iff `Ass M` is the
set of minimal primes of `Ann M`; Lemma 10.157.2 (031Q)), `satisfiesSerreS_self_iff` (`:169`),
`SatisfiesSerreS.localization_self` (`:175`), `SatisfiesSerreR.mono` and
`SatisfiesSerreR.localization` (`:226`, `:232`), `IsRegularRing.satisfiesSerreR`,
`IsRegularRing.satisfiesSerreS` and `IsReduced.satisfiesSerreR_zero` (`:246`, `:252`, `:258`) and
`TauCeti.isReduced_iff_satisfiesSerreR_zero_and_satisfiesSerreS_one`
(`:273`; Lemma 10.157.3 (031R)), all in `SerreCondition/Basic.lean`, and
`TauCeti.Ring.isCohenMacaulay_iff_forall_satisfiesSerreS` (`TauCeti/RingTheory/CohenMacaulay/Ring.lean:59`).
Serre's normality criterion is in `TauCeti/RingTheory/SerreCondition/Normal.lean` and is consumed in
§4.13.

Prove what Tau Ceti lacks. *depth_localization_le*: for a finite module `M` over a Noetherian local
ring `R` and a prime `p`, `depth M_p + dim(R/p) ≥ depth M` (Stacks, Lemma 10.72.10 (0FCC), p. 607).
*SatisfiesSerreS.localization*: for a finite module `M` over a Noetherian ring satisfying `(S_n)` and a
prime `p`, the `R_p`-module `M_p` satisfies `(S_n)` (immediate from Definition 10.157.1 (031P): the
localisations of `M_p` at primes are localisations of `M`; Tau Ceti has the case `M = R`). Prove
`satisfiesSerreS_two_iff_hartogs` (used by §0.6: for a finite `M` over a Noetherian `R` with
`Supp M = Spec R` and satisfying `(S_1)`, `M` satisfies `(S_2)` iff for every closed `Z ⊆ Spec R`
all of whose points have height `≥ 2` the restriction `M → Γ(Spec R ∖ Z, M~)` is bijective; nonzero
torsion-free modules over a Noetherian domain, the case §0.6 uses, satisfy both hypotheses. The
support hypothesis excludes `M = R/(x)` over `R = k[x, y, z]`, which is `(S_2)` with depth `1` at
`(x, y)` because `(x, y)` has height two in `Spec R` but height one in `Supp M = V(x)`, and `(S_1)`
excludes `R = M = k[x, y]/(x², xy)`, whose embedded prime `(x, y)` has height one and so lies in no
closed set of codimension `≥ 2`. Forwards, `(S_2)` and `Supp M = Spec R` give depth `≥ 2` at the
points of `Z`, so sections extend across it by Divisors, Lemma 31.5.11 (0E9I); conversely, for `p`
of height `≥ 2` take `Z = V(p)`: the exact sequence
`0 → H^0_Z(M) → M → Γ(Spec R ∖ Z, M~) → H^1_Z(M) → 0` of Local Cohomology, Lemma 51.2.2 (0DWR),
gives `H^0_Z(M) = H^1_Z(M) = 0`, and localising at `p` and reading depth as the first non-vanishing
local cohomology, Dualizing Complexes, Lemma 47.11.1 (0AVZ), gives `depth M_p ≥ 2`, while primes of
height `≤ 1` are covered by `(S_1)`). *Needs:* Tau Ceti `TauCeti/RingTheory/Depth/`, `TauCeti/RingTheory/CohenMacaulay/`,
`TauCeti/RingTheory/SerreCondition/`, and for the Hartogs direction
`TauCeti.AlgebraicGeometry.tilde_toOpen_bijective_of_two_le_depth`
(`TauCeti/AlgebraicGeometry/Modules/Tilde/Hartogs.lean:237`); Mathlib `Ideal.depth`, `IsLocalRing.depth`,
`localCohomology`, `associatedPrimes`, `LocalizedModule`, `Module.supportDim`, `Ideal.height`.

Citations of *Module.depth* and *IsLocalRing.depth* to §0.17 resolve to Mathlib's `Ideal.depth` and
`IsLocalRing.depth`; of *depth_le_supportDim*, *depth_quotSMulTop*, *depth_hom_ge*,
*depth_eq_iInf_localization_maximal*, *depth_eq_add_of_flat* and *depth_of_flat_baseChange* to
`IsLocalRing.depth_le_supportDim`, `IsLocalRing.depth_quotSMulTop_succ_eq_depth`,
`IsLocalRing.depth_hom_ge`, `IsLocalRing.depth_eq_iInf_localization_maximal`,
`IsLocalRing.depth_eq_add_of_flat` and `IsLocalRing.depth_tensorProduct_eq_add_of_flat`; of
*depth_shortExact* to the three `depth_min_*` bounds above; of *injective_of_forall_localization* and
*bijective_of_depth* to `LinearMap.injective_of_forall_localization` and
`LinearMap.bijective_of_depth`; of *Module.IsCohenMacaulay*, *Ring.IsCohenMacaulay* and
*Ring.IsCohenMacaulay.of_isRegularRing* to `Module.IsCohenMacaulay`, `TauCeti.Ring.IsCohenMacaulay`
and `TauCeti.Ring.IsCohenMacaulay.of_isRegularRing`; of *isCohenMacaulay_quotSMulTop_iff*,
*IsCohenMacaulay.of_regularSequence*, *IsCohenMacaulay.localization*, *IsCohenMacaulay.unmixed*,
*IsCohenMacaulay.height_add_dim* and *IsCohenMacaulay.polynomial* to
`Module.isCohenMacaulay_quotSMulTop_iff`, `Module.isCohenMacaulay_quotient_ofList_smul_iff`,
`Module.IsCohenMacaulay.localizedModule`, `Module.IsCohenMacaulay.associatedPrimes_eq_minimalPrimes`,
`Module.IsCohenMacaulay.height_add_ringKrullDim_quotient` and
`Polynomial.isCohenMacaulay_localization_atPrime`; and of
*isCohenMacaulay_iff_forall_satisfiesSerreS*, *Module.SatisfiesSerreS*, *Ring.SatisfiesSerreR* and
*isReduced_iff_R0_S1* to `TauCeti.Ring.isCohenMacaulay_iff_forall_satisfiesSerreS`,
`Module.SatisfiesSerreS`, `Ring.SatisfiesSerreR` and
`TauCeti.isReduced_iff_satisfiesSerreR_zero_and_satisfiesSerreS_one`.

**Checks.**
- *IsLocalRing.depth.test_residueField*: for a Noetherian local ring `R` of positive dimension,
  `depth κ = 0`.
- *IsLocalRing.depth.test_zero*: the zero module has depth `⊤`; a definition built on "regular
  sequences of maximal length" rather than the vanishing of `Ext` would give `0`. Its support
  dimension is `⊥`, so it is excluded from `depth_le_supportDim`.
- *IsLocalRing.depth.test_dvr*: a discrete valuation ring has depth `1` over itself.
- *cohenMacaulay_product_dimensions*: `R = k × k[t]` is regular and Cohen–Macaulay as a ring, but
  its minimal primes have quotient dimensions `0` and `1`. For `p = 0 × k[t]`,
  `height p + dim(R/p) = 0 < dim R = 1`; the two components have maximal chains of lengths `0` and
  `1`. Thus the local dimension conclusions do not hold globally.
- *cohenMacaulay_regular_local_dimensions*: in `R = k[x,y]_(x,y)`, depth is `2`, the only
  associated prime is `(0)`, `height(x) + dim(R/(x)) = 1 + 1 = 2`, and every maximal prime chain
  has length `2`.
- *Ring.IsCohenMacaulay.test_field*: every field is Cohen–Macaulay.
- *Module.IsCohenMacaulay.test_zero*: the zero module is Cohen–Macaulay over every local ring.
- *Ring.IsCohenMacaulay.test_proper_support*: `k[x]/(x)` is Cohen–Macaulay over itself (a field) and
  over `k[x]_{(x)}` as a module (depth `0 = dim Supp`).
- *Module.SatisfiesSerreS.test_zero*: the zero module satisfies `(S_n)` for every `n`.
- *Ring.SatisfiesSerreS.test_plane_and_line*: `k[[x, y, z]]/(xz, yz)` satisfies `(S_1)` (no embedded
  primes) and not `(S_2)` (at the maximal ideal the depth is `1` and the dimension `2`).
- *Ring.SatisfiesSerreS.test_embedded_point*: `k[x, y]/(x², xy)` does not satisfy `(S_1)`: the
  origin is an embedded prime, so the condition of `satisfiesSerreS_one_iff` fails.
- *Ring.IsCohenMacaulay.test_not_cm*: `k[x, y]/(x², xy)` is not Cohen–Macaulay, by the previous
  check and `isCohenMacaulay_iff_forall_satisfiesSerreS`.
- *bijective_of_depth.test_maximal_ideal*: for `R = k[x, y]` and the inclusion `𝔪 = (x, y) → R`,
  the map is bijective at every prime other than `𝔪`, and `depth 𝔪_𝔪 = 1`; it is not surjective,
  so the bound `2` in `LinearMap.bijective_of_depth` cannot be lowered to `1`.
- *depth_hom_ge.test_dual_maximal*: for `R = k[x, y]_{(x, y)}`, `Hom_R(𝔪, R) = R`, of depth `2`, as
  `depth_hom_ge` predicts from `depth R = 2`.
- *depth_eq_add_of_flat.test_polynomial*: for `R = k[x]_{(x)}` and `S = k[x, y]_{(x, y)}`,
  `depth S = 2 = depth R + depth (S ⧸ x S)`.
- *depth_localization_le* for `R = M = k[x, y]_{(x, y)}` and `p = (x)`: `R_p` is a discrete valuation
  ring, so `depth M_p + dim(R/p) = 1 + 1 = 2 = depth M`; without the term `dim(R/p)` the inequality
  `1 ≥ 2` would fail. For `M = R/(x)` and `p = (y)`, `M_p = 0` has depth `⊤`.
- `satisfiesSerreS_two_iff_hartogs` for `R = M = k[x, y]`: `(S_2)` holds and
  `k[x, y] → Γ(𝔸² ∖ {0}, O)` is bijective. For `M = 𝔪 = (x, y)`, `(S_1)` holds and
  `Supp M = Spec R`, `depth 𝔪_𝔪 = 1` so `(S_2)` fails, and `𝔪 → Γ(𝔸² ∖ {0}, 𝔪~) = k[x, y]` is not
  surjective. For `R = M = k[x, y]/(x², xy)` the restriction to the complement of the origin is not
  injective (`x` restricts to zero), and `(S_1)` fails.
- For `R = M = k[x, y, z]/(xz, yz)` (a plane and a line through the origin), `(S_1)` holds, the
  origin has height `2`, and `(S_2)` fails there; correspondingly the section equal to `1` on the
  punctured plane and `0` on the punctured line is an idempotent of `Γ(Spec R ∖ {0}, O)` that is not
  in `R`.
- *SatisfiesSerreS.localization* is consistent with failure: `M = R ⊕ R/(x)` over `R = k[x, y]` has
  the embedded prime `(x)` and fails `(S_1)`, and so does the `R_p`-module `M_p = R_p ⊕ κ(p)` at
  `p = (x)` (depth `0`, dimension `1`). For `M = 0` every `M_p` satisfies every `(S_n)`.

### 0.18 Scheme-theoretic support and Cohen–Macaulay schemes

Prove `coherent_scheme_support`: for a finite-type quasi-coherent `F` on `X`, the support is closed,
the annihilator ideal sheaf `Ann(F)` is quasi-coherent with the same support as `F`, and the
scheme-theoretic support `V(Ann F)` is the smallest closed subscheme `Z` such that `F` is the
pushforward of a quasi-coherent module on `Z`
(Stacks, Lemmas 29.5.1 (056I), 29.5.3 (056J), 29.5.4 (05JU), Definition 29.5.5 (05JV)); the
annihilator ideal sheaf of a finite quasi-coherent module and its support are Tau Ceti's
`AlgebraicGeometry.Scheme.Modules.annihilator` and `mem_support_annihilator_iff`
(`TauCeti/AlgebraicGeometry/Modules/Annihilator.lean:73`, `:114`; its finiteness hypothesis asks
the sections over affine opens to be finitely generated, and a point lies in the support iff the
fibre of `F` there is nonzero), with `annihilator_ideal` (`:86`, over an affine open the
annihilator of the sections), `support_annihilator` (`:92`, the same support as the zeroth Fitting
ideal sheaf) and `annihilator_Spec` (`:159`), and the minimality of `V(Ann F)` is
the target. Cohen–Macaulay schemes are Tau Ceti's, in `TauCeti/AlgebraicGeometry/Scheme/CohenMacaulay.lean`
(namespace `AlgebraicGeometry.Scheme`): `Modules.IsCohenMacaulay F` (`:73`, stalkwise
`Module.IsCohenMacaulay`; coherence of `F` and local Noetherianity of `X` are hypotheses of the
theorems, not of the predicate) and the class `IsCohenMacaulay X` (`:87`, locally Noetherian with
Cohen–Macaulay local rings; Stacks, Definition 28.8.1 (02IO)), with `isCohenMacaulay_iff_forall_stalk`
(`:95`), `isCohenMacaulay_iff_isCohenMacaulay_unit` (`:102`, locally Noetherian with `O_X` a
Cohen–Macaulay module), `IsCohenMacaulay.of_isOpenImmersion` (`:121`), `isCohenMacaulay_iff_openCover`
(`:132`), `isCohenMacaulay_iff_forall_affineOpens`
(`:156`), `isCohenMacaulay_iff_forall_satisfiesSerreS` (`:183`), `isCohenMacaulay_Spec_iff` (`:193`,
agreement with Tau Ceti's `TauCeti.Ring.IsCohenMacaulay` of §0.17) and `IsCohenMacaulay.of_isRegular`
(`:211`); over a field, `AlgebraicGeometry.Scheme.Hom.isCohenMacaulay_of_syntomic_of_field` and
`AlgebraicGeometry.Scheme.Hom.isCohenMacaulay_pullback_of_syntomic`
(`TauCeti/AlgebraicGeometry/Morphisms/Syntomic/CohenMacaulay.lean:41`, `:66`: a scheme syntomic of
fixed relative dimension over a field, and so every field-valued fibre of a syntomic morphism of
fixed relative dimension, is Cohen–Macaulay). Prove *IsCohenMacaulay.of_smooth*: a scheme smooth
over a Cohen–Macaulay scheme is
Cohen–Macaulay (Stacks, Lemma 10.163.4 (0339) for every `(S_k)`, on affine charts: the map is flat
with regular, hence Cohen–Macaulay, fibres; pointwise, for `x` over `y` the map `O_{Y,y} → O_{X,x}`
is a flat local homomorphism with regular closed fibre, so §0.17's
`Module.isCohenMacaulay_self_iff_of_flat` applies, Lemma 10.163.3 (045J)). *Needs:* Tau Ceti
`TauCeti/AlgebraicGeometry/Scheme/CohenMacaulay.lean`,
`TauCeti/AlgebraicGeometry/Modules/Annihilator.lean`, `IsLocalRing.depth_eq_add_of_flat`; Mathlib
`IsLocallyNoetherian`, `Smooth`, `IsAffineOpen.isLocalization_stalk`, `Scheme.IdealSheafData`.

Citations of *isCohenMacaulay_iff_stalks*, *isCohenMacaulay_iff_affineOpens* and
*IsCohenMacaulay.regular* to §0.18 resolve to `isCohenMacaulay_iff_forall_stalk`,
`isCohenMacaulay_iff_forall_affineOpens` and `IsCohenMacaulay.of_isRegular`; citations of
*Scheme.IsCohenMacaulay* and *Scheme.Modules.IsCohenMacaulay* resolve to
`AlgebraicGeometry.Scheme.IsCohenMacaulay` and `AlgebraicGeometry.Scheme.Modules.IsCohenMacaulay`.

**Checks.**
- `Spec k` is Cohen–Macaulay.
- `Spec k[x, y]` is Cohen–Macaulay.
- On `Spec k[x, y]` the coherent module
  associated to `k[x, y]/(x, y)` is Cohen–Macaulay (depth `0`, support a point), while
  `k[x, y]/(x², xy)` is not.
- `Spec k[x, y, z]/(xz, yz)` is not Cohen–Macaulay (by §0.17's `(S_2)` failure).
- *coherent_scheme_support.test_nilpotent*: on `Spec k[x]`, the module `k[x]/(x²)` has support the
  origin and scheme-theoretic support `Spec k[x]/(x²)`, not the reduced point: the smallest closed
  subscheme carrying it is nonreduced.

### 0.19 CM- and `(S_n)`-quasi-excellence

For a Noetherian local ring `(A, m)` with completion `Â = AdicCompletion m A`, the formal fibres of
`A` are the rings `Â ⊗_A κ(p) = Ideal.Fiber p Â` over the primes `p` of `A` (taken at every prime,
not only at `m`). Define `Scheme.IsCMQuasiExcellent X` for a locally Noetherian `X`: every formal
fibre of every local ring `O_{X,x}` is Cohen–Macaulay, and every integral closed subscheme of `X`
has a nonempty Cohen–Macaulay open subscheme; `Scheme.IsCMExcellent X`: moreover `X` is universally
catenary; `Scheme.IsSnQuasiExcellent n X`: the same with `(S_n)` in place of Cohen–Macaulay
(Česnavičius 2021, Definition 1.2, p. 2, for the first two; §2.10, p. 7, for the third). API:
`isLocallyNoetherian`, `isCohenMacaulay_formalFibre`, `exists_isCohenMacaulay_open`,
`isSnQuasiExcellent_of_isCMQuasiExcellent`, `isCMQuasiExcellent_iff_of_openCover`,
`IsCMQuasiExcellent.of_finiteType`. Prove `quasiExcellent_cm_sn`: quasi-excellent schemes (§0.21)
are CM- and `(S_n)`-quasi-excellent for every `n` (Česnavičius 2021, Example 1.3 (p. 2), §2.10 (p.
7)). *Needs:* §0.16, §0.17, §0.18, §0.21; Mathlib `AdicCompletion`, `IsLocalRing.maximalIdeal`,
`Ideal.Fiber`.

**Checks.**
- `Spec k` is CM-excellent.
- The empty scheme is CM-excellent and `(S_n)`-quasi-excellent for every
  `n`.
- `(S_0)`-quasi-excellence is equivalent to local Noetherianity.
- Nonreducedness does not exclude Cohen–Macaulay formal fibres: `k[ε]/(ε²)` is zero-dimensional
  and Cohen–Macaulay. A negative test must exhibit failure of depth, not merely a nilpotent.

### 0.20 Japanese and Nagata rings

Japanese and Nagata rings are Tau Ceti's (namespace `TauCeti.Ring`): `IsN1`
(`TauCeti/RingTheory/Japanese.lean:118`, the integral closure in `FractionRing R` is finite),
`IsJapanese` (`:125`, N-2: for every finite extension `L` of the fraction field, inseparable ones
included, the integral closure in `L` is finite; Stacks, Definition 10.161.1 (032F)),
`IsUniversallyJapanese` (`TauCeti/RingTheory/UniversallyJapanese.lean:67`, every domain of finite
type over `R` is Japanese; unlike `IsNagata` it has no Noetherian clause) and `IsNagata`
(`TauCeti/RingTheory/Nagata.lean:65`, Noetherian with every `R/p` Japanese; Definition 10.162.1
(032R)). Their API there: `TauCeti.Ring.IsJapanese.isN1` (`Japanese.lean:205`), `IsJapanese.of_field`
(`:210`), N-1 iff N-2 (`isJapanese_iff_isN1`, `:320`,
Noetherian with perfect fraction field, which covers characteristic zero; Lemma 10.161.11 (032M)),
the purely inseparable test (`isJapanese_iff_isPurelyInseparable`, `:359`, with the one-way
`IsJapanese.of_isPurelyInseparable`, `:329`; Lemma 10.161.12 (032N)), integrally closed Noetherian
domains with perfect fraction field are N-2 (the instance `IsJapanese.of_isIntegrallyClosed`, `:221`),
the integral closure of a Noetherian N-1 domain in a finite separable extension of its fraction
field is finite (`finite_integralClosure_of_isSeparable`, `:268`; Lemma 10.161.8 (032L)),
`IsN1.of_isIntegrallyClosed` (`:148`), localisation (`isN1_of_isLocalization`,
`isJapanese_of_isLocalization`, `:367`, `:375`, Lemma 10.161.3 (032G)), finite extension domains
(`IsJapanese.of_finite`, `:228`, with injective structure map and no Noetherian hypothesis; Lemma
10.161.5 (032I) in its finite case), locality on `Spec R` (`IsN1.of_span_eq_top`,
`IsJapanese.of_span_eq_top`, `:390`, `:405`; Lemma 10.161.4 (032H)), the N-1 local criterion
`isN1_iff_exists_isIntegrallyClosed_localization_away_and_isN1_localization_atPrime` (`:629`, Lemma
10.161.15 (0333)), the instances `TauCeti.Ring.IsJapanese.polynomial` and
`TauCeti.Ring.IsJapanese.mvPolynomial` (`TauCeti/RingTheory/IntegralClosure/MvPolynomial.lean:82`, `:73`,
finitely many variables over a Noetherian Japanese domain;
Lemma 10.161.13 (032O)); finite algebras, quotients, fields and localisations of Nagata rings are Nagata
(`IsNagata.of_finite`, `IsNagata.quotient`, `IsNagata.of_field`, `IsNagata.of_isLocalization` with the
instance `IsNagata.localization`; `Nagata.lean:76`, `:86`, `:109`, `:124`, `:137`; finite algebras,
hence quotients, by Lemma 10.162.5 (032T),
localisations by Lemma 10.162.6 (032U), fields from Definition 10.162.1 (032R), the integral closure
of a field in a finite extension being that extension), Noetherian rings of dimension zero are Nagata
(`IsNagata.of_krullDimLE_zero`, `:102`), being Nagata is local on `Spec R`
(`TauCeti.Ring.isNagata_iff_of_span_eq_top`, `:171`, Lemmas 032U, 032V), and a Noetherian domain
of dimension `≤ 1` is Nagata iff it is Japanese (`TauCeti.Ring.isNagata_iff_isJapanese`, `:178`,
with `IsNagata.of_isJapanese`, `:113`; Example 10.162.17 (09E1) for discrete valuation rings);
`IsUniversallyJapanese.isNagata` (`UniversallyJapanese.lean:112`, the direction "universally
Japanese and Noetherian implies Nagata" of Proposition 10.162.15 (0334)),
`IsUniversallyJapanese.of_finiteType` (`:95`, Lemma 10.162.4 (032S)), the instance
`IsUniversallyJapanese.of_field` (`:126`, Proposition 10.162.16 (0335), part (1)),
`IsUniversallyJapanese.of_forall_isIdempotentElem` (`:140`, rings all of whose elements are
idempotent) and
`IsUniversallyJapanese.isNagata_of_finiteType` (`:117`, a finite-type algebra over a Noetherian
universally Japanese ring, for instance over a field, is Nagata); and the normalisation statement
`TauCeti.AlgebraicGeometry.isFinite_fromNormalization_of_isJapanese`
(`TauCeti/AlgebraicGeometry/Normalization/Finite.lean:120`; Lemma 29.54.14 (0AVK)), which applies to
an integral Nagata `X` because the sections over its nonempty affine opens are Nagata domains, and
these are Japanese (`TauCeti.Ring.IsNagata.isJapanese`, `Nagata.lean:97`).

`Suggested.lean` states the complete local case on Tau Ceti's predicates.
Prove `Ring.IsJapanese.of_complete_local` (a complete Noetherian local domain is
`TauCeti.Ring.IsJapanese`) and `Ring.IsNagata.of_complete_local` (a complete Noetherian local ring
is `TauCeti.Ring.IsNagata`) (Stacks, Lemma
10.162.8 (032W)); these two are the suppliers of finite normalisation in inseparable extensions used
by IntegralHeckeAndGaloisDeterminants. Prove *isNagata_iff_isUniversallyJapanese* (for Noetherian
`R`, the remaining direction "Nagata implies universally Japanese" of Proposition 10.162.15 (0334)),
*IsNagata.of_finiteType* (a finite-type algebra over a Nagata ring is Nagata; item (2) there, with
the pinned `IsUniversallyJapanese.of_finiteType`, and with *IsNagata.polynomial* as its case
`R[x]`), *IsJapanese.of_quasiFinite_extension* (a quasi-finite extension domain of a Noetherian
N-2 domain is N-2; Lemma 10.161.5 (032I)),
*IsNagata.integralClosure_finite* (for `R` Nagata and `R → S` essentially of finite type with `S`
reduced, the integral closure of `R` in `S` is finite over `R`; Lemma 10.162.2 (03GH)) and
*IsNagata.not_nonJapaneseDVR* (a discrete valuation ring is Nagata iff it is N-2, so the
non-Japanese discrete valuation ring of §0.22 is not Nagata; Example 10.162.17 (09E1); immediate
from `TauCeti.Ring.isNagata_iff_isJapanese`). Prove
`Excellence.IsQuasiExcellentRing.isNagata`: quasi-excellent rings are Nagata (Stacks, Lemma 15.53.5
(07QV)). *Needs:* Tau Ceti `TauCeti/RingTheory/Japanese.lean`, `Nagata.lean`,
`UniversallyJapanese.lean`, `TauCeti.IsIntegralClosure.finite_mvPolynomial_of_isPurelyInseparable`,
`finite_of_injective`; Mathlib `integralClosure`, `IsIntegralClosure`, `FractionRing`,
`IsPurelyInseparable`, `Module.Finite`, `Algebra.FiniteType`, `IsNoetherianRing`, `IsAdicComplete`.

**Checks.**
- Fields and `ℤ` are N-2.
- Every integrally closed domain is N-1 (closure equals `R`).
- The DVR of §0.22 is N-1 (integrally closed) and not N-2, so by
  `TauCeti.Ring.isNagata_iff_isJapanese` it is not Nagata although it is Noetherian: a predicate
  that asked only Noetherianity and N-1 would accept it.
- Fields and `ℤ` are Nagata (`ℤ/p` is a field for `p ≠ 0`).
- The zero ring is Nagata: Noetherian with no primes.
- The polynomial ring `MvPolynomial ℕ ℚ` in countably many
  variables is not Nagata, because it is not Noetherian.
- write `E` for the subring of eventually
  constant `𝔽₂`-valued sequences from §0.10. It is universally Japanese but not Noetherian,
  hence not Nagata. Indeed, `e² = e` for every `e ∈ E`, so a unital map from `E` to a domain
  `D` has image exactly `𝔽₂`: the only idempotents in a domain are `0` and `1`. If `D` is
  finite type over `E`, the same generators make it finite type over `𝔽₂`. It is therefore
  Nagata and Japanese by [Stacks, Proposition 10.162.16
  (0335)](https://stacks.math.columbia.edu/tag/0335). The ideal of finitely supported
  sequences is not finitely generated, as in §0.10, which proves the non-Noetherian claim.
- For any field `k`, put
  `P = k[x_i | i ∈ ℕ]`, `T = k[t_i | i ∈ ℕ]` and `R = k[t_i², t_i³ | i ∈ ℕ] ⊆ T`.
  The map `P → R` taking `x_{2i}` to `t_i²` and `x_{2i+1}` to `t_i³` is surjective, so
  `R` is a finite-type domain algebra over `P`. Its normalisation is `T`, which is not
  finite over `R`; thus `R` is not N-1 or Japanese, and `P` is not universally Japanese
  ([Stacks, Definitions 10.161.1 (032F)](https://stacks.math.columbia.edu/tag/032F)
  and [10.162.1 (032R)](https://stacks.math.columbia.edu/tag/032R)). To identify the
  normalisation, use `t_i = t_i³/t_i²` to identify the fraction fields and the monic
  equation `Z² − t_i²` to see that each `t_i` is integral over `R`. The ring `T` is
  integrally closed: a fraction and an integral equation over `T` involve finitely many
  variables, where the polynomial ring over `k` is integrally closed. Hence the elements
  of the common fraction field integral over `R` are exactly `T`. If finitely many
  polynomials generated `T` as an `R`-module, choose `j` outside all their variable
  supports and set every `t_i` with `i ≠ j` to zero. Their images would be scalars and
  the image of `R` would be `k[t_j², t_j³]`, forcing `t_j` into that subring. Its elements
  have zero coefficient of degree one, a contradiction. The quotient map is finite type
  regardless of whether its kernel is finitely generated. Writing `P` as a union of
  finite-variable polynomial rings therefore does not establish universal Japanese-ness:
  [Stacks, Lemma 10.162.4 (032S)](https://stacks.math.columbia.edu/tag/032S) gives stability
  under finite-type algebras, not arbitrary filtered unions.
- For a field `k` and `r ∈ ℕ`, let
  `R_r = k[t_1², t_1³, …, t_r², t_r³] ⊆ T_r = k[t_1, …, t_r]`. The same fraction-field
  and integrality calculation identifies `T_r` as the normalisation of `R_r`. It is
  generated over `R_r` by the `2^r` monomials `∏_{i=1}^r t_i^{ε_i}`, with each
  `ε_i ∈ {0, 1}`: remove even powers from each exponent into the coefficient ring.
  At `r = 0` both rings are `k` and the generating family is `{1}`; at `r = 1` it is
  `{1, t_1}`. Thus `R_r` is N-1, and it is also Japanese since it is finite type over
  `k` (Stacks, Proposition 10.162.16 (0335)). The countable case fails because no single
  finite family generates its normalisation.

*Lean:* `Ring.IsJapanese.of_complete_local`, `Ring.IsNagata.of_complete_local` (on Tau Ceti's
`TauCeti.Ring.IsJapanese` and `TauCeti.Ring.IsNagata`);
`Excellence.IsQuasiExcellentRing.isNagata` is in the strand of §0.21. The other statements above are
specified in this README only. Citations of *nagata_normalization_finite* to §0.20 resolve to
`TauCeti.AlgebraicGeometry.isFinite_fromNormalization_of_isJapanese` with `TauCeti.Ring.IsNagata.isJapanese`.
Citations of *Ring.IsN1*, *Ring.IsJapanese*, *Ring.IsUniversallyJapanese* and *Ring.IsNagata* resolve
to `TauCeti.Ring.IsN1`, `TauCeti.Ring.IsJapanese`, `TauCeti.Ring.IsUniversallyJapanese` and
`TauCeti.Ring.IsNagata`; citations of *isJapanese_iff_isN1_of_charZero*,
*isJapanese_iff_purelyInseparable*, *of_isIntegrallyClosed_charZero* and
*isJapanese_of_dedekind_charZero*, *IsJapanese.localization* and *IsJapanese.polynomial* resolve to
`TauCeti.Ring.isJapanese_iff_isN1`, `TauCeti.Ring.isJapanese_iff_isPurelyInseparable`,
`TauCeti.Ring.IsJapanese.of_isIntegrallyClosed`, `TauCeti.Ring.isJapanese_of_isLocalization` and
`TauCeti.Ring.IsJapanese.polynomial`.

### 0.21 Regular maps, G-rings, J-2 rings, excellent rings and schemes

Geometric regularity, regular ring maps, the regular locus and G-rings are Tau Ceti's (namespace
`TauCeti.Excellence`, `TauCeti/RingTheory/RegularLocalRing/`): `GeometricallyRegular k B`
(`GeometricallyRegular.lean:70`; `B` Noetherian and `L ⊗_k B` regular for every finite purely
inseparable `L/k`, Stacks, Lemma 10.166.1 and Definition 10.166.2) with `.isRegularRing` (`:88`),
`AlgEquiv.geometricallyRegular` (`:92`), `of_smooth` (`:102`), `of_isSeparable` (`:107`) and
`not_geometricallyRegular_trivSqZeroExt` (`:139`); `RegularAlgebraMap R B` (`RegularAlgebraMap.lean:54`;
flat with geometrically regular fibres, Definition 15.42.1 (07BZ)), over a field the same as
geometric regularity (`:67`), with
`Ideal.regularAlgebraMap_adicCompletion_of_isAdicComplete` (`:154`); `regularLocus R` (`Locus.lean:61`;
it need not be open, §15.48) with `mem_regularLocus` (`:67`), all of `Spec R` for a regular ring
(`regularLocus_eq_univ`, `:83`), invariance under ring isomorphisms (`regularLocus_ringEquiv`, `:95`)
and emptiness for `k ⋉ k` (`:125`); and `IsGRing R`
(`GRing.lean:57`; Noetherian with `R_p → (R_p)^` regular at every prime, Definition 15.51.1) with
`of_ringEquiv` (`:85`), `of_isLocalization` and the instance `localization` (`:92`, `:103`),
`of_isArtinianRing` (`:107`) and `of_isAdicComplete` (`:114`, complete Noetherian local rings of
dimension `≤ 1`). `Suggested.lean` states its J-2 and quasi-excellence definitions on
`TauCeti.Excellence.regularLocus` and `TauCeti.Excellence.IsGRing`. Citations of
*Excellence.GeometricallyRegular*, *Excellence.RegularAlgebraMap*, *Excellence.regularLocus* and
*Excellence.IsGRing* resolve to `TauCeti.Excellence.GeometricallyRegular`,
`TauCeti.Excellence.RegularAlgebraMap`, `TauCeti.Excellence.regularLocus` and
`TauCeti.Excellence.IsGRing`.

Prove *GeometricallyRegular.finite_extension*: for `k`-algebras `B` with `GeometricallyRegular k B`,
`L ⊗_k B` is regular for every finite extension `L/k` (Lemma 10.166.1). Prove `regular_map_completion`: regular ring maps
between Noetherian rings preserve reducedness and normality (a regular `R → S` with `R` and `S`
Noetherian and `R` reduced, respectively normal, has `S` reduced, respectively normal), and for a
local G-ring `A` the map `A → Â` is regular (Stacks, Lemmas 15.43.1 (07QK), 15.43.2 (0BFK), 15.43.3
(0H7S), 15.43.4 (0H7T)). Prove *IsGRing.of_finiteType*: a finite-type algebra over a G-ring is a
G-ring (Proposition 15.51.10 (07PV), including the localization argument at the start of its proof).
Define `IsJ2 R`: `R` is Noetherian and the regular locus of every finite-type
`R`-algebra is open, quantified over all finite-type algebras and not only `R` or its localisations
(Stacks, Definition 15.48.1 (3)), with `.noetherian`, `.regularLocus_open`, `.ringEquiv`,
*IsJ2.of_finiteType*, *IsJ2.localization*. Define `IsQuasiExcellentRing R := IsGRing R ∧ IsJ2 R`
(Stacks, Definition 15.53.1 (1)), with `.gRing`, `.j2`, `.noetherian`; universal catenarity is not
required. Define an excellent ring `R` (*Excellence.IsExcellentRing* `R`, the predicate that
AdicSpacesPartIV cites from this section) to be quasi-excellent and universally catenary in the sense of
Tau Ceti's `TauCeti.Excellence.IsUniversallyCatenary` (§0.16; Stacks, Definition 15.53.1 (2)), with `.quasiExcellent`, `.finiteType`, `.localization`
(Lemma 15.53.2). Prove `excellent_examples`: fields, `ℤ`, Dedekind domains of characteristic zero,
complete Noetherian local rings, and finite-type and localised algebras over these are excellent
(Stacks, Proposition 15.53.3 (07QW); the G-ring examples are Propositions 15.51.6 and 15.51.12).
Define `IsQuasiExcellentScheme X`: every point has an affine
open neighbourhood whose section ring is quasi-excellent, with `.affine_iff` (every affine open),
`.locallyNoetherian`, `.iso` (Stacks, Definition 29.20.1 (1), Lemma 29.20.5); and
`IsExcellentScheme X` likewise with excellent rings, with `.affine_iff`, `.quasiExcellent`,
`.locallyNoetherian`, `IsExcellentScheme.of_finiteType`, `IsExcellentScheme.isUniversallyCatenary`
(Stacks, Definition 29.20.1 (2), Lemmas 29.20.4–29.20.5). *Needs:* §0.20 (for
`IsQuasiExcellentRing.isNagata`); Tau Ceti `TauCeti/RingTheory/RegularLocalRing/` (the four predicates
above), `TauCeti.Excellence.IsUniversallyCatenary`; Mathlib `IsRegularRing`, `IsPurelyInseparable`, `Module.Flat`, `Ideal.ResidueField`, `AdicCompletion`,
`IsLocalRing.maximalIdeal`, `Algebra.FiniteType`, `IsAffineOpen`.

**Checks.**
- *GeometricallyRegular.test_field*: `k` over itself; *test_zero*: the zero `k`-algebra is
  geometrically regular; *test_dual_numbers*: `k ⋉ k` is not (not reduced).
- *RegularAlgebraMap.test_identity*: `R` over itself; *test_zero*: `R → R/(1)`;
  *test_flat_not_regular*: `k ⋉ k` is flat over `k` but its fibre is not regular.
- *regularLocus.test_field*, *test_zero* (`Spec` of the zero ring is empty), *test_dual_numbers*
  (empty locus).
- *IsGRing.test_field*, *test_zero*, *test_complete_local* (a complete Noetherian local ring is a
  G-ring).
- For `L = k(a^{1/p})` over an imperfect `k` of characteristic `p`, *GeometricallyRegular.finite_extension*
  is not vacuous: `L` is regular but `L ⊗_k L ≅ L[t]/(t − a^{1/p})^p` is not reduced, so `L` is not
  geometrically regular over `k`, while `k(b)` for `b` separable over `k` is.
- `IsJ2` quantifies over finite-type algebras: for `R = k[x]` it asks, besides `Spec k[x]`, that
  `k[x, y]/(y² − x³)` have open regular locus, which is the complement of the cusp `(x, y)`. By
  *IsGRing.of_finiteType*, `ℤ[x]` is a G-ring because `ℤ` is.
- Fields and the zero ring are J-2; the dual numbers are J-2 even though their regular locus is
  empty.
  Fields, the zero ring and the dual numbers are quasi-excellent and excellent; `ℤ` and
  complete Noetherian local rings are excellent as well.
- `Spec R` is quasi-excellent, respectively excellent, exactly when `R` is. The spectra
  of a field, the zero ring and the dual numbers give, respectively, a reduced point, the
  empty scheme and a nonreduced excellent scheme.

*Lean:* `Excellence.IsJ2` (on `TauCeti.Excellence.regularLocus`), `Excellence.IsQuasiExcellentRing`
(on `TauCeti.Excellence.IsGRing`), `Excellence.IsQuasiExcellentRing.isNagata` (concluding
`TauCeti.Ring.IsNagata`).

**Negative Checks for the excellence predicates.**
For a field `k`, `k[x₀,x₁,…]` is not Noetherian: the ascending chain of ideals
`(x₀,…,x_n)` does not stabilize. It therefore fails each of `IsGRing`, `IsJ2`,
`IsQuasiExcellentRing` and *IsExcellentRing*, as all four definitions include the
Noetherian condition. These also give negative controls for the affine scheme predicates.

### 0.22 Two counterexamples

Prove `nonJapaneseDVR`: there is a discrete valuation ring of characteristic `p` that is regular,
universally catenary and not Japanese (Stacks, Example 10.119.5 (00PB), p. 719, constructs the
discrete valuation ring `A ⊂ k[[x]]`, with `[k : k^p] = ∞`; Example 10.162.17 (09E1), p. 887, shows
that it is not N-2: for `f ∈ k[[x]] ∖ A`, the integral closure of the finite purely inseparable
extension `A[f]` is not finite); and
`nagata_nonCatenary`: a Noetherian local domain that is not catenary, built from Nagata's
two-dimensional Noetherian local domain `A`, which is catenary but not universally catenary: `A`
has a finite extension `B` generated by one element, so `B = A[x]/p` for a prime `p`; for the
maximal ideal `m'` of `A[x]` corresponding to the maximal ideal of `B` with one-dimensional local
ring, the localisation `A[x]_{m'}` has dimension `3` and the maximal chain of primes
`(0) ⊂ p ⊂ m'` of length `2` (Stacks, Examples, Section 110.19 (02JE)). Both are counterexamples that the predicates of §§0.16 and 0.20
reject; they are specified in this README only. *Needs:* §0.16, §0.20.

### 0.23 Universal homeomorphisms

Universal homeomorphisms are Tau Ceti's, in `TauCeti/AlgebraicGeometry/Morphisms/UniversalHomeomorphism.lean`
(namespace `TauCeti.AlgebraicGeometry`): the class `IsUniversalHomeomorphism` (`:64`, whose field is
Mathlib's `(topologically IsHomeomorph).universally f`: every base change is a homeomorphism of
underlying spaces, with no finiteness hypothesis; Stacks, Definition 29.46.1 (04DD)) with
`isUniversalHomeomorphism_eq` (`:68`), `IsUniversalHomeomorphism.homeomorph` (`:224`), stability
under base change and composition (`:79`, `:202`) and the instance
`isUniversalHomeomorphism_respectsIso` (`:74`), `of_isIso` (`:218`), `.surjective`,
`.universallyClosed`, `.universallyInjective` (`:104`, `:110`, `:116`) and an instance
`IsIntegralHom f` (`:153`), the criteria
`isUniversalHomeomorphism_iff_universallyClosed_universallyInjective_surjective` (`:135`) and
`isUniversalHomeomorphism_iff_isIntegralHom_universallyInjective_surjective` (`:162`; Stacks, Lemma
29.46.5 (04DF)) and the affine case `IsUniversalHomeomorphism.SpecMap_iff` (`:174`: `Spec φ` is a
universal homeomorphism iff `φ` is integral, `Spec φ` is surjective and, for every field `K`,
precomposition with `φ` is injective on ring maps to `K`). A surjection `φ` whose kernel consists of
nilpotent elements gives a thickening by the `Spec` criterion for thickenings
(`TauCeti/AlgebraicGeometry/Morphisms/Thickening.lean:131`), hence a universal homeomorphism by
`TauCeti.AlgebraicGeometry.IsThickening.isUniversalHomeomorphism` (`:124`), with no uniform nilpotence exponent. The
topological invariance of the small étale site, which Tau Ceti lacks, is §0.23a.

Citations of *Scheme.Hom.homeomorphOfIsUniversalHomeomorphism*, *universalHomeomorphism_criteria*,
*universalHomeomorphism_affine* and *universalHomeomorphism_of_surjective_of_nil_kernel* to §0.23
resolve to `IsUniversalHomeomorphism.homeomorph`,
`isUniversalHomeomorphism_iff_isIntegralHom_universallyInjective_surjective` (with
`isUniversalHomeomorphism_iff_universallyClosed_universallyInjective_surjective`),
`IsUniversalHomeomorphism.SpecMap_iff` and the `Spec` criterion for thickenings (`Thickening.lean:131`)
with `TauCeti.AlgebraicGeometry.IsThickening.isUniversalHomeomorphism`; citations of
*universalHomeomorphism_affineComparison* and *of_isThickening* resolve to
`IsUniversalHomeomorphism.SpecMap_iff` and
`TauCeti.AlgebraicGeometry.IsThickening.isUniversalHomeomorphism`.

**Checks.**
- *not_isUniversalHomeomorphism_Spec_F_p2*: `Spec 𝔽_{p²} → Spec 𝔽_p` is a homeomorphism but not a
  universal one (its self-product has two points).
- *isUniversalHomeomorphism_cusp_normalization*: `Spec k[t] → Spec k[t², t³]` is a universal
  homeomorphism (integral, universally injective, surjective).
- *not_isUniversalHomeomorphism_node_normalization*: for `char k ≠ 2`, `Spec k[t] → Spec k[t² − 1,
  t³ − t]` is not universally injective (two points over the node).
- *isUniversalHomeomorphism_id*: identities and thickenings are universal homeomorphisms.

### 0.23a Étale topological invariance

For every universal homeomorphism `f : X → Y`, construct
`universalHomeomorphismEtaleEquivalence f : Y.Etale ≌ X.Etale` on Mathlib's categories of
schemes étale over the base. Its forward functor is `smallEtaleBaseChange f`, the scheme
pullback functor: an object `V → Y` goes to `V ×_Y X → X`. Prove full faithfulness and
essential surjectivity for all étale objects, and identify both the forward and inverse
functors as cover-preserving for `Scheme.smallEtaleTopology`. In particular, jointly
surjective families correspond to jointly surjective families; this is an equivalence of
sites, with the specified base-change functor, unit and counit.

The only geometric hypothesis is that `f` is a universal homeomorphism, Tau Ceti's
`IsUniversalHomeomorphism` of §0.23 (in Lean its field `(topologically IsHomeomorph).universally f`).
There is no Noetherian, finite-type, reducedness or coefficient restriction. Give the
canonical identity comparison and, for universal homeomorphisms `X → Y → Z`, the comparison
between pullback along the composite and successive pullbacks. For every `Y' → Y`, write
`X' = X ×_Y Y'`, `f' : X' → Y'` and `g_X : X' → X`. Construct the natural isomorphism
between the functors `g_X* ∘ f*` and `f'* ∘ g*`; stability under base change (§0.23) gives the
universal-homeomorphism hypothesis for `f'`. These comparisons are the restrictions to universal
homeomorphisms of the comparisons of `smallEtaleBaseChange` for arbitrary morphisms in the last
paragraph of this subsection. Require the identity, associativity and composite-base-change coherence
laws for these comparisons, including compatibility with the unit and counit of the
equivalences. Sheaf transport of constants, module coefficients, stalks, sections and
cohomology belongs to EtaleCohomologyFoundations.

*Source:* Stacks, §59.45 [Topological invariance of the small étale site](https://stacks.math.columbia.edu/tag/04DY),
Theorems 59.45.1–59.45.2 ([04DZ](https://stacks.math.columbia.edu/tag/04DZ)); the covering
condition is joint surjectivity and is preserved and reflected by universal homeomorphisms.

*Needs:* Tau Ceti `IsUniversalHomeomorphism` (§0.23); Mathlib `AlgebraicGeometry.Scheme.Etale`, `Scheme.smallEtaleTopology`,
`Scheme.smallEtalePretopology`, `MorphismProperty.Over.pullback`,
`CategoryTheory.Equivalence`, `CategoryTheory.CoverPreserving`, scheme pullbacks and their
canonical comparison isomorphisms.

**Checks.**

- A nilpotent thickening induces the equivalence on all étale objects and preserves and
  reflects jointly surjective covers; the argument must also allow an elementwise nil ideal
  without a uniform nilpotence exponent.
- The normalization `Spec k[t] → Spec k[t², t³]` of the cusp induces the equivalence, even
  though the normalization map is not an isomorphism.
- The normalization of a nodal curve in characteristic different from two has two points
  over the node and fails the universal-homeomorphism hypothesis.
- `Spec 𝔽_{p²} → Spec 𝔽_p` is a homeomorphism of underlying one-point spaces but does not
  induce this equivalence: its self-product has two points. Ordinary homeomorphism is
  insufficient.
- Base-change a thickening along an arbitrary morphism and then along a second one. The two
  routes give the same comparison on étale objects and covers; with identity base change the
  comparison is the unit comparison.

*Lean:* `smallEtaleBaseChange`, `smallEtaleBaseChange_isEquivalence`,
`universalHomeomorphismEtaleEquivalence` (whose forward functor is `smallEtaleBaseChange f` by
construction), `universalHomeomorphismEtaleEquivalence_coverPreserving`,
`universalHomeomorphismEtaleEquivalence_comp`, `universalHomeomorphismEtaleEquivalence_baseChange`
(the two comparison-isomorphism prototypes assert existence with their projection
characterizations; the comparison data and coherence are the targets above). The identity
comparison *universalHomeomorphismEtaleEquivalence_id* is specified in this README only.

**The base-change functor of a morphism.** This paragraph is a prerequisite of the equivalence
above and of the sheaf functors of §2.1. For every morphism `f : X ⟶ Y` of schemes, with no
hypothesis on `f` or on the schemes, `smallEtaleBaseChange f : Y.Etale ⥤ X.Etale` is base change
`V ↦ V ×_Y X` (Mathlib's `MorphismProperty.Over.pullback` for the étale property). Prove that it is
continuous for `Scheme.smallEtaleTopology Y` and `Scheme.smallEtaleTopology X`, since it sends
jointly surjective families to jointly surjective families and commutes with fibre products, and
that it preserves finite limits; together these make it a morphism of sites `X_ét → Y_ét` (Stacks,
Lemma 34.4.17 (021I)). Define the identity comparison `smallEtaleBaseChange (𝟙 X) ≅ 𝟭 X.Etale`,
whose component at `V` is the first projection `V ×_X X → V`; the composition comparison
`smallEtaleBaseChange (f ≫ g) ≅ smallEtaleBaseChange g ⋙ smallEtaleBaseChange f`, Mathlib's
`MorphismProperty.Over.pullbackComp` (Stacks, Lemma 34.4.18 (021J)); and, for a cartesian square
with sides `f`, `g` and their base changes, the base-change comparison, composed of the
composition comparison along both factorizations of the diagonal and Mathlib's
`MorphismProperty.Over.pullbackCongr` of `pullback.condition`. Prove the coherence laws: the
associativity of the composition comparison for three composable morphisms and its compatibility
with the identity comparison on either side. Assemble them as a Mathlib `Pseudofunctor` from
`LocallyDiscrete Scheme.{u}ᵒᵖ` to `Cat` built with `LocallyDiscrete.mkPseudofunctor`, with `map`
given by `smallEtaleBaseChange`, `mapId` by the identity comparison and `mapComp` by the
composition comparison; its axioms are the coherence laws. *Needs:* Mathlib
`MorphismProperty.Over.pullback`, `MorphismProperty.Over.pullbackComp`,
`MorphismProperty.Over.pullbackCongr`, `Functor.IsContinuous`, `PreservesFiniteLimits`,
`Pseudofunctor`, `LocallyDiscrete.mkPseudofunctor`.

**Checks.**

- For an open immersion `j : U → X`, `smallEtaleBaseChange j` sends `V → X` to `V ×_X U → U`, the
  restriction of `V` to `U`, and sends a jointly surjective family over `X` to a jointly surjective
  family over `U`.
- For the morphism from the empty scheme to `Y`, every étale `Y`-scheme goes to the empty scheme.
- The component of the composition comparison at `V` commutes with the projections to `V`, as in
  Mathlib's `MorphismProperty.Over.pullbackComp_left_fst_fst`, and the component of the identity
  comparison at `V` is the first projection.
- For `Spec 𝔽_{p²} → Spec 𝔽_p`, the étale `𝔽_p`-scheme `Spec 𝔽_{p²}` has two endomorphisms over
  `𝔽_p`, and its base change, two points over `𝔽_{p²}`, has four: `smallEtaleBaseChange` is
  continuous with its comparisons for every morphism, but it is fully faithful only under the
  universal-homeomorphism hypothesis of the equivalence above.

### 0.24 Perfect schemes and perfection

Let `p` be a prime. The absolute Frobenius `F_X : X → X` is constructed in
§0.29; its arbitrary
characteristic-`p` scheme domain includes every scheme over `𝔽_p` used here.
Perfect schemes are Tau Ceti's: `AlgebraicGeometry.Scheme.IsPerfect X p`
(`TauCeti/AlgebraicGeometry/Frobenius/Perfect.lean:69`; characteristic `p` with `F_X` an isomorphism,
Bhatt–Scholze 2017, Definitions 3.1, 3.2, p. 10) with `isPerfect_iff_perfectRing_affineOpens` (`:117`),
`isPerfect_Spec_iff` (`:168`), `IsPerfect.isReduced` (`:136`), `IsPerfect.of_etale` (`:143`),
`IsPerfect.opens` (`:148`) and `IsPerfect.pullback` (`:153`), and the affine perfection
`IsUniversalHomeomorphism.SpecMap_perfectClosureOf` and `IsPerfect.bijective_comp_SpecMap`
(`TauCeti/AlgebraicGeometry/Frobenius/Perfection.lean:78`, `:94`). Define `Scheme.perfection X` for an `𝔽_p`-scheme:
the limit of `⋯ → X → X → X` along `F_X`, affine-locally `Spec (PerfectClosure A p)`, with
`perfection.toScheme : X^perf → X` and `perfection_isPerfect` (Bhatt–Scholze 2017, Definition 3.1,
proofs of Lemma 3.4 and Proposition 3.13, pp. 11, 13). Prove `perfection_universalHomeomorphism`:
`X^perf → X` is a universal homeomorphism, and perfection is right adjoint to the inclusion of
perfect schemes, so `Hom(Y, X^perf) = Hom(Y, X)` for perfect `Y` and `X ↦ X^perf` is an equivalence
of small étale sites (Bhatt–Scholze 2017, Theorem 3.7, universal-homeomorphism invariance). Prove
`perfection_reflects`: quasi-compactness, quasi-separatedness, affineness,
separatedness, integrality, universal closedness and being a universal homeomorphism
are equivalent for a morphism and its perfection (Bhatt–Scholze 2017, Lemma 3.4
(i)–(vii)). `perfection_preserves` additionally preserves closed immersions, open
immersions, immersions, étale maps and (faithful) flatness, without asserting the
converses (Lemma 3.4 (viii)–(xii)). For étale maps the perfection square is cartesian
(the proof of (xi)); finite étale preservation follows also from integrality.
The equivalence of small étale sites is Theorem 3.7, applying the unrestricted universal-homeomorphism
equivalence to `perfection.toScheme`. *Needs:* §0.23;
§0.29 (absolute Frobenius);
§0.23a / `universalHomeomorphismEtaleEquivalence`; Mathlib
`PerfectRing`, `PerfectClosure`, `IsReduced`, `Limits`.

**Checks.**
- `Spec 𝔽_p[ε]/(ε²) → Spec 𝔽_p`
  perfects to identity, but is not an immersion: its ring map is not surjective.
  Thus neither immersions nor closed immersions belong in the reflected list.
- `Spec (PerfectClosure (𝔽_p[t]) p)` is perfect.
- The empty scheme is perfect.
- `𝔸¹_{𝔽_p}` is not perfect (`t` has no `p`-th root).
- `(𝔸¹)^perf = Spec 𝔽_p[t^{1/p^∞}]`, with `perfection.toScheme` a
  universal homeomorphism that is not an isomorphism.

### 0.25 Perfectly finitely presented and perfectly proper morphisms

Define `RingHom.PerfectlyFinitePresentation g` for `g : B → A` between perfect `𝔽_p`-algebras: there
is a finitely presented `B`-algebra `A_0` with `(A_0)^perf ≅ A` over `B`.
Define `LocallyPerfectlyFinitelyPresented f` on arbitrary perfect schemes: affine-locally on
`Y` and then on `X`, the ring maps are pfp. Define `PerfectlyFinitelyPresented f` to require this
local property and quasi-compact quasi-separated `X,Y`. On this qcqs category it is exactly
Bhatt–Scholze 2017, Definition 3.10 and Proposition 3.11 (last sentence and footnote 6), p. 12.
The local property is stable under composition and base change and holds for étale maps and
open immersions; prove its equivalence with the global predicate when `X,Y` are qcqs.
Every global pfp API result below carries that qcqs scope, including the source and target of
base changes. API: `PerfectlyFinitelyPresented.perfection` (the
perfection of a finitely presented morphism is pfp), `.comp`, `.of_etale`, `.baseChange`,
`.of_isOpenImmersion`. Prove `pfp_characterisations`: pfp is local on source and target, stable
under composition and base change, and `f : X → Y` is pfp iff `colim Hom_Y(Z_i, X) → Hom_Y(lim Z_i, X)`
is bijective for every cofiltered system `{Z_i}` of perfect qcqs schemes over `Y` with affine transition
maps (Bhatt–Scholze 2017, Proposition 3.11 (i)–(iii), p. 12); and `pfp_models`:
every pfp morphism `X → Y` is the perfection of a finitely presented morphism `X_0 → Y_0` of
`𝔽_p`-schemes with `Y = Y_0^perf` (Proposition 3.13, p. 13). Define `PerfectlyProper f`: pfp,
separated and universally closed (Bhatt–Scholze 2017, Definition 3.14, p. 13), with `.perfection`,
`.iff_model` (`f` is perfectly proper iff some, equivalently every, finitely presented model is
proper), `.comp`, `.baseChange`. Prove `perfect_valuative_criterion`: a pfp separated morphism of
perfect schemes is perfectly proper iff it satisfies the valuative criterion with perfect valuation
rings (Zhu 2017, Proposition A.20 and proof, p. 51). *Needs:* §0.24; Mathlib
`LocallyOfFinitePresentation`, `QuasiCompact`, `IsSeparated`, `UniversallyClosed`, `ValuationRing`.

**Checks.**
- `ZMod p → (Polynomial (ZMod p))^perf` is pfp with model `𝔽_p[t]`.
- The identity of `Spec k`, `k` perfect, is pfp.
- `ZMod p → (MvPolynomial ℕ (ZMod p))^perf` is not pfp
  (no finitely presented model: the perfection of a finitely presented algebra has finite
  transcendence degree).
- `(ℙ¹_{𝔽_p})^perf → Spec 𝔽_p` is perfectly proper.
- Isomorphisms in `Perf` and pfp closed immersions are perfectly proper.
- `(𝔸¹_k)^perf → Spec k` is pfp and separated but not universally
  closed.

### 0.26 Perfectly smooth morphisms, Witt schemes and weakly normal schemes

Define `PerfectlySmoothAt f x` for `f : X → Y` of perfect `𝔽_p`-schemes, `x ∈ X`, `d ≥ 0`: there are
étale `u : U → X` with `x ∈ u(U)`, étale `v : V → Y`, `h : U → V` with `v ∘ h = f ∘ u`, and an étale
`h' : U → V ×_{𝔽_p} (𝔸^d_{𝔽_p})^perf` whose composite with the projection is `h`;
`PerfectlySmoothOfRelativeDimension d f` at every point (van Hoften 2024, §2.1.2, (2.1.2), p. 8).
Define `WeaklyPerfectlySmoothAt d f x`: there are an open `U ∋ x` of `X`, a perfect scheme `W`, an
integer `e ≥ 0` and a surjective `g : W → U` perfectly smooth of relative dimension `e` such that
`f|_U ∘ g : W → Y` is perfectly smooth of relative dimension `d + e`; and
`WeaklyPerfectlySmoothOfRelativeDimension d f` at every point (van Hoften 2024, Definition 2.1.9,
p. 10). API: `PerfectlySmoothOfRelativeDimension.perfection` (the perfection of a smooth
morphism of relative dimension `d` is perfectly smooth of relative dimension `d`; van Hoften 2024,
Example 2.1.3, p. 8), `etale_iff` (`d = 0` is étale), `comp`, `baseChange`,
`weaklyPerfectlySmooth_of_perfectlySmooth` (take `g = 𝟙`, `e = 0`). The converse implication is not
part of this target. Prove `perfectlySmooth_properties`: on arbitrary perfect schemes, perfectly
smooth morphisms are locally perfectly finitely presented, flat and open. For
`PerfectlySmoothOfRelativeDimension d f`, all fibres are pure of dimension `d` (the empty fibre
satisfies this vacuously, as in Tau Ceti's `IsPureDimensional`); every nonempty fibre has dimension
`d`. If **both `X,Y` are quasi-compact quasi-separated**, the local finiteness conclusion gives
`PerfectlyFinitelyPresented f` of §0.25. These conclusions use the étale local charts above,
§0.24's preservation results and §0.25's local/global comparison, without deducing
quasi-compactness from smoothness. Define `wittScheme n X` for a perfect `𝔽_p`-scheme
`X` and `n ≥ 1`: the scheme with underlying space `|X|` and structure sheaf `W_n(O_X)`, with `wittScheme_affine` (`Spec W_n(A)`)
and `wittScheme_one` (`W_1 X = X`) (Bhatt–Scholze 2017, Section 4 opening, p. 15). Define
`Scheme.IsWeaklyNormal X` for a reduced scheme of finite type over a perfect field `k` of
characteristic `p`: every finite birational universal homeomorphism `Y → X` with `Y` reduced is an
isomorphism (Zhu 2017, §A.2.1, p. 49). API: `isWeaklyNormal_iff_pClosed` (`O_X` is closed under
`p`-th roots of elements of its total fraction ring that lie in the normalisation), `of_normal`,
`restrict` (to opens). Prove `weaklyNormal_model`: for a pfp perfect scheme `X` over perfect `k`, fix,
for each generic point `η_i`, a finitely generated `k`-subfield `K_i ⊆ κ(η_i)`
whose perfection is `κ(η_i)`. There is a weakly normal finitely presented model
with these embedded generic fields. It is unique with its identification of
perfection and these embeddings; its structure sheaf consists of sections whose
generic values lie in the `K_i`. Morphisms descend when their generic maps descend
to the chosen fields, as expressed by Zhu 2017, Proposition A.15, (A.2.1)–(A.2.2).
Corollary A.16 concerns separated universal homeomorphisms of pfp perfect spaces,
not uniqueness after forgetting the generic-field data. Prove
`frobenius_factors_through_universalHomeomorphism`: for `g : Y → X` a finite universal
homeomorphism of `𝔽_p`-schemes of finite type, some power of `F_X` factors through `g`
(Bhatt–Scholze 2017, proof of Proposition 11.41, p. 53). *Needs:* §0.23, §0.24, §0.25;
§0.29 (absolute Frobenius and its iterates), on the characteristic-`p` schemes used here;
Mathlib `Etale`, `AffineSpace`, `WittVector`, `IsReduced`, `IsFinite`.

**Checks.**
- Over `k = F̄_p`, choose an elliptic curve with
  `j^p ≠ j`. It and its Frobenius twist are smooth weakly normal models with
  isomorphic perfections but different `j`-invariants. The generic-field embeddings
  in `weaklyNormal_model` distinguish these choices.
- `(𝔸²)^perf → (𝔸¹)^perf`, the perfection of a coordinate
  projection, is perfectly smooth of relative dimension `1`.
- `⨿_(n ∈ ℕ) Spec 𝔽_p → Spec 𝔽_p` is étale and perfectly
  smooth of relative dimension zero, locally pfp, flat and open. Its source is not quasi-compact,
  so it is not globally pfp and has no finitely presented model; perfection preserves topology.
- For a finite set `I`, the fold map
  `⨿_(i ∈ I) Spec 𝔽_p → Spec 𝔽_p` is perfectly smooth of dimension zero and globally pfp,
  with itself as model.
- The inclusion of one component in
  `Spec 𝔽_p ⊔ Spec 𝔽_p` is perfectly smooth of dimension zero and globally pfp. Its fibre over
  the other component is empty, of dimension `⊥`, and is pure of dimension zero vacuously.
- Identities and étale morphisms of perfect schemes are perfectly smooth of
  relative dimension `0`.
- The closed immersion `Spec 𝔽_p → (𝔸¹)^perf` is not perfectly
  smooth of any dimension (not flat).
- The perfected projection `(𝔸²)^perf → (𝔸¹)^perf` is weakly
  perfectly smooth of relative dimension `1`, witnessed both by `g = 𝟙` with `e = 0` and by the
  perfected projection `g : (𝔸³)^perf → (𝔸²)^perf` with `e = 1`, the composite being perfectly
  smooth of relative dimension `2`.
- `Spec 𝔽_p → (𝔸¹)^perf` is not weakly perfectly smooth of
  any dimension: for a surjective `g : W → Spec 𝔽_p` the composite `W → (𝔸¹)^perf` would be
  perfectly smooth, hence open by `perfectlySmooth_properties`, with image the closed point.
- `W_n(Spec 𝔽_p) = Spec ℤ/p^n`.
- `Spec k[t², t³]` is not weakly normal (`t` is a `p`-th root of `t^p`
  in the normalisation when `p = 2, 3`; in general the normalisation is a finite birational
  universal homeomorphism).
- For `p` odd, `Spec k[t² − 1, t³ − t]` is weakly normal.
- `𝔸^n_k` and `Spec k` are weakly normal (normal).

### 0.27 Flat base change of annihilators and cokernels

The flat base change of annihilators and cokernels is Tau Ceti's. For `R → S` flat:
`TauCeti.annihilator_flat_baseChange` (`TauCeti/RingTheory/Flat/Annihilator.lean:67`; for `M` finite,
`Ann_S(S ⊗_R M) = Ann_R(M) · S`, Stacks, Lemma 10.40.4 (07T8)), its finitely-generated form
`annihilator_flat_baseChange_generators` (`:39`), `element_annihilator_flat_baseChange` (`:82`; for
every `m ∈ M`, `Ann_S(1 ⊗ m) = Ann_R(m) · S`, with no finiteness of `M`, in the `Ideal.torsionOf`
normal form) and `LinearMap.cokernel_annihilator_flat_baseChange` (`:97`; for `f : M → N` with finite
cokernel, `Ann(coker (S ⊗ f)) = Ann(coker f) · S`); `Ideal.map_eq_baseChange_map_rid` and
`LinearMap.mem_map_ker_iff_of_flat` (`TauCeti/RingTheory/Ideal/TensorProduct.lean:55`, `:72`) and,
without flatness, `TauCeti.annihilator_map_le_baseChange` (`:87`); for any `f`,
`LinearMap.cokernelBaseChangeEquiv : S ⊗ coker f ≃ coker (S ⊗ f)` with `_tmul` and `_symm_mk_tmul`
and `LinearMap.cokernel_baseChange_square` (`TauCeti/LinearAlgebra/TensorProduct/Quotient.lean:370`,
`:381`, `:391`, `:399`; Stacks, Lemma 10.12.10) and `LinearMap.baseChange_range`
(`TauCeti/LinearAlgebra/TensorProduct/Submodule.lean:78`). The quotient by a submodule is Mathlib's
`TensorProduct.AlgebraTensorModule.tensorQuotientEquiv`.

Prove what these lack, for `R → S` flat. *ideal_map_iInf_finite*: extension of ideals along `R → S`
commutes with finite intersections. *quotient_annihilator_flat_baseChange*: for a submodule `Q ⊆ M`
with `M/Q` finite, `Ann_S((S ⊗ M)/(S ⊗ Q)) = Ann_R(M/Q) · S`, the case `f = Q.subtype` of the
cokernel formula transported along `Submodule.baseChange` and `tensorQuotientEquiv`.
*quotient_baseChange_naturality*: for `φ : M → M′` with `φ(Q) ⊆ Q′`, `tensorQuotientEquiv`
intertwines `S ⊗ (M/Q) → S ⊗ (M′/Q′)` with the map induced on `(S ⊗ M)/(S ⊗ Q)`. *Needs:* Tau Ceti
`TauCeti/RingTheory/Flat/Annihilator.lean`, `TauCeti/LinearAlgebra/TensorProduct/Quotient.lean`;
Mathlib `Module.Flat`, `Module.annihilator`, `TensorProduct.AlgebraTensorModule.tensorQuotientEquiv`,
`Submodule.baseChange`.

**Checks.**
- *empty_family*: the annihilator of the module generated by the empty family is `⊤`.
- *identity_extension*: for `S = R` the formula is the identity for `1 ⊗ m`.
  It does not assert the same formula for arbitrary `s ⊗ m`: with `R=S=ℤ`, `m=1`, `s=0`,
  the annihilator is `ℤ` instead of zero; with `R=S=ℤ/4`, `m=1`, `s=2`, it is `(2)`
  instead of zero. These flat identity extensions isolate the unit tensor hypothesis.
- *zero_module*, *zero_element*: `Ann 0 = ⊤` on both sides.
- *nonreduced_element*, *nonreduced_diagonal*: in `ℤ/4`, `Ann(2) = (2)` and the formula holds
  for `ℤ/4 → ℤ/4 × ℤ/4`.
- *nonflat_element_failure*: for `ℤ/4 → ℤ/2`, the element `2 ∈ ℤ/4` has annihilator
  `(2)`, which extends to zero. Its image in `ℤ/2 ⊗_{ℤ/4} ℤ/4` is zero, whose
  annihilator is the unit ideal. This is the elementwise failure without flatness.
- *identity_cokernel*, *zero_map_scalar*, *inverse_representative*, *top_quotient_annihilator*,
  *zero_ring_cokernel*: the cokernel comparison on `f = id`, `f = 0`, its inverse on a
  representative, `Q = ⊤`, and over the zero ring.
- *nonflat_injective_map_collapses*: for `ℤ → ℤ/2` and `f = 2 : ℤ → ℤ`, `ℤ/2 ⊗ f = 0`, so the
  cokernel comparison is an isomorphism `ℤ/2 ≃ ℤ/2`; injectivity of the original map
  does not survive base change. The annihilator formula happens to hold in this example.
- *ideal_map_iInf_finite* for the flat localisation `ℤ → ℤ[1/2]`: `(4) ∩ (6) = (12)` extends to
  `(3)`, and so do `(4) · ℤ[1/2] ∩ (6) · ℤ[1/2] = (1) ∩ (3)`.
- Flatness is needed in *ideal_map_iInf_finite*: for `k[x, y] → k[x, y]/(x − y) = k[x]`, `I = (x)`
  and `J = (y)`, `I ∩ J = (xy)` extends to `(x²)`, while `I · k[x] ∩ J · k[x] = (x)`.
- *quotient_annihilator_flat_baseChange* for `R = ℤ`, `M = ℤ`, `Q = (4)` and `S = ℤ[1/2]`:
  `Ann_ℤ(ℤ/4) = (4)` extends to the unit ideal, and `ℤ[1/2]/4ℤ[1/2] = 0` has annihilator the unit
  ideal. For `Q = ⊤` both modules are zero and both annihilators are the unit ideal.
- Without finiteness of `M/Q` the quotient formula fails: for `R = ℤ`, `S = ℚ`, `M = ⊕_{n ≥ 1} ℤ`
  and `Q = ⊕_n nℤ`, `M/Q = ⊕_n ℤ/n` has annihilator `0`, which extends to `0`, while
  `(ℚ ⊗ M)/(ℚ ⊗ Q) = 0` has annihilator `ℚ`.
- *quotient_baseChange_naturality* for `φ = id` and `Q ⊆ Q′` is the map induced by the projection
  `M/Q → M/Q′`; for `Q = Q′ = 0` it is `S ⊗ φ`.

Citations of *FlatAnnihilator.annihilator_flat_baseChange*, *FlatAnnihilator.element_annihilator_flat_baseChange*
and *cokernelBaseChangeEquiv* to §0.27 resolve to `TauCeti.annihilator_flat_baseChange`,
`TauCeti.element_annihilator_flat_baseChange` and `LinearMap.cokernelBaseChangeEquiv`.

### 0.28 Ideal sheaves: the quotient-comparison API

This subsection specifies the strand `IdealPullback` in this README only (`Suggested.lean` has
no declaration for it), organised around one canonical comparison API; every other statement of
the strand is a characterising `_mk` lemma or a coherence lemma of the declarations named here.
Fix a scheme `Y`,
`I : Y.IdealSheafData` and `f : X → Y`. Define `preimageFunctor g` for `g` affine (the functor
`affineOpens Z ⥤ affineOpens Y`, `U ↦ g⁻¹ U`), `comapObjIso I f U` (for `U` an affine open of `Y`,
`(I.comap f).ideal (f⁻¹U) ≅ I(U) · Γ(X, f⁻¹U)` when `f` is affine; Stacks, Lemma 26.17.6 (1)) with
`comapObjIso_inclusion`, `_mk`, `_inv_mk`, `_naturality`; `ideal_comap_top`, `comap_restrict`,
`ideal_restrict_top`, `ideal_comap_affineOpen`, `ideal_comap_of_isAffineHom`. Define the
**image-ideal quotient presheaf** `quotientPresheaf I f : Y.affineOpensᵒᵖ ⥤ CommRingCat`,
`U ↦ Γ(X, f⁻¹U) / I(U)·Γ(X, f⁻¹U)`, with restriction `quotientRestriction` (`_mk`, `_id`, `_comp`),
`quotientPresheaf_obj`, `quotientPresheaf_map`, and `comapObjNatIso I f` (for affine `f`, the
natural isomorphism with the presheaf of sections of `(I.comap f).subscheme`). Define the
**section-kernel quotient presheaf** `allOpenQuotient I : X.Opensᵒᵖ ⥤ CommRingCat`,
`U ↦ Γ(X, U) / ker(Γ(X, U) → Γ(V(I), U ∩ V(I)))`, with `allOpenRestriction` (`_mk`, `_id`, `_comp`),
`allOpenQuotient_obj`, `_map` (Stacks, Example 26.4.3). Define the three canonical comparisons:
`quotientToClosedNatTrans I f : quotientPresheaf I f ⟶ (sections of (I.comap f).subscheme)` with
`_app`, `quotientToClosed_mk`, `_unique`, `_naturality`, `_injective`, `_surjective`, and
`quotientToClosedNatTrans_isIso` for affine `f`; `quotientToKernelNatTrans I f : quotientPresheaf
I f ⟶ allOpenQuotient (I.comap f) ∘ preimage` with `_app`, `quotientToKernel_mk`, `_surjective`
(always), `_injective_iff`, `_bijective` and `_factor`; `allOpenSheafComparison I : sheafify (allOpenQuotient I) ⟶ i_* O_{V(I)}` with `_factor`, `_mk`, `_unique`, `_isIso`, through
`allOpenToClosed` with `_mk`, `_injective`, `_affine_bijective`, `_affine_agreement`,
`_locally_surjective`, `_locally_injective`; and `quotientToSheafNatTrans I f` (image-ideal
quotient to the sheafified quotient) with `_mk`, `_factor`, `_unique`, `_app_isIso`,
`_injective_iff`, `_surjective_iff` and `_isIso` for affine `f`. Define the **composite comparison**
`quotientCompNatIso I f g : quotientPresheaf I (f ≫ g) ≅ (preimageFunctor g).op ⋙ quotientPresheaf
(I.comap g) f` for `g` affine, from `extendedIdeal_comp` and `quotientCompIso` (`_mk`, `_inv_mk`,
`_naturality`), with its coherence `quotientCompNatIso_id_left` (Stacks, Lemma 26.17.6, the left
unit), `_id_right`, `_assoc`, `_eqToIso_mk` (transport along equal ideals) and the three transport
lemmas `quotientCompNatIso_kernel`, `_closed`, `_sheaf`: the composite comparison is carried by the
three canonical natural transformations to the corresponding composite isomorphisms of kernel
quotients, closed-subscheme sections and sheafified quotients (there are no separate composite
isomorphisms for those three: each is the transport, and its `_mk`, `_naturality`, unit and
associativity laws are consequences of the ones above). Uniqueness lemmas `quotientPresheaf_hom_ext`
and `allOpenSheafComparison_unique` give extensionality on representatives. *Needs:* Mathlib
`Scheme.IdealSheafData`, `IdealSheafData.comap`, `subscheme`, `subschemeι`, `IsAffineHom`,
`Ideal.quotientMap`, `Ideal.quotEquivOfEq`, `sheafify`.

**Checks.**
- For `X, Y, Z` affine the comparison is Mathlib's `Ideal.map` identification.
- For `f = 𝟙 Y` and `I`, `quotientPresheaf I (𝟙 Y)` is `U ↦ Γ(U)/I(U)`
  and `quotientToClosedNatTrans` is an isomorphism.
- For `Y = ℙ¹_k`, `I` the ideal of two distinct rational points and
  `f = 𝟙`, the global value of the section-kernel presheaf is `Γ(ℙ¹, O)/ker = k` while the sheaf
  `i_* O_{V(I)}` has global sections `k × k`; `allOpenToClosed` is injective but not surjective on
  `ℙ¹`, and `allOpenSheafComparison` is an isomorphism only after sheafification.
- `quotientToKernelNatTrans` is injective exactly when the
  extended ideal equals the kernel of restriction to the pulled-back closed subscheme, which holds
  for affine `f` (`quotientToKernel_bijective`) and fails for the open immersion
  `f : 𝔸² ∖ {0} → 𝔸²` with `I = (x, y)`: by Hartogs `Γ(X, O) = k[x, y]`, the extended ideal is
  `(x, y)` with quotient `k`, while `V(x, y) ×_Y X` is empty, so the section kernel is everything
  and the quotient is `0`.
- For `f = 𝟙` the composite comparison is the transport along
  `𝟙 ≫ g = g` followed by the componentwise identification of equal extended ideals.
- For `I = ⊤` the sheafified quotient is the zero sheaf and
  `V(I) = ∅`; for `I = ⊥` it is `O_X` and `V(I) = X`.

### 0.29 Scheme Frobenius

Scheme Frobenius is Tau Ceti's, in `TauCeti/AlgebraicGeometry/Frobenius/` and
`TauCeti/AlgebraicGeometry/Scheme/Characteristic.lean`. Its functions take characteristic `p` as
`hX : (p : Γ(X, ⊤)) = 0` with `[Fact p.Prime]`; the intrinsic condition
`TauCeti.AlgebraicGeometry.SchemeCharP X p` (`Characteristic.lean:43`, `CharP` on every stalk) is
equivalent to it by `SchemeCharP.iff_natCast_eq_zero` (`:92`). There is no group, field, reducedness,
Noetherian or finiteness assumption on the constructions, and absolute and relative maps have
distinct codomains. The declarations, all in `AlgebraicGeometry.Scheme` or
`AlgebraicGeometry.Scheme.Hom` unless stated, are:

- *Characteristic `p`*: `SchemeCharP.iff_structureMap` (`:132`), the structure map to
  `Spec (ZMod p)` being unique (`Scheme/ToSpecZMod.lean:52`), and, in `Scheme/Characteristic.lean`,
  `SchemeCharP.iff_forall_natCast_eq_zero` (`:98`), `.iff_affineOpens` (`:103`),
  `.spec_iff_natCast_eq_zero` (`:117`) and `.spec_iff` (`:126`, `CharP R p` for nontrivial `R`),
  `.charP_sections` (`:64`, nonempty opens), `.iff_of_iso`
  (`:78`), `.of_hom` (`:112`), and instances for the empty scheme, opens, products and fibre
  products (`:145`–`:168`).
- *Absolute Frobenius*: `frobenius` (`Frobenius/Basic.lean:98`; identity on points, `frobenius_base`
  `:106`, and `a ↦ a^p` on sections, `frobenius_appLE_apply` `:132`), `isIso_frobenius_app_iff`
  (`:143`, an isomorphism on sections over `U` iff `s ↦ s^p` is bijective on `Γ(X, U)`),
  `Spec_map_powRingHom` (`:185`, the affine case),
  `frobenius_naturality` (`:170`, the naturality square for every morphism),
  `isUniversalHomeomorphism_frobenius` (`Frobenius/UniversalHomeomorphism.lean:122`, with
  `universally_isHomeomorph_frobenius` `:105`; integral and
  universally injective through §0.23's instances) and `isFinite_frobenius` (`Frobenius/Finite.lean:44`,
  locally of finite type over a perfect ring).
- *Relative Frobenius*: `Hom.relativeFrobenius` (`Frobenius/Relative.lean:84`) into the twist
  `pullback π (S.frobenius p hS)`, with `relativeFrobenius_fst` (`:89`, `π₁ ∘ F_{X/S} = F_X`) and
  `relativeFrobenius_snd` (`:95`, `π₂ ∘ F_{X/S} = f`), `relativeFrobenius_naturality` (`:138`),
  `relativeFrobeniusNatTrans` (`:205`), the base-change squares `frobeniusTwistMap` (`:113`),
  `isPullback_frobeniusTwistMap` (`:162`), `isPullback_relativeFrobenius` (`:193`) and
  `isPullback_relativeFrobenius_of_isPullback` (`:180`), for arbitrary
  `S′ → S`; `isUniversalHomeomorphism_relativeFrobenius` (`UniversalHomeomorphism.lean:154`, with
  `universally_isHomeomorph_relativeFrobenius` `:141`),
  `isIso_relativeFrobenius` (`Frobenius/Etale.lean:107`, for étale `f`; Stacks, Lemma 41.14.3
  (0EBS)), for every smooth `f` the instances `flat_relativeFrobenius_of_smooth`,
  `isFinite_relativeFrobenius_of_smooth` and `locallyOfFinitePresentation_relativeFrobenius_of_smooth`
  (`Frobenius/Smooth.lean:71`, `:78`, `:86`), and
  `finrank_relativeFrobenius_of_smoothOfRelativeDimension` (`Frobenius/Smooth.lean:97`:
  for `f` smooth of relative dimension `n`, `F_{X/S}` is flat, finite and of rank `p^n` everywhere;
  `𝔸^n_S` is `AffineSpace.finrank_relativeFrobenius`, `Frobenius/AffineSpace.lean:144`).
- *Iterates and finite fields*: `iterateFrobenius` (`Frobenius/Iterate.lean:55`, with
  `iterateFrobenius_appTop_apply` `:104`, `a ↦ a^(p^r)` on global sections, and
  `iterateFrobenius_zero`, `iterateFrobenius_succ`, `iterateFrobenius_add`,
  `iterateFrobenius_naturality` `:62`, `:67`, `:79`, `:152`),
  `Hom.iterateRelativeFrobenius` (`Frobenius/Twist.lean:83`), the twist comparisons
  `iterateFrobeniusTwistZeroIso` (`:116`), `iterateFrobeniusTwistSuccIso` (`:127`) and
  `iterateFrobeniusTwistAddIso` (`:146`) with their unit,
  associativity and base-change coherence (`Frobenius/Coherence.lean:43`–`:123`),
  `iterateRelativeFrobenius_add` (`Twist.lean:193`), `isPullback_iterateRelativeFrobenius` (`:274`);
  for a finite field `k` with `#k = p^a`, `qPowerFrobenius` (`Iterate.lean:163`), the `a`-fold
  absolute iterate (`qPowerFrobenius_eq_iterated`, `:170`), which is a map over
  `k` (`qPowerFrobenius_over`, `:208`), `qPowerFrobeniusTwistIso` with
  `iterateRelativeFrobenius_qPowerFrobeniusTwistIso_hom` (`Frobenius/FiniteField.lean:44`, `:87`:
  the `a`-fold relative map is the `q`-power map), and `qPowerFrobenius_baseChange` (`:136`: base
  change of the `k`-map is the `q`-power relative map of the base change, not the absolute
  `q`-power map, which also acts on the scalars).

Prove what Tau Ceti lacks. *frobenius_prod*: for `X → S`, `Y → S` of characteristic `p`, the
absolute Frobenius of `X ×_S Y` is `pullback.map` of `F_X`, `F_Y` over `F_S` (over `Spec 𝔽_p`, the
product of `F_X` and `F_Y`). *relativeFrobenius_affine*: for `A → B` the twist of `Spec B → Spec A`
is `Spec (B ⊗_{A, F_A} A)` and the relative map is `Spec` of `b ⊗ a ↦ b^p a`.
*finrank_relativeFrobenius_of_smooth*: for `f` smooth, with locally constant relative dimension
`d(x)`, the relative Frobenius is finite locally free of rank `p^{d(x)}` at the point of the twist
corresponding to `x` under the Frobenius homeomorphism; no constant rank on `S` is assumed (the
étale-chart form is Tau Ceti's `finrank_relativeFrobenius_pullbackMap_of_etale`,
`Frobenius/AffineSpace.lean:204`; alternatively, restrict to the open and closed pieces of `X` on
which `d` is constant and apply `finrank_relativeFrobenius_of_smoothOfRelativeDimension` there).
*qPowerFrobenius_iterate*: the `r`-fold iterate of the `q`-power
map raises sections to `q^r`-th powers and is the `ar`-fold absolute iterate. (Stacks, §33.36
(0CC6), Definition 33.36.4, Lemmas 33.36.5–33.36.8, Remark 33.36.11 (0CCG); smooth étale
coordinates, Lemma 29.37.21 (054L).) *Needs:* Tau Ceti `TauCeti/AlgebraicGeometry/Frobenius/`;
Mathlib `Smooth`, `FiniteField.frobenius_pow`.

**Checks.**
- On `Spec A` the absolute Frobenius is `Spec` of `a ↦ a^p`, including nilpotents
  (`Spec_map_powRingHom`); it commutes with localisation.
- On `Spec 𝔽_{p²}` the underlying one-point space is fixed but the ring map is nontrivial.
- On `Spec 𝔽_p[ε]/(ε²)`, the absolute Frobenius pulls `ε` back to zero, so it need not be an
  isomorphism.
- The empty scheme satisfies the characteristic-`p` condition and has identity Frobenius.
- For `𝔸¹_S` the relative Frobenius has rank `p`, not one, although it is a homeomorphism.
- The relative Frobenius of every étale `S`-scheme is an isomorphism, even when `F_S` is not.
- Over `k = 𝔽_{p²}`, the absolute `p`-Frobenius of `Spec k` is not a `k`-morphism; its square is
  the identity.
- For `𝔸¹ ⊔ 𝔸²` over `S`, *finrank_relativeFrobenius_of_smooth* gives rank `p` on the first
  component of the twist and `p²` on the second; a constant-rank statement has no value here.
- For `B = A[t]`, *relativeFrobenius_affine* gives `A[t] ⊗_{A, F_A} A ≅ A[t]` with the relative map
  `t ↦ t^p`, free with basis `1, …, t^(p−1)`; on `A = 𝔽_{p²}`, `B = A` it is the identity although
  `F_A` is not.
- Over `k = 𝔽_{p²}`, the `q`-power map with `q = p²` is the identity of `Spec k`, so
  *qPowerFrobenius_iterate* gives `a ↦ a^(q^r)` on `k[t]` with `t ↦ t^(q^r)` and constants fixed,
  whereas a single absolute `p`-map is not a `k`-map.

Citations of *SchemeFrobenius.SchemeCharP*, *schemeCharP_iff_structureMap*, *schemeCharP_spec_iff*,
*schemeCharP_of_hom*, *absoluteFrobenius*, *schemeFrobeniusTwist* and the relative and iterated
Frobenius of §0.29 resolve to `SchemeCharP`, `SchemeCharP.iff_structureMap`,
`SchemeCharP.spec_iff_natCast_eq_zero`, `SchemeCharP.of_hom`, `Scheme.frobenius`, the twist
`pullback π (S.frobenius p hS)`, `Scheme.Hom.relativeFrobenius` and
`Scheme.Hom.iterateRelativeFrobenius`. In particular, of the names EtaleCohomologyFoundations F.0.4
cites, *SchemeFrobenius.relativeFrobenius* resolves to `AlgebraicGeometry.Scheme.Hom.relativeFrobenius`,
*SchemeFrobenius.iteratedSchemeFrobenius* (the absolute iterate `F_X^r`) to
`AlgebraicGeometry.Scheme.iterateFrobenius`, and *SchemeFrobenius.qPowerFrobenius* to
`AlgebraicGeometry.Scheme.qPowerFrobenius`.

### 0.30 Normal schemes, codimension-one points under finite morphisms, ramification at a point

Normal schemes, the codimension-one map and ramification at a point are Tau Ceti's, and every
statement of this subsection is proved there; consumers cite them by these names.

- *Normal schemes* (`TauCeti/AlgebraicGeometry/Scheme/Normal.lean`): the class
  `TauCeti.AlgebraicGeometry.IsNormalScheme` (`:84`; every stalk an integrally closed domain, Stacks,
  Definition 28.7.1 (033I), with both fields instances), `isNormalScheme_iff_forall_affineOpens`
  (`:153`), `isNormalScheme_iff_openCover` (`:124`; Lemma 28.7.2 (033J)),
  `IsNormalScheme.of_isOpenImmersion` (`:100`), `IsNormalScheme.isReduced` (`:177`; Lemma 28.7.3
  (033K)), `isNormalScheme_Spec_iff` (`:181`, for a domain `R`, `Spec R` is normal iff `R` is
  integrally closed),
  `IsNormalScheme.isIntegrallyClosed_of_isAffineOpen` (`:195`, for an affine open with domain
  sections) and `IsNormalScheme.isDiscreteValuationRing_stalk` (`:203`: on a locally Noetherian
  normal scheme the stalk at a point of coheight one is a discrete valuation ring; Algebra, Lemma
  10.119.7 (00PD)). Regular schemes are normal by the instance
  `TauCeti.AlgebraicGeometry.IsRegular.isNormal`
  (`TauCeti/AlgebraicGeometry/Scheme/Regular/Scheme.lean:175`), which §4.13 consumes.
- *Codimension-one points* (`TauCeti/AlgebraicGeometry/Morphisms/CodimensionOne/`, namespace
  `AlgebraicGeometry.Scheme.Hom`): `coheight_eq_one_of_coheight_apply_eq_one` (`Basic.lean:72`, for
  `f` locally quasi-finite and dominant between irreducible schemes), `coheight_apply_eq_one`
  (`FiniteType.lean:103`, for `f` finite and scheme-theoretically dominant, `X` integral and the
  target locally of finite type over a field), `coheight_apply_eq_one_of_coheight_eq_one`
  (`Normal.lean:99`, for a locally Noetherian normal target; going down, Algebra, Proposition 10.38.7
  (00H8)), `codimensionOneMap` (`Basic.lean:91`), `codimensionOneMap_surjective` (`:105`, for `f`
  surjective and locally quasi-finite between irreducible schemes, which covers finite dominant
  maps of integral schemes), `codimensionOneMap_finite_preimage_singleton` (`:117`),
  `codimensionOneMap_comp` (`:127`) and `codimensionOneMap_id` (`:138`). Without the field or the
  normality hypothesis the image of a point of coheight one can have coheight two (Stacks, Examples,
  Section 110.19 (02JE)).
- *Ramification at a point* (`TauCeti/AlgebraicGeometry/Morphisms/RamificationIdx/`):
  `AlgebraicGeometry.Scheme.Hom.ramificationIdxAt` (`Basic.lean:74`, Mathlib's
  `Ideal.ramificationIdx` of the stalk maximal ideal along `f.stalkMap x`), `ramificationIdxAt_pos`
  (`:87`, at points where `f` is quasi-finite), `ramificationIdxAt_eq_of_map_maximalIdeal_eq_pow`
  (`:151`) and `map_maximalIdeal_eq_pow_ramificationIdxAt` (`Normal.lean:76`), which identify it
  with the ramification index of the extension of discrete valuation rings (More on Algebra,
  Definition 15.113.1 (09E4)), and `ramificationIdxAt_comp` (`Basic.lean:128`, `f` flat) with
  `ramificationIdxAt_comp_of_coheight_eq_one` (`Normal.lean:60`, `e_x(f ≫ g) = e_x(f) e_{f(x)}(g)`
  for every `g`, with `f` dominant, `X` integral, `Y` locally Noetherian and normal, `f x` of
  coheight one, and no finiteness of `f` or `g`).
- *Regular quotients of a regular local ring* (`TauCeti/RingTheory/RegularLocalRing/Quotient.lean`):
  `Ideal.exists_regularSystem_of_quotient` (`:98`; Algebra, Lemma 10.106.4 (00NR)),
  `Ideal.exists_eq_span_singleton_of_height_eq_one` (`:113`) and
  `Ideal.isPrincipal_of_height_eq_one` (`:129`).

Citations of *NormalSchemes.IsNormalScheme*, *NormalSchemes.coheight_apply_eq_one*,
*NormalSchemes.coheight_apply_eq_one_of_isNormalScheme*, *NormalSchemes.codimensionOneMap*,
*NormalSchemes.codimensionOneMap_surjective*, *finite_codimensionOneMap_fiber*,
*NormalSchemes.ramificationIdxAt*, *ramificationIdxAt_eq_dvr*, *NormalSchemes.ramificationIdxAt_comp*
and *NormalSchemes.exists_regularSystem_of_quotient* to §0.30 resolve to the declarations above:
`IsNormalScheme`, `coheight_apply_eq_one`, `coheight_apply_eq_one_of_coheight_eq_one`,
`codimensionOneMap`, `codimensionOneMap_surjective`, `codimensionOneMap_finite_preimage_singleton`,
`ramificationIdxAt`, `map_maximalIdeal_eq_pow_ramificationIdxAt`,
`ramificationIdxAt_comp_of_coheight_eq_one` and `Ideal.exists_regularSystem_of_quotient`.

**Checks.**

- `Spec k[t², t³]` is integral and not normal; `Spec k[t]` is normal.
- For `x ↦ x²` on `𝔸¹_k`, `codimensionOneMap` sends the closed
  point `x = a` to `x = a²`, and the fibre over `x = 0` is one point.
- For `x ↦ x²` on `𝔸¹_k` with `2` invertible in `k`, the
  ramification index is `2` at `x = 0` and `1` at `x = 1`.
- In `k[x, y]_{(x, y)}` the quotient by
  `y − x²` is regular and `y − x² ∉ 𝔪²`; the quotient by `y² − x³` is not regular.

### 0.31 G-rings under henselization and adic completion

For a ring `R` and an ideal `I ⊆ R`, `(R^h, I^h)` is the henselization of §0.12, Tau Ceti's
`(TauCeti.Henselization.algebra I, TauCeti.Henselization.extended I)`. Prove
*IsGRing.regularAlgebraMap_adicCompletion_of_ideal*: for a G-ring `A`
(`TauCeti.Excellence.IsGRing`) and every ideal `J ⊆ A`, the completion map `A → lim_n A/J^n`
(Mathlib's `AdicCompletion J A`) is regular in the sense of `TauCeti.Excellence.RegularAlgebraMap`,
that is, flat with geometrically regular fibres (Stacks, Tag 0AH2). Prove *IsGRing.henselization*:
for a G-ring `R` and every ideal `I ⊆ R`, `R^h` is a G-ring (Stacks, Tag 0AH3). These two
statements rest on those tags and are not derived here. Prove
*IsGRing.henselization_adicCompletion*: for a `ℤ`-algebra `R` of finite type and an ideal
`I ⊆ R`, the completion map `R^h → lim_n R^h/(I^h)^n` is regular, and Tau Ceti's
`TauCeti.Henselization.completionEquiv` identifies its target with the `I`-adic completion of `R`
as an `R`-algebra. Its route: `ℤ` is excellent, hence a G-ring (`excellent_examples`), so `R` is a
G-ring by *IsGRing.of_finiteType* (§0.21), and the two preceding statements apply to `R^h` and
`I^h`. None of the three statements asks for a local ring or a maximal ideal.

*Needs:* §0.12, §0.13 (for the Checks), §0.21; Tau Ceti `TauCeti.Henselization.algebra`,
`TauCeti.Henselization.extended`, `TauCeti.Henselization.completionEquiv`, `TauCeti.Excellence.IsGRing`,
`TauCeti.Excellence.RegularAlgebraMap`; Mathlib `AdicCompletion`, `Algebra.FiniteType`.

**Checks.**
- For `I = 0` the henselization is `R` and the completion along `0` is `R`; the map is the
  identity, which is regular.
- For `R = ℤ` and `I = (p)`, `R^h = ℤ_{(p)}^h` (§0.13's *henselization_recognition*) and the map
  is `ℤ_{(p)}^h → ℤ_p`: its fibre over the generic point is `ℚ_p`, a field extension of
  characteristic zero and hence geometrically regular, and its fibre over the closed point is
  `𝔽_p`.
- For `R = ℤ[t]` and `I = (t)`, `R^h/I^h ≅ R/I = ℤ` is not local, so `R^h` is not a local ring,
  and the target of the map is `ℤ[[t]]`; a statement for local G-rings alone does not reach this
  case.

### 0.32 Flat monomorphisms induce isomorphisms of local rings

Let `j : X → Z` be a flat monomorphism of schemes. Prove that for every `x ∈ X`, with `z = j(x)`, the
local homomorphism `𝒪_{Z,z} → 𝒪_{X,x}` is an isomorphism. Route: `Spec 𝒪_{X,x} → X` is a monomorphism,
since it factors through an affine open `V ∋ x` as the spectrum of a localization, a ring epimorphism,
followed by an open immersion. So `Spec 𝒪_{X,x} → Z` is a monomorphism; it factors through
`Spec 𝒪_{Z,z}`, so `Spec 𝒪_{X,x} → Spec 𝒪_{Z,z}` is a monomorphism. It is flat, surjective because a
flat local homomorphism of local rings is faithfully flat, and quasi-compact because its source is
affine, so it is an isomorphism (Mathlib's `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`).

*Needs:* Mathlib `AlgebraicGeometry.Flat`, `AlgebraicGeometry.Flat.isIso_of_surjective_of_mono`,
`AlgebraicGeometry.Scheme.Hom.stalkMap`.

**Checks.**
- The squaring map `𝔸¹_k → 𝔸¹_k`, `x ↦ x²`, is flat (free of rank two) and not a monomorphism; at the
  origin it gives `k[x]_{(x)} → k[x]_{(x)}`, `x ↦ x²`, which is not onto: `x = f(x²)/g(x²)` with
  `g ≠ 0` would give `x·g(x²) = f(x²)`, whose two sides have only odd and only even degrees.
- Open immersions and the spectrum of a localization of a ring are flat monomorphisms, with the
  identity on local rings.
- Flatness is needed: the closed point `Spec k → 𝔸¹_k` at the origin is a monomorphism, and
  `k[x]_{(x)} → k` is not injective.

### 0.33 Fibres, the projection formula, ranks and duality of direct images along affine and finite locally free morphisms

For `f : X → Y` affine and `M` quasi-coherent, Tau Ceti has `H^i(Y, f_*M) ≅ H^i(X, M)` for every
`i` (`AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`) and the equality of
Euler characteristics over a field (`AlgebraicGeometry.Scheme.Hom.eulerCharBelow_pushforward_of_isAffineHom`),
base change of `f_*` along every cartesian square
(`AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`), and, for every
morphism `f` and every finite locally free `E` on `Y`, the projection formula
`f_*M ⊗ E ≅ f_*(M ⊗ f^*E)` (`AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`). For `f`
finite, flat and locally of finite presentation, `f_*` keeps finite local freeness
(`AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_pushforward`) and the rank of `f_*O_X` at
`y` is Mathlib's `AlgebraicGeometry.Scheme.Hom.finrank f y`
(`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.rank_pushforward_unit_apply`). Prove the
following.

- *pushforward_fibre*: for `f` affine, `y ∈ Y` and `M` quasi-coherent on `X`, the fibre
  `(f_*M)_y ⊗ κ(y)` is the module of global sections of the restriction of `M` to the
  scheme-theoretic fibre `X_y`; this is base change along `Spec κ(y) → Y`.
- *affineProjectionFormula*: for `f` affine, `M` quasi-coherent on `X` and `G` quasi-coherent on
  `Y`, the canonical projection morphism `G ⊗ f_*M → f_*(f^*G ⊗ M)` (Tau Ceti's
  `AlgebraicGeometry.Scheme.Hom.tensorPushforwardHom`) is an isomorphism; with the symmetry of the
  tensor product on both sides, `f_*(M ⊗ f^*G) ≅ f_*M ⊗ G`. Neither flatness nor finiteness is asked
  of `G`. For finite locally free `G` the morphism is invertible for every `f`
  (`AlgebraicGeometry.Scheme.Hom.isIso_tensorPushforwardHom`), and it is the forward map of the
  projection formula cited above.
- *rank_pushforward*: for `f` finite, flat and locally of finite presentation of constant rank `r`
  and `M` finite locally free of constant rank `m` on `X`, `f_*M` is finite locally free of constant
  rank `r·m`. The fibre `X_y` is the spectrum of an artinian `κ(y)`-algebra of dimension `r`, over
  which a projective module of constant rank `m` is free.
- *finiteFlatDualizing*: for `f` finite, flat and locally of finite presentation, let `ω_f` be the
  quasi-coherent `O_X`-module whose direct image is `Hom_{O_Y}(f_*O_X, O_Y)` with its
  `f_*O_X`-module structure (through `relativeSpec_modulesEquiv` of §0.2). Then
  `Hom_{O_Y}(f_*O_X, G) ≅ f_*(ω_f ⊗ f^*G)` for every quasi-coherent `G` on `Y`;
  `(f_*M)^∨ ≅ f_*(M^∨ ⊗ ω_f)` naturally in finite locally free `M` on `X`;
  `ω_{g∘f} ≅ ω_f ⊗ f^*ω_g` for a second such morphism `g : Y → Z`; `ω_f ≅ O_X` when `f` is an
  isomorphism; and `ω_f` is coherent when `Y` is locally noetherian. No noetherian hypothesis enters
  the first four statements. For `Y` noetherian, `ω_f` is §2.20's relative dualising module
  *relativeDualizingModule* in relative dimension 0; this section states the duality over any base
  and without the derived category.

Route for *affineProjectionFormula*: affine opens form a basis of `Y`, so it suffices that the
morphism is bijective on sections over every affine open `V = Spec A` of `Y`. There `f⁻¹V = Spec B`
is affine, `f_*M` is quasi-coherent (§0.4, `f` being quasi-compact and separated) and so is `f^*G`
(`AlgebraicGeometry.Scheme.Modules.isQuasicoherent_pullback`). The sections over an affine open of a
tensor product of quasi-coherent modules are the tensor product of the sections
(`AlgebraicGeometry.Scheme.Modules.bijective_μ_sectionsFunctor`), and those of `f^*G` over `f⁻¹V`
are `B ⊗_A G(V)` (`AlgebraicGeometry.Scheme.Hom.isBaseChange_pullbackTildeSections`). So the
morphism on sections over `V` is `G(V) ⊗_A M(f⁻¹V) → (B ⊗_A G(V)) ⊗_B M(f⁻¹V)`,
`g ⊗ m ↦ (1 ⊗ g) ⊗ m`, the inverse of the cancellation isomorphism
`(B ⊗_A G(V)) ⊗_B M(f⁻¹V) ≅ G(V) ⊗_A M(f⁻¹V)`.

Route for *finiteFlatDualizing*: `B = f_*O_X` is a finite locally free `O_Y`-algebra, and `f_*`
identifies quasi-coherent `O_X`-modules with quasi-coherent `B`-modules (§0.2). As `B` is finite
locally free, `Hom_{O_Y}(B, G) ≅ Hom_{O_Y}(B, O_Y) ⊗_{O_Y} G` compatibly with the `B`-actions, and
the right side is `f_*ω_f ⊗_B (B ⊗_{O_Y} G)`, the direct image of `ω_f ⊗ f^*G`. Restriction of
scalars from `B` to `O_Y` is left adjoint to `Hom_{O_Y}(B, −)`, so `Hom_{O_Y}(N, O_Y) ≅ Hom_B(N, f_*ω_f)`
for `B`-modules `N` locally of finite presentation; for `N = f_*M` this is
`f_*Hom_{O_X}(M, ω_f) = f_*(M^∨ ⊗ ω_f)`. The same adjunction for `g`, followed by the first formula
with `G = ω_g`, gives `ω_{g∘f}`. Over a locally noetherian `Y`, `f_*ω_f` is finite locally free, so
`ω_f` is coherent.

*Needs:* §§0.2 and 0.4; Mathlib `AlgebraicGeometry.Scheme.Hom.finrank`,
`AlgebraicGeometry.IsAffineHom`; Tau Ceti
`AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`,
`AlgebraicGeometry.Scheme.Hom.eulerCharBelow_pushforward_of_isAffineHom`,
`AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`,
`AlgebraicGeometry.Scheme.Hom.tensorPushforwardHom`,
`AlgebraicGeometry.Scheme.Hom.isIso_tensorPushforwardHom`,
`AlgebraicGeometry.Scheme.Modules.isQuasicoherent_pullback`,
`AlgebraicGeometry.Scheme.Modules.bijective_μ_sectionsFunctor`,
`AlgebraicGeometry.Scheme.Hom.isBaseChange_pullbackTildeSections`,
`AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`,
`AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_pushforward`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.rank_pushforward_unit_apply`.

**Checks.**
- *The coefficient need not be locally free.* For `f : Spec ℤ[t] → Spec ℤ`, `M = O` and `G` the
  module `ℤ/2`, both sides of *affineProjectionFormula* are `𝔽₂[t]` and the morphism is
  `1 ⊗ t^i ↦ (1 ⊗ 1) ⊗ t^i`; `G` is torsion, so it is not finite locally free and the Tau Ceti
  formula does not apply.
- *Affineness is needed.* For the open immersion `j : U = 𝔸² ∖ {0} → 𝔸² = Spec k[x, y]` over a
  field (quasi-compact and separated, not affine), `M = O_U` and `G = O/(x)`: `j_*O_U = O` (Hartogs),
  so `G ⊗ j_*O_U` has global sections `k[y]`, while `j^*G` is the structure sheaf of the punctured
  line `{x = 0, y ≠ 0}`, so `j_*(j^*G)` has global sections `k[y, y⁻¹]`. The projection morphism is
  the inclusion `k[y] → k[y, y⁻¹]`, which misses `y⁻¹`.
- For `f : Spec k[s, t]/(s, t)² → Spec k` (rank 3), `ω_f` is the `k`-dual of `A = k[s, t]/(s, t)²`,
  which needs two generators over `A` (the duals of `s` and `t`). So `ω_f ≇ O_X`, and
  `(f_*O_X)^∨ ≇ f_*(O_X^∨)` as `f_*O_X`-modules: the rule "the dual of a direct image is the direct
  image of the dual" fails. For the Gorenstein algebra `k[t]/(t²)`, `ω_f ≅ O_X`.
- For `t ↦ t^p` on `𝔸¹` over a field of characteristic `p`, the rank is `p`, and the direct image
  of a rank-2 bundle has rank `2p`.

### 0.34 The diagonal of a universally injective morphism

Let `f : X → Y` be separated, locally of finite type and universally injective. Prove
*diagonal_isThickening_of_universallyInjective*: the diagonal `X → X ×_Y X` is a closed immersion
that is surjective (Mathlib `AlgebraicGeometry.universallyInjective_eq_diagonal`), its ideal is of
finite type and therefore locally nilpotent, and it is nilpotent when `X ×_Y X` is noetherian. Prove
the two consequences:

- for `f` finite and universally injective and `M` quasi-coherent on `X`, `f^*f_*M` is the direct
  image along the first projection `X ×_Y X → X` of the pull-back of `M` along the second (base
  change for the affine `f`, §0.33), a module on a thickening of the diagonal;
- a section `j : S → P` of a separated, locally of finite type, universally injective morphism
  `P → S` is a surjective closed immersion with locally nilpotent ideal.

Route: the diagonal of a separated morphism is a closed immersion; it is surjective by Mathlib's
criterion; it is a section of a projection that is locally of finite type, so its ideal is of finite
type; and a finitely generated ideal contained in the nilradical is locally nilpotent. The section
`j` is the base change of the diagonal of `P → S` along `(j ∘ p, id)`.

*Needs:* §§0.23 and 0.33; Mathlib `AlgebraicGeometry.universallyInjective_eq_diagonal`.

**Checks.**
- For `t ↦ t^p` on `𝔸¹` over a field of characteristic `p`, `X ×_Y X = Spec k[t, u]/((u − t)^p)`,
  and the diagonal ideal `(u − t)` has nilpotency order exactly `p`.
- For `Spec k ⊔ Spec k → Spec k`, which is not universally injective, the diagonal is open and
  closed but not surjective.
- The section `Spec k → Spec k[ε]/(ε²)` of the structure morphism `Spec k[ε]/(ε²) → Spec k` has
  ideal `(ε)`, of square zero; it is not an isomorphism (lengths `1` and `2`).

### 0.35 Frobenius on line bundles, thickenings and fibres

Let `X` be a scheme of characteristic `p` and `F = F_X^e` the `e`-th iterate of the absolute
Frobenius of §0.29. Prove:

- (a) *frobenius_pullback_lineBundle*: for a line bundle `L` there is a canonical isomorphism
  `F^*L ≅ L^{⊗p^e}` sending the pull-back of a local section `s` to `s^{⊗p^e}`.
- (b) *frobenius_preimage_zeroScheme*: for a section `x` of a line bundle and `m ≥ 1`,
  `F^{−1}(V(x^m)) = V(x^{m p^e})` as closed subschemes, so the square formed by
  `V(x^{m p^e}) → V(x^m)` over `F` is cartesian.
- (c) *frobenius_pushforward_fibre*: for `M` quasi-coherent and a point `x`, the fibre
  `(F_*M)_x ⊗ κ(x)` is `M_x/𝔪_x^{[p^e]}M_x`, where `𝔪_x^{[p^e]}` is the ideal generated by the
  `p^e`-th powers of the elements of `𝔪_x` and `κ(x)` acts through its `p^e`-th power map. This is
  the fibre formula of §0.33 for the affine morphism `F`.
- (d) *frobenius_maximalIdeal*: `F` sends `𝔪_{F(x)}` into `𝔪_x^{p^e}`, hence into `𝔪_x²` when
  `p^e ≥ 2`.
- (e) *finrank_frobenius_of_smooth*: if `X` is smooth of pure relative dimension `n` over a perfect
  field `k`, then `F` is finite, flat and of rank `p^{ne}` at every point. It is the relative
  Frobenius (`finrank_relativeFrobenius_of_smoothOfRelativeDimension`, rank `p^{ne}` for the
  iterate) followed by the isomorphism from the Frobenius twist to `X`, which exists because `k` is
  perfect.

Route: (a) and (b) are local on `X` and reduce to `a ↦ a^{p^e}` on sections
(`iterateFrobenius_appTop_apply`); (c) is base change along `Spec κ(x) → X` (§0.33); (d) is the
formula on sections; (e) composes the relative Frobenius with the base change of `F_k^e`, an
isomorphism for perfect `k`.

*Needs:* §§0.29 and 0.33; Mathlib `AlgebraicGeometry.Scheme.Hom.finrank`.

**Checks.**
- On `𝔸¹ = Spec k[t]`, `F^{−1}(V(t)) = V(t^p)`, not `V(t)`. For `k` perfect the fibre of `F_*O` at
  the origin is `k[t]/(t^p)`, with `k` acting through its `p`-th power map, of dimension `p`, the
  rank of `F`. For `k = 𝔽₂(s)` it has dimension 4, with basis `1, s, t, st`, which is why (e) asks
  for `k` perfect.
- Over a perfect field the rank of `F^e` is `p^{2e}` on a smooth surface and `p^e` on a smooth
  curve.
- On `ℙ¹` over a perfect field of characteristic `2`, `F^*O(1) ≅ O(2)` by (a), not `O(1)`, although
  `F` is a homeomorphism.

### Examples

The acceptance instances of Layer 0: the henselization of `ℤ_{(p)}` is the algebraic `p`-adic
integers (§0.12); `ℤ` and every field are excellent, Nagata, universally catenary and Cohen–Macaulay
(§§0.16–0.21); the cusp normalisation is a universal homeomorphism and the node normalisation is not
(§0.23); `(ℙ¹_{𝔽_p})^perf` is perfectly proper and `(𝔸¹)^perf` is not (§0.25); Hartogs holds on
`𝔸² ∖ {0}` and fails on `𝔸¹ ∖ {0}` (§0.6).

### Dependencies

Mathlib and Tau Ceti as listed under supplier contracts; AlgebraicVectorBundles L0A–L2A (§§0.1–0.3);
StableReduction Layer 2 (§0.3); Tau Ceti `FinitelyPresentedSheaf` (§§0.4–0.6);
Tau Ceti's scheme Frobenius of §0.29 (absolute Frobenius `AlgebraicGeometry.Scheme.frobenius` and
its iterates `AlgebraicGeometry.Scheme.iterateFrobenius`, for §§0.24–0.26 on characteristic-`p`
schemes);
§0.23a / `universalHomeomorphismEtaleEquivalence`
(§0.24, with no coefficient restriction); Tau Ceti's relative spectrum
(`CommMon.relativeSpecLift`) and Mathlib's Zariski's Main Theorem
(`Mathlib/AlgebraicGeometry/ZariskisMainTheorem.lean`) for §0.2a. No later layer of this roadmap.

## Layer 1: descent, algebraic spaces and stacks

Descent and the two-categorical geometry built on it. Mathlib supplies the fpqc, fppf and étale
topologies with subcanonicity, pseudofunctor descent (`DescentData`, `IsPrestack`, `IsStack`),
relative representability with the diagonal criterion and comonadicity of extension of scalars
along faithfully flat maps; Tau Ceti supplies fppf quotients of affine groups, faithfully flat
descent of Hopf-algebra points, line bundles and Galois descent of vector spaces; StableReduction
Layer 2 supplies polarised descent. Effective descent of affine schemes along a flat surjective
quasi-compact morphism (Stacks, Lemma 35.37.1 (0245)) is ModularCurves 0E, on the same Tau Ceti
descent data; §1.1a extends it to flat surjective morphisms locally of finite presentation. Layer 1 proves fpqc descent of quasi-coherent modules as a stack and gluing of
sheaves; builds the category of algebraic spaces with étale-equivalence-relation quotients,
presentations, points, étale-local and separation properties and the small étale site; group spaces,
actions, groupoids, stabilizers, torsors and their classes, contracted products, twisting,
categorical and geometric quotients and Artin's bootstrap; stacks in groupoids, stackification,
2-fibre products, representable morphisms, algebraic and Deligne–Mumford stacks, inertia, quotient and
root stacks and quasi-coherent modules on stacks; cohomologically affine morphisms and linearly
reductive group schemes; moduli functors with fine and coarse moduli
spaces, Keel–Mori and tame stacks; and the Galois gerbs of Langlands–Rapoport.

**Conventions of this layer.** Presheaves are functors `Scheme.{u}ᵒᵖ ⥤ Type u` (Tau Ceti's
`TauCeti.AlgebraicGeometry.SchemePresheaf`);
where the Stacks Project bounds a site by a cardinal, the universe takes its place. Algebraic spaces
over `S` are algebraic spaces with a map to `h_S`. Fibres of stacks need not be groupoids; stacks in
groupoids are required where the source requires them. A morphism of spaces or stacks is proper when
it is separated, of finite type and universally closed on the topological spaces of §1.7.
`Cat`-valued pseudofunctors on `LocallyDiscrete Scheme.{u}ᵒᵖ` are Tau Ceti's
`TauCeti.AlgebraicGeometry.SchPseudofunctor`. Cohomology and
site comparisons are Layer 2; Picard schemes are Layer 3; formal geometry is Layer 4; banded gerbes
and their `H²` classification are AlgebraicModuliForArithmeticGeometry; perfect-site variants are
GeometricSatakeAndFusion.

### 1.1 Descent of quasi-coherent modules and of sheaves

The pseudofunctor `T ↦ QCoh(T)` with pullback and its coherence isomorphisms is Tau Ceti's
`TauCeti.AlgebraicGeometry.Descent.qcohPseudofunctor : SchPseudofunctor` (`TauCeti/AlgebraicGeometry/Descent/QuasicoherentSheaf/Basic.lean:193`;
Stacks, Lemma 17.10.4 (01BG)): the full sub-pseudofunctor of `Descent.modulesPseudofunctor` (`:73`)
on the property `Descent.isQuasicoherent` (`:167`), with `qcohPseudofunctor_obj` (`:197`),
`qcohPseudofunctor_map_toFunctor` (`:218`) and `qcohPseudofunctor_not_isGroupoid` (`:308`). Prove
`qcoh_fpqc_descent`: it is a stack for
Mathlib's `fpqcTopology` (descent data for quasi-coherent modules along an fpqc covering are
effective and morphisms descend), by Mathlib's comonadicity of extension of scalars along a
faithfully flat ring map in the affine case and gluing in general (Stacks, Proposition 35.5.2
(023T)). Prove `sheaf_stack`: for a site `C`, the pseudofunctor `U ↦ Sh(C/U)` is a stack, and so is
`U ↦ Sh(C/U, Ab)` (Stacks, Lemmas 7.26.1 (04TQ), 7.26.4 (04TR) for sheaves of sets; Lemma 7.26.5
(04TS) makes `Sh(C/U)` equivalent to glueing data along a covering, compatibly with finite products,
so the same holds for abelian group objects, which are the abelian sheaves). *Needs:* Tau Ceti
`TauCeti/AlgebraicGeometry/Descent/QuasicoherentSheaf/Basic.lean`; Mathlib `Pseudofunctor`, `IsStack`,
`DescentData`, `fpqcTopology`, `comonadicExtendScalars` (`Mathlib/Algebra/Category/ModuleCat/Descent.lean`).

**Checks.**
- Over `Spec R → Spec S` faithfully flat, descent data on an
  `R`-module are the comodule structures for the comonad of Mathlib's `comonadicExtendScalars`.
- For nonempty `T`, `QCoh(T)` is not a groupoid (the zero map `O → O` is not
  an isomorphism; Tau Ceti's `Descent.qcohPseudofunctor_not_isGroupoid`), so this stack is not a
  stack in groupoids (§1.18).
- For the Zariski site of a scheme, sheaves glue along open covers.

### 1.1a Effective descent of affine, quasi-affine and separated locally quasi-finite morphisms

"Locally quasi-finite" is the Stacks notion, `LocallyOfFiniteType` together
with Mathlib's `LocallyQuasiFinite` (see §1.2).

Descent data along a single morphism `p : S' ⟶ S` are Tau Ceti's `TauCeti.DescentDatum p X` for
`X : Over S'` (action form, `TauCeti/CategoryTheory/Limits/Shapes/Pullback/DescentDatum.lean:86`),
with their morphisms `TauCeti.DescentDatum.Hom`, the canonical datum
`TauCeti.DescentDatum.baseChange p X₀` of `X₀ : Over S` (`:518`) and the restriction
`TauCeti.DescentDatum.pullbackAlong` over a morphism to `S` (`:381`). Tau Ceti proves that
morphisms descend along `p` when the base changes of `p` are effective epimorphisms, so that a
model is unique up to unique isomorphism (`TauCeti.DescentDatum.Hom.descend`, `Hom.descendIso`,
`TauCeti/CategoryTheory/EffectiveEpi/Descent.lean:312`, `:368`), and that a datum on a scheme affine
over `S'` is effective when `p` is affine and flat, with a model affine over `S`
(`TauCeti.DescentDatum.isIso_toBaseChangeDescended_hom`, `isAffineHom_descended_hom`,
`TauCeti/AlgebraicGeometry/Descent/AffineMorphism.lean:405`, `:130`). A datum `D` is *effective*
when there are `X₀ : Over S`, its *model*, and a morphism of descent data `baseChange p X₀ ⟶ D`
whose underlying morphism is an isomorphism; then `X₀ ⟶ S` has every property of `X ⟶ S'` that
descends along `p`, by Mathlib's `MorphismProperty.of_isPullback_of_descendsAlong`
(`Mathlib/CategoryTheory/MorphismProperty/Descent.lean:40`). In this subsection `p` is surjective,
flat, and quasi-compact or locally of finite presentation. Then `p` and its base changes are
effective epimorphisms (Mathlib's instances in `Mathlib/AlgebraicGeometry/Sites/Fpqc.lean:116` and
`:125`), and `{p}` is an fpqc covering in the sense of the Stacks Project, which is where the Stacks
results below are stated (for `p` locally of finite presentation by Topologies, Lemma 34.9.7
(022C)).

Prove, for such `p` and `D : TauCeti.DescentDatum p X`:

- **Stable opens.** An open `W` of `X` is *stable* under `D` when the action maps `S' ×_S W` into
  `W`; `D` then restricts to a descent datum on `W`. If `D` has a model `X₀`, the stable opens of
  `X` are exactly the preimages of the opens of `X₀`, and the restriction of `D` to the preimage of
  an open `V` of `X₀` has model `V` (Stacks, Lemma 35.13.6 (03N0)).
- **Refinement.** For `q : T ⟶ S'` such that `q ≫ p` is again surjective, flat, and quasi-compact
  or locally of finite presentation, pulling `D` back along `q` gives a descent datum relative to
  `q ≫ p` on `X ×_{S'} T`. This refinement is fully faithful on descent data, so `D` is effective
  iff its refinement is (Stacks, Lemma 35.35.11 (02W0) and the proof of Lemma 35.36.2 (02W3)).
- **Gluing over the base.** If the restriction `D.pullbackAlong U.ι` is effective for every affine
  open `U` of `S`, so is `D`: the models over the affine opens are identified over their
  intersections by uniqueness of models, and they glue (the second half of the proof of Stacks,
  Lemma 35.36.2 (02W3)).
- **Affine morphisms.** If `X ⟶ S'` is affine, `D` is effective, with a model affine over `S`
  (Stacks, Lemma 35.37.1 (0245)). For `p` quasi-compact, effectiveness is ModularCurves 0E (its
  Layer 0.5), on the same `TauCeti.DescentDatum`, and it is not proved again here; the model is
  affine over `S` by Tau Ceti's instance
  `AlgebraicGeometry.IsAffineHom.descendsAlong_surjective_inf_flat_inf_quasiCompact`
  (`TauCeti/AlgebraicGeometry/Descent/MorphismProperty.lean:122`). For `p` locally of finite
  presentation it reduces to that case: by gluing over the base, `S` may be taken affine; finitely
  many affine opens of `S'` have images covering `S`, since `p` is open (Stacks, Lemma 29.26.10
  (01UA)), and refinement along their disjoint union, over which `X` is still affine, makes `S'`
  affine and `p` quasi-compact. With `S`, `S'` and `X` affine, effectiveness is Tau Ceti's
  `TauCeti.DescentDatum.exists_isAffine_baseChange_hom_isIso`
  (`TauCeti/AlgebraicGeometry/Descent/Affine.lean:532`, for any flat `p` of affine schemes), so this
  case does not wait for ModularCurves 0E.
- *DescentDatum.exists_baseChange_hom_isIso_of_isStable_cover*: **gluing over stable opens
  upstairs.** If `X` is covered by stable opens `W_i` such that each restriction of `D` to `W_i` is
  effective, then `D` is effective (Stacks, Lemma 35.35.13 (0AP4); Stacks states it for `p`
  quasi-compact, and its proof uses only Lemma 35.13.6 (03N0) and the descent of morphisms of
  Remark 35.35.12 (040L), which hold for every fpqc covering, so it covers `p` locally of finite
  presentation as well). The models of the `W_i ∩ W_j` are opens of the models of `W_i` and `W_j`
  (stable opens above), the identifications descend uniquely (`TauCeti.DescentDatum.Hom.descend`),
  so they form gluing data whose cocycle condition holds by uniqueness of descended morphisms; the
  glued scheme is a model of `D`. This is the upstairs counterpart of gluing over the base.
- *DescentDatum.exists_isQuasiAffineHom_baseChange_hom_isIso*: **quasi-affine morphisms.** If
  `X ⟶ S'` is quasi-affine (§0.2a), `D` is effective, with a model quasi-affine over `S` (Stacks,
  Lemma 35.38.1 (0247)). The route is Stacks'. By flat base change of `(X.hom)_* O_X` along the
  two projections (§0.1's `pushforwardAlgebra_baseChange`), the action of `D` induces a descent
  datum on the relative spectrum `W` of `(X.hom)_* O_X` over `S'`, and the canonical morphism
  `X ⟶ W` of §0.2a is a morphism of descent data and a quasi-compact open immersion with stable
  image. `W` is affine over `S'`, so its datum is effective by the affine case, and `D` is its
  restriction to the stable open `X`, effective by stable opens above. The model is quasi-affine by
  §0.2a's descent of quasi-affineness.
- **Saturation.** For `p` surjective, flat, quasi-compact and locally of finite presentation and
  `W¹ ⊆ X` a quasi-compact open, the saturation `D.act '' (S' ×_S W¹)` is a stable quasi-compact
  open containing `W¹`. It is open because `D.act` is universally open (the second projection
  composed with the isomorphism of the datum, a base change of `p`), quasi-compact as the image of
  the quasi-compact `S' ×_S W¹`, and stable by the cocycle condition.
- *DescentDatum.exists_baseChange_hom_isIso_of_locallyQuasiFinite*: **fppf descent of separated
  locally quasi-finite morphisms.** For `p` surjective, flat and locally of finite presentation and
  `D` with `X ⟶ S'` separated, locally of finite type and `LocallyQuasiFinite`, `D` is effective,
  and the model `X₀ ⟶ S` has the same three properties (Stacks, Lemma 37.57.1 (02W8)). Route: by
  gluing over the base, `S` may be taken affine; finitely many affine opens of `S'` have images
  covering `S`, since `p` is open (Stacks, Lemma 29.26.10 (01UA)), and refinement along their
  disjoint union makes `S'` affine and `p` quasi-compact. Cover `X` by the saturations of its affine opens. Each is a stable quasi-compact
  open, hence quasi-compact over the affine `S'`, and so quasi-affine over `S'` by §0.2a's
  *IsQuasiAffineHom.of_locallyQuasiFinite*; the restriction of `D` to it is effective by quasi-affine
  descent; glue by gluing over stable opens upstairs. The model has the three properties by the
  descent of `IsSeparated` (§0.2a), `LocallyOfFiniteType` (Mathlib) and `LocallyQuasiFinite`
  (below).
- *LocallyQuasiFinite.descendsAlong*: the instance
  `MorphismProperty.DescendsAlong (@LocallyOfFiniteType ⊓ @LocallyQuasiFinite)
  (@Surjective ⊓ @Flat ⊓ @QuasiCompact)`, whose fppf form follows as in §0.2a (Stacks, Lemma
  35.23.26 (02VI): finite type descends, and quasi-finiteness at a point is read on the fibre, which
  base change along a field extension preserves and reflects).
- **Sheaves representable after base change.** Let `J` be a subcanonical Grothendieck topology on
  `Scheme.{u}` in which the sieve generated by `p` covers `S` (Mathlib's `Scheme.fppfTopology` when
  `p` is locally of finite presentation), `F` a `J`-sheaf with a map `F → h_S`, and `X` a scheme
  over `S'` with an isomorphism `h_X ≅ F ×_{h_S} h_{S'}` over `h_{S'}`. Yoneda is fully faithful
  and preserves pullbacks, so the canonical descent datum of `F ×_{h_S} h_{S'}` relative to `h_p`
  (`TauCeti.DescentDatum.baseChange` in presheaves) comes from a unique descent datum `D_F` on `X`
  relative to `p`. If `D_F` is effective with model `X₀`, then `h_{X₀} ≅ F` over `h_S`: the two
  `J`-sheaves have base changes to `h_{S'}` identified compatibly with their canonical descent
  data, and such an identification descends along the covering `{p}` by the sheaf condition,
  applied for each scheme `T` over `S` to the sieve generated by `T ×_S S' → T`, which covers `T`
  (Stacks, Lemma 35.39.1 (02W5), stated there for the Zariski, étale, smooth, syntomic and fppf
  topologies; for a general `J` it is this sheaf-condition argument).

*Needs:* §0.1, §0.2a, §0.6 (for the Hartogs Check); Tau Ceti
`TauCeti.DescentDatum` with `Hom`, `baseChange`, `pullbackAlong`, `Hom.descend`, `Hom.descendIso`,
`IsAffineHom.descendsAlong_surjective_inf_flat_inf_quasiCompact`,
`TauCeti.AlgebraicGeometry.SchemePresheaf`; Mathlib `MorphismProperty.DescendsAlong`,
`MorphismProperty.of_isPullback_of_descendsAlong`, the effective-epimorphism instances of
`Mathlib/AlgebraicGeometry/Sites/Fpqc.lean`, `LocallyOfFinitePresentation`, `LocallyOfFiniteType`,
`LocallyQuasiFinite`, `IsSeparated`, `Scheme.fppfTopology`, `GrothendieckTopology.Subcanonical`,
`Presheaf.IsSheaf`, `yoneda`.

**Checks.**
- Galois descent along `Spec ℂ → Spec ℝ`, where a descent datum is a semilinear involution `σ`
  covering complex conjugation. On `W = 𝔸²_ℂ` with `σ` conjugating coordinates, the open
  `W ∖ {(i, 0)}` is not stable (its conjugate is `W ∖ {(−i, 0)}`), while
  `X = W ∖ {(i, 0), (−i, 0)}` is stable and quasi-affine over `Spec ℂ`. The relative spectrum of
  its functions is `W` (Hartogs, §0.6: the removed set has codimension two), and `X` descends to
  the quasi-affine `𝔸²_ℝ ∖ V(x² + 1, y)`.
- Gluing is needed. Along `Spec ℂ → Spec ℝ`, let `X = ∐_{n ∈ ℤ} Spec ℂ` with `σ` sending the
  component `n` to `−n` by complex conjugation. `X → Spec ℂ` is separated and locally quasi-finite,
  not quasi-compact. The stable quasi-compact opens are the finite unions of the orbits `{n, −n}`,
  so no single one covers `X`; the datum descends to `Spec ℝ ⊔ ∐_{n ≥ 1} Spec ℂ`, the orbit `{0}`
  giving `Spec ℝ` and each orbit `{n, −n}`, `n ≥ 1`, giving `Spec ℂ` as an `ℝ`-scheme
  (`Spec ℂ ×_ℝ Spec ℂ ≅ Spec ℂ ⊔ Spec ℂ`).
- Separatedness cannot be dropped. Along the finite étale cover `𝔸¹_ℂ → 𝔸¹_ℝ`, let `X` be the affine
  line with doubled origin over `𝔸¹_ℂ` (étale, quasi-compact, not separated), with `σ` conjugating
  the coordinate and exchanging the two origins. The datum is not effective: a model `Y` over
  `𝔸¹_ℝ` would have one point `y` under both origins, and the base change to `ℂ` of an affine open
  of `Y` containing `y` would be an affine, hence separated, open of `X` containing both origins.
- Quasi-finiteness cannot be dropped: Stacks, Lemma 110.68.1 (08KF) gives an étale covering and a
  descent datum on a projective morphism that is not effective in schemes.
- The saturation of `W¹ = Spec ℂ` (the component `n = 1`) in the second Check is the orbit
  `{1, −1}`.
- The canonical datum on `X₀ ×_S S'` is effective with model `X₀`; the empty datum descends to the
  empty scheme.

### 1.2 Fppf descent of quasi-finite morphisms

Prove `quasiFiniteDescent`: for an fppf sheaf `F` with a map `f : F → h_S` and an fppf covering
`{S_i → S}` such that every base change `F ×_S S_i → S_i` is representable by a separated locally
quasi-finite morphism of schemes, `f` is representable by a separated locally quasi-finite morphism
(Stacks, Lemma 37.57.1 (02W8)). Here and in §1.1a, "locally quasi-finite" is the Stacks Project's
notion (Stacks, Definition 29.21.1 (01TD)), which includes locally of finite type: Mathlib's `LocallyQuasiFinite` does not
(`Mathlib/AlgebraicGeometry/Morphisms/QuasiFinite.lean`), so the hypothesis and conclusion of
`quasiFiniteDescent` are `LocallyOfFiniteType ⊓ LocallyQuasiFinite ⊓ IsSeparated`, the
property that §1.3's *IsAlgebraicSpace.diagonal_locallyQuasiFinite* gives the diagonal.
The proof replaces the covering by the single fppf morphism `p : ∐ S_i → S`; the scheme
representing `F ×_S ∐ S_i` carries the descent datum relative to `p` that the sheaf `F` induces,
effective by §1.1a's fppf descent of separated locally quasi-finite morphisms, and the descended
scheme represents `F` (§1.1a's sheaves representable after base change, Stacks, Lemma 35.39.1
(02W5), with `J = Scheme.fppfTopology`); its morphism to `S` has the three
properties by Mathlib's `MorphismProperty.of_isPullback_of_descendsAlong` with the fppf descent of
`LocallyOfFiniteType` (Mathlib), `IsSeparated` (§0.2a) and `LocallyQuasiFinite` (§1.1a), hence so
do its base changes, which represent the base changes of `F → h_S` (Stacks, Lemmas 35.23.6 (02KU),
35.23.26 (02VI); the argument of Bootstrap, Lemma 80.5.2 (046J)).
*Needs:* §0.2a, §1.1a, §1.3; Tau Ceti
`TauCeti.DescentDatum`; Mathlib `Presheaf.IsSheaf`, `MorphismProperty.presheaf`,
`MorphismProperty.of_isPullback_of_descendsAlong`, `LocallyOfFiniteType`, `LocallyQuasiFinite`,
`IsSeparated`, `Scheme.fppfTopology`.

### 1.3 Representable diagonals, étale atlases and the algebraic-space predicate

The three predicates are Tau Ceti's, in `TauCeti/AlgebraicGeometry/AlgebraicSpace/Basic.lean`: the
carrier `TauCeti.AlgebraicGeometry.SchemePresheaf := Scheme.{u}ᵒᵖ ⥤ Type u` (`:68`);
`TauCeti.AlgebraicGeometry.Spaces.RepresentableDiagonal F` (`:74`; the diagonal `diag F` is relatively
representable with respect to `yoneda`, Mathlib `Functor.relativelyRepresentable`);
`TauCeti.AlgebraicGeometry.Spaces.EtaleAtlas a` for
`a : h_U → F` (`:113`; `MorphismProperty.presheaf` of `Etale` and of `Surjective`, so `a` is relatively
representable with étale surjective base changes); and
`TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace F` (`:195`; an
`fppfTopology` sheaf with representable diagonal and an étale atlas; Stacks, Definition 65.6.1
(025Y), Lemma 65.6.2). Their API there, by line of the same file: the unfolding
`representableDiagonal_iff_diag` (`:78`); a representable diagonal is equivalent to relative
representability of every `h_U → F` (`:84` `representableDiagonal_iff`, `:91`
`RepresentableDiagonal.relativelyRepresentable`); every `h_X` has one, without
quasi-separatedness, and the property is invariant under isomorphism (`:98`
`RepresentableDiagonal.yoneda_obj`, `:104` `RepresentableDiagonal.of_iso`); an atlas is relatively
representable with étale surjective base changes, conversely such a map is an atlas, and an atlas
followed by an isomorphism is an atlas (`:124` `EtaleAtlas.relativelyRepresentable`, `:128`
`.etale_snd`, `:133` `.surjective_snd`, `:139` `.of_snd`, `:150` `.comp_iso`); for `F = h_X`, `h_f`
is an atlas iff `f` is étale and surjective (`:160` `etaleAtlas_yoneda_map_iff`); an isomorphism is
an atlas, and an étale surjective scheme map onto an atlas is an atlas (`:167` `EtaleAtlas.of_isIso`,
`:174` `EtaleAtlas.yoneda_map_comp`); and being an algebraic space is invariant under isomorphism
and holds for every `h_X` and every representable `F` (`:206` `IsAlgebraicSpace.of_iso`, `:215`
`IsAlgebraicSpace.yoneda_obj`, `:221` `IsAlgebraicSpace.of_isRepresentable`).

`Suggested.lean` states the headlines of this layer on these Tau Ceti carriers
(`TauCeti.AlgebraicGeometry.SchemePresheaf`, `TauCeti.AlgebraicGeometry.Spaces.EtaleAtlas`,
`TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace`). Prove what Tau Ceti lacks: *IsAlgebraicSpace.diagonal_locallyQuasiFinite* (the diagonal of
an algebraic space is representable by locally quasi-finite separated monomorphisms of schemes;
Mathlib's `relativelyRepresentable.of_diag`, `diag_iff`, `respectsIso`, `MorphismProperty.relative.rep`,
`relative_map_iff` are the helper lemmas) and *isAlgebraicSpace_of_etale_cover* (an fppf sheaf with
representable diagonal admitting a family of representable étale maps `h_{U_j} → F`, indexed by a type
of the universe of the site and jointly surjective after every base change to a scheme, is an algebraic
space, with atlas `h_{∐ U_j} → F`; the argument of Stacks, Spaces, Lemma 65.8.4 (02WQ), used by
§1.14a). *Needs:* Tau Ceti
`TauCeti/AlgebraicGeometry/AlgebraicSpace/Basic.lean`; Mathlib `Functor.relativelyRepresentable`,
`yoneda`, `MorphismProperty.presheaf`, `Etale`, `Surjective`, `Presheaf.IsSheaf`, `fppfTopology`.

**Checks.**
- `h_{Spec k}`, `h_∅` and
  `h_{Spec (k ⋉ k)}` have representable diagonal.
- The identity of `h_X` is an atlas for every
  `X`, including the empty scheme.
- no transformation `h_∅ → h_{Spec k}` is an atlas (not
  surjective).
- `h_X` is
  an algebraic space for every scheme `X`.
- The presheaf quotient of `h_{Spec L}` by `Gal(L/K)` for a
  quadratic Galois extension is not an fppf sheaf, hence not an algebraic space, and its diagonal is not representable. On `Spec L ⊔ Spec L`, the lifts
  `(id,id)` and `(id,σ)` have quotient classes agreeing on both components but differing globally,
  so their equality presheaf is not a sheaf.
- The constant presheaf `T ↦ {0, 1}` is not an fppf
  sheaf (a sheaf takes the empty scheme to a point), hence not an algebraic space.

*Lean:* no declaration of this subsection; Layer 1's statements use Tau Ceti's three predicates
directly. Citations of *RepresentableDiagonal.of_scheme*, *RepresentableDiagonal.from_scheme*,
*EtaleAtlas.comp*, *IsAlgebraicSpace.of_isIso_atlas* and *EtaleAtlas.pullback* to §1.3 resolve to the
lemmas of `TauCeti/AlgebraicGeometry/AlgebraicSpace/Basic.lean` at `:98`, `:91`, `:174`, `:167` with
`:215` and `:206`, and `:128` with `:133` (the base change `U ×_F T → T` along `h_T → F` is étale and
surjective, so it is an atlas of `h_T` by `:160`). Citations by other roadmaps of `SchemePresheaf`,
`SchPseudofunctor`, `Spaces.RepresentableDiagonal`, `Spaces.EtaleAtlas` and
`Spaces.IsAlgebraicSpace` resolve to the Tau Ceti declarations of these names in the namespace
`TauCeti.AlgebraicGeometry` (for `SchPseudofunctor`, the one named in the Conventions of this
layer).

### 1.4 The category of algebraic spaces

Define `AlgSpace` as the full subcategory of `TauCeti.AlgebraicGeometry.SchemePresheaf` on
`TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace` (the object property `Spaces.isAlgebraicSpace`), with
*AlgSpace.toPresheaf*, the fully faithful *AlgSpace.ofScheme* (`Scheme ⥤ AlgSpace`), the terminal
object `h_{Spec ℤ}` and initial object `h_∅`, and *AlgSpace.overEquiv* `S`: algebraic spaces over `h_S`
are the fppf sheaves on `Over S` satisfying `IsAlgebraicSpaceOver S` (Stacks, Definition 65.6.1).
*Needs:* §1.3; Mathlib `ObjectProperty.FullSubcategory`, `Over`.

**Checks.**
- For a quadratic Galois extension `K/ℚ`, the
  `ℚ`-endomorphisms of `h_{Spec K}` are the two Galois automorphisms (full faithfulness).
- `Hom(F, h_{Spec ℤ})` is a point for every `F`.
- `Hom(h_∅, F)` is a point and `Hom(h_{Spec k}, h_∅)` is empty.

*Lean:* `Spaces.isAlgebraicSpace`, `Spaces.AlgSpace`. The embedding of schemes, the terminal and
initial objects and *AlgSpace.overEquiv* are specified in this README only.

### 1.5 Étale equivalence relations and the quotient sheaf

For schemes (or algebraic spaces) `R, U` over `S`, a pre-relation is a morphism `j = (t, s) : R → U ×_S U`. Define `IsEquivRel s t`: `j` is a monomorphism and for every scheme `T` the image of `R(T)` in `U(T) × U(T)` is an equivalence relation; `EtaleEquivRel s t`: an equivalence relation with `s` and `t` étale (Stacks, Definition 39.3.1 (022P) for equivalence
relations; Spaces, Definition 65.9.2 (02WS), p. 5275, for étale ones). API: `EtaleEquivRel.refl`, `.symm`, `.trans` (the diagonal, inverse and composition morphisms as data, `e : U → R`, `i : R → R`, `c : R ×_U R → R`), `EtaleEquivRel.restrict` along an étale `U' → U` (the pullback relation `R ×_{U×U} (U'×U')`), `EtaleEquivRel.ofAtlas` (the kernel pair of an étale atlas of an algebraic space, §1.6). Define `quotientSheaf s t : Sheaf fppfTopology (Type u)`, the fppf sheafification of the presheaf coequaliser `T ↦ U(T)/R(T)` of any pre-relation (Stacks, Definition 39.20.1 (02VG)), with `quotientSheaf.π : h_U → U/R`, `quotientSheaf.desc` (the universal property: invariant maps to fppf sheaves factor uniquely), `quotientSheaf.kernelPair` (for an equivalence relation, `R = h_U ×_{U/R} h_U`: the comparison map is surjective for a pre-equivalence relation, Lemma 39.20.4 (045Y), and
injective because `R → U × U` is a monomorphism), `quotientSheaf.represented_of` (if `q : U → M` is
invariant, `h_U → h_M` is fppf locally surjective and `R → U ×_M U` is fppf locally surjective, then
`U/R ≅ h_M`; Lemma 39.20.3 (03C5)) and `quotientSheaf.restrict`: for an **equivalence relation**
`(s, t)` and an fppf covering `g : U' → U`, the pulled-back equivalence relation
`R' = R ×_{U×U} (U'×U')` on `U'` has `U'/R' ≅ U/R` (Lemma 39.20.5 (045Z) for pre-equivalence
relations; Lemma 39.20.6 (02VH) is the groupoid form). The equivalence-relation hypothesis is essential: the restriction statement is
false for a pre-relation (the empty pre-relation Check below), because the pre-relation on `U'`
must also identify the two preimages of a point of `U`. *Needs:* §1.3; Mathlib `Etale`,
`Presheaf.IsLocallySurjective`, `sheafify`, `pullback`.

**Checks.**
- The diagonal `U → U ×_S U` is an étale equivalence relation.
- The kernel pair of the fold map `U ⊔ U → U` is an étale equivalence
  relation on `U ⊔ U`.
- For `char k ≠ 2`, `R = Δ ⊔ Γ ⊆ 𝔸¹ × 𝔸¹` with
  `Γ = {(x, −x) : x ≠ 0}` is an étale equivalence relation on `𝔸¹_k` whose projections are not
  isomorphisms.
- For `U = 𝔸¹_k`, `R = U × U` is an equivalence
  relation whose projections are not étale.
- `(𝟙 ⊔ 𝟙, 𝟙 ⊔ 𝟙) : U ⊔ U → U × U` is not a monomorphism, so
  not an equivalence relation.
- `U/Δ ≅ h_U`.
- For `U = Spec k ⊔ Spec k` and the swap relation, `U/R ≅ h_{Spec k}`.
- For `L/K` quadratic Galois with `σ` **the nontrivial
  automorphism** of `Spec L` over `Spec K` (`σ ≠ 𝟙`, so `σ² = 𝟙` and `σ` generates the Galois
  group), `Spec L` has no `K`-point over `K` but the quotient sheaf of the relation generated by `σ`
  has one: the presheaf quotient is not a sheaf.
- For `U = Spec k`, the empty pre-relation
  `R = ∅` and the covering `U' = U ⊔ U → U`, the pulled-back pre-relation on `U'` is empty and
  `U'/∅ = h_{U'}` is two points while `U/∅ = h_U` is one; `quotientSheaf.restrict` must require an
  equivalence relation.
- restricted to affine `R`-schemes, the quotient sheaf of an
  affine group by a normal closed subgroup `V(I)` is Tau Ceti's `CommHopfAlgCat.fppfQuotientSheaf`.

### 1.6 Quotients by étale equivalence relations and presentations

Prove `etaleQuotientTheorem`: for an étale equivalence relation `(s, t)` on a scheme `U`, the
quotient sheaf `U/R` is an algebraic space and `π : h_U → U/R` is an étale atlas, with `R` its
kernel pair (Stacks, Theorem 65.10.5 (02WW), Lemma 65.10.4 (0265)). Prove `spacePresentation`: every
algebraic space `F` with an étale atlas `U → F` is `U/R` for the étale equivalence relation
`R = U ×_F U` (Stacks, Lemma 65.9.1 (0262), Definition 65.9.3 (0263)). *Needs:* §1.3, §1.5.

**Checks.**
- `(U ⊔ U)/(fold kernel pair) ≅ h_U`.
- The folded line of §1.12 is `𝔸¹/(Δ ⊔ Γ)`.
- For `X` a scheme with the identity atlas, the presentation is
  `(X, Δ)`.

### 1.7 Points of an algebraic space

Define `points F : TopCat` for an algebraic space `F`: equivalence classes of morphisms `Spec K → F`
from spectra of fields, where `p : Spec K → F` and `q : Spec L → F` are equivalent when there are
field extensions `K → Ω` and `L → Ω` such that `p` and `q` have the same image in `F(Spec Ω)` (a
common extension, not a common subfield), with the topology for which the image of an étale atlas
is a quotient map (Stacks, Definition 66.4.1 (03BU), p. 5297, Lemma 66.4.6 (03BX), p. 5299,
Definition 66.4.7 (03BY), p. 5300); `points_map` for morphisms; `points_ofScheme` (`|h_X| = |X|`; Lemma 66.4.2 (03BV),
p. 5297); `points_atlas_surjective` (an étale atlas is surjective on points, Lemma 66.4.4 (03H5),
p. 5298, and open on points, Lemma 66.4.6 (03BX) (3), p. 5299); `opensEquiv` (open subspaces of
`F`, the representable open immersions into `F`, correspond to the opens of `|F|`; Lemma 66.4.8
(03BZ) (1), p. 5300); `points_pullback` (the map `|F ×_H G| → |F| ×_{|H|} |G|` is surjective;
Lemma 66.4.3 (03H4), p. 5298). The stack extension of this construction is `Stacks.points` in
§1.20. *Needs:* §1.3, §1.6; Mathlib `TopCat`, `Scheme.residueField`.

**Checks.**
- `|h_{Spec k}|` is one point.
- For `L/K` quadratic with conjugation `σ`, `|h_{Spec L}|` is one point although `Spec L` has two
  `K`-automorphisms: the points `id` and `Spec σ` of `h_{Spec L}` become equal after the
  extensions `id, σ : L → Ω = L`, since `σ ∘ σ = id`. Without the equivalence relation (points as
  morphisms from spectra of fields) there would be a point for every field over `L`.
- The closed points of the folded line over an algebraically closed
  field are the origin and the pairs `{x, −x}`, `x ≠ 0`.
- The generic point of `𝔸¹_ℚ/ℤ` (§1.12) is represented by no
  monomorphism from the spectrum of a field.

### 1.8 Fibre products and étale-local properties of morphisms

Prove `isAlgebraicSpace_pullback`: fibre products of algebraic spaces are algebraic spaces.
`EtaleLocal.baseChange` gives `EtaleLocal P snd` for the second projection `snd` of every pullback
square over `f` and `g` in the category of algebraic spaces, for `P` with Mathlib's
`IsLocalAtSource` and `IsLocalAtTarget` for `Scheme.etalePrecoverage` and `IsStableUnderBaseChange`;
its route uses only the last: pulling the square back along an atlas `h_W → G` gives the square
`U ×_H W → V ×_H W` over `F ×_H G → G`, whose top arrow is a base change of the given one.
`spacePresentation`
identifies the quotient projection with the chosen atlas, and
*ofScheme_preservesPullback* identifies both projections under its comparison
isomorphism (Stacks, §65.7 and §67.22 (03MJ, 04RD)). Fibre products of algebraic spaces are
Mathlib's `pullback`, `pullback.fst`, `pullback.snd` and `IsPullback` in the full subcategory
`AlgSpace`, and no wrapper is named. By `isAlgebraicSpace_pullback` that subcategory is closed under
fibre products of presheaves; state this as an instance of Mathlib's
`ObjectProperty.IsClosedUnderLimitsOfShape` for `WalkingCospan` on Tau Ceti's object property
`TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace`, on which `TauCeti.AlgebraicGeometry.Spaces.AlgSpace`
is built, so that Mathlib's instances for full subcategories give the pullbacks of `AlgSpace` and
show that its inclusion into presheaves creates them. Instance search does not unfold this
roadmap's definition `Spaces.isAlgebraicSpace` (§1.4), so an instance stated for it is not found for
Tau Ceti's `AlgSpace`. The named fibre-product API is *ofScheme_preservesPullback* and
*ofScheme_relativelyRepresentable* (every `h_U → F` is relatively representable); chart products:
for atlases `U → F`, `V → G`, the scheme representing `U ×_H V`
exists by the representable diagonal of `H` (for a presheaf, a representable diagonal is
equivalent to representability of every `h_U ×_H h_V` with `U`, `V` schemes, Stacks, Lemma 65.5.10
(025W)) and is an atlas of `F ×_H G`, its map to `F ×_H G` being a composite of base changes of the
two étale surjective atlases (Stacks, Lemmas 65.7.1 (02X0), 65.7.3 (02X2)).

Define `EtaleLocal P f` for a property `P` of morphisms of schemes and a morphism `f : F → G` of
algebraic spaces: there is a commutative square with an étale atlas `U → F`, an étale `V → G` and
`h : U → V` with `P h` (Stacks, Lemma 67.22.1 (03MJ) (2), Definition 67.22.2 (04RD)). The comparison
API needs `P` étale local on source-and-target in the sense of Stacks, Definition 35.32.3 (04QZ):
stable under precomposition with étale maps and under étale base change, and `P f` iff `f` has `P`
on étale squares around every point. It does **not** follow from Mathlib's `IsLocalAtSource` and
`IsLocalAtTarget` for `Scheme.etalePrecoverage`, which are Stacks's separate localities on the source
and on the target (Example 35.32.2 (04QY) satisfies both and fails it). By Lemma 35.32.6 (04R2) it
does follow from these two together with stability under postcomposition with open immersions (if
`h : U → V` has `P` and `V → W` is an open immersion, then `U → W` has `P`); smooth, flat, étale,
locally of finite type and locally of finite presentation satisfy all three. Under these three
conditions prove *EtaleLocal.iff_forall_square* (independence of the square), *EtaleLocal.ofScheme_iff*
(agreement with `P` on morphisms of schemes) and *EtaleLocal.comp*; prove *EtaleLocal.iff_presheaf*
(agreement with `MorphismProperty.presheaf P` when `f` is representable) when `P` is moreover stable
under base change and fppf local on the base, the hypotheses of the last clause of Lemma 67.22.1
(03MJ). *Needs:* §1.3, §1.6; Mathlib `IsLocalAtSource`, `IsLocalAtTarget`,
`IsStableUnderBaseChange`, `IsStableUnderComposition`, `ObjectProperty.IsClosedUnderLimitsOfShape`,
`IsPullback`.

**Checks.**
- A consumer obtains `P` for the second projection of any pullback square of algebraic spaces,
  in particular for Mathlib's `pullback.snd f g`, directly from the theorem.

- Take `F = G = H = Spec k` and `W = Spec k ⊔ Spec k`.
  Lift `U = V = Spec k` to different components of `W`. Then `U ×_W V = ∅`,
  whereas `U ×_H V = Spec k`; only the latter covers the required product.
- The identity of any algebraic space is étale.
- A morphism of schemes is smooth as a morphism of spaces iff it is
  smooth.
- For an étale equivalence relation, `π : h_U → U/R` is étale.
- For the identity of `𝔸¹`, the square with top arrow
  the identity has a closed immersion and the square with top arrow the fold map does not; closed
  immersion is not étale local on the source, and `EtaleLocal @IsClosedImmersion` is not
  square-independent.
- Negative control for the locality hypothesis (Stacks, Example 35.32.2 (04QY)): let `P(f : X → Y)`
  say that `O_{Y,y}` is Noetherian at every specialisation `y` of a point of `f(X)`. It is local on
  the source and on the target. Take `Y = Spec ℂ[x_n; n ∈ ℤ]/(x_n x_m; n ≠ m)`, `X = Y ∖ {0}` and
  `f : X → Y` the inclusion. The square with `U = X`, `V = X ⊔ Y`, `h` the inclusion of the first
  summand, `a = 𝟙_X` and `b : X ⊔ Y → Y` the inclusion on `X` and the identity on `Y` has `P h`,
  since `X` is covered by the opens
  `D(x_n) = Spec ℂ[x_n^{±1}]` and is locally Noetherian; so `EtaleLocal P f` holds. But `P f` fails,
  because every axis specialises to `0` and `O_{Y,0}` has infinitely many minimal primes; the identity
  square (`h = f`) fails `P` as well. The third condition excludes this `P`: `𝟙_X` has `P`, while its
  composite with the open immersion `X ⊂ Y` does not.

*Lean:* `Spaces.isAlgebraicSpace_pullback`, `Spaces.EtaleLocal`, `Spaces.EtaleLocal.baseChange` (its
conclusion is about the second projection of an arbitrary `IsPullback` square in `AlgSpace`). The
comparisons with schemes and the rest of the `EtaleLocal` API are specified in this README only.

### 1.9 Separation and properness

Define `IsSeparatedSpace f` (the diagonal, representable by
`diagonal_representable`, is a closed immersion), `QuasiSeparatedSpace f` (quasi-compact
diagonal), `LocallySeparatedSpace f` (immersion), `QuasiCompactSpace f` (compact on points after
base change to affines), `UniversallyClosedSpace f` (closed on points after every base change) and
`IsProperSpace f := separated ∧ locally of finite type ∧ quasi-compact ∧ universally closed` (Stacks,
Definitions 67.4.2 (03HL), 67.9.2 (03HI), 67.40.1 (03ZM), 65.13.2 (02X5)). API:
`IsSeparated.ofScheme_iff`, `QuasiSeparated.iff_affine_charts`, `IsSeparated.iff_affine_charts`
(`U ×_F V` affine with `O(U) ⊗ O(V) → O(U ×_F V)` surjective; Stacks, Lemmas 66.3.3 (0AHR), 66.3.4
(0AHS)), `IsProper.baseChange`, `IsProper.comp`. *Needs:* §1.3, §1.7, §1.8; Mathlib
`MorphismProperty.relative`, `IsClosedImmersion`, `QuasiCompact`, `pullback.diagonal`.

**Checks.**
- The affine line with doubled origin is a scheme, hence an
  algebraic space, quasi-separated and not separated.
- The folded line is quasi-separated and not separated.
- In characteristic zero `𝔸¹/ℤ` is not quasi-separated.
- For a morphism of schemes, `IsProperSpace` agrees with Mathlib's
  `IsProper`.

### 1.9a Separated locally quasi-finite algebraic spaces over a scheme

Define *LocallyQuasiFiniteSpace f* for a morphism `f` of algebraic spaces as
`EtaleLocal (@LocallyOfFiniteType ⊓ @LocallyQuasiFinite) f` (§1.8): "locally quasi-finite" is the
Stacks notion fixed in §1.2 (Stacks, Definition 67.27.1 (03XJ)). This property of morphisms of
schemes is étale local on the source and on the target and stable under postcomposition with open
immersions, so §1.8's comparison API applies, and *EtaleLocal.ofScheme_iff* identifies
*LocallyQuasiFiniteSpace* with `LocallyOfFiniteType ⊓ LocallyQuasiFinite` on morphisms of schemes.
Prove that it is stable under composition and base change (Lemmas 67.27.3 (03XK), 67.27.4 (03XL))
and that étale morphisms are locally quasi-finite (Lemma 67.39.5 (03XU)).

Prove *locallyQuasiFinite_separated_isScheme*: for an algebraic space `F` and a morphism
`f : F → h_T` to a scheme `T` with `IsSeparatedSpace f` (§1.9) and *LocallyQuasiFiniteSpace f*, the
presheaf `F` is representable, Mathlib's `Functor.IsRepresentable` (Stacks, Proposition 67.50.2
(03XX)). Deduce *locallyQuasiFinite_separated_representable*: a separated, locally quasi-finite
morphism of algebraic spaces is representable (Lemma 67.51.1 (0418)). The proof is Stacks', through
the following results, each a target here.

- *exists_largest_open_subscheme*: an algebraic space has a largest open subspace that is a scheme,
  so a space covered by open subspaces that are schemes is a scheme (Properties of Spaces, Lemma
  66.13.1 (03JH)); and every algebraic space has a Zariski covering by open subspaces admitting an
  étale surjection from an affine scheme, each mapping into an affine open of a given base scheme
  (Lemma 66.6.2 (03FY)). These reduce *locallyQuasiFinite_separated_isScheme* to `T` affine and `F`
  with an étale surjection `U → F` from an affine `U`. Then `R = U ×_F U` is a closed subscheme of
  the affine `U ×_T U`, because `F → T` is separated (Morphisms of Spaces, Lemma 67.4.5 (03KN)), and
  `s, t : R → U` are étale.
- *open_restriction_quotient*: for an equivalence relation `R ⇉ U` of schemes with `s, t`
  surjective, flat and locally of finite presentation, and `g : U' → U` flat and locally of finite
  presentation, the map of §1.5's quotient sheaves `U'/R|_{U'} → U/R` is representable by open
  immersions (Spaces, Lemma 65.10.2 (02WU)).
- *exists_elementaryEtale_isCompl_of_quasiFiniteAt*: for `f : X ⟶ S` separated and locally of
  finite type and `x ∈ X` over `s ∈ S` with `f.QuasiFiniteAt x`, there are an étale `g : U ⟶ S`, a
  point `u` over `s` with `κ(u) = κ(s)`, and complementary open and closed `V`, `W` of
  `X ×_S U` with `V → U` finite, the fibre of `V` over `u` a single point `v` over `x` with
  `κ(v) = κ(x)`, and no point of the fibre of `W` over `u` mapping to `x` (Stacks, Lemma 37.41.4
  (02LN), the case of one point). Mathlib's `exists_etale_isCompl_of_quasiFiniteAt`
  (`Mathlib/AlgebraicGeometry/ZariskisMainTheorem.lean`) is the statement without the residue-field
  and fibre clauses.
- *etaleEquivalence_splitting*: let `R ⇉ U` be an equivalence relation of schemes over `T` with
  `s, t` étale, `U → T` locally of finite type and separated, `R → T` separated and `(t, s) : R →
  U ×_T U` universally closed, and let `u ∈ U` over `p ∈ T` with `U → T` quasi-finite at `u` and
  `s⁻¹(u)` finite. Then
  there are an étale neighbourhood `(T', p')` of `p` with `κ(p') = κ(p)`, decompositions
  `U ×_T T' = U' ⊔ W` and `R ×_T T' = R' ⊔ W'` into open and closed subschemes and a point
  `u' ∈ U'` over `u`, such that `U'` and `R'` are finite over `T'`, `R'` is the restriction of
  `R ×_T T'` to `U'`, and `R' ⇉ U'` is an equivalence relation with finite étale projections (More
  on Groupoids, Lemmas 40.13.1 (03FL) and 40.13.2 (03X5), from
  *exists_elementaryEtale_isCompl_of_quasiFiniteAt*).
- *image_isScheme_of_quasiAffine*: for `T' → T` an étale morphism of affine schemes, `F → T`
  separated and locally quasi-finite, and `V' ⊆ T' ×_T F` an open subspace that is a scheme
  quasi-affine over `T'`, the image of `V'` in `F` is a quasi-compact open subspace that is a scheme
  (Morphisms of Spaces, Lemma 67.50.1 (03XW)). The proof inducts on a bound for the degrees of the
  fibres of `T' → T`, splitting off the diagonal of `T' ×_T T'`; at the end the base change of the
  image to `T'` is a quasi-compact scheme, separated and locally quasi-finite over `T'`, hence
  quasi-affine over `T'` by §0.2a's *IsQuasiAffineHom.of_locallyQuasiFinite*. With `T₀ ⊆ T` the open
  image of `T'`, the image of `V'` is an fppf sheaf over `T₀` whose base change along the étale
  surjection `T' → T₀` is this scheme; §1.1a's sheaves representable after base change give it a
  descent datum relative to `T' → T₀`, effective by §1.1a's quasi-affine descent, and the model
  represents the image (Stacks, Lemma 35.39.1 (02W5)).

With these, at a point `u ∈ U` over `p ∈ T`, where `s⁻¹(u)` is finite because `R` is affine and `s`
étale, *etaleEquivalence_splitting* gives affine `U'`, `R'`
finite étale over each other; ModularCurves 0C makes `U'/R'` an affine scheme, an open subspace of
`F ×_T T'` by *open_restriction_quotient*; and *image_isScheme_of_quasiAffine* gives an open
subspace of `F` that is a scheme and contains the image of `u`.

*Needs:* §0.2a, §1.1a, §1.3, §1.5, §1.6, §1.7, §1.8, §1.9; Tau Ceti
`Scheme.Hom.affineCoequalizerπ`, `isKernelPair_affineCoequalizerπ` and `isColimitFppfYonedaAffineCoequalizerCofork` (affine finite locally free equivalence relations);
Mathlib `exists_etale_isCompl_of_quasiFiniteAt`, `Scheme.Hom.QuasiFiniteAt`, `LocallyOfFiniteType`,
`LocallyQuasiFinite`, `Etale`, `Functor.IsRepresentable`.

**Checks.**
- For a morphism of schemes `X → T` that is separated and locally quasi-finite, the theorem applied
  to `F = h_X` returns `X`.
- Separatedness cannot be dropped. For a field `k` of characteristic `≠ 2`, the folded line
  `𝔸¹_k/(Δ ⊔ Γ)` of §1.12 maps to `𝔸¹_k` by `x ↦ x²`, which is invariant under `x ↦ −x`. This map is
  locally quasi-finite, since its composite with the atlas `𝔸¹_k → 𝔸¹_k/(Δ ⊔ Γ)` is the
  quasi-finite squaring map, and the folded line is not a scheme. It is not separated over `𝔸¹_k`:
  `𝔸¹_k` is separated, so separatedness over `𝔸¹_k` would make the folded line separated, while it
  is not even locally separated.

### 1.10 The small étale site of an algebraic space

Define `smallEtale F`: the category whose objects are **algebraic spaces** `V` with an étale morphism
`V → F` (étale in the sense of §1.8) and whose morphisms are morphisms over `F`; it is closed under
fibre products by §1.9 and §1.8, and the families `{V_i → V}` of étale morphisms over `F` that are
jointly surjective, `|V| = ⋃ φ_i(|V_i|)`, are the coverings of `smallEtaleTopology F`
(Stacks, Definitions 66.18.1 (03ED), 66.18.2 (03G0), condition (3)). Define `smallEtaleSchemeSite F`: the full
subcategory of schemes étale over `F`, with `smallEtaleSchemeSite_equiv` (the restriction of sheaves
along the inclusion is an equivalence of topoi, because every algebraic space étale over `F` has an
étale cover by schemes). Define `structureSheaf F` on `smallEtale F`, `V ↦ Γ(V, O_V)`, a sheaf of
rings, giving the ringed site `(F_ét, O_F)` (Definition 66.21.2 (03G7)). API: *smallEtale_ofScheme*
(for `F = h_X`, `smallEtale F ≌ X.Etale` after passing to the scheme site), *smallEtale_localize*
(for `V → F` étale, `smallEtale F / V ≌ smallEtale V`), and `smallEtale_map f` for a morphism
`f : F → G` of algebraic spaces: the functor `smallEtale G ⥤ smallEtale F`, `V ↦ V ×_G F`, well
defined because the fibre product is an algebraic space étale over `F`.
*smallEtale_map_continuous* and *smallEtale_map_preservesFiniteLimits* give continuity and
preservation of finite limits, hence the morphism of ringed topoi `(F_ét, O_F) → (G_ét, O_G)`,
with identity and composition isomorphisms *smallEtale_map_id*, *smallEtale_map_comp*
(Stacks, Lemma [66.18.8 (03G2)](https://stacks.math.columbia.edu/tag/03G2)).
For étale `f`, define the separate composition functor *smallEtale_compose f*:
`smallEtale F → smallEtale G`, `(U → F) ↦ (U → F → G)`.
*smallEtale_compose_continuous* and *smallEtale_compose_cocontinuous* make it continuous
and cocontinuous; through *smallEtale_localize* it realises the same geometric morphism
as a localisation (Stacks, Lemma [66.18.11 (03LP)](https://stacks.math.columbia.edu/tag/03LP)).
Here cocontinuity means the covering-refinement condition of Stacks, Definition
[7.20.1 (00XJ)](https://stacks.math.columbia.edu/tag/00XJ); it does not hold for base change
in general, even along finite étale maps. Direct images, the ringed-topos morphism and
its downstream cohomology use the continuous, finite-limit-preserving base-change functor;
in particular `(f_* A)(V) = A(V ×_G F)`.
The objects of `smallEtale`
must be algebraic spaces: if `G` is a scheme and `F → G` a nonschematic space, the pullback of
`𝟙_G` is `F`, which is not a scheme (the nonscheme pullback Check below). *Needs:* §1.4, §1.8, §1.9;
Mathlib `GrothendieckTopology`, `Sheaf`, `X.Etale`.

**Checks.**
- For a field `k`, put `S = Spec k`, `T = S ⊔ S`, and let
  `f : T → S` be the fold map. It is finite étale, and `smallEtale_map f` is continuous
  and preserves finite limits, but is not cocontinuous. The inclusions `j₀,j₁ : S → T`
  cover `T`. For each étale `v : V → S`, the image object is the specified projection
  `p : V ×_S T → T`, identified over `T` with `V ⊔ V → T`. Factoring `p` through
  either `j₀` or `j₁` is possible exactly when `V` is empty: otherwise its two copies
  meet different components. Thus a family whose base-change maps refine `{j₀,j₁}`
  consists entirely of empty schemes and cannot cover the nonempty `S`. Scheme charts
  of any putative covering by spaces give the same obstruction.
- Base change along `𝟙_F`
  is naturally isomorphic to the identity and is continuous and cocontinuous;
  composition along `𝟙_F` is likewise naturally isomorphic to the identity.
- For étale `f : F → G`,
  composition is continuous and cocontinuous in the direction `smallEtale F → smallEtale G`,
  with underlying object `(U → F → G)`. For the fold above it sends the terminal object
  `T → T` to `T → S`, whereas base change sends `S → S` to `T → T`. More decisively,
  base change followed by composition sends `S → S` to `T → S`, which is not isomorphic
  to `S → S` over `S`. The two functors therefore have distinct directions and object
  actions despite inducing the same geometric morphism.
- `Γ(h_{Spec R}, O) = R`.
- For the folded line (`char k ≠ 2`) the global sections
  of `O` are `k[x²]`.
- Every étale surjection `U → Spec k`, `k` separably closed,
  has a section.
- `𝔸¹_k → Spec k` is not étale, so `𝔸¹_k` is not an object of
  `smallEtale h_{Spec k}`.
- For `F` the folded line over `G = Spec k`, the object
  `𝟙_G` of `smallEtale G` pulls back along `F → G` to `F`, which is not a scheme; a site whose objects
  are schemes étale over `F` would not be closed under *smallEtale_map*.

The category of algebraic spaces étale over `F`, the composition
functor *smallEtale_compose* (in the direction `smallEtale F ⥤ smallEtale G`, opposite to base
change; its well-definedness is the theorem that étale-local étale morphisms compose), the
topologies, the scheme site, the
structure sheaf, the base-change functor and the continuity statements are specified in this README
only.

### 1.11 Quasi-coherent modules on an algebraic space

Define *Spaces.QCoh* `F`: the full subcategory of `O_F`-modules on `(F_ét, O_F)` satisfying Mathlib's
`SheafOfModules.IsQuasicoherent` (Stacks, Definition 66.29.1 (03G9)). API: *QCoh.pullback*
(pullback along a morphism of spaces preserves quasi-coherence), *QCoh.ofSchemeEquiv*
(`QCoh(h_Y) ≌ QCoh(Y)` for a scheme `Y`), *QCoh.presentationEquiv* (for `F = U/R`, quasi-coherent
modules on `F` are quasi-coherent modules on `U` with descent data along `s, t`; Proposition
66.32.1 (03M3)), *QCoh.invertible_aut* (automorphisms of an invertible module are `Γ(F, O)^×`),
*QCoh.abelian*. *Needs:* §1.1, §1.6, §1.10; Mathlib `SheafOfModules.IsQuasicoherent`.

**Checks.**
- `QCoh(h_Y) ≌ QCoh(Y)`.
- For the folded line `X` (`char k ≠ 2`), `O_X` is the
  descent of `O_{𝔸¹}` along the relation, with `Γ(X, O_X) = k[x²]`.
- `QCoh` of the empty space is the zero category.
- On `h_{Spec ℤ}` the extension by zero `j_! O_U` of the structure
  sheaf of `U = Spec ℤ[1/2]` is an `O`-module on the étale site that is not quasi-coherent (its
  value on `Spec ℤ` is `0` while its value on `Spec ℤ[1/2]` is `ℤ[1/2]`).

### 1.12 Two algebraic spaces that are not schemes

Prove `foldedLine_space`: for a field `k` of characteristic `≠ 2`, `𝔸¹_k/(Δ ⊔ Γ)` (§1.5) is an
algebraic space that is not a scheme: it is not locally separated at the origin (Stacks, Example 65.14.1 (02Z1)). Prove
`translationQuotient_space`: the quotient `𝔸¹_ℚ/ℤ` of the affine line by the free action of `ℤ` by
translation is an algebraic space whose generic point has no residue field and which is not
quasi-separated (Stacks, Lemma 66.34.1 (071S), Example 65.14.8 (02Z7), Lemma 66.3.3 (0AHR)).
*Needs:* §1.5, §1.6, §1.7, §1.8, §1.9.

### 1.13 Group algebraic spaces and actions

Define `GroupSpace S` for a scheme `S`: an object `G` of `Over h_S` whose underlying presheaf is an
algebraic space, with a `GrpObj` structure for the cartesian monoidal structure of `Over h_S`
(Stacks, Definition 78.5.1 (043H)); `Action G X := ModObj G X` for `X` over `h_S` (Definition 78.8.1
(043Q)); `act G X : G ⊗ X → X`; `Action.IsFree G X`: on `T`-points, `g·x = x` implies `g = 1`
(Definition 78.8.2). API: `Action.free_iff_mono` (`(a, pr₂) : G × X → X × X` is a monomorphism;
Lemma 78.8.3 (06P9)), *Action.baseChange* along `S' → S`, and *Action.constantEquiv*: for a
finite group `Γ` and an `X` over `h_S` whose underlying presheaf is a Zariski sheaf
(`Presheaf.IsSheaf Scheme.zariskiTopology X.left`; every algebraic space is one, since
`zariskiTopology ≤ fppfTopology` by Mathlib's `zariskiPrecoverage_le_fppfPrecoverage`), actions on
`X` of the constant group space `Γ_S` (Tau Ceti's
`ConstantGroup.groupScheme` of `Γ` over `Spec ℤ`, base-changed to `S`, carried to `Over h_S` by
*GroupSpace.ofGroupScheme*) are in bijection with group homomorphisms `Γ → Aut X`, `Aut` taken in
`Over h_S`. The forward map restricts an action to the sections `γ : h_S → Γ_S`. A point of `Γ_S`
over `T → S` is a decomposition `T = ⨿_γ T_γ` into open and closed subschemes, and the inverse sends
`ρ` to the action that is `ρ(γ)` on `T_γ`, glued by the sheaf condition; the sheaf condition also
makes the forward map injective, since an action is determined by its restrictions to the `T_γ`.
On presheaves that are not Zariski sheaves the forward map need not be surjective (the coproduct
Check below). Define the comparison *GroupSpace.ofGroupScheme* (`GrpObj (Over.mk f) → GroupSpace S`)
for a group scheme `f : G → S`, a group object
in `Over S` (`yoneda : Over S ⥤ Over h_S` preserves finite products, so carries `GrpObj` to
`GrpObj`). The named functor *GroupSpace.ofGroupSchemeFunctor* `S` runs from
`Grp (Over S)` to `Grp (Over h_S)`; *ofGroupScheme_obj* identifies its objects with
*ofGroupScheme*, and *ofGroupScheme_forget* identifies its underlying functor with
`Grp.forget (Over S) ⋙ Over.post yoneda`. The theorem *ofGroupScheme_faithful* asserts
`Functor.Faithful`: equality of images of two group homomorphisms implies their equality.
*Needs:* §1.4, §1.8; Mathlib `GrpObj`, `ModObj`,
`MonObj`, `CartesianMonoidalCategory`, `Over.cartesianMonoidalCategory`, `Over.pullback`,
`Presheaf.IsSheaf`, `Scheme.zariskiTopology`; Tau Ceti `ConstantGroup.groupScheme`.

**Checks.**
- `G` acting on itself by left translation is free.
- `𝔾_m` acting on `𝔸¹` by scaling is not free (every `c ≠ 1` fixes
  `0`). The typed criterion rejects `Action.IsFree` whenever an actual
  nonidentity group-valued point fixes a point of the given action.
- For an algebraic space `X` over `k`, an action of the constant group `(ℤ/2)_k` on `X` is the
  same as a homomorphism `ℤ/2 → Aut X`, by *Action.constantEquiv*. On `X = h_{Spec k ⊔ Spec k}`
  the swap of the two copies gives the action that, at the point `T = T_1 ⊔ T_σ` of `(ℤ/2)_k`,
  is the identity on `T_1` and the swap on `T_σ`.
- The sheaf hypothesis of *Action.constantEquiv* cannot be dropped. Over `S = Spec k`, let
  `X = h_S ⊔ h_S` be the coproduct of presheaves: over every `T → S` it has exactly two points,
  labelled `1` and `2`, and restriction along any morphism keeps the label. The swap of labels is
  an automorphism of `X` over `h_S`, but no action of `(ℤ/2)_S` restricts to it. On
  `T = S ⊔ S`, with inclusions `j₁, j₂`, take the point of `(ℤ/2)_S` that is `1` on the first copy
  and `σ` on the second. It would send the point `1` of `X(T)` to a point whose restriction along
  `j₁` is `1` and along `j₂` is `σ·1 = 2`, but both restrictions keep the label. A Zariski sheaf
  sends `S ⊔ S` to the product of its values on the two copies (the empty overlap has exactly one
  point); `X` has two points over `S ⊔ S` against four pairs, so it is not one.
- The trivial group has a unique action on every `X`.
- The comparison sends `𝔾_{m,S}` to the group space `𝔾_m` of
  §1.15, and its points over a specified map `T → S` are `Γ(T, O)^×`.

- The functor sends the identity of a group scheme to the identity.
- its value on the trivial group has terminal underlying object over `h_S`.
- distinct group homomorphisms have distinct images.
- forgetting the group law gives Mathlib's `Over.post yoneda`.

*Lean:* `Groups.GroupSpace`, `Groups.act`, `Groups.Action.IsFree`,
`Groups.Action.free_iff_mono`. The comparison functor from group schemes and the rest of the API
are specified in this README only.

### 1.14 Groupoids in algebraic spaces and stabilizers

Define `Groupoid` (a groupoid in algebraic spaces over `B`): algebraic spaces `U`, `R` with
morphisms `s, t : R → U`, `c : R ×_{s,U,t} R → R`, `e : U → R` and `i : R → R` satisfying, as
equalities of morphisms: `c ≫ s = pr₂ ≫ s`, `c ≫ t = pr₁ ≫ t` (endpoints), associativity of `c`,
`e ≫ s = 𝟙`, `e ≫ t = 𝟙`, the unit laws `(e ∘ t, 𝟙) ≫ c = 𝟙` and `(𝟙, e ∘ s) ≫ c = 𝟙`, the
inverse laws `i ≫ s = t`, `i ≫ t = s`, `(𝟙, i) ≫ c = t ≫ e` and `(i, 𝟙) ≫ c = s ≫ e`; equivalently,
for every scheme `T` the data `(U(T), R(T), s, t, c, e, i)` is a groupoid (Stacks, Definition
78.11.1 (043W)). The identity and inverse are data satisfying laws, not existence clauses: with
existence clauses alone, the one-object "category" with endomorphism monoid `{1, z}`, `z² = z ≠ 1`,
realised on a constant two-point scheme, has endpoint-compatible identity and inverse candidates
(`1` and the identity map) and is associative, yet `z` has no inverse (the noninvertible idempotent Check below). API: `Groupoid.e_unique`, `Groupoid.i_involutive`, `Groupoid.ofAction` (the action groupoid
`(X, G × X, pr₂, a, c)` of §1.13 with `e = (1, 𝟙)`, `i = (g⁻¹, a)`), `Groupoid.ofEquivRel` (an
equivalence relation of §1.5, with `e` the diagonal, `i` the swap, `c` transitivity),
`Groupoid.restrict` along `g : U' → U` (`R' = R ×_{U×U} (U'×U')` with the induced structure),
`Groupoid.toPresheafOfGroupoids` (the prestack `T ↦ (U(T), R(T))` fed to §1.18's stackification),
`Groupoid.baseChange`. Define `stabilizer G : Over U`, the fibre product `R ×_{(t,s), U×U, Δ} U`
(Stacks, Definition 78.16.2 (0448)), with `stabilizer_points` (a `T`-point of `R` lies in the
stabilizer iff `s = t` on it), `stabilizer_group` (it is a group space over `U` under `c`),
`stabilizer_baseChange`, `free_iff_stabilizer_trivial` (an action is free iff the stabilizer of its
action groupoid is `U`), `stabilizerAt` for a field-valued point. *Needs:* §1.5, §1.8, §1.13;
Mathlib `IsGroupoid`, `pullback`.

**Checks.**
- write an arrow as `(target, source)`. For `r = (1,0)`
  and `i(r) = (0,1)`, `c(r,i(r)) = (1,1)` is the target identity, whereas
  `c(i(r),r) = (0,0)` is the source identity.
- `(U, U, 𝟙, 𝟙, 𝟙, 𝟙, 𝟙)` is a groupoid (the discrete groupoid).
- The action groupoid of the trivial group has `s = t` an
  isomorphism.
- `(U, U ×_B U, pr₂, pr₁, (u, v, w) ↦ (u, w), Δ, swap)` is a groupoid.
- For `U = Spec k`, `R = Spec k ⊔ Spec k` (points `1, z`),
  `s = t` the structure map, and the composition `c` with `z ∘ z = z`, `z ∘ 1 = 1 ∘ z = z`, there is
  no `i : R → R` making the inverse laws hold: `(𝟙, i) ≫ c = t ≫ e` evaluated at `z` would give
  `z ∘ i(z) = 1`, impossible since `z ∘ 1 = z` and `z ∘ z = z`. The example satisfies the endpoint,
  associativity, `e ≫ s = 𝟙` and `i ≫ s = t` clauses with `i = 𝟙_R`.
- For the trivial action the stabilizer is `G × X`.
- For left translation the stabilizer is `U`.
- For `𝔾_m` on `𝔸¹`, the stabilizer is `Spec k[x, λ^{±1}]/((λ − 1)x)`,
  with fibre `𝔾_m` over `x = 0` and trivial fibre elsewhere.
- For `μ_p` acting on `𝔸¹` by scaling in characteristic `p`, the
  stabilizer at the origin is `Spec k[λ]/(λ^p − 1) = Spec k[λ]/((λ − 1)^p)`, one nonreduced point.

### 1.14a Artin's bootstrap and fppf descent of algebraic spaces

Prove `artinBootstrap`: an fppf sheaf `F` with a map `U → F`
from an algebraic space that is representable by algebraic spaces, flat, locally of finite
presentation and fppf locally surjective, is an algebraic space (Stacks, Theorem 80.10.1 (04S6),
Lemmas 80.11.1 (04SK), 80.11.6 (06PG), 80.11.7 (06PH)). The bootstrap does not use §1.15.
*Needs:* for `artinBootstrap`, only §§1.4–1.6, §§1.8–1.9, §1.14, §1.2
`quasiFiniteDescent` and §1.9a (its Lemma 80.5.3 (046K) goes through Lemma 80.5.2 (046J), which is
`quasiFiniteDescent` after an étale atlas, and through Proposition 67.50.2 (03XX)).

Prove `spaceFppfDescent`: an fppf sheaf `F` over `S` that is an
algebraic space fppf-locally on `S` is an algebraic space: for an fppf covering `{S_i → S}` such that
every `F_i = h_{S_i} × F` is an algebraic space and the coproduct `∐ F_i` is an algebraic space (which
holds when étale covers `U_i → F_i` can be chosen with `∐ U_i` a scheme of the site, Stacks, Spaces,
Lemma 65.8.4 (02WQ)), `F` is an algebraic space (Lemma 80.11.1 (04SK)); and a descent datum for
algebraic spaces along an fppf covering `{X_i → X}` of algebraic spaces is effective when the index
set is countable, or when every `Y_i → X_i` of the datum is of finite type (Lemma 80.11.3 (0ADV)).
*Needs:* §0.2a, §1.1a, §1.3; `artinBootstrap` for `spaceFppfDescent` (both Lemma 80.11.1
(04SK) and Lemma 80.11.3 (0ADV) are proved from Theorem 80.10.1 (04S6)); Tau Ceti
`TauCeti.DescentDatum`; Mathlib `Presheaf.IsSheaf`, `MorphismProperty.presheaf`,
`MorphismProperty.of_isPullback_of_descendsAlong`, `LocallyOfFiniteType`, `LocallyQuasiFinite`,
`IsSeparated`, `Scheme.fppfTopology`.

*Lean:* `Groups.artinBootstrap`.

### 1.15 Torsors, torsor classes and the multiplicative group

Define `IsTorsor G P` for a group space `G` over `S` and `P` over `h_S` with an action: `P` is an
algebraic space, `(a, pr₂) : G × P → P × P` is an isomorphism (pseudo-torsor), and `P` has a
section fppf-locally on `S` (Stacks, Definitions 78.9.1, 78.9.3 (04TY)). The fppf torsor theory
here is developed for `G` flat and locally of finite presentation over `S`, and the fpqc torsor
theory for `G` flat and affine over `S`; these are standing hypotheses on `G`. API:
*Torsor.trivial* (`G` acting on itself), `Torsor.trivial_iff_section` (a torsor is isomorphic to `G`
iff it has a section), *Torsor.hom_isIso* (equivariant maps of torsors are isomorphisms),
*Torsor.baseChange*, *Torsor.flat_of_flat* (flatness of the specified projection in
`EtaleLocal @Flat` for an algebraic-space torsor under an étale-locally flat group space;
this does not assert scheme-relative representability),
*Torsor.toSheafTorsor*: the fppf sheaf `P` with its `h_G`-action is a torsor under the sheaf of
groups `h_G` on the big fppf site `(Sch/S)_fppf` in the sense of §2.3. Define the **set of torsor
classes** as Layer 2's `NonabelianH1 h_G`, for `h_G` as a sheaf of groups on the big fppf site
over `S` (§2.3): `torsorClasses G := NonabelianH1 h_G`, pointed by the trivial torsor;
`torsorClasses.mk P h : torsorClasses G` for `IsTorsor G P`, `torsorClasses.mk_eq_base_iff` (iff
`P` has a section), `torsorClasses.surjective_mk` (every torsor sheaf under `h_G` is an algebraic space by
`torsorRepresentability`, so `mk` is a bijection from isomorphism classes of geometric torsors),
`torsorClasses.pushforward` along a homomorphism `G → G'` (Poonen 2017,
§5.12.4, Proposition 5.12.14; Proposition 6.5.9, Example 6.5.5). Define the multiplicative group
space `Gm S : GroupSpace S`, the group space of the group scheme `𝔾_{m,S} = Spec_S O_S[t, t⁻¹]`
(`Spec (ℤ[t, t⁻¹]) ×_ℤ S` with its `GrpObj` structure, through *GroupSpace.ofGroupScheme*), with
`Gm_obj` (its points over a specified map `T → S` are in bijection with `Γ(T, O)^×`; the sheaf of
points of this group space is §2.9's `AlgebraicGeometry.Scheme.Gm S`).
`Gm_points` strengthens this to a multiplicative equivalence on the native group of morphisms
over `h_S`; `Gm_points_naturality` identifies restriction with `Units.map` of
`Scheme.Hom.appTop` (Stacks, Section 39.5, Example 39.5.1).
Define `picEquiv : torsorClasses (Gm S) ≃ LineBundleClass S`. Its forward map sends
`P` to the class of `P ×^{𝔾_m} 𝔸¹`; `picEquiv.symm` sends `[L]` to the frame torsor
`Isom(O_S,L)` with the left action `g·φ := φ ∘ (g⁻¹)`. On `𝔸¹` use `g·v=gv`;
evaluation `(φ,v) ↦ φ(v)` is invariant under the diagonal action and identifies the
contracted product with the total space of `L`. This bijection sends the base point to
`O_S` and agrees with Hilbert 90 (§2.11, `H¹_fppf(S, 𝔾_m) = H¹_ét(S, 𝔾_m) = Pic(S)`)
and `NonabelianH1.equivSheafH` (Stacks, Theorem 59.24.1 (03P8)). The trivial group cannot replace `Gm S`: for the trivial group over `ℙ¹_k` the torsor classes are a point while
`Pic(ℙ¹) = ℤ` (the projective-line Picard Check below). Prove `torsorRepresentability`: an fppf
sheaf `P` over `S` with an `h_G`-action that is a pseudo-torsor and trivial over an fppf covering
of `S`, with no algebraicity assumed on `P`, is an algebraic space and a torsor in the sense of
`IsTorsor`: it is fppf-locally the algebraic space `G ×_S S_i`, the coproduct of these pieces is the
algebraic space `G ×_S ∐ S_i`, and with that coproduct hypothesis the algebraic-space predicate is
fppf local (§1.14a; Stacks, Lemma 80.11.1 (04SK); Poonen 2017, Remark 6.5.11, p. 182; Poonen's
Theorem 6.5.10 (i), representability by a scheme, is the narrower case of an fppf group scheme `G`
affine over a locally Noetherian `S`).
*Needs:* §1.14a, §1.13, §2.3, §2.11; Mathlib `PresheafOfGroups.H1`, `fppfTopology`; Tau Ceti
`LineBundleClass`, `CommHopfAlgCat.isPullback_fppfQuotientTorsor`.

**Checks.**
- The flatness conclusion is for the torsor's own
  algebraic-space projection, with no assumption that the torsor is a scheme.

- `G` is a `G`-torsor with the base-point class.
- In characteristic `p`, the `p`-th power map `𝔾_m → 𝔾_m` over
  `S = 𝔾_m` (coordinate `t`) is a `μ_p`-torsor over `S`; its fibre over the generic point is
  `Spec k(t)[s]/(s^p − t)`, a purely inseparable extension, so the torsor is not étale-locally
  trivial over `S`: no separable extension of `k(t)` contains a `p`-th root of `t`, since such a
  root is purely inseparable over `k(t)` and `t` is not a `p`-th power. The test asserts the
  statement about the torsor over `S = 𝔾_m` through the local-section predicate, not about a
  single fibre.
- The fibre over `t = 1` is `μ_p = Spec k[s]/(sᵖ − 1)`,
  nonreduced and nevertheless the trivial `μ_p`-torsor, because it has the section `s = 1`;
  nonreducedness is not an obstruction to étale-local triviality and must not be used as one.
- For a smooth connected group `G` of positive dimension
  over `𝔽_p`, the left action `g · x := F(g)x` of `G` on itself makes `G(𝔽̄_p)` a `G(𝔽̄_p)`-torsor, but
  `G` with this action is not a `G`-torsor: `(a, pr₂)` is inseparable of degree `p^{dim G}`, so the
  pseudo-torsor clause fails (Poonen, Warning 5.12.6).
- The empty space over a nonempty `S` is not a torsor (no local sections).
- For `L/K` quadratic Galois, `Spec L` is a `(ℤ/2)_K`-torsor over `Spec K`
  with no `K`-point.
- For the trivial group the classes form a point.
- For `k` separably closed and `G` smooth, the classes form a
  point.
- `torsorClasses (μ_2 / Spec ℚ) ≅ ℚ^×/(ℚ^×)²`.
- `torsorClasses (Gm ℙ¹_k) ≅ ℤ` by `picEquiv`.
- For `G` the trivial group over `ℙ¹_k`, `torsorClasses G` is a
  point while `LineBundleClass ℙ¹_k ≅ ℤ`; no equivalence exists, so `picEquiv` genuinely depends on
  `Gm`.
- The Čech set `PresheafOfGroups.H1 h_{𝔾_m} {ℙ¹ → ℙ¹}` of the trivial
  covering is a point while `torsorClasses (Gm ℙ¹)` is `ℤ`; one covering cannot classify all torsors.

- A nonempty `T` has no map to the empty base, whereas
  `Γ(T,O)^×` contains `1`. The units comparison is for points over a specified `T → S`.

- relative points carry product,
  identity and inverse to multiplication, `1` and inverse in `Γ(T,O)ˣ`.
- The empty test scheme has a singleton group of relative points.

*Lean:* `Groups.IsTorsor`, `Groups.Torsor.trivial_iff_section`, `Groups.torsorRepresentability`.
The torsor-class carrier, `Gm S`, `picEquiv` and the rest of the API are specified in this README
only.

### 1.16 Contracted products and twisting

Define `contractedProduct G P X := (P × X)/G` for a `G`-torsor `P` and a `G`-space `X`, the quotient
of §1.5 by the diagonal action, with `contractedProduct_trivial` (`G ×^G X ≅ X`),
`contractedProduct_baseChange`, `contractedProduct_isAlgebraicSpace`; `innerForm G P := P ×^G G` for
the conjugation action, a group space; `pushforwardTorsor φ P := P ×^G H` along a homomorphism
`φ : G → H` (Poonen 2017, §5.12.5.2, §6.5.6). Prove `twistingBijection`: for a `G`-torsor `E`,
`P ↦ P ×^{innerForm G E} E`, the contraction over `innerForm G E = Aut_G(E)` acting on `E` on the
left, is a bijection `torsorClasses (innerForm G E) ≃ torsorClasses G` sending the base point to
the class of `E`, with inverse `Q ↦ Isom_G(E, Q)` (Poonen 2017, §5.12.5.3, over a field, where the
inverse map is subtraction of the class of `E`; over a general base it is the fppf-local form of
that statement, §6.5.6 giving the constructions over `S` without the bijection). Define `FormOf X`
as an fppf sheaf over `S` locally isomorphic to `X`, with isomorphisms over `S` as morphisms.
Its isomorphism classes correspond to `H¹_fppf(S,Aut_S(X))`, where `Aut_S(X)` is the
automorphism sheaf; forms trivialized by a fixed fppf cover `E → S` correspond to the
preimage of the base point under restriction to `H¹_fppf(E,Aut_E(X_E))`.
For an action `G → Aut_S(X)`, contracting a `G`-torsor gives a map to these forms;
this map need not be injective. The classification is about sheaf forms; for algebraic-space
forms it uses the same isomorphism relation (Poonen 2017, Theorem 4.5.2, §§5.12.5.1 and 5.12.5.3, §6.5.6.4). *Needs:* §1.5, §1.15.

**Checks.**
- `G ×^G X ≅ X`.
- `P ×^G (point) ≅ point` for every torsor `P`.
  Over `ℝ`, the two `ℤ/2`-torsors trivialized by `Spec ℂ` give the same form of
  `Spec ℝ`. An arbitrary acting group does not classify unadorned forms.
- The automorphism sheaf of the point over `S` is trivial,
  so it has one form; forms of `𝔸¹` with specified linear structure use `𝔾_m`.
- Restriction to the identity cover has trivial kernel, whereas
  `Spec ℂ → Spec ℝ` trivializes both classes of `ℤ/2`-torsors.
- The frame torsor of a line bundle twisted by the scaling
  action on `𝔸¹` is the total space of the line bundle, using `g·φ=φ∘g⁻¹`
  (this is `picEquiv` applied to `picEquiv.symm [L]`). For `L=O(1)` on `ℙ¹`,
  the resulting bundle has degree `+1`, not `−1`.
- For `Spec L` over `Spec K` (`L/K` quadratic Galois)
  twisted by itself, the contracted product is `Spec K ⊔ Spec K`, with `K`-points, while the presheaf
  quotient has none.

### 1.17 Categorical and geometric quotients

For a pre-relation `s, t : R → U` of algebraic spaces over `B` (for instance the action groupoid),
define `IsInvariant s t φ` (`s ≫ φ = t ≫ φ`) and `IsCategoricalQuotient s t φ`: `φ : U → X` is
invariant and every invariant morphism to an algebraic space factors uniquely through `φ`, with
*IsCategoricalQuotient.unique* (Stacks, Definitions 83.3.1 (048E), 83.4.1 (048J)). Define the
**invariant sections**: for `φ` invariant, `(φ_* O_U)^R ⊆ φ_* O_U` is the equaliser of
`s^♯, t^♯ : φ_* O_U ⇉ (φ ∘ s)_* O_R` on the small étale site of `X` (§1.10), with the canonical
comparison `O_X → (φ_* O_U)^R` induced by `φ^♯`. Define `IsGeometricQuotient s t φ` for a **pre-equivalence relation**: on each
scheme-valued point set the image of `(s,t)` is an equivalence relation (in particular this
includes action groupoids). Require `φ` invariant, `|φ|` surjective, and the induced
map `R → U ×_X U` surjective on underlying points of the actual fibre product. This
is the geometric orbit condition with field extensions allowed, not a condition on
`|U| ×_|X| |U|` (Stacks, §83.5 (048M), Definition 83.5.4 and Lemma 83.5.17).
For an arbitrary pre-relation use its generated pre-equivalence relation as in Lemma 83.5.6.
Require also `φ` universally submersive (`|φ ×_X Z|` is a quotient map for every
`Z → X`); and the comparison `O_X → (φ_* O_U)^R` is an isomorphism (Stacks, Definition 83.10.1
(04AE)). The last clause is essential: without it `Spec k[ε]/ε² → Spec k` with the identity
relation satisfies every topological clause and is not a categorical quotient
(the dual-number quotient Check below). Apart from `finiteGroupQuotient_projective` below, the
geometric-quotient API here consists of this predicate and its tests; a general categorical
criterion, uniqueness theorem for geometric quotients, and flat-base-change or torsor construction
theorems are outside its scope. In particular,
a geometric quotient is not assumed to be a coequalizer in algebraic spaces. The direct-image sheaf is precomposition of the source structure sheaf by the étale-site
pullback functor. The invariant
sheaf is the native categorical equalizer of `pushforwardStructureSheafMap s` and
`pushforwardStructureSheafMap t`; `structureSheafToInvariants` is its lift of
`structureSheafMap φ` (Stacks, Definition 83.8.1 (04AA), Definition 83.10.1 (04AE)).

Prove `finiteGroupQuotient_projective`: let `S` be a Noetherian scheme, `f : Y → S` projective, and
`Γ` a finite group acting on `Y` by `S`-automorphisms; the action need not be free and `|Γ|` need
not be invertible on `S`. Every `Γ`-orbit of points of `Y` lies in a `Γ`-stable affine open, and the
affine invariant quotients of these opens (`TauCeti.AffineInvariantQuotient.quotient`) glue to a
scheme `Y/Γ` with `q : Y → Y/Γ` finite, surjective and `Γ`-invariant, `O_{Y/Γ} = (q_* O_Y)^Γ`, and
`q` satisfies `IsGeometricQuotient` and *IsCategoricalQuotient* for the action groupoid. For an
`f`-ample invertible `L` on `Y`, let `M := ⊗_{γ ∈ Γ} γ^* L` with its canonical `Γ`-linearization.
The invariant algebra `A := (⊕_{k ≥ 0} f_* M^{⊗k})^Γ` is a finitely generated graded quasi-coherent
`O_S`-algebra. Its degree-zero part `A_0 = (f_* O_Y)^Γ` is a finite `O_S`-algebra, in general not
`O_S`, and the theorem imposes no condition on it. For some `N > 0` the `N`-th Veronese subalgebra
`A^{(N)}`, whose degree-zero part is again `A_0`, is generated by `A_N` as a graded `A_0`-algebra.
`Y/Γ` is a closed subscheme of `relativeProj A^{(N)}` (§0.3, which takes this degree-zero part as
it is; `relativeProj_veronese` identifies it with `relativeProj A`), so `Y/Γ → S` is projective by
`relativeProj_closedImmersion`, and the restriction `L_Q` of `O(1)` is an invertible sheaf
relatively ample over `S`, with `q^* L_Q ≅ M^{⊗N}` compatibly with the
linearizations (Rydh 2013,
Proposition (3.8), p. 13, Definition (3.17), p. 18, Lemma (4.3) and Theorem (4.4), p. 20,
Proposition (4.7), case (B′), and its proof, pp. 20–22, Remark (4.9)(4), pp. 22–23; Stacks,
Section 39.23 (03BE)). Formation of `Y/Γ` is asserted to commute with flat base change on `S` only
(Stacks, Lemma 15.112.7 (0BRH)). *Needs:* for the quotient predicates and
`finiteGroupQuotient_projective`, §0.3, §1.7, §1.9, §1.10, §1.14, §1.15 and Tau Ceti
`TauCeti.AffineInvariantQuotient`.

**Checks.**
- For `Y=S=ℙ¹_k`, `f=id`, `Γ=1`, and `L=O(−1)`,
  the quotient is projective over `S` and `L_Q=O(−N)` is relatively ample but not absolutely ample.
  Over the affine base `Spec ℤ[1/m]`, relative ampleness does imply absolute ampleness.
- For a finite group `Γ` acting on `Spec A`, `Spec A → Spec A^Γ` is a
  geometric quotient: two primes with the same contraction to `A^Γ` are conjugate, and
  `O_{Spec A^Γ} = (π_* O)^Γ`; this is Tau Ceti's `TauCeti.AffineInvariantQuotient.quotient` and
  `.projection`.
- `𝔸²_k → Spec k` is a categorical but not a geometric quotient for
  the scaling action of `𝔾_m` (the fibre over the point is not one orbit).
- `𝔸² ∖ {0} → ℙ¹` is a geometric quotient for scaling.
- scaling on `𝔸¹` has no geometric quotient.
- For `U = Spec k[ε]/(ε²)`, `R = U` with `s = t = 𝟙` and
  `φ : U → Spec k`, every topological clause of `IsGeometricQuotient` holds, the comparison
  `k → k[ε]/(ε²)` is not an isomorphism, and `φ` is not a categorical quotient (`𝟙_U` is invariant
  and does not factor through `Spec k`); the identity-relation quotient is `U` itself, with its
  nilpotents, not its reduction.

- The identity relation and identity map satisfy the predicate.
- The identity quotient of the empty scheme satisfies it.
- On `U = Spec ℚ(t)`, let `R = ⨿_{n∈ℤ} U`
  with source identity on each component and target induced by `t ↦ t+n`.
  The structure map to `Spec ℚ` fails the predicate: in an algebraic closure of `ℚ(t)`,
  the points `t ↦ t` and `t ↦ 2t` are never related, even after field extension.
  The invariant functions are `ℚ` (and `L` after finite separable `L/ℚ`), so the
  invariant-sheaf clause does not conceal the failure of the geometric orbit clause.

- For `U = Spec(k × k) → X = Spec k`, with the exchange action
  encoded by `U ×_X U ⇉ U`, invariant sections are the diagonal copy of `k`; the comparison
  is an isomorphism.
- The identity direct image is the structure sheaf.
- The direct image from the empty scheme is the zero ring on each test
  object.
- For `Spec B → Spec A`, evaluation at the final object of the small
  étale site of `Spec A` gives `B`, agreeing with the native affine global-sections computation.
- For `s = t = id_U`, the invariant sheaf is `φ_* O_U`.
- For `φ = id_X`, the comparison is an isomorphism, including
  the empty scheme.
- For `Spec k[ε]/ε² → Spec k` and the identity relation, the comparison
  is not invertible; the nilpotent section survives in the invariant sheaf.
- composing the comparison with the equalizer inclusion gives exactly
  `structureSheafMap φ`, the library equalizer-lift equation.

- `Γ = ℤ/2` acting on `ℙ¹_ℤ` by `[x : y] ↦ [−x : y]`
  fixes `0` and `∞`, and `2` is not invertible on `Spec ℤ`. With `L = O(1)`, `M = O(2)` and its
  invariant sections in degree `k` are the forms in `x², y²` of degree `k`, so `N = 1`, `Y/Γ = ℙ¹_ℤ`,
  `q[x : y] = [x² : y²]` and `q^* O(1) ≅ M`.
- In the same example `Γ` acts trivially on the fibre over
  `𝔽_2`, whose quotient is `ℙ¹_{𝔽_2}` with the identity, while the fibre of `q` is the Frobenius
  `[x : y] ↦ [x² : y²]`, a universal homeomorphism that is not an isomorphism: formation of `Y/Γ`
  does not commute with the base change `ℤ → 𝔽_2`.
- Over a field `k`, `Γ = ℤ/2` exchanging the factors of
  `ℙ¹_k × ℙ¹_k` fixes the diagonal pointwise; the quotient is `ℙ²_k`, the space of binary
  quadratic forms up to scalars, via `q(a, b) = ab`, with `q^* O(1) ≅ O(1, 1)`. With the ample
  `L = O(1, 1)`, `M = L ⊗ σ^* L = O(2, 2)`, the invariant algebra is `⊕_k H⁰(ℙ²_k, O(2k))`, so
  `N = 1`, `L_Q = O_{ℙ²}(2)` and `q^* O(2) ≅ M`.
- Over `S = Spec k`, let `Y = ℙ¹_k ⊔ ℙ¹_k`, `Γ = 1` and `L`
  restrict to `O(1)` on each component. Then `M = L`, `N = 1` and
  `A_0 = Γ(Y, O_Y) = k × k ≠ k`, as in every Veronese subalgebra; `A` is generated in degree one
  over `A_0` and not over `k`, `relativeProj A = Y` and `q` is the identity. The algebra is the one
  of §0.3's two-component projective-line Check.

The invariant and categorical quotient predicates,
invariant sections, `IsGeometricQuotient`, *IsCategoricalQuotient.unique* and
`finiteGroupQuotient_projective` are specified in this README only.

### 1.18 Stacks in groupoids, stackification and 2-fibre products

Define *StackInGroupoids*: a `SchPseudofunctor` whose fibre categories are groupoids (Mathlib
`IsGroupoid`) and which is a stack for `fppfTopology` (Stacks, Definitions 8.4.1 (026F), 8.5.1
(02ZI)); *StackInGroupoids.Hom* (strong transformations), `IsFibrewiseEquiv`. API:
*StackInGroupoids.ofSheaf* (the stack in setoids of an fppf sheaf; Lemma 8.6.3 (0432)), `yonedaEquiv`
(`Hom(h_T, X) ≃ X(T)`, an equivalence of groupoids retaining automorphisms; Categories, Lemma
4.41.2 (004B)), `isFiberedInGroupoids` (the Grothendieck construction is fibred in
groupoids), `limit` (stacks in groupoids are closed under limits). The trivial-torsor
prestack is compared with its stackification in the Checks below.

*In Tau Ceti:* `TauCeti.AlgebraicGeometry.StackInGroupoids`, `TauCeti.AlgebraicGeometry.StackInGroupoids.Hom`, `TauCeti.AlgebraicGeometry.StackInGroupoids.Hom.IsFiberwiseEquiv`, `TauCeti.AlgebraicGeometry.StackInGroupoids.ofSheaf`, `TauCeti.AlgebraicGeometry.StackInGroupoids.ofScheme`, `TauCeti.AlgebraicGeometry.StackInGroupoids.yonedaEquiv`, `TauCeti.AlgebraicGeometry.StackInGroupoids.isFiberedInGroupoids`, `TauCeti.AlgebraicGeometry.StackInGroupoids.limit`.

Define the generic, site-level stackification first, and the scheme/fppf/groupoid version as
its specialisation: for any small site `(C, J)` (a category `C : Type u` with `Category.{u} C` and
`J : GrothendieckTopology C`) and any category-valued pseudofunctor
`F : LocallyDiscrete Cᵒᵖ ⥤ᵖ Cat.{u, u}` — not required to be a prestack in Mathlib's sense (the
Hom presheaves need not be sheaves) and not required to be groupoid-valued — define
`Stack.stackification J F`, the associated stack for `J`, by Hom-sheafification followed by
adjoining descent objects (Stacks, Section 8.8 (02ZM), Lemmas 8.8.1 (02ZN), 8.8.2 (0435) and 8.8.3
(04W9), which construct the stackification of an arbitrary fibred category with its universal
property; Section 8.9 (02ZO), Lemma 8.9.1 (02ZP), is the case of categories fibred in groupoids used
by `stackification` below), with the unit
`Stack.toStackification` (a strong transformation `F → stackification J F`), and prove
`Stack.isStack_stackification` (Mathlib `IsStack` for `J`), `Stack.stackificationUniversal` (for
every `J`-stack `G`, precomposition with the unit is an equivalence between the categories of
strong transformations and modifications `stackification J F → G` and `F → G`: a 2-categorical
universal property), `Stack.stackification_of_isStack` (a stack is its own stackification),
`Stack.stackificationDiscreteEquiv` (for a discrete pseudofunctor from a presheaf of sets it is
Mathlib's `presheafToSheaf`), `Stack.stackification_isom_sheafify` (the `Isom` presheaves of the
stackification are the `J`-sheafifications of those of `F`) and
`Stack.stackification_locally_essSurj` (every object of the stackification is `J`-locally in the
image of the unit). Then `stackification` of a prestack in groupoids on `Scheme.{u}` for the fppf
topology, with `stackification.η`, `.lift`, `.isom_sheafify` and `.locally_essSurj`, is
`Stack.stackification fppfTopology` applied to a groupoid-valued `SchPseudofunctor`, and the
v-stacks of DiamondsAndVStacks D0.25 are `Stack.stackification` on `(Perfd, v)`; neither is a
second construction. Likewise define the generic 2-fibre product `Stack.twoFibreProduct` of two
maps of `J`-stacks over a common target on any site, objectwise Mathlib's
`CategoryTheory.Limits.CategoricalPullback` with its restriction functors and constraints, with
`.fst`, `.snd`, `.iso` (the 2-cell), `.lift` and its 2-universal property, and let
`twoFiberProduct X Y Z` with `.fst`, `.snd`, `.iso`, `.lift`, `.ofSheaf` (for sheaves it is the
fibre product of sheaves) be its fppf scheme instance (Stacks, Lemma 8.4.6 (026G) for 2-fibre
products of stacks, Lemma 8.5.6 (02ZL) for stacks in groupoids; Section 4.31 (003O)); DiamondsAndVStacks D0.26 is the `(Perf, v)` instance. The geometric separatedness
conventions stay separate from the carrier: proper-diagonal separatedness of algebraic stacks
(§1.19) is not identified with the closed-immersion-diagonal separatedness of DiamondsAndVStacks.
*Needs:* §1.1; Mathlib `Pseudofunctor`, `IsStack`, `IsPrestack`, `DescentData`, `toDescentData`,
`sheafHom`, `presheafToSheaf`, `IsGroupoid`, `StrongTrans`, `StrongTrans.Modification`,
`CategoricalPullback`, `CoGrothendieck`.

**Checks.**
- `T ↦ Hom(T, X)` (discrete) is a stack in groupoids.
- For `G` flat and locally of finite presentation, `T ↦` (groupoid
  of `G_T`-torsors) is a stack in groupoids `BG`.
- The quasi-coherent pseudofunctor is a stack but not in
  groupoids.
- Stackification fixes a stack, and on a set-valued presheaf it is sheafification.
  The prestack of trivial `ℤ/2`-torsors over `Spec ℝ` stackifies to `B(ℤ/2)`, which
  includes the nontrivial class of `Spec ℂ`.
- A 2-fibre product along an identity recovers the other factor. For schemes it agrees
  with their fibre product, whereas `pt ×_{BG} pt = G`, retaining the automorphisms.
- On the site of open subsets of a
  topological space with its canonical topology, the stackification of the constant prestack with
  fibre a fixed category `A` is the stack of locally constant `A`-valued data (descent objects
  glued from local sections, Stacks, Lemma 8.8.1 (02ZN)); on the one-point site it is `A` again, and
  the result is not groupoid-valued when `A` is not (take `A` with a non-invertible arrow).
- connectedness of the base does not
  give `A` back: on the circle `S¹` with `A = B(C₂)`, the global fibre of the stackification is the
  groupoid of locally constant `C₂`-torsors, which has at least two non-isomorphic objects, the
  trivial double cover `S¹ ⨿ S¹ → S¹` and the connected cover `z ↦ z²` with deck action
  `z ↦ −z` (different numbers of components), while `B(C₂)` has one isomorphism class.
- The quasi-coherent pseudofunctor is a
  category-valued fppf stack and is its own stackification; the groupoid-only version does not
  apply to it.

Stacks in groupoids, their morphisms and API, generic site-level stackification,
and 2-fibre products and their fppf/groupoid specialisations are specified in this README only.

### 1.19 Representable morphisms, algebraic stacks and Deligne–Mumford stacks

Define `IsRepresentableBySpaces f` for a 1-morphism of stacks in groupoids: for every scheme `T` and
object of `Y(T)` the 2-fibre product `T ×_Y X` is equivalent to the stack of an algebraic space over
`T` (Stacks, Definition 94.9.1 (02ZW)); `RepresentableProperty P f` for a property `P` of morphisms
of spaces stable under base change and fppf local on the base (Section 94.10 (03YJ)). API: `IsRepresentableBySpaces.baseChange`,
`.comp`, `diag_representable_iff` (the diagonal is representable iff every `T → X` is). Define
`IsAlgebraicStack X`: the diagonal is representable by algebraic spaces and there is a scheme `U`
with a smooth surjective `U → X` (Stacks, Definition 94.12.1 (026O)), with `.diagonal`, `.atlas`,
`.ofSpace`, `.twoFiberProduct` (a 2-fibre product of algebraic stacks is an algebraic stack and is
the 2-fibre product among algebraic stacks; Lemma 94.14.3 (04T2)), `.of_equiv`. Define
`IsDeligneMumford X`: an algebraic stack with an étale surjective `W → X` from a scheme (Definition
94.12.2 (03YO)), with `.iff_unramified_diagonal` (Theorem 101.21.6 (06N3)), `.isAlgebraic`, `.ofSpace`,
`.twoFiberProduct`. *Needs:* §1.4, §1.9, §1.18; Mathlib `Smooth`, `Surjective`, `Etale`,
`FormallyUnramified`.

**Checks.**
- Identities and morphisms between stacks of algebraic spaces are representable.
  The map `S → BG` is representable with fibre `G`; `BG → S` is not representable
  for nontrivial `G`.
- Schemes are algebraic stacks. Over `Spec ℤ`, `B𝔾_m` is algebraic with smooth atlas
  `Spec ℤ`; the quasi-coherent pseudofunctor is not an algebraic stack because its arrows
  need not be invertible. The functor of `Spf k[[t]]` has no smooth atlas.
- Algebraic spaces and `BG` for finite constant `G` are DM. Over `𝔽_p`, `Bμ_p` is
  algebraic but not DM; `B𝔾_m` is also not DM.

### 1.20 Inertia, the setoid criterion, properties of morphisms and presentations

Define `inertia X := X ×_{X × X} X` with `inertia.equivDiagonal`, `inertia.representable`,
`relativeInertia f`, `automorphismGroup x` for `x ∈ X(T)` (Stacks, Section 8.7 (036X), Lemmas 8.7.1
(036Y), 8.7.2 (04ZM)). Prove `setoid_criterion`: an algebraic stack whose inertia is trivial is an
algebraic space (Stacks, Proposition 94.13.3 (04SZ)). Define `SmoothLocal P f` for a property `P`
of morphisms of spaces that is smooth local on the source-and-target (smooth, flat, locally of
finite presentation or type, surjective): `f : X → Y` has `P` if for smooth atlases `V → Y` and
`U → X ×_Y V` the composite `U → V` has `P`, with `SmoothLocal.atlas_independent`; define
`IsSeparatedStack` (the diagonal is proper), and call `f` *quasi-separated* when its diagonal,
representable by algebraic spaces (§1.19), is quasi-compact and quasi-separated:
`RepresentableProperty` (§1.19) of `QuasiCompactSpace` and `QuasiSeparatedSpace` (§1.9) holds for
`Δ_f` (Stacks, Definition 101.4.1 (04YW)).

**Underlying topological spaces of algebraic stacks.** Define `Stacks.points X : TopCat`
for an algebraic stack `X` by field-valued objects modulo isomorphism after a common field
extension, with the quotient topology from a smooth surjective scheme atlas. Prove
`Stacks.points.ofSpace` and `.ofScheme` (agreement with §1.7 and the native scheme topology),
`.atlasIndependent` (comparison through `U ×_X U'`), `.map` (continuous, unchanged by
2-isomorphism, preserving identities and composition), and `.atlasOpenSurjective`.
Prove `.pullbackSurjective`: the map `|X ×_Y Z| → |X| ×_|Y| |Z|` is surjective, and
`.baseChangeImage`: the image of the base change of `h : W → X` along `Z → X` is the
inverse image of `|h|`'s image. These statements use the actual 2-fibre product.
Smooth atlases remain open surjective quotient maps after every base change to an algebraic
stack (`Stacks.points.atlasBaseChange`). Sources: Stacks, Definition 100.4.2 (04XG),
Lemmas 100.4.3 (04XH), 100.4.5 (04XJ), 100.4.7 (04XL), Definition 100.4.8 (04Y8).
*Needs:* §1.7, §1.18–§1.19; `SmoothLocal` and the smooth presentation below.

**Checks.**
- The identity atlas of a scheme recovers its topology; an étale
  presentation of an algebraic space recovers §1.7's topology.
- For the constant group `G = ℤ/2` over an algebraically closed
  field, `|BG|` is one point. The atlas `Spec k ⊔ Spec k → BG` gives the same topology
  as `Spec k → BG`.
- `Spec k ×_{BG} Spec k = G` has two points, while
  `|Spec k| ×_|BG| |Spec k|` has one. The comparison is surjective; it is not an identification
  of the underlying spaces.

Define `UniversallyClosedStack f` using `Stacks.points`: every base change
`X ×_Y Y' → Y'` to an algebraic stack induces a closed map. Define `QuasiCompactStack f`
by quasi-compactness of `|X ×_Y T|` for every affine scheme `T → Y`, and finite type by
`SmoothLocal` locally of finite type together with `QuasiCompactStack`. Define a locally
Noetherian algebraic stack by a locally Noetherian smooth scheme atlas, and prove independence
of that atlas (Stacks, Definition 100.7.2 (04YG), Remark 100.7.3 (04YH),
Definition 101.17.1). Define `IsProperStack` as separated, of finite type and universally
closed, with `IsProperStack.of_representable`, `.baseChange`
(Stacks, Definitions 101.4.1 (04YW), 101.13.2 (0513), 101.16.2 (06FN), 101.37.1 (0CL5)). Prove
`stack_presentation`: every algebraic stack is `[U/R]` for a smooth groupoid `(U, R)` of §1.14, and
the quotient stack of a smooth groupoid is algebraic; atlas independence (Stacks, Theorem 94.17.3
(04TK), Lemma 94.16.2 (04T5), Theorems 97.16.1 (06DC), 97.17.2 (06FI)). *Needs:* §1.7, §1.8, §1.9, §1.14,
§1.19.

**Checks.**
- An algebraic space has trivial inertia; `I_{BG} = [G/G]` with the conjugation action.
  In particular the trivial `S_3`-torsor has automorphism group `S_3`.
- `BG → S` is proper for finite constant `G`. In contrast, `B𝔾_m → Spec ℤ` is smooth
  of finite type but not separated; the affine line with doubled origin is also of finite
  type and not separated. The stack of `ℙ¹_k` is proper over `k`.

**Properness from DVR lifts after extension.** This subsection owns the stack criterion.
For `f : X → Y`, `j : Spec K → Spec R`, `x : Spec K → X`, `y : Spec R → Y` and a
specified 2-isomorphism `γ : y ∘ j ≅ f ∘ x`, define *Stacks.ValuativeLift* as data
`a : Spec R → X`, `α : a ∘ j ≅ x`, `β : y ≅ f ∘ a`, with
`γ = (id_f ⋆ α) ∘ (β ⋆ id_j)`, including the pseudofunctor coherence isomorphisms.
Its arrows are isomorphisms `θ : a ≅ a'` satisfying
`α = α' ∘ (θ ⋆ id_j)` and `β' = (id_f ⋆ θ) ∘ β`. Construct this groupoid and prove its
compatibility with 2-base change. *Stacks.ValuativeLift.reidentify* composes `α` with a
chosen `e : x ≅ x'` and replaces `γ` by `(id_f ⋆ e) ∘ γ`, preserving compatibility
(Stacks, Definition 101.39.1 (0CLA), Lemmas 101.39.2 (0CLC), 101.39.4 (0CLE)).

Define `StackDVRLiftingAfterExtension f`: for every DVR `R`, fraction field `K` and
such specified diagram, there are a field extension `K'/K` and a valuation ring `R' ⊆ K'`
with fraction field `K'` dominating `R`, and a *ValuativeLift* of the pulled-back diagram
with its induced `γ'`. Domination means an injective local ring map `R → R'`, compatible
with the inclusions into `K'`; the base and generic restriction maps commute.
The allowed `R'` need not be a DVR, and `K'/K` need not be finite. A chosen-place DVR
extension supplied by StableReduction is sufficient lifting data. Prove
`IsProperStack.ofDVRLifting`: if `X`, `Y` are algebraic stacks, `Y` is locally Noetherian,
`f` is separated and of finite type, and `StackDVRLiftingAfterExtension f`, then
`IsProperStack f`. This is Stacks, Lemma 106.11.3 (0CQM) with `h = id_X`: the identity
is of finite type and its image is dense. It tests every generic object of `X`.
The theorem includes the Noetherian reduction from valuation rings to these DVR tests
and derives universal closedness for the topology above.
Prove `IsProperStack.representableComparison`: for scheme morphisms the compatible lift
groupoid is canonically equivalent to the discrete groupoid of Mathlib's
`ValuativeCommSq.commSq.LiftStruct`,
and stack properness agrees with native `IsProper` (Stacks, Lemmas 101.39.9 (0CLJ),
101.39.13 (0CLN); Mathlib `IsProper.eq_valuativeCriterion`).
*Needs:* the topology, morphism properties and presentations above; §1.18–§1.19.

**Checks.**
- For `R = ℂ[[t]]`, `K = ℂ((t))` and constant
  `G = ℤ/2`, the proper DM stack `BG → Spec ℂ` has the generic torsor
  `Spec K(√t)`. It has no lift over `R`: finite étale torsors over this strictly henselian
  ring are trivial, and `t` has odd valuation so is not a square in `K`. After
  `R → ℂ[[u]]`, `t ↦ u²`, it is trivial and extends with its chosen generic identification
  (Stacks, §101.39 (0CL9), example after Definition 101.39.10).
- `ℙ¹_ℤ → Spec ℤ` has unique lifts over the original valuation
  ring by Mathlib's `IsProper.eq_valuativeCriterion`; their discrete lift groupoids give
  the same properness through `IsProperStack.ofDVRLifting`.
- `B𝔾_m → Spec ℤ` satisfies DVR existence even without
  extension, since a line over a field is trivial and extends as a free line. Its diagonal
  has fibre `𝔾_m`, which is not proper; the separatedness hypothesis excludes it.

The compatible valuative lift retains the generic identification `α`, base identification `β`
and their compatibility for restriction along any scheme morphism `j`; reidentification
transports the chosen generic isomorphism. These constructions, the stack topology and
properness criterion are specified in this README only.

### 1.21 Quotient stacks, line bundles with a section, root stacks

Define first the generic quotient stack on any site `(C, J)`: for a groupoid object `(X, R)` in
`J`-sheaves (source and target `s, t : R → X`, composition, identity, inverse), `Stack.quotient J
(X, R) = [X/R]` is the `Stack.stackification` (§1.18) of the objectwise groupoid prestack with
objects `X(T)` and arrows `R(T)`, with `Stack.quotient.π : X → [X/R]`, the equivalence
`R ≃ X ×_{[X/R]} X` (from the groupoid axioms), the description of its objects over `T` as
locally trivial `R`-torsors, `.desc` and the sheafification of `X/R` as its sheaf of isomorphism
classes (Stacks, Definition 78.20.1 (044Q) with the unit and 2-cell of Lemmas 78.20.2 (044R) and
78.20.3 (044S); the 2-cartesian square, Lemma 78.22.2 (04M9); the 2-coequaliser property, Lemma
78.23.2 (044U); objects as descent data `(u_i, r_ij)` along a covering, which are the locally trivial
`R`-torsors, and isomorphisms as compatible local sections of `R`, whence the isomorphism classes,
Lemma 78.24.1 (044X); the arguments are site-independent); DiamondsAndVStacks D0.26 is the `(Perf, v)` instance.
Then `quotientStack (U, R)` for a groupoid scheme and `actionQuotient G X = [X/G]` with
`actionQuotient.torsorEquiv` (objects over `T` are `G_T`-torsors with equivariant maps to `X`),
`quotientStack.π : U → [U/R]`, `.isCartesian`, `.desc`, `.torsor` (`π` is a `G`-torsor for
`[X/G]`) are the fppf scheme instances of `Stack.quotient`. Prove `quotientStack_algebraic`: `[U/R]` is algebraic for a flat locally finitely
presented groupoid (Stacks, Theorem 97.17.2 (06FI); Theorem 94.17.3 (04TK) is the smooth case), and
`[X/G]` is Deligne–Mumford iff its diagonal is unramified, that is iff the stabilizer group spaces
of the action are unramified (Morphisms of Stacks, Definition 101.4.1 (04YW) and Theorem 101.21.6
(06N3)). Prove `lineBundleSectionStack`: `[𝔸¹/𝔾_m]` classifies pairs `(L, s)` of a
line bundle with a section (Cadman 2005, §2.2, p. 6). Define `rootStack n (L, s)` for a line bundle
with a section and `n ≥ 1`, the fibre product `X ×_{[𝔸¹/𝔾_m]} [𝔸¹/𝔾_m]` along the `n`-th power
map, with `.baseChange`, `.one` (`n = 1` is `X`), `.isIso_away` (an isomorphism over `s ≠ 0`),
`.affineChart` (`Spec A[t]/(t^n − s)` modulo `μ_n` over `Spec A` with `L` trivial), `.isDeligneMumford_of_invertible`
(`n` invertible on the base), `.transition` (Cadman 2005, Definitions 2.1, 2.3, 2.5, Theorem 2.2, Proposition
2.4, §§2.1–2.2, pp. 3–6). *Needs:* §1.13, §1.14, §1.15, §1.19, §1.20.

**Checks.**
- For the trivial group, `[X/1] = X`.
- `BG(T)` is the groupoid of `G_T`-torsors, and `B(ℤ/2)(ℝ)` has two isomorphism classes, the
  trivial torsor and `Spec ℂ`; the quotient sheaf of the point by `ℤ/2` is the point, with one
  section over `ℝ`, so the stack and the sheaf quotient differ.
- The map `X → [X/G]` is a `G`-torsor.
- Over `(Sch/ℝ)_fppf`, take the Galois groupoid `X = Spec ℂ`,
  `R = X ×_{Spec ℝ} X ≅ Spec ℂ ⊔ Spec ℂ`. The prestack before stackification has no object over
  `Spec ℝ`, as `X(ℝ) = ∅`. The quotient stack `[X/R]` has one: `R → X × X` is a
  monomorphism, so its isomorphism sheaves have at most one section (Stacks, Lemma 78.22.1 (044V)),
  and its sheaf of isomorphism classes is `X/R = Spec ℝ` (Lemma 39.20.3 (03C5), for the fppf covering
  `Spec ℂ → Spec ℝ`), so `[X/R] ≃ Spec ℝ`. A quotient defined without the stackification step fails
  this Check.
- The first root stack is `X`.
- Over a DVR with `s = π`, the nth root stack has chart `[Spec R[t]/(t^n − π) / μ_n]`; its fibre
  over `s = 0` is `[Spec k[t]/(t^n) / μ_n]` with the scaling action, not a product with `Bμ_n`.
- When `n = p` in characteristic `p`, a zero of `s` has non-étale stabilizer `μ_p`, so the stack is
  not DM there.
- For nowhere-vanishing `s` the root stack is `X`.
- On `X = 𝔸¹_k = Spec k[t]` with `L = O` and `s = t`, the square root stack is
  `[Spec k[t, u]/(u² − t) / μ_2] ≅ [𝔸¹_u / μ_2]`, with `μ_2` scaling `u`. The stabilizer at the
  origin is `μ_2`, and over `t ≠ 0` the map to `𝔸¹_t` is an isomorphism, since `u ↦ u² = t` is a
  `μ_2`-torsor over `𝔾_m` in every characteristic. Neither the double cover `𝔸¹_u → 𝔸¹_t`, of
  degree two over `t ≠ 0`, nor `𝔸¹_t` itself, with trivial stabilizer at the origin, is this stack.

### 1.22 Quasi-coherent modules on stacks

Define `Stacks.QCoh X` for a stack in groupoids: quasi-coherent modules on the ringed site
`(X_fppf, O_X)`, equivalently compatible families `(F_x ∈ QCoh(T))_{x ∈ X(T)}` with pullback
isomorphisms satisfying the cocycle condition (Stacks, Definition 96.11.1 (06WG)). API:
*QCoh.pullback*, *QCoh.presentationEquiv* (for `X = [U/R]`, quasi-coherent modules on `U` with
descent data; Proposition 96.14.3 (06WT)), *QCoh.ofSpaceEquiv* (agreement with §1.11 for spaces).
Prove that `Stacks.QCoh X` is abelian for an algebraic stack `X`, with kernels and cokernels
computed on `U` under *QCoh.presentationEquiv* for a presentation `[U/R] ≃ X` with `s, t` flat,
such as §1.20's smooth groupoid presentation (Stacks, Lemma 96.15.1 (1)–(2) (06WV); Groupoids in
Spaces, Lemma 78.12.6 (06VZ)). For a quasi-compact quasi-separated morphism `f : X → Y` of
algebraic stacks, construct *QCoh.pushforward* as the quasi-coherent right adjoint to
*QCoh.pullback* `f`, with
*QCoh.pullbackPushforwardAdjunction* and its natural Hom equivalence. Under *QCoh.ofSpaceEquiv*
it agrees with the quasi-coherent pushforward for algebraic spaces of §1.11.
Prove the flat-test comparison: for every flat test morphism `y : T → Y`, evaluation of
this right adjoint at `y` agrees naturally with the ordinary big-fppf-site direct image.
The right adjoint is obtained by applying the quasi-coherent replacement to that direct image;
ordinary big-site direct image need not preserve quasi-coherence (Stacks, Proposition 103.11.1
(077A), Lemma 103.11.2 (0GQQ), Section 103.11 (070A)). *Needs:* §1.1, §1.11, §1.18,
§1.20, §1.21; Mathlib `CoGrothendieck`.

**Checks.**
- On a scheme the stack construction recovers its quasi-coherent modules. For an
  affine group scheme `G` over a field, `QCoh(BG)` is the category of comodules of
  `O(G)`. For a finite group acting on `Spec A` and `π : [Spec A/G] → Spec A^G`,
  `π_* O = Ã^G`; for `G = ℤ/p` over `𝔽_p`, pushforward to the point is not exact.

- For an affine scheme map, the Hom equivalence becomes
  extension of scalars adjoint to restriction of scalars.
- For `j : 𝔸²_k ∖ {0} → 𝔸²_k`, the space equivalence carries
  the quasi-coherent pushforward of `O` along `j` to `O_{𝔸²_k}`; flat test objects give the same sections as raw direct image.
- The raw big-fppf `j_* O` for this `j` has global
  sections `k[x,y]`, but evaluates to zero on `Spec k → 𝔸²_k` at the origin. A quasi-coherent
  sheaf with those global sections would evaluate to `k`, so raw direct image is not quasi-coherent.

### 1.22a Cohomologically affine morphisms and linearly reductive group schemes

For a morphism `f : X → Y` of algebraic stacks, `QuasiCompactStack f` and quasi-separatedness of
`f` (its diagonal quasi-compact and quasi-separated), both from §1.20, are the hypotheses under
which §1.22 constructs *QCoh.pushforward*. Define *Stacks.IsCohomologicallyAffine* `f`: `f` is
quasi-compact and quasi-separated, and *QCoh.pushforward* `f : Stacks.QCoh X ⥤ Stacks.QCoh Y`
preserves epimorphisms. As a right adjoint it is left exact, so the condition is exactness (Alper 2013,
Definition 3.1, p. 2357, where quasi-separatedness is a standing convention; Alper–Hall–Rydh 2020,
§1.5, p. 5, state it in the definition). Epimorphisms are those of the abelian category
`Stacks.QCoh Y` (§1.22; Stacks, Lemma 96.15.1 (06WV)). The inclusion of quasi-coherent modules
into all `O_Y`-modules of the big site is not exact, so exactness of the raw direct image on all
modules is a different condition. An algebraic stack `X` is cohomologically affine when
`X → Spec ℤ` is; prove
*IsCohomologicallyAffine.iff_globalSections*: this holds iff `X` is quasi-compact and
quasi-separated and `Γ(X, −) : Stacks.QCoh X → Ab` is exact (Alper 2013, Definition 3.7 and
Remark 3.8, p. 2358).

API:

- *QCoh.flatBaseChange*: for a 2-cartesian square with `f' : X' = X ×_Y Y' → Y'`,
  `g' : X' → X`, `f` quasi-compact and quasi-separated and `g : Y' → Y` flat, the base change map
  `g^* f_* F → f'_* g'^* F` is an isomorphism, natural in `F`. At a flat test object `y : T → Y'`
  the composite `g ∘ y` is a flat test object of `Y`, and §1.22's flat-test comparison (Stacks,
  Lemma 103.11.2 (0GQQ)) identifies both sides with the sections of `F` over `X ×_Y T`; a map of
  quasi-coherent modules that is bijective on flat test objects is an isomorphism, as one sees on
  a smooth atlas.
- *IsCohomologicallyAffine.of_affine* and *.comp*: affine morphisms, those representable by
  algebraic spaces whose base change to every scheme is a scheme affine over it in the sense of
  Mathlib's `IsAffineHom` (Stacks, Definitions 67.20.2 (03WF) and 101.9.1 (0CHQ)),
  are cohomologically affine, and the property is stable under composition since
  `(g ∘ f)_* = g_* ∘ f_*` (Alper 2013, Proposition 3.10(i)–(ii), p. 2358). For *of_affine*,
  *.descend* along a smooth surjection from a disjoint union of affine schemes reduces to an affine
  morphism of schemes over an affine base, where pushforward is restriction of scalars.
- *IsCohomologicallyAffine.descend*: with `f` quasi-compact and quasi-separated and `g` flat and
  surjective, if `f'` is cohomologically affine then so is `f` (Alper 2013, Proposition 3.10(v),
  p. 2358). Route: *QCoh.flatBaseChange*, exactness of `g'^*` (Stacks, Lemma 103.4.1 (076X)), and
  `g^*` reflects epimorphisms, which on a smooth atlas is faithfully flat descent of modules (§1.1).
- *IsCohomologicallyAffine.baseChange_quasiAffine*: base change along a quasi-affine `g`
  (representable, with quasi-affine base changes to schemes: every affine open has a preimage
  satisfying Mathlib's `IsQuasiAffine`; Stacks, Definitions 29.13.1 (01SK) and 67.21.2 (03WL))
  preserves cohomological affineness. *.baseChange_of_quasiAffineDiagonal*: if `Y` has
  quasi-affine diagonal, base change along every morphism `Y' → Y` of algebraic stacks preserves it.
  *.baseChange_scheme*: for `Y` over a quasi-separated scheme `S` and any morphism of schemes
  `S' → S`, `X ×_S S' → Y ×_S S'` is cohomologically affine when `f` is (Alper 2013, Proposition
  3.10(iv), (vi), (vii), p. 2358, proofs pp. 2359–2361; all schemes there are quasi-separated, §2,
  p. 2353). Route: for a quasi-compact open immersion `g` the
  counit `g^* g_* → id` is an isomorphism; for affine `g` and `g'` the pushforwards are exact and
  faithful, so they detect exactness; a quasi-affine morphism is a quasi-compact open immersion
  followed by an affine morphism. Zariski-locally on `Y`, a smooth atlas `Spec A → Y` is
  quasi-affine when the diagonal of `Y` is, which reduces arbitrary base change to the quasi-affine
  case and *.descend*. Over the quasi-separated `S`, the inclusion of an affine open `S_i ⊆ S` is
  a quasi-compact open immersion and an affine open `S'_{ij}` of the preimage of `S_i` in `S'` is
  affine over `S_i`, so `f` stays cohomologically affine over each `S'_{ij}`, and *.descend* along
  the open covering `⨿ S'_{ij} → S'` concludes.
- *IsCohomologicallyAffine.iff_isAffine* (Serre's criterion): a quasi-compact quasi-separated
  morphism `f : X → Y` of algebraic spaces with `Y` quasi-separated, viewed as stacks by
  `StackInGroupoids.ofSheaf` (§1.18), is cohomologically affine iff it is affine (Alper 2013,
  Proposition 3.3 and Remark 3.4, p. 2357, where algebraic spaces have quasi-compact diagonal, §2,
  p. 2353; Rydh 2015, Theorem (8.7), p. 29, and the remark after it, p. 30). For a morphism of
  schemes it is §2.6's `serre_affineness_criterion` in the relative form of Stacks, Lemma 30.3.4
  (0F83). Route: affine implies cohomologically affine by *of_affine*. Conversely, cover `Y` by
  affine schemes `V_i` étale over it; each `V_i → Y` is quasi-compact as `Y` is quasi-separated,
  and separated and locally quasi-finite, hence quasi-affine (Stacks, Lemma 67.52.2 (0ABS)), so
  *.baseChange_quasiAffine* makes `X ×_Y V_i → V_i` cohomologically affine. Affineness is local on
  the target for étale coverings (Stacks, Lemma 74.11.16 (041Z)), so take `Y` affine; then
  `Γ(X, −)` is exact on quasi-coherent modules, every extension of `O_X` by a quasi-coherent `F`
  splits (lift `1` along the surjection of global sections), so `H¹(X, F) = 0`, and `X` is affine by
  Stacks, Proposition 69.16.7 (07V6).

For a scheme `S` and a group scheme `G` over `S` (Convention 3) that is flat and of finite
presentation, `BG = actionQuotient G S` (§1.21) is an algebraic stack and `BG → S` is quasi-compact
and quasi-separated: `S → BG` is surjective, and after base change to a scheme the diagonal of
`BG → S` is the algebraic space of isomorphisms between two `G`-torsors, which is fppf-locally
isomorphic to `G`. Define *Groups.IsLinearlyReductive* `G`: `BG → S` is cohomologically affine
(Alper 2013, Definition 12.1, p. 2392). Prove:

- *Groups.isLinearlyReductive_iff*: for a field `k` and an affine group scheme `G` of finite type
  over `k`, *Groups.IsLinearlyReductive* `G` iff Tau Ceti's
  `TauCeti.linearlyReductiveAffineGroupSchemeProperty k G` (every finite-dimensional comodule of the
  coordinate Hopf algebra is completely reducible). §1.22's *QCoh.presentationEquiv* for
  `BG = [Spec k/G]` identifies `Stacks.QCoh (BG)` with `O(G)`-comodules, since descent data on a
  `k`-vector space `V` along `s = t : G → Spec k` are the `O(G)`-comodule structures on `V`. Under
  it, pullback along `BG → Spec k` is the trivial-comodule functor, so its right adjoint
  *QCoh.pushforward* is the invariants functor `V ↦ V^G`, and epimorphisms are surjections.
  Tau Ceti's
  `TauCeti.Coalgebra.isLinearlyReductive_iff_forall_fixedMap_surjective_of_surjective` (surjections
  of finite-dimensional comodules) and `TauCeti.Comodule.Hom.fixedMap_surjective_of_isLinearlyReductive`
  (surjections of arbitrary comodules) give the two implications (Alper 2013, Proposition 12.6 and
  Remark 12.7, pp. 2393–2394).
- *Groups.IsLinearlyReductive.baseChange* along every morphism of schemes `S' → S` with `S`
  quasi-separated, and *Groups.IsLinearlyReductive.descend* along flat surjective `S' → S`:
  `B(G_{S'}) = BG ×_S S'`, so these are *.baseChange_scheme* and *.descend* (Alper 2013,
  Proposition 12.8, p. 2394).

The classification of linearly reductive groups over a
field (identity component reductive in characteristic zero; Nagata's theorem for smooth connected
groups in characteristic `p`) is owned by ReductiveGroups and is not an input here. The comparison
of cohomological affineness with the vanishing of higher direct images, valid when `Y` has
quasi-affine diagonal and `f` has affine diagonal (Alper–Hall–Rydh 2020, §1.5, p. 5), needs the
higher direct images of quasi-coherent modules on algebraic stacks (Stacks, Proposition 103.11.1
(077A)), which this roadmap does not construct; it is not a target here.
*Needs:* §1.1, §1.9, §1.10, §1.11, §1.18–§1.22, §2.6; Mathlib `IsAffineHom`, `IsQuasiAffine`,
`Flat`, `LocallyOfFinitePresentation`, `Sheaf.H`; Tau Ceti `linearlyReductiveAffineGroupSchemeProperty`,
`Coalgebra.isLinearlyReductive_iff_forall_fixedMap_surjective_of_surjective`,
`Comodule.Hom.fixedMap_surjective_of_isLinearlyReductive`.

**Checks.**
- The identity of an algebraic stack and every morphism of affine schemes are cohomologically
  affine. `j : 𝔸²_k ∖ {0} → 𝔸²_k` is quasi-compact and quasi-separated with affine fibres, but is
  not cohomologically affine: by *iff_isAffine* it would be affine, and `𝔸²_k ∖ {0}` is not affine
  (§2.6's Check `H¹(𝔸² ∖ {0}, O) ≠ 0`). A fibrewise test would accept it (Alper 2013, Remark 3.12,
  p. 2361).
- For an elliptic curve `E` over a field `k`, `p : Spec k → BE` is cohomologically affine: `p` is
  flat and surjective, its base change along itself is the structure map `E → Spec k`, and
  *QCoh.flatBaseChange* gives `p^* p_* V ≅ Γ(E, O_E) ⊗_k V = V`, exact in `V`, so `p_*` is exact
  because `p^*` reflects epimorphisms. That base change `E → Spec k` is proper of dimension one,
  hence not affine and not cohomologically affine. So the property does not survive base change
  along `p`; the diagonal of `BE`, whose base change along `(p, p)` is `E → Spec k`, is not
  quasi-affine (Alper 2013, Remark 3.11, p. 2361).
- `𝔾_m`, `μ_n` and every diagonalizable group of finite type over a field are linearly reductive
  (Tau Ceti `TauCeti.DiagonalizableGroup.linearlyReductiveAffineGroupSchemeProperty_groupScheme`),
  so `B𝔾_m → Spec k` and `Bμ_p → Spec 𝔽_p` are cohomologically affine. `B𝔾_a → Spec k` is not, in
  every characteristic (Tau Ceti `TauCeti.AdditiveGroup.not_isLinearlyReductive`): on `V = k²` with
  coaction `e₁ ↦ e₁ ⊗ 1`, `e₂ ↦ e₂ ⊗ 1 + e₁ ⊗ t`, the invariants are `ke₁`, and the surjection onto
  the trivial representation `V/ke₁` sends them to zero.
- Over `𝔽_p`, `B(ℤ/p) → Spec 𝔽_p` is proper and quasi-finite but not cohomologically affine: the
  augmentation `𝔽_p[ℤ/p] → 𝔽_p` is a surjection of representations whose invariants, the multiples
  of `N = Σ_g g`, map to `p = 0`. A representable proper quasi-finite morphism is finite, hence
  affine; a definition through finiteness would wrongly accept this `BG → S` (Alper 2013,
  Remark 3.12, p. 2361). `GL_2` over `𝔽_p` is reductive and not linearly reductive, as its finite
  subgroup `GL_2(𝔽_p)` has order divisible by `p` (Tau Ceti
  `TauCeti.HopfAlgebra.natCast_card_ne_zero_of_isLinearlyReductive`); over `ℚ` it is linearly
  reductive (`TauCeti.GeneralLinear.linearlyReductiveCommHopfAlgProperty_coordinateHopfAlgebra`).
- For `G` linearly reductive over `S` acting on `X` affine over `S`, `[X/G] → S` is cohomologically
  affine: `[X/G] → BG` is affine, its base change along the fppf covering `S → BG` being `X → S`, and
  *.comp* applies. Conversely, for `S` quasi-separated and affine `G` acting on an algebraic space
  `X` with `[X/G] → S` cohomologically affine, `X → S` is affine by *iff_isAffine* applied to
  `X → [X/G] → S` (Alper 2013, Example 12.9, pp. 2394–2395). For `𝔾_m` scaling `𝔸^n_k`, `[𝔸^n_k/𝔾_m] → Spec k` is
  cohomologically affine, while its open substack `[(𝔸^n_k ∖ {0})/𝔾_m] = ℙ^{n−1}_k` is proper of
  positive dimension over `k` for `n ≥ 2`, so not cohomologically affine over `Spec k`.

Cohomologically affine morphisms, flat base change of the quasi-coherent pushforward and linear
reductivity over a base are specified in this README only.

### 1.23 Moduli functors, fine and coarse moduli spaces, Keel–Mori, tame stacks

Define `moduliFunctor X : SchemePresheaf`, `T ↦ π₀ X(T)`, with `.map`, `toModuliSheaf` (its fppf
sheafification), `isSetoid_iff_moduliFunctor`, `moduliFunctor_classifying` (Stacks, Lemma 8.6.3
(0432); Section 4.39 (04S9)). Define `FineModuliSpace X`: an algebraic space `M` with an equivalence
`h_M ≃ X`, with `.universal` (the object over `M` corresponding to `𝟙_M`), `.unique`,
`.inertia_trivial`, `.toCoarse` (Stacks, Proposition 94.13.3 (04SZ)). Define
`IsCategoricalModuliSpace π` for `π : X → M` to an algebraic space: every `X → W` to an algebraic
space factors uniquely through `π`; `IsCoarseModuliSpace π`: categorical and a bijection on
`k`-points for every algebraically closed field `k`, with `.unique`, `.ofFine`,
`IsCategoricalModuliSpace.quotient_iff` (for `[U/R]`, categorical quotients of §1.17),
`IsUniform` (formation commutes with flat base change) (Stacks, Definition 106.12.1, Lemmas
106.12.2–106.12.4 (0DUF)). Prove `keel_mori`: an algebraic stack locally of finite presentation over
`S` with finite inertia has a coarse moduli space `π : X → M`, `π` is proper and quasi-finite, `M`
is locally of finite type (hence locally of finite presentation) over `S` when `S` is locally
Noetherian, and formation of `M` commutes with flat base change
(Rydh, manuscript dated 2012-05-04, Theorem (6.12), p. 28).
Use its representable étale fixed-point-reflecting cover with finite flat presentation,
construct the coarse quotient there by Theorem (4.4), p. 20, and descend by Theorem (6.10), p. 27.
The latter supplies compatibility with flat base change. The local-finite-type conclusion
uses the locally Noetherian hypothesis on `S`; no quasi-compact separated diagonal is
imposed on `X`. Conrad 2005, Theorem 1.1, pp. 1–2, is the specialization under his
standing quasi-compact separated diagonal convention. Prove `finite_quotient_coarse`: for a finite group `G` acting on an affine scheme `Spec A`,
`Spec A^G` is the coarse space of `[Spec A/G]`. The groupoid `G × Spec A ⇉ Spec A` is finite
locally free with affine terms, so `[Spec A/G]` has a surjective, flat, finite, finitely presented
cover by an affine scheme, and the spectrum of the ring of invariant functions is its uniform
categorical moduli space, the quotient map being a universal homeomorphism (Stacks, Lemmas 106.13.2,
106.13.4 (0DUP) and 106.13.6 (0DUR), with Lemmas 106.12.2 (0DUH) and 106.12.3 (0DUI) for the passage
between quotients of `Spec A` and moduli spaces of `[Spec A/G]`; Rydh, Theorem (4.1), pp. 19–20, for
the geometric quotient, which gives the bijection on geometric points). Define
`IsTame X` for an algebraic stack `X` locally of finite presentation over `S` with finite inertia
and coarse space `ρ : X → M` (the `π` of `keel_mori`): `ρ_* : QCoh(X) → QCoh(M)` is exact
(Abramovich–Olsson–Vistoli 2008, Definition 3.1 and the remark after it), with `.classifying_iff` (`BG` is tame iff `G` is linearly reductive, Tau Ceti's
`linearlyReductiveAffineGroupSchemeProperty`), `.baseChange`, `.geometric_fibres` (tame iff every
geometric stabilizer is linearly reductive). Prove `tame_local_structure`: a tame stack is
étale-locally on its coarse space a quotient `[Spec A/G]` with `G` linearly reductive, and tameness
is stable under base change (Abramovich–Olsson–Vistoli 2008, Theorem 3.2, Corollaries 3.3–3.5,
Proposition 3.6). Prove *IsTame.iff_isCohomologicallyAffine*: the coarse space `ρ` is proper, so
quasi-compact and quasi-separated, and `IsTame X` says exactly that `ρ` is cohomologically affine
in the sense of §1.22a; `.classifying_iff` is the finite case of §1.22a's
*Groups.isLinearlyReductive_iff* read through it. *Needs:* §1.17, §1.19, §1.20, §1.22, §1.22a; Tau
Ceti `linearlyReductiveAffineGroupSchemeProperty`, `TauCeti.AffineInvariantQuotient.quotient`.

**Checks.**
- For a space the moduli functor is its functor of points; `π₀ BG(T) = H¹(T,G)`.
  The moduli functor of `B(ℤ/2)` over `Spec ℝ` is not a sheaf: its two classes become
  the same over `ℂ`. The empty stack has the empty moduli functor.
- A space represents its own moduli functor. For nontrivial finite `G` over an
  algebraically closed field, `BG` has no fine moduli space; for a free finite-group
  action on a quasi-projective scheme, `X/G` is a fine moduli space of `[X/G]`.
- A space is its own coarse space, and for finite constant `G` over an algebraically
  closed field the coarse space of `BG` is `Spec k`. Finite quotients give coarse
  spaces, but arbitrary base change can fail: for conjugation on `ℤ[i]`, the invariants
  are `ℤ`, whereas modulo `2` the action is trivial and the invariants are
  `𝔽₂[ε]/(ε²)`, not `𝔽₂`. The categorical space `Spec k` of `[𝔸¹/𝔾_m]` is not coarse
  because the zero and nonzero geometric orbits are distinct.
- Spaces are tame, and `BG` is tame when the finite group order is invertible.
  Over `𝔽_p`, `B(ℤ/p)` is not tame whereas `Bμ_p` is tame: both have coarse space
  `ρ : BG → Spec 𝔽_p`, quasi-coherent sheaves on `BG` are representations of `G`, and `ρ_*` is the
  functor of invariants. For `ℤ/p` it is not exact, since `H¹(ℤ/p, 𝔽_p) = Hom(ℤ/p, 𝔽_p) = 𝔽_p ≠ 0`;
  for `μ_p` a representation is a `ℤ/p`-graded vector space and `ρ_*` is its degree-zero part, which
  is exact.
- The source and the target of `ρ_*` are different categories. Reading the definition with the
  identity of `X` in place of `ρ` would make every stack tame, `B(ℤ/p)` over `𝔽_p` included.

### 1.24 Semilinear automorphisms, Galois descent, conjugators and crossed modules

Let `k'/k` be Galois with `Γ = Gal(k'/k)` (Krull topology) and `H` a linear algebraic group over `k'`
(an affine `k'`-group scheme of finite type, a finitely generated commutative Hopf `k'`-algebra
`O(H)`). Define `SemilinearAut H σ` for `σ ∈ Γ`: a ring automorphism of `O(H)` that is
`σ`-semilinear over `k'` and respects the Hopf structure (Kisin 2017, §3.1.1, condition (1),
pp. 34–35), with `.toPointsAut` (the induced `σ`-semilinear bijection of `H(k')`), `.comp`,
`.standard` (for `H = H_0 ⊗_k k'` the standard `σ`-action), `.linear_iff` (`σ = 1`). Prove
`galois_descent_affine`: for an algebraic Galois extension `k'/k`, fpqc descent
data on affine `k'`-schemes are equivalent to **continuous semilinear actions** on
their coordinate algebras. Define `ContinuousSemilinearAction k k' A` by a group
homomorphism `ρ : Gal(k'/k) → RingAut A`, the scalar identity
`ρ(σ)(c·a) = σ(c)·ρ(σ)(a)`, and openness of `{σ | ρ(σ)(a) = a}` for each `a : A`.
Thus the coordinate algebra has the discrete topology. Prove
*ContinuousSemilinearAction.continuous_iff* (this condition is joint continuity for
that topology), `.standard` (scalar extension gives such an action), `.finite`
(every semilinear action for a finite Galois extension satisfies it), and
`galois_descent_affine`: the invariant `k`-algebra `A₀` has an equivariant
isomorphism `k' ⊗_k A₀ ≅ A`, functorial in equivariant algebra maps. Prove
`galois_descent_hopf` with the same continuity condition and Hopf-compatible actions;
Hopf operations descend with the algebra ([Milne, Algebraic Groups, A.64, pp. 580–581](https://www.jmilne.org/math/Books/iAG2017.pdf)).
Finite Galois descent agrees with Stacks §35.6 (0CDQ). The open subgroup may depend
on the algebra element: no single finite quotient is required to carry the whole
semilinear action, including its scalar action. Define `CrossedModule Ht H`: a
homomorphism `∂ : H̃ → H` and an action of `H` on `H̃` by automorphisms with `∂(h·x) = h ∂(x) h⁻¹`
and `∂(x)·y = x y x⁻¹` (Kisin 2017, §3.2.1, pp. 39–40), with `.quotientCategory` (objects `H`,
morphisms `H̃`), `.isGroupoid`, `.isoClasses` (`coker ∂`), `.aut` (`ker ∂`, central), `.kernel_central`.
*Needs:* Mathlib `CommHopfAlgCat`, `krullTopology`, `MonoidHom.ker`, `IsGroupoid`; Tau Ceti
`ScalarAut.instMulSemiringAction`.

**Checks.**
- For `ℂ/ℝ` and `H = 𝔾_m`, conjugation of coefficients on `ℂ[t^{±1}]` is semilinear;
  the identity is not conjugate-semilinear, since it fixes `i` instead of sending it to
  `−i`. For `k' = k`, semilinear automorphisms are ordinary automorphisms. On points
  the standard action sends `z ∈ ℂˣ` to `overline(z)`.
- The action
  `σ(c ⊗ b) = σ(c) ⊗ b` on `k' ⊗_k B` has open stabilizers, since each tensor is
  a finite sum and its algebraic coefficients lie in a finite extension.
- A character
  `χ : Gal(ℚ̄/ℚ) → {±1}` with non-open kernel acts abstractly on `ℚ̄[t,t⁻¹]` by
  the field action and `t ↦ t^{χ(σ)}`. Its stabilizer of `t` is `ker χ`, so it
  cannot define `ContinuousSemilinearAction` or descend equivariantly. Such a
  character comes from a nonzero linear functional on `(∏ ℤ/2)/(⊕ ℤ/2)` and the
  infinite multiquadratic quotient; the kernel contains a dense proper subgroup.
- For a finite Galois extension the Krull
  topology is discrete, so every semilinear coordinate-algebra action qualifies.
- For `∂ = id` with conjugation the quotient is the indiscrete groupoid on `H`;
  for `H̃ = 1` it is discrete. For `SL_2(ℂ) → PGL_2(ℂ)` there is one isomorphism
  class and automorphism group `μ_2`. The identity `S_3 → S_3` with the trivial
  action fails the Peiffer identity.

*Lean:* `GaloisGerbs.ContinuousSemilinearAction`, `GaloisGerbs.galois_descent_affine` (stated as
the existence of a `k`-algebra `B` with an equivariant isomorphism `k' ⊗_k B ≅ A`). Semilinear automorphisms, the
identification of `B` with the invariants, functoriality, the Hopf version and crossed modules are
specified in this README only.

### 1.25 Galois gerbs

This subsection continues the strand `GaloisGerbs`, whose part in `Suggested.lean` is the descent
statement of §1.24; the definitions and theorems below are specified in this README only. For a
discrete group `N` and topological groups `E`, `Γ`, define `TopologicalExtension N E Γ`: a Mathlib
`GroupExtension N E Γ` whose kernel inclusion is a topological embedding and whose quotient map is a
continuous quotient map, with `kernel_iff`, `inl_project`, `continuous_projection`. Define
`LocalSplitChart T`: an open subgroup `U ⊆ Γ`, a continuous homomorphism `s : U → E` with `q ∘ s`
the inclusion, and a homeomorphism `N × U ≅ q⁻¹(U)`, `(n, u) ↦ i(n) s(u)`, with `section_one`,
`section_mul`, `chart_value`. Define `GaloisGerb`: for `k` of characteristic zero, `k'/k` Galois
inside an algebraic closure and `Γ = Gal(k'/k)`, a linear algebraic group `H/k'` and a topological
extension `1 → H(k') → E → Γ → 1` with discrete kernel, together with the algebraicity condition:
conjugation by an element of `E` over `σ ∈ Γ` is induced by a `σ`-semilinear algebraic automorphism
of `H` (§1.24). These chosen automorphisms form an action of `E`, restricting to algebraic inner
conjugation on kernel elements, witnessed on a splitting chart whose induced semilinear action on
`O(H)` has open stabilizers of individual algebra elements. Descent on every such
chart uses `ContinuousSemilinearAction`, with Hopf compatibility; a bare topological extension is not a gerb (Kisin
2017, §3.1.1–3.1.2, pp. 34–36), with `.kernel`, `.local_chart` (every gerb has a local splitting
chart), `.conjugation` (the semilinear automorphism of `H` induced by an element of `E` over `σ`,
through §1.24), `neutral H` for `H = H₀ ⊗_k k'` (the neutral gerb `H(k') ⋊ Γ`
with its continuous standard coordinate action), `.base_extension` (preserving open
coordinate stabilizers). Define
`GaloisGerbMorphism E E'`: a continuous homomorphism over `𝟙_Γ` together with an algebraic
`k'`-group homomorphism `H → H'` whose map on points agrees with the extension map on the kernel
and which intertwines the algebraic semilinear conjugation actions of `e` and `f(e)` for every
`e ∈ E`. This scheme-level compatibility defines the maps on extended kernels over arbitrary
algebras, with `identity`, `comp`, `kernel_points`; `GerbConjugacy f_1 f_2`: there is `h ∈ H'(k')` with
`Int(i'(h)) ∘ f_1 = f_2` as gerb morphisms, including equality of their algebraic kernel maps,
with `refl`, `symm`, `trans` (conjugators are retained as data, never
quotiented before an application asks).

For a commutative `k`-algebra `R`, set `A_R = k' ⊗_k R`. Construct the extension `E_R` by
pushing out its kernel along `H(k') → H(A_R)`: in `(H(A_R) ⋊ E)/N`, `E` acts by its algebraic
semilinear conjugation with `σ` acting on `k'` and trivially on `R`, and `N` is the normal
subgroup generated by `(i_R(a)⁻¹, i(a))` for `a ∈ H(k')`. Prove that this is an extension of `Γ`
by `H(A_R)`, functorial in `R`, with the induced maps `(f_i)_R : E_R → E'_R` and agreement at
`R = k`. This pushout and its morphisms are targets of this subsection (Kisin 2017, §3.1.1, p. 35).
Define `conjugatorScheme f_1 f_2` to be the affine **`k`-scheme** `Isom(f_1,f_2)` representing
`R ↦ {h ∈ H'(A_R) | Int(h) ∘ (f_1)_R = (f_2)_R}`. Each extended morphism includes its
scalar-extended algebraic kernel map; equality in this formula includes that component, not only
equality of the abstract point-group maps. Prove that its `k`-points are exactly the witnesses in `GerbConjugacy f_1 f_2`.

This subsection owns `conjugator_representability` and its descent/comparison bridges; §1.24
supplies generic continuous semilinear descent. First construct the closed affine `k'`-transporter
`T = {h ∈ H' | Int(h) ∘ f_1^alg = f_2^alg}`, with equality of algebraic group morphisms, on every
`k'`-algebra. For a lift `e ∈ E` of `σ`, define the descent action on `T` by
`h ↦ f_2(e) h f_1(e)⁻¹`, interpreting multiplication in the extended target gerb. Prove algebraic
`σ`-semilinearity, independence of the lift (using the transporter equation), the action laws,
and open stabilizers of coordinate-algebra elements (using a common open splitting chart and
continuity of the morphisms). Apply §1.24 to descend `T`; prove the functor-of-points formula above
and the base-change isomorphism `Isom(f_1,f_2) ×_k k' ≅ T`, natural in the maps and scalar
extensions (Kisin 2017, §3.1.1 and the descent construction in Lemma 3.1.2(1), pp. 35–36).
For `f_1 = f_2 = f`, descend multiplication and inversion: `I_f` is an affine `k`-group and
`I_f ×_k k' ≅ Cent_{H'}(f^alg(H))`. For distinct maps the transporter may be empty; when it is
fppf-locally nonempty, prove that it is an `(I_{f_2}, I_{f_1})`-bitorsor, with left and right
multiplication, rather than assigning it a group structure. Define `ProGerb`: a compatible
projective system of gerbs with continuous extension transitions and algebraic kernel transitions,
with `.stage`, `.transition`, `.stagewise_conjugate`, and pro-morphisms; all chartwise Hopf descent
retains the open-stabilizer condition. Prove `splitting_field_extension`: for
`k'' ⊇ k'` Galois over `k`, a `k'/k`-gerb induces a `k''/k`-gerb by pulling back along `Gal(k''/k) →
Gal(k'/k)` and extending the kernel, compatibly with morphisms and conjugacy (Kisin 2017, §3.1.1,
p. 35, for the passage from `k'/k`-gerbs to Galois gerbs).
*Needs:* §1.24; Mathlib `GroupExtension`, `Topology.IsEmbedding`, `IsQuotientMap`, `Homeomorph`,
`krullTopology`.

**Checks.**
- In `N ⋊ Γ`, the kernel consists exactly of `(n,1)`. The identity extension of `Γ`
  has trivial kernel. A strictly coarser topology on the embedded kernel fails the
  topological-embedding condition.
- For the neutral extension, `U = Γ` and `s(γ) = (1,γ)` give a splitting chart, with
  unit coordinate `(1,1)`. For `C_4 → C_2`, the trivial subgroup has a splitting
  chart but there is no group-homomorphic section on `C_2`: either lift of its
  generator has order four.
- The neutral gerb of `H/k` is `H(k') ⋊ Gal(k'/k)` with the standard semilinear
  action. The `C_4` extension of `Gal(ℂ/ℝ) = C_2` by `μ_2(ℂ)` is not neutral.
  For `k' = k` algebraically closed, the quotient is trivial and a gerb is `H(k)`.
- Over an algebraically closed field, the nth power map on `𝔾_m` kernels and the
  identity map give gerb morphisms. Conjugation on the kernel of the neutral
  `𝔾_m`-gerb over `ℂ/ℝ` is not a morphism over `𝟙_Γ`.
- Conjugation by the identity fixes a morphism, and for trivial kernel conjugacy
  is equality. An element projecting nontrivially to `Γ` is not an allowed conjugator.
- For `E = ℂˣ ⋊ Gal(ℂ/ℝ)` and `f = id`, commuting with the
  conjugation lift requires `h/overline(h) = 1`. Thus `I_f(ℝ) = ℝˣ` and `I_f = 𝔾_{m,ℝ}`;
  `ℝˣ` is Zariski dense in `𝔾_m(ℂ)` and is not its closed complex conjugator subscheme.
- The same example has
  `I_f ×_ℝ ℂ = 𝔾_{m,ℂ} = Cent_{𝔾_{m,ℂ}}(𝔾_{m,ℂ})`, with complex points `ℂˣ`.
- For `k' = k` algebraically closed, the pushout is ordinary
  kernel scalar extension and `Isom(f_1,f_2)` is the algebraic transporter.
- Over algebraically closed characteristic-zero `k`, the identity
  and square maps of `𝔾_m` are not conjugate; their transporter is empty and is not a group.
- A constant pro-system recovers its gerb. The Kottwitz protorus has character group
  `ℚ`, the direct limit of the integral character lattices of its torus stages.
  Stagewise nonempty conjugator sets alone do not give compatible witnesses: the
  inverse-limit argument must use transition maps and additional compactness hypotheses.

### 1.26 Coarse moduli spaces of quotients by finite locally free groupoids and group schemes

Let `S` be a scheme and `(U, R, s, t, c, e, i)` a groupoid scheme over `S` (§1.14) with `U = Spec A`
and `R = Spec C` affine and `s, t : R → U` finite locally free (finite, flat and of finite
presentation). Let `A^R ⊆ A` be the ring of invariant functions, the equaliser of
`s^♯, t^♯ : A ⇉ C`. The morphism `U → Spec A^R` is invariant and descends to
`π : quotientStack (U, R) → Spec A^R` (§1.21, `.desc`; the stack is algebraic by
`quotientStack_algebraic`), and `U → quotientStack (U, R)` is surjective, flat, finite and of
finite presentation, its base changes along itself being `s` and `t` (§1.21,
`R ≃ U ×_{[U/R]} U`). Prove *finiteLocallyFreeGroupoid_coarse*: `π` is a coarse moduli space
(§1.23, `IsCoarseModuliSpace`) and is uniform (§1.23, `IsUniform`). The statement rests on its
source, and no route is given here (Stacks, Lemmas 106.13.2, 106.13.4 (0DUP) and 106.13.6 (0DUR),
with Lemmas 106.12.2 (0DUH) and 106.12.3 (0DUI) for the passage between quotients of `U` and
moduli spaces of `[U/R]`; Rydh 2013, Theorem (4.1), pp. 19–20, for the geometric quotient, which
gives the bijection on geometric points).

Prove *finiteLocallyFree_quotient_coarse*. Let `S = Spec Λ` be affine, `G = Spec H` a finite
locally free group scheme over `S` (`H` a commutative Hopf `Λ`-algebra that is finitely generated
and projective as a `Λ`-module, such as `μ_d` or a finite constant group), and
`a : G ×_S X → X` an action (§1.13, through *GroupSpace.ofGroupScheme*) on an affine `S`-scheme
`X = Spec A`, with comorphism `a^♯ : A → H ⊗_Λ A`; let `A^G = {f ∈ A : a^♯(f) = 1 ⊗ f}`. Then
`π : [X/G] → Spec A^G` (`actionQuotient G X`, §1.21) is a coarse moduli space and is uniform. For
every flat `A^G`-algebra `A′`, the ring of invariants of the action of `G` on
`Spec(A ⊗_{A^G} A′)` through the first factor is `A′`, and `[Spec(A ⊗_{A^G} A′)/G] → Spec A′` is
again a coarse moduli space. Route: the action groupoid (`Groupoid.ofAction`, §1.14) has `U = X`,
`R = G ×_S X = Spec(H ⊗_Λ A)`, `s = pr₂` and `t = a`; `s` is the base change of `G → S` along
`X → S`, hence finite locally free, and so is `t = s ∘ σ`, for the automorphism
`σ(g, x) = (g, g·x)` of `G ×_S X` with inverse `(g, y) ↦ (g, g⁻¹·y)`; the equaliser of
`s^♯ = (f ↦ 1 ⊗ f)` and `t^♯ = a^♯` is `A^G`; and `actionQuotient G X` is `quotientStack` of this
groupoid, both being §1.21's `Stack.quotient` of it. So *finiteLocallyFreeGroupoid_coarse*
applies. For the invariants after base change, `a^♯` and `f ↦ 1 ⊗ f` are homomorphisms of
`A^G`-algebras (`a^♯(b f) = (1 ⊗ b) a^♯(f)` for `b ∈ A^G`), so their equaliser commutes with the
flat `A′ ⊗_{A^G} −` (Mathlib `AlgHom.tensorEqualizerEquiv`), and
`A′ ⊗_{A^G} (H ⊗_Λ A) = H ⊗_Λ (A ⊗_{A^G} A′)` carries `A′ ⊗ a^♯` to the comorphism of the action on
`Spec(A ⊗_{A^G} A′)`; the last clause is the theorem for that action.

The ring-level part is Tau Ceti's: `A^G` is `TauCeti.ComoduleAlgebra.coinvariants` of the right
coaction of the right action `x·g = g⁻¹·x` (the antipode identifies the two equalisers), and
`X → Spec A^G` is `TauCeti.ComoduleAlgebra.AffineQuotient.projection`, universal among invariant
morphisms to affine schemes (`existsUnique_desc`) and, for `H` finite and projective, integral and
surjective (`isIntegralHom_projection`, `surjective_projection`).

*Needs:* §1.13, §1.14, §1.21, §1.23; Mathlib `AlgHom.tensorEqualizerEquiv`, `HopfAlgebra`,
`Module.Finite`, `Module.Projective`; Tau Ceti `TauCeti.ComoduleAlgebra.coinvariants`,
`TauCeti.ComoduleAlgebra.AffineQuotient.projection`,
`TauCeti.ComoduleAlgebra.AffineQuotient.existsUnique_desc`,
`TauCeti.ComoduleAlgebra.AffineQuotient.isIntegralHom_projection`,
`TauCeti.ComoduleAlgebra.AffineQuotient.surjective_projection`.

**Checks.**
- For the trivial group `A^G = A`, and `π` is the identity of `X = [X/1]` (§1.21, Checks). For the
  constant group `Γ_S` of a finite group `Γ` (Tau Ceti's `ConstantGroup.groupScheme`, base-changed
  to `S`), `H ⊗_Λ A = ∏_{γ ∈ Γ} A` and the `γ`-component of `a^♯(f)` is the pullback of `f` along
  `x ↦ γ·x`, so `A^G = A^Γ` and the statement is §1.23's `finite_quotient_coarse`.
- `μ_p = Spec 𝔽_p[ζ]/(ζ^p − 1)` acting on `𝔸¹ = Spec 𝔽_p[x]` by `ζ·x = ζx`:
  `a^♯(Σ c_n xⁿ) = Σ c_n ζⁿ ⊗ xⁿ`, and the `ζ^j ⊗ xⁿ` with `0 ≤ j < p` and `n ≥ 0` are a basis of
  `H ⊗ A`, so `A^G = 𝔽_p[x^p]`. Over an algebraically closed `k ⊇ 𝔽_p`, every `μ_p`-torsor over
  `Spec k` is trivial and `μ_p(k) = 1`, so the objects of `[𝔸¹/μ_p](k)` up to isomorphism are the
  `x ∈ k`, and `π` sends `x` to `x^p`, a bijection onto `k`. The stabiliser of the origin is `μ_p`,
  which is not étale; `finite_quotient_coarse` does not cover this case.
- `G` must be finite: for `𝔾_m = Spec k[u, u⁻¹]` scaling `𝔸¹_k`, `a^♯(x) = u ⊗ x` gives
  `A^G = k`, and `Spec k` is categorical but not coarse (§1.23, Checks).
- Uniformity is for flat base change only: for `ℤ/2` acting on `ℤ[i]` by conjugation, `A^G = ℤ`,
  while after the base change `ℤ → 𝔽₂`, which is not flat, the action is trivial and the
  invariants are `𝔽₂[ε]/(ε²)`, not `𝔽₂` (§1.23, Checks).

*finiteLocallyFreeGroupoid_coarse* and *finiteLocallyFree_quotient_coarse* are specified in this
README only.

### 1.27 Graded quasi-coherent algebras on stacks

Construct *GradedQCohAlg.pseudofunctor*, the `SchPseudofunctor` sending a scheme `T` to Tau Ceti's
`GradedQuasicoherentAlgebra T` and `h : T′ → T` to `h^* = GradedQuasicoherentAlgebra.pullback h`,
with `GradedQuasicoherentAlgebra.pullbackId` and `GradedQuasicoherentAlgebra.pullbackComp` as its
identity and composition isomorphisms. In each degree these are Mathlib's
`Scheme.Modules.pullbackId` and `Scheme.Modules.pullbackComp`, and two morphisms of graded algebras
agree when their components do, so the coherence conditions are those of Mathlib's
`Scheme.Modules.pseudofunctor` (`pseudofunctor_associativity`, `pseudofunctor_left_unitality`,
`pseudofunctor_right_unitality`).

For a `SchPseudofunctor` `X` whose fibres `X(T)` are groupoids, such as a stack in groupoids
(§1.18), define *Stacks.GradedQCohAlg X*, the category of `ℕ`-graded quasi-coherent
`O_X`-algebras, as the category of strong transformations `X → GradedQCohAlg.pseudofunctor` and
their modifications. As for `Stacks.QCoh` in §1.22, an object `R` is a compatible family: a graded
quasi-coherent algebra `R_x` on `T` for each object `x` of `X(T)`, an isomorphism `R_{x′} ≅ R_x`
for each arrow `x′ → x` of `X(T)`, functorial in the arrow, and an isomorphism
`R_{X(h) x} ≅ h^* R_x` for each `h : T′ → T`, natural in `x` and compatible with `pullbackId`,
`pullbackComp` and the identity and composition isomorphisms of `X`; a morphism `R → R′` is a
family of morphisms `R_x → R′_x` of graded algebras commuting with these isomorphisms. Construct:

- *GradedQCohAlg.degree n* `: Stacks.GradedQCohAlg X ⥤ Stacks.QCoh X` for a stack in groupoids
  `X`, sending `R` to the family of its degree-`n` components `(R_x)_n` in §1.22's family
  description, with the isomorphisms given by Tau Ceti `GradedQuasicoherentAlgebra.degree` and
  `GradedQuasicoherentAlgebra.pullbackDegreeIso`;
- *GradedQCohAlg.pullback f* `: Stacks.GradedQCohAlg X ⥤ Stacks.GradedQCohAlg Y` for a strong
  transformation `f : Y → X` (for stacks in groupoids, a 1-morphism of §1.18, Tau Ceti
  `StackInGroupoids.Hom`), the composite with `f`, so that `(f^*R)_y = R_{f(y)}` for `y` in
  `Y(T)`; with isomorphisms `𝟙^* ≅ 𝟭` and `(f ∘ g)^* ≅ g^* ∘ f^*`, the isomorphism `f^*R ≅ f′^*R` induced by a
  2-isomorphism `f ≅ f′`, and, for stacks in groupoids, the isomorphism of the degree-`n`
  components of `f^*R` with §1.22's *QCoh.pullback* `f` of those of `R`;
- *GradedQCohAlg.ofSchemeEquiv*: for a scheme `T` and its stack `h_T` (Tau Ceti
  `TauCeti.AlgebraicGeometry.StackInGroupoids.ofScheme`), evaluation at `𝟙_T` is an equivalence
  `Stacks.GradedQCohAlg h_T ≌ GradedQuasicoherentAlgebra T`, under which *GradedQCohAlg.pullback* along a morphism of schemes `g : T′ → T` is
  `GradedQuasicoherentAlgebra.pullback g`. Use Tau Ceti `CategoryTheory.Pseudofunctor.yonedaEquiv`
  with `F = GradedQCohAlg.pseudofunctor` for this equivalence; *GradedQCohAlg.ofSchemeEquiv* is its
  specialization. Its inverse sends `R` to the family `g ↦ g^*R`, so the pullback comparison follows
  from `pullbackComp`. For a stack in groupoids `X` and a scheme point `x : T → X`, an object of
  `X(T)` through Tau Ceti `StackInGroupoids.yonedaEquiv`, the pullback `x^*R` therefore
  corresponds to the value `R_x`;
- the polynomial algebra `O_X[t]`, *GradedQCohAlg.polynomial X*: the pullback, along the morphism
  from `X` to the stack of the terminal scheme `Spec ℤ` (Mathlib
  `AlgebraicGeometry.specULiftZIsTerminal`), of the family that *ofSchemeEquiv* attaches to
  `Sym O_{Spec ℤ} = ℤ[t]`, with `t` in degree one (Tau Ceti `gradedSymmetricAlgebra` of the
  structure sheaf). For `x` in `X(T)`, `(O_X[t])_x ≅ Sym O_T = O_T[t]` (Tau Ceti
  `pullbackGradedSymmetricAlgebraIso`, the pullback of the structure sheaf being the structure
  sheaf), every arrow of `X(T)` acts on it by the identity, and `f^*O_X[t] ≅ O_Y[t]` for every
  `f : Y → X`, since the morphisms to the stack of `Spec ℤ` are unique up to unique 2-isomorphism.

A graded homomorphism `ψ : R → O_X[t]` is a morphism of *Stacks.GradedQCohAlg X*; its pullback
along `f : Y → X` is `f^*ψ : f^*R → O_Y[t]`, and along a scheme point `x : T → X` it is the
morphism `ψ_x : R_x → O_T[t]` of `GradedQuasicoherentAlgebra T`.

*Needs:* §1.18, §1.22; Mathlib `CategoryTheory.Pseudofunctor.StrongTrans`,
`CategoryTheory.Pseudofunctor.StrongTrans.Modification`,
`AlgebraicGeometry.Scheme.Modules.pseudofunctor`, `AlgebraicGeometry.Scheme.Modules.pullbackId`,
`AlgebraicGeometry.Scheme.Modules.pullbackComp`, `AlgebraicGeometry.specULiftZIsTerminal`; Tau Ceti
`TauCeti.AlgebraicGeometry.SchPseudofunctor`, `CategoryTheory.Pseudofunctor.yonedaEquiv`,
`TauCeti.AlgebraicGeometry.StackInGroupoids.Hom`,
`TauCeti.AlgebraicGeometry.StackInGroupoids.ofScheme`,
`TauCeti.AlgebraicGeometry.StackInGroupoids.yonedaEquiv`,
`TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra`,
`TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.pullback`,
`TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.pullbackId`,
`TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.pullbackComp`,
`TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.degree`,
`TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.pullbackDegreeIso`,
`TauCeti.AlgebraicGeometry.gradedSymmetricAlgebra`,
`TauCeti.AlgebraicGeometry.pullbackGradedSymmetricAlgebraIso`.

**Checks.**
- For the stack `h_T` of a scheme, *ofSchemeEquiv* carries `O_{h_T}[t]` to `Sym O_T = O_T[t]`,
  whose degree-`n` component is `O_T` for every `n ≥ 0`.
- The arrows of `X` are part of the data. Let `X` be the `SchPseudofunctor` of invertible sheaves
  and their isomorphisms (`X(T)` the invertible `O_T`-modules, `X(h)` their pullback), and `Sym ℒ`
  the family `L ↦ Sym L` (Tau Ceti `gradedSymmetricAlgebra`, with
  `pullbackGradedSymmetricAlgebraIso`). Its value at `L = O_T` is `O_T[t]`, as is that of `O_X[t]`,
  but the two are not isomorphic: over `T = Spec ℤ[λ, λ⁻¹]` the automorphism `λ` of `O_T` acts on
  the degree-one part of `Sym ℒ` by `λ` and on that of `O_X[t]` by `1`, so the degree-one
  component at `O_T` of a morphism `Sym ℒ → O_X[t]`, multiplication by some `c ∈ ℤ[λ, λ⁻¹]`,
  satisfies `cλ = c`, and `c = 0`. The values at the trivial line bundles `O_T` alone do
  not distinguish these families; the automorphism actions do.

*GradedQCohAlg.pseudofunctor*, *Stacks.GradedQCohAlg* and its API above are specified in this
README only.

### 1.28 Effective descent of schemes with a relatively ample invertible module

Prove *Descent.effective_of_relativelyAmple*: let `p : S′ → S` be faithfully flat and
quasi-compact, `X′` a scheme over `S′` with a descent datum `D` relative to `p` (Tau Ceti's
`TauCeti.DescentDatum`, in action form `D.act : S′ ×_S X′ → X′`), and `L′` an invertible
`O_{X′}`-module whose class is relatively ample for `X′ → S′` (Tau Ceti's
`LineBundleClass.IsRelativelyAmple`, which makes `X′ → S′` quasi-compact and quasi-separated),
with a descent datum compatible with `D`: an isomorphism `D.act^* L′ ≅ pr₂^* L′` on `S′ ×_S X′`
satisfying the cocycle condition on `S′ ×_S S′ ×_S X′`. Then `D` is effective: there are a scheme
`X` over `S`, an isomorphism `X ×_S S′ ≅ X′` over `S′` carrying the canonical descent datum to `D`,
and an invertible `O_X`-module `L` whose pullback is isomorphic to `L′` compatibly with the descent
data; the class of `L` is relatively ample for `X → S` (SGA1, Exposé VIII, Proposition 7.8,
p. 174). The theorem is stated on the authority of that source and is not derived here. Tau Ceti's
`TauCeti.DescentDatum.exists_baseChange_hom_isIso_of_isAmple` is the local step of its argument:
over affine `S` and `S′`, a descent datum is effective once `X′` is covered by the nonvanishing
loci of invariant global sections of positive powers of an ample class.

*Needs:* Tau Ceti `TauCeti.DescentDatum`,
`TauCeti.DescentDatum.exists_baseChange_hom_isIso_of_isAmple`,
`TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple`.

**Checks.**
- For `p` an isomorphism, the normalisation of a descent datum forces it to be the canonical one,
  and `X = X′`, `L = L′`.
- For `X′ → S′` affine every class is relatively ample (Tau Ceti
  `LineBundleClass.isRelativelyAmple_of_isAffineHom`); with `L′ = O_{X′}` and its canonical
  descent datum the theorem gives effective descent of affine morphisms, Tau Ceti's
  `TauCeti.DescentDatum.exists_isAffineHom_baseChange_hom_isIso_of_quasiCompact`.
- For `p : Spec ℂ → Spec ℝ`, the conic `C : x² + y² + z² = 0` of `ℙ²_ℝ` has `C_ℂ ≅ ℙ¹_ℂ`, which
  puts a descent datum on `ℙ¹_ℂ`. `L′ = O(2)`, the pullback of `O_{ℙ²}(1)`, carries a compatible
  descent datum and descends to the ample `O_{ℙ²}(1)|_C`. `O(1)` carries none: it would descend to
  a module of degree one on `C`, which has a nonzero global section by Riemann–Roch in genus zero
  (§3.3), vanishing at a closed point of degree one, that is a real point, and `C(ℝ)` is empty.

Effective descent along relatively ample modules is specified in this README only.

### 1.29 Twists of quasi-projective schemes by torsors

Let `S` be a scheme, `G` a group scheme over `S`, flat and locally of finite presentation (the
standing hypothesis of §1.15), `X` a scheme over `S` with an action `a : G ×_S X → X`
(Convention 3), and `L` an invertible `O_X`-module whose class is relatively ample for `X → S`
(Tau Ceti's `LineBundleClass.IsRelativelyAmple`). Let `L` carry a `G`-linearization: an
isomorphism `φ : a^*L ≅ pr₂^*L` of `O_{G ×_S X}`-modules with
`(μ × id_X)^*φ = pr₂₃^*φ ∘ (id_G × a)^*φ` on `G ×_S G ×_S X`, where `μ` is the multiplication of
`G`; on points, `φ` identifies the fibre of `L` at `g·x` with the fibre at `x`. Let `P` be a torsor
over `S` under `G` (§1.15, through *GroupSpace.ofGroupScheme* of §1.13), and
`P ×^G X := contractedProduct G P X` (§1.16).

Prove *contractedProduct_quasiProjective*: `P ×^G X` is represented by a scheme `Y` over `S` with
an invertible `O_Y`-module `L_P` whose class is relatively ample for `Y → S`; `Y` is flat over `S`
if `X` is, and of finite presentation over `S` if `X` is (for the representability: Poonen 2017,
§5.12.5.2, p. 155, for `G` smooth over a field and `X` quasi-projective, and §6.5.6.3, p. 182, for
`G` and `X` affine over `S`; the module `L_P` and the general case by the route below, from
§1.28). The module `L_P` is `L` twisted by `P`:
for every scheme `T` over `S` and section `p ∈ P(T)`, the isomorphism `X_T ≅ Y_T`, `x ↦ [p, x]`,
carries the pullback of `L_P` to the pullback of `L`, and for two sections the two
identifications differ by the action of the element of `G(T)` relating them on `X_T` and by `φ`
at that element on `L`. For `X` affine over `S`, where `L = O_X` serves, the representability is
Tau Ceti's `CategoryTheory.Sheaf.Torsor.exists_isAffineHom_nonempty_contractedProduct_representableBy`.

In particular, over a field: let `k` be a field, `G₀` a group scheme of finite type over `k`,
`X₀` a `k`-scheme of finite type with a `G₀`-action and a `G₀`-linearized invertible module
`L₀` whose class is ample (Tau Ceti's `LineBundleClass.IsAmple`), so that `X₀` is quasi-projective
over `k`, and `R` a `k`-algebra. Take `S = Spec R`, `G = G₀ ×_k S`, `X = X₀ ×_k S` with the
base-changed action, and `L` the pullback of `L₀` with its linearization. The class of `L` is
relatively ample for `X → S` (`LineBundleClass.isRelativelyAmple_iff_isAmple` for `X₀ → Spec k`,
then `LineBundleClass.IsRelativelyAmple.of_isPullback`), and `G` and `X` are flat and of finite
presentation over `R`, as base changes of schemes of finite type over a field (flat over a field,
and of finite presentation since `k` is Noetherian). So `Y` is flat and of finite presentation over
`R`, and the class of `L_P` is ample (`LineBundleClass.isRelativelyAmple_iff_isAmple`, `Spec R`
being affine): `Y` is quasi-projective over `R`.

*Route.* Let `U ⊆ S` be an affine open. `U` is quasi-compact, `P` has sections fppf-locally
(§1.15), and flat morphisms locally of finite presentation are open (Mathlib
`AlgebraicGeometry.UniversallyOpen.of_flat`), so finitely many affine members of a trivializing
covering of `U` have images covering `U`; their disjoint union `U′` is affine, faithfully flat and
of finite presentation over `U`, with a section `p ∈ P(U′)`. By *contractedProduct_baseChange* and
*contractedProduct_trivial* (§1.16; at the level of sheaves, Tau Ceti's
`CategoryTheory.Sheaf.Torsor.contractedProductCompIsoOfSection`), `x ↦ [p, x]` identifies `X_{U′}`
with the restriction of `P ×^G X` to schemes over `U′`. The descent datum that this
identification induces on `X_{U′}` relative to `U′ → U` is the action of the element of
`G(U′ ×_U U′)` relating the two pullbacks of `p`, and `φ` at that element is a compatible descent
datum on the pullback `L_{U′}` of `L`; their cocycle conditions are those of the torsor and of
`φ`. The class of `L_{U′}` is relatively ample for `X_{U′} → U′`
(`LineBundleClass.IsRelativelyAmple.of_isPullback`), so §1.28 along `U′ → U` gives a scheme `Y_U`
over `U` and a module `L_{P,U}` whose class is relatively ample for `Y_U → U`. The sheaf of points
of `Y_U` and the restriction of `P ×^G X` to schemes over `U` are fppf sheaves whose restrictions
to schemes over `U′` are identified compatibly with the descent data, so they are isomorphic
(*sheaf_stack*, §1.1). The `Y_U` represent the restrictions of one sheaf, so they glue to a scheme
`Y` over `S` representing `P ×^G X` (Tau Ceti
`AlgebraicGeometry.Scheme.OpenCover.exists_hom_mem_nonempty_representableBy`). Each `L_{P,U}` is
determined up to unique isomorphism by its identifications with the pullbacks of `L`, morphisms of
quasi-coherent modules descending along `U′ ×_U Y_U → Y_U` (*qcoh_fpqc_descent*, §1.1), so the
`L_{P,U}` glue to `L_P`, whose class is relatively ample for `Y → S` because relative ampleness is
local on the base (`LineBundleClass.isRelativelyAmple_iff_of_iSup_eq_top`). If `X → S` is flat,
respectively locally of finite presentation, so is its base change `X_{U′} → U′`, the property
descends along the faithfully flat quasi-compact `U′ → U` (Tau Ceti
`AlgebraicGeometry.Flat.descendsAlong_surjective_inf_flat_inf_quasicompact`; Mathlib's
`CategoryTheory.MorphismProperty.DescendsAlong` instance for `LocallyOfFinitePresentation`), and it
is local on `S`; `Y → S` is quasi-compact and quasi-separated because it carries a relatively
ample class (`LineBundleClass.IsRelativelyAmple.quasiCompact`,
`LineBundleClass.IsRelativelyAmple.quasiSeparated`).

*Needs:* §1.1, §1.13, §1.15, §1.16, §1.28; Tau Ceti
`TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`,
`TauCeti.AlgebraicGeometry.LineBundleClass.isRelativelyAmple_iff_isAmple`,
`TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.of_isPullback`,
`TauCeti.AlgebraicGeometry.LineBundleClass.isRelativelyAmple_iff_of_iSup_eq_top`,
`TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.quasiCompact`,
`TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.quasiSeparated`,
`CategoryTheory.Sheaf.Torsor.contractedProductCompIsoOfSection`,
`AlgebraicGeometry.Scheme.OpenCover.exists_hom_mem_nonempty_representableBy`,
`AlgebraicGeometry.Flat.descendsAlong_surjective_inf_flat_inf_quasicompact`; Mathlib
`AlgebraicGeometry.UniversallyOpen.of_flat`, `CategoryTheory.MorphismProperty.DescendsAlong`,
`AlgebraicGeometry.LocallyOfFinitePresentation`.

**Checks.**
- For the trivial torsor `P = G`, `Y = X` and `L_P = L` (*contractedProduct_trivial*).
- For `S = Spec ℚ`, `G = ℤ/2` acting on `X = G` by left translation, `L = O_X` with the identity
  linearization, and the torsor `P = Spec ℚ(i)` of §1.15, `[p, g] ↦ g⁻¹·p` is an isomorphism
  `P ×^G X ≅ P`. So `Y = Spec ℚ(i)` has no `ℚ`-point, while `X = Spec ℚ ⊔ Spec ℚ` has two: `Y` is
  not `X`, and `P` has no section Zariski-locally on `Spec ℚ`.
- For `S = Spec R`, `G = GLₙ` over `R` acting on `X = ℙ(Rⁿ)`, the scheme of lines of `Rⁿ`, with
  `L = O(1)` linearized through `Rⁿ`, and the frame torsor `P = Isom(Rⁿ, E)` of a locally free
  `R`-module `E` of rank `n`, with `g·ψ = ψ ∘ g⁻¹` as for the frame torsors of §1.15,
  `[ψ, v] ↦ ψ(v)` identifies the twist of `Rⁿ` with `E`. Correspondingly `Y` is the scheme of lines
  of `E`, `relativeProj (Sym E^∨)` over `Spec R` (§0.3), and `L_P` is its `O(1)`.

Twists of quasi-projective schemes by torsors are specified in this README only.

### 1.31 Lifting objects of smooth algebraic stacks over henselian pairs

Let `(A, I)` be a henselian pair (Mathlib's `HenselianRing A I`) and `X` an algebraic stack (§1.19)
with a 1-morphism `X → Spec A` that is smooth (`SmoothLocal` of §1.20 for smoothness) and with
quasi-affine diagonal: for every scheme `T` and objects `x, y` of `X` over `T`, the sheaf
`Isom_T(x, y)` on schemes over `T` is representable by a scheme quasi-affine over `T`
(*AlgebraicGeometry.IsQuasiAffineHom*, §0.2a). For an `A`-scheme `T` write `X(T)` for the groupoid
of 1-morphisms `T → X` over `Spec A`. Prove *Stacks.henselian_essSurj*: restriction along
`Spec(A/I) → Spec A` is an essentially surjective functor `X(Spec A) → X(Spec(A/I))`, that is,
every 1-morphism `Spec(A/I) → X` over `Spec A` is 2-isomorphic over `Spec A` to the restriction of
a 1-morphism `Spec A → X` over `Spec A`. The pair is arbitrary: `A` need not be Noetherian nor `I`
finitely generated. The functor need not be faithful (the `B𝔾_m` Check below). (BC22, Proposition
2.1.4, pp.7–8). The statement rests on that source and is not derived here.

*Needs:* §0.2a, §0.14 (for the Checks), §1.18, §1.19, §1.20; Mathlib `HenselianRing`.

**Checks.**
- For `X = Spec B` with `B` a smooth `A`-algebra, whose diagonal is a closed immersion, the
  statement is §0.14's *henselian_smooth_lifting*.
- The henselian hypothesis cannot be dropped: the pair `(ℤ, 5ℤ)` is not henselian
  (`5 ∉ Jac(ℤ) = 0`), and `X = Spec ℤ[1/2][T]/(T² + 1)`, étale and affine over `Spec ℤ`, has the
  point `T = 2` over `ℤ/5` and no point over `ℤ`.
- For `X = B𝔾_m` over `(ℤ_p, pℤ_p)`, smooth with affine diagonal, the functor is essentially
  surjective, every line bundle on `Spec ℤ_p` and on `Spec 𝔽_p` being trivial; on the trivial
  object it is the map `ℤ_p^× → 𝔽_p^×` of automorphism groups, which is not injective, so the
  functor is not an equivalence.

### 1.32 Torsors and abelian `H²` over henselian pairs

Let `(A, I)` be a henselian pair (Mathlib's `HenselianRing A I`) and `S = Spec A`. For a group
scheme `G` over `S` (a `GrpObj` in `Over S`) that is flat and locally of finite presentation,
write `H¹(A, G)` for §1.15's `torsorClasses` of its group space (*GroupSpace.ofGroupScheme*,
§1.13), `H¹(A/I, G)` for that of `G ×_S Spec(A/I)` over `Spec(A/I)`, and
`H¹(A, G) → H¹(A/I, G)` for the map sending the class of a torsor to the class of its base change
along `Spec(A/I) → S` (§1.15's *Torsor.baseChange*). Prove:

- *Torsor.henselian_bijective*: if `G` is smooth and quasi-affine over `S`, the map
  `H¹(A, G) → H¹(A/I, G)` is bijective;
- *Torsor.henselian_surjective*: if `G` is quasi-affine over `S` (§0.2a), the map
  `H¹(A, G) → H¹(A/I, G)` is surjective;
- *henselian_H2_injective*: if `G` is quasi-affine over `S` and commutative, and `h_G` is its
  abelian sheaf of points lifted to `AddCommGrpCat.{u+1}` by §2.9a's *Scheme.fppfSheafLift*, the
  restriction map `H²_fppf(S, h_G) → H²_fppf(Spec(A/I), h_G)` of §2.9a is injective.

The pair is arbitrary: `A` need not be Noetherian nor `I` finitely generated. In degree one,
bijectivity is asserted for smooth `G` only (the `μ_p` Check below). (BC22, Theorem 2.1.6,
pp.7–8). The statement rests on that source and is not derived here.

*Needs:* §0.2a, §1.13, §1.15, §2.9a, §2.11 (for the Checks); Mathlib `HenselianRing`, `GrpObj`,
`IsCommMonObj`, `Smooth`, `Flat`, `LocallyOfFinitePresentation`.

**Checks.**
- For `G = μ_p` over `(ℤ_p, pℤ_p)` with `p` odd, finite and flat over `ℤ_p`, hence quasi-affine,
  §2.11's `fppf_kummer_sequence` gives `H¹(ℤ_p, μ_p) = ℤ_p^×/(ℤ_p^×)^p ≅ ℤ/p` and
  `H¹(𝔽_p, μ_p) = 𝔽_p^×/(𝔽_p^×)^p = 0`, both Picard groups being zero: the map is surjective and
  not injective.
- For the constant group `ℤ/2 ≅ μ_2` over `(ℤ_3, 3ℤ_3)`, smooth and affine, both `H¹` groups are
  `ℤ/2`, generated by the class of the unit `−1`, which is not a square modulo `3`.
- The henselian hypothesis cannot be dropped: over the pair `(ℤ_(5), 5ℤ_(5))`, which is not
  henselian, `11` is a unit that is a square modulo `5` but not in `ℚ`, so its class in
  `H¹(ℤ_(5), μ_2) = ℤ_(5)^×/(ℤ_(5)^×)²` is nonzero and maps to zero in `H¹(𝔽_5, μ_2)`.

### 1.34 Galois gerbs with smooth kernel in positive characteristic

Let `k` be a field of characteristic `p > 0` with a separable closure `k^s`, let `k'/k` be a Galois
extension inside `k^s`, and let `Γ = Gal(k'/k)` with the Krull topology. Let `H` be a linear
algebraic group over `k'` (§1.24) that is smooth over `k'`. Define `GaloisGerb` for these data by
the conditions of §1.25:

- a topological extension `1 → H(k') → E → Γ → 1` with discrete kernel (`TopologicalExtension`);
- an action of `E` on `O(H)` by ring automorphisms that respect the Hopf structure. An element `e`
  over `σ` acts by a `σ`-semilinear automorphism (`SemilinearAut`), whose map on `H(k')` is the
  conjugation by `e`. An element `h` of `H(k')` acts by the inner automorphism of `H` that `h`
  defines;
- a splitting chart (`LocalSplitChart`) on an open subgroup `U ⊆ Γ` such that every element of
  `O(H)` has an open stabilizer in `U`, for the action of `U` through the chart.

The only difference from §1.25 is that the smoothness of `H` replaces characteristic zero. In
characteristic zero every linear algebraic group is smooth (Tau Ceti
`TauCeti.smoothCommHopfAlgProperty_of_charZero`), so one definition for smooth kernels serves both
sections. (Flicker–Scheiderer–Sujatha 1998, §§1.1–1.4, pp. 4–5, §1.7 (iii), p. 6, and §§1.18–1.19,
p. 9, for smooth groups over a separable closure of an arbitrary field; Kottwitz 2014, §§2.1–2.3,
pp. 7–8, for finite `k'/k` and kernels of multiplicative type.)

For these gerbs prove the following.

- `.kernel`, `.local_chart` and `.conjugation`, as in §1.25. For `k'/k` finite, `Γ` and `E` are
  discrete and the trivial subgroup of `Γ` carries a chart. So a gerb is then an extension of
  abstract groups with an action of `E` on `O(H)` as in the second condition.
- `neutral`: for a smooth linear algebraic group `H₀` over `k`, the semidirect product
  `H₀(k') ⋊ Γ` with the standard semilinear action on `k' ⊗_k O(H₀)` is a gerb with kernel
  `H₀ ⊗_k k'`.
- `GaloisGerbMorphism`, with `identity`, `comp` and `kernel_points`, and `GerbConjugacy`, with
  `refl`, `symm` and `trans`, by the definitions of §1.25. The algebraic homomorphism of the kernels
  is part of a morphism.
- `splitting_field_extension`: let `k'' ⊇ k'` be Galois over `k` inside `k^s`. Pull the extension
  back along `Gal(k''/k) → Γ`, and push its kernel out along `H(k') → H(k'')`. An element `(e, τ)`
  of the pulled-back extension acts on `O(H) ⊗_{k'} k''` by the action of `e` on `O(H)` and by `τ`
  on `k''`. An element of `H(k'')` acts by the inner automorphism that it defines. The two actions
  agree on `H(k')`, so they give an action of the push-out. The result is a `k''/k`-gerb with kernel
  `H ⊗_{k'} k''`, compatibly with morphisms and conjugacy.

These statements are specified in this README only.

*Needs:* §§1.24–1.25; Tau Ceti `TauCeti.smoothCommHopfAlgProperty`,
`TauCeti.smoothCommHopfAlgProperty_of_charZero`; Mathlib `GroupExtension`, `krullTopology`,
`Algebra.Smooth`.

**Checks.**
- The group `μ_n` is an admissible kernel exactly when `p ∤ n`. For `n = pm` the ring
  `k'[x]/(x^n − 1)` is not reduced, since `x^n − 1 = (x^m − 1)^p`.
- For the group `μ_p`, which is not smooth, `μ_p(k^s)` is trivial. So `Gal(k^s/k)` is its only
  extension by `μ_p(k^s)`, and the extension carries no information on `μ_p`.
- Let `k = 𝔽_q((t))`, `k' = 𝔽_{q²}((t))`, `x ↦ x̄` the nontrivial element of `Γ`, and `H = 𝔾_m` with
  the standard semilinear action. Then `E = k'^× ∪ k'^× j` with `j² = t` and `j x j⁻¹ = x̄` is a
  gerb. It is not neutral: a splitting would give `x ∈ k'^×` with `(xj)² = x x̄ t = 1`, but `x x̄`
  has even valuation.
- For `k'/k` finite, every gerb with kernel `𝔾_a` is neutral. The kernel acts trivially on
  `O(𝔾_a) = k'[x]`, and `σ` sends `x` to `c_σ x` with a 1-cocycle `c` in `k'^×`. By Hilbert 90 the
  action is standard for a suitable coordinate `x`, and `H²(Γ, k') = 0`.
- For `k' = k` the group `Γ` is trivial, and a gerb is the group `H` with the discrete group `H(k)`.

### Examples

The folded line and `𝔸¹/ℤ` (§1.12) separate "algebraic space" from "scheme"; `B𝔾_m`, `Bμ_p` and
`B(ℤ/p)` over `𝔽_p` separate algebraic, Deligne–Mumford and tame (§§1.19, 1.23);
`Spec L → Spec K` for a quadratic Galois extension is the standing nontrivial torsor (§1.15); the
dual numbers over a point separate geometric from topological quotients (§1.17).

### Dependencies

Layer 0: §0.12–§0.14 (henselian pairs), §0.21 (excellence,
in §1.23's Keel–Mori). Layer 2: §2.3 (the torsor-class carrier) and §2.11 (Hilbert 90) are used by
§1.15 and §1.16 only; §2.3 depends on nothing in Layer 1, so the graph is acyclic. §2.6 (Serre's
affineness criterion) is used by §1.22a and depends on nothing in Layer 1. Mathlib and Tau
Ceti as listed; StableReduction Layer 2.

Layer 0's §0.2a (quasi-affine morphisms) is used by §§1.1a and 1.9a, §0.1's flat base change of
direct-image algebras by §1.1a, ModularCurves 0E (effective descent of affine morphisms along a
flat surjective quasi-compact morphism) by §1.1a, and ModularCurves 0C (the affine quotient by a
finite locally free equivalence relation) by §1.9a.

Layer 0's §0.2a is also used by §§1.31–1.32. Layer 2's §2.9a (fppf cohomology on the big fppf
site) is used by §1.32 and depends on nothing in Layer 1. The Checks of §1.32 also use Layer 2's
§2.11 (the Kummer sequence).

## Layer 2: sites and scheme cohomology

The cohomology layer. On top of Mathlib's `Sheaf.H` it provides the generic functoriality of sheaf
cohomology on sites (pullback, higher direct images, Leray and Čech spectral sequences, torsors and
nonabelian `H¹`, the boundary for short exact sequences of abelian sheaves, Godement resolutions,
Grothendieck vanishing); quasi-coherent cohomology beyond the curve and proper-flat cases of the curve
roadmaps, with cohomology with supports, local cohomology, depth and Cousin complexes; the comparison
of cohomology across the Zariski, Nisnevich, étale, fppf and pro-étale topologies with the coefficient
sheaves `𝔾_a`, `𝔾_m`, `μ_n`, Hilbert 90 and the Kummer and Artin–Schreier sequences; the Nisnevich
site with elementary distinguished squares; étale cohomology of fields, limits, Galois coverings,
henselian pairs, curves and proper hypercoverings for arbitrary abelian sheaves; the pro-étale site
foundations; coherent Grothendieck duality in the generality of the Stacks Project's chapter on
duality for schemes; the Brauer group of a scheme by Azumaya algebras with its class in
`H²(X_ét, 𝔾_m)`; and equivariant sheaf cohomology for a discrete group acting semilinearly.

**Conventions of this layer.** Abelian sheaves on the small étale site take values in
`AddCommGrpCat.{u}`, pro-étale sheaves in `AddCommGrpCat.{u+1}`, as in Mathlib's `EllAdicCohomology`.
Module coefficients on the small étale site of `X : Scheme.{u}` are `ModuleCat.{u} Λ`, and a general
coefficient category `A` has `Category.{u} A`; coefficients change universe in two places: abelian
sheaves on the big fppf site take values in `AddCommGrpCat.{u+1}` (§2.9a), and §2.10's comparison
with the pro-étale site lifts étale data to `u + 1`. Complexes are cohomologically indexed. `D(O_X)` is Mathlib's
`DerivedCategory X.Modules`; `D_QCoh(O_X)` its full subcategory of complexes with quasi-coherent
cohomology sheaves; `f^!` is
defined on `D⁺_QCoh` for separated morphisms of finite type between Noetherian schemes. `G_K` is
Mathlib's `Field.absoluteGaloisGroup`. Finite-coefficient and adic étale cohomology, Artin comparison
and trace formulas are downstream consumers. Scheme Frobenius is §0.29's scheme-level API,
with relative twists and finite-field cardinality explicit. Affine acyclicity, the Čech computation and
flat base change over an affine base are Tau Ceti's (`Cohomology/Affine.lean`, `Cohomology/Cech/Basic.lean`,
`Cohomology/FlatBaseChange.lean`); general proper coherence and coherent higher direct images are
JacobianChallenge Layer C (in the shared `Cohomology/{Proper,Pushforward}.lean`), and Jacobians its
Layers D–F;
the relative dualising sheaf of a proper flat finitely presented Gorenstein curve is StableReduction
Layer 2, which derives the curve-family specialisations of Layer C but owns no second
proper-pushforward API; Hilbert 90 for fields, Kummer theory and
continuous cohomology are ProfiniteCohomology Layers 9–10; the field Brauer group as `H²` is
QuadraticFormInvariants Layer 7. Étale supports, the étale `f^!`, absolute purity and purity for
the Brauer group are EtaleDualityAndPerverseSheaves; algebraic stacks are Layer 1; Chow groups are
Layer 5.

### 2.1 Pullback and higher direct images on sites

For cohomology transport through an exact additive coefficient functor `pb`,
`Sheaf.H.pullback` also requires a specified map `ℤ_J → pb(ℤ_K)` between constant sheaves.
For a morphism of sites this is the canonical comparison of its inverse-image functor;
an arbitrary exact functor without this comparison does not specify cohomology pullback.

The cohomology pullback is Tau Ceti's `CategoryTheory.Sheaf.H.pullback pb c G n : G.H n →+ (pb.obj G).H n`
(`TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean:69`) for an exact additive `pb` and a map
`c` of constant sheaves, with `pullback_naturality`, `pullback_id`, `pullback_comp_apply`, `pullback_δ`
(`:85`, `:92`, `:105`, `:119`) and, for a morphism of sites, `equiv₀_pullback_sheafPullback` (`:153`,
restriction of sections in degree `0`). Prove *pullback_eq_unit_comp*: for a morphism of sites given
by a continuous functor `u : D ⥤ C` with exact inverse image `pb = u.sheafPullback` (Mathlib
`Functor.sheafPullback`) and its canonical `c`, the pullback is, writing `f^{-1} = pb`, the composite
`H^n(D, G) → H^n(D, f_* f^{-1} G) → H^n(D, Rf_* f^{-1} G) = H^n(C, f^{-1} G)` of the unit with the
identification `RΓ(D, Rf_* F) = RΓ(C, F)` (Stacks, Remark 21.14.4 (08J6), which rests on the total
acyclicity of `f_*` of an injective, Lemma 21.14.1 (072Z)); on a slice `C/U` this is the
identification of Lemma 21.7.1 (03F3), and for functors as in Lemma 21.7.2 (03YU) it is an
isomorphism. Define `Sheaf.higherDirectImage pf i := pf.rightDerived i`
for the sheaf pushforward `pf` of a morphism of sites (Grothendieck abelian source), with
`higherDirectImage_zero` (`R⁰f_* ≅ f_*`), `higherDirectImage_iso_sheafify` (`R^i f_* F` is the
sheafification of `V ↦ H^i(u(V), F)`), `higherDirectImage_δ` (long exact sequence),
`Sheaf.derivedPushforward` (`Rf_* : D⁺(Ab(C)) → D⁺(Ab(D))`) and `derivedPushforward_comp` (`R(g∘f)_* ≅
Rg_* Rf_*`, pushforward preserves injectives) (Stacks, Lemma 21.7.4 (072W) for the sheafification
description; for abelian sheaves the morphism of ringed topoi is flat, so `f_*` preserves injectives
by Lemma 21.14.2 (0730)). This subsection and §2.2 own the generic site/D⁺ construction,
including its small-étale specialization. Downstream finite-module extensions compare their
coefficient-forgetting functors with this construction, naturally in maps of schemes and
coefficients, retaining their constructibility and Tor hypotheses. Citations of *pullback_zero* and
*pullback_comp* to §2.1 resolve to `equiv₀_pullback_sheafPullback` and `pullback_comp_apply`.
*Needs:* Tau Ceti `TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean`; Mathlib
`Sheaf.H`, `Sheaf.H.map`, `Sheaf.H.equiv₀`, `Functor.sheafPullback`, `sheafPushforwardContinuous`,
`Functor.rightDerived`, `IsGrothendieckAbelian`, `HasExt`.

**Checks.**
- For the identity of `X_ét` and `n = 2` the pullback is the
  identity.
- For an open immersion `j : U → X` and the small Zariski
  sites, pullback in degree `0` on `O_X` is restriction `O(X) → O(U)`.
- For `Spec ℂ → Spec ℝ` and `G = ℤ/2`, `H¹(Spec ℝ, ℤ/2) ≅ ℤ/2 →
  H¹(Spec ℂ, ℤ/2) = 0` is not injective.
- `R¹ id_* F = 0`.
- `R⁰f_* F` is Mathlib's `sheafPushforwardContinuous`.
- For `f : X → Spec k`, `k` separably closed, the
  global sections of `R^i f_* F` are `H^i(X_ét, F)`.

**The small étale site.** Specialize to Mathlib's small étale sites in the universe of the
scheme: for `X : Scheme.{u}` the coefficient category is any `A` with `Category.{u} A`, for module
coefficients `ModuleCat.{u} Λ`, and no coefficient category is lifted to another universe. For
`f : X ⟶ Y` define *Scheme.etalePushforward* `f A`, `f_*`, as Mathlib's
`Functor.sheafPushforwardContinuous` of §0.23a's base-change functor `smallEtaleBaseChange f`
(`V ↦ V ×_Y X`, for every `f`), continuous for the small étale topologies and preserving finite
limits, so a morphism of sites `X_ét → Y_ét` (§0.23a). Prove
*Scheme.isRightAdjoint_etalePushforward* when `A` has colimits of size `u` and
`HasWeakSheafify (Scheme.smallEtaleTopology X) A`: the left Kan extension exists because its index
categories have essentially small cofinal subcategories (affine étale neighbourhoods, Mathlib's
`Scheme.AffineEtale`), with no Noetherian, separatedness or finiteness hypothesis. Define
*Scheme.etalePullback* `f A`, `f^{-1}`, as Mathlib's `Functor.sheafPullback` of
`smallEtaleBaseChange f`, and *Scheme.etaleAdjunction*
`f A : etalePullback f A ⊣ etalePushforward f A`, Mathlib's `Functor.sheafAdjunctionContinuous`.
Prove *Scheme.preservesFiniteLimits_etalePullback* for abelian `A` with
`IsGrothendieckAbelian.{u} A`: `f^{-1}` is exact, and for `A = AddCommGrpCat.{u}` it is the exact
inverse image through which `Sheaf.H.pullback` above computes étale cohomology pullback. Define
*Scheme.etalePullbackComp*
`f g : etalePullback (f ≫ g) A ≅ etalePullback g A ⋙ etalePullback f A` as the mate, under the
adjunctions, of §0.23a's composition comparison of base-change functors (Mathlib's
`MorphismProperty.Over.pullbackComp`), *Scheme.etalePushforwardComp* from that comparison and
Mathlib's `Functor.sheafPushforwardContinuousComp`, and the identity comparisons from §0.23a's
identity comparison; assemble them as *Scheme.etaleSheafPseudofunctor* `A`, a `Pseudofunctor`
from `LocallyDiscrete Scheme.{u}ᵒᵖ` to `Adj Cat` built with `LocallyDiscrete.mkPseudofunctor`, in
the shape of Mathlib's `Scheme.Modules.pseudofunctor` for module sheaves, with coherence inherited
from §0.23a's pseudofunctor of base-change functors. Derived functors and base
change of these sheaf functors are downstream constructions on this pseudofunctor. *Needs:* §0.23a;
Mathlib `Functor.sheafPushforwardContinuous`, `Functor.sheafPullback`,
`Functor.sheafAdjunctionContinuous`, `Functor.sheafPushforwardContinuousComp`, `HasWeakSheafify`,
`IsGrothendieckAbelian`, `Scheme.AffineEtale`, `MorphismProperty.Over.pullbackComp`,
`Bicategory.Adj`, `LocallyDiscrete.mkPseudofunctor`, `Scheme.Modules.pseudofunctor`.

**Checks.**
- For `f : X → Y`, the value of `(etalePushforward f A).obj F` on the terminal étale `Y`-scheme `Y`
  is the value of `F` on `Y ×_Y X ≅ X`: global sections of `f_* F` are global sections of `F`.
- For an open immersion `j : U → X`, the value of `(etalePullback j A).obj F` on an étale
  `U`-scheme `W` is the value of `F` on `W → U → X`.
- For `k` algebraically closed, `n` invertible in `k` and `f : 𝔾_{m,k} → Spec k`, `f_*` is not
  exact on abelian sheaves: `R¹f_* μ_n` is
  `H¹((𝔾_{m,k})_ét, μ_n) ≅ k[t, t⁻¹]^× / (k[t, t⁻¹]^×)^n ≅ ℤ/n ≠ 0` by the Kummer sequence (§2.11),
  while `f^{-1}` is exact.
- *Scheme.etaleAdjunction* `f A` is Mathlib's `Functor.sheafAdjunctionContinuous` for
  `smallEtaleBaseChange f`, definitionally.

### 2.2 Leray and Čech spectral sequences

Prove `leray_spectral_sequence`: for a morphism of sites `f` and an abelian sheaf `F`, a convergent
spectral sequence `E_2^{p,q} = H^p(D, R^q f_* F) ⇒ H^{p+q}(C, F)`, natural in `F`, with its relative
form for a composite `g ∘ f` (`R^p g_* R^q f_* F ⇒ R^{p+q}(g∘f)_* F`) and the edge maps
(Stacks, Lemmas 21.14.5 (0732), 21.14.7 (0734), in Section 21.14 (072X)). Prove `cech_to_cohomology`: for a covering `U` of `V`, the
Čech-to-cohomology spectral sequence `Ȟ^p(U, H^q(F)) ⇒ H^{p+q}(V, F)`, and Leray's acyclicity
theorem: if `H^q(U_{i_0…i_p}, F) = 0` for all `q > 0` and all finite intersections, then Čech
cohomology computes `H^*(V, F)` (Stacks, Lemmas 21.10.1–21.10.7 (03AV); Theorem 59.19.2 (03OW)).
Spectral sequences are stated with Mathlib's `CategoryTheory.Abelian.SpectralObject` and
`HasSpectralSequence`, attached to the filtered complexes of injective resolutions. *Needs:* §2.1;
Mathlib `SpectralObject`, `HasSpectralSequence`, `Arrow.cechNerve`.

**Checks.**
- For `f = 𝟙` the spectral sequence degenerates to the identity.
- For a finite Zariski cover of a separated scheme by affines and a
  quasi-coherent `F`, Leray's acyclicity theorem gives the Čech computation of `H^q(X, F)`, Tau Ceti's
  `homologyCechComplexIsoCohomology` (`TauCeti/AlgebraicGeometry/Cohomology/Cech/Basic.lean:103`).
- For `𝔸² ∖ {0} → Spec k` and `F = O`, `R¹f_* O ≠ 0` and the
  spectral sequence has a nonzero term `E_2^{0,1}`. Since the base is a point,
  the other columns vanish and this term survives; it is not evidence of a nonzero differential.

### 2.3 Torsors and the first cohomology: the carrier of torsor classes

For a sheaf of groups `G` on a site `(C, J)`, torsors and their classes are Tau Ceti's
(`TauCeti/CategoryTheory/Sites/NonabelianCohomology/Torsor/Basic.lean`, namespace `CategoryTheory.Sheaf`):
`Torsor G` (`:93`; a sheaf of sets with a left `G`-action compatible with restriction that is
locally nonempty, the objects over which it has a section covering the site in the sense of Mathlib's
`GrothendieckTopology.CoversTop`, and on which `G` acts simply transitively, `(g, p) ↦ (g • p, p)`
being a bijection on sections; Stacks, Definition 21.4.1 (03AH)) with `Torsor.trivial` (`:342`),
`CategoryTheory.Sheaf.Torsor.isIso_hom` (`:266`; every morphism of torsors is an isomorphism, so
torsors form a groupoid)
and `Torsor.trivialHomEquiv` (`:362`; morphisms from the trivial torsor are the global sections), and
`NonabelianH1 G` (`:634`), the pointed set of isomorphism classes, with `NonabelianH1.mk` (`:642`),
`NonabelianH1.mk_surjective` (`:666`), `NonabelianH1.mk_eq_mk_iff` (`:675`), `NonabelianH1.lift`
(`:683`) and `NonabelianH1.mk_eq_one_iff` (`:694`; the base point iff `P` has a global section,
Stacks, Lemma 21.4.2 (03AI)). This is the **one carrier of torsor classes** of the roadmap: Layer 1's
geometric torsor classes are `NonabelianH1` of the big fppf site over `S` with coefficients `h_G`
(§1.15), and Layer 3's Picard torsors are its `𝔾_m`-instances. Prove the rest of its API: `map φ` for a
homomorphism `G → G'` (by contracted product, with `map_id`, `map_comp`, `map_one`),
`pullback` along a morphism of sites (compatible with composition), `connecting` (for an exact
sequence `1 → A → B → Q → 1` of sheaves of groups, `Q(C) → NonabelianH1 A` sends a section to its
torsor of lifts), `exact_sequence` (`1 → A(C) → B(C) → Q(C) → H¹(A) → H¹(B) → H¹(Q)` is exact as
pointed sets), and the comparison `equivSheafH`: for an abelian sheaf `G`, `NonabelianH1 G ≃
Sheaf.H G 1` sending `mk P` to the class of the extension `0 → G → P̃ → ℤ → 0` built from `P`,
compatible with `map`, `pullback` and `connecting` (the bijection itself is Stacks, Lemma 21.4.3
(03AJ); `connecting`, `exact_sequence` and these compatibilities are targets of this roadmap, with no
Stacks counterpart for sheaves of non-abelian groups). *Needs:* Tau Ceti
`TauCeti/CategoryTheory/Sites/NonabelianCohomology/Torsor/Basic.lean`; Mathlib `Sheaf`, `GrpCat`, `Sheaf.H`. Čech refinement diagrams and their colimits are outside
the torsor-class interface here; an arbitrary family of objects is not a covering.

**Checks.**
- For the trivial sheaf of groups the set is a point.
- For `G = ℤ/2` on `(Spec ℝ)_ét`, `NonabelianH1` has two
  elements, matching `Sheaf.H (ℤ/2) 1 ≅ ℤ/2` through `equivSheafH`.
- For a local ring `A` and `G = GL_n` on the small Zariski site of
  `Spec A`, the set is a point (every locally free module of rank `n` on a local scheme is free).
- For constant nonabelian `G`, cocycles over a field
  are continuous homomorphisms from its absolute Galois group to `G`, modulo conjugacy.
  Pointwise multiplication need not preserve homomorphisms: for `G = S₃`, two maps
  from a quadratic quotient sending its generator to distinct transpositions have product
  a 3-cycle, which cannot be the image of an element of order two.

### 2.4 Abelian-extension boundaries

For a short exact sequence `E : ShortComplex (Sheaf J AddCommGrpCat)` on a site, with
`HasSheafify J AddCommGrpCat` and `HasExt` for abelian sheaves, define `abelianBoundary J hE` on
`NonabelianH1 (toGrpSheaf E.X₃)` by applying `NonabelianH1.equivSheafH` and then Mathlib's
`Sheaf.H.δ hE 1 2 rfl`. The named targets `abelianBoundary_eq_zero_iff` and
`abelianBoundary_naturality` identify vanishing with lifting through `H¹(E.X₂)` and give
compatibility with a commuting diagram of short exact sequences (Stacks, Sections 21.3
(071J), 21.4 (03AG); Mathlib, `CategoryTheory/Sites/SheafCohomology/ExactSequences.lean`,
`Sheaf.H.longSequence_exact₃`, `Sheaf.H.δ_naturality`). This subsection is restricted to abelian
middle sheaves. Boundaries for general central extensions, Čech representatives and banded-gerbe
classification are outside its scope. Stacks, Lemma 21.11.1 (0CK0), p. 1946, assumes cofinal local `H¹`
vanishing and global `H²` vanishing to obtain an object of a gerbe whose automorphism sheaves are
abelian; it does not supply that classification. *Needs:* §2.3; Mathlib `Sheaf.H`, `HasExt`, `ShortComplex.ShortExact`.

**Checks.**
- On any torsor class the value is exactly the native connecting
  map after `equivSheafH`; the equality is definitional.
- The trivial torsor maps to zero.
- If the projection of the short exact sequence is split epi, every
  torsor class has zero boundary.
- If the corresponding `H¹(E.X₃)` class is outside the image
  of `H¹(E.X₂)`, its boundary is nonzero.

### 2.5 Slice sites, Godement resolutions, flasque sheaves, Grothendieck vanishing, filtered colimits

For an object `U` of a site, `H^n(C/U, F|_U) = H^n(U, F)` is Tau Ceti's
`CategoryTheory.Sheaf.cohomologyPresheafObjIsoOverH` (`TauCeti/CategoryTheory/Sites/SheafCohomology/Over.lean:141`;
Stacks, Lemma 21.7.1 (03F3)). The Godement resolution of a sheaf `F` on a topological space `X`
with values in an abelian category `C` with products and colimits, with
`G⁰(F) = ∏_x (i_x)_* F_x = f_* f^* F` for `f : ⨆_x {x} → X` and `G^{n+1}(F)` the Godement sheaf of
the cokernel of the previous map, is Tau Ceti's
`TauCeti.Topology.godementResolution C X` (`TauCeti/Topology/Sheaves/Godement/Basic.lean:437`) with the
augmentation `toGodementResolution` (`:444`), `isFlasque_godementResolution_obj_X` (`:449`, every
term flasque) and `quasiIso_toGodementResolution_app` (`:466`, the augmentation is a
quasi-isomorphism when `C` is concrete with a forgetful functor that preserves limits and filtered
colimits and reflects isomorphisms, as for abelian groups and modules over a ring). Prove its
remaining API: `_exact` (as a functor to complexes), `_restrict` (compatible with restriction to
opens), `sheafH_iso_godement` (`H^n(U, F)` is the cohomology of the sections of the resolution; Mathlib's
`Sheaf.H`) (Stacks, Section 20.30 (0FKR), Lemmas 20.30.1 (0FKS) and 20.30.2). Prove
`flasque_cech_vanishing`: a flasque sheaf on a space has vanishing higher Čech cohomology for every
open covering and is acyclic for
`H^n` (Tau Ceti's `Topology.subsingleton_H_succ_of_isFlasque` is the sheaf-cohomology half; Stacks,
Lemmas 20.12.3–20.12.6 (09SV)). Prove `noetherianSpace_vanishing`: on a Noetherian space of Krull
dimension `≤ d`, `H^p(X, F) = 0` for every abelian sheaf `F` and `p > d` (Stacks, Proposition 20.20.7
(02UZ)). Prove `cohomology_filtered_colimits`: for a site `C`, fix a class `B` of objects and a collection
`Cov` of coverings such that every
covering in `Cov` is finite, its target and covering objects lie in `B`, and every nonempty finite
Čech fibre product exists and lies in `B`. For each `U ∈ B`, coverings of `U` in `Cov` must be
cofinal among all coverings of `U`. Then for every `U ∈ B`, every `p ≥ 0` and every small filtered
diagram of abelian sheaves `F_i`, the natural map
`colim_i H^p(U,F_i) → H^p(U,colim_i F_i)` is an isomorphism, with the colimit on the right taken
in abelian sheaves (Stacks, Lemma 21.16.1 (0739), Section 21.16 (0737)). A global-cohomology
specialization requires a terminal object belonging to `B` with these same covering and
Čech-product conditions; a basis of quasi-compact opens alone does not give this specialization.
*Needs:* §2.1; Mathlib `TopCat.Sheaf`, `IsFlasque`, `NoetherianSpace`,
`topologicalKrullDim`; Tau Ceti `cohomologyPresheafObjIsoOverH`,
`Topology.subsingleton_H_succ_of_isFlasque`.

**Checks.**
- On a one-point space the Godement resolution of `M` has cohomology `M` in
  degree `0` and `0` elsewhere.
- For the Sierpiński space and the skyscraper `ℤ` at the closed point,
  the degree-`0` term `f_* f^* F` has global sections `ℤ`.
- The terms of the Godement resolution of the constant sheaf `ℤ` on
  the Sierpiński space are flasque but not injective.
- On a curve `H^2 = 0`; on `ℙ^d` the bound is
  sharp (`H^d(ℙ^d, O(−d−1)) ≠ 0`).
- On the Zariski site of an affine scheme, quasi-compact opens
  with finite open coverings and quasi-compact finite intersections give the comparison in every degree.
- global sections on a finite discrete space are a
  finite product and commute with filtered colimits.
- On `ℕ` with the discrete topology, let `F_E` be the
  sheaf equal to `ℤ` on a finite subset `E` and zero elsewhere. The filtered colimit over finite
  subsets is the sheaf equal to `ℤ` at every point. The global degree-zero comparison is
  `⊕_n ℤ → ∏_n ℤ`, which is not surjective, despite the basis of quasi-compact singleton opens.

*Lean:* `SiteCohomology.noetherianSpace_vanishing` (abelian sheaves on a Noetherian topological
space of Krull dimension `≤ d`). Citations of *slice_site_cohomology*, *godementResolution_quasiIso* and
*godementResolution_isFlasque* to §2.5 resolve to `cohomologyPresheafObjIsoOverH`,
`quasiIso_toGodementResolution_app` and `isFlasque_godementResolution_obj_X`.

**Slices of the small étale site.** For `X : Scheme.{u}` and `U : X.Etale` define
*Etale.overEquiv* `U : Over U ≌ U.left.Etale`. A pair `(V, φ : V ⟶ U)` goes to
`φ.left : V.left → U.left`, which is étale because `V.hom = φ.left ≫ U.hom` with `V.hom` and
`U.hom` étale (Mathlib's `AlgebraicGeometry.Etale.of_comp`); an étale `W → U.left` goes to
`W → U.left → X` with its map to `U`. Prove *Etale.overEquiv_coverPreserving*: both functors are
continuous and cover-preserving for Mathlib's `(Scheme.smallEtaleTopology X).over U`
(`GrothendieckTopology.over`) and `Scheme.smallEtaleTopology U.left`, so that the slice of the
small étale site at `U` is the small étale site of `U.left` as a site, and define
*Etale.overSheafEquiv* `: Sheaf ((Scheme.smallEtaleTopology X).over U) A ≌
Sheaf (Scheme.smallEtaleTopology U.left) A` for every coefficient category `A`. Prove
*Etale.overEquiv_restriction*: under this equivalence, restriction of a sheaf on `X_ét` to the
slice is *Scheme.etalePullback* `U.hom A` of §2.1 (for étale `U.hom` both are precomposition with
`W ↦ (W → U.left → X)`). With `cohomologyPresheafObjIsoOverH` above it identifies `H^n(U, F)` on
the site `X_ét` with `H^n(U.left_ét, F|_U)`. This is the slice-site input for the Čech spectral
sequence of §2.2, for the Godement and filtered-colimit statements of this subsection and for
extension by zero along étale maps, which is constructed downstream. *Needs:* §2.1, §0.23a; Mathlib
`GrothendieckTopology.over`, `AlgebraicGeometry.Etale.of_comp`, `Scheme.smallEtaleTopology`.

**Checks.**
- For `U` the identity of `X`, `Over U` is `X.Etale` and *Etale.overEquiv* `U` is the identity up to
  the canonical isomorphisms.
- For an open immersion `U.hom`, the coverings of `U.left` correspond to the families of étale
  `X`-schemes over `U` that are jointly surjective onto their common target.
- For nonempty `X` and `U = X ⊔ X → X` the fold map, `U.left.Etale` is equivalent to
  `X.Etale × X.Etale`, and the forgetful functor `Over U → X.Etale` is not an equivalence: it is not
  full, since the slice remembers the map to `U`.
- In degree `0` the identification of cohomology is the identity of `F(U)`.

### 2.6 Quasi-coherent cohomology

Prove `qcoh_higherDirectImages`: for `f : X → S` quasi-compact and quasi-separated and `F`
quasi-coherent, `R^p f_* F` is quasi-coherent, computed on affines by `H^p(f⁻¹ U, F)`, and
commutes with filtered colimits (Stacks, Lemmas 30.4.5 (01XJ) and 30.4.6 (01XK); the proof of (1)
there runs the induction principle, Lemma 30.4.1 (08DR), over quasi-compact opens with the relative
Mayer–Vietoris sequence, and uses no flat base change). `R^p f_* F` also commutes with flat base
change along every flat `S' → S`; over an affine base, flat base change for `X` quasi-compact with
affine diagonal is Tau Ceti's `TauCeti.AlgebraicGeometry.bijective_cohomologyBaseChange`
(`TauCeti/AlgebraicGeometry/Cohomology/FlatBaseChange.lean:185`; Stacks, Lemma 30.5.2 (02KH)). The
uniform vanishing is Tau Ceti's: for affine `S`,
`AlgebraicGeometry.Scheme.Hom.exists_subsingleton_cohomology_of_isAffine` bounds `H^p(X, F)` for
all quasi-coherent `F` by a bound depending only on the qcqs map `f`,
`AlgebraicGeometry.Scheme.Modules.exists_subsingleton_cohomology` gives the same bound on a
quasi-compact quasi-separated scheme, and for quasi-compact `S`,
`AlgebraicGeometry.Scheme.Hom.exists_isZero_higherDirectImage` does the same for `R^p f_* F`
(`TauCeti/AlgebraicGeometry/Cohomology/QuasiSeparated.lean`, `:169`, `:198`; Stacks, Lemmas
30.4.1–30.4.6 (01XH)); on a general base the bound is local on affine opens. The converse direction
of `serre_affineness_criterion` is Tau Ceti's
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`
(`TauCeti/AlgebraicGeometry/Cohomology/Affine.lean:256`). Prove `projectiveSpace_cohomology`:
`H^q(ℙ^n_A, O(d))` for every `q`, `d` and ring `A`, with `ℙ^n_A = Proj (Sym A^{n+1})`: `Sym^d` in
degree `0`, the dual module in degree `n`, zero otherwise (Stacks, Lemmas 30.8.1–30.8.3 (01XS)).
Its cases other than the top degree are Tau Ceti's
(`TauCeti/AlgebraicGeometry/Cohomology/ProjectiveSpace/`):
`TauCeti.SymmetricAlgebra.free_cohomology_zero_twistingSheaf` (`H^0(ℙ^n_A, O(d))` is a free
`A`-module, for `n ≥ 1`), `Module.Basis.subsingleton_cohomology_twistingSheaf_of_lt_card`
(`H^q = 0` for `0 < q < n` and every `d`),
`Module.Basis.subsingleton_cohomology_twistingSheaf_of_neg_card_lt` (`H^q = 0` for every `q > 0`
when `d > −n − 1`) and `Module.Basis.subsingleton_cohomology_proj_of_card_le` (`H^q = 0` for
`q > n`, for every quasi-coherent module); for `n = 1` the top degree is
`TauCeti.AlgebraicGeometry.projectiveLine.cohomologyOneTwistingSheafLinearEquiv`
(`H¹(ℙ¹_A, O(−m − 2))` is the module of forms of degree `m`). The remaining target is the top
degree: for `d ≤ −n − 1`, `H^n(ℙ^n_A, O(d))` is the `A`-dual of `H^0(ℙ^n_A, O(−d − n − 1))`, free
with basis the Laurent monomials `x^e` with every `e_i < 0` and `Σ e_i = d`. Prove
`ample_serre_vanishing`: for `X`
proper over a Noetherian ring and `L` ample, every coherent `F` has `H^q(X, F ⊗ L^n) = 0` for `q > 0`
and `n ≫ 0` (Stacks, Lemma 30.17.1 (0B5U), in Section 30.17 (01XO)).
For the same proper Noetherian-base hypotheses, `H^q(X, F)` is a finite module over the base ring
for every `q`, supplied by JacobianChallenge Layer C (Stacks, Lemma 30.19.2 (02O6)), with the
coherence of higher direct images under proper morphisms from the same layer (Proposition 30.19.1
(02O5)), as in §4.9's supplier contract.
Prove
`proper_fibreDimension_vanishing`: for `f : X → Y` proper with `Y` locally Noetherian and fibres of
dimension `≤ d`, `R^q f_* F = 0` for `q > d` and `F` quasi-coherent: for coherent `F` stalkwise by
Stacks, Lemma 30.20.9 (02V7); for quasi-coherent `F`, over each affine open of `Y` the scheme `X` is
Noetherian, so `F` is there the filtered colimit of its coherent submodules (Lemma 30.10.4 (0GN6)),
and `R^q f_*` commutes with filtered colimits (Lemma 30.6.1 (07TB)). Prove `serre_affineness_criterion`:
a quasi-compact scheme `X` is affine iff `H¹(X, I) = 0` for every quasi-coherent ideal `I`, iff
`H^q(X, F) = 0` for all `q > 0` and quasi-coherent `F` (Stacks, Lemma 30.3.1 (01XF), p. 2585, for
"vanishing implies affine", Lemma 30.2.2 (01XB), p. 2584, for the converse; Lemma 30.3.2 (01XG) is
the quasi-separated variant with ideals of finite type, and Lemma 30.3.4 (0F83) the relative form for
quasi-compact morphisms of quasi-separated schemes). *Needs:* §0.3, §0.4; Tau Ceti `Scheme.Modules.Cohomology`,
`homologyCechComplexIsoCohomology`, `bijective_cohomologyBaseChange`; StableReduction Layer 2 (relative
ampleness); JacobianChallenge Layer C (finiteness and coherence for proper morphisms, Stacks 02O5–02O6).

**Checks.**
- For `S = ⨿_{n≥0} Spec k` and
  `X = ⨿_{n≥0} ℙⁿ_k → S`, the map is qcqs, but the sheaf restricting to
  `O(−n−1)` on component `n` has nonzero `Rⁿf_*` for every `n`.
  The base is not affine (nor quasi-compact), so the uniform assertion excludes it.
  The same disjoint-projective-space family in §2.19 has
  a right adjoint with cohomology in arbitrarily negative degrees.
- `H¹(ℙ¹_k, O(−2)) ≅ k` and `H⁰(ℙ¹_k, O(1))` has dimension `2`.
- For any ring `A` and flat `A`-algebra `B`, Tau Ceti's flat base change map for `ℙ¹_A` (separated,
  so with affine diagonal) and `O(−2)` in degree one is `B ⊗_A A ≅ B`, carrying `b ⊗ a` to `ab`, as
  `H¹(ℙ¹_A, O(−2)) ≅ A`; for `B = A` it is the identity under the tensor-unit identification, and
  for the zero algebra both sides are zero.
- On `Spec A` every quasi-coherent module is acyclic.
- `H¹(𝔸² ∖ {0}, O) ≠ 0`, so `𝔸² ∖ {0}` is not affine.

*Lean:* `QCoh.isAffine_of_H1_vanishing` (the direction of `serre_affineness_criterion` from the
vanishing of `H¹` of every quasi-coherent module to affineness). Citations of
*QCoh.higherDirectImage_vanishing* to §2.6 resolve to
`AlgebraicGeometry.Scheme.Hom.exists_subsingleton_cohomology_of_isAffine`.

### 2.7 Cohomology with supports and local cohomology

Define `sectionsWithSupport Z hZ F := ker(F(X) → F(X ∖ Z))` for `Z ⊆ X` with `hZ : IsClosed Z`, `supportedSubsheaf Z
F` (the sheaf `H_Z(F)` on `Z`), `cohomologyWithSupport Z F q := R^q Γ_Z(X, −)` applied to `F` with
its `O(X)`-module structure, and `localCohomologySheaf Z F q := R^q H_Z(F)` (Stacks, Section 20.21
(0A39)). API: `cohomologyWithSupport_zero`, `cohomologyWithSupport_univ` (`Z = X` gives `H^q`,
`Z = ∅` gives `0`), `rHZ_adjunction` (`RH_Z` is right adjoint to `i_*` on derived categories),
`localToGlobal` (the spectral sequence `H^p(Z, H^q_Z(K)) ⇒ H^{p+q}_Z(X, K)`),
`cohomologyWithSupport_pullback`. Prove `supports_localization_triangle`: for `Z ⊆ X` closed with
complement `U`, the distinguished triangle `RΓ_Z(X, K) → RΓ(X, K) → RΓ(U, K) →` and its long exact
sequence, and the excision isomorphism for `Z ⊆ V` open (Stacks, Lemmas 20.34.5–20.34.7 (0G6Y)).
Prove `localCohomology_colimit_ext_comparison`: for a Noetherian commutative ring `A`,
ideal `I`, arbitrary `A`-module `M` and `q : ℕ`, the pinned functor
`(localCohomology I q).obj M = colim_n Ext_A^q(A/I^n,M)` computes the right-derived
`I`-power-torsion functor. Construct this natural comparison using an injective resolution and
exactness of filtered colimits ([Stacks, Lemma 47.8.2, 0954](https://stacks.math.columbia.edu/tag/0954)), then identify derived torsion with
`RΓ_{V(I)}` (Lemma 47.10.1, [0955](https://stacks.math.columbia.edu/tag/0955)).
Prove `localCohomology_module_comparison`: for the same Noetherian `A`, `X = Spec A`,
`Z = V(I)` and `F = M~`, this bridge induces the natural `A`-linear isomorphism
`H^q_Z(X,F) ≅ (localCohomology I q).obj M` ([Stacks, Lemma 51.2.1, 0A6T](https://stacks.math.columbia.edu/tag/0A6T)).
The native colimit-of-Ext definition is retained. No comparison for arbitrary non-Noetherian
rings is asserted; finite generation of `I` alone does not identify the two derived functors.
Prove `localCohomology_degreeZero`: for any commutative ring, the canonical map from the native
degree-zero group to `M` (identify `Ext⁰(A/I^n, M)` with `Hom(A/I^n, M)` and evaluate at `1`,
compatibly along the filtered colimit) is injective with image the union of the annihilators
of powers of `I` in `M`; compare Stacks, Lemma 47.8.2 in its finitely generated regime.
Prove `localCohomology_flat_baseChange`: for a flat homomorphism `A → B` of Noetherian
commutative rings, arbitrary `M` and `q`, the canonical base-change map
`B ⊗_A H^q_I(M) → H^q_{IB}(B ⊗_A M)`, induced on each `Ext^q(A/I^n, M)` by `B ⊗_A −`, is an
isomorphism of `B`-modules for the native functors, compatibly with the
geometric comparison. Prove flat excision in the same regime when `A/I → B/IB` is an
isomorphism (Stacks, Lemmas 47.10.3, 47.9.7).
Prove `depth_localCohomology_vanishing`: for `A` Noetherian, `M` finite and `I` an ideal,
`H^q_I(M) = 0` when `(q : ℕ∞) < depth_I M`; `depth_localCohomology_nonvanishing` asserts
`H^d_I(M) ≠ 0` only for `d : ℕ` with `depth_I M = d`. The zero module has depth `⊤` and
all its native local-cohomology groups vanish (Stacks, Lemmas 47.11.1 (0AVZ), 47.11.3 (0BUW)).
The fppf counterpart, for abelian sheaves on the big fppf site, is §2.9a's
*Scheme.fppfCohomologyWithSupport*, the analogous construction on that site, built from Tau Ceti's
`Sheaf.relativeH'` rather than from `Γ_Z`.
*Needs:* §0.17, §2.1, §2.6; Mathlib `localCohomology` in
`Mathlib/Algebra/Homology/LocalCohomology.lean`; the comparison above connects the native functor to geometric support.

**Checks.**
- `H¹_X(X, F) = H¹(X, F)`; `H^q_∅ = 0`.
- For `X = 𝔸¹_k`, `Z = {0}`, `H¹_Z(X, O) ≅ k[t, t⁻¹]/k[t]` and
  `H⁰_Z(X, O) = 0`.
- `H⁰_Z(X, F)` is not `F(Z)`: for `𝔸¹ = Spec k[t]`, `Z = {0}`, `F = O`, the topological
  restriction has sections `Γ(Z, i⁻¹O) = O_{𝔸¹,0} = k[t]_{(t)}` and the closed subscheme has
  `Γ(Z, O_Z) = k[t]/(t) = k`, both nonzero, while `H⁰_Z = 0`, as no nonzero element of `k[t]` is
  killed by a power of `t`.
- For a DVR `R` and `I = m`, `H⁰_m(R) = 0` and `H¹_m(R) = K/R`.
- For
  `A = k[x_0,x_1,…]/(x_j^{j+2})` and `I = (x_0,x_1,…)`, `V(I) = Spec A`,
  geometric `H⁰ = A ≠ 0`, but native `H⁰_I(A) = 0` and `A` is not Noetherian.
  For any nonzero polynomial class and any `n`, a fresh variable of exponent bound greater
  than `n` gives a nonzero product with an element of `I^n`.
- The native Noetherian comparison gives
  `H⁰_m(R) = 0` and `H¹_m(R) ≅ K/R` for a DVR with fraction field `K`.
- Every degree of the zero module vanishes; there is no
  finite degree of nonvanishing, consistently with `depth_I 0 = ⊤`.

*Lean:* nothing of this subsection. The pins define `localCohomology` as a colimit of `Ext`
but give neither the evaluation map from its degree-zero group to `M` nor a base-change map on
`Ext`, so `localCohomology_degreeZero` and `localCohomology_flat_baseChange`, whose content is
that these canonical maps are isomorphisms, are specified in this README only; an isomorphism
merely asserted to exist is not stated in their place.

### 2.8 Cousin complexes

Supply a finite descending filtration `X = Z_0 ⊇ ⋯ ⊇ Z_{r+1} = ∅` by closed
subschemes; extend it by empty terms. The constructor records closedness, inclusions,
`Z_0 = X` and eventual emptiness. Define `relativeSupportCohomology Z i F k` as the
`k`-th derived sheaf of `U ↦ Γ_{Z_i ∖ Z_{i+1}}(U ∖ Z_{i+1}, F)` and
`cousinComplex Z F` with degree `i` equal to `relativeSupportCohomology Z i F i`.
The boundary maps of the support exact sequences give `cousinComplex_d_comp_d` and
an augmentation `F → Cous_Z(F)`. Prove `cousinComplex_isQuasicoherent` for `X`
Noetherian and `F` quasi-coherent, and `cousinComplex_trivial` for `Z_1 = ∅`
(Boxer–Calegari–Gee–Pilloni, §3.9.5, printed pp. 63–64).
Prove `relativeSupportCohomology_concentration` and `kempf_cousin_resolution` for
`X` Noetherian, the supplied closed filtration satisfying `codim_X Z_i ≥ i` and
**affine morphisms** `Z_i ∖ Z_{i+1} → X`, and `F` a maximal Cohen–Macaulay coherent
sheaf: the relative support sheaves vanish in degrees different from `i`, and the
augmentation is a quasi-isomorphism ([BCGP, Theorem 3.9.6](https://www.math.uchicago.edu/~fcale/papers/surfaces.pdf),
printed p. 64; its proof cites Kempf 1978, Theorem 10.9, with Kempf's notion, p. 358, of a sheaf
locally Cohen–Macaulay with respect to a filtration, which it describes as the Cousin complex
resolving the sheaf). Here maximal means depth equal to the dimension of the ambient local
ring at each point where the stalk is nonzero. Write `U_i = X ∖ Z_i`, `j_i : U_i → X` and
`S_i = Z_i ∖ Z_{i+1}`, a closed subscheme of `U_{i+1}`. The vanishing below `i` uses the depth.
Every point `x` of `Z_i` has `dim O_{X,x} ≥ i`, so `depth F_x ≥ i` wherever `F_x ≠ 0`, `F` being
maximal Cohen–Macaulay. So on an affine open `Spec A`
where `Z_i = V(I)` and `F = M~`, every `p ∈ V(I)` has `H^k_{pA_p}(M_p) = 0` for `k < i` (§2.7
`depth_localCohomology_vanishing`; Stacks, Lemma 47.11.1 (0AVZ)), hence `H^k_I(M) = 0` for
`k < i` (Stacks, Lemma 51.2.6 (0DWV), part (1) with `I′ = A`). These groups of the affine opens
generate the sheaf `H^k_{Z_i}(F)` (§2.7 `localCohomology_module_comparison`), which therefore
vanishes for `k < i`. In the support sequence
`H^k_{Z_i}(F) → H^k_{Z_i/Z_{i+1}}(F) → H^{k+1}_{Z_{i+1}}(F)` the last term vanishes by the same
argument for `Z_{i+1}`, so `H^k_{Z_i/Z_{i+1}}(F) = 0` for `k < i`. The vanishing above `i` holds
for every quasi-coherent `F` and uses the affine strata. As `S_i → X` is affine,
`H^m_{Z_i/Z_{i+1}}(F) = j_{i+1,*} H^m_{S_i}(F|_{U_{i+1}})` (BCGP, equation (3.9.8), p. 64).
For `i = 0` this is zero when `m > 0`, since `S_0 = U_1`. For `i ≥ 1` and `m ≥ 2` it is
`j_{i+1,*} R^{m−1}k_*(F|_{U_i})` for the inclusion `k : U_i → U_{i+1}` (§2.7
`supports_localization_triangle` on the opens of `U_{i+1}`). This vanishes for `m − 1 ≥ i` by the
claim that `R^n j_{i,*} F = 0` for `n ≥ i`, applied to `U_{i+1}` with the traces of
`Z_0, …, Z_i`. That is a Noetherian scheme with a filtration of the same kind (its affine opens
are affine opens of `X`), and its `j_i` is `k`. The claim holds by induction on `i` over all such
schemes: `U_0 = ∅`, and pushing the support triangle of `S_i ⊆ U_{i+1}` forward along `j_{i+1}`
gives the exact sequence `H^m_{Z_i/Z_{i+1}}(F) → R^m j_{i+1,*} F → R^m j_{i,*} F`, whose outer
terms vanish for `m ≥ i + 1`. Given the concentration, the augmentation is a quasi-isomorphism.
Filter an injective resolution of `F` by its subcomplexes of sections supported in the `Z_p`.
The spectral sequence of this finite filtration has `E_1^{p,q} = H^{p+q}_{Z_p/Z_{p+1}}(F)` and
abuts to `F` in degree `0`. Concentration leaves only the row `q = 0`, which is the Cousin
complex with its differential. Affineness alone does not imply degree concentration (the
embedded-point Check), and a Cousin complex can resolve `F` without it (the `𝔸²` Check). The
target `relativeSupportCohomology_eq_zero_of_affine` is the vanishing consequence with all these
hypotheses.
Prove `cousinComplex_acyclic` with the additional hypothesis that each stratum is
itself affine (BCGP, Remark 3.9.7, p. 64); global sections then compute `RΓ(X,F)`.
These inputs are chosen closed filtrations, not the sets of all points of codimension
at least `i`. On `𝔸¹` the latter set for `i = 1` is dense and proper and cannot be
passed to this constructor. *Needs:* §0.18; §2.6 (higher direct images along affine morphisms
and filtered colimits, behind (3.9.8)); §2.7, including its Noetherian comparison, its
localization triangle and its depth vanishing.

**Checks.**
- For `Z_0 = X`, `Z_1 = ∅` the augmentation is an isomorphism.
- For `X = Spec R` of a DVR and `Z_1` the closed point, `Cous(O_X)` is `K → K/R`
  and the augmentation is a resolution of `R`. Degree concentration reads: the diagonal terms are
  `H⁰_{Z_0/Z_1}(O) = K` and `H¹_{Z_1}(O) = K/R`, and the off-diagonal terms
  `H¹_{Z_0/Z_1}(O) = R¹j_* O_η` (for `j` the inclusion of the generic point `η`) and
  `H⁰_{Z_1}(O)` (the `ϖ`-power torsion of `R`) are both zero.
- For `R = k[x, y]_{(x,y)}` with `Z_1 = V(x)` and `Z_2` the closed point, `codim Z_i = i`, and
  the strata `Spec R[1/x]`, the generic point of `V(x)` and the closed point are affine over
  `Spec R`. Each off-diagonal term vanishes by one step of the route. `H^m_{Z_0/Z_1}(O) = 0` for
  `m ≥ 1`, since `S_0 = U_1`. `H⁰_{Z_1/Z_2}(O) = 0`, since `R_{(x)}` has depth `1`.
  `H^m_{Z_1/Z_2}(O)` for `m ≥ 2` is `j_{2,*} R^{m−1}k_* O` for `k : Spec R[1/x] → U_2`, and it is
  zero because `k` is affine (on each affine open it is the principal open `D(x)`).
  `H^m_𝔪(R) = 0` for `m ≠ 2`, since `R` has depth and dimension `2`.
- On `𝔸²_k` with `Z_1` the origin and `Z_2 = ∅` the codimension and Cohen–Macaulay hypotheses
  hold, but the stratum `𝔸² ∖ {0} → 𝔸²` is not affine. Here `Cous(O)` is `O → 0`, because
  `j_* O_{𝔸² ∖ {0}} = O` and `H¹_{Z_1}(O) = 0` (depth `2`), so it resolves `O`. Yet
  `H¹_{Z_0/Z_1}(O) = R¹j_* O_{𝔸² ∖ {0}}` has global sections `H¹(𝔸² ∖ {0}, O)`, the span of the
  `x^{−a} y^{−b}` with `a, b ≥ 1`, which is nonzero. A Cousin complex that resolves `F` therefore
  does not give degree concentration, and the vanishing above `i` needs the affine strata.
- For `X = Spec k[x, y]/(xy, y²)` (embedded point) with `Z_1` the
  origin, the augmentation is not a quasi-isomorphism. The strata `Spec k[x, x⁻¹]` and the origin
  are affine and `codim Z_1 = 1`, but the depth at the origin is `0`. The kernel of the
  augmentation `O → H⁰_{Z_0/Z_1}(O) = k[x, x⁻¹]~` is the off-diagonal term `H⁰_{Z_1}(O) = k·y`.
- Over an infinite algebraically closed field,
  the codimension-one points of `𝔸¹` are exactly its closed points; their set is dense,
  proper, and not closed.
- The chosen closed filtration
  `𝔸¹ ⊇ V(t) ⊇ ∅` meets the theorem's hypotheses. Its two terms are
  `k[t,t⁻¹]~ → (k[t,t⁻¹]/k[t])~`, the differential is the quotient map, and the
  augmentation is the inclusion of `k[t]~`.
- The preceding trivial, DVR and embedded-point computations apply to the constructor
  with explicit closedness, descent, initial-term and finite-length witnesses.

### 2.9 Big-site sheaves of quasi-coherent modules and the sheaves `𝔾_a`, `𝔾_m`, `μ_n`

Define `bigSheaf F` for a quasi-coherent `O_S`-module `F`: the **module** `F^a : (T, h) ↦ Γ(T, h^* F)` over
`bigStructureSheaf S : (T, h) ↦ Γ(T, O_T)` on the big fpqc site over `S`, with the natural
`Γ(T,O_T)`-action. Its carrier is Mathlib's `SheafOfModules (bigStructureSheaf S)`.
`bigSheafFunctor` sends quasi-coherent modules and their O-linear maps to this module category;
`bigSheaf F` is its value on `F`. The underlying abelian sheaf is obtained with
`SheafOfModules.toSheaf` and supplies the cohomology coefficients. The same construction is a
sheaf on every coarser topology, with `bigSheaf_obj`, `bigSheaf_isSheaf`
(for Zariski, étale, fppf, fpqc), `bigSheaf_rightExact` (right exact sequences go to right exact sequences
of sheaves), `bigSheaf_exact_of_flat_quotient` (a short exact sequence stays exact
when its quotient is flat over `O_S`, so pullback to every test scheme stays exact), `bigSheaf_pullback` (restriction along `S' → S` is
`(g^* F)^a`), `bigSheaf_structureSheaf` (`(O_S)^a` is the unit module; its underlying abelian sheaf is `𝔾_a`, with the structure-sheaf ring operations), `bigSheaf_fullyFaithful` (bijections on **O-linear** Hom sets;
[Stacks, Lemma 35.8.8](https://stacks.math.columbia.edu/tag/0GN7); fpqc descent of sections is
Lemma 35.8.1, and the same O-linear Hom comparison applies to the fpqc carrier). The ring sheaf
`bigStructureSheaf S` and the sheaves of abelian groups `Ga S` (`T ↦ Γ(T, O_T)`), `Gm S`
(`T ↦ Γ(T, O_T)^×`, written additively) and `mu S n` (`T ↦ {t ∈ Γ(T, O)^× : t^n = 1}`) on the big
fpqc site over `S` are Tau Ceti's (`TauCeti/AlgebraicGeometry/Sites/Big/StructureSheaf.lean`, namespace
`AlgebraicGeometry.Scheme`: `:84`, `:103`, `:126`, `:202`), with `bigStructureSheaf_obj` (`:88`),
`bigStructureSheaf_map` (`:92`), `bigStructureSheafObjSpecIso` (`:96`), `Ga_obj` (`:116`), `Gm_obj`
(`:139`), `powHom S n` (`:148`), `muToGm S n` (`:217`), `isLimitMuKernelFork` (`:230`,
`μ_n = ker(n : 𝔾_m → 𝔾_m)`) and `isZero_mu_one` (`:236`, `μ_1 = 0`). Define their restrictions
`GmEtale X`, `muEtale X n` to the small étale site (Stacks, Section 59.28 (03PK)), with
`Gm_restrict_small`.
The downstream finite-module twist construction consumes `muEtale` for invertible order.
`μ_n` here
is defined for every `n`, as a subsheaf of `𝔾_m` on the fppf site; it is representable by
`Spec_S O_S[t]/(t^n − 1)` and is not étale when `n` is not invertible. Citations of *mu_eq_ker_pow*
to §2.9 resolve to `AlgebraicGeometry.Scheme.isLimitMuKernelFork`. *Needs:* §0.4; Tau Ceti
`TauCeti/AlgebraicGeometry/Sites/Big/StructureSheaf.lean`; Mathlib `fpqcTopology`, `Over`,
`rootsOfUnity`.

**Checks.**
- evaluation at `Spec k` over itself is the ring `k`.
- Over `Spec k`, evaluation at `Spec k[t]` is `k[t]`.
- evaluation at the empty test scheme is the zero ring.
- The zero quasi-coherent module gives the zero big module.
- `O_S` gives the unit big module.
- The induced O-linear Hom map is bijective.
- Over `F_p`, Frobenius is natural and additive on
  every test algebra, hence acts on the underlying `G_a`. On `F_p[t]` it is not linear over
  `F_p[t]`: it fixes `1` but sends `t` to `t^p ≠ t`. Thus this endomorphism does not lift to a
  morphism of big structure-sheaf modules.
- On `Spec k[t]`, multiplication by `t` is injective
  on `O_S`, but pullback to `t = 0` is the zero map `k → k`. Its quotient
  `k[t]/(t)` is not flat; the left-exact assertion is therefore unavailable.
  Right exactness still gives `k → k → k → 0`, with maps zero and identity.
- `0^a = 0`; for `S = Spec k`, `F = O_S`,
  `F^a(Spec L) = L`; restriction to the small Zariski site gives
  back `F`; `O^a(Spec ℚ(i)) = ℚ(i)`, not the topological
  inverse image's `ℚ`.
- `μ_1 = 0`; `𝔾_m(Spec ℚ) = ℚ^×` and `μ_2(Spec ℚ) = {±1}`.
- Over `S = Spec 𝔽_p`, `μ_p` has trivial sections on every reduced
  `S`-scheme and nonzero sections on `Spec 𝔽_p[ε]/(ε^p)`, so it is not the constant sheaf `0` and
  not étale.

### 2.9a Cohomology on the big fppf site and fppf cohomology with supports

**The coefficient universe.** For `S : Scheme.{u}`, the big fppf site `Scheme.fppfTopology.over S`
(Mathlib's `GrothendieckTopology.over` on `Over S`) has objects in `Type (u+1)` and morphisms in
`Type u`. Sheafification of presheaves valued in `AddCommGrpCat.{u}` on it is not available at the
pins (the plus construction takes colimits over covering sieves, which have size `u + 1`;
`HasSheafify Scheme.fppfTopology AddCommGrpCat.{u}` does not synthesize), while for
`AddCommGrpCat.{u+1}` it is, and `Sheaf (Scheme.fppfTopology.over S) AddCommGrpCat.{u+1}` is
Grothendieck abelian by Mathlib's `Sheaf.isGrothendieckAbelian_of_essentiallySmall`
(`Scheme.{u}` is `EssentiallySmall.{u+1}`), so it has `HasExt.{u+1}`. Abelian sheaves on the big
fppf site take values in `AddCommGrpCat.{u+1}`. Define *Scheme.fppfSheafLift* `S`, from
`Sheaf (Scheme.fpqcTopology.over S) AddCommGrpCat.{u}` to
`Sheaf (Scheme.fppfTopology.over S) AddCommGrpCat.{u+1}`: restriction to the coarser fppf
topology (`AlgebraicGeometry.Scheme.fppfTopology_le_fpqcTopology`) followed by Mathlib's
`sheafCompose _ AddCommGrpCat.uliftFunctor.{u+1}`, the lift Mathlib's `Scheme.EllAdicCohomology`
uses, with its form on `AddCommGrpCat.{u}`-valued fppf sheaves. It is fully faithful and left exact.
It carries a short exact sequence of fpqc sheaves to a short exact sequence of fppf sheaves when the
epimorphism is fppf-locally surjective, as for the Kummer sequence of §2.11, whose `n`-th power map
is finite locally free and surjective; it does not preserve epimorphisms in general (see the
Checks).
Applied to §2.9's `Ga S`, `Gm S`, `mu S n` and to the abelian sheaf underlying `bigSheaf F`
(Tau Ceti's `TauCeti/AlgebraicGeometry/Sites/Big/StructureSheaf.lean`), it gives the coefficients
of every fppf cohomology group in this roadmap.

**The coefficient universe of relative cohomology.** Tau Ceti's
`TauCeti.CategoryTheory.freeYonedaSheafFunctor`
(`TauCeti/CategoryTheory/Sites/SheafCohomology/FreeYoneda.lean:68`), `relativeFreeYonedaSheaf` and
`CategoryTheory.Sheaf.relativeH'` (`TauCeti/CategoryTheory/Sites/SheafCohomology/Relative.lean:265`)
take coefficients in `AddCommGrpCat.{v}` for the morphism universe `v` of the site and assume
`HasSheafify J AddCommGrpCat.{v}`, so they do not apply to the big fppf site. Generalize them, with
their API (`relativeH'.zeroEquiv`, `toH'`, `δ`, `exact_toH'_cohomologyPresheaf_map`,
`exact_cohomologyPresheaf_map_δ`, `exact_δ_toH'`, `map`, `mapAddEquiv`,
`isIso_relativeFreeYonedaSheafMap_iff`, `tripleδ` and the exactness of the triple sequence), to
coefficients in `AddCommGrpCat.{max v w}` under `HasSheafify J AddCommGrpCat.{max v w}`, with
Mathlib's `uliftYoneda.{w}` in place of `yoneda`; the absolute group `Hⁿ(V, F)` in `toH'` and `δ`
becomes `Ext` out of the free sheaf on `uliftYoneda.{w}.obj V`. The existing declarations are the
case `w = v`, through the identification of `uliftYoneda.{v}` with `yoneda`. The proofs use only
exactness of sheafification and the Yoneda description of morphisms out of a free sheaf, which hold
at every coefficient universe with sheafification.

**fppf cohomology.** For `F : Sheaf (Scheme.fppfTopology.over S) AddCommGrpCat.{u+1}`,
`T : Over S` and `n : ℕ`, define *Scheme.fppfCohomology* `F T n` as `Extⁿ(ℤ_T, F)` in universe
`u + 1`, `ℤ_T` the sheafified free abelian sheaf on `uliftYoneda.{u+1}.obj T` (the generalized
absolute group at `w = u + 1`). Prove: *fppfCohomology_zero*, `H⁰` is the group of sections
`F(T)`, naturally in `F` and `T` (the generalization of Tau Ceti's
`TauCeti.CategoryTheory.cohomologyZeroSectionsEquiv`); *fppfCohomologyIsoH*, the group is Mathlib's
`Sheaf.H` of the restriction of `F` to the slice site over `T`, so for `T = 𝟙 S` it is
`Sheaf.H F n` (the generalization of Tau Ceti's `Sheaf.cohomologyPresheafObjIsoOverH`, §2.5);
contravariant functoriality in `T` and the long exact sequence of a short exact sequence of
coefficient sheaves, from Mathlib's `Ext` sequences; independence of the base: for `g : S' ⟶ S` and
`T` over `S'`, the group of the restriction of `F` along `Over.map g` at `T` is the group of `F` at
`(Over.map g).obj T`. Write `Hⁿ_fppf(T, F)`.

**Comparison with the affine fppf site.** For `S = Spec R`, Tau Ceti's
`TauCeti.CommAlgCat.fppfTopology R` on `(CommAlgCat R)ᵒᵖ` is induced along Mathlib's `algSpec`
(`TauCeti/Algebra/Category/CommAlgCat/Fppf.lean:61`), and `algSpec` is a dense subsite by Mathlib's
instance for a topology induced along a cover-dense, locally full and locally faithful functor
(`Mathlib/CategoryTheory/Sites/DenseSubsite/InducedTopology.lean:133`), with Tau Ceti's
`TauCeti.CommAlgCat.isCoverDense_algSpec` (`Fppf.lean:99`) and Mathlib's `algSpec.fullyFaithful`.
Define *CommAlgCat.fppfSheafEquiv* `R`, the equivalence of `AddCommGrpCat.{u+1}`-valued sheaves on the
two sites given by Mathlib's `Functor.IsDenseSubsite.sheafEquiv` (the limits it requires exist in
`AddCommGrpCat.{u+1}`). Prove *fppfCohomology_algSpec*: for an `R`-algebra `A`, `Hⁿ_fppf` at
`algSpec A` of a sheaf is `Extⁿ` on the affine site from the free sheaf on `A` to its restriction,
naturally in `A` and the sheaf, because restriction along the fully faithful `algSpec` sends
`ℤ_{algSpec A}` to the free sheaf on `A`.

**Cohomology with supports.** For `T : Over S` and a closed `Z ⊆ T.left` with open complement
`U`, let `i_Z : Over.mk (U.ι ≫ T.hom) ⟶ T` be the inclusion, a monomorphism. Define
*Scheme.fppfCohomologyWithSupport* `F T Z n := F.relativeH' i_Z n` (generalized, at `w = u + 1`);
write `Hⁿ_Z(T, F)`. Prove:

- *fppfCohomologyWithSupport_zero*: `H⁰_Z(T, F) ≅ ker(F(T) → F(U))`, naturally in `F`
  (`relativeH'.zeroEquiv`);
- the long exact sequence
  `⋯ → Hⁿ_Z(T, F) → Hⁿ_fppf(T, F) → Hⁿ_fppf(U, F) → Hⁿ⁺¹_Z(T, F) → ⋯`
  (`relativeH'.toH'`, `δ` and the three exactness theorems), natural in `F`, and in the pair along
  `f : T' ⟶ T` over `S` with `f⁻¹ Z ⊆ Z'` (`relativeH'.map`);
- for closed `Z' ⊆ Z`, the long exact sequence of the triple
  `⋯ → Hⁿ_{Z'}(T, F) → Hⁿ_Z(T, F) → Hⁿ_{Z ∖ Z'}(T ∖ Z', F) → Hⁿ⁺¹_{Z'}(T, F) → ⋯`
  (`relativeH'.tripleδ`);
- *fppfCohomologyWithSupport_empty* (`Z = ∅` gives `0`, `relativeH'.subsingleton_of_isIso`) and
  *fppfCohomologyWithSupport_univ* (`Z = T.left` gives `Hⁿ_fppf(T, F)`: the free sheaf on the empty
  scheme is zero, since the empty family covers it);
- *fppfCohomologyWithSupport_excision*: for an open `V ⊆ T.left` containing `Z`,
  `Hⁿ_Z(T, F) ≅ Hⁿ_Z(V, F)` (`relativeH'.mapAddEquiv`, with
  `isIso_relativeFreeYonedaSheafMap_iff` checked by gluing sections along the Zariski cover
  `{U, V}` of `T.left`), the fppf form of §2.7's excision for `Z ⊆ V` open.

Étale excision, the local-to-global spectral sequence, Mayer–Vietoris, finite flat descent and the
comparisons of fppf cohomology with supports with étale cohomology with supports, with §2.7 and with
Mathlib's `localCohomology` are PurityForFlatCohomology's (its §0.2).

*Needs:* §2.5, §2.9; Tau Ceti `TauCeti/CategoryTheory/Sites/SheafCohomology/{FreeYoneda,Relative,Over}.lean`,
`TauCeti.CommAlgCat.fppfTopology`, `isCoverDense_algSpec`,
`TauCeti/AlgebraicGeometry/Sites/Big/StructureSheaf.lean`; Mathlib `Scheme.fppfTopology`,
`AlgebraicGeometry.Scheme.fppfTopology_le_fpqcTopology`, `GrothendieckTopology.over`, `uliftYoneda`,
`AddCommGrpCat.uliftFunctor`, `sheafCompose`, `Sheaf.H`,
`Sheaf.isGrothendieckAbelian_of_essentiallySmall`, `Functor.IsDenseSubsite`,
`Functor.IsDenseSubsite.sheafEquiv`, `algSpec`, `algSpec.fullyFaithful`.

**Checks.**
- Over a field `k`, `H⁰_fppf(𝔸¹_k, lift 𝔾_a) = ULift k[t]`, and every `Hⁿ_fppf(∅, F)` vanishes.
- `H⁰_Z(T, F)` is not `F(Z)`: for `T = 𝔸¹_k`, `Z = {0}` and `F = lift 𝔾_a`,
  `H⁰_Z = ker(k[t] → k[t, t⁻¹]) = 0`, while the closed subscheme `Spec k` has `𝔾_a`-sections `k`.
- Supports depend only on the closed set: for `T = Spec k[ε]/(ε²)` and `Z` its closed point,
  `U = ∅`, so `H⁰_Z(T, lift 𝔾_a) = k[ε]/(ε²)`, not `k`.
- Over `𝔽_p`, for `T = Spec 𝔽_p[t]/(tᵖ)` and `Z = T`, `H⁰_Z(T, lift μ_p) = 1 + (t)`, of order
  `p^{p−1}`, although `μ_p` has no nontrivial sections on reduced test schemes over `𝔽_p`.
- For `T = 𝔸¹_k`, `Z = {0}` and `F = lift 𝔾_m`, `H⁰_Z = 0`, and the long exact sequence gives an
  injection `ℤ ≅ k[t, t⁻¹]^×/k^× → H¹_Z(T, F)`, `n ↦` the class of `tⁿ`; it is bijective by §2.11's
  `hilbert90`, since `Pic(𝔸¹_k) = 0`.
- For the zero algebra, the affine-site group is zero in every degree, matching
  `Hⁿ_fppf(∅, F) = 0` under *fppfCohomology_algSpec*.
- The lift does not preserve epimorphisms. Over a field `k`, the map `Spec k[ℚ] → 𝔾_m` dual to
  `ℤ ⊂ ℚ` is affine and faithfully flat (`k[ℚ]` is free over `k[t, t⁻¹]`), so it is an epimorphism of
  fpqc sheaves. It is not one of fppf sheaves: an fppf-local lift of `t` would give, for every `n`,
  an `n`-th root of `t` in one finite extension `L` of `k(t)`, while the normalized valuation of `t`
  at a place of `L` over `t = 0` is a positive integer at most `[L : k(t)]`.

### 2.10 Comparison morphisms between the topologies of a scheme

Define the morphisms of topoi `epsilonFppfEtale X` (big fppf to big étale over `X`), `aX` (big fppf
sheaves to `Sh(X_ét)`, with `a_X^{-1} F (T) = Γ(T_ét, F|_T)`), `etaleToNisnevich X`
(`Sh(X_ét) → Sh(X_Nis)`), `nisnevichToZariski X` (`Sh(X_Nis) → Sh(X_Zar)`), through their exact
inverse-image functors, with `comparison_comp` (coherent composition), `comparison_baseChange`
(compatibility with the morphisms induced by `Y → X`), `aX_inverseImage_obj` (Stacks, Lemmas
59.100.1–59.100.2 (0DDK)). Prove `quasiCoherent_topology_comparison`: for `F` quasi-coherent,
`H^q(X_Zar, F) = H^q(X_ét, F^a) = H^q(X_fppf, F^a)`, the last on the big fppf site (Tau Ceti's
`Scheme.Modules.Cohomology` is the Zariski term) (Stacks, Proposition 35.9.3 (03DW)). Prove
`etale_pullback_fppf_comparison`: for an abelian sheaf `F` on `X_ét`, `H^q(X_ét, F) = H^q_fppf(X, a_X^{-1} F)` (Stacks, Lemmas 59.100.5–59.100.8 (0DDK)). Prove `smoothGroup_fppf_etale_comparison`:
for a smooth commutative group scheme `G` over `X`, `H^q(X_ét, G) = H^q(X_fppf, G)` (Grothendieck
Brauer III, Théorème 11.7, which Česnavičius 2018, Remark 2.7, applies with `𝔾_m` coefficients; for
`G` affine, Česnavičius–Scholze 2019, Theorem 5.2.6, (5.2.6.2)). In these three statements,
`H^q(X_fppf, −)` and `H^q_fppf(X, −)` are §2.9a's *Scheme.fppfCohomology* at `X` over itself,
applied to the coefficient lifted by *Scheme.fppfSheafLift*, and `epsilonFppfEtale` is defined on
sheaves in `AddCommGrpCat.{u+1}` on both big sites. *Needs:* §2.1, §2.6, §2.9, §2.9a, §2.12;
Mathlib `etaleTopology`, `fppfTopology`, `Opens.grothendieckTopology`.

**Checks.**
- The étale-to-étale comparison is the identity.
- `a_X^{-1}` of the constant sheaf `ℤ/2` is the constant fppf sheaf `ℤ/2`.
- For `X = Spec ℝ`, `H¹_Zar(X, μ_2) = 0` while `H¹_ét(X, μ_2) ≅ ℝ^×/ℝ^{×2} ≅ ℤ/2`.
- Over `Spec 𝔽_p[t, t⁻¹]`, `H¹_fppf(X, μ_p) ≅ ℤ/p` while `H¹_ét(X, μ_p) = 0`: the fppf
  group is `Γ(X, O)^×/p` by the Kummer sequence (§2.11) while the étale sheaf `μ_p` has trivial
  sections on reduced schemes.

**The étale and pro-étale sites.** Define *Scheme.toProEt* `X : X.Etale ⥤ X.ProEt`, the inclusion
of étale `X`-schemes among weakly étale ones (Mathlib's `MorphismProperty.Over.changeProp` along
`etale_le_weaklyEtale`). Prove *Scheme.toProEt_isContinuous* for `Scheme.smallEtaleTopology X` and
Mathlib's `Scheme.ProEt.topology X`, and *Scheme.toProEt_preservesFiniteLimits*; together they give
the morphism of sites `ν : X_proét → X_ét`. Mathlib's pro-étale sheaves live in universe `u + 1`:
for a coefficient category `A` with `Category.{u+1} A` define *Scheme.proetalePushforward* `X A`,
`ν_*`, as Mathlib's `Functor.sheafPushforwardContinuous` of `toProEt X`, its left adjoint
*Scheme.proetalePullback* `X A`, `ν^*`, as Mathlib's `Functor.sheafPullback` when `A` has colimits of
size `u + 1` and `HasWeakSheafify (Scheme.ProEt.topology X) A`, the adjunction
*Scheme.proetaleAdjunction* `X A : ν^* ⊣ ν_*`, and prove
*Scheme.preservesFiniteLimits_proetalePullback* for Grothendieck abelian `A`. The change of
coefficient universe happens once: for a ring `Λ : Type u`, define *Scheme.proetaleComparison* `X Λ
: Sheaf (Scheme.smallEtaleTopology X) (ModuleCat.{u} Λ) ⥤ Sheaf (Scheme.ProEt.topology X)
(ModuleCat.{u+1} Λ)`, Mathlib's `sheafCompose` with `ModuleCat.uliftFunctor` followed by `ν^*`, and
its abelian-group form with `AddCommGrpCat.uliftFunctor`, the lift Mathlib's
`Scheme.EllAdicCohomology` uses. Every comparison between étale data in universe `u` and pro-étale
data factors through it. Prove *Scheme.proetaleComparison_fullyFaithful*: the comparison is fully
faithful, as are its forms for sheaves of sets and of abelian groups, and for a weakly étale affine
`U = lim U_i` with affine étale `U_i` the value of `ν^* F` on `U` is `colim F(U_i)` (Bhatt–Scholze
2014, §5.1). `ν` is natural in `X`: for `f : X → Y`, *Scheme.toProEt_baseChange* identifies
`toProEt` after §0.23a's `smallEtaleBaseChange f` with the pro-étale base change after `toProEt`, and
`comparison_comp` above includes `ν`. Étale sheaves and their cohomology live on Mathlib's small
étale site throughout; Mathlib's big étale topology enters only as the intermediate step
`epsilonFppfEtale` of the fppf comparisons above, whose statements end on `X_ét`. *Needs:* §0.23a,
§2.1; Mathlib `Scheme.ProEt`, `Scheme.ProEt.topology`, `MorphismProperty.Over.changeProp`,
`etale_le_weaklyEtale`, `Functor.sheafPushforwardContinuous`, `Functor.sheafPullback`,
`sheafCompose`, `ModuleCat.uliftFunctor`, `AddCommGrpCat.uliftFunctor`, `Scheme.EllAdicCohomology`.

**Checks.**
- `toProEt X` sends an étale `V → X` to the same morphism, weakly étale by `etale_le_weaklyEtale`
  (Mathlib's `MorphismProperty.Over.changeProp_obj_left` and
  `MorphismProperty.Over.changeProp_obj_hom`).
- The comparison sends the constant sheaf `ℤ/n` to the constant pro-étale sheaf `ℤ/n` in universe
  `u + 1`.
- For `X = Spec k`, `k` algebraically closed, the counit `ν^*ν_* F → F` is not an isomorphism for
  `F` Mathlib's `Scheme.ellAdicSheaf ℓ` lifted to universe `u + 1`: on the weakly étale `Spec` of the
  locally constant `k`-valued functions on the profinite set `ℤ_ℓ`, its source consists of the
  locally constant maps to `ℤ_ℓ` and its target of the continuous ones, so `ν^*` does not commute
  with the inverse limit `ℤ_ℓ = lim ℤ/ℓⁿ`.
- For the empty scheme both sites have only empty objects and every sheaf category is a point.

### 2.11 Hilbert 90, the Kummer and Artin–Schreier sequences, finite pushforward

Prove `hilbert90`: for every scheme `X`, `H¹(X_ét, 𝔾_m) ≅ Pic(X)`, Tau Ceti's `LineBundleClass X`
as a group, and `H¹(X_Zar, 𝔾_m) = H¹(X_ét, 𝔾_m) = H¹(X_fppf, 𝔾_m)` (Stacks, Theorem 59.24.1 (03P8)).
This is the single statement of "the Picard group as `H¹` of the units"; Layer 3's Picard theory
and §1.15's `picEquiv` cite it. Prove `fppf_kummer_sequence`: for every integer `n ≥ 1`, the sequence
`1 → μ_n → 𝔾_m → 𝔾_m → 1` (`n`-th power) is exact on the big fppf site of every scheme, giving
`0 → Γ(X, O)^×/n → H¹_fppf(X, μ_n) → Pic(X)[n] → 0` and `0 → Pic(X)/n → H²_fppf(X, μ_n) → Br′(X)[n]
→ 0` through `hilbert90` and §2.22's `Br′` (fppf exactness for every `n`: Stacks, Lemma 59.28.3
(040N), which fails on the étale, smooth and Zariski sites in general, Remark 59.28.4 (040O);
`H¹_fppf(X, μ_n)` as pairs of a line bundle and a trivialisation of its `n`-th power: Lemma 59.28.5
(040Q); all in Section 59.28 (03PK)); for `n` invertible on `X` the sequence is already exact on the
étale site (Lemma 59.28.1 (03PL)), and the two agree through §2.10's comparison. Both Kummer
statements are owned here and exported with §2.9's `muEtale` to the downstream twist theory. Prove
`artinSchreier_sequence`: in characteristic `p` the sequence `0 → ℤ/p → 𝔾_a → 𝔾_a → 0`
(`x ↦ x^p − x`) is exact on `X_ét` (Stacks, Section 59.63 (0A3J)), giving `H^q(X_ét, ℤ/p) = 0` for
`q ≥ 2` and `X` affine, and the bound `H^q(X_ét, ℤ/p) = 0` for `q ≥ d + 2` for `X` quasi-compact and
quasi-separated of dimension `d` in characteristic `p`, that is `p`-cohomological dimension at most
`d + 1` for the constant sheaf (Lemma 59.63.1 (0A3K)). Prove `finite_pushforward_exact`: for
`f : X → Y` finite,
`f_*` is exact on abelian sheaves on the small étale sites and `R^q f_* = 0` for `q > 0`; for `f`
integral, `f_*` commutes with arbitrary base change (Stacks, Lemma 59.55.1, Proposition 59.55.2,
Lemmas 59.55.3–59.55.4 (03QN)); the pushforward along a morphism of small étale sites is the site
functor owned by §2.1. Its coefficient-specific extensions are downstream consumers of this
exactness theorem after forgetting module coefficients to abelian sheaves. `fppf_kummer_sequence`
and the fppf clause of `hilbert90` are on §2.9a's carrier. *Needs:* §2.1,
§2.9, §2.9a, §2.10; Tau Ceti `LineBundleClass`.

**Checks.**
- For `X = Spec A`, `H¹(X_ét, 𝔾_m) ≅ CommRing.Pic A`.
- `H¹(ℙ¹_k, 𝔾_m) ≅ ℤ`.
- `H¹_fppf(Spec K, μ_n) = K^×/K^{×n}` for every field and every `n`, including
  `n = p` in characteristic `p` (where the étale group is `0`).
- For `n = 1` the sequence reads `1 → 0 → 𝔾_m = 𝔾_m → 1`.
- `H¹(Spec k, ℤ/p) = k/(x^p − x)k`.
- For `i : Spec k → 𝔸¹_k`, `i_*` is exact and
  `H^q(𝔸¹, i_* F) = H^q(Spec k, F)`.

*Lean:* `Etale.constZMod` (the constant étale sheaf `ℤ/p`), `Etale.artinSchreier_vanishing` (the
vanishing of `H^q(X_ét, ℤ/p)` for `q ≥ 2` on affine `X` of characteristic `p`, from
`artinSchreier_sequence`).

### 2.12 Nisnevich coverings and the Nisnevich topology

Define `IsNisnevichCovering f` for a family of étale morphisms `{p_i : U_i → X}`: for every `x ∈ X`
there are `i` and `u ∈ U_i` with `p_i(u) = x` and `κ(x) → κ(u)` an isomorphism (Mathlib's
`Scheme.Hom.residueFieldMap`) (Morel–Voevodsky 1999, §3.1, Proposition 1.1, Definition 1.2, pp.
95–96); `nisnevichPrecoverage` and `nisnevichTopology := nisnevichPrecoverage.toGrothendieck` on
`Scheme`; `smallNisnevichTopology X` on `X.Etale`. API: *isNisnevichCovering_of_zariski*,
*nisnevichPrecoverage_le_etale*, *IsNisnevichCovering.pullback*, `.comp`,
*isNisnevichCovering_iff_henselization* (for a finite family over a Noetherian base: Nisnevich iff
the base change to every `Spec O^h_{X,x}` of §0.12 has a section), *zariskiTopology_le_nisnevichTopology*,
*nisnevichTopology_le_etaleTopology*, *nisnevichTopology_subcanonical*, `mem_nisnevichTopology_iff`,
`smallNisnevichTopology_le_smallEtale`, `smallNisnevich_comparison` (§2.10's morphisms). *Needs:*
§0.12; Mathlib `Etale`, `residueField`, `residueFieldMap`, `Precoverage`, `GrothendieckTopology`.

**Checks.**
- `{𝟙 X}` is a Nisnevich covering.
- For every **separable** quadratic extension `K/k` (so that
  `Spec K → Spec k` is an étale covering), `{Spec K → Spec k}` is not a Nisnevich covering: the
  residue field extension is not an isomorphism. For an inseparable extension the map is not étale
  and is not a member of either precoverage.
- `{Spec ℤ[1/10] → Spec ℤ[1/2], Spec ℤ[1/2][x]/(x² + 1) → Spec
  ℤ[1/2]}` is a Nisnevich covering: the second map is étale and over `(5)` the fibre has a point
  with residue field `𝔽_5`.
- `{D(2), D(3)}` of `Spec ℤ` is a Nisnevich covering.
- Zariski coverings are Nisnevich and Nisnevich coverings are étale. The sieve
  generated by `Spec K → Spec k` for `K/k` separable quadratic is étale-covering
  but not Nisnevich-covering. A sheaf on the small Nisnevich site of a field is
  determined by its values on finite separable extensions, and abelian sheaves have
  zero higher cohomology. Representable presheaves are Nisnevich sheaves.

*Lean:* `Nisnevich.IsNisnevichCovering`, `Nisnevich.nisnevichPrecoverage`,
`Nisnevich.nisnevichTopology`.

### 2.13 Elementary distinguished squares, Mayer–Vietoris and the sheaf criterion

Define `ElementaryDistinguishedSquare X`: a cartesian square `U ×_X V → V`, `U ×_X V → U`,
`j : U → X`, `p : V → X` with `j` an open immersion, `p` étale, and the base change of `p` to the
reduced closed complement `Z := (X ∖ U)_red` an isomorphism `p⁻¹(Z)_red → Z` of schemes, recorded as
the data of the cartesian square `p⁻¹(Z)_red → V`, `p⁻¹(Z)_red → Z` together with an isomorphism
`p⁻¹(Z)_red ≅ Z` over `X` (Morel–Voevodsky 1999, §3.1, Definition 1.3 and the remark after it, p.
96). The pointwise form "one preimage with trivial residue extension" is weaker and admits extra
preimages with larger residue fields: `X = Spec ℝ`, `U = ∅`, `V = Spec ℝ ⊔ Spec ℂ` has exactly one
preimage with residue field `ℝ` and is not an isomorphism over the complement
(the extra-point Check below). API: `isNisnevichCovering` (`{j, p}` is a
Nisnevich covering), `ofZariski` (an open cover `X = U ∪ V`), `pullback` along `Y → X`,
`isPullback`, `iso_over_complement`, `of_pointwise` (for finite `p⁻¹(Z) → Z`,
every fibre must consist of exactly one point and its residue-field map must be an isomorphism).
Finiteness alone does not repair uniqueness only among points with trivial residue extension:
the same `Spec ℝ ⊔ Spec ℂ` counterexample is finite. Prove `distinguishedSquare_mayerVietoris`:
every sheaf of sets `F` for `nisnevichTopology` sends an elementary distinguished square to a
pullback, `F(X) → F(U) ×_{F(U ×_X V)} F(V)` bijective; this is the sheaf condition for the
covering `{j, p}` and needs no sheafification. On `X.Etale` with `smallNisnevichTopology X`, construct the instance
`HasSheafify (smallNisnevichTopology X) (Type u)` as Mathlib constructs it for `smallEtaleTopology`,
through the essentially small dense subsite `X.AffineEtale`; there the square is moreover a
Mayer–Vietoris square (Mathlib's `MayerVietorisSquare`), so every abelian sheaf on `X_Nis` has a
long exact Mayer–Vietoris sequence (Morel–Voevodsky 1999, §3.1, Lemma 1.6, Remark 1.7, pp. 97–98). Prove
`nisnevich_sheaf_criterion` (*Nisnevich.isSheaf_iff_distinguishedSquares*): fix a
Noetherian finite-dimensional scheme `X`. Let `QcEtale X` be the full subcategory
of `X.Etale` on quasi-compact structure maps, with `qcNisnevichTopology X` induced
from `smallNisnevichTopology X`. A presheaf **on `QcEtale X`** is a sheaf iff it
sends the empty object to a point and its elementary distinguished squares to
pullbacks (Morel–Voevodsky 1999, §3.1, Proposition 1.4, Lemma 1.5, pp. 96–98).
Its objects are Noetherian of finite dimension. Fibre products over objects of
this fixed basis and quasi-compact open complements stay in the basis; the
étale maps involved are of finite type. Nisnevich covers of a basis object
admit finite refinements by basis objects. Prove `qcNisnevich_comparison`:
restriction induces an equivalence between sheaves on all of `X.Etale` and on
this basis, with the underlying restriction functor identified (Stacks,
Lemma 7.29.1 (03A0)). Arbitrary étale schemes, such as an infinite coproduct
of field points, remain objects of the larger site. No closure of arbitrary
Noetherian schemes under arbitrary fibre products is claimed. *Needs:*
§2.12; Mathlib `Square`, `IsPullback`, `MayerVietorisSquare`, `HasSheafify`, `Scheme.AffineEtale`,
`IsOpenImmersion`, `Etale`,
`IsNoetherian`, `topologicalKrullDim`.

**Checks.**
- For an open cover `X = U ∪ V`, `ofZariski` gives a square whose `p` is the open
  immersion of `V`.
- `X = 𝔸¹_ℚ`, `U = 𝔸¹ ∖ {0}`, `V = 𝔸¹ ∖ {−1, −2}` with `p(s) = s² + 2s`: `p`
  is étale on `V`, `p⁻¹(0) ∩ V = {0}` with residue field `ℚ`, so `(U ⊂ X, p)` is an elementary
  distinguished square.
- For a specified separable degree-two algebra map
  `K → L` and `U = ∅`, there is no isomorphism in `Over (Spec K)` identifying
  `S.p` with `Spec L → Spec K`.
- `ℚ(t) → ℚ(u)`, `t ↦ u²`, has degree two.
  The spectra are isomorphic as abstract schemes, but this specified arrow is
  not an isomorphism over `Spec ℚ(t)` and cannot be distinguished with empty `U`.
- `X = Spec ℝ`, `U = ∅`, `V = Spec ℝ ⊔ Spec ℂ`: the
  pointwise clause holds (one preimage with residue field `ℝ`) and the isomorphism clause fails
  (`p⁻¹(Z) = Spec ℝ ⊔ Spec ℂ ≠ Spec ℝ`); the structure rejects it.
- The identity belongs to the basis.
- The empty étale object belongs to the basis.
- `⨿_{n∈ℕ} Spec k → Spec k` is étale but neither
  quasi-compact nor Noetherian; it belongs only to the larger site.
- Every representable on the basis is a sheaf.
- The empty sieve covers the empty basis object.
- `Spec ℂ → Spec ℝ` lies in the basis
  but its generated sieve does not cover the final object.

*Lean:* `Nisnevich.ElementaryDistinguishedSquare` (the isomorphism over the reduced closed
complement is recorded as invertibility of the base change of `p`),
`Nisnevich.ElementaryDistinguishedSquare.isPullback_of_isSheaf` (the sheaf-condition part of
`distinguishedSquare_mayerVietoris`, on the big site).

### 2.14 Nisnevich points, cohomological dimension, Čech comparison and Brown–Gersten

Construct `henselianStalk X U u` for every étale object `U → X` and `u ∈ U`:
take the filtered colimit over pointed étale neighbourhoods `(V,v) → (U,u)` inducing
`κ(u) ≅ κ(v)`, using an essentially small cofinal neighbourhood category. The
associated pro-object has limit `Spec O^h_{U,u}` over `X`; it need not itself be
an object of `X_ét`. Prove `henselianStalk_representable`: on `h_W` this is
`Hom_X(Spec O^h_{U,u}, W)`, including the structural map to `X`; prove preservation
of finite limits and colimits. Prove `nisnevich_points_henselization`: for
Noetherian `X`, a morphism of sheaves on `X_Nis` is invertible exactly when all
these fibre maps are bijective. There is no assertion classifying all points.
The neighbourhood argument is the small-site form of Morel–Voevodsky 1999, §3.1,
p. 99; compare Gabber–Kelly, Theorems 2.3 and 2.6 for the site/pro-object distinction,
without importing their finite-type big-site classification. Prove
`nisnevich_cohomological_dimension`: for `X` Noetherian of Krull dimension `d`, `H^q(X_Nis, F) = 0`
for `q > d` and every abelian Nisnevich sheaf (Morel–Voevodsky 1999, §3.1, Proposition 1.8, pp.
98–99). Prove `nisnevich_cech_comparison`: on a Noetherian scheme of finite dimension, Čech
cohomology for Nisnevich coverings computes `H^q(X_Nis, F)` (Morel–Voevodsky 1999, §3.1,
Proposition 1.9, Example 1.10, p. 99). Prove `brownGersten_vanishing` in the complex model:
let `S` be Noetherian of finite Krull dimension and let `F` be a presheaf of cochain complexes of
abelian groups on `Sm/S` (smooth schemes of finite type over `S`). Its Brown–Gersten property
means **both** `F(∅) ≃ 0` and that every elementary distinguished square of §2.13 is sent to a
homotopy pullback square in the derived category. Define Nisnevich-local acyclicity by
`a_Nis H^n(F) = 0` for every integer `n`, where cohomology is taken objectwise and then sheafified.
If `F` has this reduced/excisive property and is Nisnevich-locally acyclic, then `F(X) ≃ 0` for
every Noetherian finite-dimensional object `X`: all its cohomology groups vanish. Here `≃` means
a derived isomorphism, or quasi-isomorphism to zero, and does not supply a contracting homotopy
on an arbitrary representative (Morel–Voevodsky 1999, §3.1, Definitions 1.12–1.13, Proposition
1.16, Lemmas 1.17–1.18, pp. 100–102; Voevodsky, arXiv:0805.4578, Definition 3.3, Theorem 3.2
and Lemma 3.5, with the stable/complex version obtained by applying the bounded cd-structure
argument to cohomology and its connecting maps). *Needs:* §§0.12–0.13, §2.5, §2.12, §2.13.

**Checks.**
- The zero complex presheaf is reduced and excisive, locally acyclic,
  and acyclic on every object, including `∅`.
- On `Sm/k`, choose a nonzero abelian group `A` and
  the constant presheaf `P(U) = A[0]`, including `P(∅) = A[0]`. With a functorial injective
  resolution set `C(U) = RΓ_Nis(U, a_Nis P)` and `F(U) = Cone(P(U) → C(U))`. Both `P` and `C`
  satisfy square-excision, hence so does `F` in the stable derived category. The cohomology
  sheaves of `F` vanish, but `F(∅) ≃ A[1]` and
  `F(Spec k ⊔ Spec k) ≃ Cone(A → A ⊕ A) ≃ A[0]` via the diagonal map. Square-excision alone
  does not imply the conclusion, even at nonempty objects.
- derived Nisnevich sections of an abelian sheaf send `∅`
  to zero and distinguished squares to homotopy pullbacks; if the sheaf is zero, the theorem
  gives acyclicity on every object.
- For a field `k`, `H^q((Spec k)_Nis, F) = 0` for `q > 0`.
- On `Spec ℝ`, positive-degree Nisnevich
  cohomology vanishes, whereas `H²_ét(𝔾_m) = Br(ℝ) ≅ ℤ/2`, detected by the
  quaternion class (§2.22).
- The representable `h_{Spec ℂ}` has empty fibre at
  `Spec ℝ`; the initial sheaf has the same fibre.
- The fibre of that representable at the point
  of the étale object `Spec ℂ → Spec ℝ` consists of identity and conjugation.
- The sheaf represented by the empty object has empty
  fibre at every `(U,u)`.
- The map from the initial sheaf to
  `h_{Spec ℂ}` is bijective on the base's sole henselian fibre but is not an
  isomorphism of sheaves.
- For a DVR `R`, use `Spec O^h_{U,u}` for all
  étale `U → Spec R`, including nontrivial finite separable residue-field
  extensions and generic-field extensions. The two base points alone are insufficient.

### 2.15 Étale cohomology: Gabber, fields, limits, Hochschild–Serre

Prove `gabber_affine_proper_base_change`: for a henselian pair `(A, I)` (§0.14), `X = Spec A`,
`Z = V(I)` and a torsion abelian sheaf `F` on `X_ét`, `H^q(X, F) → H^q(Z, F|_Z)` is an isomorphism
for all `q`, with the lemmas on the structure of henselian pairs it rests on (Stacks, Theorem
59.82.7 (09ZI); Lemmas 59.82.1–59.82.6 (09Z8)). Prove `etale_galois_comparison`: for a field `K`
with separable closure `K^s`, the stalk functor identifies abelian sheaves on `(Spec K)_ét` with
discrete `G_K`-modules (`galoisModule K F` with its topological representation structure), and
`H^q((Spec K)_ét, F) ≅ H^q_cont(G_K, galoisModule K F)` (ProfiniteCohomology's continuous
cohomology) (Stacks, §59.59 (03QQ), Lemmas 59.59.1–59.59.2, Example 59.59.3 (03QV)). Prove
`etale_cohomology_limits`: for a cofiltered limit `X = lim X_i` of quasi-compact quasi-separated
schemes with affine transition maps (§0.9) and `F_i` a compatible system of abelian sheaves,
`H^q(X, F) = colim H^q(X_i, F_i)` (Stacks, Theorem 59.51.3 (09YQ)). Prove
`hochschildSerre_galois_covering`: for a Galois covering `Y → X` with group `G` (a finite étale
`G`-torsor) and an abelian sheaf `F` on `X_ét`, the spectral sequence `H^p(G, H^q(Y, F)) ⇒ H^{p+q}(X, F)`, and for a profinite Galois covering the continuous version (Milne LEC, §6,
Definition 6.1, Proposition 6.4, pp. 42–43; §14, Theorem 14.9, p. 96, and the application on p. 99).
*Needs:* §0.9, §0.14, §2.1, §2.2, §2.11; Mathlib `Field.absoluteGaloisGroup`, `TopRep`;
ProfiniteCohomology Layers 9–10.

**Checks.**
- For `A` strictly henselian local, `H^q(Spec A, F) = 0` for
  `q > 0` and torsion `F`.
- `H¹((Spec 𝔽_q)_ét, ℤ/n) ≅ ℤ/n` (`G = Ẑ`).
- `H^q((Spec K^s)_ét, F) = 0` for `q > 0`, as the colimit over
  finite separable extensions.
- For `Spec ℂ → Spec ℝ`, `H¹(Spec ℝ, 𝔾_m) = 0` and
  `H²(Spec ℝ, 𝔾_m) ≅ H²(ℤ/2, ℂ^×) ≅ ℤ/2`.

### 2.16 Tsen's theorem, `𝔾_m` on curves and proper hypercoverings

Prove `tsen_theorem`: for `k` algebraically closed and `K` a function field of transcendence degree
one over `k`, `K` is `C_1`, every central simple `K`-algebra is split, `Br(K) = 0` (Mathlib's
`BrauerGroup K`, a group by Tau Ceti's `TauCeti.BrauerGroup.instCommGroup`, is trivial) and
`H^q(G_K, K^{s×}) = 0` for `q ≥ 2` (Stacks, Proposition 59.67.4, Definition 59.67.5, Theorems
59.67.8, 59.67.10, Lemmas 59.67.11–59.67.12 (0A2M)). Prove `curve_Gm_cohomology`: for a smooth curve `X` over an algebraically closed field,
`H^q(X_ét, 𝔾_m) = 0` for `q ≥ 2`, `H¹ = Pic(X)`, `H⁰ = Γ(X, O)^×` (Stacks, §59.68 (03RH), Theorem 59.68.1, Lemmas
59.68.2–59.68.4, Theorem 59.68.5 (03RM), and the long exact sequence after it, pp. 4874–4875); for a
proper smooth curve the degree sequence `0 → Pic⁰(X) → Pic(X) → ℤ → 0` (§59.69 (03RN), p. 4875); and
for `X` a smooth curve over an arbitrary field `k`, applied to the smooth curve `X_{k̄}` over the
algebraically closed field `k̄`: `H^q(X_{k̄,ét}, 𝔾_m) = 0` for `q ≥ 2` and
`H¹(X_{k̄,ét}, 𝔾_m) ≅ Pic(X_{k̄})`, compatibly with the action of `Aut(k̄/k) = Gal(k^s/k)` on
`X_{k̄}` through the second factor. The cohomology of `μ_n` on curves over an algebraically closed field follows from this
theorem and the Kummer sequence (§2.11). Curve trace comparisons are downstream applications.
Prove
`proper_hypercover_descent`: cohomological descent for proper hypercoverings: for a proper
surjective `X_0 → X` and the associated hypercovering, `RΓ(X, F) = RΓ(X_•, F)` for every abelian
sheaf `F` on `X_ét`, with the descent spectral sequence (Stacks, Lemmas 85.36.4 (0DHM) and 85.36.6 (0DHP)).
*Needs:* §2.11, §2.15; Mathlib's `BrauerGroup`; Layer 3's genus is not needed here.

**Checks.**
- `Br(k(t)) = 0` for `k` algebraically closed.
- `H^q(𝔸¹_{k̄}, 𝔾_m) = 0` for `q ≥ 1` (`Pic(𝔸¹) = 0`).
- `H¹(ℙ¹_{k̄}, 𝔾_m) = ℤ`, `H² = 0`.
- For the nodal cubic and its normalisation `ℙ¹ → C`, the descent
  spectral sequence computes `H¹(C, ℤ/n) = ℤ/n` from `ℙ¹` and the two preimages of the node.

*Lean:* `Etale.brauer_functionField_curve_trivial` (the statement `Br(K) = 0` of `tsen_theorem`,
for `K` algebraic over `k(t)` with `t` transcendental over `k`). This is wider than a function field
only in that `K` need not be finitely generated over `k`, and the theorem reduces to that case: `K` is
the directed union of its subfields finite over `k(t)`, each the function field of a curve over `k`
and hence `C_1` (Theorem 59.67.10 (03RD)); a form of degree `d < n` in `n` variables has finitely
many coefficients, all in one such subfield, which gives it a nontrivial zero, so `K` is `C_1` and
`Br(K) = 0` by Theorem 59.67.8 (03RC).

### 2.17 Pro-étale site foundations: replete topoi, w-contractible covers, left-completeness

Repleteness is Tau Ceti's `TauCeti.IsReplete T` (`TauCeti/CategoryTheory/Limits/Replete.lean:91`: for
every tower `⋯ → F_{n+1} → F_n → ⋯ → F_0` of epimorphisms, the leg `lim F → F_0` of every limit cone is
an epimorphism) with `TauCeti.IsReplete.epi_π_app` (`:107`, every leg `lim F → F_m` is then an
epimorphism; Bhatt–Scholze 2014, Definition 3.1.1, p. 16), the instance `TauCeti.isReplete_type`
(`:97`, the category of types is replete), `TauCeti.IsReplete.of_equivalence` (`:125`, invariance
under equivalences of categories) and `TauCeti.IsReplete.of_reflectsEpimorphisms` (`:118`, descent
along functors that preserve sequential limits and preserve and reflect epimorphisms).
`Suggested.lean` states `isReplete_proetale` on this class; its `Proetale.IsReplete T` is
`TauCeti.IsReplete T` by definition,
the name under which EnhancedDerivedSheaves consumes it. API:
*isReplete_of_locallyWeaklyContractible* (a locally weakly
contractible topos is replete; Proposition 3.2.3, pp. 17–18), `isReplete_proetale` (`Sh(X_proét)` is
replete for every scheme `X`, Mathlib's `Scheme.ProEt.topology`: it is locally weakly contractible,
Proposition 4.2.8, p. 29, and then replete by Proposition 3.2.3 (1)),
*IsReplete.derivedCategory_leftComplete* (if `T` is replete then `D(T)` is left-complete: `K ≅ R lim τ_{≥ −n} K`; Proposition 3.3.3, p. 19), *IsReplete.derived_limits* (in a replete topos, `R lim` of a
tower of abelian sheaves with epimorphic transitions is computed by `lim`, and `lim¹ = 0`;
Proposition 3.1.10). Prove `w_contractible_cover`: every affine scheme admits a pro-étale cover by a
w-contractible affine scheme (`Spec A` with `A` w-contractible: every faithfully flat ind-étale `A →
B` has a section), and the w-contractible affines form a basis of the pro-étale site (Bhatt–Scholze
2014, Definition 2.4.1, p. 13; Lemma 2.4.9, p. 14; Theorem 1.5, p. 3; Proposition 4.2.8, p. 29).
Prove `proetale_left_completeness`: `D(X_proét, Λ)` is left-complete for every ring `Λ`, and the
unbounded derived category of pro-étale sheaves is compactly generated by the w-contractible objects
(Bhatt–Scholze 2014, Proposition 3.3.3, p. 19, for left-completeness;
[Proposition 3.2.3(2)](https://arxiv.org/html/1309.1198#S3.SS2), for compact generation). These three theorems are
foundations consumed by downstream finite and adic comparisons. An unbounded coefficient
comparison is not a prerequisite for any assertion here. *Needs:* §0.13 (ind-étale
algebras, for w-contractibility); Mathlib `ProEt.topology`, `Limits`, `Epi`, `DerivedCategory`.

**Checks.**
- The category of types is replete.
- For `X = Spec` of an algebraically closed field, `Sh(X_proét)` is
  replete (sheaves on profinite sets).
- For `X = Spec ℚ` the tower of surjections `μ_{ℓ^{n+1}} → μ_{ℓ^n}` of
  étale sheaves has limit `0` in `Sh(X_ét)`, so the legs are not epimorphisms: `Sh(X_ét)` is not
  replete.
- For an algebraically closed field `k`, `Spec k` is w-contractible;
  `Spec ℚ` is not (`Spec ℚ̄ → Spec ℚ` has no section).

*Lean:* `Proetale.isReplete_proetale` (on `TauCeti.IsReplete`), `Proetale.IsReplete` (Tau Ceti's
class under the imported name).
Citations of *IsReplete.lim_epi* to §2.17 resolve to `TauCeti.IsReplete.epi_π_app`.

**The comparison with the étale site.** The morphism of sites `ν : X_proét → X_ét` used with
these foundations is §2.10's *Scheme.toProEt*, with `ν^* ⊣ ν_*` and the single change of
coefficient universe *Scheme.proetaleComparison*; this subsection constructs no second comparison.
Repleteness and left-completeness are statements about Mathlib's `Scheme.ProEt.topology X` in
universe `u + 1`, and they apply to étale sheaves and complexes through that comparison: for a
tower of étale sheaves of `Λ`-modules with epimorphic transitions, `R lim` is formed after
*Scheme.proetaleComparison*, which preserves epimorphisms, and *IsReplete.derived_limits* computes
it as `lim`. *Needs:* §2.10.

### 2.18 Derived categories of quasi-coherent complexes

Define *PseudoCoherence.IsPseudoCoherentComplex* `K` on the ambient `DerivedCategory X.Modules`:
locally `K` is represented by a bounded-above complex of finite free module sheaves, without a
lower bound on the resolution. This is a condition on the complex, not on its section modules.
Prove `isPseudoCoherentComplex_single_iff` (`F[0]` satisfies it iff §0.5's local-resolution
predicate holds for `F`) and `isPseudoCoherentComplex_quasicoherent` (all cohomology sheaves are
quasi-coherent). Prove `isPseudoCoherentComplex_affine_iff`: for `X = Spec A`, it is equivalent
to being represented by the sheafification of a bounded-above finite-projective `A`-complex
([Stacks, Lemmas 36.10.1–36.10.2](https://stacks.math.columbia.edu/tag/08E4)).

Define `DQCoh X`: the full triangulated subcategory of Mathlib's `DerivedCategory X.Modules` of
complexes all of whose cohomology sheaves are quasi-coherent (Stacks, Section 36.3 (06YZ), where
`D_QCoh` is defined in the opening paragraphs); `DCoh X`
for `X` locally Noetherian (coherent cohomology), with the bounded variants `D⁺_QCoh`, `D^b_Coh`.
API: *DQCoh.mem_iff*, *DQCoh.isTriangulated* (closed under shifts and cones), *DQCoh.hasCoproducts*
(direct sums computed in `D(O_X)`; Lemma 36.3.1 (08DT)), `DQCoh.affineEquiv` (for `X = Spec A`,
`M ↦ M~` is an equivalence `D(ModuleCat A) ≌ DQCoh (Spec A)` compatible with the standard
t-structures; Lemma 36.3.5 (06Z0)), *DQCoh.restrict* (restriction to opens), *DQCoh.tStructure*. Define
`derivedTensor` (`K ⊗^L_{O_X} L`) and `derivedHom` (`RHom_{O_X}(K, L)`) on `D(O_X)`, with
`derivedTensor_derivedHom_adj` (the internal Hom of Stacks, Section 21.35 (08J7), with the global
`RHom` of Section 21.36 (0B6E)), `derivedTensor_unit`, `derivedTensor_mem_DQCoh` (Lemma 36.3.9
(08DX)), `derivedHom_mem_DQCoh` (for `K` satisfying *PseudoCoherence.IsPseudoCoherentComplex* and
`L ∈ D⁺_QCoh`, or `K` perfect and `L ∈ DQCoh`; Lemma 36.10.8 (0A6H)), `perfect_dual` (for `K` perfect
and `L ∈ DQCoh`, `RHom(K, L) ≅ RHom(K, O_X) ⊗^L L`; Lemma 36.10.9 (0ATN)). Define
`derivedPullback f` (`Lf^*`, restricting to `DQCoh`; Lemma 36.3.8 (08DW)) and `totalDirectImage f`
(`Rf_*`, restricting to `DQCoh` for `f` quasi-compact quasi-separated) with
`derivedPullback_totalDirectImage_adj`, `totalDirectImage_mem_DQCoh` (Lemma 36.4.1 (08D5)),
`totalDirectImage_coproduct` (Lemma 36.4.5 (08DZ)), `projectionFormula`, `totalDirectImage_comp`,
`cohomology_totalDirectImage` (`H^i(Rf_* F) = R^i f_* F` of §2.6). Prove `perfect_generator`: for `X` quasi-compact quasi-separated, `DQCoh X`
is generated by a single perfect complex and is compactly generated by perfect complexes (Stacks,
§36.15 (09IP), Lemmas 36.15.1–36.15.2, Theorem 36.15.3 (09IS)). Prove `torIndependent_baseChange`: for a cartesian
square with `g : S' → S` and `f : X → S` Tor-independent (`Tor_i^{O_S}(O_X, O_{S'}) = 0` for `i > 0`),
`Lg^* Rf_* K ≅ Rf'_* Lg'^* K` for `K ∈ DQCoh X` and `f` qcqs (Stacks, §36.22 (08ET), Definition 36.22.2,
Lemmas 36.22.3, 36.22.5 (08IB)). *Needs:* §0.5, §2.6; Mathlib `DerivedCategory`, `Scheme.Modules`,
`tilde`, `Functor.mapDerivedCategory`, `HasExt`; Tau Ceti `Scheme.Modules.Cohomology`,
`TauCeti.AlgebraicGeometry.preservesFiniteLimits_tildeFunctor`, `FinitelyPresentedSheaf`.

**Checks.**
- `O_X^n[0]` satisfies the local complex criterion.
- The zero complex satisfies it.
- The same `j_!O[0]` from §0.5 fails it, as well as
  membership in `DQCoh`; its nonzero generic restriction and zero global sections rule out
  quasi-coherence.
- `O_X[0] ∈ DQCoh X`.
- Under `affineEquiv` for `Spec ℤ`, `ℤ[0] ↦ O[0]` and `(ℤ/2)[0] ↦ (ℤ/2)~`,
  supported at `(2)`.
- For `X = Spec` of a DVR and `j : U → X` the generic point,
  `j_! O_U[0]` is not in `DQCoh X`.
- Derived tensor with `O_X[0]` fixes the other factor. Over `Spec ℤ`,
  `(ℤ/2)~ ⊗^L (ℤ/2)~` has cohomology `(ℤ/2)~` in degrees `0` and `−1`;
  the underived tensor has no degree `−1` term.
- For a commutative ring `A`, a pseudo-coherent
  `A`-module `M`, any `A`-module `N` and `i≥0`, the natural comparison gives
  `H^i R𝓗om(M~, N~) ≅ Ext^i_A(M,N)~`. For complexes the comparison requires
  pseudo-coherent/bounded-below or perfect/arbitrary arguments, respectively
  ([Stacks, Lemma 36.10.8(3)](https://stacks.math.columbia.edu/tag/0A6H)).
- The same comparison applies to every finite
  `M` over a Noetherian `A`, with arbitrary `N`.
- Over `A=k[t]` for a field `k`, take
  `M=⊕_{n≥0} A` and `N=A`. Although `M` is free and projective and `A` is
  Noetherian, `H⁰ R𝓗om(M~,O_X)=∏_{n≥0} O_X` is not quasi-coherent. On `D(t)`
  the natural map `(∏ A)_t → ∏ A_t` misses `(t⁻ⁿ)_{n≥0}`: a fraction in the
  source has one denominator `t^r`, whereas its coordinate `n=r+1` cannot
  equal `t⁻ⁿ`. For arbitrary complexes the general description uses the sheaf
  associated to `D(f) ↦ Ext^i_{A_f}(M_f,N_f)`
  ([Stacks, Lemma 36.10.8(4)](https://stacks.math.columbia.edu/tag/0A6H)).
  Global Ext under `DQCoh.affineEquiv` remains distinct from internal sheaf Ext.
- Pullback along the identity fixes the complex. For `f : ℙ¹_k → Spec k`,
  `Rf_* O(−2) = k[−1]`. For an affine map induced by `A → B`, `Lf^* M~`
  has cohomology `Tor_i^A(M,B)~` in degree `−i`; for `A = ℤ` and `B = M = ℤ/2`
  the degree `−1` term is `ℤ/2`, so underived pullback is not exact.

*Lean:* `Coherent.instHasDerivedCategoryModules` (the standard derived category of `X.Modules`),
`Coherent.instHasDerivedCategoryModuleCat` (the same for `ModuleCat A`),
`Coherent.DQCoh`, `Coherent.DQCoh.affineEquiv` (the derived functor
`(tilde.functor A).mapDerivedCategory` is full and faithful with essential image the complexes
with quasi-coherent cohomology; the t-structures are specified here), `Coherent.derivedRestrict`,
`Coherent.derivedRestrictComp`, `Coherent.derivedHom_isSheaf`, `Coherent.derivedObject_gluing` (the
two gluing theorems below).

**Derived morphism gluing.** Define `derivedRestrict f : D(O_Y) ⥤ D(O_X)` for an open immersion
`f : X → Y`, the functor `Functor.mapDerivedCategory` of Mathlib's `Scheme.Modules.restrictFunctor f`.
That functor is exact: Tau Ceti makes it additive and a right adjoint
(`Scheme.Modules.restrictFunctorAdditive`, `Scheme.Modules.restrictFunctorIsRightAdjoint`, re-exported
by `TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Kernels`), and Mathlib makes it a left adjoint. Define `derivedRestrictComp f g h w`, for open immersions with `w : f ≫ g = h`, the canonical
comparison `(K|_Y)|_X ≅ K|_X`: Mathlib's `Functor.mapDerivedCategoryCompIso` followed by the
derived functor of `Scheme.Modules.restrictFunctorComp` and `Scheme.Modules.restrictFunctorCongr`.
For nested opens `W ⊆ V ⊆ U` of `X` it is applied to `X.homOfLE` with Mathlib's
`Scheme.homOfLE_ι` and `Scheme.homOfLE_homOfLE`.
This subsection owns `derivedHom_isSheaf`: for a scheme `X`, an open basis `B`, and
`K,L ∈ D(O_X)`, assume `Ext^i_{O_U}(K|_U,L|_U) = Hom(K|_U,L|_U[i]) = 0` for every `U ∈ B` and every
`i < 0`. Then the same vanishing holds on every open, and `U ↦ Hom(K|_U,L|_U)` is a sheaf of
abelian groups: on every open `W`, a family of morphisms on the members of `B` contained in `W`,
compatible under restriction through `derivedRestrictComp`, is the restriction of exactly one
morphism `K|_W → L|_W`. Compatible morphisms on any open covering therefore glue uniquely, and
equality is local under these hypotheses. Ext vanishing is the triviality (`Subsingleton`) of the
shifted Hom types. Define *derivedHomPresheaf*, the presheaf of abelian groups
`U ↦ Hom(K|_U,L|_U)` whose restriction maps are conjugation by `derivedRestrictComp`, and prove its
identity and composition laws from the coherence of `Scheme.Modules.restrictFunctorComp`; the
theorem says it is a sheaf. Source:
[Stacks, Lemma 20.45.2(2) (0D66)](https://stacks.math.columbia.edu/tag/0D66), p. 1896, applied to
the identity of the underlying ringed space. *Needs:* the ambient derived category of this
subsection; Mathlib's `Functor.mapDerivedCategory`, `Functor.mapDerivedCategoryCompIso`,
`Scheme.Modules.restrictFunctor`; Tau Ceti's restriction instances above.

**Checks.**
- For `K=L=O_X[0]`, negative Ext vanishes on every open and the Hom sheaf is `O_X`.
- On `X=ℙ¹_k`, a nonzero `O_X[0] → O_X(−2)[1]` represents a generator of
  `H¹(X,O_X(−2)) ≅ k` and restricts to zero on both standard affine charts. The local
  negative-Ext hypothesis fails: `Ext^(−1)(O_U,O_U(−2)[1]) = Γ(U,O_U(−2)) ≠ 0`.
  This is a negative control for unqualified locality of derived morphisms
  ([Stacks, Lemmas 30.8.1 (01XT)](https://stacks.math.columbia.edu/tag/01XT) and
  [30.2.2 (01XB)](https://stacks.math.columbia.edu/tag/01XB)).
- For pairs satisfying the hypothesis, refining an affine basis by principal opens preserves
  the glued morphism. If the local maps are isomorphisms, glue their inverses as well: their
  compositions are identities by the qualified equality assertion.
- On `X = Spec ℤ` with `U = D(2)`, `derivedRestrict U.ι` sends `(ℤ/2)~[0]` to `0` (its support
  `{(2)}` misses `U`) and `O_X[0]` to `O_U[0] = ℤ[1/2]~[0]`. A functor that kept the stalk at `(2)`,
  such as the identity of `D(O_X)`, would send the first object to a nonzero complex.
- Restriction is exact, so `H^n(K|_U) = H^n(K)|_U`: the complex `O_X →(·2) O_X` in degrees `0, 1`
  on `Spec ℤ` has `H⁰ = 0` and `H¹ = (ℤ/2)~`, and on `D(2)` both vanish because `·2` becomes an
  isomorphism, so its restriction to `D(2)` is `0` in `D(O_U)`.
- For nested opens `W ⊆ V ⊆ U` the two comparisons `((K|_U)|_V)|_W ≅ K|_W` built from
  `derivedRestrictComp` in either order agree, by the associativity of
  `Scheme.Modules.restrictFunctorComp`; for `K = O_X[0]` both are the identification of the three
  restrictions with `O_W[0]`. For `U = X`, `derivedRestrict` along the isomorphism `⊤.ι` is an
  equivalence.

**Derived object gluing.** This subsection owns `derivedObject_gluing`. Let `B` be a set of
opens of a scheme `X` that covers `X` and such that each `U ∩ V` with `U, V ∈ B` is covered by
members of `B` contained in it (an open basis is the main case). Give `K_U ∈ D(O_U)` for each
`U ∈ B` and restriction isomorphisms `ρ^U_V : K_U|_V ≅ K_V` whenever `V ⊆ U` are in `B`, with
`ρ^U_W = ρ^V_W ∘ (ρ^U_V)|_W` for `W ⊆ V ⊆ U`, the restriction comparison `(K_U|_V)|_W ≅ K_U|_W`
being `derivedRestrictComp`. Assume `Ext^i_{O_U}(K_U,K_U)=0` for all `U ∈ B`, `i<0`. Then there
are `K ∈ D(O_X)` and `ρ_U : K|_U ≅ K_U` satisfying `ρ_V = ρ^U_V ∘ ρ_U|_V`, and any two such pairs
are related by exactly one isomorphism compatible with every `ρ_U`. *DerivedGluingData* packages
the local `obj`, `transition` and `cocycle`; *DerivedGluingSolution* packages the global `obj`,
`iso` and `compatibility`. *restrictedGluingData X B K* is the canonical restriction cocycle of a
global object, using the inverse of `derivedRestrictComp` for each transition; it supplies the
cocycles in the shifted-line-bundle Checks. Their Laurent coordinate computation explicitly tests
`dy=−x⁻²dx` in the Kähler differential module of `k[x,x⁻¹]`, together with the gluing conclusion.
The set `B` can be infinite; no quasi-compactness or quasi-separatedness is assumed. Prove that
restriction and refinement of `B` give the same solution up to the unique compatible
isomorphism, with identity and composition compatibility. Source:
[Stacks, Situation 20.45.3 (0D67)](https://stacks.math.columbia.edu/tag/0D67), p. 1896, and
[Theorem 20.45.8 (0D6C), the BBD gluing lemma](https://stacks.math.columbia.edu/tag/0D6C),
pp. 1899–1900. This is the object-gluing input to §2.20, distinct from §1.1's descent of module
sheaves. *Needs:* `derivedHom_isSheaf`, the ambient derived category and the restriction
comparisons above.

**Checks.**
- On `ℙ¹_k` the standard affine restrictions of `O(−2)[1]=Ω¹[1]`, with coordinates
  `y=x⁻¹` and differential transition `dy=−x⁻² dx`, glue to that shifted line bundle.
  Its internal self-Hom is `O[0]`, so negative self-Ext vanishes on every basis member.
- On `⨿_{n≥0} ℙ¹_k`, use all affine opens contained in individual components and the same
  shifted differential bundles. The solution restricts to `O(−2)[1]` on every component,
  although the scheme has no finite affine cover.
- Refining those affine bases by principal opens gives the unique compatible comparison with
  the original solution; two successive refinements give the same comparison as their composite.

### 2.19 The right adjoint of pushforward and the upper shriek functor

Define `pushforwardRightAdjoint f` (`a_f : DQCoh Y ⥤ DQCoh X`) for `f` quasi-compact
quasi-separated with `Y` quasi-compact and quasi-separated (hence also `X`), with
`pushforwardRightAdjoint_adj` (`Rf_* ⊣ a_f`), `trace` (the counit `Tr_f : Rf_* a_f K → K`), `pushforwardRightAdjoint_comp` (`a_{g∘f} ≅ a_f a_g` compatibly with traces),
`pushforwardRightAdjoint_boundedBelow` (`a_f` preserves `D⁺_QCoh`), and the uniform form
`pushforwardRightAdjoint_lowerBound`: there is one integer `N`, depending only on `f`,
such that `H^i(K)=0` for `i<c` implies `H^i(a_f K)=0` for `i<c−N`.
No finite Tor dimension assumption is needed. Existence uses
[Stacks, Lemma 48.3.1 (0A9E)](https://stacks.math.columbia.edu/tag/0A9E), and the uniform
bound uses [Lemma 48.3.5 (0A9I)](https://stacks.math.columbia.edu/tag/0A9I).
Prove `globalDuality` (`RHom_X(L, a_f K) ≅ RHom_Y(Rf_* L, K)`),
`pushforwardRightAdjoint_affine_finite` (for `Spec B → Spec A` finite, `a_f(K~) = RHom_A(B, K)~`)
(Stacks, §48.3 (0A9D), Lemma 48.3.1, Example 48.3.2, Lemmas 48.3.5–48.3.6, 48.3.10 (0B6I)). Define *Coherent.IsLocalCompleteIntersection* `f` by local factorizations `U ↪ P → Y`, with
`P → Y` smooth and the closed immersion defined locally by a finite regular sequence.
Here the schemes are Noetherian, so this is the usual lci condition
(Stacks, §37.62, as used in Lemma 48.17.11). Define
`upperShriek f : D⁺_QCoh Y ⥤ D⁺_QCoh X` for `f` separated of finite type between Noetherian
schemes, by the Čech pasting construction below. On affine opens its formula is the
finite-map right adjoint for a closed immersion into affine space, composed with smooth
pullback tensored with the shifted top differential bundle. The construction includes
independence of these local factorizations and the pseudofunctor structure
`(g ∘ f)^! ≅ f^! g^!` with its unit and associativity coherence.
For every given factorization `f = f̄ ∘ j` with `j` an open immersion and `f̄` proper, prove
`upperShriek_compactification_independence`: the canonical comparison
`f^! ≅ j^* ∘ a_{f̄}` identifies each such expression with the locally constructed functor;
the induced comparisons between expressions satisfy identity and cocycle laws.
Stacks, Situation 48.16.1 and Lemmas 48.16.2–48.16.5
([0A9Y](https://stacks.math.columbia.edu/tag/0A9Y)), give the compactification-defined
comparison model. The local construction and its pasting are supplied here. API: `upperShriek_proper` (`f^! ≅ a_f` for proper `f`), `upperShriek_openImmersion` and
`upperShriek_etale` (`f^! ≅ f^*` for étale `f`; Stacks, Lemma 48.18.2 (0FWI), with the open
immersion case Lemma 48.17.1 (0AU0)),
`upperShriek_flat_baseChange` (for `g` flat, `g'^* f^! ≅ f'^! g^*` on `D⁺_QCoh(O_Y)`; Lemma 48.18.1
(0E9U)),
`upperShriek_smooth` (for `f` smooth of relative dimension `d`, `f^! K ≅ f^* K ⊗ Ω^d_{X/Y}[d]`:
`f` is flat, so [Stacks, Lemma 48.17.9 (0B6U) (e)](https://stacks.math.columbia.edu/tag/0B6U),
p. 4129, gives `f^! K ≅ f^* K ⊗ f^! O_Y`, and `f^! O_Y ≅ Ω^d_{X/Y}[d]` by Lemma 48.15.7 (0BRT),
p. 4119, for `f` proper and by Lemma 48.29.2 (0E9Z), p. 4158, wherever `f` factors as an
immersion followed by a proper smooth morphism, in particular on every affine open of `X`, and
the general smooth case is glued from these local identifications by the Čech pasting
construction of this subsection; Lemma 48.17.3 (0AA1) is the case `X = 𝔸¹_Y`, where it gives a
noncanonical isomorphism `f^! ≅ Lf^*[1]`), `upperShriek_lci` (for `f` a local complete
intersection, `f^! K ≅ Lf^* K ⊗^L f^! O_Y`, using §2.18's `derivedPullback f`: an lci morphism is
perfect (Lemma 37.62.4 (069H)), so this is Lemma 48.17.9 (e).
The object `f^! O_Y` is tensor-invertible in the derived category, locally a shifted line bundle
([Lemma 48.17.11 (0B6V) (1)](https://stacks.math.columbia.edu/tag/0B6V), p. 4130). For
Gorenstein `f` of relative dimension `d`, `f^! O_Y ≅ ω_{X/Y}[d]`: a Gorenstein morphism is
Cohen–Macaulay (Lemma 48.25.4 (0C06)), so this is Lemma 48.21.7 (0BV8), p. 4140, and
Remark 48.23.4 (0C10), p. 4144, gives `f^! K ≅ Lf^* K ⊗^L ω_{X/Y}[d]`), `upperShriek_unit`, `upperShriek_counit` (the adjunction maps on
the proper part). The regime is bounded-below complexes with quasi-coherent cohomology on
Noetherian schemes, separated finite-type morphisms; nothing is asserted for unbounded complexes or
non-Noetherian bases. *Needs:* §2.18; the finite-map right adjoint above; affine polynomial
presentations, closed immersions and smooth projections; StableReduction Layer 1
(the sheaf of differentials, for `upperShriek_smooth`).

**Čech pasting for coherent upper shriek — `upperShriek`.**
This subsection owns the following construction for separated finite-type morphisms of
Noetherian schemes, on all of `D⁺_QCoh`. Use the total ringed site of the Čech nerve of a
finite open cover. Its modules are systems of module sheaves with actual structure maps;
form their derived category before taking restrictions to the individual levels. An object
with cartesian cohomology has isomorphisms on cohomology along all simplicial structure
maps. The construction has three inputs, each a target here.

1. Supply bounded-below Čech descent on these total ringed sites: for the augmentation
   `a:U_•→X`, restriction `a^*` identifies `D⁺_QCoh X` with the full subcategory of
   `D⁺(O_{U_•})` whose cohomology is cartesian and levelwise quasi-coherent. Its inverse is
   `Ra_*`. Include the natural unit and counit, the identification with §2.18's ambient
   `DerivedCategory X.Modules`, and compatibility with refinement, restriction and their
   composites. This is the finite Zariski-cover specialization of
   [Stacks, Lemma 85.20.4 (0DA7)](https://stacks.math.columbia.edu/tag/0DA7), using the
   ringed total site of [Remark 85.16.6 (0D9X)](https://stacks.math.columbia.edu/tag/0D9X).
   Prove that this equivalence induces equivalences on functor categories from any fixed
   coefficient category, including their natural transformations. Thus equality is tested
   in the derived category of the total site, retaining all simplicial data.
2. For an affine finite-type map `Spec B→Spec A`, construct the local formula from a
   presentation `A[t₁,…,tₙ]→B`: apply `RHom_{A[t]}(B,−)` to
   `K⊗_A A[t]⊗Ωⁿ_{A[t]/A}[n]`. Supply natural comparisons for changing the presentation,
   localization, identities and composition. The algebraic pasting inputs are the
   closed-immersion right-adjoint pseudofunctor, the smooth differential-bundle
   pseudofunctor (using the locally constant relative dimension on each open-and-closed
   component), smooth base-change isomorphisms for closed immersions, and the
   fundamental isomorphism `i^!p^!≅id` for a section `i` of a smooth map `p`.
   Prove the latter by the regular-section Koszul identification, with its orientation
   and shift. Verify horizontal and vertical base-change transitivity, compatibility of
   the fundamental isomorphism with both base changes, and its compatibility with
   concatenation of factorizations of identities. These are precisely the inputs of
   Nayak, *Pasting pseudofunctors*, §2.1[A]–[D] and Theorem 2.2.4
   ([primary text](https://arxiv.org/abs/math/0406501)), here applied on affine Noetherian
   schemes with closed immersions and smooth maps. Verify also §2.1[A]: both classes
   contain isomorphisms and are stable under base change; if `gf` is a closed immersion
   and `g` is closed or smooth, then `f` is a closed immersion (use separatedness of
   affine morphisms). Every affine finite-type map factors in these classes. This
   supplies the ordinary affine comparisons.
3. Supply their complex-level realization on the total Čech ringed site. For a finite
   affine cover of `X` subordinate to an affine cover of `Y`, construct a functor from
   `D⁺_QCoh Y` into `D⁺(O_{U_•})` realizing those local formulas, with cartesian
   quasi-coherent cohomology. The data include maps on coefficient morphisms, comparisons
   on every multiple overlap (using affine refinements of non-affine intersections),
   and the higher homotopies making the simplicial identities hold in a complex model.
   Use bounded-below injective module-sheaf representatives, for which quasi-isomorphisms
   are homotopy equivalences; restriction to an open preserves injectives because its
   left adjoint, extension by zero, is exact. Construct the overlap data from the local
   adjunction and Koszul maps above, and rectify them to complexes of modules on the
   total site. Prove that this realization respects quasi-isomorphisms and agrees with
   the affine formulas. Ordinary derived comparison isomorphisms alone are not the input.
   Construct presentation-change and cover-refinement transformations in this total-site
   derived category, with invertible components and identity and
   transitivity laws. Do the same for the identity and for composable morphisms: the
   total-site unit and composition transformations must satisfy the triangle and pentagon
   identities before applying `Ra_*`. A common refinement compares any two covers.
   The complex-level comparison and realization are part of this target. A primary model
   for the multiple-overlap maps and higher homotopies is Block–Holstein–Wei,
   *Explicit homotopy limits of dg-categories and twisted complexes*, §§3.2,4.1,4.3,
   Definition 4.3 and Corollary 3
   ([primary text](https://arxiv.org/abs/1511.08659)); the comparison with global
   bounded-below module complexes is the descent equivalence in input 1.

Apply `Ra_*` to this functor and these transformations to obtain `upperShriek`,
its identity and composition comparisons, and associativity. Prove preservation of the
coefficient conditions: quasi-coherence follows from the affine formulas and is local. If the input has no cohomology below `c`, a chart
with `n` polynomial variables has no output cohomology below `c−n`; derived Hom from a
module cannot lower this bound. A finite affine cover gives one maximum `n`, and the
Čech descent equivalence preserves this common lower bound. Thus the output is globally
bounded below even when the input has no upper bound or finite-generation condition.
For proper `f`, lift the local adjunction comparisons to the total site and descend them
to identify this functor with `a_f`, compatibly with its counit. For any given open-proper
factorization the same comparisons give `upperShriek_compactification_independence`.
The construction uses finite Zariski covers and bounded-below module complexes on their
total ringed sites; general enhancements and unbounded descent retain their existing owners.
*Needs:* §2.18's derived operations and affine equivalence; this subsection's finite-map
right adjoints; §2.2's Čech cohomology; affine polynomial presentations and the
regular-section Koszul formula. The latter formula and the total-site realization,
including all the comparisons just specified, are locally owned prerequisites here.

The carrier *DQCohPlus* is the full subcategory of §2.18's ambient derived
category with quasi-coherent cohomology and one global lower bound, and *DQCohPlus.toDerived*
is its inclusion. The carrier, the total-site objects, their complex-level realization and the
resulting functor and comparisons are specified in this README only.

**Checks.**
- For the identity on a nonempty affine Noetherian `U`,
  `K=O_U[0]⊕O_U[1]` is an allowed bounded coherent coefficient and `id^!K≅K`.
  Nevertheless `Hom(K,K[−1])≠0`: project to its first summand and include into the
  second summand of `K[−1]`. Čech pasting has no negative-Ext hypothesis.
- On `ℙ¹_k`, let `α:O→O(−2)[1]` be nonzero, as in §2.18, and
  `M=O⊕O(−2)[1]`. Then `N=inclusion₂∘α∘projection₁` is nonzero and `N²=0`;
  `1+N` is a nonidentity automorphism with inverse `1−N`, restricting to the identity
  on every affine open. Its image under total-site restriction remains nonidentity,
  by full faithfulness of Čech descent. Degree-zero chart restrictions alone lose it.
- Adding one polynomial variable to a presentation gives the same local functor:
  the extra smooth shift `[1]` cancels the regular-section shift `[−1]`, with the
  canonical differential and conormal lines cancelling. Two added variables test
  transitivity and the Koszul sign in the comparison.
- The one-member cover gives the original functor and transformations; refining a
  two-open cover twice gives the same natural comparison as the composite refinement.
  On three composable affine maps, both parenthesizations give the same natural comparison;
  four maps give the pentagon.
- The identity has an empty regular sequence.
- `t = 0` in `A¹_k` is cut out by the regular sequence `[t]`.
- `Spec k → Spec k[ε]/(ε²)` is not lci;
  its nonzero kernel is generated by a zero-divisor.
- For `A = k[t]`, `i : Spec k → Spec A` at `t = 0`, and
  `K = (A/(t))~[0]`, `i^!K = RHom_A(k,k)` has `H^0 = k`, `H^1 = k`, and all other
  cohomology zero. Applying `Hom_A(−,k)` to `[A --t→ A]` makes the differential zero.
- For the same coefficient, `Li^*K` has `k` in degrees
  `−1,0`; tensoring with `i^!O = k[−1]` gives the required degrees `0,1`.
- ordinary `i^*K = k[0]`, so its tensor product with
  `k[−1]` has zero `H^0` and cannot be isomorphic to `i^!K`. Ordinary pullback in the adjacent
  smooth and étale formulas is valid because those maps are flat.
- For the unbounded-cohomology family of §2.6, `Y = ⨿_{n≥0} Spec k` and `X = ⨿_{n≥0} ℙⁿ_k`,
  the componentwise map is proper and flat (Tor amplitude zero), and is qcqs as a morphism,
  although neither scheme is quasi-compact. Its componentwise right adjoint exists.
  For `K=O_Y[0]`, its restriction to component `n` is `O(−n−1)[n]`; hence
  `H^(−n)(a_f K)|_{ℙⁿ_k} = O(−n−1) ≠ 0` for every `n`, and `a_f K` has no global
  lower bound. Here the adjunction is supplied for this particular map, outside the
  qcqs-scheme existence theorem.
- For `f : ℙⁿ_k → Spec k`,
  `a_f(k[0]) = O(−n−1)[n]`, so its only nonzero cohomology is in degree `−n`.
  It is globally bounded below by `−n`; this includes `n=0` and gives degree `−1`
  for `ℙ¹`. Both projective-space calculations use
  [Stacks, Lemma 48.15.1 (0A9W)](https://stacks.math.columbia.edu/tag/0A9W).
- For qcqs `X`, `a_{𝟙 X} ≅ 𝟙` with identity trace.
- For `f : Spec k → Spec k[x]`, `a_f(O) = RHom(k, k[x]) = k[−1]`.
- For `f : 𝔸¹_k → Spec k` (not proper), `a_f(k)` is the full
  linear dual `Hom_k(k[x], k)` as a `k[x]`-module, while `f^! k = O[1]` (Stacks, Example 48.3.2).
- `f^! k = O(−2)[1]` for `ℙ¹_k → Spec k`, independent of the
  (unique up to refinement) compactification.
- For `𝔸¹ → ℙ¹ → Spec k`, `(g ∘ j)^! ≅ j^! g^!` is `O_{𝔸¹}[1]`.

### 2.20 Relative dualising complexes and modules, Serre duality, curve comparison

Let `f : X → S` be flat and locally of finite presentation and `W ⊆ X ×_S X` an open through which
the diagonal factors as a closed immersion `Δ : X → W`. Define `IsRelativelyPerfect f K` for
`K ∈ D(O_X)` (`S`-perfect): `K` satisfies *PseudoCoherence.IsPseudoCoherentComplex* (§2.18) and has locally finite Tor dimension
over `O_S` (Stacks, Definition 36.35.1 (0DI0), p. 3155); this comes before the
dualising complex, which is defined in terms of it. Define `RelativeDualizingComplex f`: a pair
`(K, ξ)` with `K ∈ D(O_X)` `S`-perfect and `ξ : Δ_* O_X → L pr_1^* K|_W` in `D(O_W)` inducing an
isomorphism `Δ_* O_X ≅ RHom_{O_W}(Δ_* O_X, L pr_1^* K|_W)` (Stacks, Definition 48.28.1 (0E2T), p. 4153). API:
`RelativeDualizingComplex.unique`, `.exists`, `.baseChange` (derived pullback along `S' → S`),
`.homothety_iso` (`O_X ≅ RHom(K, K)`), `.upperShriek` (for `f` flat in `FTS_S`, `f^! O_S` with its
canonical `ξ` is one) (Lemmas 48.28.2–48.28.7, 48.28.9).

**Construction of relative dualising pairs.** This subsection owns the affine construction
and comparison used by `RelativeDualizingComplex.exists`, `.unique` and `.baseChange` for every
flat locally finitely presented `f : X → S`, including non-quasi-compact and non-quasi-separated
schemes. Build them in the following order, using
[Stacks, Lemmas 47.27.2–47.27.5](https://stacks.math.columbia.edu/tag/0E2D) and
[48.28.2–48.28.6](https://stacks.math.columbia.edu/tag/0E2U).

1. For a flat finitely presented ring map `R → A`, construct the relative dualising object in
   `D(A)` and a diagonal generator `ξ_A : A → K_A ⊗^L_A (A ⊗_R A)`, with its defining
   internal-Hom isomorphism, homothety, localization and arbitrary derived base-change
   comparisons ([Lemma 47.27.4 (0E2F)](https://stacks.math.columbia.edu/tag/0E2F) and
   [Lemma 47.27.5 (0E2G)](https://stacks.math.columbia.edu/tag/0E2G)). Under §2.18's
   `DQCoh.affineEquiv` this supplies an `S`-perfect pair `(K_U,ξ_U)` on every affine open
   `U ⊆ X` mapping into an affine open of `S`. Compare two such pairs by the unique
   isomorphism preserving their diagonal generators; the homothety identifies automorphisms
   with units, so rescaling an isomorphism by the requisite unit gives this uniqueness.
   For restrictions that are not affine, first use smaller affine opens and §2.18's qualified
   Hom gluing. This also makes the pair independent of the chosen base affine.
2. These opens form a possibly infinite basis. The generator-preserving restriction
   isomorphisms satisfy the cocycle condition by uniqueness. Locally
   `RHom(K_U,K_U) ≅ O_U[0]`, hence all negative self-Ext groups vanish. Apply
   `derivedObject_gluing` to construct `K` with compatible affine identifications.
   Quasi-coherence of cohomology is local, so `K ∈ DQCoh X`; its relative perfectness follows
   from the affine-local criterion, included in
   `IsRelativelyPerfect` for flat locally finitely presented `f` and `K ∈ DQCoh X`
   ([Lemma 36.35.3 (0DI2)](https://stacks.math.columbia.edu/tag/0DI2)). For two global pairs the
   affine comparisons give vanishing of negative cross-Ext as well, so
   `derivedHom_isSheaf` glues their unique generator-preserving isomorphism
   ([Lemma 48.28.4 (0E2W)](https://stacks.math.columbia.edu/tag/0E2W)).
3. Construct `ξ` separately. Choose `W = ⋃_{U∈B} U ×_S U`, on which the diagonal is closed,
   and put `E = RHom_W(Δ_*O_X,L pr_1^*K|_W)`. The affine rigidifications show that `E`
   has cohomology only in degree zero. Transport the `ξ_U` to compatible sections of
   `H⁰(E)`. Compare them on smaller affine opens around diagonal points to obtain agreement
   on overlaps; off the diagonal `E=0`. Glue them as sections of that module sheaf, and use
   `Hom_{D(O_W)}(Δ_*O_X,L pr_1^*K|_W) = Γ(W,H⁰(E))` to obtain `ξ`.
   Its defining internal-Hom map is an isomorphism on the cover, hence globally
   ([Lemma 48.28.5 (0E2X)](https://stacks.math.columbia.edu/tag/0E2X)). Include the canonical
   comparison for another diagonal neighbourhood `W`.
4. Prove restriction and affine-basis refinement compatibility for the objects and their
   rigidifications. For arbitrary `S' → S`, pull back `K` and the diagonal morphism by the
   derived functors; flatness supplies the diagonal Tor-independence identifying the pulled-back
   `Δ_*O_X` with `Δ'_*O_{X'}`. Check the defining property by the affine base-change result
   in step 1, then compare with the constructed pair by `.unique`
   ([Lemma 48.28.6 (0E2Y)](https://stacks.math.columbia.edu/tag/0E2Y)). These comparisons commute
   with refinement and composition of base changes because they preserve the rigidifications.

*Needs:* §2.18's affine equivalence, derived operations, `derivedHom_isSheaf` and
`derivedObject_gluing`; the local criterion for relative perfectness. The comparison
`.upperShriek` uses §2.19 in its Noetherian separated finite-type regime.

Define `relativeDualizingModule f d hd hCM := H^{−d}(f^! O_Y)` for `f : X → Y` flat, separated, quasi-compact and locally of finite type with
`Y` Noetherian, `d : ℕ`, `hd : PureRelativeDimension d f`, and
`hCM : ∀ y : Y, Scheme.IsCohenMacaulay (f.fiber y)` (fibres Cohen–Macaulay of pure dimension `d`,
§0.18), with `upperShriek_structureSheaf_iso_shift`
(`f^! O_Y ≅ ω_{X/Y}[d]`) and `relativeDualizingModule_coherent` (coherent, flat over `Y`) (Stacks,
Lemma 48.21.7 (0BV8): for a Cohen–Macaulay morphism `f^! O_Y` is a coherent module flat over `Y`
placed in degree `−d`; Lemma 48.23.3 (0C0Z) and Remark 48.23.4 (0C10), in Section 48.23 (0AWQ)),
`relativeDualizingModule_baseChange` (`f^! O_Y` is a relative dualizing complex, Lemma 48.28.9
(0E9W), relative dualizing complexes are stable under derived base change, Lemma 48.28.6 (0E2Y), and
`ω_{X/Y}` is flat over `Y`, so its derived pullback is the ordinary one),
`relativeDualizingModule_invertible_iff` (invertible at `x` iff `f` is Gorenstein at `x`; Lemma
48.25.10 (0C08)), `relativeDualizingModule_smooth` (`ω ≅ ∧^d Ω_{X/Y}` for smooth `f`: Lemma 48.29.2
(0E9Z) where `f` factors through an immersion into a proper smooth `Y`-scheme, which holds on affine
opens of `X`, and Lemma 48.15.7 (0BRT) for `f` proper). Prove `cm_serre_duality`: for `X` proper
over a field `k`, Cohen–Macaulay of pure dimension `d`, with `ω_X := H^{−d}(f^! k)`: `ω_X` is
coherent, `H^i(X, F)` and `Ext^{d−i}(F, ω_X)` are dual `k`-vector spaces for coherent `F`, and for
`F` locally free `H^i(X, F) ≅ H^{d−i}(X, F^∨ ⊗ ω_X)^∨`, with the trace `H^d(X, ω_X) → k` (Stacks,
§48.27 (0FVU), Lemma 48.27.1, Remarks 48.27.2–48.27.3, Lemma 48.27.5, Remark 48.27.6 (0FW0)); this is the one
statement of Serre duality for proper Cohen–Macaulay schemes in the roadmap. Prove
`curve_dualizing_comparison`: for a proper curve over `k` that is Cohen–Macaulay,
`relativeDualizingModule` is StableReduction Layer 2's `ω_{X/k}` when the curve is Gorenstein, and
`cm_serre_duality` restricts to Serre duality for line bundles on smooth curves, Tau Ceti's
`nonempty_cohomologyOneDualEquivCohomologyZero_tensor_dual` (Stacks,
Lemmas 53.4.1–53.4.2 (0E31)). Prove `sheafified_grothendieck_duality`: for `f` proper between
Noetherian schemes and `K ∈ D^−_Coh(X)`, `L ∈ D⁺_QCoh(Y)`,
`Rf_* RHom_X(K, f^! L) ≅ RHom_Y(Rf_* K, L)` (Stacks, Lemma 48.3.6, Example 48.3.9 (0GEW)). *Needs:* §0.18, §2.18, §2.19, §2.21;
StableReduction Layers 1–2; Tau Ceti `nonempty_cohomologyOneDualEquivCohomologyZero_tensor_dual`.

**Checks.**
- For `f = 𝟙_S` the relative dualising complex is `O_S[0]`.
- For `ℙ¹_S → S` it is `O(−2)[1] = Ω¹[1]`. Over a field,
  the standard affine differential bundles glue with `dy=−x⁻² dx` as in §2.18; the
  diagonal Koszul constructions on the affine charts give compatible `ξ_U` and the global
  relative-duality rigidification `ξ`.
- refining that affine basis by principal opens preserves both `K`
  and `ξ` under the unique compatible comparison, and this comparison commutes with base change.
- For `⨿_{n≥0} ℙ¹_k → Spec k`, the construction on the infinite
  componentwise affine basis gives a relative dualising pair restricting to the preceding
  rigidified pair on every component.
- Base change of the relative dualising complex of `f` is that of `f'`.
- For `Spec k[x, y]/(x, y)² → Spec k` the relative dualising complex is
  `Hom_k(A, k)[0]`, which needs two generators; it is not invertible (the morphism is not
  Gorenstein).
- `deg ω_{C/k} = 2g − 2`, `ω_{ℙ¹} = O(−2)`.
- `ω_{Y/Y} = O_Y`.
- For the nodal cubic `y² = x³ + x²`, `ω` is invertible of degree
  `0`, matching StableReduction Layer 2.
- For two planes in `𝔸⁴` meeting at a point (not
  Cohen–Macaulay), `f^! k` has two nonzero cohomology sheaves and no dualising module is defined.
- On `ℙ²_k`, `H²(O(−3)) ≅ k` dual to `H⁰(O)`.

### 2.21 Dualising complexes

The strand `Coherent` of `Suggested.lean` contains the derived-category interfaces
of §2.18; this subsection is specified in this README only. Define
`DualizingComplex A ω` for a Noetherian ring `A` and `ω ∈ D(A)`: `ω` has finite injective dimension,
finite cohomology modules, and `A → RHom_A(ω, ω)` is a quasi-isomorphism (Stacks, Definition
47.15.1 (0A7B)), with `homothety`, `cohomology_finite`, `biduality` (`M ≅ RHom(RHom(M, ω), ω)`
for `M ∈ D^b_Coh(A)`), `DualizingComplex.localization`, `.quotient`, `.unique_up_to_shift_twist`. Define
`SchemeDualizing X K` for `X` locally Noetherian: for every affine open `U = Spec A`, `K|_U ≅ ω_A~`
with `ω_A` dualising (Stacks, Definition 48.2.2 (0A87)), with `affine`, `cover_iff` (it suffices to
check an affine open cover; Lemma 48.2.1 (0A86)), `restrict`, `SchemeDualizing.biduality` (on
`D^b_Coh(X)`), `SchemeDualizing.exists_of_finiteType_over_field`. Define `NormalizedDualizing A ω`
for a Noetherian local ring: `RHom_A(κ, ω) ≅ κ[0]`, equivalently `Ext^i_A(κ, ω) = 0` for `i ≠ 0`
and `Ext^0` one-dimensional, that is, the integer `n` with `RHom_A(κ, ω) ≅ κ[n]` of Lemma 47.15.12
(0A7L) is zero (Stacks, Section 47.16 (0A7M)), with `residue`, `finite_local` (for a finite local
map `A → B` of Noetherian local rings and `ω_A` normalised, `RHom_A(B, ω_A)` is a normalised
dualising complex for `B`; Lemma 47.16.1 (0AX1)), `shift_unique` (a
dualising complex over a local ring is normalised after a unique shift),
`NormalizedDualizing.localization_shift` (`ω_p[−dim A/p]` is normalised over `A_p`). Prove
`coherent_duality`: the properties (1)–(9) of Stacks, Section 48.19 (0AU3) for the pseudofunctor
`f^!` of §2.19 on `D⁺_QCoh` for separated finite-type morphisms of Noetherian schemes:
composition (1); for proper `f`, `f^!` is the restriction of the right adjoint of `Rf_*`, with
duality `Rf_* RHom(K, f^! L) ≅ RHom(Rf_* K, L)` for `K ∈ D⁻_Coh(O_X)` and `L ∈ D⁺_QCoh(O_Y)` (2);
the duality involution `RHom(−, ω_X)` of a dualising complex (3) and compatibility with dualising
complexes (`f^! ω_Y` is dualising on `X`) (4); closed immersions (5), finite morphisms
(`f_* f^! = RHom_{O_Y}(f_* O_X, −)`) (6), effective Cartier divisors (7) and Koszul-regular
immersions (8); and `f^! ≅ Lf^* ⊗ Ω^d_{X/Y}[d]` for `f` smooth and proper of relative dimension
`d` (9; Lemma 48.15.7 (0BRT)). With it prove flat base change `L(g')^* ∘ f^! ≅ (f')^! ∘ Lg^*` on
`D⁺_QCoh` for a cartesian square with `g` flat (Lemma 48.18.1 (0E9U)) and the formula `f^! ≅ f^*`
for étale `f`, open immersions included (Lemma 48.18.2 (0FWI)); neither is in the list of
Section 48.19, and the formula for smooth `f` that is not proper is §2.19's `upperShriek_smooth`.
Define `trace f : Rf_* f^! K → K` for
proper `f` (the counit of §2.19) with `trace_comp`, `trace_baseChange`, `trace_finite` (for finite
`f` it is evaluation at `1`). *Needs:* §2.18, §2.19; Mathlib `DerivedCategory`, `Ext`,
`IsLocalRing.ResidueField`.

**Checks.**
- `k[0]` is dualising over `k`.
- Over a regular local ring of dimension `d`, `A[d]` is
  dualising and normalised.
- For `A = k[x, y]/(x², xy)` localised at the origin, a dualising
  complex has cohomology in two degrees.
- `k[0]` is dualising on `Spec k`; dualising complexes on a disjoint union are pairs.
  On `ℙ¹_k`, `O(−2)[1]` is dualising.
- `k[0]` is normalised over a field. For a DVR `A`, `A[1]` is normalised, whereas
  `A[0]` is dualising but not normalised.
- For `Spec L → Spec K` finite separable, the trace is the
  field trace `L → K`.

### 2.22 Sheaves of algebras, Azumaya algebras and the Brauer group of a scheme

The ring-level splitting theorems and the affine Azumaya criterion of this subsection are in
`Suggested.lean` (see the *Lean:* line); the sheaf-level definitions and theorems are specified in
this README only. Define
`SheafAlgebra X`: a sheaf of associative unital rings `A` on `X` with a central structure map `O_X → A` whose underlying `O_X`-module is quasi-coherent, with `SheafAlgebra.sections`, `hom_ext`, `pullback` (Stacks, Section 59.62 (0A2J)). Define `Azumaya X A` for a quasi-coherent `O_X`-algebra: there is an étale covering `{U_i → X}` and `O_{U_i}`-algebra isomorphisms `A|_{U_i} ≅ Mat_{d_i}(O_{U_i})` with `d_i ≥ 1`, with `Azumaya.local_matrix`, `Azumaya.degree` (the locally
constant function `d`), `Azumaya.pullback`, `Azumaya.tensor`, `Azumaya.opposite`,
`Azumaya.endomorphism` (`End(E)` for `E` finite locally free of positive rank), `azumaya_affine_iff`
(over `Spec R` the condition is Mathlib's `IsAzumaya R A`). Prove `qcohAlgebra_descent`:
quasi-coherent algebras descend along fpqc coverings (§1.1) and the Azumaya property is fpqc local
(Stacks, Section 35.3 (023F), Section 59.62). Prove `azumaya_equivalent_conditions`: for a
quasi-coherent `O_X`-algebra `A` finite locally free as a module **of positive rank at
every point** (equivalently locally faithful), the following are equivalent: `A`
is Azumaya; `A ⊗ A^op → End(A)` is an isomorphism; every geometric fibre `A ⊗ κ(x̄)` is a matrix
algebra of positive degree; `A` is fppf-locally a matrix algebra (Grothendieck, Brauer I, Théorème 5.1, Propositions
5.4–5.5, pp. 210–212). In the affine comparison use precisely the same condition:
`isAzumaya_iff_positive_fibres_mulLeftRight` identifies native `IsAzumaya R A`
with positive rank over every residue field together with bijectivity of
`AlgHom.mulLeftRight R A`, for finite projective `A`. Native `IsAzumaya` includes
`FaithfulSMul R A` (Mathlib, `Algebra/Azumaya/Defs.lean`); global nontriviality of
`A` does not replace it. Positivity is vacuous over the empty scheme.

Export `IsAzumaya.exists_etale_matrix_splitting` in the neutral ring-level API: for a commutative ring `A`, an `A`-algebra `R` with native `IsAzumaya A R`, `0 < d`, and `Module.rankAtStalk (R := A) R = d * d`, there is a commutative `A`-algebra `B` with `Algebra.Etale A B`, `Module.FaithfullyFlat A B`, and `B ⊗[A] R ≃ₐ[B] Matrix (Fin d) (Fin d) B`. Include the finite-cover adapter: from finitely many affine étale splitting charts `Spec Bᵢ → Spec A` whose images jointly cover `Spec A`, form `B = ∏ᵢ Bᵢ`, prove it is étale and faithfully flat over `A`, and assemble the chartwise splittings into the matrix equivalence over this same `B`. This ring-level result supplies both the affine/sheaf equivalence here and the reduced-norm construction in IntegralHeckeAndGaloisDeterminants; the ring-level API is independent of those consumers. Source: Grothendieck, *Le groupe de Brauer I*, Theorem 5.1(ii)–(iii), p.210; the finite-product construction passes from the affine cover to a single algebra.

Define `StabilizedEquivalence A B`: there are finite locally free `E`, `F` of
positive rank at every point with `A ⊗ End(E) ≅ B ⊗ End(F)`, with `refl`, `symm`, `trans`; and
`SchemeBrauerGroup X := Azumaya algebras / ≈`, an abelian group under `⊗` with inverse `A^op`, with
`SchemeBrauerGroup.mk`, `mk_eq_zero_iff` (`A ≅ End(E)`), `mk_tensor`, `mk_opposite`, `pullback f :
Br(Y) → Br(X)` (a group homomorphism, functorial), `brauer_affine_iff` (for `X = Spec R` and any
commutative ring `R`, every class is `mk` of the sheaf of an `R`-algebra `A` with native
`IsAzumaya R A`, by `azumaya_affine_iff`, and two such classes are equal iff
`A ⊗_R End_R(P) ≃ₐ[R] B ⊗_R End_R(Q)` for finite projective `R`-modules `P`, `Q` of positive rank
at every prime), `brauer_field` (for `Spec K`, Mathlib's `BrauerGroup K`). Mathlib's `BrauerGroup`
is defined over fields only, so `brauer_field` is the only comparison with it; for a ring `R`,
`Br(R)` below abbreviates `SchemeBrauerGroup (Spec R)`. Define
`CohomologicalBrauer X := (GmEtale X).H 2`'s torsion subgroup `Br′(X)` with `inclusion`, `mem_iff`,
`pullback`. For affine `X` and an Azumaya algebra over `Γ(X,O_X)` finite projective as a module,
`azumayaClass` takes values in `H²(X_ét,𝔾_m)`, with `azumayaClass_tensor` and
`azumayaClass_torsion` for a constant positive rank `d²` (Grothendieck, Brauer I, §2,
pp. 204–205; Brauer II, Proposition 1.4). This input describes the affine case; it does not
supply a construction from an arbitrary sheaf algebra on a non-affine scheme. For every scheme
`X`, the class map `SchemeBrauerGroup.toH2 : Br(X) → H²(X_ét, 𝔾_m)` is built from
`Azumaya.trivializationGerbeClass`: the gerbe of local splittings, its band by `𝔾_m`,
descent of splitting isomorphisms, the associated `H²` class, tensor and pullback
laws, and agreement with `azumayaClass` on affines; this construction is part of this target.
The classification of such gerbes and the comparison with a nonabelian central-extension
boundary are outside it. The image of `toH2` need not be torsion. Prove
`SchemeBrauerGroup.toCohomologicalBrauer`: if `X` is quasi-compact or connected, `toH2` factors
through `Br′(X)` as a group homomorphism, compatible with `pullback` along every morphism between
such schemes. On connected `X` the degree is a constant `d` and the class is killed by `d`
(Stacks, Lemma 59.62.2 (0A2L)); on quasi-compact `X` the locally constant degree takes finitely
many values, `X` is the finite disjoint union of the open and closed loci where it is constant, and
the class is killed by the least common multiple of those degrees (Stacks, Section 59.62 (0A2J),
the discussion after Lemma 59.62.2). Every comparison of `Br(X)` with `Br′(X)` below is for such `X`.
Prove `brauer_regular_injectivity`: for **affine** `X` regular
integral and Noetherian, `Br(X) → Br(K(X))` is injective and `Br(X)` is torsion
(Grothendieck, Brauer II, Bourbaki exposé 297, Proposition 1.4, Lemme 1.9, Corollaires 1.8,
1.10, pp. 291–293). For regular Noetherian affine `X` of dimension `≤ 2`, the class map
identifies `Br(X)` with `Br′(X)` (ibid., Théorème 2.1 and Corollaire 2.2, p. 296). Prove `brauer_kummer_sequence`: for `n` invertible on `X`, `0 → Pic(X)/n → H²(X_ét, μ_n) → Br′(X)[n] → 0` (Stacks, Lemma 59.28.1 (03PL) and the long exact sequence after Remark 59.28.2 (03PM)). Prove `brauer_henselian_local`: for a henselian local ring `R` with residue field `k`, `Br(R) → Br(k)` is an isomorphism (Grothendieck, Brauer I, Théorème 6.1, p. 214); the finite-field case `Br(k) = 0` is Tau Ceti's `subsingleton_brauerGroup_of_finite`. Prove `brauer_hochschildSerre_sequence`: for a smooth geometrically integral variety `X` over `k`, `X̄ = X_{k^s}`, and `Γ(X̄,O)^× = k^{s×}` (in particular for proper geometrically integral `X`), the exact sequence `0 → Pic(X) → Pic(X̄)^{G_k} → Br(k) → ker(Br′(X) → Br′(X̄)) → H¹(G_k, Pic(X̄)) → H³(G_k, k^{s×})` from §2.15's
Hochschild–Serre spectral sequence and Hilbert 90. Source: David Harari,
[Étale cohomology and Brauer groups](https://www.imo.universite-paris-saclay.fr/~david.harari/enseignement/m2brauer23/etalbrauer.pdf),
Theorem 7.1 and Remark 3.35: the constant-unit hypothesis identifies the bottom row, and the
low-degree edge sequence gives the displayed maps. Harpaz–Wittenberg 2023, §3, display (3.1),
Remark 3.1, pp. 8–9, is the characteristic-zero homogeneous-space specialization with finite
geometric stabilizer. *Needs:* §1.1,
§2.4, §2.9, §2.11, §2.15; Mathlib `IsAzumaya`, `BrauerGroup`, `Matrix`; Tau Ceti
`brauerCohomologyEquiv`, `subsingleton_brauerGroup_of_finite`; AlgebraicVectorBundles L0B.

**Checks.**
- Over a field the rank-zero matrix algebra has bijective
  `mulLeftRight` but fails native `IsAzumaya`.
- Over `k × k`, the algebra `k` via the first
  projection is nonzero but unfaithful and not Azumaya; its second fibre has rank zero.
- The zero ring over itself is Azumaya, preserving the empty-base case.

- For `X = 𝔾_m/ℝ`, `Pic(X_ℂ) = 0` but
  `(−1,t)` is a nonconstant algebraic Brauer class: evaluation at `t=1` is split
  and at `t=−1` is the Hamilton class. The unit `t` violates
  `Γ(X_ℂ,O)^× = ℂ^×`, so the constant-unit Hochschild–Serre sequence excludes `X`.
- For a non-affine `X` an arbitrary Azumaya sheaf
  need not be the sheaf associated to a finite projective algebra over `Γ(X,O)`.
  The affine comparison requires `IsAffine X`; a global algebra input alone
  cannot establish the non-affine equality.
- `Mat_2(O_X)` is a sheaf algebra with sections `Mat_2(k)` on `Spec k`; `O_X` is
  the scalar algebra. Noncommutative algebras such as `Mat_2(ℚ)` are admitted.
- Matrix algebras are Azumaya, with the scalar algebra of degree one. The dual
  numbers over `k` are finite free but not Azumaya: their fibre is not a matrix
  algebra. The Hamilton quaternions over `ℝ` are Azumaya of degree two.
- `Mat_n(O_X) ≈ O_X` for positive `n`; over `Spec k` this is Brauer equivalence of
  central simple algebras. Allowing zero-rank stabilising bundles would make every
  algebra equivalent to zero, so they are excluded.
- On `Spec ℂ`, both `Br` and `Br′` are zero. On `Spec ℝ`, the class map identifies
  both with `ℤ/2`, carrying the Hamilton quaternion class to the nonzero element;
  this tests surjectivity as well as injectivity. A non-torsion class of `H²` is excluded from `Br′`.
- The rank-one scalar algebra on an affine scheme has zero class.
- The empty affine scheme has zero second cohomology.
- A matrix algebra has zero Azumaya class; the real quaternion class is nonzero
  of order two. Over `Spec K` the cohomological class agrees, via
  `brauerCohomologyEquiv`, with the class in `BrauerGroup K`. The modules underlying
  `ℍ` and `Mat_2(ℝ)` are isomorphic but their Brauer classes differ.
- `Br(Spec ℤ) = 0`, and `Br(ℤ_p) = Br(𝔽_p) = 0`.
- Over `ℤ`, which is not a field, `brauer_affine_iff` is stated
  through native `IsAzumaya ℤ`: `Mat_2(ℤ)` is Azumaya with zero class (`P = ℤ²`, `Q = ℤ`), while
  the Lipschitz order `ℤ⟨i, j⟩` with `i² = j² = −1`, `ij = −ji` is free of rank four and not
  Azumaya, its fibre at `2` being commutative.
- On `X = ⨿_{n ≥ 1} Spec ℚ_p`, the central division algebra of
  invariant `1/n` on the `n`th component is an Azumaya algebra of unbounded degree. Its class in
  `H²(X_ét, 𝔾_m) = ∏_n Br(ℚ_p)` has restriction of order `n` to the `n`th component, so no positive
  integer kills it; `X` is neither quasi-compact nor connected, and `toH2` does not land in
  `Br′(X)`.
- On `Spec ℝ ⊔ Spec ℚ_p` with `ℍ` on the first component
  and the division algebra of invariant `1/3` on the second, the degrees are `2` and `3` and the
  class is killed by `6` and by no smaller positive integer.

*Lean:* `IsAzumaya.exists_etale_matrix_splitting`,
`IsAzumaya.etale_matrix_splitting_of_finite_cover`,
`Brauer.isAzumaya_iff_positive_fibres_mulLeftRight`.

### 2.23 Equivariant sheaf cohomology

This subsection specifies the strand `Equivariant` in this README only (`Suggested.lean` has no
declaration for it). For a
ringed space `X` (a scheme) with a left action of a discrete group `Γ` by ringed-space
automorphisms `act : Γ →* Aut X`, define `EquivariantModules X Γ act`, the category of
`Γ`-equivariant `O_X`-modules: an `O_X`-module `F` with isomorphisms `φ_γ : γ^* F ≅ F` satisfying
the cocycle condition (Kings–Sprang 2019, Appendix A.1, Definitions A.1–A.3, (A.1.1), pp. 79–80;
Grothendieck 1957, Chapitre V, §5.1, Proposition 5.1.1, p. 196). API: `abelian` (kernels and
cokernels computed underlying), `forget` (exact, faithful; `forget_exact`), `hom_eq_invariants`
(`Hom_Γ(F, G) = Hom(F, G)^Γ`), `isGrothendieckAbelian` (with the generators `L(U)`, hence enough
injectives), `trivialGroupEquiv`, `transport` along isomorphisms. Define `ind` (`⊕_γ γ^* F`) and
`coind` (`∏_γ γ_* F`) with `indForgetAdj`, `forgetCoindAdj`, `coind_injective` (coinduction
preserves injectives), `forget_injective` (equivariant injectives are injective), `unit_mono`
(Grothendieck 1957, §5.1, the reduction to modules, p. 196). Prove `coinducedSections_acyclic`: for
an injective equivariant module `I`, `Γ(X, I)` is an acyclic `Γ`-module (`H^p(Γ, Γ(X, I)) = 0` for
`p > 0`), and `Γ(X, −)^Γ = Γ(Γ, −) ∘ Γ(X, −)` on injectives (Kings–Sprang 2019, Appendix A.1,
display (A.1.1), p. 80). Define `invariantSections F := Γ(X, F)^Γ` and the equivariant cohomology
`equivariantCohomology F n := R^n (invariantSections) F`, with `equivariantCohomology_zero`,
`equivariantCohomology_trivial_group` (for `Γ = 1` it is `H^n(X, F)`), `equivariantCohomology_δ`;
`equivariantExt F G n := Ext^n` in `EquivariantModules` with `equivariantExt_zero`;
`equivariantCohomologyWithSupport Z F n` for a `Γ`-stable closed `Z`, with the localisation
sequence; and the two spectral sequences `H^p(Γ, H^q(X, F)) ⇒ H^{p+q}_Γ(X, F)` and `H^p(Γ, Ext^q(F, G)) ⇒ Ext^{p+q}_Γ(F, G)` (Kings–Sprang 2019, Appendix A.1, Definition A.2, (A.1.1), p. 80). *Needs:*
§2.1, §2.2, §2.7; Mathlib `Action`, `Abelian`, `IsGrothendieckAbelian`, `groupCohomology`.

**Checks.**
- For `Γ = 1`, `forget` is an equivalence.
- For `X` a point with `O = ℤ` and `Γ = ℤ/2`, the category is
  `ℤ[ℤ/2]`-modules, and `ℤ` with the sign action is not isomorphic to `ℤ` with the trivial action.
- For `F = G = O_X` with the trivial linearisation, `Hom_Γ = Γ(X, O)^Γ`.
- For `Γ = ℤ` acting on `X = ℝ` by translation, `O_X` with its
  translation linearisation is an equivariant module but not an object of Mathlib's `Action` (the
  action moves the base).
- For the trivial group, coinduction is the identity. On a point with group `ℤ/2`,
  `Coind(ℤ) = ℤ[ℤ/2]`; in general `Γ(X, Coind F) = Map(Γ, Γ(X,F))`.
  For `Γ = ℤ`, induction gives `ℤ[ℤ]`, whereas coinduction gives all maps `ℤ → ℤ`.
- For `X` a point, `H^n_Γ(X, F) = H^n(Γ, F)` (group
  cohomology).
- For `Γ` finite acting freely on `X` with quotient
  `Y = X/Γ` and `F = π^* G`, `H^n_Γ(X, F) = H^n(Y, G)`.

### 2.23a Character eigenparts of modules and quasi-coherent sheaves

This subsection continues the strand `Equivariant` of §2.23 and is specified in this README only
(`Suggested.lean` has no declaration for it).

Modules. Let `R` be a commutative ring, `G` a group and `ψ : G → R^×` a character (a group
homomorphism); `R(ψ)` is `R` with `g` acting as `ψ(g)`, Tau Ceti's
`Representation.ofLinearCharacter ψ`. For an `R`-module `M` with an `R`-linear left action `ρ` of
`G` (Mathlib's `Representation R G M`), the `ψ`-eigenpart
`M^ψ = {m ∈ M : g · m = ψ(g) m for every g ∈ G}` is Tau Ceti's `Representation.charEigenspace ρ ψ`,
defined as `⨅ g, Module.End.eigenspace (ρ g) (ψ g)`, with no condition on `G` or on its order in
`R`; it is `G`-stable, `g` acting on it as `ψ(g)`. EulerSystemsCyclotomicMainConjecture §0.18
defines its `χ`-components by the same expression, so the two carriers agree by definition; no
result of that roadmap or of PadicMeasuresIwasawaAlgebras §4.6 (character idempotents and isotypic
decompositions) is an input here. The library has, in
`TauCeti/RepresentationTheory/LinearCharacter/Eigenspace.lean`, the membership criterion
`Representation.mem_charEigenspace_iff`, the kernel form `Representation.charEigenspace_eq_iInf_ker`,
functoriality in intertwining maps (`Representation.IntertwiningMap.charEigenspaceMap`, with
`Representation.IntertwiningMap.charEigenspaceMap_id`,
`Representation.IntertwiningMap.charEigenspaceMap_comp` and
`Representation.IntertwiningMap.charEigenspaceMap_injective`), the twist
`Representation.charEigenspace_eq_invariants_charTwist` (`M^ψ` is the module of invariants of `ρ`
twisted by `ψ⁻¹`, `Representation.charTwist`) and `Representation.charEigenspace_one` (`M^1` is
Mathlib's `Representation.invariants`); and, for finite `G`, the character sum
`Representation.charSum`, `N_ψ = Σ_g ψ(g)⁻¹ ρ(g)`, which lands in `M^ψ` and acts on it as `|G|`, so
that `|G|⁻¹ N_ψ` is an idempotent with range `M^ψ` when `|G|` is a unit
(`Representation.range_charSum`), and then `M ↦ M^ψ` is exact
(`Representation.IntertwiningMap.charEigenspaceMap_surjective`,
`Representation.IntertwiningMap.exact_charEigenspaceMap`). Invariance is tested on a generating set
(`Representation.mem_invariants_iff_of_closure_eq_top`,
`TauCeti/RepresentationTheory/Invariants.lean`), and invariants commute with flat base change for
`G` finitely generated (`Representation.invariantsBaseChangeEquiv`) and with every base change
when `G` is finite and `|G|` is a unit (`Representation.invariantsBaseChangeEquivOfIsUnit`). The
module-level targets are the eigenpart forms of these and the statements that the sheaves below
use:

- `charEigenspace_eq_ker`: for a generating set `S` of `G`, `M^ψ` is the kernel of the `R`-linear
  map `M → ∏_{g ∈ S} M`, `m ↦ (g · m − ψ(g) m)_g`; for finitely generated `G`, `S` can be chosen
  finite, and then the product is finite.
- `charEigenspaceHomEquiv`: the library has the `R`-linear
  equivalence `f ↦ f(1)` from intertwining maps `R(ψ) → M` onto the weight space
  `Representation.weightSpace ρ ((Units.coeHom R).comp ψ)`
  (`Representation.intertwiningMapOfLinearCharacterEquiv ψ ρ`,
  `TauCeti/RepresentationTheory/LinearCharacter/Intertwining.lean`), and
  `Representation.weightSpace_eq_iInf_eigenspace` (`TauCeti/RepresentationTheory/WeightSpace.lean`)
  writes that weight space as `⨅ g, Module.End.eigenspace (ρ g) (ψ g)`, which is
  `Representation.charEigenspace ρ ψ` by definition. The targets are the equivalence
  `f ↦ f(1)` from intertwining maps `R(ψ) → M` onto `M^ψ` obtained by transport along that
  equality, and its
  naturality in `M`: for an intertwining map `u : M → M'` it carries `f ↦ u ∘ f` to
  `Representation.IntertwiningMap.charEigenspaceMap u` (for `ψ = 1` this follows from Mathlib's
  `Rep.invariantsAdjunction`). Hence `M ↦ M^ψ` preserves all limits, in particular it is left exact
  (`0 → M' → M → M''` exact gives `0 → M'^ψ → M^ψ → M''^ψ` exact), and for finitely generated `G`,
  `R(ψ)` being then finitely presented over `R[G]`, it commutes with filtered colimits.
- `charEigenspace_linHom`, `charEigenspace_tprod`: for an `R`-module `N` with trivial action,
  `Hom_R(N, M)^ψ = Hom_R(N, M^ψ)` (Mathlib's `Representation.linHom`, `G` acting through `M`) for
  every `G`, and the natural map `N ⊗_R M^ψ → (N ⊗_R M)^ψ` (Mathlib's `Representation.tprod`) is an
  isomorphism when `N` is flat and `G` finitely generated, a flat tensor product preserving the
  kernel of a map to a finite product.
- `charEigenspaceBaseChangeEquiv`: for an `R`-algebra `R'` and `ψ'` the composite
  `G → R^× → R'^×`, the natural `R'`-linear map `R' ⊗_R M^ψ → (R' ⊗_R M)^{ψ'}` is an isomorphism
  when `R'` is flat over `R` and `G` is finitely generated, and for every `R'` when `G` is finite
  and `|G|` is a unit of `R`. So eigenparts commute with localisation and, for `R` Noetherian, `M`
  finite and `G` finitely generated, with adic completion (Mathlib's
  `AdicCompletion.flat_of_isNoetherian`). For non-flat `R'` the map need not be surjective, already
  for `G` of prime order (Checks).

Linearisations. Let `G` act on a scheme `X` by `act : G →* Aut X`, so `act(gh) = act(g) ∘ act(h)`;
write `g^*` for pull-back along `act(g)`, so that `(gh)^* ≅ h^* g^*`. For an `O_X`-module `F` with
`φ_g : g^* F ≅ F` (§2.23) the cocycle condition reads `φ_{gh} = φ_h ∘ h^*(φ_g)` for all `g, h`, and
it forces `φ_1 = id`. For a section `s` of `F` over an open `U`, `φ_g(g^* s)` is a section over
`act(g)⁻¹(U)`, and `s ↦ φ_g(g^* s)` is a right action; the left action used in this subsection and
in §2.23b is `g · s := φ_{g⁻¹}((g⁻¹)^* s)`, a section over `act(g)(U)`. On `O_X` with its canonical
linearisation (the canonical isomorphisms `g^* O_X ≅ O_X`) it is `g · f = f ∘ act(g)⁻¹`, and on `F`
it is semilinear, `g · (f s) = (g · f)(g · s)`. When `G` acts trivially on `X` the cocycle
condition reads `φ_{gh} = φ_h ∘ φ_g`, and `g` acts on `F` as `φ_g⁻¹`, by `O_X`-linear automorphisms.
A closed subscheme `i : Z → X` with ideal sheaf `I` is `G`-stable as a closed subscheme if
`act(g)⁻¹(Z) = Z` as closed subschemes for every `g`, that is `g · I = I` in `O_X`; stability of the
underlying closed set does not suffice (Checks). The following constructions in
`EquivariantModules`, with this action on sections, are API:

- `EquivariantModules.tensor`: `E ⊗ F` with `g^*(E ⊗ F) ≅ g^* E ⊗ g^* F` followed by
  `φ^E_g ⊗ φ^F_g`, so that `g · (e ⊗ s) = (g · e) ⊗ (g · s)`; in particular the powers `L^{⊗k}` of an
  equivariant invertible `L`.
- `EquivariantModules.idealSheaf`, `EquivariantModules.restrict`: for `Z` `G`-stable as a closed
  subscheme, `I` and `I·F` are equivariant submodules of `O_X` and of `F`; `G` acts on `Z` by the
  `act_Z(g)` with `i ∘ act_Z(g) = act(g) ∘ i`, and `i^* F` is equivariant on `Z` with
  `act_Z(g)^* i^* F ≅ i^* g^* F` followed by `i^*(φ_g)`, so that `F/I F = i_* i^* F` as equivariant
  modules.
- `EquivariantModules.pullbackOfInvariant`: for a `G`-invariant `q : X → Y` (`q ∘ act(g) = q` for
  every `g`) and an `O_Y`-module `E`, `q^* E` with the canonical isomorphisms
  `g^* q^* E ≅ (q ∘ act(g))^* E = q^* E`; its sections `q^* e` are invariant, `q^* O_Y = O_X` with
  the canonical linearisation, and `q^*` takes tensor products to `EquivariantModules.tensor`.

Sheaves. Let `F` be an `O_X`-module with a left action of `G` by `O_X`-linear automorphisms (for `G`
acting trivially on `X`, an object of `EquivariantModules` with the action above) and
`ψ : G → Γ(X, O_X)^×` a character (for an `R`-scheme, a character with values in `R^×` composed
with the structure map). Define `eigenSheaf F ψ`, written `F^ψ`, as the subsheaf `U ↦ Γ(U, F)^ψ` of
the representations `Γ(U, F)` over `Γ(U, O_X)` (with `ψ` restricted to `U`), whose restriction maps
are intertwining maps: the kernel of the `O_X`-linear map `F → ∏_{g ∈ G} F`,
`s ↦ (g · s − ψ(g) s)_g`, a `G`-stable `O_X`-submodule. API:

- For every `G`: `eigenSheaf_sections` (`Γ(U, F^ψ) = Γ(U, F)^ψ` for every open `U`);
  `eigenSheaf_hom` (for an `O_X`-module `E` with trivial action, the `ψ`-eigenpart of the sheaf
  `Hom(E, F)`, `G` acting through `F`, is the sheaf `Hom(E, F^ψ)`); `eigenSheaf_pushforward`
  (`f_*(F^ψ) = (f_* F)^ψ` for `f : X → S` and `ψ` with values in `Γ(S, O_S)^×`, as `f_*` preserves
  limits).
- For finitely generated `G`: `eigenSheaf_stalk` (`(F^ψ)_x = (F_x)^ψ`, taking stalks being exact);
  `eigenSheaf_isQuasicoherent` (`F` quasi-coherent implies `F^ψ` quasi-coherent, and on an affine
  open `U = Spec A` it is the sheaf associated with the `A`-module `Γ(U, F)^ψ`);
  `eigenSheaf_coherent` (`X` locally Noetherian and `F` coherent imply `F^ψ` coherent, as a
  quasi-coherent submodule of a coherent module); `eigenSheaf_flatPullback` (for flat `h : X' → X`
  and `ψ` pulled back along `h`, the map `h^*(F^ψ) → (h^* F)^ψ` is an isomorphism, `h^*` being exact;
  for `X` over `R` and flat `R → R'` this is the compatibility of `F^ψ` with base change to `X_{R'}`);
  `eigenSheaf_tensor` (`E ⊗ F^ψ ≅ (E ⊗ F)^ψ` for a flat `O_X`-module `E` with trivial action, for
  instance `E` locally free).
- For finite `G` with `|G|` invertible on `X`: `|G|⁻¹ N_ψ` is an `O_X`-linear idempotent
  endomorphism of `F` with image `F^ψ` (`Representation.range_charSum` on sections), so `F^ψ` is a
  direct summand of `F`, and `(−)^ψ` is exact on `O_X`-modules and commutes with every pullback.

Push-forward to a quotient. Let `q : X → Y` be `G`-invariant. For `F` in
`EquivariantModules X G act` and `V ⊆ Y` open, `q⁻¹V` is `G`-stable and the left action maps
`Γ(q⁻¹V, F)` to itself; the functions `q^* f`, `f ∈ Γ(V, O_Y)`, being invariant, this makes `q_* F`
an `O_Y`-module with a left action of `G` by `O_Y`-linear automorphisms. Define
`quotientEigenSheaf q F ψ := (q_* F)^ψ` for `ψ : G → Γ(Y, O_Y)^×`, with `quotientEigenSheaf_one`
(`Γ(Y, (q_* F)^1) = Γ(X, F)^G`, §2.23's `invariantSections F`; for the quotient `q : X → X/G` of
§1.17, with `G` finite and `X` projective over a Noetherian scheme, `(q_* O_X)^1 = O_{X/G}`),
`quotientEigenSheaf_projection` (for `E` locally free of finite rank on `Y`, with `q^* E` linearised
by `EquivariantModules.pullbackOfInvariant` and `G` acting trivially on `E`, the projection map
`E ⊗ q_* F → q_*(q^* E ⊗ F)` is a `G`-equivariant isomorphism, as one sees where `E` is free; hence
`(q_*(q^* E ⊗ F))^ψ ≅ E ⊗ (q_* F)^ψ` for finitely generated `G`) and `quotientEigenSheaf_coherent`
(for `q` finite, `Y` locally Noetherian, `F` coherent and `G` finitely generated, `q_* F` and
`(q_* F)^ψ` are coherent).

*Needs:* §0.4 (quasi-coherence of `q_* F`), §1.17 (the quotient `X/G` with `O_{X/G} = (q_* O_X)^G`),
§2.23; Mathlib `Representation`,
`Representation.invariants`, `Representation.IntertwiningMap`, `Representation.linHom`,
`Representation.tprod`, `Rep.invariantsAdjunction`, `Module.End.eigenspace`, `Module.Flat`,
`AdicCompletion.flat_of_isNoetherian`, `SheafOfModules`; Tau Ceti `Representation.charEigenspace`
and the lemmas on it named above, `Representation.ofLinearCharacter`, `Representation.charTwist`,
`Representation.weightSpace`, `Representation.weightSpace_eq_iInf_eigenspace`,
`Representation.intertwiningMapOfLinearCharacterEquiv`,
`Representation.mem_invariants_iff_of_closure_eq_top`, `Representation.invariantsBaseChangeEquiv`,
`Representation.invariantsBaseChangeEquivOfIsUnit`,
`AlgebraicGeometry.Scheme.Modules.isQuasicoherent_kernel`,
`AlgebraicGeometry.Scheme.Modules.isQuasicoherent_biprod`,
`AlgebraicGeometry.Scheme.Modules.isFinitePresentation_pushforward_of_isFinite` (coherence of `q_* F`
for `q` finite and `Y` locally Noetherian),
`TauCeti.AlgebraicGeometry.FinitelyPresentedSheaf` (coherent sheaves).

**Checks.**
- `G = ℤ/2 = ⟨σ⟩` acting on `M = ℤ[t]` by `t ↦ −t`: `M^1 = ℤ[t²]`, `M^{sgn} = t ℤ[t²]` and
  `M = M^1 ⊕ M^{sgn}`, although `2` is not invertible. The image of the character sum `N_1 = 1 + σ`
  is `2ℤ[t²] ≠ M^1`: defining the eigenpart as the image of `N_ψ` gives the wrong module when `|G|`
  is not invertible. Over `ℤ[1/2]` the two eigenparts are the images of `(1 ± σ)/2`.
- For the trivial group `M^ψ = M`; over the zero ring every eigenpart is zero. For `ψ = 1` the
  eigenpart is Mathlib's `Representation.invariants` (`Representation.charEigenspace_one`).
- Non-flat base change: `R = ℤ[ζ_p]`, `G = ℤ/p = ⟨σ⟩`, `ψ(σ) = ζ_p` and `M = R` with trivial action.
  Then `M^ψ = 0`, since `(ζ_p − 1) m = 0` forces `m = 0` in the domain `R`. Along
  `R → R/(1 − ζ_p) = 𝔽_p`, where `p` becomes `0`, the character becomes trivial and
  `(𝔽_p)^{ψ'} = 𝔽_p ≠ 0 = 𝔽_p ⊗_R M^ψ`. For `p = 2` this is `ℤ` with `ψ(σ) = −1`, reduced modulo `2`.
- Over `𝔽_p` with `G = ℤ/p`, the augmentation `𝔽_p[G] → 𝔽_p` is surjective, but its restriction
  to invariants, from `𝔽_p · Σ_g g` to `𝔽_p`, is zero (`Σ_g g ↦ p = 0`): `(−)^1` is not right exact,
  so no idempotent of `𝔽_p[G]` computes it.
- Let `ζ` be a primitive cube root of unity, `R = ℤ[ζ]`, and `G = ℤ/3 = ⟨σ⟩` act on
  `X = 𝔸¹_R = Spec R[t]` by `act(σ)^♯ t = ζ t`. With the canonical linearisation of `O_X`,
  `σ · t = t ∘ act(σ)⁻¹ = ζ⁻¹ t`, and `Γ(X, O_X)^ψ = t · R[t³]` for `ψ(σ) = ζ⁻¹`; the right action
  `s ↦ φ_σ(σ^* s)` sends `t` to `ζ t`, so it would put `t` in the eigenpart of `ψ(σ) = ζ` instead.
- Over `R = κ[ε]/(ε²)`, `κ` a field of characteristic `p > 0`, let `G = ℤ/p = ⟨σ⟩` act on
  `X = 𝔸¹_R = Spec R[u]` by `act(σ)^♯ u = u + ε` (of order `p`, as `pε = 0`). The zero section
  `Z = V(u)` and `act(σ)⁻¹(Z) = V(u + ε)` have the same underlying closed set, but
  `(u + ε) ≠ (u)`, so `Z` is `G`-stable as a set and not as a closed subscheme.
- On `X = Spec A` with `F` associated with `M` and `G` finitely generated, `F^ψ` is associated with
  `M^ψ`. For
  `F = O_X ⊕ O_X` with `G = ℤ/2` exchanging the summands, `F^1` is the diagonal and `F^{sgn}` the
  antidiagonal `{(a, −a)}`, both isomorphic to `O_X`; they span `F` when `2` is invertible on `X`,
  and on a scheme of characteristic `2` both are the diagonal.
- `G = ℤ/2` acting on `X = 𝔸¹_ℤ` by `t ↦ −t` with `q : X → Y = Spec ℤ[t²]`: `(q_* O_X)^1 = O_Y` and
  `(q_* O_X)^{sgn} = t · O_Y` is invertible. Along the non-flat `ℤ → 𝔽_2` the action becomes trivial,
  and `𝔽_2 ⊗ (q_* O_X)^1 = 𝔽_2[t²]` is not `(𝔽_2 ⊗ q_* O_X)^1 = 𝔽_2[t]`.

### 2.23b Equivariant surjectivity of restriction to finitely many sections

This subsection is specified in this README only. Let `R` be a Noetherian ring, `X → Spec R`
projective, `G` a finite group acting on `X` by `R`-automorphisms, `L` an ample invertible
`O_X`-module with a `G`-linearisation and `F` a `G`-equivariant coherent `O_X`-module (§2.23); the
tensor products `L^{⊗k} ⊗ F` carry the linearisation of §2.23a's `EquivariantModules.tensor`, and
`G` acts `R`-linearly on sections by the left action of §2.23a. Let `x_1, …, x_r` be sections of
`X → Spec R` with pairwise disjoint images, `i : Z → X` the closed immersion of their union (so
`Z ≅ ⨿_{j ≤ r} Spec R`), assumed `G`-stable as a closed subscheme (§2.23a), and `I ⊆ O_X` its ideal
sheaf. For an equivariant coherent `E`, `G` acts on `H⁰(Z, i^* E)` (`EquivariantModules.restrict`)
and on `Ê_Z := lim_n H⁰(X, E/IⁿE)`, the sections of the completion of `E` along `Z`, and the
restriction `Ê_Z → H⁰(Z, i^* E)` (the term `n = 1`) is `G`-equivariant. Prove
`equivariant_restriction_surjective`: if each of the restrictions `F̂_Z → H⁰(Z, i^* F)` and
`L̂_Z → H⁰(Z, i^* L)` has a `G`-equivariant `R`-linear section, then for every character
`ψ : G → R^×` there is `k_0` such that for all `k ≥ k_0` the restriction
`H⁰(X, L^{⊗k} ⊗ F)^ψ → H⁰(Z, i^*(L^{⊗k} ⊗ F))^ψ` of §2.23a's eigenparts is surjective (Silliman
2020, Proposition 8.2 and its proof, pp. 37–38). No condition is put on the order of `G` in `R`, on
stabilisers, or on flatness of `X` or `F` over `R`. One `k_0` serves all characters when `G` has
finitely many characters with values in `R^×`, as for reduced `R`, which embeds in the finite
product of the fields `R_𝔭` at its minimal primes `𝔭`, each containing at most `|G|` roots of
`T^{|G|} − 1`; and when `R` is finite over a field (Route, (d)). Prove also
`equivariant_restriction_surjective_of_isUnit`: if `|G|` is a unit of `R`, there is `k_0` such
that for all `k ≥ k_0` and every character `ψ : G → R^×` the same restriction is surjective, with
no hypothesis on sections. Beyond these cases the unit makes no claim on one `k_0` for all
characters.

Route. By §1.17, `q : X → Y := X/G` is finite, its fibres are `G`-orbits, `Y` is projective over
`R`, and for some `N > 0` an ample `L_Q` on `Y` has `q^* L_Q ≅ L^{⊗N|G|}` compatibly with the
linearisations (§1.17's norm `⊗_g g^* L` is `L^{⊗|G|}` through the linearisation of `L`). Put
`E_k := L^{⊗k} ⊗ F`, so that `I E_k = L^{⊗k} ⊗ I F`.
(a) Identifying `H⁰(Z, i^* E_k)` with the summand of `H⁰(Z, i^* L)^{⊗_R k} ⊗_R H⁰(Z, i^* F)` cut
out by the `G`-invariant diagonal idempotent of `H⁰(Z, O_Z)^{⊗_R (k+1)} ≅ R^{r^{k+1}}`, then
applying the `R`-tensor product of the two given sections and multiplying,
`L̂_Z^{⊗_R k} ⊗_R F̂_Z → (Ê_k)_Z`, gives a `G`-equivariant `R`-linear section `s_k` of
`(Ê_k)_Z → H⁰(Z, i^* E_k)`.
(b) Apply the left exact functor `(q_*(−))^ψ` (§2.23a) to `0 → I E_k → E_k → i_* i^* E_k → 0`; the
last map stays surjective. Its cokernel `C` is coherent and supported on `q(Z)`, and
`q⁻¹(q(Z)) = Z` as sets, `Z` being `G`-stable. Fix `y ∈ q(Z)` over `𝔭 ∈ Spec R`, put
`A := O_{Y,y}`, `M := (q_* E_k)_y` and `T := (q_* i_* i^* E_k)_y = M/IM`, and let `Â` be the
completion of `A` along the ideal of `q(Z)`, faithfully flat over `A`
(`AdicCompletion.flat_of_isNoetherian`, `AdicCompletion.faithfullyFlat_of_le_jacobson`). On `M`
that ideal and `I` define the same topology, so `M ⊗_A Â = lim_n M/IⁿM`, which receives `(Ê_k)_Z`
equivariantly, and `T ⊗_A Â = T`. As eigenparts commute with stalks and with `⊗_A Â` (§2.23a),
`C_y = 0` once `(M ⊗_A Â)^ψ → T^ψ` is onto. Now `T` is the `G`-stable summand of
`H⁰(Z, i^* E_k)_𝔭` at the points `x_j(𝔭)` with `q(x_j(𝔭)) = y`, so every element of `T^ψ` is the
image of some `t/b` with `t ∈ H⁰(Z, i^* E_k)^ψ` and `b ∈ R ∖ 𝔭`, and `s_k(t)/b ∈ (M ⊗_A Â)^ψ` maps
to it, `b` being a unit of `A`.
(c) For `k = a + mN|G|` with `0 ≤ a < N|G|`, `I E_k ≅ q^* L_Q^{⊗m} ⊗ I E_a` equivariantly, so
`(q_*(I E_k))^ψ ≅ L_Q^{⊗m} ⊗ (q_*(I E_a))^ψ` (`quotientEigenSheaf_projection`), with
`(q_*(I E_a))^ψ` coherent (`quotientEigenSheaf_coherent`). By `ample_serre_vanishing` (§2.6) on
`Y` its `H¹` vanishes for `m ≥ m_a`, and then
`H⁰(X, E_k)^ψ = H⁰(Y, (q_* E_k)^ψ) → H⁰(Y, (q_* i_* i^* E_k)^ψ) = H⁰(Z, i^* E_k)^ψ` is onto by
(b); so `k_0 := max_a (a + m_a N|G|)` works. When there are finitely many characters, the largest
of these `k_0` over all `ψ` serves them all.
(d) When `R` is finite over a field `κ`, the `m_a` of (c) can be chosen independently of `ψ`. The
characters `G → R^×` are the `κ`-points of the affine `κ`-scheme `C` of finite type that represents
`κ' ↦ Hom(G, (R ⊗_κ κ')^×)`, and the universal character defines, on `Y ×_κ C`, a map
`φ : 𝒜 → ∏_{g ∈ G} 𝒜`, `s ↦ (g · s − ψ(g) s)_g`, where `𝒜` is the pull-back of `q_*(I E_a)`, flat
over `C`. Noetherian induction with Tau Ceti's generic flatness
`Module.exists_flat_localizedModule_away_of_finiteType`, applied on a finite affine cover of `Y`,
covers `C(κ)` by finitely many affine integral locally closed `C_i ⊆ C` over which `coker φ` is
flat; then `ker φ` on `Y ×_κ C_i` is flat over `C_i`, and its fibre at `ψ ∈ C_i(κ)` is
`(q_*(I E_a))^ψ`. `Y ×_κ C_i` is proper over the Noetherian ring `R ⊗_κ O(C_i)` with the
pull-back of `L_Q` ample, so for `m ≫ 0`, depending on `i` and `a`, the twist of `ker φ` by
`L_Q^{⊗m}` has no cohomology in positive degrees (§2.6). Its Čech complex on an
affine cover (`AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology`), augmented by
its `H⁰`, is then an exact complex of flat `O(C_i)`-modules, so it stays exact after `⊗ κ(ψ)`, and
`H¹(Y, (q_*(I E_a))^ψ ⊗ L_Q^{⊗m}) = 0` for every `ψ ∈ C_i(κ)`.
(e) When `|G|` is a unit of `R`, `ample_serre_vanishing` (§2.6) gives `k_0` with
`H¹(X, L^{⊗k} ⊗ I F) = 0` for `k ≥ k_0`, so `H⁰(X, E_k) → H⁰(Z, i^* E_k)` is onto, and
`Representation.IntertwiningMap.charEigenspaceMap_surjective` makes it onto on every `ψ`-part.

*Needs:* §1.17 (`finiteGroupQuotient_projective`), §2.6 (`ample_serre_vanishing`), §2.23, §2.23a;
Mathlib `AdicCompletion.flat_of_isNoetherian`; Tau Ceti
`AdicCompletion.faithfullyFlat_of_le_jacobson`,
`Module.exists_flat_localizedModule_away_of_finiteType`,
`AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology`,
`Representation.IntertwiningMap.charEigenspaceMap_surjective`.

**Checks.**
- For `G = 1` the conclusion holds without the hypotheses on sections: `ample_serre_vanishing`
  (§2.6) gives `H¹(X, L^{⊗k} ⊗ IF) = 0` for `k ≫ 0`, so
  `H⁰(X, L^{⊗k} ⊗ F) → H⁰(Z, i^*(L^{⊗k} ⊗ F))` is onto. For `r = 0` the target is zero.
- `G = ℤ/2 = ⟨σ⟩` acting on `ℙ¹_ℤ` by `[x : y] ↦ [−x : y]`, as in §1.17's Checks, with
  `Z = {0, ∞}`, `0 = [0 : 1]`, `∞ = [1 : 0]`, `F = O` and `L = O(1)` with `σ · x = −x`, `σ · y = y`.
  The constants, the completion of `y` at `0` and that of `x` at `∞` give equivariant sections,
  although `2` is not invertible. In degree `k ≥ 1`, for `ψ = 1` the target is the fibre at `0`,
  together with the fibre at `∞` when `k` is even, and for `ψ = sgn` it is the fibre at `∞` when `k`
  is odd; the invariant `y^k`, the invariant `x^k` (`k` even) and the anti-invariant `x^k` (`k` odd)
  give surjectivity. In degree `0` the constants reach only the diagonal of the two fibres.
- On `ℙ¹_{𝔽_2}` let `G = ℤ/2 = ⟨σ⟩` act by `[x : y] ↦ [x + y : y]`, which fixes `∞ = [1 : 0]`, with
  `Z = {∞}`, `F = O` and `L = O(1)` linearised by `x ↦ x + y`, `y ↦ y`. For a form `f` of
  degree `k`, the coefficient of `x^{k−1} y` in `σ · f − f` is `k` times the coefficient of `x^k` in
  `f`, so for odd `k` invariant forms have no `x^k` term and vanish at `∞`, while `G` acts trivially
  on the fibre `𝔽_2` of `O(k)` there: surjectivity fails for every odd `k`. The constant `1` is an
  invariant formal function at `∞`, so the hypothesis on `F` holds and the one on `L` fails; it
  cannot be dropped. For `L = O(2)` the invariant form `x² + xy` has value `1` at `∞`, the
  hypothesis on `L` holds, and its powers give surjectivity in every degree.
- Over `R = κ[ε]/(ε²)`, `κ` an infinite field of characteristic `p`, `G = ℤ/p = ⟨σ⟩` has the
  infinitely many characters `σ ↦ 1 + aε`, `a ∈ κ`, since `(1 + aε)^p = 1`, so the finiteness of
  the characters fails; as `R` is finite over `κ`, one `k_0` still serves all of them (Route, (d)).

### 2.25 Fppf-local splitting of extensions of finite locally free groups by `𝔾_m`

Let `S` be a scheme and `X` a commutative group scheme over `S` (a `GrpObj` in `Over S` with
`IsCommMonObj`) whose structure morphism is finite and locally free (Mathlib `IsFinite`, `Flat`,
`LocallyOfFinitePresentation`). For an `S`-scheme `T`, write `h_{X_T}` for the abelian sheaf of
points of `X_T = X ×_S T` and `𝔾_{m,T}` for §2.9's `Gm T`, both on the big fppf site of `T` and
lifted to `AddCommGrpCat.{u+1}` by §2.9a's *Scheme.fppfSheafLift*. Prove
*extGm_locallySplit*: for every `S`-scheme `T`, every short exact sequence
`0 → 𝔾_{m,T} → E → h_{X_T} → 0` of abelian sheaves on the big fppf site of `T` splits after
restriction to each member of some fppf covering `{T_i → T}`. Equivalently, the fppf
sheafification of the presheaf `T ↦ Ext¹(h_{X_T}, 𝔾_{m,T})` on the big fppf site of `S` is zero,
where `Ext¹` is Mathlib's `CategoryTheory.Abelian.Ext` in abelian sheaves on the big fppf site of
`T` and classifies these extensions. The group `Ext¹(h_X, 𝔾_{m,S})` itself need not vanish (the
second Check). (BG80, Proposition 2.2.1, pp.25–27; R70, Lemma 6.2.2, p.51). The
statement rests on these sources and is not derived here.

*Needs:* §1.13, §2.9, §2.9a; Mathlib `GrpObj`, `IsCommMonObj`, `IsFinite`, `Flat`,
`LocallyOfFinitePresentation`, `CategoryTheory.Abelian.Ext`, `ShortComplex.ShortExact`.

**Checks.**
- For the trivial group, `E → h_{X_T} = 0` and `𝔾_{m,T} ≅ E`, so every sequence splits over `T`.
- Over `S = Spec ℚ`, take `X = ℤ/2` and `a ∈ ℚ^×` not a square, and let `E = 𝔾_m × ℤ/2` with
  `(x, i)·(y, j) = (x y a^{ij}, i + j mod 2)` for `i, j ∈ {0, 1}`, an extension of `ℤ/2` by
  `𝔾_m`. A splitting over `T` sends `1` to some `(c, 1)` with `c² a = 1`, so `E` does not split
  over `ℚ` and splits over `ℚ(√a)`: the global `Ext¹` is nonzero, and only its sheafification
  vanishes.

### 2.26 The ℓ-adic Kummer sequence and the Tate module of the cohomological Brauer group

Let `X` be a scheme, and write `c₁ : Pic(X) → H²(X_ét, μ_n)` for the first map of §2.22's
`brauer_kummer_sequence` (`n` invertible on `X`), the Kummer boundary composed with §2.11's
`hilbert90`. For integers `m, n ≥ 1` with `mn` invertible on `X`, prove `kummer_transition`: the
maps `μ_(mn) → μ_n`, `ζ ↦ ζ^m`, `𝔾_m → 𝔾_m`, `u ↦ u^m`, and the identity of `𝔾_m` form a morphism
from the Kummer sequence of §2.11 for `mn` to the one for `n`, which sends `c₁(L) ∈ H²(X_ét, μ_(mn))`
to `c₁(L) ∈ H²(X_ét, μ_n)` and induces on `brauer_kummer_sequence` the projection
`Pic(X)/mn → Pic(X)/n` and multiplication by `m` from `Br′(X)[mn]` to `Br′(X)[n]`; and the inclusion
`μ_n ⊂ μ_(mn)`, the identity of `𝔾_m` and `u ↦ u^m` form a morphism the other way, which sends
`c₁(L) ∈ H²(X_ét, μ_n)` to `m·c₁(L) ∈ H²(X_ét, μ_(mn))` and induces the inclusion of `Br′(X)[n]` in
`Br′(X)[mn]`.

Now let `ℓ` be a prime invertible on `X`. Put `H^i(X, ℤ_ℓ(1)) := lim_n H^i(X_ét, μ_(ℓⁿ))`, the plain
inverse limit along the maps induced by `ζ ↦ ζ^ℓ`, a module over Mathlib's `PadicInt`, and
`H^i(X, ℚ_ℓ(1)) := ℚ_ℓ ⊗ H^i(X, ℤ_ℓ(1))` with `ℚ_ℓ` Mathlib's `Padic`. The natural map from the
`i`-th cohomology of the derived limit `R lim_n RΓ(X_ét, μ_(ℓⁿ))`, along the same maps, onto the
plain limit has kernel `lim¹_n H^(i−1)(X_ét, μ_(ℓⁿ))`, so the two agree when that `lim¹` vanishes,
for instance when the groups `H^(i−1)(X_ét, μ_(ℓⁿ))` are finite; every statement below is about
the plain limit. By `kummer_transition` the
classes `c₁(L)` at the levels `ℓⁿ` form an element `c₁(L)` of `H²(X, ℤ_ℓ(1))`. Let `T_ℓ Br′(X)` be
`lim_n Br′(X)[ℓⁿ]` along multiplication by `ℓ`, Tau Ceti's `TauCeti.TateModule`, a torsion-free
`ℤ_ℓ`-module (`TauCeti.TateModule.instIsTorsionFreePadicInt`), `V_ℓ Br′(X) := ℚ_ℓ ⊗ T_ℓ Br′(X)`, and
`κ : H²(X, ℤ_ℓ(1)) → T_ℓ Br′(X)` the map sending `(x_n)` to the family of the images of the `x_n` in
`Br′(X)[ℓⁿ]`.

- Prove `ellAdic_kummer_sequence`: the sequence
  `0 → lim_n Pic(X)/ℓⁿ → H²(X, ℤ_ℓ(1)) → T_ℓ Br′(X) → 0`, with first map induced by `c₁` and second
  map `κ`, is exact. So `κ` and `ℚ_ℓ ⊗ κ` are surjective
  and vanish on `c₁(Pic(X))`.
- Prove `ellAdic_tower_strict`: for all `i ≥ 0` and `m ≥ 0`, the kernel of the projection
  `H^i(X, ℤ_ℓ(1)) → H^i(X_ét, μ_(ℓᵐ))` is `ℓᵐ·H^i(X, ℤ_ℓ(1))`. So `H^i(X, ℤ_ℓ(1))` is `ℓ`-adically
  separated and complete, and `H^i(X, ℤ_ℓ(1))/ℓᵐ` embeds in `H^i(X_ét, μ_(ℓᵐ))`. If
  `H^i(X_ét, μ_ℓ)` is finite, every `H^i(X_ét, μ_(ℓᵐ))` is finite and `H^i(X, ℤ_ℓ(1))` is a finitely
  generated `ℤ_ℓ`-module.
- Prove `ellAdic_kummer_kernel`: if `H²(X, ℤ_ℓ(1))` is a finitely generated `ℤ_ℓ`-module and `S` is
  the `ℤ_ℓ`-span of `c₁(Pic(X))`, then `ker κ = S`; `S` is saturated, `H²(X, ℤ_ℓ(1))/S` being
  torsion-free, so an element of `H²(X, ℤ_ℓ(1))` lies in `S` if and only if its image in
  `H²(X, ℚ_ℓ(1))` lies in the `ℚ_ℓ`-span `N(X)` of `c₁(Pic(X))`; the kernel of `ℚ_ℓ ⊗ κ` is `N(X)`,
  and `ℚ_ℓ ⊗ κ` induces an isomorphism `H²(X, ℚ_ℓ(1))/N(X) ≅ V_ℓ Br′(X)`; and `T_ℓ Br′(X)` is a free
  `ℤ_ℓ`-module of rank `dim H²(X, ℚ_ℓ(1)) − dim N(X)`.

Route. `kummer_transition` is the naturality of the long exact cohomology sequence for the two
morphisms of short exact sequences, whose squares commute since `(u^m)^n = u^(mn)` and `ζ^m` lies in
`μ_n` for `ζ ∈ μ_(mn)`. On the quotient term `𝔾_m`, whose `H¹` is `Pic(X)` and the source of `c₁`,
the first morphism is the identity and the second is `u ↦ u^m`, which is multiplication by `m` on
`Pic(X)`; on the middle term, whose `H²` receives `H²(X_ét, μ_n)`, the first is `u ↦ u^m`, which is
multiplication by `m` on `Br′(X)`, and the second is the identity. One lemma on inverse limits
serves the next two statements: for an `ℕ`-indexed inverse system of exact sequences
`A_n → B_n → C_n → 0` of abelian groups in which the images of the `A_n` in the `B_n` form a system
with surjective transition maps, `lim B_n → lim C_n` is surjective, because the preimages of a
compatible family `(c_n)` are cosets of those images, the transition maps carry each coset onto the
next, and a compatible family of elements is chosen by recursion on `n`. For
`ellAdic_kummer_sequence`, take the limit of `brauer_kummer_sequence` along `kummer_transition` with
`m = ℓ`: the transition maps are the projections of the `Pic(X)/ℓⁿ`, which are surjective, and
multiplication by `ℓ` on the `Br′(X)[ℓⁿ]`, whose limit is `T_ℓ Br′(X)`; exactness on the left and in
the middle is the left exactness of the limit. For `ellAdic_tower_strict`, let `x = (x_n)` with
`x_m = 0`. For each `n` the sequence `0 → μ_(ℓⁿ) → μ_(ℓⁿ⁺ᵐ) → μ_(ℓᵐ) → 0` (inclusion, then
`ζ ↦ ζ^(ℓⁿ)`) is exact, and its right map induces the transition from level `n + m` to level `m`; so
`x_(n+m)` lies in the image of `H^i(X_ét, μ_(ℓⁿ))`, and the elements with image `x_(n+m)` form a
coset of the image of the boundary map from `H^(i−1)(X_ét, μ_(ℓᵐ))`. The maps `ζ ↦ ζ^ℓ` on the first
two terms and the identity on the third form a morphism from the sequence at `n + 1` to the sequence
at `n`, so the transition maps carry these boundary images onto one another. By the lemma there is a
compatible family `(w_n)` of such elements, and `w = (w_n)` satisfies `ℓᵐ·w = x`, because `ℓᵐ` on
`μ_(ℓⁿ⁺ᵐ)` is the transition to `μ_(ℓⁿ)` followed by the inclusion. Separatedness and completeness
follow. Finiteness of the levels follows from the exact sequences `0 → μ_ℓ → μ_(ℓᵐ) → μ_(ℓᵐ⁻¹) → 0`
by induction on `m`. Then `M = H^i(X, ℤ_ℓ(1))` has `M/ℓM` finite; lift generators of `M/ℓM` to
`x_1, …, x_d ∈ M`, so that `M = Σ ℤ_ℓ x_j + ℓᵐM` for every `m`; for `y ∈ M` the sets of coefficient
vectors in `(ℤ/ℓᵐ)^d` that represent `y` modulo `ℓᵐM` form an inverse system of nonempty finite
sets, whose limit is nonempty, and a point of it writes `y` as a `ℤ_ℓ`-combination of the `x_j` by
separatedness. For `ellAdic_kummer_kernel`, `ker κ` is the image `I` of `lim_n Pic(X)/ℓⁿ`, a
`ℤ_ℓ`-submodule containing `S`. For `a = (a_n)` in that limit choose `L_n ∈ Pic(X)` representing
`a_n`; the image of `a` and `c₁(L_n)` agree in `H²(X_ét, μ_(ℓⁿ))`, so by `ellAdic_tower_strict` they
differ by an element of `ℓⁿ·H²(X, ℤ_ℓ(1))`. So `I` lies in `⋂_n (S + ℓⁿ·H²(X, ℤ_ℓ(1)))`, which is
`S` by the Krull intersection theorem for the finitely generated module `H²(X, ℤ_ℓ(1))/S` over the
noetherian local ring `ℤ_ℓ` (Mathlib `Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`). Saturation
follows, `κ` embedding `H²(X, ℤ_ℓ(1))/S` in the torsion-free `T_ℓ Br′(X)`; the rational statements
follow by the exactness of `ℚ_ℓ ⊗ −`; and `T_ℓ Br′(X) ≅ H²(X, ℤ_ℓ(1))/S` is finitely generated and
torsion-free over the principal ideal domain `ℤ_ℓ`, hence free of the stated rank.

*Needs:* §2.11, §2.22; Mathlib `CategoryTheory.Sheaf.H`, `PadicInt`, `Padic`,
`Ideal.iInf_pow_smul_eq_bot_of_isLocalRing`; Tau Ceti `TauCeti.TateModule`,
`TauCeti.TateModule.instIsTorsionFreePadicInt`.

**Checks.**
- The transition maps go down the tower: on `Spec ℝ` with `ℓ = 2`, `H²(Spec ℝ, μ_(2ⁿ)) ≅ Br′(ℝ)[2ⁿ]`
  is `ℤ/2` for `n ≥ 1`, `Pic` being `0`, and the transition induces multiplication by `2` from
  `Br′(ℝ)[2ⁿ⁺¹]` to `Br′(ℝ)[2ⁿ]`, which is zero; so `H²(Spec ℝ, ℤ_2(1)) = 0 = T_2 Br′(ℝ)`, and the
  limit is the group at no level `n ≥ 1`.
- The inclusion is not a transition map: on `ℙ¹` over an algebraically closed field of
  characteristic `≠ ℓ`, `μ_ℓ ⊂ μ_(ℓ²)` sends `c₁(O(1))` to `ℓ·c₁(O(1))`, while `ζ ↦ ζ^ℓ` sends
  `c₁(O(1))` to `c₁(O(1))`. The colimit along the inclusions, `H²(ℙ¹, ℚ_ℓ/ℤ_ℓ(1)) = ℚ_ℓ/ℤ_ℓ`, is a
  torsion group, where the limit is `ℤ_ℓ`.
- The finiteness hypothesis of `ellAdic_tower_strict` is needed for finite generation: for
  `X = Spec ℂ(t)` and `i = 1`, `H¹(X_ét, μ_ℓ) = ℂ(t)^×/ℓ` is infinite, and `lim_n ℂ(t)^×/ℓⁿ`
  contains a free `ℤ_ℓ`-module of infinite rank, one generator for each `t − a` with `a ∈ ℂ`.
- Finite generation is needed in `ellAdic_kummer_kernel`: for `X = ⊔_(i∈ℕ) ℙ¹_ℂ`,
  `Pic(X) = ∏_ℕ ℤ`, `Br′(X) = 0` and `H²(X, ℤ_ℓ(1)) = lim_n Pic(X)/ℓⁿ = ∏_ℕ ℤ_ℓ = ker κ`, while
  every element of `S` has its coordinates in a finitely generated subgroup of `ℤ_ℓ`, and `ℤ_ℓ` has
  infinite rank over `ℤ`.

### 2.27 Étale direct images along integral morphisms: exactness, geometric lifts and stalks

Let `f : X → Y` be a morphism of schemes and `F` a sheaf on `X_ét`. A geometric point here has an
algebraically closed field. §2.11's `finite_pushforward_exact` treats finite `f`. Prove:

- *integral_pushforward_exact*: if `f` is integral, `f_*` sends surjections of sheaves of sets or
  of abelian sheaves to surjections and is exact on abelian sheaves, so `R^q f_*F = 0` for `q > 0`
  and `H^q(Y, f_*F) ≅ H^q(X, F)` for every `q`, by the Leray spectral sequence of §2.2 (Stacks,
  Lemma 59.43.5 (04C2)).
- *integral_geometricLifts*: if `f` is integral and `ȳ : Spec Ω → Y` is a geometric point, the
  geometric points `x̄ : Spec Ω → X` with `f ∘ x̄ = ȳ` correspond one to one to the points of the
  fibre `X ×_Y Spec Ω`, all of whose residue fields are `Ω`, since that fibre is integral over `Ω`.
  If `f` is also universally injective there is at most one such `x̄`, and exactly one when `ȳ`
  lies over a point of `f(X)`.
- *finite_pushforward_stalk*: if `f` is finite, the stalk `(f_*F)_ȳ` at a geometric point `ȳ` is
  the product (for abelian sheaves, the direct sum) of the stalks `F_x̄` over the geometric points
  `x̄` with `f ∘ x̄ = ȳ` and the same field (Stacks, Proposition 59.55.2 (03QP), whose proof
  describes the strict henselisation of a finite algebra over a strictly henselian local ring).
- *integral_pushforward_offImage*: if `f` is integral, the restriction of `f_*F` to `Y ∖ f(X)` is
  the final sheaf (zero for abelian sheaves); `f(X)` is closed, `f` being universally closed.
- *integral_universallyInjective_pushforward*: if `f` is integral and universally injective, the
  counit `f^{−1}f_*F → F` is an isomorphism, `f_*` is fully faithful, and its essential image is the
  sheaves whose restriction to `Y ∖ f(X)` is final (for abelian sheaves, those supported in `f(X)`)
  (Stacks, Proposition 59.47.1 (04FZ)).

*Needs:* §§2.1, 2.2 and 2.11; Mathlib `AlgebraicGeometry.Scheme.pointSmallEtale`; Tau Ceti
`TauCeti.IsStrictlyHenselianLocalRing`.

**Checks.**
- For `f : Spec ℂ → Spec ℝ` and the constant sheaf `ℤ`, the stalk of `f_*ℤ` at the geometric point
  `Spec ℂ → Spec ℝ` is `ℤ²`, one summand for each of the two lifts (the identity and complex
  conjugation). Counting points of `X` instead of geometric lifts would give `ℤ`.
- For the finite map `Spec k ⊔ Spec k → Spec k`, which is not universally injective, the counit is
  not an isomorphism: on each copy `f^{−1}f_*F` is the sum of the stalks of both copies.
- *The field of the geometric point must be algebraically closed.* Let `k = 𝔽₃(t)^sep`, separably
  closed and not perfect, and `f : Spec k(t^{1/3}) → Spec k`, finite, flat and radicial of degree 3.
  The point `id : Spec k → Spec k` has no lift to `Spec k(t^{1/3})` with the field `k`, since `t` has
  no cube root in `k`, so the product over such lifts is `0` for the constant sheaf `ℤ`, while the
  stalk of `f_*ℤ` there is `ℤ`. With the field `k̄` the fibre is one point and the formula gives `ℤ`.

### 2.28 Godement cochains on the small étale site

§2.5 has the Godement resolution of a sheaf on a topological space; this subsection gives its form
on the small étale site, built from all geometric points. For a scheme `X`, let `P(X)` be the set of
geometric points `p : Spec Ω_p → X` with `Ω_p` an algebraically closed field in the universe of `X`
(Stacks, Definition 59.29.1 (03PO)); it is a set one universe higher, and so are the products below.
Each `p` is a point of the small étale site (Mathlib `AlgebraicGeometry.Scheme.pointSmallEtale`,
which needs only a separably closed field), with stalk functor `p^{−1}` left adjoint to the
skyscraper functor `p_*` (Mathlib
`CategoryTheory.GrothendieckTopology.Point.skyscraperSheafAdjunction`). For an abelian sheaf `F` on
`X_ét` define *etaleGodement* `G(F) = ∏_{p ∈ P(X)} p_*p^{−1}F` with unit `η : F → G(F)`. The
augmented cosimplicial object `F → G(F) ⇉ G²(F) ⋯` has coface maps
`d^i = G^i(η_{G^{n−i}(F)}) : G^n(F) → G^{n+1}(F)`, `0 ≤ i ≤ n`, and its differential is the
alternating sum of the cofaces. The same formulas define `G(𝒢)`, `η` and the cofaces for a sheaf
of sets or of groups `𝒢`, as morphisms of sheaves of sets or of groups. Prove:

- *etaleGodement_resolution*: `η` is a monomorphism and the augmented cosimplicial object is exact.
- *etaleGodement_acyclic*: for `n ≥ 1`, `G^n(F)` is acyclic for `Γ(U, −)` on every étale `U → X`.
- *etaleGodement_cohomology*: `H^q(X, F)` is the `q`-th cohomology of `Γ(X, G^{•+1}(F))`, by the
  isomorphism of δ-functors that is the identity in degree 0; the same holds for the
  iterated-cokernel form of the resolution, Tau Ceti's `CategoryTheory.NatTrans.resolution` of `η`
  (`CategoryTheory.NatTrans.quasiIso_toResolution_app`).
- *etaleGodement_groups*: for a sheaf of groups `𝒢` (for instance `GL_r(O_X)` or `𝔾_m`), a
  1-cocycle of the Godement object of `𝒢`, a section `g` of `G²(𝒢)` over an étale `U → X` with
  `d¹g = d⁰g · d²g`, is étale-locally a coboundary `g = d⁰h · (d¹h)⁻¹` with `h` a section of
  `G(𝒢)`.
- *etaleGodement_functorial*: for `f : Y → X`, the map `f^{−1}G_X(F) → G_Y(f^{−1}F)` given by
  projection onto the factors indexed by `f ∘ q`, `q ∈ P(Y)`, makes the construction strictly
  functorial: `(g ∘ f)^* = f^* ∘ g^*` on the Godement complexes.
- *etaleGodement_pointSystem*: let `P′` be a set of morphisms `Spec Ω → X` with `Ω` separably closed
  meeting every point of `X` (for instance one over a separable closure of each residue field, Tau
  Ceti's `TauCeti.AlgebraicGeometry.Scheme.GeometricPoint.ofPoint`). The first four statements
  (resolution, acyclicity, cohomology and local triviality of 1-cocycles) hold for
  `G′ = ∏_{p ∈ P′}`. For `P″ ⊆ P′`, both meeting every point, the projection `G_{P′} → G_{P″}`
  induces the identity on cohomology; this applies to `P(X) ⊆ P(X) ∪ P′` and to
  `P′ ⊆ P(X) ∪ P′`.
- *etaleGodement_structureSheaf*: `Γ(X, G(O_X)) = ∏_p O^sh_{X,p}`, the product of the strict
  henselisations at the geometric points (§0.12's *Scheme.isHenselization_strictLocalRing*; Stacks,
  Lemma 59.33.1 (04HX)).

Route: the stalk functors at a family of separably closed points meeting every point of `X` are
jointly conservative (Mathlib `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`), and
`P(X)` is such a family. After applying `p^{−1}`, the augmented cosimplicial object has an extra
codegeneracy given by the counit of `p^{−1} ⊣ p_*`, so it is contractible; this gives exactness and
the local triviality of 1-cocycles of sheaves of groups. For `n ≥ 1`, `G^n(F)` is `G` of a sheaf,
so it is a product `∏_p p_*A_p` of skyscraper sheaves. For étale `U → X`, `U ×_X Spec Ω_p` is a
disjoint union of copies of `Spec Ω_p`, one for each lift of `p` to `U`, so the sections of `p_*A_p`
over `U` are a product of copies of `A_p`; abelian sheaves on `Spec Ω_p` are abelian groups, through
global sections, since `Ω_p` is separably closed (§2.15). So `p_*` is exact, and it preserves
injectives, having the exact left adjoint `p^{−1}`. The product over `p` of the direct images of
injective resolutions of the `A_p` is then a resolution of `∏_p p_*A_p` by injective sheaves, whose
sections over every étale `U` are a product of exact complexes of abelian groups, exact in positive
degrees; so `G^n(F)` is acyclic. The route forms no disjoint union of the `Spec Ω_p`, which would
lie one universe higher. Acyclic resolutions compute cohomology as in §2.5.

*Needs:* §§0.12, 2.1, 2.5, 2.15 and 2.27; Mathlib `AlgebraicGeometry.Scheme.pointSmallEtale`,
`AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`,
`CategoryTheory.GrothendieckTopology.Point.skyscraperSheafAdjunction`; Tau Ceti
`CategoryTheory.NatTrans.resolution`, `CategoryTheory.NatTrans.quasiIso_toResolution_app`,
`TauCeti.AlgebraicGeometry.Scheme.GeometricPoint.ofPoint`.

**Checks.**
- The equaliser of the two cofaces `Γ(X, G(O_X)) ⇉ Γ(X, G²(O_X))` is `Γ(X, O_X)`.
- For a separably closed field `k` and `X = Spec k`, with the one-point system `{id}`, the
  differentials of the Godement complex of `ℤ` alternate `0, id, 0, id, …`, so `H⁰ = ℤ` and the
  higher groups vanish.
- A point system that misses a point `x` fails: for the skyscraper sheaf `i_{x*}ℤ` at a closed
  point, `η` into `G′` is not injective.
- *Why `P(X)` uses algebraically closed fields.* With all separably closed fields instead, let
  `k = 𝔽₃(t)^sep` and `f : Spec k(t^{1/3}) → Spec k`, a universal homeomorphism. The point
  `id : Spec k → Spec k` is not `f ∘ q` for any such `q`, so the functoriality map of `G(O)` along
  `f` forgets its factor: the unit of `Γ(Spec k, G(O))` equal to `−1` at `id` and to `1` elsewhere is
  not `1` but pulls back to `1`, and pull-back along a universal homeomorphism is not injective on
  Godement cochains. With algebraically closed fields `q ↦ f ∘ q` is a bijection
  `P(Spec k(t^{1/3})) → P(Spec k)` (`integral_geometricLifts`, §2.27).

### 2.29 Divisor sequences and Euler characteristics along nilpotent ideals

Tau Ceti has the sequence `0 → J ⊗ O_{V(I)} → O_{V(IJ)} → O_{V(J)} → 0`
(`AlgebraicGeometry.Scheme.IdealSheafData.shortExact_mulSequence`) and the additivity of Euler
characteristics on `V(IJ)` for vector bundles on `X` when `J` is the ideal of an effective Cartier
divisor (`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.eulerCharBelow_pullback_subschemeι_mul`).
Prove:

- *thickDivisor_filtration*: let `D` be an effective Cartier divisor on `X`, with ideal `O(−D)`,
  and `nD` the closed subscheme with ideal `O(−nD)`. For a vector bundle `M` on `X` the sequence
  `0 → M(−nD) → M → M|_{nD} → 0` is exact. For a vector bundle `M` on `(a + b)D`, restricted from
  `X` or not, the sequence `0 → M|_{bD} ⊗ O(−aD) → M → M|_{aD} → 0` is exact. So a vector bundle
  `M` on `nD` is filtered with graded pieces `M|_D ⊗ O(−jD)`, `0 ≤ j < n`, and when `nD` is proper
  over a field, `χ(M) = Σ_{j<n} χ(D, M|_D ⊗ O(−jD))`.
- *eulerChar_nilpotentIdeal*: let `X` be proper over a field, `Z ⊆ X` a closed subscheme whose ideal
  `I` is nilpotent, and `M` a vector bundle on `X`. Then
  `χ(X, M) = Σ_{k≥0} χ(Z, M|_Z ⊗ I^k/I^{k+1})`; in particular `χ(X, M)` depends only on `M|_Z`,
  given `X` and `Z`.

Route: locally `O(−D) = (s)` with `s` a nonzerodivisor, and multiplication by `s^a` identifies
`O/s^b` with `s^aO/s^{a+b}O`. Filter `M` by `I^kM`; as `M` is locally free its graded pieces are
`M|_Z ⊗ I^k/I^{k+1}`. Cohomology is finite-dimensional and vanishes above the dimension (§§2.5 and
2.6), and Euler characteristics are additive on short exact sequences.

*Needs:* §§2.5 and 2.6; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.shortExact_mulSequence`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.eulerCharBelow_pullback_subschemeι_mul`.

**Checks.**
- On `ℙ²` with `D` a line, `χ(O_{2D}) = χ(O_D) + χ(O_D(−1)) = 1 + 0 = 1`, as the sequence
  `0 → O(−2) → O → O_{2D} → 0` confirms (`1 − 0`). With the twist `O(+jD)`, the plausible sign
  error, one would get `1 + 2 = 3`.
- For the dual numbers `X = Spec k[ε]/(ε²)` with `Z = Spec k` and `M = O`, the graded pieces are
  `k` and `(ε) ≅ k`, and `χ(X, O) = 2 = 1 + 1`.

### 2.30 Top cohomology, Euler characteristics under injections and generically bijective maps

Prove:

- (a) *topCohomology_rightExact*: on a noetherian topological space of dimension at most `e`,
  `H^e(X, −)` is right exact on abelian sheaves, and a morphism of abelian sheaves whose cokernel is
  supported on a closed subset of dimension less than `e` is surjective on `H^e`.
- (b) *eulerChar_sub_of_finiteSupport*: on `X` proper over a field `k`, an injective
  morphism `A → B` of coherent modules whose cokernel has finite support satisfies
  `χ(B) − χ(A) = dim_k H⁰(B/A) ≥ 0`.
- (c) *generically_bijective_cohomology*: let `X` be irreducible and proper over a field, `A`, `B`
  coherent, `r ≥ 0` and `φ : A → B^{⊕r}` bijective at the generic point. Then the cokernel of `φ` is
  supported on a proper closed subset, so `r·h^e(B) ≤ h^e(A)` for `e = dim X`. If `X` is integral
  and `A` is a vector bundle, `φ` is injective, so `h⁰(A) ≤ r·h⁰(B)`, and `χ(A) ≤ r·χ(B)` when
  `dim X ≤ 1`.

Route: (a) splits a morphism into an epimorphism onto its image and a monomorphism, and uses
`H^{e+1} = 0` and the vanishing of `H^e` of a sheaf supported in dimension less than `e`
(`noetherianSpace_vanishing`, §2.5). (b) is additivity of `χ` with `χ(B/A) = h⁰(B/A)`, a sheaf of
finite support having no higher cohomology. (c) applies (a) and (b): a proper closed subset of an
irreducible space of dimension `e` has dimension less than `e`, and the kernel of `φ` is torsion,
hence zero in a vector bundle on an integral scheme.

*Needs:* §§2.5 and 2.6; Tau Ceti `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`.

**Checks.**
- On `ℙ¹`, a section of `O(2)` gives `O(−2) → O`, bijective at the generic point with cokernel of
  length `2`: `h¹(O(−2)) = 1 ≥ h¹(O) = 0`, so top cohomology grows from `B` to `A` and the reverse
  inequality `1 ≤ 0` fails; `χ(O) − χ(O(−2)) = 1 − (−1) = 2 = h⁰` of the cokernel.
- On `ℙ¹`, `O → O(1)` given by a linear form and `r = 1` gives `h⁰(O) = 1 ≤ h⁰(O(1)) = 2`.

### Examples

The standing computations: `H¹(ℙ¹, 𝔾_m) = ℤ`, `H¹(Spec ℝ, μ_2) = ℤ/2`, `Br(ℝ) = ℤ/2` with the
abelian torsor boundaries from native connecting maps, `H¹_Z(𝔸¹, O) = k[t, t⁻¹]/k[t]`, `ω_{ℙ¹} = O(−2)`,
the Cousin resolution of a DVR, `Spec ℂ → Spec ℝ` as the étale-but-not-Nisnevich covering, and the
tower `μ_{ℓ^{n+1}} → μ_{ℓ^n}` separating replete from non-replete topoi.

### Dependencies

Layer 0: §0.4–§0.5 (quasi-coherent modules, pseudo-coherence), §0.9 (limits), §0.13–§0.14
(henselization and henselian pairs), §0.17–§0.18 (depth and Cohen–Macaulay). Layer 1: §1.1 (descent,
in §2.22) and §1.18 (stacks in groupoids). Mathlib and Tau Ceti as listed;
StableReduction Layers 1–2; JacobianChallenge Layer C (proper coherence); ProfiniteCohomology Layers 9–10;
AlgebraicVectorBundles L0B. Layer 1 also supplies §1.17 (the quotient of a projective scheme by a
finite group, in §§2.23a–2.23b).

Layer 1's §1.13 (group spaces) is also used by §2.25.

## Layer 3: curves, divisors and Picard objects

The curve-and-Picard layer. Three Tau Ceti roadmaps already plan most of the theory of curves
(AlgebraicCurves, JacobianChallenge, StableReduction); Layer 3 states how they fit together and adds
what none of them states but the arithmetic roadmaps need: the affine-or-projective dichotomy,
invariance of the genus under field extension with the inseparable contrast, the scheme form of
Riemann–Hurwitz, the characterisations of the projective line and of genus-one curves and the
degree bounds; degrees, Riemann–Roch and Serre duality for vector bundles and coherent sheaves on
curves; the divisorial and groupoid descriptions of Picard groups of schemes and the excision
sequence; norms of invertible sheaves; Picard torsors of curves without rational points and the
Brauer obstruction separating rational divisor classes from rational divisors; Picard stacks, Abel
maps from symmetric powers in high degree and the norm sequence; and invariant differentials with
the pullback of forms along Abel–Jacobi. The acceptance checks are genus zero, genus one, extension
of scalars and degree zero.

**Conventions of this layer.** `k` is a field, `k^s` a separable closure, `G_k = Gal(k^s/k)`. A
curve over `k` is an integral separated `k`-scheme of finite type of dimension one; smoothness,
properness, projectivity and geometric connectedness are hypotheses written where used, and regular
is not smooth over an imperfect field. `Pic(X)` is Tau Ceti's `LineBundleClass X`, `Pic_{X/k}` the
fppf Picard sheaf (Tau Ceti's `TauCeti.AlgebraicGeometry.relativePicardFppfSheaf`) represented by
JacobianChallenge Layer D's Picard scheme, `Pic^d_{X/k}` its degree-`d` component. The genus is
`dim_k H¹(X, O_X)`, Tau Ceti's `X.genus k` (`AlgebraicGeometry.Scheme.genus`), read under the
instance `FiniteDimensional k H¹(X, O_X)` that §2.6's finiteness (Stacks, Lemma 30.19.2 (02O6))
gives for `X` proper; `χ(X, F) = dim H⁰ − dim H¹` is Tau Ceti's
`Scheme.Modules.eulerCharBelow k X F 2`; and `Curve.cohomologyDim k X F i` abbreviates
`Module.finrank k` of Tau Ceti's `Scheme.Modules.Cohomology F i`. Finite locally
free sheaves of rank `r` are
AlgebraicVectorBundles L0B's rank predicate, the objects of Tau Ceti's
`FiniteLocallyFreeSheaf.FixedRank X r` (rank `r` at every point). Abel–Jacobi with a base point is
JacobianChallenge Layer F; the Abel maps here need no base point. Néron–Severi groups and Picard
numbers are AbelianSchemesAndArithmeticModuli; coherent duality beyond curves is Layer 2; positivity
beyond degree bounds is Layer 5; Picard schemes over general bases are
AlgebraicModuliForArithmeticGeometry; models of curves are Layer 4. Tate modules and their cohomological comparisons are downstream applications of the
curve, Kummer and Picard theory here.

### 3.1 Curves are affine or projective; the genus under field extension

Prove `isAffine_or_isProper`: a curve `X` over `k` is either affine and not proper, or proper and
not affine, and a proper curve is projective (Stacks, Lemmas 0A24, 0A26, 0A27, 0A28). Prove
`genus_baseChange`: for a proper curve `X` with `H⁰(X, O_X) = k`, the base change `X_K` to any field
extension has `H⁰(X_K, O) = K` and the same genus; the hypothesis `H⁰ = k` is essential (for `X = ℙ¹_L` as a
`k`-scheme with `L/k` finite of degree `> 1` the genus is `0` but `H⁰ = L`), and `X_K` need not be reduced or
irreducible when `K/k` is inseparable (Stacks, Definition 0BY7, Lemma 0BY9; Lemma 0CE4; Lemma
0BY4). A route: Tau Ceti's `TauCeti.AlgebraicGeometry.finrank_cohomology_pullback_eq_of_isPullback`
(`TauCeti/AlgebraicGeometry/Cohomology/FlatBaseChange.lean:277`; dimensions of `H^n` of a quasi-coherent
sheaf on a quasi-compact scheme with affine diagonal are unchanged by extension of the base field)
applied to `O_X` in degrees `0` and `1`, with the pullback of `O_X` identified with `O_{X_K}`; Tau
Ceti's `genus_eq_of_isPullback_of_smooth` (`TauCeti/AlgebraicGeometry/Curves/Genus/BaseChange.lean:72`)
is the smooth connected case. *Needs:* §0.7, §2.6; Tau Ceti `Scheme.Modules.Cohomology`,
`TauCeti/AlgebraicGeometry/Cohomology/FlatBaseChange.lean`, `AlgebraicGeometry.Scheme.genus`.

**Checks.**
- `𝔸¹` is affine, `ℙ¹` is proper.
- The affine line with doubled origin is integral, of finite type and of dimension one over `k`,
  and is neither affine nor proper (its two origins are not separated, and a proper scheme is
  separated); the separatedness in the definition of a curve is what excludes it.
- `ℙ¹_k` has genus `0` over every `K`.
- For `k = 𝔽_p(t)` and `X` the regular projective model of
  `y² = x^p − t` (`p` odd), `X_{k(t^{1/p})}` is reduced but not normal; the genus is still `(p − 1)/2`, and the
  genus of its normalization drops to `0`.
- For `X = ℙ¹_L` as a `k`-scheme, `L/k` finite of degree `> 1`: `X` is proper of
  dimension `1` with `H⁰ = L` and genus `0`, and for `K = L` the ring `H⁰(X_L, O) = L ⊗_k L` has
  dimension `[L : k] > 1` over `L`, so the conclusion `H⁰(X_K) = K` fails without `H⁰ = k`.

*Lean:* `Curve.cohomologyDim`, `Curve.structureModule`, `Curve.isAffine_or_isProper` (the
dichotomy, with finite type written as `LocallyOfFiniteType` together with `QuasiCompact`, as in
the definition of a curve and in Stacks, Lemma 33.43.10 (0A27); projectivity of proper curves is
specified here only), `Curve.baseChange`, `Curve.genus_baseChange`.

### 3.2 Riemann–Hurwitz for schemes, the projective line, genus one, degree bounds

Prove `scheme_riemann_hurwitz`: for a finite morphism `f : X → Y` of smooth proper geometrically
connected curves over `k` of degree `n` that is generically étale, `2g_X − 2 = n(2g_Y − 2) + deg R`
with `R = Σ_x (length Ω_{X/Y, x}) [x]` the ramification divisor, and `deg R ≥ Σ_x (e_x − 1)[κ(x) : k]` with equality iff `f` is tamely ramified; for `f` finite étale, `g_X − 1 = n(g_Y − 1)`
(Stacks, Lemmas 0C1C, 0C1D, 0C1F; Lemma 0AYZ). This is the scheme form; AlgebraicCurves Layer 7
states the function-field form, and the two agree under AlgebraicCurves Layer 12's dictionary (that
comparison is AlgebraicCurves 12E's). Prove `projectiveLine_characterisation`: a smooth proper geometrically integral curve `X`
of genus `0` with `H⁰ = k` is isomorphic to a conic in `ℙ²_k`, is `ℙ¹_k` iff it has a rational point
iff it has an invertible sheaf of odd degree, and a degree-zero invertible sheaf on it is trivial
(Stacks, Lemmas 0C6M, 0C6T, 0C6N, Proposition 0C6U). Prove *genus_one_curves*: a smooth proper
geometrically connected curve of genus `1` with an invertible sheaf of degree `1` has a rational
point, and conversely (Stacks, Lemma 0E3B for `h⁰(L) = 1`, Lemma 0AYY for the degree of the
resulting divisor); without the degree-one hypothesis, the degree-`d` Picard torsors of a genus-one
curve under its Jacobian are the genus-one case of §3.6's *picardComponent_torsor*; the
rational-point consequence for divisors is Tau Ceti's
`SchemeWeilDivisor.exists_linearlyEquivalent_ofPoint_of_genus_eq_one`, and its function-field form
(a divisor of degree one on a function field of genus one is linearly equivalent to a place of
degree one) is Tau Ceti's `TauCeti.Divisor.exists_linearlyEquivalent_ofPoint_of_genus_eq_one`
(`TauCeti/FieldTheory/FunctionField/Elliptic/Basic.lean:97`). Prove `lineBundle_degree_bounds`: for
a smooth proper geometrically connected curve `X` over a field `k`, of genus `g`, and `L` invertible,
`deg L ≥ 2g` implies `L` globally generated (Stacks, Lemma 53.22.3 (0E3C)) and `deg L ≥ 2g + 1`
implies `L` very ample (Lemmas 53.22.4 (0E3D) and 53.22.5 (0H2V)). The other degree bounds on such
a curve are Tau Ceti's, with `deg` its `InvertibleSheaf.eulerDegree`, over every field: `deg L > 2g − 2`
implies `H¹(X, L) = 0` and `h⁰(L) = deg L + 1 − g`
(`InvertibleSheaf.subsingleton_cohomology_one_of_smooth_of_two_mul_genus_sub_two_lt_eulerDegree` and
`InvertibleSheaf.finrank_cohomology_zero_eq_eulerDegree_add_one_sub_genus_of_smooth`,
`TauCeti/AlgebraicGeometry/Curves/HighDegree.lean:73`, `:88`; Lemmas 53.6.3 (0B5E), 53.22.1 (0E3A)
and 53.22.2 (0E3B)); `deg L ≥ g` gives an effective divisor `D` with `L ≅ O(D)`, so `h⁰(L) > 0`
(`InvertibleSheaf.exists_isEffective_iso_sheaf_of_genus_le_eulerDegree`,
`TauCeti/AlgebraicGeometry/LineBundle/Effective.lean:57`, stated for every proper regular integral
curve with `H⁰(X, O_X) = k`); and a divisor `D` of negative degree has
`h⁰(O(D)) = 0` (`SchemeWeilDivisor.finrank_cohomology_zero_sheaf_eq_zero_of_relativeDegree_neg`,
`TauCeti/AlgebraicGeometry/WeilDivisor/Scheme/RiemannRoch/Basic.lean:181`). Tau Ceti's global
generation `InvertibleSheaf.isGloballyGenerated_of_smooth_of_two_mul_genus_le_eulerDegree`
(`TauCeti/AlgebraicGeometry/Curves/GlobalGeneration.lean:48`) assumes `k` algebraically closed; the
target differs from it by allowing every field. *Needs:* §3.1, §3.3, §3.6 (the Picard torsors in
*genus_one_curves*); Tau Ceti
`InvertibleSheaf.eulerDegree` and `Curves/HighDegree.lean` `:73`, `:88` (for the degree bounds, applied
to `I_Z ⊗ L` with `I_Z` the invertible ideal of a `0`-dimensional `Z ⊂ X`); for the very-ample clause,
which is proved after base change to `k̄`, Tau Ceti's flat base change of `H⁰(X, L)`
(`TauCeti.AlgebraicGeometry.bijective_cohomologyBaseChange_zero`,
`TauCeti/AlgebraicGeometry/Cohomology/FlatBaseChange.lean:173`) and the descent of closed immersions
along `Spec k̄ → Spec k` (Tau Ceti
`AlgebraicGeometry.IsClosedImmersion.descendsAlong_surjective_inf_flat_inf_quasiCompact`,
`TauCeti/AlgebraicGeometry/Descent/MorphismProperty.lean:165`; Stacks, Lemma 35.23.21 (02L6));
StableReduction Layer 1 (`Ω_{X/Y}`), Layer 2 (ampleness).

**Checks.**
- `z ↦ z²` on `ℙ¹_k`, `char k ≠ 2`: `−2 = 2(−2) + 2`.
- The relative Frobenius of a curve in characteristic
  `p` is not generically étale and the formula does not apply.
- For a finite étale double cover of a genus-`2` curve, the
  cover has genus `3`.
- `x² + y² + z² = 0` over `ℝ` has genus `0`, no rational
  point, and no invertible sheaf of odd degree.
- An elliptic curve has a degree-one sheaf `O(O)`.
- `K` has degree `2g − 2` and `h⁰(K) = g`, so the bound
  `deg > 2g − 2` is sharp.
- On an elliptic curve `E` with origin `O`, `O(O)` has degree `1 < 2g = 2` and `h⁰ = 1`, so its
  sections all vanish at `O` and it is not globally generated; `O(2O)` has degree `2 = 2g`, so it
  is globally generated, but `2 < 2g + 1` and `h⁰ = 2`, so it defines a degree-two map `E → ℙ¹`,
  not an embedding; `O(3O)` has degree `3` and embeds `E` as a plane cubic. Both bounds are sharp.
- On the real conic `X : x² + y² + z² = 0` (`g = 0`, no rational point), the anticanonical sheaf
  has degree `2 ≥ 2g + 1 = 1` and `h⁰ = 3`; it is globally generated and very ample over `ℝ`, and
  its sections embed `X` in `ℙ²_ℝ` as the conic itself. Global generation stated only over
  algebraically closed fields gives this over `ℂ`, not over `ℝ`.

*Lean:* `Curve.genus_of_finite_etale` (the finite étale case of `scheme_riemann_hurwitz`).
*genus_one_curves* and `lineBundle_degree_bounds` are specified in this README only; the
rational-point consequence of the former for divisors is
Tau Ceti's `SchemeWeilDivisor.exists_linearlyEquivalent_ofPoint_of_genus_eq_one`. Citations of
*Curve.cohomologyDim_one_eq_zero_of_degree_gt* (the vanishing `H¹(L) = 0` and
`h⁰(L) = deg L + 1 − g` for `deg L > 2g − 2`) to §3.2 resolve to Tau Ceti's
`InvertibleSheaf.subsingleton_cohomology_one_of_smooth_of_two_mul_genus_sub_two_lt_eulerDegree` and
`InvertibleSheaf.finrank_cohomology_zero_eq_eulerDegree_add_one_sub_genus_of_smooth`
(`TauCeti/AlgebraicGeometry/Curves/HighDegree.lean:73`, `:88`).

### 3.3 Degrees of vector bundles, Riemann–Roch and Serre duality on curves

The degree `vectorBundleDegree E := χ(X, E) − r · χ(X, O_X)` for `X` proper over `k` of dimension
`≤ 1` and `E` finite locally free of rank `r` (AlgebraicVectorBundles L0B's predicate; Stacks,
Definition 33.44.1 (0AYR)) is Tau Ceti's `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`
(`TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean:82`). Tau Ceti also proves its invariance
under isomorphism (`vectorBundleDegree_congr`, `:102`), that the trivial bundle has degree zero,
`deg O_X^r = 0` (`vectorBundleDegree_free`, `:111`), that in rank one it is
`InvertibleSheaf.eulerDegree` (`vectorBundleDegree_eq_eulerDegree_toInvertible`, `:116`, and, for
a line bundle regarded as a bundle of rank one, `vectorBundleDegree_toFixedRankOne_obj`, `:124`),
and the divisor formula `deg O(D) = Σ n_x [κ(x) : k]` on a proper integral curve whose
codimension-one local rings are discrete valuation rings (`vectorBundleDegree_eq_relativeDegree`,
`:132`; Lemma 0AYY).
API stated here: `_add_of_shortExact` (additive in short exact sequences
of locally free sheaves on every proper `X` of dimension `≤ 1`, reducible and nonreduced included;
Lemma 33.44.3 (0AYS); Tau Ceti's
`FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_add_of_shortExact`
(`TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean:150`) proves it given finite-dimensional
`H¹(E₁)`, `H⁰(E₂)`, `H¹(E₂)` and `H²(E₁) = 0`, and
`FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_add_of_shortExact_of_isCurveOver` (`:168`) on integral curves
whose codimension-one local rings are discrete valuation rings, so the target is the discharge of
those hypotheses on a proper `X` of dimension `≤ 1` by §2.6: `proper_fibreDimension_vanishing` for
`X → Spec k` with `d = 1` gives `H²(E₁) = 0`, and the finiteness of coherent cohomology over `k`
cited there gives the finite-dimensionality),
`_tensor` (`deg(E ⊗ V) = r deg V + s deg E`; Lemma 0AYX),
`_det` (`deg E = deg det E` with AlgebraicVectorBundles L0C's `determinant`; Lemma 0DJ5), `_dual`
(`deg E^∨ = −deg E`), `_twist` (by an effective Cartier divisor `D`: `deg E(D) = deg E + r deg D`),
`_elementaryModification`, `_baseChange` (invariant under field extension; Lemma 0B59),
`vectorBundleDegree_pullback` (for a nonconstant `f : X → Y` of proper integral curves over `k`
and `E` finite locally free of constant rank, `deg f^* E = [K(X):K(Y)] deg E`;
Stacks, Lemma 33.44.11 (0AYZ)). In `vectorBundleDegree_pullback` the field extension
`K(X)/K(Y)` is the one given by `f` at the generic points: the algebra map `K(Y) → K(X)` is
Tau Ceti's `AlgebraicGeometry.Scheme.Hom.functionFieldMap f`
(`TauCeti/AlgebraicGeometry/Morphisms/Dominant.lean:151`), the one for which
`Spec K(X) → Spec K(Y) → Y` equals `Spec K(X) → X → Y` (`eq_functionFieldMap_iff`, `:170`);
since such an `f` is finite, `[K(X) : K(Y)]` is also Mathlib's `Scheme.Hom.finrank f` at the
generic point of `Y`; and `E` keeps constant rank `r`.
Prove `vectorBundle_riemann_roch`: for a proper curve `X`
over `k` with `H⁰ = k` and `E` locally free of rank `r`, `χ(X, E) = deg E + r(1 − g)`; by the
definition of the degree this is `χ(X, O_X) = 1 − g` (Stacks, Definition 0AYR), and `H⁰ = k` holds
for every proper geometrically integral `X` (Tau Ceti's
`AlgebraicGeometry.Scheme.baseRingToGlobalSections_bijective_of_geometricallyIntegral`,
`TauCeti/AlgebraicGeometry/Geometrically/GlobalSections.lean:99`, for `X` universally closed over `k`;
Stacks, Lemma 33.9.3 (0BUG) (7)). The rank-one case is Tau Ceti's
`InvertibleSheaf.eulerCharBelow_eq_relativeDegree_add_one_sub_genus`, and this target
differs by allowing higher rank and singular curves. Prove `curve_serre_duality`: for a
proper equidimensional Cohen–Macaulay curve `X` of dimension one over `k` with dualising module `ω_X` (§2.20), `Ext^{1+i}(F, ω_X) ≅ H^{−i}(X, F)^∨` for coherent `F` and all `i`, `H^i(X, E^∨ ⊗ ω_X) ≅ H^{1−i}(X, E)^∨` for `E` locally
free of finite rank. Separately prove `curve_serre_duality_ext_hom`:
`Ext¹(U, V) ≅ Hom(V, U ⊗ ω_X)^∨` for **finite locally free `U` and coherent `V`**,
by tensor–Hom adjunction and the dualizing-module formula. Also `ω_X ≅ Ω¹_{X/k}` for `X` smooth (Stacks, Lemmas 0BS2,
[53.4.2(3)–(4), 0BS3](https://stacks.math.columbia.edu/tag/0BS3), Remark 0BS4; Lemma 0C1A); the line-bundle smooth case is Tau
Ceti's `nonempty_cohomologyOneDualEquivCohomologyZero_tensor_dual`, and this target differs by
allowing coherent sheaves, the `Ext` form and Cohen–Macaulay singular curves. *Needs:* §2.6, §2.20;
AlgebraicVectorBundles L0B–L0C; Tau Ceti `eulerCharBelow`,
`finrank_cohomology_zero_sub_one_eq_add`, `InvertibleSheaf.eulerDegree`,
`FiniteLocallyFreeSheaf.FixedRank` with its `pullback` and `vectorBundleDegree`,
`FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_add_of_shortExact`, `LineBundleClass`,
`InvertibleSheaf.eulerCharBelow_eq_relativeDegree_add_one_sub_genus`,
`nonempty_cohomologyOneDualEquivCohomologyZero_tensor_dual`; StableReduction Layer 2.

**Checks.**
- The reduced-line inclusion `ℙ¹ → V(z²) ⊂ ℙ²`
  has fibres of length one, but pulls degree-two `O(1)` back to degree one. The target
  curve is not integral; fibre length cannot replace the function-field degree hypothesis.
- `deg O_X^r = 0`.
- On `ℙ¹_k`, `deg(O(a) ⊕ O(b)) = a + b`.
- `O(1) ⊕ O(−1)` on `ℙ¹` has degree `0` and is not trivial.
- On a regular proper curve, `deg O(D) = Σ n_x [κ(x) : k]`.
- On a curve of genus `2`, `deg O = 0 ≠ χ(O) = −1`.
- On the nodal cubic (geometrically integral, `g = 1`) `χ(E) = deg E`.
- For `F = κ(x)` a skyscraper on a smooth curve, `Ext¹(κ(x), ω) ≅
  H⁰(κ(x))^∨ ≅ κ(x)^∨` and `Hom(κ(x), ω) = 0`.
- On the projective nodal cubic
  `y²z = x²(x+z)` over an algebraically closed characteristic-zero field, for the node
  skyscraper `K`, `dim Ext¹_X(K,K) = 2`, whereas `dim Hom_X(K,K ⊗ ω_X)^∨ = 1`.
  Compute on the affine chart `A = k[x,y]/(y²-x²(x+1))`, `K = A/(x,y)`;
  the Ext sheaves have point support, so there is no higher-cohomology correction.
  The module `K` is not projective over `A` and its sheaf is not locally free.
- For finite locally free `U` and coherent `V` on
  the same proper Cohen–Macaulay curve, tensor–Hom adjunction followed by duality gives
  the specified Ext–Hom isomorphism. In particular `U = O_X` is admitted even at a node;
  its Ext¹ against `V` is `H¹(X,V)`.
- At a smooth point the general dualizing-module formula applies.
  On its local affine coordinate `R = k[t]`, `K = R/(t)`, compute
  `Ext¹_R(K,R) ≅ k` and `Hom_R(K,R) = 0`; this uses the general dualizing-module
  formula and does not assert that `K` is locally free.

*Lean:* `Curve.vectorBundleDegree_pullback`, for `E` an object of Tau Ceti's
`FiniteLocallyFreeSheaf.FixedRank Y r` pulled back by `FiniteLocallyFreeSheaf.FixedRank.pullback`
(`TauCeti/AlgebraicGeometry/VectorBundle/FixedRank.lean:106`), with both degrees Tau Ceti's
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`
(`TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean:82`), that is `χ(E) − r·χ(O)` in
`Scheme.Modules.eulerCharBelow` on bundles of constant rank, and `[K(X) : K(Y)]` written as
Mathlib's `Scheme.Hom.finrank f` at the generic point of `Y` (dominance expresses nonconstancy
between integral curves). The degree is additive under the finiteness and `H²` vanishing
hypotheses of `:150`.
Citations of *Curve.isFiniteLocallyFreeOfRank* and *Curve.vectorBundleDegree* to §3.3 resolve to
Tau Ceti's `FiniteLocallyFreeSheaf.FixedRank` and `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`,
and citations of *Curve.vectorBundleDegree_add_of_shortExact* to the target `_add_of_shortExact`
above. `vectorBundle_riemann_roch` is otherwise the definition of the degree and is specified in this
README only. Citations of
*Curve.cohomologyDim_zero_structureModule* to §3.3 resolve to
`baseRingToGlobalSections_bijective_of_geometricallyIntegral`.

### 3.4 Picard groups: divisor classes, excision, Picard groupoids

The cohomological description `Pic(X) = H¹(X_ét, 𝔾_m)` is §2.11's `hilbert90`, cited and not
restated; its affine case is `lineBundleClass_spec_equiv_pic`: a group isomorphism
`LineBundleClass (Spec R) ≃* CommRing.Pic R` sending the class of `L` to `P` exactly when
`L ≅ P~` (Stacks, Lemma 26.7.5 (01IB) with Lemma 15.119.2 (0B8I)).

**The Weil comparison — `picardToClassGroup`.**
For integral `X`, with no Noetherian or dimension hypothesis, Cartier divisors modulo principal
divisors are `LineBundleClass X` by Tau Ceti's
`TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.classGroupAddEquivLineBundleClass`
(`TauCeti/AlgebraicGeometry/CartierDivisor/ClassGroup.lean:123`, an additive equivalence
`ClassGroup X ≃+ Additive (LineBundleClass X)`), whose kernel statement is
`principalSubgroup_eq_ker` (`:61`: the principal Cartier divisors are the kernel of
`D ↦ [O_X(D)]`); both are cited and not restated. For normal integral locally Noetherian `X`,
construct `picardToClassGroup`
by taking the codimension-one orders of a rational section of an invertible sheaf.
Changing the section adds a principal Weil divisor. Prove
`classGroup_picard_locallyFactorial`: this homomorphism is injective and is bijective
when `X` is locally factorial. Compare its inverse with pinned
`SchemeWeilDivisor.classGroupToLineBundleClass` and
`SchemeWeilDivisor.classGroupAddEquivLineBundleClass` only for Noetherian regular integral curves,
where the pinned coheight-at-most-one hypothesis holds.
Source: Stacks, Definitions 31.27.7 (0BE4) and 31.28.4 (0BE6), Lemmas 31.28.6–31.28.7 (0BE8,
0BE9).
*Needs:* Tau Ceti `Scheme.CartierDivisor.classGroupAddEquivLineBundleClass`,
`Scheme.CartierDivisor.principalSubgroup_eq_ker`, `SchemeWeilDivisor`, `CodimensionOnePoint`;
codimension-one valuations of rational sections.

**Checks.**
- On `ℙ²_k`, the pinned Cartier equivalence sends the hyperplane Cartier divisor to `O(1)`, and
  `picardToClassGroup` sends `O(1)` to the Weil class of a line; both class groups are `ℤ`, in
  dimension two.
- For the normal quadric cone `k[x,y,z]/(xy−z²)`, `Pic=0` and `Cl=ℤ/2`;
  `picardToClassGroup` is injective and not surjective.
- On a regular integral proper curve, this comparison is inverse to the pinned
  divisor-class-to-line-bundle equivalence and preserves the residue-weighted degree.

Prove `picard_excision_sequence`: for `X` integral locally Noetherian, `D ⊆ X` an integral closed
subscheme of codimension one with complement `U`, the sequence `ℤ → Cl(X) → Cl(U) → 0` is exact,
with `1 ↦ [D]`, and `Pic(X) → Pic(U)` is surjective for `X` locally factorial (Hartshorne 1977,
II, Proposition 6.5 (c), for `X` Noetherian, integral, separated and regular in codimension one).
With Weil divisors, orders and principal divisors on a locally Noetherian integral scheme as in
Stacks, Definitions 31.27.2 (0BE2), 31.27.3 (02RJ), 31.27.5 (0BE3) and 31.27.7 (0BE4), the argument
needs none of these extra hypotheses. A prime divisor of `X` contained in `D` is `D`, so the prime
divisors of `U` are the traces of those of `X` other than `D`. The closures in `X` of a locally
finite family of closed subsets of `U` are locally finite, since a quasi-compact open `V ⊆ X` is
Noetherian and `V ∩ U` is quasi-compact; this is the step in the proof of Stacks, Lemma 42.19.3
(02RX), which is the same exactness for Chow groups of schemes locally of finite type over a base
as in Situation 42.7.1. So restriction `Div(X) → Div(U)` is surjective with kernel `ℤ·[D]`. As
`R(X) = R(U)` and `ord_Z(f)` is computed in the local ring at the generic point of `Z`, `div_X(f)`
restricts to `div_U(f)`, so a divisor whose restriction is `div_U(f)` differs from `div_X(f)` by a
multiple of `[D]`. For `X` locally factorial, so is `U`, `Pic → Cl` is an isomorphism on both
(`classGroup_picard_locallyFactorial` above; Stacks, Lemma 31.28.7 (0BE9)), and it commutes with
restriction to `U`; this gives the surjectivity of `Pic(X) → Pic(U)`. Prove
`picard_units_sequence`: for `X` regular with `X ∖ U = D_1 ∪ ⋯ ∪ D_r` the union of
pairwise distinct integral closed subschemes `D_1, …, D_r` of codimension one, the sequence `Γ(X, O)^× → Γ(U, O)^× → ⊕_i ℤ·[D_i] → Pic(X) → Pic(U) → 0` is exact, the second map being `u ↦ (ord_{D_i}(u))_i` (Hartshorne 1977, II,
Proposition 6.5; Fulton 1998, Proposition 1.8 for the cycle-level statement).
Define `PicardGroupoid C` for a symmetric monoidal category: every morphism is an isomorphism and
every object has a tensor inverse up to isomorphism, with `pi0 C := Skeleton C` (a commutative
group) and `pi1 C := Aut(𝟙_C)` (a commutative group) (Bhatt–Scholze 2017, Definition 12.14,
Proposition 12.15, pp. 58–59). Define `picardGroupoid X := Core (InvertibleSheaf X)` with its
symmetric monoidal structure and `PicardGroupoid` instance, `picardGroupoid.pi0_equiv` (`π_0 ≅
LineBundleClass X`), `pi1_equiv` (`π_1 ≅ Γ(X, O)^×`), `pullback` (a functor of Picard groupoids),
`isStack` (fppf descent, §1.1). Define `gradedPicardGroupoid X` with objects pairs `(L, f)`, where
`L` is an invertible sheaf and `f : LocallyConstant X ℤ` is a locally constant function on the
underlying space of `X`. A morphism `(L, f) → (M, g)` exists only when `f = g`, and is then an
isomorphism `L ≅ M`. The tensor product is `(L, f) ⊗ (M, g) = (L ⊗ M, f + g)`, with unit `(O_X, 0)`
and inverse `(L⁻¹, −f)`; pullback along `h : Y → X` sends `(L, f)` to `(h^* L, f ∘ h)`, the degree
pulled back by `LocallyConstant.comap` along the underlying continuous map of `h`. The symmetry of
`(L, f) ⊗ (M, g)` is the line-bundle symmetry `ℓ ⊗ m ↦ m ⊗ ℓ` multiplied by `(−1)^{f·g}`: since `f`
and `g` are locally constant, the sign is constant on each clopen locus where both are constant, and
these constant signs glue to a unit of `Γ(X, O)`. Prove `gradedPicardGroupoid.pi0_equiv`
(`π_0 ≅ LineBundleClass X × LocallyConstant X ℤ`, equivalently `Pic(X) × H⁰(X_ét, ℤ)`) and
`gradedPicardGroupoid.pi1_equiv` (`π_1 ≅ Γ(X, O)^×`) (Bhatt–Scholze 2017, §4, p. 15, Construction
5.1, p. 18). *Needs:* §1.1, §2.11; Tau Ceti `LineBundleClass`, `InvertibleSheaf`,
`SchemeWeilDivisor`, `classGroupToLineBundleClass`; Mathlib `CommRing.Pic`, `Core`, `Skeleton`,
`LocallyConstant`.

**Checks.**
- The Picard groupoid has `π₀ = Pic(X)`. For `Spec K` its automorphism group is
  `Kˣ`; for `ℙ¹_k` it has `π₀ = ℤ` and `π₁ = kˣ`. When `Γ(X,O)ˣ ≠ 1`,
  it is not the discrete groupoid on `Pic(X)`.
- On connected `X` every degree is constant
  (`LocallyConstant.eq_const`), so `π_0 ≅ LineBundleClass X × ℤ`.
- On `X = X₁ ⊔ X₂` the degree may take different values on the
  two components. For `X = Spec (k × k)` with `char k ≠ 2` and `f = (0, 1)`, the self-symmetry of
  `(O_X, f)` is multiplication by the unit `(1, −1)`.
- On `X = 𝔸¹_ℚ`, the function equal to `1` at the origin and
  `0` elsewhere is not locally constant, so it is no degree. Admitting it would make the self-symmetry
  of `(O_X, f)` a unit of `ℚ[t]` with value `−1` in `κ(0)` and `1` in `ℚ(t)`, but
  `ℚ[t]^× = ℚ^×` consists of constants.
- For `X = X₁ ⊔ X₂` with `X₁` connected, pullback along
  the inclusion of `X₁` sends `(L, f)` to `(L|_{X₁}, a)`, where `a` is the constant value of `f` on
  `X₁`.
- The objects of degree `0` and their morphisms form
  `picardGroupoid X`, with its ordinary symmetry.
- For the quadric cone `k[x, y, z]/(xy − z²)`, `Pic = 0` and `Cl = ℤ/2`: the
  map is injective and not surjective (not locally factorial).
- `Cl(𝔸¹) = 0 → Cl(𝔸¹ ∖ {0}) = 0` and the kernel of
  `ℤ → Cl(𝔸¹)` is `ℤ`; the units sequence reads `k^× → k^× × t^ℤ → ℤ → 0 → 0`, the middle map
  `(c, t^n) ↦ n`.
- The divisors of the units sequence are pairwise distinct. Listing the origin of `𝔸¹_k` twice
  (`r = 2`, `D_1 = D_2 = {0}`, `U = 𝔾_m`) the sequence would be `k^× → k^× × t^ℤ → ℤ² → 0`, with
  `c tⁿ ↦ (n, n)`: the kernel of `ℤ² → Pic(𝔸¹) = 0` is `ℤ²`, the image is the diagonal, and
  `(1, −1)` is in the kernel and not in the image. With no divisor at all (`r = 0`, `U = X`) the
  sequence is `Γ(X, O)^× → Γ(X, O)^× → 0 → Pic(X) → Pic(X) → 0`, exact.

*Lean:* `Picard.lineBundleClass_spec_equiv_pic` (a group isomorphism, determined by the
condition that it sends the class of `L` to `P` exactly when `L ≅ P~`).
`picardGroupoid` and `gradedPicardGroupoid` are specified in this README only; the degree carrier is
Mathlib's `LocallyConstant`, not a second locally-constant-function API.

### 3.5 Norms of invertible sheaves

Define `lineBundleNorm π : LineBundleClass X → LineBundleClass Y` for `π : X → Y` finite locally
free (finite, flat and locally of finite presentation), as the norm
of a line bundle along a finite locally free morphism; the degree enters only the statements that
need it, through `Scheme.Hom.finrank`: `Norm_π(L)` is the invertible sheaf whose local
trivialisations are the determinants of `π_* L` relative to `π_* O_X` (Stacks, Lemmas 0BCY, 0BCZ,
0BD2). API: `lineBundleNorm_tensor`, `_one` (a group homomorphism), `_pullback` (`Norm(π^* N) = N^{⊗ d}` when `π.finrank` is constantly `d`), `_comp` (`Norm_{π∘ρ} = Norm_π ∘ Norm_ρ`), `_baseChange`,
`_det` (`Norm_π(L) ⊗ det(π_* O_X) ≅ det(π_* L)`, with AlgebraicVectorBundles L0C's `determinant`),
`sectionNorm` (every section `s` of `L` has a norm section of `Norm_π L`; when `s` is regular,
its norm is regular and `div(Norm(s)) = π_*(div(s))`), `lineBundleNorm_divisor` (`Norm_π O(D) = O(π_* D)` on regular curves). Hypotheses: `π` finite
locally free; where a degree appears it is `π`'s `finrank`, never a free parameter. *Needs:* §3.4;
Mathlib `IsFinite`, `Flat`, `LocallyOfFinitePresentation`, `Scheme.Hom.finrank`;
AlgebraicVectorBundles L0C.

**Checks.**
- For the identity of `ℙ¹_k` and `L=O`, the zero section has
  norm zero, but its vanishing scheme is all of `ℙ¹_k`, not an effective Cartier divisor; the
  divisor identity does not apply.
- `Norm_{𝟙} = 𝟙`.
- For `Spec L → Spec K` finite, the norm on units is Mathlib's
  `Algebra.norm`.
- For `z ↦ z²` on `ℙ¹`, `Norm O(1) = O(1)` and `Norm(π^* O(1)) = O(2)`.
- For a hyperelliptic double cover `π : C → ℙ¹` of genus `g`, `det π_* O_C
  = O(−g − 1)`, so `Norm_π L ≠ det π_* L` in general.
- For the non-flat finite map `Spec k[t] → Spec k[t², t³]` (cusp
  normalisation) no norm is defined; the finite-locally-free hypothesis is essential.

### 3.6 Picard torsors of a curve without a rational point and rational divisor classes

Let `X` be a smooth projective geometrically connected curve over `k`. Define `picardComponent X d : Over (Spec k)` for `d ∈ ℤ`, the degree-`d` component `Pic^d_{X/k}` of JacobianChallenge Layer D's
Picard scheme (representable without a rational point), and `jacobian X := Pic⁰_{X/k}` as an
abelian variety (Tau Ceti's `AbelianVariety k`); `picardSheafPoints X := Pic_{X/k}(k) = Pic(X_{k^s})^{G_k}` with `ofLineBundleClass : Pic(X) → picardSheafPoints X`, injective, and the
cokernel mapping injectively to `Br(k)` (JacobianChallenge Layer D's Picard–Brauer obstruction,
cited). Prove `picardComponent_zero` (`Pic⁰ = jacobian`: the Jacobian exists without a rational
point and represents the degree-zero classes over every extension of `k` where `X` has one; Milne
2008, Part III, Remark 1.4 (a)–(b), p. 86, Theorem 1.6, p. 88, Remarks 1.10 and 1.12, pp. 89–90,
and Propositions 1.13–1.14, p. 90), `jacobian_dim` (`= g`; Remark
1.4 (e), p. 86), `picardComponent_isProper` (over a separable closure `k^s`, Stacks, Lemma 44.6.7
(0BA0) (1), p. 3930; then descent of properness along `k^s/k`), `picardComponent_torsor` (`Pic^d` is
a `Pic⁰`-torsor whose `k`-points are the `k`-rational divisor classes of degree `d`, Poonen–Stoll
1999, §2, pp. 1113–1114; the class of `Pic^1` in `H¹(k, Pic⁰)` has order the period of `X`, the gcd
of the degrees of `k`-rational divisor classes, which divides the index, the gcd of the degrees of
`k`-rational divisors; ibid., §8, p. 1126, and Milne 2008, III, Remark 1.11, p. 90),
`picardComponent_canonical_point` (the canonical sheaf `Ω_{X/k}` is defined over `k` and has degree
`2g − 2`, Stacks, Lemma 53.8.4 (0C1A), p. 4447, so it gives a `k`-point of `Pic^{2g−2}`),
`picardComponent_point_iff` (`Pic^d` has a `k`-point iff it is the trivial torsor: a point `x` gives
the trivialization `a ↦ a + x`; Poonen–Stoll 1999, §2, p. 1114). Prove `rational_divisor_classes` in characteristic different from two for the smooth
hyperelliptic curve defined by a separable binary form of degree `2g+2` with nonzero leading
coefficient: if the curve has a rational divisor of odd degree, every rational divisor class
is represented by a rational divisor. Retain the Picard–Brauer obstruction without such a
hypothesis; the generalized Jacobian uses the modulus of the two points at infinity
(Bhargava–Gross–Wang 2017, §3, Proposition 21 and its preceding setup, pp. 10–11).
*Needs:* §3.1, §3.4;
JacobianChallenge Layers D–E; ClassFieldTheory Layer 5 (`Br(k)`); Tau Ceti `AbelianVariety`.

**Checks.**
- For an elliptic curve `Pic^d ≅ E` for every `d`.
- For the pointless conic `X` of §3.2, every `Pic^d` is
  `Spec ℝ`, including degree one. The degree-one real Picard-scheme point is not represented
  by a line bundle on `X`; actual line bundles have even degree.
- For a genus-one curve, the order of `Pic^1`
  in `H¹(k, Pic⁰)` is its period, which divides its index and can be smaller.
- For the conic over `ℝ`, `Pic(X) = 2ℤ` and
  `picardSheafPoints = ℤ`, with cokernel `ℤ/2 = Br(ℝ)`.

### 3.7 Picard stacks, universal sections, Abel maps and the norm sequence

Throughout, `X` is a smooth projective geometrically connected curve over `k`, as in §3.6; for a
`k`-scheme `T`, `X_T := X ×_k T`. Define `picardStack X : StackInGroupoids`: objects over `T` are invertible
sheaves on `X_T`, morphisms isomorphisms (the fibre over `T` is `picardGroupoid (X_T)` of
§3.4), with `degreeComponent d`, `aut_eq_units` (`Aut(L) = Γ(T, O_T)^×`, since
`Γ(X_T, O) = Γ(T, O_T)` by flat base change from `H⁰(X, O_X) = k`), `toPicardSheaf` (to
JacobianChallenge's `Pic_{X/k}`), `isGerbe` (a `𝔾_m`-gerbe over `Pic_{X/k}`, not in general the
product `Pic_{X/k} × B𝔾_m`), `universalBundle` (a line bundle on `X × picardStack X`; a universal
bundle on `X × Pic^d_{X/k}` exists only when the gerbe is split), `split_of_point` (split by a
rational point), `tensor`, `baseChange` (Yun–Zhang 2017, §3.2.1, p. 16). Define `sectionStack
X` over `picardStack X`: pairs `(L, s)` with `s ∈ Γ(X_T, L)`, with `forget`, `zeroSection`,
`eq_of_neg` (the fibre over degree `d < 0` is the zero section), `symmetricPowerEquiv` (in degree
`d ≥ 0`, the open substack of pairs with `s|_{X_t} ≠ 0` for every `t ∈ T` is `X^{(d)}`,
JacobianChallenge Layer C's symmetric power: the zero scheme of such an `s` is a relative effective
Cartier divisor of `X_T/T`, finite locally free of degree `d` over `T`, and conversely; Stacks,
Lemmas 31.19.9 (062Y) and 44.3.1 (0B9D)),
`isTotalSpace` (over the degree-`d` Picard stack with `d > 2g − 2` the section stack is the total
space of the vector bundle `p_* L^{univ}` of rank `d + 1 − g`, and its open substack of fibrewise
nonzero sections is that bundle minus its zero section, not a projective bundle over the stack; `X^{(d)}` is
recovered by forgetting the scalar identifications), `add`, `add_symmetricPower` (Yun–Zhang
2017, §3.2.1, p. 16; proof of Proposition 3.1 (2), p. 18). Prove `abelMaps_highDegree`: the Abel
map `a_d : X^{(d)} → Pic^d_{X/k}`, sending an effective divisor to its line-bundle class, is
surjective as a morphism of schemes for `d ≥ g` (nothing is asserted about `k`-points), and for
`d ≥ 0` and `d > 2g − 2` it is a Brauer–Severi family of relative dimension `d − g`: over `T → Pic^d` carrying
a line bundle `L` on `X × T` representing the point, `E := p_* L` is locally free of rank
`d + 1 − g` by cohomology and base change and the base-changed Abel map is `Proj_T Sym(E^∨)`;
replacing `L` by `L ⊗ p^* M` does not change this projectivisation, so the family descends. It is
the projective bundle `ℙ(E_d)` of a locally free sheaf on `Pic^d` only when the gerbe
`picardStack → Pic^d` is split, for instance when `X` has a rational point (Stacks, Lemma 0BA0, in
its pointed regime). Prove `picard_norm_sequence`: for a geometrically connected étale double
cover `ν : X' → X` of smooth proper curves with involution `σ`, in odd characteristic, the
sequence of sheaves `1 → 𝔾_m → ν_* 𝔾_m → ν_* 𝔾_m → 𝔾_m → 1` on `X_ét` is exact, the middle map
being `a ↦ a / σ(a)` and the last the norm (§3.5); hence the norm `Nm` on Picard stacks has as
homotopy fibre the stack of line bundles with a trivialised norm, and on Picard schemes the kernel
of `Nm : Pic_{X'} → Pic_X` has two connected components (Yun–Zhang 2017, §5.4.1, p. 35, and
§6.1, proof of Proposition 6.1 (1), p. 40); no exact sequence of groups of rational points is
asserted beyond what the stack sequence gives. *Needs:* §1.18, §1.19, §3.4,
§3.5, §3.6; JacobianChallenge Layers C–D.

**Checks.**
- The Picard stack of `ℙ¹_k` is `ℤ × B𝔾_m`; that of `Spec k` is `B𝔾_m`.
  Automorphisms of a line bundle are scalar units, giving nontrivial inertia and
  excluding representability by a scheme.
- `ℙ¹_ℂ` as an `ℝ`-scheme is a smooth proper integral
  curve that is not geometrically connected; over `T = Spec ℝ` the automorphisms of its structure
  sheaf are `ℂ^×`, not `ℝ^×`, so it is outside `aut_eq_units`.
- On a proper nodal cubic over an algebraically closed field the node is
  a point of `X^{(1)} = X`, but the reduced node is not an effective Cartier divisor (the maximal
  ideal of its local ring needs two generators), so it is the zero scheme of no section of a line
  bundle; the nodal cubic is outside `symmetricPowerEquiv`.
- A degree `−1` line bundle on a smooth proper geometrically connected curve has
  only the zero section. On `ℙ¹_k`, the fibre of sections over `O(d)` has dimension
  `max(d+1,0)`; for `d > 2g−2` the rank is `d+1−g`. In degree zero on an
  elliptic curve, `h⁰(O) = 1` but `h⁰(L) = 0` for nontrivial degree-zero `L`,
  so the section stack over the degree-zero Picard stack is not a vector bundle.
- For `ℙ¹` and `d = 1`, `X → Pic^1 = pt` with fibre `ℙ¹`.
- For the real conic `x² + y² + z² = 0`, `Pic¹_{X/ℝ} = Spec ℝ` while
  `X^{(1)} = X` has no real point, so `a_1` is a nonsplit conic over a point and not `ℙ(E)` for a
  rank-two real vector space, although `d = 1 > 2g − 2 = −2`.
- For a pointed curve with the Poincaré bundle normalised at the point,
  `a_d = ℙ(p_* L)` globally; twisting the Poincaré bundle by a line bundle
  from `Pic^d` does not change the projectivisation.
- For an unramified double cover the kernel of `Nm` has two
  components.

### 3.8 Invariant differentials and the pullback of forms along Abel–Jacobi

Prove `invariant_differentials`: for a group scheme `f : G → S` with unit `e`, `Ω¹_{G/S} ≅ f^* e^* Ω¹_{G/S}` (the sheaf of differentials is the pullback of the cotangent space at the identity), and
for an abelian variety `A` over `k`, `Γ(A, Ω¹_{A/k}) ≅ T_0(A)^∨` of dimension `dim A` (Stacks,
Lemma 047I; Tau Ceti's `AbelianVariety.TangentSpace`). Prove `abelJacobi_differentials`: for a
smooth projective geometrically connected curve `X` with a rational point `x_0` and the
Abel–Jacobi map `ι : X → J` of JacobianChallenge Layer F, `ι^* : Γ(J, Ω¹_J) → Γ(X, Ω¹_X)` is an
isomorphism. Under this isomorphism and Serre duality, the dual of the tangent map
`T_{x_0} X → T_0 J = H¹(X, O_X)` is the evaluation map
`H⁰(X, Ω¹_X) → Ω¹_X|_{x_0}` (Milne 2008,
Part III, Propositions 2.1, 2.2, pp. 91–92). *Needs:* §3.3, §3.6; StableReduction Layer 1
(`Ω¹`); JacobianChallenge Layers E–F; Tau Ceti `AbelianVariety.TangentSpace`.

**Checks.**
- `Ω¹_{𝔾_m}` is free on `dt/t`.
- For an elliptic curve `Γ(E, Ω¹)` is one-dimensional,
  spanned by `dx/(2y + a_1 x + a_3)`.
- For `E = J`, `ι = 𝟙` and `ι^* = 𝟙`.

### Examples

Genus zero (`ℙ¹` and the pointless conic), genus one (elliptic curves and index-`n` torsors), the
nodal cubic (Gorenstein, genus one, `ω` of degree `0`), the hyperelliptic double cover (norms versus
determinants) and the inseparable base change of `y² = x^p − t`.

### Dependencies

Layer 0: §0.7 (dimension). Layer 1: §1.1, §1.18–§1.19 (stacks, for §3.7). Layer 2: §2.6
(quasi-coherent cohomology), §2.11 (Hilbert 90), §2.20 (duality). Mathlib and Tau Ceti as listed
(line bundles, coherent cohomology, genus, Riemann–Roch and Serre duality for line bundles);
JacobianChallenge Layers C–F (§§3.6–3.8); StableReduction Layers
0–2; AlgebraicVectorBundles L0B–L0C; ClassFieldTheory Layer 5.

## Layer 4: deformations, formal schemes, models and alterations

The deformation-theoretic, formal and birational layer. Mathlib provides formally smooth,
unramified and étale algebras with square-zero lifting, the naive cotangent complex, formally
unramified morphisms of schemes, adic completion with Artin–Rees, Proj, the Rees algebra, rational
and birational maps, relative normalisation and the Grassmannian functor; Tau Ceti provides models
over a discrete valuation ring with their fibres and finite extensions. Layer 4 adds thickenings and
the lifting definitions of formally smooth, unramified and étale morphisms with the infinitesimal
lifting criterion and the torsor of lifts; the Artinian coefficient category `C_Λ`, deformation
functors with Schlessinger's conditions, hulls, Schlessinger's theorem, obstruction theories,
square-zero deformations classified by the naive cotangent complex, deformations of smooth schemes
and line bundles; adic thickening systems with the formal spectrum, formal completion, coherent
formal modules, the theorem on formal functions, Grothendieck's existence theorem and
algebraization; modifications, strict transforms, flattening, domination and the resolution of
curves; Chow's lemma, Hilbert and Quot schemes; the moduli stack of stable pointed curves with its
algebraicity, properness, smoothness and finite projective cover; and de Jong's alteration theorems
over a field and over a trait.

**Conventions of this layer.** `Λ` is a Noetherian ring with a finite map to a field `k`; objects
of `C_Λ` carry a fixed augmentation to `k`. Deformation functors are set-valued; a hull is never
identified with a prorepresenting ring. An adic thickening system is a tower of closed immersions
`X_0 → X_1 → ⋯` in which `X_n` is cut out in `X_{n+1}` by the `(n+1)`-st power of the ideal of
`X_0`; it is the carrier of this layer for what the sources call a formal scheme, and its morphisms
are the level-preserving ones, which form a strictly smaller class than the continuous morphisms of
formal schemes (§4.7). A modification is proper birational; an alteration is proper, dominant and
generically finite; de Jong's "semi-stable curve" is StableReduction Layer 3's prestable family. A
trait is the spectrum of a complete discrete valuation ring. StableReduction Layers 0–4 and 7–9
(models, nodal families, coherent curve theory, blow-ups and admissible blow-ups, stable and pointed
stable reduction), JacobianChallenge Layers C and E, Layer 0's excellence package, Layer 1's spaces
and stacks, Layer 2's torsor and Ext classification and Layer 3's Picard schemes are imported.
Néron models and abelian semistable reduction, characteristic-zero resolution, the full cotangent
complex and `Ext²` obstruction classes, prismatic and crystalline deformation theory are not here.

### 4.1 Thickenings, formally smooth and étale morphisms, the lifting criterion, torsors of lifts

Thickenings are Tau Ceti's, in `TauCeti/AlgebraicGeometry/Morphisms/Thickening.lean` (namespace
`TauCeti.AlgebraicGeometry`): `IsThickening i` (`:69`; a closed immersion surjective on points, Stacks,
Definition 37.2.1 (04EX)), with the nilradical criterion `isThickening_iff_ker_le_nilradical`
(`:79`: every section of the ideal
sheaf `i.ker` is nilpotent, so that `i.ker` is locally nilpotent in the elementwise sense of
Definition 10.32.1 (00IL); a power of `i.ker` need not vanish on any open, Example 10.32.2 (0EGG),
p. 498, but does so locally when `X` is locally Noetherian, Lemma 10.32.5 (00IM)), composition
(`:111`), base change (`IsThickening.pullback_fst`, `.pullback_snd`, `:115`, `:119`), the `Spec`
criterion `IsThickening.SpecMap_iff` (`:131`: `Spec (B/J) → Spec B` is a thickening iff `J` consists of
nilpotent elements) and `TauCeti.AlgebraicGeometry.IsThickening.isUniversalHomeomorphism` (`:124`,
§0.23); and `IsFirstOrderThickening i` (`:147`; a closed immersion with `i.ker * i.ker = ⊥`), with
`TauCeti.AlgebraicGeometry.IsFirstOrderThickening.isThickening` (`:155`), stability under base change (`:198`) and
the `Spec` criterion `IsFirstOrderThickening.SpecMap_iff` (`:203`; `Spec (B/J) → Spec B` iff
`J² = 0`). `Suggested.lean` states its adic
thickening systems and lifting properties on these two classes. Prove *IsThickening.factor_firstOrder*: a
thickening `Z → X` whose ideal `I` satisfies `I^{n+2} = 0` factors as `Z → X' → X` with
`X' = V(I^{n+1})`, where `X' → X` is a first-order thickening, as `(I^{n+1})² ⊆ I^{n+2} = 0`, and
`Z → X'` has ideal `I/I^{n+1}`, whose `(n+1)`-st power vanishes. Define `FormallySmooth f` (respectively
`FormallyUnramified`, Mathlib's, and `FormallyEtale f`) for `f : X → S`: for every first-order
thickening `T → T'` of **affine** schemes over `S`, every `S`-morphism `T → X` extends to at least
one (at most one, exactly one) `S`-morphism `T' → X` (Stacks, Definitions 37.11.1 (02H0), 37.6.1
(02H8), 37.8.1 (02HG)). API: *formallySmooth_specMap_iff* (Mathlib's `RingHom.FormallySmooth`),
*FormallySmooth.iff_affineLocally*, `.comp`, `.pullback`, *FormallyEtale.of_isOpenImmersion*,
*formallyEtale_iff* (`FormallySmooth ∧ FormallyUnramified`), *FormallySmooth.of_smooth* (Lemmas
37.11.4 (02HH), 37.11.6 (02H4), 37.11.10 (0D0F)). Prove `smooth_iff_formallySmooth` and
`etale_iff_formallyEtale`: for `f` locally of finite presentation, smooth iff formally smooth, étale
iff formally étale (Stacks, Lemma 37.11.7 (02H6), Lemma 37.8.10 (02HM), Lemma 37.6.9 (02HE),
Proposition 10.138.13 (00TN)). Prove `smooth_lifting_torsor`: for `f : X → S` smooth, `i : T → T'`
a first-order thickening over `S` with ideal `I` and `a : T → X` over `S`, the sheaf of lifts of `a`
to `T'` is a torsor under `Hom_{O_T}(a^* Ω_{X/S}, I)`, with an obstruction class in `H¹(T, Hom(a^* Ω_{X/S}, I))` whose vanishing is equivalent to the existence of a lift, trivial when `T'` is
affine; for `f` étale the lift is unique (Stacks, Lemmas 37.9.1 (04FG), 37.9.2 (02H5), 37.9.4
(04FH), 37.9.5 (04FJ), Remark 37.9.6 (04FK); Lemma 20.4.3 (02FQ); Lemmas 37.11.9 (0D0E), 37.11.8
(06B5)). *Needs:* §2.3; Tau Ceti `TauCeti/AlgebraicGeometry/Morphisms/Thickening.lean`; Mathlib
`IsClosedImmersion`, `Scheme.Hom.ker`, `FormallyUnramified`,
`Algebra.FormallySmooth`, `Algebra.FormallySmooth.exists_lift`, `AffineSpace`; StableReduction
Layer 1 (`Ω_{X/S}`).

**Checks.**
- `Spec k → Spec k[ε]` is first-order.
- The identity is a first-order thickening.
- `Spec k → Spec k[x]/(x³)` is a thickening and not first-order.
- `Spec k → Spec A` for `A = k[x₁, x₂, …]/(x₁, x₂², x₃³, …)`, with every `x_n ↦ 0`, is a
  thickening of no finite order: `A` has one prime, every element of its kernel
  `I = (x₂, x₃, …)` is nilpotent, and `x_{m+1}^m ≠ 0` lies in `I^m` for every `m`. A definition
  asking for a nilpotent ideal sheaf, on `X` or on an open cover, would reject it.
- `Spec k → 𝔸¹_k` is a closed immersion that is not a thickening.
- For `𝔸ⁿ_S → S`, lifting across a square-zero closed immersion of affine schemes
  amounts to lifting `n` coordinates through a surjective ring map; for `n = 0` this is
  the identity of `S`, with exactly one lift.
- For the closed point `Spec k → 𝔸¹_k` at zero, the test map
  `Spec k[ε]/(ε²) → 𝔸¹_k` with coordinate `ε` has no lift through `Spec k`: it would
  require `0 = ε`. Thus this closed immersion is not formally smooth.
- The same closed immersion is formally unramified in Mathlib's sense: any lift,
  when it exists, is unique. The identity has exactly one lift, while the zero point
  into `𝔸¹_k` over `Spec k` has the distinct lifts with coordinates `0` and `ε`;
  hence the affine line over a field is not formally unramified.
- lifts of `T → 𝔸¹_S` along `T → T'` form a torsor under
  `Γ(T, I)`.

*Lean:* `Formal.FormallySmooth`, `Formal.FormallyEtale` (lifting along Tau Ceti's
`TauCeti.AlgebraicGeometry.IsFirstOrderThickening`), `Formal.smooth_iff_formallySmooth`,
`Formal.etale_iff_formallyEtale`. The API above and `smooth_lifting_torsor` are specified in this README
only. Citations of *isFirstOrderThickening_specMap_iff*, *IsFirstOrderThickening.pullback* and
*IsThickening.homeomorph* to §4.1 resolve to the first-order `Spec` criterion (`Thickening.lean:203`),
`TauCeti.AlgebraicGeometry.IsFirstOrderThickening.isStableUnderBaseChange` and `IsUniversalHomeomorphism.homeomorph` through
`TauCeti.AlgebraicGeometry.IsThickening.isUniversalHomeomorphism`.

### 4.2 The Artinian coefficient category

Fix a Noetherian ring `Λ` and a finite ring map `Λ → k` to a field. Define the Artinian
coefficient category `C_Λ` as the full subcategory of `Over (CommAlgCat.of Λ k)` on the objects
`A → k` with `A` an Artinian local ring and `A → k` surjective, so that `A/m_A ≅ k` as
`Λ`-algebras; its morphisms are `Λ`-algebra maps over `k`, which are automatically local (Stacks,
Definition 90.3.1 (06GC), convention of Section 90.2 (06G9)). Define the category `Ĉ_Λ` of
complete Noetherian local `Λ`-algebras with residue field `k` (Stacks, Definition 90.4.1 (06GW)).
*Needs:* Mathlib `IsArtinianRing`, `IsLocalRing`, `CommAlgCat`, `Over`, `IsAdicComplete`,
`AdicCompletion.of_bijective`, `DualNumber`.

API.
- The residue object `k → k` is terminal in `C_Λ`, and every object has a unique map to it.
- The dual numbers `k[ε] = k ⊕ kε` with `ε² = 0` form an object of `C_Λ`.
- A morphism `A' → A` of `C_Λ` is a small extension when it is surjective and its kernel is a
  nonzero principal ideal annihilated by `m_{A'}` (Stacks, Definition 90.3.2 (06GD)).
- For morphisms `A' → A` and `A'' → A` of `C_Λ` with `A'' → A` surjective, the fibre product
  `A' ×_A A''` is an object of `C_Λ`, with its two projections forming a pullback square in
  `C_Λ` (Stacks, Lemma 90.3.8 (06GH)).
- The addition map `k[ε] ×_k k[ε] → k[ε]`, `(a + bε, a + b′ε) ↦ a + (b + b′)ε`, is a morphism of
  `C_Λ`; it induces the vector space structure on tangent spaces in §4.3.
- Every object `R` of `Ĉ_Λ` is the limit of the objects `R/m_R^n` of `C_Λ`: the canonical map
  `R → lim_n R/m_R^n` is bijective, by Mathlib's `AdicCompletion.of_bijective`.

**Checks.**
- For `Λ = ℤ_p` and `k = 𝔽_p`, the ring `ℤ/p^{n+1}` with reduction to `𝔽_p` is an object of
  `C_Λ`: it is Artinian local with maximal ideal `(p)`. For `p = 2`, `n = 1`, `ℤ/4` has residue
  field `𝔽_2`. A definition that dropped the Artinian condition would also admit `ℤ_p`.
- `ℤ_p` is an object of `Ĉ_{ℤ_p}` and not of `C_{ℤ_p}`: its chain `p^n ℤ_p` of ideals does not
  stabilise, so it is not Artinian.
- The fibre product `k[ε] ×_k k[ε] ≅ k[x, y]/(x, y)²` has cotangent space `m/m²` of dimension `2`
  over `k`, while each factor has dimension `1`; the fibre product is not `k[ε]`.
- `k[ε] → k` is a small extension. `k[x]/(x³) → k` is not, since its kernel `(x)` is not
  annihilated by the maximal ideal (`x · x ≠ 0`), but it factors as the two small extensions
  `k[x]/(x³) → k[x]/(x²) → k`.
- The ring `k[x]/(x²) × k` with its first projection to `k` is Artinian but not local, so it is
  not an object of `C_Λ`.

### 4.3 Deformation functors and Schlessinger's conditions

The hull and prorepresentability theorems here use the classical coefficient setting: `Λ` is
complete Noetherian local and `Λ → k` is surjective, identifying `k` with its residue field.
They do not assert the general finite-residue-extension version of the Stacks setup.

Define `PredeformationFunctor Λ k`: a functor `F : C_Λ ⥤ Type` with `F(k)` a point (Stacks,
Remark 90.6.3 (06GT), the set-valued case of Definition 90.6.2 (06GS)). For `A' → A`, `A'' → A` with
the second surjective, define `θ : F(A' ×_A A'') → F(A') ×_{F(A)} F(A'')` and the conditions `H1`
(`θ` surjective whenever `A'' → A` is a small extension), `H2` (`θ` bijective for `A = k`,
`A'' = k[ε]`), `tangentSpace := F(k[ε])` with the `k`-vector space structure under `H2`
(`tangentSpace.addCommGroup`, `.module`, `add_def`: the sum is computed by §4.2's addition map `k[ε] ×_k k[ε] → k[ε]`; Lemma 90.12.2
(06IH)), `H3` (finite-dimensional tangent space), `H4` (`θ` bijective for `A' = A''` a small
extension of `A`), and `RS` (`θ` bijective whenever `A'' → A` is surjective) (Stacks, Definitions
90.10.1 (06HW), 90.12.1 (06IG), 90.16.1 (06J2), 90.16.8 (06J9); Remarks 90.10.3 (06HY), 90.13.5
(0D3G), 90.16.5 (06J6), 90.16.9 (06JA): for a set-valued functor the conditions `(S1)`, `(S2)` and
`(RS)` of Stacks are `H1`, `H2` and `RS`, where surjectivity of `θ` on small extensions gives it on
all surjections, Lemma 90.10.2 (06HX), and `RS` may likewise be checked on small extensions, Lemma
90.16.3 (06J4)). Define `SatisfiesH1H2 F := H1 ∧ H2`, Schlessinger's first two conditions, and
`IsDeformationFunctor F := RS`, the Rim–Schlessinger condition; together with the point `F(k)` of
the carrier this is a deformation functor in the sense of Remark 90.16.9 (06JA).
`IsDeformationFunctor.satisfiesH1H2`: `RS` implies `H1` and `H2` (Lemma 90.16.6 (06J7)). API:
`lifts_torsor` (for a deformation functor `F`, the lifts of `ξ ∈ F(A)` along a surjection `A' → A`
whose kernel `I` is killed by `m_{A'}`, in particular along a small extension, when nonempty, form
a torsor under `T_F ⊗ I`, with `act(0,x)=x`, `act(v+w,x)=act(v,act(w,x))` and a unique translator
between any two lifts; Lemma 90.17.5 (06JI)), `PredeformationFunctor.map` (functoriality on
tangent spaces: a natural transformation `φ : F ⟶ G` gives the differential `dφ : T_F → T_G`, its
component at `k[ε]`, which is `k`-linear when `F` and `G` satisfy `H2`; Definition 90.12.3 (06II),
Lemma 90.12.4 (06IJ)), `tangent_eq_derivations`
(for `h_R`, `T = Der_Λ(R, k)` through Tau Ceti's `derivationToTrivSqZeroExtEquivLift` for the tower
`Λ → R → k` with `B = M = k`, so that `TrivSqZeroExt k k` is `k[ε]` and lying over the tower's point
is the condition `ρ_{k[ε]} ∘ f = ρ_R`; Example 90.11.11 (06IC)). Define `prorep
R : PredeformationFunctor Λ k` for `R ∈ Ĉ_Λ`, `h_R(A) = {f : R →ₐ[Λ] A | ρ_A ∘ f = ρ_R}`, with maps given by composition. The
augmentation condition is part of the carrier, rather than an unspecified choice of a functor. *Needs:* §4.2; Mathlib
`DualNumber`; Tau Ceti `derivationToTrivSqZeroExtEquivLift`.

The Checks below use one test functor. For `Λ = k[[a, b]]`, let `V` be the subfunctor of the
one-point functor with `V(A)` a point when `a_A = 0` or `b_A = 0` in `A`, and empty otherwise; `V(k)`
is a point because `a` and `b` vanish in the residue field, so `V` is a predeformation functor.

**Checks.**
- `V(A)` has at most one element for every `A`.
- `V(k)` is a point, since `a_k = 0`.
- If `a_A ≠ 0` and `b_A ≠ 0`, then `V(A)` is empty; for `A = k[ε]` with `(a, b) ↦ (ε, ε)` it is empty.
- `V` fails `H1`. Take `A' = k[ε]` with `(a, b) ↦ (ε, 0)`, `A'' = k[ε]` with `(a, b) ↦ (0, ε)` and
  `A = k`, so that `A'' → A` is a small extension. Both factors have a point, while
  `A' ×_k A'' = k[ε₁, ε₂]` with `a ↦ ε₁`, `b ↦ ε₂` has none, so `θ` is not surjective. The one-point
  functor, which has a point at every `A`, satisfies `H1`.
- translation by zero fixes every lift.
- translating by `v+w` equals translation by `w` then `v`,
  for `v,w ∈ T_F ⊗_k I`.
- On `ℤ/3`, `act(v,x)=v+2x` has a unique translator
  between each pair, but `act(0,1)=2`; simple transitivity alone is not an action.
- For `R = Λ[[t_1..t_n]]`, `T_{h_R} = k^n`.
- The one-point functor satisfies `H1`–`H4` with zero tangent space.
- For `char k ≠ 2`, the quotient of `h_{k[[t]]}` by `t ↦ −t` satisfies `H1` and
  not `H2`.
- For `Λ = ℤ_p`, `R = ℤ_p[[x]]` and `k = 𝔽_p`, `T_{h_R}` consists of the points `x ↦ aε`, `p` of
  them, matching `Der_Λ(R, k) ≅ 𝔽_p` through `D ↦ D(x)`; the dual of the absolute cotangent space
  `m_R/m_R²`, with basis `p` and `x`, has `p²` elements, so the derivations are taken relative to `Λ`.
- For `f : R → S` in `Ĉ_Λ`, precomposition is a transformation `h_S ⟶ h_R`, and its differential
  runs `T_{h_S} → T_{h_R}`, opposite to `f`. For `Λ = k` and `t ↦ u²` from `k[[t]]` to `k[[u]]` it
  is zero, since the point `u ↦ aε` pulls back to `t ↦ (aε)² = 0`; for `t ↦ u` it is the identity
  of `k`, so the differential is not the zero map.

- Every point preserves the fixed map to the residue field.
- evaluation at `k` has the single point `ρ_R`.
- The image along `A → B` is the composite `R → A → B`, using the
  native algebra-map composition.
- A map with `ρ_A ∘ f ≠ ρ_R` is not an `h_R(A)` point.

### 4.4 Versality, hulls and Schlessinger's theorem

Define `IsSmoothMorphism η` for `η : F → G` of predeformation functors: for every surjection `A' → A` in `C_Λ`, `F(A') → F(A) ×_{G(A)} G(A')` is surjective (Stacks, Definition 90.8.1 (06HG));
`FormalElement F R := h_R → F` for `R ∈ Ĉ_Λ` (such transformations correspond to the formal objects
of Definition 90.7.1 (06H3) over `R`, Remark 90.7.12 (06HC)); `IsVersal ξ` for a formal element:
`ξ : h_R → F` is smooth (Definition 90.8.9 (06HR)); `IsHull ξ`: versal and bijective on tangent
spaces, the hull of Remark 90.15.6 (06IY) (condition (90.15.0.1) of Section 90.15 (06IL)), as opposed
to the minimal versal formal objects of Definition 90.14.4 (06T4); `IsProrepresentable F`: some `ξ`
is an isomorphism (Definition 90.6.1 (06GX)). The statements below are made in the classical setting
set out at the start of §4.3, where `Λ → k` is surjective, so `k' = k`, `Der_Λ(k, k) = 0`, and the
two tangent conditions (90.15.0.1) and (90.15.0.2) of Section 90.15 coincide. Prove `IsHull.unique`
(two hulls have isomorphic rings: in the classical setting a hull is a minimal versal formal
element, Lemma 90.15.1 (06IR), and minimal versal formal elements are unique up to isomorphism,
Lemma 90.14.5 (06T5)), `IsProrepresentable.isHull`, `smooth_iff_powerSeries` (`h_R → h_Λ` is smooth
iff `R ≅ Λ[[t_1..t_n]]`), `IsVersal.exists_hull_of_H1H2`: **under `SatisfiesH1H2`** (which every
deformation functor satisfies) and `H3`, every versal formal element `ξ : h_R → F` factors as
`h_R → h_{R_0} → F` with `(R_0, ξ_0)` a hull and an isomorphism `e : R ≅ R_0[[t_1..t_r]]` for some
finite `r`, with `ξ` the composite. The map `h_R → h_{R_0}` sends `x : R → A` to `a ↦ x(e⁻¹(C(a)))`,
fixing the factorization as the coefficient inclusion under `e` (Stacks, Lemmas 90.14.2 (06T2) and
90.14.3 (06T3): under `(S1)` a versal formal object is a power series extension of a minimal versal
one; Lemma 90.15.4 (06T8): under `(S2)` the minimal versal formal object satisfies (90.15.0.2), which
in the classical setting makes it a hull); the hypotheses are necessary: a predeformation functor
can have a versal element and no hull (the versal quotient Check below, which fails `H2`). Prove
`schlessinger_hull`: in the classical setting a predeformation functor has a hull iff it satisfies
`H1`, `H2` and `H3` (a hull forces `H1`, `H2` and `H3`, Lemma 90.15.2 (06IV); conversely `H1`, `H2`
and `H3` give a versal formal element, Lemma 90.13.4 (06IW), and then a hull, Theorem 90.15.5 (06IX),
whose three conditions are equivalent when `k' ⊂ k` is separable, as Remark 90.15.6 (06IY) records
for hulls); and
`schlessinger_prorepresentable`: in the classical setting `F` is prorepresentable iff it is a
deformation functor with finite-dimensional tangent space (Theorem 90.18.2 (06JM), whose third
condition, injectivity of `γ : Der_Λ(k, k) → T_F`, holds because `Der_Λ(k, k) = 0` when `Λ → k` is
surjective), equivalently iff it satisfies `H1`, `H2`, `H3` and `H4` (Schlessinger 1968, Theorem 2.11;
a prorepresentable functor satisfies `RS`, Example 90.16.10 (06JB)).
*Needs:* §4.2, §4.3; Mathlib `AdicCompletion`, `MvPowerSeries`.

**Checks.**
- For `F = h_R`, `(R, 𝟙)` is a hull and `F` is prorepresentable.
- `h_R → h_Λ` is smooth iff `R` is a power series ring over `Λ`.
- For `F = h_{k[[t]]}`, `(k[[t, s]], t ↦ t)` is versal and not a hull (tangent
  map not injective); `IsVersal.exists_hull_of_H1H2` recovers the hull `k[[t]]` with `r = 1`.
- For `char k ≠ 2`, the quotient functor `D` in the dual-number quotient Check (a
  predeformation functor failing `H2`) has the versal formal element `h_{k[[t]]} → D` and no hull,
  because a hull would force `H2`; this is the counterexample outside the hypotheses of
  `IsVersal.exists_hull_of_H1H2`, and `schlessinger_hull` confirms it.
- For `ξ : h_R → h_{R₁}`, factorisation through
  the identity of `h_{R₁}` is unique: `ξ = π ∘ id` forces `π = ξ`. In the two-variable
  example, `s ↦ 0` and `s ↦ t` are retractions of the ring inclusion, hence have the
  opposite functorial direction; they do not give two such factorisations.

### 4.5 Obstruction theories

Define `ObstructionTheory F` for a predeformation functor `F`: a
finite-dimensional `k`-vector space `O` and, for every small extension `e : 0 → I → A' → A → 0` in
`C_Λ` and every `ξ ∈ F(A)`, an element `ob_e(ξ) ∈ O ⊗_k I` (not `O`: the kernel `I` is a
one-dimensional `k`-vector space whose identification with `k` is a choice, and the class must be
independent of it), satisfying `lift_iff` (`ob_e(ξ) = 0` iff `ξ` lifts to `F(A')`),
`ob_naturality` (for a morphism of small extensions `e → e'` over `A → A_1`, `I → I_1`, `ob_{e'}(ξ') = (1 ⊗ (I → I_1))(ob_e(ξ))` when `ξ'` is the image of `ξ`). This is an elementary
obstruction theory, restricted to nonzero one-dimensional kernels. It is not the all-module
obstruction functor of Stacks, Definition 98.22.1 (07YG); that definition supplies the broader
comparison of terminology. Small extensions are those of Definition 90.3.2 (06GD): surjections with
nonzero principal kernel killed by the maximal ideal.
API: `lift_iff'`, `ObstructionTheory.zero` for a functor lifting across all elementary small
extensions, and `ObstructionTheory.map` along a smooth morphism of functors. Obstruction
functors on arbitrary finite-dimensional kernels, direct-sum compatibility, and bounds on
relations in a hull are outside this subsection's scope. The presentation `k[[t]]/(t) = k`
illustrates why an elementary obstruction space alone is not a bound on the number of
relations in an arbitrary presentation. *Needs:* §4.3, §4.4; Mathlib `TensorProduct`.

**Checks.**
- `h_{Λ[[t_1..t_n]]}` has the zero obstruction theory.
- For `R = Λ[[t]]/(t²)`, every obstruction theory for `h_R` has
  `dim O ≥ 1` (the minimal presentation has one relation).
- `h_{k[[x, y]]/(xy)}` is not unobstructed (the lift of `(x, y) ↦ (ε, ε)` to `k[ε]/(ε³)` fails).
- The assignment `ob_e(ξ) := [ξ lifts] ? 0 : v` for a fixed `v ≠ 0 ∈
  O ⊗ I` cannot in general be natural in kernel isomorphisms: over `ℚ`, scaling `ε ↦ 2ε`
  in `ℚ[ε]/(ε³) → ℚ[ε]/(ε²)` scales its kernel by `4`; a fixed nonzero obstruction value
  would have to satisfy `v = 4v`.
- With `Λ = k`, the one-point functor, `R = k` and the zero
  theory, `R = k[[t]]/(t)` is not a minimal presentation (`d = 1 ≠ dim T_F = 0`), so
  a relation bound without minimality would assert the false inequality `1 ≤ 0`.
- fix `Λ=k`, a `k`-scheme `T`, a smooth `k`-scheme `X`, and
  `a:T→X`. On `C_k` use the functor of maps `T_A=T×_k Spec A → X_A` reducing to `a`.
  The prescribed thickenings are `T_A ↪ T_{A'}` from small extensions `A'→A`.
  If `H¹(T,Hom(a^*Ω_{X/k},O_T))` is finite-dimensional, it is an obstruction space
  (§4.1); this holds, for example, when `T` is proper of finite type over `k`.
- For `T=𝔸²_k∖{0}`, `X=𝔸¹_k`, `a=0`, this group
  is `H¹(T,O_T)`, with basis `x^(−i)y^(−j)` for `i,j≥1`. It is infinite-dimensional
  and fails `ObstructionTheory`'s finiteness condition (the two-affine Čech computation
  of §2.6).

- In `ker(ℤ/8 → ℤ/2)`, `2 · 2 = 4 ≠ 0`.
  Thus an arbitrary surjection's kernel is not an `𝔽₂`-vector space; the kernel
  construction and its linear maps require the small-extension hypothesis.

### 4.6 Deformations of algebras, smooth schemes, line bundles and nodes

Prove *algebra_deformation_classes*: for `0 → I → A' → A → 0` square-zero,
`B` flat over `A`, and an existing flat lift of `B` to `A'`, lift isomorphism
classes form a torsor under `Ext¹_B(NL_{B/A}, B ⊗_A I)`; infinitesimal
automorphisms are `Hom_B(Ω_{B/A}, B ⊗_A I)`. Here `NL` is the two-term
cotangent complex supplied by `Algebra.Extension.cotangentComplex`, using a free
presentation and presentation independence (Stacks 08S7, 08S5, 0GPT).
The exact two-term declarations are
`Algebra.Extension.cotangentComplex`, `exact_cotangentComplex_toKaehler` in
`Mathlib/RingTheory/Extension/Cotangent/Basic.lean`; §4.6 packages this map in
degrees `−1,0` before taking `Ext¹`. Prove
`deformations_of_smooth_schemes`: for `X` smooth proper over `k` and a small extension `A' → A`,
the obstruction to deforming a deformation `X_A` over `A` to `A'` lies in `H²(X, T_X) ⊗ I`
(Stacks, Lemma 92.23.1 (08V5), part (1), for `X_A → Spec A ⊂ Spec A'` and `G = O_X ⊗_k I`. A solution
with this `G` is a scheme by Lemma 37.2.2 (05YV) and flat over `A'` by Lemma 91.5.2 (08LI). `X_A` is
smooth over `A` by Lemma 37.10.3 (06AG), part (17); on affine opens `L_{X_A/A}` is `L_{B/A}`
(Lemma 92.24.2 (08T3)), which is `Ω_{B/A}[0]` for smooth `A → B` (Lemma 92.9.1 (08R5)), so
`Ext²(L_{X_A/A}, G) = H²(X, T_X) ⊗ I` as `Ω_{X_A/A}` is finite locally free. A Čech route lifts the
affine opens of `X_A`, where this group vanishes. Over each overlap, affine as `X_A` is separated (06AG, part (6)), two
lifts are isomorphic, the torsor of Lemma 91.8.1 (0D14), part (1), being under an `H¹` that vanishes
there, and their isomorphisms form a torsor under `Γ(T_X ⊗ I)` (part (2)); the discrepancy of chosen
isomorphisms on triple overlaps is a Čech 2-cocycle whose class is the obstruction), the
deformations form a torsor under `H¹(X, T_X) ⊗ I`, and automorphisms are `H⁰(X, T_X) ⊗ I`; for an
invertible sheaf `L` on `X_A`, the obstruction to deforming `L` lies in `H²(X, O_X) ⊗ I` with
deformations a torsor under `H¹(X, O_X) ⊗ I` (Stacks, Example 93.9.1 (0DY7), Lemmas 93.9.2–93.9.5
(0DY8, 0DY9, 0DYA, 0ET5), 93.16.4 (0DZQ), 91.8.1 (0D14), 37.13.7 (0D0N), 37.4.1 (0C6R)). Prove
`node_versal_deformation` in §4.3's coefficient setting (`Λ` complete Noetherian local with
residue field `k`): the deformation functor of the split node `k[[u, v]]/(uv)` has hull
`Λ[[t]]` with versal family `uv = t`. Separately, for a stable nodal curve `C/k` of genus
`g ≥ 2`, its deformation functor has a formally smooth hull of relative dimension `3g−3`,
noncanonically `Λ[[t_1..t_{3g−3}]]`. For the additional labelled-coordinate assertion assume
`k` algebraically closed, let `δ` be the number of geometric nodes of `C`, and choose their
ordering and split local coordinates. The hull coordinates can then be chosen so that the
family at the `i`th node is `uv = t_i` and its persistence locus is `t_i = 0`, for `1 ≤ i ≤ δ`
(Deligne–Mumford 1969, §1, the split-node example and Proposition (1.5), pp. 81–82,
Theorem (1.6), p. 83). Over a general residue field the individual geometric smoothing
coordinates are asserted after geometric base change, with their descent action retained;
the smooth-hull dimension does not require such coordinates to descend. The local `uv = t`
convention is the rational split-node convention used in §4.18. *Needs:* §2.6, §4.1, §4.3, §4.4, §4.5; Mathlib
`Algebra.Extension.cotangentComplex` (`NL`), `Ext`; StableReduction Layers 1, 3.

**Checks.**
- A smooth algebra deforms uniquely up to isomorphism (`NL`
  is `Ω` in degree `0`, its `Ext¹` vanishes; formal smoothness supplies existence).
- `ℙ¹` is rigid (`H¹(ℙ¹, T) = H¹(ℙ¹, O(2)) = 0`) and unobstructed (`H²(ℙ¹, O(2)) = 0`, as `ℙ¹`
  has dimension one), so every deformation of `ℙ¹` over `A` lifts to `A'`, uniquely up to
  isomorphism.
- An elliptic curve has one-dimensional `H¹(T)` and `H²(T) = 0`.
- The fibre of `uv = t` over `t ≠ 0` is smooth.
- Over algebraically closed `k`, a stable curve with `δ`
  ordered nodes has `δ` individual persistence hyperplanes in its `3g−3`-dimensional hull.
- A stable real genus-two curve obtained from `ℙ¹_ℂ` by identifying
  `i` with `2i` and `−i` with `−2i`, with conjugation descent, has one closed node with residue
  field `ℂ` and two geometric nodes. Its local smoothing tangent space is a `ℂ`-line, hence has
  real dimension two. After complexification the two parameters are `a+ib` and `a−ib`, exchanged
  by conjugation. Their combined persistence boundary descends as `a²+b² = 0`; the individual
  hyperplanes do not descend to real coordinate hyperplanes.

### 4.7 The formal spectrum and adic thickening systems

Define `AdicRing`: a ring `A` with a finitely generated ideal `I` such that `A` is `I`-adically
complete and separated (Mathlib `IsAdicComplete I A`) (Stacks, Definition 15.37.1 (07E8)). It fixes
the ideal, as the levels `Spec (A/I^{n+1})` below require; Tau Ceti's `TauCeti.IsAdicRing`
(`TauCeti/RingTheory/AdicRing/Basic.lean:37`) is the property of a topological ring that some
finitely generated ideal of definition makes it complete, with no ideal fixed. Define
`AdicThickeningSystem`: a sequence of schemes `X_n` with closed immersions `ι_n : X_n → X_{n+1}`
that are thickenings (Tau Ceti's `TauCeti.AlgebraicGeometry.IsThickening`) and satisfy `ker ι_n = (ker (X_0 → X_{n+1}))^{n+1}` (so `X_n` is the `n`-th
infinitesimal neighbourhood of `X_0` in `X_{n+1}`), with `reduction n`, `levelMap`, `Hom` (families
of morphisms `X_n → Y_n` commuting with the `ι`), `IsAdicHom` (each square is cartesian),
`ofScheme X` (the constant system), `IsLocallyNoetherian`, `pullback` of adic morphisms computed
levelwise with `pullback_X`. Stacks, Definition 87.9.9 (0AIF), defines `Spf A` as the colimit of the
sheaves `Spec(A/I)` over the ideals of definition; here the same data are kept as the level system
`(Spec(A/I^{n+1}))_n` with its transition maps. This is not the category of formal
schemes: its morphisms carry the chosen ideal of definition into the target's at the same level,
and a continuous morphism of formal schemes need not do so (the power-series map Check below). This section uses the category of adic thickening systems with the stated level-preserving morphisms.
Define `Spf A` for an adic ring as
the system `Spec (A/I^{n+1})`; `A = lim A/I^{n+1}` is Mathlib `AdicCompletion.of_bijective`. Define `Spf.homEquiv` (adic
thickening system morphisms `Spf B → Spf A` are ring maps `A → B` with `φ(I) ⊆ J`, the
level-preserving ones), `Spf.ofScheme` (for `I = 0`, `Spf A = Spec A`),
`Spf.map` (Stacks, Section 87.2, Definitions 87.9.7, 87.9.9). *Needs:* §4.1; Mathlib
`IsAdicComplete`, `AdicCompletion`, `Ideal.Quotient.factor`, `IsPullback`.

**Checks.**
- Take `X₀=Spec k`, `X_n=Spec k[t]/(t³)` for `n≥1`, with the
  origin inclusion followed by identity transitions. Every transition is a thickening, but
  at `n=1` its kernel is zero while `(ker(X₀→X₂))²=(t²)≠0`; it is not an adic system.
- `Spf ℤ_p` has one point.
- For `I = 0`, `Spf A = Spec A`.
- `Spf k[[t]]` has one point and `Spec k[[t]]` two.
- The only endomorphism of `ℤ_p` is the identity, so `Spf ℤ_p` has only the
  identity endomorphism.
- For an affine scheme `Spec A`, the constant system, with every level `Spec A`, is `Spf A` with
  the zero ideal. A non-affine scheme does not arise this way: the constant system of `ℙ¹_k` has
  level zero `ℙ¹_k`, while `Spf` of a ring has affine levels, and `ℙ¹_k` is not affine (its ring of
  global sections is `k`, whose spectrum has dimension `0`, while `ℙ¹_k` has dimension `1`).
- The reductions of the completion of `𝔸¹_{ℤ_p}` along `p = 0` are `𝔸¹` over
  `ℤ/p^{n+1}`.
- `Spf k[[s, t]] → Spf k[[s]]` (`s ↦ s`) is not adic: `(s)` does not generate
  an ideal of definition of `k[[s, t]]`.
- The identity of `k[[t]]` is continuous from the `(t)`-adic to
  the `(t²)`-adic topology but `(t) ⊄ (t²)`, so it is not a level-preserving morphism `Spf (k[[t]],
  (t²)) → Spf (k[[t]], (t))`; continuity follows from `(t)² ⊆ (t²)`.
- `Spf A` is locally Noetherian for `A` Noetherian.

*Lean:* `Formal.AdicRing`, `Formal.levelMap`, `Formal.AdicThickeningSystem`. Morphisms of
systems, `Spf` and the rest of the API are specified in this README only.

### 4.8 Formal completion and coherent formal modules

Define *Scheme.formalCompletion X I* for a scheme `X` and `I : X.IdealSheafData`: the adic
thickening system of the infinitesimal neighbourhoods `V(I^{n+1})`, with `toScheme n : V(I^{n+1}) → X`, `map` (functoriality for morphisms carrying the first centre into the second), `reduction`
(Stacks, Lemma 87.14.2 (0AIZ), Definition 87.14.3 (0AMC), Lemma 87.14.6 (0GBA)). Prove
*formalCompletion.isLocallyNoetherian* (for `X` locally Noetherian the system is locally
Noetherian). Flatness of the adic completion of a Noetherian local ring is supplied by
Mathlib `AdicCompletion.flat_of_isNoetherian`; this is not a flatness assertion about the individual
closed-immersion reductions. Prove *formalCompletion_spec* (for `X = Spec A` and `I`
finitely generated, `X/V(I) ≅ Spf Â`; Lemma 87.14.6 (0GBA)). Define `CoherentFormalModule 𝔛` for an
adic thickening system: inverse systems `(F_n)` with `F_n` a finitely presented `O_(X_n)`-module and
isomorphisms `ι_n^* F_{n+1} ≅ F_n`. The general system and
*completionFunctor X I M* (`M ↦ (M/I^(n+1) M)_n`) require `M` finitely presented.
For **Noetherian `X`**, prove *coherentFormalModule_abelian*: the category on
`formalCompletion X I`, with compatible families of linear maps as morphisms, is
abelian (Stacks, Lemma 30.23.2). Prove *completionFunctor_exact* for coherent modules
on such `X`, exact in this abelian category by Artin–Rees
([Lemma 30.23.4, 0881](https://stacks.math.columbia.edu/tag/0881)). This does not assert
termwise exactness: multiplication by `t` on `k[[t]]` becomes zero modulo `t`.
Prove `coherentFormalModuleEquivSpec` for **Noetherian `A`** and an ideal `I`:
coherent formal modules on `Spf Â` are equivalent to finite `Â`-modules; the functors
are inverse limit of sections and reduction modulo `I^{n+1}`
([Lemma 30.23.1, 087W](https://stacks.math.columbia.edu/tag/087W)). For complete
Noetherian `A`, `coherentFormalModuleEquivSpec_effective` gives the compatible
reduction isomorphisms with a finite `A`-module. Finite modules in this regime are
finitely presented, as are all their reductions. General adic rings retain the
finitely presented carrier; they do not supply this finite-module equivalence.
Prove *completionFunctor_obj_sections* on Noetherian affine `X = Spec A` with
coherent `M`: inverse-limit sections are the `I`-adic completion of `Γ(X,M)`
(Stacks, §30.23, Lemma 30.23.1 (087W) and Equation (30.23.3.1) (0880)).

*Needs:* §4.7; Mathlib `IdealSheafData.subscheme`, `inclusion`, `AdicCompletion`,
`AdicCompletion.map_exact`, `AdicCompletion.flat_of_isNoetherian`, `SheafOfModules.IsFinitePresentation`,
`Scheme.Modules.pullback`.

**Checks.**
- The reductions of the completion of `𝔸¹_k` at the origin
  are `Spec k[t]/(t^{n+1})`, those of `Spf k[[t]]`.
- For `I = ⊥` the completion system is constant with value `X`; for `I = ⊤`
  every level is empty. The ring `k[[t]]` is not Artinian, so its formal spectrum
  is not a single infinitesimal neighbourhood.
- For a complete Noetherian `A`, `A → Â` is bijective.
- For `I = 0` the completion functor is the identity.
- `k[x] → k[[x]]` is not surjective, so multiplication by
  `1/(1 − x)` is not the completion of an endomorphism of `O_{𝔸¹}`: the completion functor is not
  full.
- `ℤ/p^m` is `p`-adically complete.
- For `X = Spec R` of a DVR and `Z` the closed point, `R → R̂` is
  flat; if `R` is already complete it is an isomorphism.
- For `A = k[x_0,x_1,…]`,
  `I = 0` is finitely generated and `A` is `I`-adically complete. The cyclic module
  `M = A/(x_0,x_1,…)` is finite but not finitely presented; its associated sheaf
  cannot be level zero of a constant coherent formal module.
- For a complete Noetherian
  adic ring, every coherent formal module is the compatible reduction system of a
  finite module, as in `coherentFormalModuleEquivSpec_effective`.
- multiplication by `t` on `k[[t]]` is
  injective, but its reduction on `k[[t]]/(t)` is zero and not injective. Exactness
  in the coherent formal category therefore cannot mean exactness at every level.

*Lean:* `Formal.Scheme.CoherentFormalModule` (on §4.7's `Formal.AdicThickeningSystem`). The
completion *Scheme.formalCompletion* and the functor
*completionFunctor* are specified in this README only (their thickening and adic conditions are
theorems); §4.10's Lean statement takes the levels `V(I^(n+1))` as an adic thickening system with
closed immersions of ideal `I^(n+1)` into `X`.

### 4.9 The theorem on formal functions and Stein factorisation

Prove `theorem_on_formal_functions`: for `f : X → Spec A` proper with `A` Noetherian, `I ⊆ A` an
ideal and `F` coherent on `X`, `H^p(X, F)^∧ ≅ lim_n H^p(X, F/I^n F)` for every `p`, where the left
side is the `I`-adic completion of the finite `A`-module `H^p(X, F)`; the inverse system `H^p(X,
F/I^n F)` is Mittag-Leffler, and for `f` proper to a Noetherian scheme `Y`, `(R^p f_* F)^∧_y ≅ lim_n
H^p(X_n, F_n)` on the completion of the local ring at `y` (Stacks, Proposition 30.19.1 (02O5),
Lemma 30.19.3 (0897), Lemma 30.20.4 (02OB), Theorem 30.20.5 (02OC), Lemmas 30.20.6 (087U), 30.20.7
(02OD)). The shared destination is `TauCeti/AlgebraicGeometry/Cohomology/FormalFunctions.lean`,
exporting `Scheme.Modules.Cohomology.formalFunctionsIso` for the displayed completion
isomorphism, `formalFunctions_mittagLeffler` for its inverse system, and
`formalFunctions_local` for the local-ring version. These are the general
formal-functions targets of this subsection, on the existing
`Scheme.Modules.Cohomology` and §4.8 completion carriers.

The theorem-level supplier direction is: JacobianChallenge Layer C supplies
finiteness of coherent cohomology over a Noetherian affine base (02O6) and
coherence of higher direct images under proper morphisms (02O5). Together with §4.8's module completion and Artin–Rees,
these feed `formalFunctionsIso` here. JacobianChallenge Layer C's subsequent
Grothendieck Picard construction consumes this specific API. StableReduction's
J-C contract consumes the same earlier pushforward, base-change, semicontinuity,
projection-formula and Leray inputs directly; it is not a prerequisite Picard
construction for formal functions. Prove
`stein_factorization`: a proper morphism `f : X → Y` of Noetherian schemes factors as `X → Spec_Y
(f_* O_X) → Y` with the first map proper with geometrically connected fibres and `f_* O = O`, the
second finite; Zariski's connectedness theorem: if `f_* O_X = O_Y` then the fibres of `f` are
geometrically connected, since then the Stein factorisation is `f` itself (Stacks, Theorem 37.53.4
(03H0)). *Needs:* §0.1,
§2.6, §4.8; JacobianChallenge Layer C (proper coherent-cohomology finiteness
and coherent higher direct images, before the Picard construction).

**Checks.**
- For `X = Spec A` the theorem reads `M^∧ = lim M/I^n M`.
- For `ℙ¹_A` and `F = O`, `H⁰ = A` and `A^∧ = lim A/I^n`.
- For the blow-up of a regular surface at a closed point `x`, `f_* O = O` and
  the fibre over `x` is `ℙ¹_{κ(x)}`, connected.
- For a finite morphism the Stein factorisation is `X = Spec_Y f_* O_X → Y`.

### 4.10 Grothendieck's existence theorem and algebraization

Let `A` be a Noetherian adic ring with ideal `I` and `quotMap A n : Spec (A/I^{n+1}) → Spec A`.
Prove `grothendieck_existence`: for `f : X → Spec A` proper and `I` the ideal sheaf of
`f⁻¹(V(I))`, every coherent formal module on `X/V(I)` (§4.8) is the completion of a coherent `O_X`-module,
with isomorphisms commuting with all transitions. Prove
`grothendieck_existence_fullyFaithful`: compatible morphisms of such completions
come from unique morphisms of coherent modules, so that completion is an equivalence of categories
(Stacks, Section 30.24
(087V), Lemmas 30.24.1 (0883), 30.24.3 (0885), Section 30.25 (0886), Lemmas 30.25.2–30.25.3 (088A,
088B), Proposition 30.25.4 (088C), Theorem 30.27.1 (088E), Remark 30.27.2 (088F)). Prove
`algebraize_hom`: for `X` proper and `Y` separated and locally of finite type over
`Spec A`, a **morphism of adic thickening systems** `g : (X_n) → (Y_n)` over `(Spec A/I^{n+1})_n`,
that is a family `g_n : X_n → Y_n` over `A/I^{n+1}` with `g_n = g_{n+1} ×_{Y_{n+1}} Y_n` on
`X_n = X_{n+1} ×_{Spec A/I^{n+2}} Spec A/I^{n+1}` (the transition squares commute), comes from a
unique morphism `G : X → Y` over `A` with `G_n = g_n` for all `n` (Stacks, Lemmas 30.28.1 (0899),
30.28.2 (09ZT), 30.28.3 (0A42), the last for `Y` of finite type). The locally-finite-type case
reduces to 0A42. `X_0` is quasi-compact, so `g_0(X_0)` lies in a quasi-compact open `V ⊆ Y`, which
is separated and of finite type over `Spec A` (Schemes, Lemma 26.19.2 (01K4)). Every `g_n` lands in
`V`, since `X_n` has the points of `X_0` and `g_n` restricts to `g_0`. Every `G : X → Y` over `A`
with `G_0 = g_0` lands in `V` as well: each point of the Noetherian `X` specialises to a closed point
(Properties, Lemma 28.5.9 (02IL)); a closed point maps to a closed point of `Spec A`, as `X → Spec A`
is closed; every maximal ideal of `A` contains `I` (Algebra, Lemma 10.96.6 (05GI), part (4)), so the
closed points of `X` lie in `X_0`; and the open `V` contains every generalisation of a point of
`G(X_0) ⊆ V`. Lemma 0A42 for `V` then gives existence and uniqueness. The compatibility with
transitions is essential: for `A = k[[t]]`,
`X = Spec A` and `Y = 𝔸¹_A`, the maps `g_0 : Spec k → 𝔸¹_k` at `0` and `g_1 : Spec k[t]/(t²) → 𝔸¹_{k[t]/(t²)}` at `1` do not form a system and come from no morphism (the incompatible-reductions Check below). The scope here is coherent modules and compatible morphisms on given proper
schemes. Algebraization of a polarized adic system, the corresponding category equivalence,
and effective formal deformations of curves are outside this subsection. Theorem 30.28.4
(089A) concerns a compatible ample system of invertible sheaves, a hypothesis not supplied
by properness of the initial fibre alone. *Needs:* §4.7, §4.8, §4.9; Mathlib `IsProper`,
`IsSeparated`, `LocallyOfFiniteType`.

**Checks.**
- For `X = Spec A`, coherent formal modules are finite
  `A`-modules (completeness of `A`).
- A coherent formal module on `ℙ¹_{A/I^{n+1}}`
  compatible in `n` is the completion of a coherent sheaf on `ℙ¹_A`.
- A compatible system `Spec A/I^{n+1} → 𝔸¹_{A/I^{n+1}}` is a
  point `a ∈ A` by completeness.
- The family `g_n` with `g_0 = 0` and `g_1 = 1` (mod `t²`) is not
  a morphism of adic thickening systems (`g_1` restricts to `1 ≠ 0` on `X_0`), and no `G : Spec
  k[[t]] → 𝔸¹` has both reductions.
- For `A = k[[t]]`, `X = Spec A` and `Y = ∐_{m ∈ ℕ} 𝔸¹_A`, which is separated and locally of
  finite type but not quasi-compact, a compatible system `g_n` sends the point `X_0` into one copy
  `V ≅ 𝔸¹_A`, every `g_n` lands in that copy, and the system is a point `a ∈ A` of it as in the
  Check on `𝔸¹` above. Lemma 0A42 does not apply to `Y` itself; the reduction to the quasi-compact
  open `V` does.
- For `A = k[[t]]`, `X = Spec A` and
  `M = N = O_X`, a compatible family of maps on the levels is multiplication by residues
  `a_n ∈ k[t]/(t^{n+1})` with `a_{n+1} ≡ a_n mod t^{n+1}`; it is the family of restrictions of
  multiplication by the unique series `a = lim a_n ∈ A`. The residues `a_0 = 0` and `a_1 = 1` fail
  the compatibility hypothesis, and a statement without it would have no `G`.

*Lean:* `Formal.grothendieck_existence` (essential surjectivity; the completion along the closed
fibre is an adic thickening system `𝔛` with closed immersions `j n : 𝔛.X n → X` of ideal
`I^(n+1)` compatible with the transitions, so that `𝔛.X n` is `V(I^(n+1))`), `Formal.quotMap`,
`Formal.quotIncl`, `Formal.levelIncl`, `Formal.algebraize_hom`, and
`Formal.grothendieck_existence_fullyFaithful` (full faithfulness, on the same adic thickening system
and closed immersions: for finitely presented `M`, `N` on `X`, maps `j n^* M → j n^* N` compatible
with the transitions are the restrictions of a unique `M → N`).

### 4.11 Modifications and strict transforms

Modifications are Tau Ceti's: `TauCeti.AlgebraicGeometry.IsModification f`
(`TauCeti/AlgebraicGeometry/Morphisms/Modification/Basic.lean:53`; `f` is proper and there is a dense
open `U ⊆ S` with `f⁻¹(U)` dense in `S'` and `f` an isomorphism over `U`, Stacks, Definition 29.52.11
(0AAZ); no integrality is assumed), with `IsModification.birationalOver` (`:65`: `f` is birational
over `S`, Mathlib's `Scheme.BirationalOver f (𝟙 S)`), `IsModification.birational` (`:70`, Mathlib's
`Scheme.Birational`), the instances `IsModification.of_isIso` (`:60`, isomorphisms) and
`IsModification.comp` (`Composition.lean:75`), and `IsModification.isIso_of_isFinite`
(`Finite.lean:53`; a finite modification of a normal integral scheme by a reduced scheme is an
isomorphism, Lemma 29.55.8 (0AB1)). Prove *IsModification.centre* (the closed set over which `f` is not
an isomorphism, with `f` an isomorphism over its complement), *IsModification.isAlteration* (§4.16)
and *IsModification.functionField_equiv* (a modification of integral schemes induces an isomorphism of
function fields). Define the strict transform
with its centre explicit: for `f : X → S`, a modification `φ : S' → S` and a **chosen dense open**
`U ⊆ S` over which `φ` is an isomorphism (`IsModification.Witness φ U`), put `Y = X ×_S S'`
and `V = X ×_S φ⁻¹(U)`. The constructors and their API require that the open immersion
`j : V → Y` is quasi-compact. This holds if the complement of `U` is defined by a finite-type
quasi-coherent ideal on `S`, if `Y` is locally Noetherian, or in the blow-up case below.
Then `strictTransform f φ U : Y.IdealSheafData` is the ideal sheaf of the scheme-theoretic
closure of `V` in `Y`, and `strictTransformModule f φ U M`, for quasi-coherent `M` on `X`,
is the quotient of `N = pr_X^* M` by `ker(N → j_* j^* N)`, the sections vanishing on `V`.
Here `j_*` is scheme-site direct image. Prove **strictTransform_supportComparison**: for
quasi-compact `j`, this supported subsheaf and its quotient are quasi-coherent, and for `N = O_Y`
the kernel cuts out the scheme-theoretic closure, whose support is the topological closure of `V`
(Stacks, Lemmas 26.24.1 (01LC), 29.6.3 (01R8)). If a finite-type quasi-coherent ideal `J` on `Y`
defines `Y ∖ V`, identify the kernel on every affine open with the elements annihilated by some
power of `J`. For `J = (a_1,…,a_r)`, vanishing on each `D(a_i)` gives an annihilating power of
each generator, and finite generation gives one power of `J` annihilating the element
(Stacks, Lemma 47.9.1 (0A6R), degree zero). This is a degree-zero comparison; §2.7's derived
comparison retains its Noetherian hypotheses. API under the same quasi-compactness hypotheses: `strictTransform_eq_closure`
(the support is the closure of the preimage of `U`), `strictTransform_independent_of_witness` (for
`U ⊆ U'` both witnesses with `f⁻¹(U)` scheme-theoretically dense in `f⁻¹(U')`, the strict transforms
agree; in particular for `X` reduced and `U`, `U'` both dense in `X` the choice is immaterial, while
for `X` with embedded components it is not: the identity modification of `𝔸¹` with `X = {0}` gives
`X` for `U = 𝔸¹` and `∅` for `U = 𝔾_m`), `strictTransform_unique_of_flat` (for integral `S` and `S'`, a closed subscheme `Z ⊆ X
×_S S'` that is flat over `S'` and agrees with `X ×_S S'` **as closed subschemes** over `φ⁻¹(U)`
(`Z ×_{S'} φ⁻¹(U) = X ×_S φ⁻¹(U)` scheme-theoretically, not merely on supports) is the strict
transform; support agreement alone fails for `X = Spec k[ε]/(ε²)` against its reduced point),
`strictTransform_comp` (transitivity along composites of modifications, with quasi-compact
retained-open inclusions at each stage), `strictTransform_self`
(for integral `S` and `S'`, `strictTransform (𝟙 S) φ U = ⊥`), `strictTransform_eq_blowup` (for `φ` the blow-up of `S` along a
closed subscheme `C` with `U = S ∖ C` a modification witness and exceptional ideal
`E = C·O_{S'}`, the exceptional effective Cartier divisor makes `E` invertible and its pullback
to `Y` finite type, so `j` is quasi-compact and the comparison applies. The strict transform of
`f` is StableReduction Layer 4's strict transform along the blow-up, and `strictTransformModule`
is the quotient of `pr^* M` by its pulled-back `E`-power torsion (Stacks, Definition 31.34.1
(080D), Lemma 31.34.2 (080E))),
`strictTransform_closedImmersion` (for `X → S` a closed immersion, the strict transform is the
closure of `X ∩ U` in `S'`, the blow-up of `X` along `X ∩ C` in the blow-up case). *Needs:* §0.9,
§2.7 (degree-zero supported sections); Tau Ceti `TauCeti/AlgebraicGeometry/Morphisms/Modification/`,
`Scheme.IdealSheafData.ker_blowupBaseChangeHom` and `ker_blowupMap`
(`TauCeti/AlgebraicGeometry/Blowup/StrictTransform/Basic.lean:83`, `:122`, the blow-up closures);
Mathlib `IsProper`, `IsIntegral`, `Scheme.Birational`, `IdealSheafData`, scheme-theoretic closure;
StableReduction Layer 4 (blow-ups and their strict transforms).

**Checks.**
- The blow-up of `𝔸²_k` at the origin (StableReduction Layer 4) is
  a modification with centre the origin.
- The identity is a modification, and `𝔸¹ → V(y²−x³)` is a finite modification.
- Reducedness of the source is needed in `IsModification.isIso_of_isFinite`:
  `Spec k[x, y]/(x², xy) → Spec k[y]` is finite (generated by `1, x`), an isomorphism over `D(y)` (where `x = 0`) whose preimage
  is dense, hence a modification of the normal integral line, and not an isomorphism (`x ≠ 0`).
  Frobenius of `𝔸¹_{𝔽_p}` is proper but not birational; `𝔾_m → 𝔸¹` is
  birational but not proper. Modifications satisfy the alteration conditions.
- For the blow-up of `𝔸²` at the origin and `X` a line through the origin,
  the strict transform is the line's proper transform meeting the exceptional divisor in one
  point.
- For the blow-up along `C` and `X` disjoint from `C`, the strict
  transform is `X ×_S S' = X`.
- The identity of `𝔸¹` with `X = Spec k → 𝔸¹` the origin: the
  strict transform is `X` for the witness `U = 𝔸¹` and `∅` for `U = 𝔾_m`.
- `X = Spec k[ε]/(ε²) → Spec k`, `φ = 𝟙`,
  `U = Spec k`: both `X` and `X_red` are flat over `S'` with the same support over `U`, and only `X`
  agrees scheme-theoretically; the strict transform is `X`.
- For `M = k[t]/(t)` on `𝔸¹` and the identity modification with
  witness `𝔾_m`, the strict transform of `M` is `0` (it is `t`-power torsion).
- On `Spec k[x,y]` with `J = (x,y)`
  and `N = k[x,y]/(x²,y³)`, restriction to `D(x) ∪ D(y)` is zero and `J⁴ N = 0`.
- `J = (1)` gives the full open,
  zero supported kernel and unchanged module; `J = (0)` gives the empty open and the entire kernel.
- Let `A = k[x_0,x_1,…]`, `I = (x_0,x_1,…)`,
  `B = A/(x_j^{j+2} : j ≥ 0)`, `S = Spec A`, `φ = 𝟙_S`, `f = 𝟙_S` and `U = S ∖ V(I)`.
  The integral base and modification witness conditions hold, but `U → S` is not quasi-compact.
  The geometric supported subsheaf of `B~` is all of `B~`, so the support-defined sheaf quotient
  is zero. Its `I`-power torsion is zero: for any nonzero class `b` and any `n`, a fresh variable
  with `j+2 > n` gives `x_j^n b ≠ 0`. Thus the power-torsion quotient is `B~`, and this witness
  lies outside the constructors' quasi-compact regime.

Citations of *Formal.IsModification* and *IsModification.toBirational* to §4.11 resolve to
`TauCeti.AlgebraicGeometry.IsModification` and `IsModification.birational`. The affine comparison
*strictTransform_supportComparison_affine*
(for a finitely generated ideal, elementwise vanishing on its principal opens is equivalent to
annihilation by one power of the ideal; it follows from Mathlib's
`Ideal.exists_pow_le_of_le_radical_of_fg` applied to the annihilator of the element), the sheaf
constructors and their remaining API are specified in this README only.

### 4.12 Generic flatness, flattening, domination and Chow's lemma

Prove `generic_flatness`: for `f : X → S` of finite type with `S` integral, there is a dense open
`U ⊆ S` over which `f` is flat, and for `F` finite type quasi-coherent, over which `F` is flat
(Stacks, Proposition 29.28.1 (052A), Lemmas 051R, 051S). Prove `flattening_by_blowup`
(Raynaud–Gruson): for `f : X → S` proper with `S` Noetherian integral and `U ⊆ S` dense open over
which `f` is flat, there is a `U`-admissible blow-up `S' → S` (StableReduction Layer 4) such that the
strict transform of `X` (§4.11, with witness `U`) is flat over `S'`; and the module version for
finite-type quasi-coherent `F` flat over `U` (Stacks, Theorem 38.30.7 (0815), Lemma 38.31.1 (081R), Definition
31.35.1 (080K), Lemma 31.35.2 (080L)). Prove `modification_domination`: every modification of a
Noetherian integral scheme is dominated by a `U`-admissible blow-up, and two modifications are
dominated by a common one (Stacks, Lemmas 38.31.3 (081S), 38.31.4 (081T), 38.11.5 (081M), 31.33.14
(080B)). Prove `chow_lemma`: for `X → S` separated of finite type with `S` Noetherian, there is a
projective modification `X' → X` such that `X' → S` is quasi-projective (an immersion into `ℙ^n_S`),
and for `X` proper over `S`, `X'` projective over `S` (Stacks, Lemma 30.18.1 (0200), Remark 30.18.2
(0201), Lemma 32.12.1 (0202)). *Needs:* `generic_flatness`, `flattening_by_blowup` and
`modification_domination`: §0.9, §4.11; StableReduction Layers 2, 4. `chow_lemma`: §0.9 and §4.11
only; it does not depend on StableReduction, so that JacobianChallenge Layer C's proper coherence
(which consumes `chow_lemma`) and StableReduction Layer 2 (which consumes Layer C) form no cycle.

`flattening_by_blowup` and its module version are the Noetherian integral, proper case of §4.12a.

**Checks.**
- The blow-up of `𝔸²` at the origin is flat over `𝔸² ∖ {0}`.
- For `X = Bl_0 𝔸² → 𝔸²`, the flattening blow-up is the blow-up at
  the origin and the strict transform is an isomorphism.
- Hironaka's proper non-projective threefold admits a projective
  modification that is projective over `k`.

*Lean:* `Formal.generic_flatness` (for the morphism, with `f` quasi-compact and locally of finite
type).

### 4.12a Flattening by admissible blow-ups over a quasi-compact quasi-separated base

Let `S` be quasi-compact and quasi-separated and `U ⊆ S` a quasi-compact open. A `U`-admissible
blow-up is the blow-up `b : S' → S` (StableReduction Layer 4) of a quasi-coherent ideal `J ⊆ O_S` of
finite type with `V(J) ∩ U = ∅`. Define the strict transforms along `b`, with `E` its exceptional
divisor: for `X → S` and a quasi-coherent `F` on `X`, the strict transform
*blowupStrictTransformModule* `J F` of `F` is the quotient of its pullback to `X ×_S S'` by the
sections supported on the preimage of `E`, equivalently annihilated locally by a power of the
pulled-back ideal of `E`, and the strict transform of `X` is the closed subscheme whose structure
sheaf is the strict transform of `O_X`, the scheme-theoretic closure of `X ×_S (S' ∖ E)` in
`X ×_S S'` (Stacks, Definition 31.34.1 (080D), Lemma 31.34.2 (080E)). When `S ∖ V(J)` is dense in
`S`, these are §4.11's `strictTransformModule` and `strictTransform` with witness `S ∖ V(J)`
(`strictTransform_eq_blowup`).

Prove *flattening_by_admissibleBlowup*: (i) if `f : X → S` is of finite type and quasi-separated and
`X_U → U` is flat and locally of finite presentation, there is a `U`-admissible blow-up `S' → S` such
that the strict transform of `X` is flat and of finite presentation over `S'` (Stacks, Lemma 38.31.1
(081R)). Prove *flattening_by_admissibleBlowup_module*: (ii) if `X` is quasi-compact and locally of
finite presentation over `S` and `F` is a quasi-coherent `O_X`-module of finite type with `F_U` of
finite presentation and flat over `U`, there is a `U`-admissible blow-up `S' → S` such that the strict
transform of `F` is of finite presentation and flat over `S'` (Stacks, Theorem 38.30.7 (0815)). No
Noetherian or integral hypothesis is made on `S`, `U` need not be dense, and in (i) `f` need be
neither proper nor of finite presentation: local finite presentation is asked only of `X_U → U`.

This generalises §4.12's `flattening_by_blowup`, the case of `S` Noetherian integral, `U` dense and
`f` proper. There (i) applies with the same `U`, since a proper `f` over a Noetherian base is of
finite type, quasi-separated and locally of finite presentation, and the strict transform it makes
flat is §4.11's with witness `U`: `S'` is integral, being the blow-up of the integral `S` along a
nonzero ideal, and a nonzero local function on `S'` is a nonzerodivisor on a flat module, so the flat
strict transform has no nonzero local section vanishing over the preimage of `U` and is the
scheme-theoretic closure of that preimage. In the same way (ii) gives §4.12's module version.

One proof route is as follows. (ii) is the module flattening theorem in the precise form of Stacks
0815. (i) reduces to (ii) as in the proof of Stacks 081R. Cover `X` by finitely many affine opens `W`.
Each `W` has an `S`-immersion into `𝔸^n_S` (Stacks, Lemma 29.40.2 (04II)), closed in a quasi-compact
open `V ⊆ 𝔸^n_S`, and `V` is of
finite presentation over `S`; apply (ii) to the pushforward of `O_W` to `V`, which is of finite type
and, over `U`, flat and of finite presentation, because `W_U → U` is flat and locally of finite
presentation. The blow-up along the product of the finitely many centre ideals so obtained is
`U`-admissible, dominates each of them and flattens every `W`, since along a further blow-up the strict
transform of a piece that is already flat is its base change; the strict transform of `X` is then flat
and locally of finite presentation over `S'`, and of finite presentation because `f` is quasi-compact
and quasi-separated. These steps use three properties of *blowupStrictTransformModule*: the blow-up in
`J_1 J_2` is the blow-up in `J_1` followed by the blow-up in the pullback of `J_2` (Stacks, Lemma
31.33.12 (080A)), and the strict transform along it is the strict transform of the strict transform
(Lemma 31.34.6 (080I)); the strict transform of an `F` flat over `S` at the points over the centre is
its pullback (Lemma 31.34.3 (080F)); and for an affine morphism `g` of `S`-schemes the strict
transform of `g_* F` is the pushforward of the strict transform of `F` (Lemma 31.34.4 (080G)).
No finite presentation of `f` itself is needed in (i), only over `U`. Generic
flatness (§4.12; Stacks, Proposition 29.28.1 (052A)) gives a dense open over which `f` is flat when
`S` is integral; over a Noetherian `S` such an open is a `U` as above.

(Stacks, Theorem 38.30.7 (0815) and Lemma 38.31.1 (081R).)

*Needs:* §0.9, §4.11; StableReduction Layer 4 (blow-ups of finite-type ideals and strict transforms
along them).

**Checks.**
- For `S = Spec k[x, y]/(xy)`, `U` the complement of the origin and `X = 𝔸¹ ⊔ 𝔸¹ → S` the two
  axes, `X_U → U` is an isomorphism. The blow-up of the origin separates the axes, so `S' ≅ X` over
  `S`, and the strict transform of `X` is the graph of `X ≅ S'`, flat over `S'`. `S` is reduced and
  not integral, so §4.12 does not apply.
- For `S = 𝔸²_k`, `U = 𝔸² ∖ {0}` and `X = Bl_0 𝔸² ∖ {p}` with `p` a closed point of the
  exceptional curve, `f` is of finite type and not proper. The blow-up of the origin flattens it: the
  strict transform is the graph of the open immersion `X → Bl_0 𝔸²`.
- For `X = Bl_0 𝔸² → S = 𝔸²` and `U = 𝔸² ∖ {0}`, the blow-up of the origin flattens with strict
  transform an isomorphism, while `X ×_S S'` has the component `E × E ≅ ℙ¹ × ℙ¹` over the exceptional
  curve `E` and is not flat over `S'`: the strict transform is not the total transform.
- For `U = S` the only `U`-admissible blow-up is the identity, and (i) says that a quasi-separated
  morphism of finite type that is flat and locally of finite presentation is of finite presentation.
- For `S = X = 𝔸¹_k`, `U = 𝔾_m` and `F = k[t]/(t)`, `F_U = 0` and the identity is the `U`-admissible
  blow-up of the invertible ideal `(t)`. The strict transform of `F`, its quotient by `t`-power
  torsion, is `0`, which is flat, while `F` is not flat over `𝔸¹`.

*Lean:* nothing of this subsection; both theorems are specified in this README only.

### 4.13 Regular schemes, resolution of curves, Serre's criterion, Bertini

Regular schemes, resolution of curves and Serre's criterion are Tau Ceti's.
`TauCeti.AlgebraicGeometry.IsRegular X` (`TauCeti/AlgebraicGeometry/Scheme/Regular/Scheme.lean:68`; `X`
locally Noetherian with regular local rings, Stacks, Lemma 28.9.2 (02IT), de Jong 1996, 2.4, 2.10,
pp. 55–56) comes with the affine case `isRegular_Spec_iff` (`:166`: `Spec R` is regular iff `R` is
Mathlib's `IsRegularRing`; the instance `isRegular_Spec`, `:118`), open immersions
(`IsRegular.of_isOpenImmersion`, `:82`) and smooth maps (`IsRegular.of_smooth`, `:90`, smooth over a
regular base, which includes étale maps), locality on open covers and on affine opens
(`isRegular_iff_openCover`, `:100`; `isRegular_iff_forall_affineOpens`, `:147`: `X` is regular iff
the ring of sections of every affine open is a regular ring),
`TauCeti.AlgebraicGeometry.IsRegular.isNormal` (`:175`, the instance giving `IsNormalScheme` of §0.30; Algebra, Lemmas 10.106.2
(00NP) and 10.157.5 (0567)), normal locally Noetherian schemes of dimension `≤ 1`
(`IsRegular.of_isNormalScheme_of_topologicalKrullDim_le_one`, `:185`; Algebra, Lemma 10.119.7
(00PD)) and
`AlgebraicGeometry.Scheme.IsCohenMacaulay.of_isRegular` (`TauCeti/AlgebraicGeometry/Scheme/CohenMacaulay.lean:211`,
§0.18); the stalk statements for smooth schemes and for blow-ups of nodes are
`isRegularRing_iff_isRegularLocalRing_stalk_Spec`, `isRegularLocalRing_stalk_of_smooth` and
`NodeAlgebra.isRegularLocalRing_stalk_blowup_iff`. Resolution of curves is Tau Ceti's regularity of
the normalisation `TauCeti.AlgebraicGeometry.isRegular_normalization_fromSpecStalk_genericPoint`
(`TauCeti/AlgebraicGeometry/Normalization/Regular.lean:112`) with `isModification_fromNormalization_fromSpecStalk_genericPoint` (`Normalization/Modification.lean:59`):
for `Y` integral, locally Noetherian, of dimension `≤ 1`, with the normalisation `Y^ν → Y` of `Y` in
its function field (Mathlib's `Scheme.Hom.normalization` of `Y.fromSpecStalk (genericPoint Y)`)
finite, `Y^ν` is regular and `Y^ν → Y` is a modification (Stacks, Lemmas 33.41.1 (0C45), 54.15.1
(0BI4)); finiteness carries the Japanese/Nagata input and holds when `Y` is Nagata (§0.20,
`isFinite_fromNormalization_of_isJapanese`; Stacks, Lemma 29.55.11 (035S)). Serre's criterion is
`TauCeti.forall_isDomain_and_isIntegrallyClosed_iff_satisfiesSerreR_one_and_satisfiesSerreS_two`
(`TauCeti/RingTheory/SerreCondition/Normal.lean:214`; a Noetherian ring is normal, that is every
localisation at a prime is an integrally closed domain, iff it satisfies `(R_1)`
and `(S_2)`, Lemma 10.157.4 (031S)), with its halves `satisfiesSerreR_one_of_forall_isIntegrallyClosed`
(`:170`) and `satisfiesSerreS_two_of_forall_isIntegrallyClosed` (`:193`), and the step
`isIntegrallyClosed_of_satisfiesSerreR_one_of_satisfiesSerreS_two` (`:128`: a Noetherian ring
satisfying `(R_1)` and `(S_2)` is integrally closed in its total ring of fractions) through which the
converse passes.

`Suggested.lean` states its normal-crossings and alteration statements on this class. Define *Scheme.regularLocus X*, the set of points of `X`
whose local ring is regular, and prove *regularLocus_eq_smoothLocus*: for `X` locally of finite type
over a perfect field it is Mathlib's `smoothLocus`.
Prove `bertini_smoothness`: for `X ⊆ ℙ^n_k`
smooth over an infinite field `k`, a general hyperplane section `X ∩ H` is smooth, and the same for
a general member of a generating linear system whose associated morphism to
projective space is an immersion (in particular a very ample system) (Stacks, Section 33.47 (0FD4), Lemmas 33.47.1
(0FD5), 33.47.3 (0FD6)). *Needs:* Tau Ceti
`TauCeti/AlgebraicGeometry/Scheme/Regular/`, `TauCeti/AlgebraicGeometry/Normalization/`,
`TauCeti/RingTheory/SerreCondition/Normal.lean`, `NodeAlgebra`; Mathlib `IsRegularLocalRing`,
`IsRegularRing`, `Scheme.Hom.normalization`, `smoothLocus`.

**Checks.**
- Over an algebraically closed field of
  characteristic `p`, `⟨X₀^p,X₁^p⟩` generates `O(p)` on `ℙ¹`, but every member
  is a nonreduced divisor of length `p`. The associated Frobenius morphism is
  not an immersion, so it is excluded from `bertini_smoothness`.
- Affine space over a field, `Spec ℤ`, and the empty scheme are regular.
- The node `k[x,y]/(xy)` at the origin and the dual numbers over a field are not
  regular: their local dimensions are `1` and `0`, and their embedding dimensions
  are `2` and `1`, respectively.
- The cusp `Y = Spec k[t², t³]` is integral, Noetherian, of dimension one
  and not regular; its normalisation in its function field is `Spec k[t] → Y`, which is finite,
  regular and a modification.
- `k[x, y, z]/(xy − z²)` is normal: `(R_1)` and `(S_2)` hold; `k[x, y]/(x², xy)`
  fails `(S_1)`.
- A general hyperplane section of a smooth quadric surface is a smooth
  conic.

*Lean:* no declaration of this subsection; §§4.17–4.19 use `TauCeti.AlgebraicGeometry.IsRegular`
directly. Citations of *Formal.resolution_of_curves*,
*serre_normality_criterion*, *serre_normality_R₁*, *serre_normality_S₂*, *isRegular_spec_iff*,
*IsRegular.of_etale* and *IsRegular.isCohenMacaulay* to §4.13 resolve to the regularity of the
normalisation (`Normalization/Regular.lean:112`) with
`isModification_fromNormalization_fromSpecStalk_genericPoint`,
`forall_isDomain_and_isIntegrallyClosed_iff_satisfiesSerreR_one_and_satisfiesSerreS_two`, its two
halves, the affine and smooth cases (`Scheme/Regular/Scheme.lean:166`, `:90`) and
`Scheme.IsCohenMacaulay.of_isRegular`.

### 4.14 Hilbert and Quot schemes

Let `S` be Noetherian throughout this subsection, including the Hom/Isom assertions and Checks.
Prove `hilbert_quot_schemes`: for `X → S` projective with a relatively very ample `L`
(StableReduction Layer 2) and `E` coherent on `X`, the Quot functor `Quot^{Φ, L}_{E/X/S}` of
quotients with Hilbert polynomial `Φ` is representable by a projective `S`-scheme, hence
`Hilb^{Φ, L}_{X/S}`, and `Hom_S(X, Y)` and `Isom_S(X, Y)` for projective `X`, `Y` flat over `S` are
open subschemes of a Hilbert scheme of `X ×_S Y`, with the universal families and base-change
compatibility (Nitsure 2005, §2 Theorem 2.3 (p. 11), §3 Theorems 3.3–3.7 (pp. 15–17), §4 Theorem 4.3
(p. 19), §5 Theorems 5.1–5.3 (p. 24); for Hom and Isom, §6, Theorems 6.5–6.6
(pp. 30–31), applied to the two graph projections). The construction embeds Quot into a relative Grassmannian,
which is stated here: for `S` Noetherian, `E` locally free of rank `r` on `S` and `1 ≤ d ≤ r`, the
functor `Gr(E, d)` sending an `S`-scheme `T` to the locally free rank-`d` quotients of `E_T` up to
isomorphism is represented by a proper `S`-scheme on which `det` of the universal quotient is
relatively very ample, giving the Plücker closed embedding `Gr(E, d) ↪ ℙ(∧^d E)`; it is the
Quot scheme of `E` on `S` with constant Hilbert polynomial `d` (Nitsure 2005, §1, the exercises
on the Grassmannian of a vector bundle and the construction of `Grass(r, d)` over `ℤ` closing §1;
arXiv version pp. 5–9). *Needs:* §2.6, §4.12; StableReduction Layer 2; JacobianChallenge
Layer C.

**Checks.**
- For `X = S` and `E = O^n`, `Quot` with constant polynomial `r` is the
  Grassmannian `Gr(r, n)`.
- For projective `X/k`, `Hilb^1_{X/k} = X`; for `X = Spec k`, both are one point.
- `Hilb^2_{ℙ¹/k} = ℙ²` (`Sym²`), with double points retained.
- For `X = Y = ℙ¹_k`, the degree-one Hom locus is `PGL₂`, the open subset
  `ad−bc ≠ 0` in the graph Hilbert component `ℙ³`; a matrix with determinant zero
  gives no degree-one automorphism.

### 4.15 The moduli stack of stable pointed curves

Let `g, n ≥ 0` with `2g − 2 + n > 0`. Define `StableCurves.Mbar g n : StackInGroupoids` (§1.18): the
objects over `S` are StableReduction Layer 3's stable `n`-pointed families of genus `g`
(prestable families `C → S` with `n` disjoint sections in the smooth locus, `ω_{C/S}(Σ σ_i)`
relatively ample, `R¹ f_* O_C` locally free of rank `g`), morphisms the isomorphisms of pointed
families (de Jong 1996, 2.24, p. 62). API: `Mbar.isStack` (fppf descent of stable families, from
StableReduction Layer 2's polarised descent), `Mbar.smooth` (the open substack `M_{g,n}` of smooth
families), `Mbar.pullback`, `Mbar.aut_finite` (automorphism groups of stable curves over fields are
finite), `Mbar.forget` (for `2g − 2 + n > 0`, the morphism `M̄_{g,n+1} → M̄_{g,n}` forgetting the
last marking and stabilising, compatible with StableReduction Layer 9; its identification
with the universal curve supplies the added-marking induction, Knudsen II, Corollary 2.6
and Theorem 2.7, p. 179). Prove `isom_stable_curves`: for stable
pointed families `C, C'` over `S`, `Isom_S(C, C')` is a finite unramified `S`-scheme (Deligne–Mumford
1969, §1, Theorem (1.11), pp. 84–85).

**Stable reduction and stack properness.** For every `2g−2+n>0`, first prove
`Mbar.algebraicFiniteTypeDM`: the polarized Hilbert charts of §4.14, using a uniformly very
ample power of `ω_{C/S}(Σ σ_i)` and its fixed Hilbert polynomial, give a smooth atlas and
finite type over `Spec ℤ`. Effective descent and `isom_stable_curves` give the representable
unramified diagonal and the DM property. The same finite Isom schemes are proper, hence
give `IsSeparatedStack` for the structural map. Their DVR extension of a specified generic
isomorphism uses StableReduction Layers 8–9's uniqueness over a fixed DVR.
These constructions use families, Hilbert charts and Isom schemes, with no proper moduli
stack as an input (Deligne–Mumford 1969, §5, Proposition (5.1), Theorem (5.2),
pp. 104–105; Knudsen II, Theorem 2.7, p. 179).

Prove `Mbar.dvrLifting`: any stable pointed generic curve `C/K`, including a nodal one,
gives §1.20's `StackDVRLiftingAfterExtension` for `M̄_{g,n} → Spec ℤ`. Consume
StableReduction end goals 2–3 and 6, Layers 8–9: its chosen finite separable extension of
fraction fields and dominating DVR give a stable family `C'/R'` and the specified pointed
isomorphism `α : C'_{K'} ≅ C_{K'}`. Use the structural map to `Spec ℤ` for `β` and retain
the compatibility with the original `γ`. The supplier's unique extension of generic
isomorphisms identifies any two stable lifts over a fixed DVR while preserving `α`.
For smooth generic fibres the supplier is pointed stable reduction; for nodal generic
fibres it is the componentwise normalization and clutching theorem of Layer 9.

Prove `Mbar.properOfStableReduction`: the algebraicity, finite-type and separatedness
inputs above, together with `Mbar.dvrLifting`, imply
`IsProperStack (M̄_{g,n} → Spec ℤ)` by `IsProperStack.ofDVRLifting`, since `Spec ℤ` is
locally Noetherian. This uses all stable generic fibres; no dense-open test hypothesis is
needed (Stacks, Lemma 106.11.3 (0CQM), applied with the identity; Theorem 109.25.3 (0E9C)
for the unpointed comparison). The stable range includes `(0,3)` and `(1,1)` and all
added-marking steps whose target satisfies `2g−2+n>0`, as in `Mbar.forget`.
Prove `Mbar_algebraic_proper_DM`: assemble these inputs to obtain a proper DM stack with
`M_{g,n}` open dense. Openness and density come from smoothness of the family locus and
§4.6's node-smoothing deformations on the Hilbert charts (Deligne–Mumford 1969, §1,
pp. 76–78, Proposition (1.5), p. 81; §5, Theorem (5.2), pp. 104–105; Knudsen II,
Theorem 2.7, p. 179). Apply this properness before constructing the level covers below.
*Needs:* §1.20's stack topology and DVR criterion; §4.6, §4.14;
StableReduction Layers 2–3, 8–9 and its valuative interface.

**Checks.**
- For a stable pointed family `C/R` over a DVR and
  a chosen pointed automorphism `e` of `C_K`, use `C` itself as the lift with `α=e`.
  Uniqueness compares another lift with this specified identification; it does not identify
  the result with the lift having `α=id` by the identity map when `e≠id`.
- For `g=1,n=1`, the rational nodal curve obtained by identifying
  `0` and `∞` on `ℙ¹_K`, marked at `1`, is stable and not smooth. Its constant nodal
  model over the DVR, with that generic identification, is a test of `Mbar.dvrLifting`.
- The criterion applies to `M̄_{0,3}=Spec ℤ` and to
  `M̄_{1,1}` using pointed stable reduction, even though the unpointed genus-one and
  two-pointed genus-zero cases have no stable target. For `(g,n)=(0,4)` and `(1,2)`,
  the added-marking maps have stable targets and preserve these properness inputs.

Prove `Mbar_smooth`: `M̄_{g,n} → Spec ℤ` is smooth of relative dimension `3g − 3 + n`, the boundary is a normal crossings divisor,
and over an algebraically closed residue field the versal deformation has §4.6's labelled
node-smoothing coordinates; over general fields this description holds geometrically with
descent data (Deligne–Mumford 1969, Proposition (1.5), p. 81, Theorem (1.6), Corollaries (1.7)–(1.9), p. 83, Theorem (5.2), p.
104). Prove `level_structure_cover` by the following constructions on the existing stack.
For the level convention, use Deligne's full ordered bases
`J[m] ≅ (ℤ/mℤ)^{2g}` over the smooth locus with `m` invertible. The transported
Weil pairing is retained; a primitive `m`th root of unity is not fixed over `ℤ`.
The symplectic convention is recovered after adjoining such a root by selecting the
bases with the standard alternating pairing (`level_structure_cover_pairing`). Both
conventions give finite étale surjective covers of the smooth locus over the indicated
base (Deligne §3.3, p. 138, for full bases). For `m≥3`, the normalized symplectic compactification
is projective over the cyclotomic base `ℤ[1/m, ζ_m]`: that base is étale over `ℤ[1/m]`, so
normalization commutes with the base change, and the symplectic bases are an open and closed
part of the full-basis cover there, so the symplectic compactification is open and closed in the
base change of `N_{g,n}(m)[1/m]`, projective by `level_structure_cover_projective` and
`level_structure_cover_pointed` below (Deligne §3.7, p. 141, records projectivity, due to Mumford,
for the levels of his Corollary 3.6).

Prove `level_structure_cover_normalization`: normalize the **whole** `M̄_{g,n}/ℤ`
in that full-basis cover of `M_{g,n}[1/m]`; denote this particular normalization by
`N_{g,n}(m)` and its map by `q_m`. On a normal excellent étale atlas `S`, its algebra
is the integral closure of `O_S` in the finite extension algebras on the dense open.
Glue with Mathlib's relative normalization and its compatibility with étale base
change. Prove that `q_m` is representable, finite and surjective and restricts to the
original level cover on `M_{g,n}[1/m]`. Finiteness uses the Nagata/excellence results
of §0.20–§0.21; surjectivity uses lying over and density. The theorem records
this normalization map and the restriction isomorphism on scheme atlases (Deligne
§3.4, pp. 138–139). This construction includes the fibres at primes dividing `m`.

Prove `level_structure_cover_representable`: for `m≥3`, `N_{g,n}(m)[1/m]` is an
algebraic space. For an algebraic space over all of `Spec ℤ` choose `m` divisible by coprime
`a,b≥3`, for example `m=15`, `a=3`, `b=5`. Forgetting part of the basis extends to
maps `N_{g,n}(m)[1/a] → N_{g,n}(a)[1/a]` and similarly for `b`; the induced maps
on stabilizers are injective. The target stabilizers are trivial, so the source
stabilizers are trivial on both opens. Since `D(a) ∪ D(b)=Spec ℤ`, this proves
representability in every characteristic, including primes dividing `m` (Deligne
Proposition 3.5 and its automorphism lemma, pp. 139–141; Corollary 3.6, p. 141).

**Nef pluricanonical direct images — `stableCurveDirectImage_nef`.**
For a stable family `f:C→B` of genus `g≥2` over a smooth projective curve over an
algebraically closed field of any characteristic, prove `f_*ω_{C/B}^r` nef for `r≥2`.
Here a vector bundle is nef if the tautological line on its bundle of one-dimensional
quotients is nef (`ℙ(V^∨)` in §5's line convention), equivalently every quotient line
bundle after finite curve pullback has nonnegative degree.
Build that equivalence, stability under quotients, extensions, symmetric powers, finite
pullback and descent along finite surjective curve maps. Prove semipositivity first for
smooth total space, then resolve surface singularities and use dualizing-sheaf inclusions;
normalize the total space and split the double curves after finite curve base change to
handle arbitrary stable families, retaining the marked divisors on the normalization.
Source: Cheng–Lian–Murayama, *Projectivity of the Moduli of Curves*, §§1.3–1.4 and
§1.6, Propositions 1.36–1.42 and Theorem 1.43, pp. 29–38
([published text](https://par.nsf.gov/servlets/purl/10585475)).
*Needs:* StableReduction's dualizing sheaves, stable families and surface models;
§3.3's degree and §2.6's base change. The nefness and semipositivity inputs just specified
are part of this target, including inseparable finite base change.

**Checks.**
- A constant family gives a trivial, hence nef, direct image of rank `(2r−1)(g−1)`.
- The theorem includes characteristic two and nodal geometric fibres; smoothness of
  the total space is not a hypothesis of its final statement.
- An arbitrary vector bundle need not be nef: `O(−1)` on `ℙ¹` has a negative-degree
  quotient. Finite curve pullback preserves this negative degree.

**Ampleness for determinant quotients — `determinantQuotient_ample`.**
For a proper algebraic space `B` over an algebraically closed field `k`, a nef finite
locally free `V` of constant rank `n`, an integer `d>0`, and a surjection `Sym^d V→Q`
with `Q` finite locally free of constant rank `q`, construct the classifying map
`B→[Gr_q(Sym^d k^n)/PGL_n]` from the frame bundle. If this map has finite fibres
on geometric points, prove `det Q` ample.
Build the requisite positivity argument: on a normal projective modification of an
integral subspace, resolve the rational Grassmannian map on the projective completion
of the frame bundle by a blow-up; finite generic fibres give bigness of the determinant.
Together with nefness this gives positive top self-intersection on every integral
subspace. Prove `spaceNakaiMoishezon`: on a proper algebraic space over `k`, an
invertible `L` is ample iff its top self-intersection on every positive-dimensional
integral closed subspace is positive. Construct `spaceChowModification`:
a proper integral finite-type algebraic space over a field admits a proper birational
map from a projective integral scheme (Stacks, Lemma 088U); normalizing that scheme
preserves projectivity. Use these modifications and descent in the criterion. These
positivity and space-comparison prerequisites are targets here on the existing line bundles;
the surface criterion of §5.10 has a narrower domain.
Source: Cheng–Lian–Murayama, Proposition 1.10, Lemmas 1.29–1.32 and Proposition 1.33,
pp. 8–9, 23–29. *Needs:* §§1.17,1.19–1.22,4.11–4.12; projective bundles,
Grassmannians and finite-type images; StableReduction's blow-ups.

**Checks.**
- `spaceNakaiMoishezon` gives ampleness of `O(1)` on `ℙ^r`, with positive top
  self-intersection on every positive-dimensional integral subvariety, equal to its
  projective degree. This is one on linear subspaces. On a line and a smooth plane
  conic the degrees are respectively one and two: the conic parametrization pulls
  `O_{ℙ²}(1)` back to `O_{ℙ¹}(2)`
  ([Stacks, Lemma 33.45.9 and Definition 33.45.10](https://stacks.math.columbia.edu/tag/0BEL)).
- On `ℙ¹`, `O` has degree zero and `O(−1)` has degree −1; neither is ample.
- On a proper zero-dimensional space the numerical condition is empty and every
  invertible sheaf is ample, as the space is finite over `k`.
- `spaceChowModification` allows the identity on an integral projective scheme.
- A proper nonprojective integral variety needs a nonidentity modification;
  an isomorphism from a projective scheme would make the variety projective.
- For `Spec k`, the projective modification and its normalization can both be identity;
  normalization of a normal projective integral scheme is likewise identity.
- On a point the finite-fibre condition holds and every determinant is ample.
- Under finite surjective curve base change, nefness and the finite-fibre condition
  persist and the determinant remains ample; its degree is multiplied by the map's degree.
- For `V=O_B^n` and a constant quotient on a positive-dimensional proper `B`,
  the determinant is trivial and the classifying map has a positive-dimensional fibre;
  omitting the finite-fibre hypothesis would give a false conclusion.

**Ample line on the integral level space — `level_structure_cover_ample`.**
For `g≥2,n=0` and the composite levels above, construct on `N=N_{g,0}(m)` the line
`λ_r=det(f_*ω_{C/N}^r)`, `r≥2`, for its universal stable curve. Prove that some
`λ_{3d}` is ample over `Spec ℤ`. On each geometric fibre, choose `d` sufficiently
large that `Sym^d(f_*ω^3)→f_*ω^{3d}` is surjective and its kernel determines the
tricanonically embedded fibre. Construct this classifying map and prove finite fibres:
its projective-equivalence classes determine the curve, and the level map is finite.
The previous two targets then give ampleness on every geometric fibre for all large `d`.
Supply the integral uniformity step, using base change for these locally free direct
images, openness of relative ampleness for a proper finitely presented morphism, and
quasi-compactness of `Spec ℤ`, to obtain a single ample determinant line on `N`.
This applies the family argument of Cheng–Lian–Murayama, Lemma 1.44 and the integral
argument of Theorem 1.45, pp. 38–41, directly to the proper algebraic space `N`.
It does not require a GIT presentation or an ample line on `N` as an input.
*Needs:* `stableCurveDirectImage_nef`, `determinantQuotient_ample`; §§2.6,4.14;
`level_structure_cover_normalization`, `level_structure_cover_representable` and
properness of `Mbar`. The uniform tricanonical equations and integral ampleness argument
are part of this target.

**Checks.**
- For `m=15`, the ample line restricts to an ample line in characteristic three,
  including points outside the prime-to-level smooth locus.
- Its characteristic-five restriction is also ample, and both are restrictions of
  the same integral determinant line; choosing unrelated fibrewise lines is insufficient.
- For a constant stable curve over a positive-dimensional proper base the determinant
  is trivial and cannot be ample: the finite-fibre step fails for that family.

Prove `level_structure_cover_projective`: for these composite levels the normalized
level space itself is projective over `ℤ`, and is therefore a scheme. For `g≥2,n=0`
use `level_structure_cover_ample` and properness, which follows from the finite map
to the proper stack. An ample invertible sheaf on this proper algebraic space gives
a projective scheme. Deligne §3.7, p. 141, supplies the statement reference. The exported finite
projective cover is `q_m : N_{g,n}(m) → M̄_{g,n}`, with this projectivity theorem for
its source. For an arbitrary single `m≥3`, also prove that
`N_{g,n}(m)[1/m]` is a projective scheme over `ℤ[1/m]`, as follows. Put `m' = 15m`, a level
divisible by `m` and by the coprime integers `3` and `5`, and let
`Γ = ker(GL_{2g}(ℤ/m'ℤ) → GL_{2g}(ℤ/mℤ))`. Changing the basis by `Γ` acts on the level-`m'` cover
of `M_{g,n}[1/m']`, and by functoriality of relative normalization on `N_{g,n}(m')` over
`M̄_{g,n}`. Prove
`level_structure_cover_quotient`: the forgetful map `N_{g,n}(m')[1/m] → N_{g,n}(m)[1/m]`, given
by the universal property of relative normalization (Stacks, Lemma 29.54.4 (035I)), is
`Γ`-invariant and induces an isomorphism over `M̄_{g,n}[1/m]` from the quotient
`N_{g,n}(m')[1/m]/Γ` of §1.17's `finiteGroupQuotient_projective`. Over `M_{g,n}[1/m']` the
forgetful map of level covers is a `Γ`-torsor, since `Γ` acts simply transitively on the full
bases of `J[m']` lifting a given basis of `J[m]`, so the induced map from the quotient, finite
because the forgetful map is, is an isomorphism over that open. The quotient is reduced with that
open dense in it, and `N_{g,n}(m)[1/m]` is normal, so the map is an isomorphism. Then apply
`finiteGroupQuotient_projective` over the Noetherian base `Spec ℤ[1/m]` to the projective
`N_{g,n}(m')[1/m]`: for an ample `L` there, a power of `⊗_{γ ∈ Γ} γ^* L` descends to an ample
invertible sheaf on `N_{g,n}(m)[1/m]` compatibly with the linearization, and
`N_{g,n}(m)[1/m]` is projective over `ℤ[1/m]`. The action of `Γ` is not free in general and `|Γ|`
need not be invertible on `ℤ[1/m]`; neither is assumed. This retains the single-level
projectivity statement as well as the integral composite-level cover.

Prove `level_structure_cover_pointed` to extend these conclusions to every
`2g−2+n>0`. Start at `(g,0)` for `g≥2`, at `(1,1)`, and at `(0,3)`. The genus-one
case uses pointed stable genus-one curves, as in the last paragraph of Deligne §2, p. 136; full level
kills the automorphisms on the prime-to-level opens by the same torsion argument.
Its normalized cover is finite over the compactified `j`-line and hence projective;
prove this finite-map comparison using §1.23's coarse space of a finite quotient
(`finite_quotient_coarse`).
At `(0,3)` the Jacobian is trivial and the normalization is `Spec ℤ`.
For each extra marking, apply `Mbar.forget` with target bound `2g−2+n>0`, including
`(g,n)=(0,3)` and `(1,1)`. Its projective universal stable curve
`M̄_{g,n+1} → M̄_{g,n}` comes from stabilization and the relatively ample log-dualizing
bundle (StableReduction Layers 2, 3, 9). Pull back the normalized finite cover and
prove that its normal total space is the normalization for the added marking: the
finite maps agree on the dense smooth distinct-marking locus, and normalization
identifies them. Prove normality using the nodal charts and the dense smooth generic
fibre. Projectivity then follows from that of the universal curve and the previous
level space. This also gives the genus-zero induction without adding level data
(Knudsen 1983, II, Corollary 2.6 and Theorem 2.7, p. 179). These are
comparisons on `Mbar` and its existing families, not another moduli carrier.

Prove `stable_extension_after_alteration`: for `Y` integral Noetherian, `U ⊆ Y` dense
open and a stable pointed family over `U`, there is an alteration `ψ : Y' → Y`
(§4.16) and a stable pointed family over `Y'` restricting to its pullback over
`ψ⁻¹(U)`. Use the **finite surjective normalized map** `q_15` above. Pull it back
along the classifying map on `U`; its finite surjective source includes the specified
isomorphism of pointed families. Its map to `U ×_ℤ N_{g,n}(15)` is finite. Take the
closure of its image in `Y ×_ℤ N_{g,n}(15)`, and prove
`stable_extension_finite_isom_closure`: extend that finite cover over the closure,
retaining its restriction over `U`. This is the finite Isom-cover extension in the
proof of Deligne Lemme 1.6, p. 134; it does not assume that a generic isomorphism
extends on an arbitrary nonnormal base. A reduced integral component dominating `Y`
is proper over `Y` by projectivity of `N_{g,n}(15)` and generically finite because
the original cover was finite over `U`. Pulling back the universal family gives the
required family and the retained Isom-cover gives its identification over all of
`ψ⁻¹(U)` (de Jong 1996, §4.17, pp. 71–72; §5.13, pp. 80–81;
Deligne 1985, Lemme 1.6, pp. 133–134).
The proper closure map is the alteration; no finiteness claim is made for it.
*Needs:* §0.20–§0.21, §1.17, §1.18–§1.20, §4.6, §4.16;
`level_structure_cover_ample` for projectivity; StableReduction Layers 2–3, 9; §1.23
(`finite_quotient_coarse`); Mathlib `IsStack`, `Functor.IsFibered`,
`Scheme.Hom.normalization`, `Scheme.Hom.normalizationPullback`.

**Checks.**
- `M̄_{0,4} → M̄_{0,3}` is in range since
  `2·0−2+3=1>0`.
- `M̄_{1,2} → M̄_{1,1}` is in range since
  `2·1−2+1=1>0`.
- `M̄_{0,3} → M̄_{0,2}` has target expression
  `2·0−2+2=0`; it is excluded from the stable-target assertion despite its stable source.
- With `m=15`, the
  integral normalization has points in characteristic three; `5` is invertible
  there, so the level-five map proves trivial stabilizers. On an excellent normal
  integral atlas, normalize its finite étale surjective level cover on the dense
  open. The normalized map is finite and its fibre at a characteristic-three point
  is nonempty. The Check records that assertion together with invertibility
  of `5` in its residue field.
- The same normalization
  covers characteristic five; use the level-three map, since `3` is invertible there.
  The Check tests its nonempty fibre and finite map at that characteristic.
- For `(g,n)=(0,3)` the basis
  data is unique and the normalized map is the identity on `Spec ℤ`, covering
  characteristics three and five. On its arithmetic chart this is the normalization
  of `Spec ℤ` in `Spec ℤ[1/15]`; the latter open alone has neither of those fibres.
- `D(3) ∪ D(5)=Spec ℤ`; the equality is false
  for the pair `3,9`, whose union misses characteristic three.
- `ℙ¹_k → Spec k` is projective and
  proper but not finite. Proper projective domination alone does not certify the
  finite map required by `level_structure_cover`; that map is `q_15`.
- For `m = 4`, `m' = 60` and `g ≥ 1`, the Chinese remainder
  theorem gives `Γ ≅ GL_{2g}(𝔽_3) × GL_{2g}(𝔽_5)`, of order divisible by `3` and `5`, neither of
  which is invertible on `ℤ[1/4]`; a descent theorem for groups of invertible order does not apply.
- In the same case the action is not free over
  characteristic `3`. Over `M_{g,n}[1/4]` the space `N_{g,n}(4)` is the étale level-`4` cover, so at
  a generic point of its characteristic-`3` fibre its local ring is a discrete valuation ring with
  uniformizer `3`. The transported Weil pairing on the level-`3` part of a basis gives a primitive
  cube root of unity `ζ` among the functions on `N_{g,n}(60)`, and `3 = −ζ²(1 − ζ)²` has even
  valuation at every point above; the extension is ramified there, and those points have
  nontrivial inertia in `Γ`.
- For `(g, n) = (0, 3)`, `Γ` is trivial, both
  normalizations are `Spec ℤ[1/m]`, and the identification is the identity.
- Every stable `3`-pointed genus-`0` curve over `S` is `ℙ¹_S` with `0, 1, ∞`;
  `M̄_{0,3} = Spec ℤ`.
- For an elliptic curve `(E, O)` over an algebraically closed field of
  characteristic not `2, 3`, `Aut` has order `2`, `4` or `6`.
- `(g, n) = (0, 2)` is excluded: `(ℙ¹, 0, ∞)` has infinite automorphism group
  `𝔾_m`.
- A nodal curve with a rational component meeting the rest in one point
  and carrying no marking is prestable and not stable.
- `M_{g,n} ⊆ M̄_{g,n}` is open and dense.

### 4.16 Alterations

Define `IsAlteration f` for `f : S' → S`: `f` is proper, dominant, and finite over some nonempty
open `U ⊆ S` (Stacks, Definition 29.52.12 (0AB0)); the theorems below assume `S` Noetherian
**integral** and `S'` integral, and the composition and domination statements are stated in that
integral setting. The map `K(S) → K(S')` of an alteration is Tau Ceti's
`AlgebraicGeometry.Scheme.Hom.functionFieldMap f`
(`TauCeti/AlgebraicGeometry/Morphisms/Dominant.lean:151`, for a dominant morphism of irreducible
schemes), cited and not restated. API: `genericDegree` (`[K(S') : K(S)]`),
`IsGenericallyEtale` (the function-field extension is separable), *IsAlteration.comp* (for `S'' → S'
→ S` alterations of **integral** schemes, the composite is an alteration; the finite-open witnesses must meet the generic point),
`genericDegree_comp` (multiplicative),
*isModification_iff* (an alteration is a modification iff its generic degree is `1`),
*IsAlteration.exists_of_surjective* (a proper surjection onto an integral Noetherian scheme
contains an alteration from an integral closed subscheme of the source; Stacks, Lemma 72.8.5
(0DMN)), *IsAlteration.exists_dominating* (de Jong 5.4: for finitely many alterations `g_i : T_i →
S` of an **integral** Noetherian `S` with `T_i` integral, there is an integral `T'` with an
alteration `h : T' → S` and morphisms `a_i : T' → T_i` in `Over S`, that is `a_i ≫ g_i = h`; for
`S = Spec k ⊔ Spec k` and `g_1, g_2` the two points, no integral `T'` dominates both),
*IsAlteration.baseChange_component* (the base change along a dominant map of integral schemes
contains a dominating component that is an alteration). *Needs:* §0.9, §0.21, §4.11, §4.12;
Mathlib `IsProper`, `IsDominant`, `IsFinite`, `Scheme.functionField`, `Module.finrank`,
`Algebra.IsSeparable`, `IsIntegral`; Tau Ceti `Scheme.Hom.functionFieldMap`.

**Checks.**
- Frobenius of `𝔸¹_{𝔽_p}` is an alteration of generic degree `p` and not
  a modification.
- `Spec ℤ[i] → Spec ℤ` is a finite alteration of degree `2`,
  generically étale.
- The identity is an alteration, and every modification is an alteration.
  The map `ℙ¹_k → Spec k` is not generically finite, hence is not an alteration.
- For `S = Spec k ⊔ Spec k` and `S' = Spec k` mapping to the first
  point, `S' → S` is proper and finite but not dominant, so the predicate rejects it.
- For `S = Spec k ⊔ Spec k` and the two inclusions, no
  integral scheme dominates both.

*Lean:* `Formal.IsAlteration`, `Formal.IsAlteration.IsGenericallyEtale` (separability of
`K(S')` over `K(S)` along Tau Ceti's `Scheme.Hom.functionFieldMap f`). The rest of the API is
specified in this README only.

### 4.17 Strict normal crossings divisors

Define `SNCData X`: a finite family of ideal sheaves `D_i` (the components, reduced), with
`stratum J := ⨆_{j ∈ J} D_j` (the partial intersection `D_J`) and `divisor := ∏ D_i`; `IsTransverse`:
every nonempty `D_J` is regular (§4.13) of codimension `|J|` in `X` at every point. Define
`IsStrictNormalCrossings D` for `D : X.IdealSheafData` on a Noetherian `X`: `D` is the divisor of some
transverse `SNCData` and `X` is regular at every point of `D` (de Jong 1996, 2.3–2.4, p. 55; 3.1, p.
62); `IsNormalCrossings D`: strict normal crossings after a surjective étale base change. API:
*IsStrictNormalCrossings.isNormalCrossings*, `.pullback_smooth`, `.component` (each component is a
regular effective Cartier divisor), `.local_equation` (at a point of `D` the ideal is generated by a
product of part of a regular system of parameters), `.of_subset` (a sub-family of components is
SNC), `.isEffectiveCartier` (Tau Ceti's `CartierDivisor`). Prove `nc_to_snc`: for a normal crossings
divisor `D` on a regular scheme there is a finite sequence of blow-ups in strata `φ : X' → X` whose
reduced inverse image `φ⁻¹(D)_red`, the radical of `D·O_{X'}`, is strict normal crossings; the total
transform `D·O_{X'}` carries exceptional divisors with multiplicity and is never SNC when a
component repeats (de Jong 1996, 2.4, p. 55; 7.2, p. 87; 4.28, p. 76). *Needs:* §4.13; Mathlib `IdealSheafData`,
`Etale`, `ringKrullDim`; Tau Ceti `CartierDivisor`; StableReduction Layer 2, 4.

**Checks.**
- `V(xy) ⊆ 𝔸²_k` is SNC with two components.
- blowing up the node of `V(y² − x²(x + 1)) ⊆ 𝔸²_k` (`char k ≠ 2`) with
  exceptional divisor `E` and strict transform `C̃`, the total transform `C̃ + 2E` is not SNC, while
  the reduced inverse image `C̃ + E` is SNC: `C̃` meets `E` transversally in two points.
- The empty divisor is SNC.
- For `char k ≠ 2`, `V(y² − x²(x + 1)) ⊆ 𝔸²_k` is normal crossings (étale
  locally `xy = 0` at the node) and not strict normal crossings (one irreducible component through
  the node, not regular there).
- `V(xy(x − y)) ⊆ 𝔸²` is not normal crossings (three components through a
  point of a surface).

*Lean:* `Formal.SNCData`, `Formal.SNCData.stratum`, `Formal.SNCData.divisor`,
`Formal.SNCData.IsTransverse`, `Formal.IsStrictNormalCrossings`. `IsNormalCrossings`, the API and
`nc_to_snc` are specified in this README only.

### 4.18 Split prestable curves, nodal families, fibrations and the curve-family alteration

In de Jong's terminology a semistable curve over `S` is StableReduction Layer 3's prestable family
`f : X → S` (flat, proper, finitely presented, geometric fibres connected curves with at most
ordinary double points). Define *DeJong.IsSplitPrestable* `f`: a prestable family such that every
irreducible component of every fibre is smooth and geometrically irreducible over the
residue field, every node in each fibre is rational over that residue field, and both
branches at every node are defined over it (de Jong 1996, 2.21–2.22, p. 61). API: `pullback`,
`singularPoints_rational`, `of_smooth`, `of_sections`, `split_after_finite_extension` (for prestable curves whose geometric irreducible components
are smooth, a finite separable extension splits the components and nodes). Prove `node_local_structure`:
for a nodal family `f : X → S` over a Noetherian base and a rational split node `x` of the fibre over `s`, the
complete local ring `O^∧_{X,x}` is `O^∧_{S,s}[[u, v]]/(uv − a)` for some `a ∈ m_s`, and étale-locally
`X` is `Spec O_S[u, v]/(uv − a)` (de Jong 1996, 2.23, pp. 61–62; 3.3, p. 63); over a discrete
valuation ring retain both alternatives of StableReduction Layer 1:
`R'[u,v]/(uv)` or `R'[u,v]/(uv−π^n)` after the same étale localization used there.
Prove `node_local_structure_dvr`: for `a ∈ m_R`, either `a=0`, giving the persistent
node, or `a≠0` and `a=ε π^n` with `ε ∈ Rˣ` and `n≥1` (Mathlib's
`IsDiscreteValuationRing.eq_unit_mul_pow_irreducible`); the coordinate change
`u=εu'`, `v=v'` gives `u'v'=π^n`. The algebra equivalence sends the old `u` to
`εu'` and the old `v` to `v'`, and induces the equivalence on completions. This is a
comparison on the supplier's nodal-family carrier. Prove
*node_local_structure_dvr_nonzero_of_generic_smooth*: smoothness of the generic fibre
at this local model implies `a≠0`, hence the finite-thickness alternative. The general
nodal-family theorem allows persistent nodes, including stable nodal generic fibres
(de Jong §2.23, pp. 61–62; StableReduction Layer 1).

The resolution of the total space is for **split** families and has two owned stages. Throughout,
`S` is a Noetherian excellent regular scheme, `D = D_1 ∪ ⋯ ∪ D_m ⊂ S` a strict normal crossings
divisor (§4.17), and `f : X → S` satisfies *DeJong.IsSplitPrestable* `f` and is smooth over `S ∖ D`.
Then `Sing(X)` lies in the part of `Sing(f)` over `D`, so it has codimension at least two, and `X`
is normal, being locally a hypersurface over a regular base (de Jong 1996, 3.1 and 3.4,
pp. 62–63). Let `x ∈ Sing(X)` lie over `s`, and let `t_1, …, t_r` be local equations at `s` of the
components of `D` through `s`. By splitness and 2.23, `O^∧_{X,x} ≅ O^∧_{S,s}[[u,v]]/(uv − ε t_1^{n_1} ⋯ t_r^{n_r})`
with `ε` a unit and `Σ n_i ≥ 2` (3.3, p. 63). Blow-ups commute with completion, so the chart
computations below are made on `O_{S,s}[u,v]/(uv − ε ∏ t_i^{n_i})`. Tau Ceti's
`NodeAlgebra.isRegularLocalRing_stalk_blowup_iff` is only the one-parameter instance of the first
stage: a node `xy = π^{n+2}` over a discrete valuation ring, blown up at the origin. The
multi-parameter charts, the second stage and the globalization of the centres are owned here.

Prove `nodal_codim_two_reduction` (de Jong 1996, Lemma 3.2, p. 62; proof 3.4, pp. 63–64). There is
a projective modification `X_1 → X`, a composite of blow-ups and an isomorphism over
`X ∖ Sing(X)`, such that `X_1 → S` is again split prestable and smooth over `S ∖ D`, and
`Sing(X_1)` has codimension at least three. A codimension-two irreducible component `T` of
`Sing(X)` maps finitely and unramifiedly onto some `D_i`, so `T` is regular. Its exponent
`n_T := n_i ≥ 2` is the same at every point of `T`. Blow up the ideal `(u, v, t_i)` of `T`; write
`g = ε ∏_{j ≠ i} t_j^{n_j}`. On the chart where `t_i` generates, `u = t_i u'`, `v = t_i v'` and
`u'v' = t_i^{n_T−2} g`. On the chart where `u` generates, `t_i = u t_i'` and `v = u v'` with
`v' = u^{n_T−2} t_i'^{n_T} g`, so this chart is `O_S[u, t_i']/(u t_i' − t_i)`, regular with
exponent one. The `v`-chart is symmetric. The blow-up is again split prestable and smooth over
`S ∖ D`. A codimension-two singular component dominating `T` remains exactly when `n_T ≥ 4`,
with exponent `n_T − 2`. Singularities of codimension at least three may remain over proper
closed subsets of `T`; `split_nodal_component_resolution` resolves them after this stage.
Every other codimension-two component of the singular locus has at most one codimension-two
component above it, with the same exponent. Induction on the sum of the exponents of the
finitely many codimension-two components terminates.

Prove `split_nodal_component_resolution` (de Jong 1996, 3.5, p. 64; Proposition 3.6 and proof,
pp. 64–65). Assume in addition that `Sing(X)` has codimension at least three. Then there is a
projective modification `X' → X`, a composite of blow-ups and an isomorphism over `X ∖ Sing(X)`,
with `X'` regular and `X' → S` split prestable and smooth over `S ∖ D`. With `Sing(X)` of
codimension at least three every exponent is `0` or `1` (an exponent `≥ 2` would put a
codimension-two component in `Sing(X)`). So at a singular point, after renumbering and absorbing
the unit, the local ring is `O_{S,s}[u,v]/(uv − t_1 ⋯ t_μ)` with `2 ≤ μ ≤ r` (3.5). The centres are the
irreducible components `E` of the inverse images `f⁻¹(D_i)`, and splitness globalizes them. At such
a point, with `D_1 = V(t_1)`, the locus `V(u, v, t_1)` lies in `Sing(f)` and dominates `D_1`.
Splitness of the fibre over the generic point of `D_1` therefore gives two distinct components of
`f⁻¹(D_1)` through `x`, with local ideals `(u, t_1)` and `(v, t_1)`. So at a singular point the
ideal of `E` is `(u, t_i)`, `(v, t_i)` or principal. Where it is principal, in particular at every
regular point of `X`, blowing up `E` is an isomorphism. The blow-up of `(u, t_1)` has two charts:
- where `u` generates, `t_1 = u t_1'` and `v = t_1' t_2 ⋯ t_μ`, giving the regular
  `O_S[u, t_1']/(u t_1' − t_1)`;
- where `t_1` generates, `u = t_1 u'` and `u'v = t_2 ⋯ t_μ`, so `μ` drops by one.

The blow-up is again split prestable and smooth over `S ∖ D`. Its exceptional locus has codimension
at least two, so the components of the inverse image of `D` correspond bijectively before and
after. The blown-up component becomes a Cartier divisor, and Cartier components stay Cartier.
After each of the finitely many components has been blown up once, all components of the inverse
image of `D` are Cartier. At a point with `μ ≥ 2`, however, the components with ideals `(u, t_1)`
and `(v, t_1)` are not Cartier. So `μ = 1` everywhere, and `X'` is regular.

Prove `nodal_family_resolution`: for `S`, `D` and a split prestable `f : X → S` smooth over
`S ∖ D` as above, there is a projective modification `φ : X' → X` that is an isomorphism over
`X ∖ Sing(X)`, with `X'` regular and `X' → S` split prestable and smooth over `S ∖ D`. It is the
composite of the two stages (de Jong 1996, Proposition 3.6, p. 64). Since `Sing(X) ⊆ Sing(f)`,
`φ` is an isomorphism over the relative smooth locus of `f`. Mutually disjoint sections into that
locus therefore lift to mutually disjoint sections into the smooth locus of `X' → S` (de Jong 1996,
6.16, p. 86). Without splitness the component stage has no centre at a singular point
(the nonsplit quadratic node Check below).

Prove `generic_projection`: for a pure
`d`-dimensional projective `X ⊆ ℙ^N_k` over an infinite field, a general linear projection
with centre disjoint from `X` gives a finite morphism `π : X → ℙ^d_k`. Projection from a
point `p ∈ ℙ^d_k` to `ℙ^{d−1}_k`, for `d≥1`, is a rational map. Its composite with `π` is resolved
on `b : X' = Bl_{π⁻¹(p)} X → X`; the resulting proper morphism
`f : X' → ℙ^{d−1}_k` has nonempty pure one-dimensional fibres. The fibre assertions
refer to `X'` (de Jong 1996, proof of Lemma 4.11, pp. 67–68). The projection from a point is de
Jong 1996, §2.11, pp. 56–57, which assumes that `X` has a dense open subscheme geometrically reduced
over `k`; for such `X` it applies to the composite with `π`.

A route for `π` from §0.7a. Let `S = k[x_0, …, x_N]/I` with `I` the saturated homogeneous ideal of
`X` (so `S ≠ 0`, as `X` is nonempty), and apply `exists_linear_normalization` to `S` with the tuple
of the classes of `x_0, …, x_N`. Its parameters `y_0, …, y_e` are linear forms in the coordinates,
hence homogeneous of degree one, and `S` is module-finite over `k[y_0, …, y_e]`. Then
`S/(y_0, …, y_e)S` is a finite-dimensional graded `k`-algebra, so it vanishes in large degrees,
every homogeneous prime of `S` containing all `y_i` contains `S_+`, and the centre
`V_+(y_0, …, y_e) ⊆ ℙ^N_k` is disjoint from `X`. Over `D_+(y_i)` the projection `π : X → ℙ^e_k` is
`Spec` of `k[y]_(y_i) → S_(y_i)` (Stacks, Lemma 27.11.1 (01MY)), and `S_(y_i)` is generated over
`k[y]_(y_i)` by the `s/y_i^m`, for `s` running through homogeneous `k[y]`-module generators of `S`
of degree `m`; so `π` is finite. It is surjective: over a homogeneous prime `q` of `k[y]` not
containing `k[y]_+` there is a prime `p` of `S` (Stacks, Lemma 10.36.17 (00GQ)), the ideal
generated by the homogeneous elements of `p` is a prime (Lemma 10.57.7 (00JT)) still lying over
`q`, and it does not contain `S_+`. Hence `e = dim X = d` (Lemma 29.45.9 (0ECG)). The infinite
field is the hypothesis of §0.7a; the Check on the three `𝔽₂`-points of `ℙ¹` below shows that no
linear centre over `𝔽₂` need miss `X`. *Needs:* §0.7a; Mathlib `Proj`, `IsFinite`.

Prove `curve_fibration` in the following reduced situation: `k` is algebraically closed,
`X/k` is normal, integral and projective of dimension `d ≥ 1`, and `Z` is the support of
an effective Cartier divisor on `X` (the empty divisor is allowed). There are a finite
set `S ⊆ Reg(X) ∖ Z` of closed points, the modification `b : X' = Bl_S X → X`, a
projective integral `Y/k` of dimension `d−1`, and a projective morphism `f : X' → Y`.
Require `f ≫ (Y → Spec k) = b ≫ (X → Spec k)`, nonempty geometrically connected pure
one-dimensional fibres, and a relative smooth locus dense in every fibre. The reduced
inverse image `Z'` is finite over `Y` and étale over a nonempty open of `Y`. There is a
**nonempty** open `V ⊆ Y` over which `f` is smooth; its generic fibre is therefore smooth
and geometrically integral. Use Lemma 4.11 for the blow-up and fibre conditions and
§4.12 for the smooth open and Stein factorization (de Jong 1996, pp. 67–69).

Prove `curve_fibration_field_reduction`: for an integral finite-type `X/k`, there is a
finite field extension `k'/k`, a reduced irreducible component
`C ↪ X ×_k k'` geometrically integral over `k'`, and the alteration
`q : C ↪ X ×_k k' → X`, retaining `C → Spec k' → Spec k` and its equality with
`q ≫ (X → Spec k)`. No separability is required. Prove
`curve_fibration_spread`: after passage to an algebraic closure, the component,
projective modification, boundary blow-up, normalization, fibration, nonempty smooth
open and their structural maps descend together to some finite `k'/k`; their stated
properties descend by faithful flatness. Compose the descended modification with `q`
to obtain an alteration over `k`, keeping its `k'`-structure. These are the component
and finite-presentation descent steps of de Jong §4.5, p. 66, with the projective,
divisor and normal reductions of §§4.6–4.10, pp. 66–67. They precede applying the
reduced `curve_fibration` helper in the arbitrary-field theorem. A field-changing
alteration is not asserted to be a modification over `k`.

Prove `three_point_divisor`: for the projective family over the algebraically closed field
with the fibrewise dimension, connectedness and dense-smooth-locus hypotheses just stated,
there is a divisor `H ⊆ X'`, finite over `Y` and étale over a nonempty open of `Y`, meeting every
irreducible component of every fibre in at least three smooth points (de Jong 1996, Lemma 4.13,
pp. 69–70). Prove `stable_model_domination`: given the stable pointed model of the generic fibre
extended over an alteration of `Y` (§4.15), the stable family dominates the strict transform of
the original family after a modification, with the dominating map an isomorphism over a nonempty open of `Y` (de
Jong 1996, 4.18–4.21, pp. 72–74). Prove `curve_family_alteration`: let `f : X → Y` be projective with `X` and `Y` integral
excellent schemes, all fibres nonempty and equidimensional of dimension one, and the relative
smooth locus dense in every fibre. For every proper closed subset `Z ⊊ X`, there are alterations
`ψ : Y' → Y`, `φ : X' → X`, a projective split prestable family `f' : X' → Y'` with smooth generic
fibre, and `φ ≫ f = f' ≫ ψ`. There are a divisor `D₁ ⊆ Y'` and finitely many mutually disjoint
sections `σ_i : Y' → X'` lying in the relative smooth locus, with
`(φ⁻¹Z)_red ⊆ (f'⁻¹D₁)_red ∪ ⋃ᵢ σ_i(Y')`.
The containment allows both vertical and horizontal boundary components
([de Jong 1996, Theorem 5.8, printed p. 79](https://www.numdam.org/item/PMIHES_1996__83__51_0.pdf);
proof §§5.9–5.17). The generic smoothness conclusion in particular gives regular generic fibre. *Needs:* §0.7a (for
`generic_projection`), §4.11, §4.13, §4.15, §4.16, §4.17; StableReduction Layers 1, 3, 4; Tau Ceti
`NodeAlgebra`; Mathlib `Flat`, `IsProper`.

The inputs to `curve_family_alteration` come from `curve_fibration` after the component
and spreading reductions, or from the relative projection in de Jong §6.13 in the trait
case. Its output is used in the induction on the altered base with its vertical divisor;
it is not an input to the fibration helper or to StableReduction's reduction proof.

**Checks.**
- Let `k = 𝔽₂(s,t)` and
  `C = V(X²+sY²+tZ²) ⊆ ℙ²_k`. This regular integral projective curve has
  `Γ(C,O_C)=k`; over `k(√s,√t)` it is a double line. Thus `k` fails the
  algebraic-closedness input, and no modification `C' → C` can admit a geometrically
  integral generic fibre over an integral zero-dimensional proper `k`-scheme `Y`.
  Indeed the modification is an isomorphism and `Y=Spec k`. The Check uses
  the reduced closed subscheme of the displayed projective zero locus, which over
  `k` is the conic itself (Stacks §53.2, Lemma 53.2.4, 0BXX; Lemma 29.55.8, 0AB1).
- Over a field of characteristic two,
  adjoining square roots of `s,t` makes the displayed quadratic the square of
  `X+√sY+√tZ`; its affine chart is nonreduced.
- `[X:Y:Z] ↦ [X:Y]` is undefined at
  `[0:0:1]`. On `Z=1`, both coordinates vanish at the origin.
- For the twisted cubic `X ⊆ ℙ³_k`, the image of `[s : t] ↦ [s³ : s²t : st² : t³]`, the
  homogeneous coordinate ring is `S = k[s³, s²t, st², t³] ⊆ k[s, t]`. The forms `y_0 = x_0`,
  `y_1 = x_3` normalize it: `(s²t)³ = (s³)²·t³` and `(st²)³ = s³·(t³)²`, so `S` is module-finite
  over `k[s³, t³]`, `dim S = 2` and `e = 1 = d`. The centre `V_+(x_0, x_3)` misses `X`, since
  `s³ = t³ = 0` forces `s = t = 0`, and `π` is `[s : t] ↦ [s³ : t³]`, finite of degree `3`. The
  forms `x_1, x_2` fail: the centre `V_+(x_1, x_2)` contains the points `[1 : 0 : 0 : 0]` and
  `[0 : 0 : 0 : 1]` of `X`, and `x_0^m ∉ (x_1, x_2)S` for every `m` (evaluate at `s = 1`, `t = 0`),
  so `S` is not module-finite over `k[x_1, x_2]`.
- Over `𝔽₂` let `X ⊆ ℙ¹` be the reduced subscheme of the three rational points, with homogeneous
  coordinate ring `𝔽₂[u, v]/(uv(u + v))`, so `d = 0`. Each of the three nonzero linear forms `u`,
  `v`, `u + v` vanishes at one of these points, so no centre defined over `𝔽₂` misses `X` and no
  finite linear projection `X → ℙ⁰` over `𝔽₂` exists; this is §0.7a's finite-field Check read
  projectively. Over an infinite field `k` a form `au + bv` with `a`, `b` and `a + b` all nonzero
  exists, and its centre misses the three points.
- The incidence surface
  `Bl_[0:0:1] ℙ² ⊆ ℙ² × ℙ¹`, with equation `XV=YU`, projects to `ℙ¹` with
  fibres `ℙ¹`. On `U≠0, Z≠0`, put `t=V/U`; its chart is `(x,t) ↦ (x,xt)`
  and the fibration is `(x,t) ↦ t`. The other chart interchanges `x,y`.
  The Check verifies these two polynomial-ring charts, the exceptional
  sections and their transition `t ↦ 1/t`.
- For this blow-up the smooth base open is
  all of `ℙ¹`, which is nonempty; an empty open cannot meet the fibration conclusion.
- For `Y = A¹_k`, `X = P¹_Y` and `Z = X_0`, the
  identity diagram works with `D₁ = {0}` and no sections. No finite union of sections contains
  `Z`; each section contributes one point to that one-dimensional fibre. Use
  the native `Proj` model of `P¹_Y` and its structure map.
- In the same situation every output of
  `curve_family_alteration` has `ψ⁻¹(0) ⊆ D₁`. For `y'` over `0` the fibre `f'⁻¹(y')` maps into `Z`,
  so lies in `(φ⁻¹Z)_red`; the sections meet this one-dimensional fibre in the finitely many points
  `σ_i(y')`, so the containment `(φ⁻¹Z)_red ⊆ (f'⁻¹D₁)_red ∪ ⋃ᵢ σ_i(Y')` puts the fibre in
  `f'⁻¹D₁`.
- `V(xy) ⊆ ℙ²_k` (two lines meeting at a rational point) is split prestable over
  `k`.
- The nodal cubic over `k` with its node's branches defined over a
  quadratic extension is prestable and not split.
- For `char k ≠ 2` and a nonsquare `a ∈ kˣ`,
  `V(x² − a y²) ⊆ ℙ²_k` is prestable but not split, and becomes split over the finite separable
  extension `k(√a)`. In characteristic two with `k=𝔽₂(s)` and `a=s`, its base change is a double
  line, hence is not prestable.
- A smooth family with geometrically irreducible fibres is split.
- For `R=k[[π]]`, the proper flat split
  prestable family `V(XY) ⊆ ℙ²_R` has node chart `NodeAlgebra R 0` and completed
  local ring `R[[u,v]]/(uv)`. Its Jacobian quotient is `R`, so its singular section
  persists on the generic fibre. Zero is not a unit times any finite positive power
  of `π`; this family takes precisely the zero-parameter branch.
- `uv=π` takes the positive branch with
  `n=1, ε=1`. Its Jacobian quotient is `R/(π)`, a reduced field, and its generic
  fibre is smooth.
- `uv=π²` takes the positive branch with
  `n=2, ε=1`. Its Jacobian quotient is the nonreduced `R/(π²)`, and its generic
  fibre is smooth. This distinguishes thickness from persistence and from thickness one.
- For `uv=ε π²`, the equivalence sends
  `(u,v)` to `(εu',v')`; their product is `ε π²`, fixing the direction of the unit change.
- For `n≥1`, `Spec ℤ_p[x, y]/(xy − p^n)` has complete local ring
  `ℤ_p[[u, v]]/(uv − p^n)` at the node, StableReduction Layer 1's form.
- `X = V(UV − stW²) ⊆ ℙ²_{k[s,t]}` over `S = 𝔸²_k`,
  with `D = V(st)`, is split prestable and smooth over `S ∖ D`. Its fibres over `D` are two
  rational lines meeting at `[0:0:1]`. On `W ≠ 0` it is `uv = st`, singular only at
  `u = v = s = t = 0`. So `Sing(X)` has codimension three and `nodal_codim_two_reduction` changes
  nothing. Blowing up this point is the wrong centre: its exceptional divisor, the quadric surface
  `V(uv − st) ⊆ ℙ³_k`, lies over the origin of `S`. The fibre there is two-dimensional, so the
  result is not prestable.
- In the same family `V(U, s)` is a component of `f⁻¹(V(s))`,
  with local ideal `(u, s)` at the singular point. Its blow-up has two charts, glued along
  `ab = 1`: `k[u, a, t]`, with `s = ua` and `v = at`, and `k[s, b, v]`, with `u = sb` and
  `t = bv`. Both are polynomial rings, hence regular. The fibre over the origin of `S` is a chain
  of three lines: the strict transforms of `U = 0` and `V = 0`, joined by the exceptional line.
  Its nodes `u = a = 0` and `b = v = 0` have local equations `ua = s` and `bv = t`, each of
  exponent one in a single parameter. One component blow-up already gives a regular split
  prestable family, as in `split_nodal_component_resolution`.
- `V(UV − s²tW²) ⊆ ℙ²_{k[s,t]}`, with `D = V(st)`, is split
  prestable and smooth over `S ∖ D`. On `W ≠ 0`, `uv = s²t` is singular exactly along the line
  `T = V(u, v, s)`, of codimension two over `D_1 = V(s)`, with exponent `n_T = 2`. Blowing up
  `(u, v, s)` gives three regular charts: the `s`-chart `u = su'`, `v = sv'`, `u'v' = t`; the
  `u`-chart `k[u, s', t]`, with `s = us'` and `v = us'²t`; and the symmetric `v`-chart. The family
  stays split prestable. Over the origin of `S` the exceptional conic `uv = ts²` degenerates to two
  lines, joined by the node `u'v' = t`. At the generic point of `D_1`, where `t` is a unit,
  absorbing `t` into `u` gives the supplier's `isRegularLocalRing_stalk_blowup_iff` at `n = 0`.
  The supplier does not cover the two-parameter chart `u'v' = t`.
- Over an algebraically closed field `k` of
  characteristic zero, `X = V(UV − s³tW²) ⊆ ℙ²_{k[s,t]}`, with `D = V(st)`, is a proper flat
  split prestable family smooth over `S ∖ D`. On `W ≠ 0`, `uv = s³t` has singular locus
  `T = V(u, v, s)`, of codimension two and exponent `n_T = 3`. Blowing up `(u, v, s)` gives
  the `s`-chart `u = sa`, `v = sb`, `ab = st`: substitution factors the original equation as
  `s²(ab − st)`. The `u`-chart is `k[u, c, t]`, with `s = uc`, `v = u²c³t`; the `v`-chart is
  symmetric. The only remaining singularity is the origin of `ab = st`, whose local ring has
  dimension three and embedding dimension four. It lies over the closed point `t = 0` of `T`.
  Thus no codimension-two singular component remains, but the total space is not regular.
  The component centre `(a, s)` resolves this point as in the split `uv = st` component-blow-up Check,
  the second stage `split_nodal_component_resolution`.
- `V(UV − s⁴W²) ⊆ ℙ²_{k[s,t]}`, with `D = V(s)`, has `n_T = 4`
  along `T = V(u, v, s)`. After one blow-up the `s`-chart is `u'v' = s²`, singular along
  `V(u', v', s)` with exponent `2`. The `u`-chart is `k[u, s', t]`, with `v = u³s'⁴`. A second
  blow-up gives a regular family. For `uv = s³` one blow-up suffices, its `s`-chart being
  `u'v' = s`. This tests the drop of the exponent by two and the termination.
- Let `char k ≠ 2`, let `a ∈ k` be a nonsquare, and let
  `X = V(U² − aV² − stW²) ⊆ ℙ²_{k[s,t]}`, with `D = V(st)`. It is prestable and smooth over
  `S ∖ D`. Its only singular point is the rational point `U = V = s = t = 0`. It is not split:
  the branches `U ± √aV` of each singular fibre are conjugate. Over the generic point of `V(s)`
  the fibre `U² − aV² = 0` is irreducible. So `f⁻¹(V(s))` is irreducible, and at the singular
  point its ideal is `(s)`, because `U² − aV² ∈ (s)` there; likewise for `V(t)`. Every candidate
  centre is therefore Cartier at that point, the component stage is an isomorphism, and the point
  stays singular. Over `k(√a)`, with `u = U + √aV` and `v = U − √aV`, this becomes the split
  `uv = st` family of the component-blow-up Check.

*Lean:* `Formal.DeJong.node_local_structure_dvr` (on the polynomial model `R[u, v]/(uv − a)`, with
the coordinate change `u ↦ εu'`, `v ↦ v'`),
`Formal.DeJong.curve_fibration_field_reduction`. The other
definitions, theorems and Checks of this subsection, including `curve_family_alteration`, are
specified in this README only.

### 4.19 de Jong's alteration theorem over a field

Prove `alteration_theorem`: for `X` integral separated of finite type over a field `k` and `Z ⊊ X`
a proper closed subset, there is an alteration `φ : X_1 → X` from an integral `X_1`, an open
immersion `j : X_1 → X̄_1` into a regular scheme `X̄_1` **projective** over `k`, in the sense of
Tau Ceti's `Scheme.IsProjectiveOver` below, such that
the complement of `j` together with `j(φ⁻¹(Z))` is the support of a strict normal crossings divisor
(§4.17); when `k` is perfect the alteration can be chosen generically étale (de Jong 1996, Theorem
4.1 and Remark 4.2, p. 66; proof 4.3–4.28, pp. 66–76). *Needs:* §0.3, §4.12, §4.13, §4.14, §4.15, §4.16, §4.17, §4.18; StableReduction Layer 2; Tau Ceti `Scheme.IsProjectiveOver`; Mathlib `Proj`, `IsClosedImmersion`.

For arbitrary `k`, use `curve_fibration_field_reduction` and `curve_fibration_spread`
before the reduced fibration helper. The descended diagram retains the finite extension
`k'/k` and the map `X_1 → Spec k'`; composition with `Spec k' → Spec k` is its given
`k`-structure. The composed map to `X` is an alteration. When `k` is perfect the finite
extension is separable, and the separate generically étale conclusion is retained.

The boundary construction retains §4.18's vertical part. Enlarge `D₁` by the discriminant and
apply the induction to the altered base together with it. Then pull the split family back along
the resulting alteration of the base; splitness is stable under base change (de Jong 1996, 2.22,
p. 61). Resolve its total space by `nodal_family_resolution`, which retains the disjoint smooth
sections. Both its inverse-image boundary and these horizontal sections enter the
normal-crossings boundary (de Jong, §§4.22–4.28; the split resolution as in 6.16, pp. 86–87).

**Checks.**
- The same `𝔽₂(s,t)` conic with `Z=∅` satisfies
  the arbitrary-field theorem. Its identity alteration and compactification already
  work because it is regular. To obtain a geometrically integral smooth model over
  a new field, `k'=k(√s,√t)` gives the reduced line `ℙ¹_{k'}` mapping finitely and
  surjectively to `C`; retain the structural map through `Spec k'`.
- For a curve the theorem is resolution by normalisation (§4.13) with
  `φ` a modification.
- The quadric cone in `𝔸³` with `Z` the vertex: the blow-up at the vertex is
  a resolution with SNC exceptional divisor.
- For `p` odd, `k = 𝔽_p(t)` and the curve `C : y² = x^p − t`, the theorem asks for `X̄_1`
  regular, not smooth over `k`. At the points with `y = 0` the maximal ideal is `(y)`, since
  `x^p − t = y²` there, so `C` and its regular projective model are regular, and the identity
  alteration with that model as `X̄_1` satisfies the theorem; being birational it is generically
  étale. Over `k(t^{1/p})` the curve becomes `y² = u^p` with `u = x − t^{1/p}`, singular at
  `u = y = 0`, so no smooth `X̄_1` with the same function field exists: a version of the theorem
  asking for smooth `X̄_1` would need a non-birational alteration here.

Projectivity over an affine base is Tau Ceti's `AlgebraicGeometry.Scheme.IsProjectiveOver R`
(`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver/Basic.lean:57`), for `X` with
`[X.Over (Spec R)]`: a closed immersion over `Spec R` into `Proj (Sym_R M)` for a finite `R`-module
`M`. This is Hartshorne's projectivity, a closed subscheme over `R` of some `ℙⁿ_R` (*Algebraic
Geometry*, II.4, p. 103): a finite `M` is a quotient of `R^{n+1}`, so the surjection
`Sym_R R^{n+1} → Sym_R M` of graded algebras makes `Proj (Sym_R M)` a closed subscheme of
`Proj (Sym_R R^{n+1}) = ℙⁿ_R`, and conversely `ℙⁿ_R` is the case `M = R^{n+1}`. Over a field or a
local ring it is projectivity in the sense of de Jong 1996, and it is the affine-base case of
StableReduction Layer 2's projective morphisms, which `relativeProj_closedImmersion` of §0.3
produces. The theorems of §§4.19–4.20 produce `X̄_1` together with its structure `X̄_1.Over (Spec R)`
and apply the predicate to the structure map `X̄_1 ↘ Spec R`. Its API there: projective schemes are proper
(`IsProjectiveOver.isProper`, `:77`), `Proj (Sym_R M)` is projective (`:65`), and projectivity
passes to closed subschemes over `R` (`IsProjectiveOver.of_isClosedImmersion`, `:70`).

**Checks.**
- `ℙⁿ_R = Proj (Sym_R R^{n+1})` is projective over `R`; for `n = 0`, `ℙ⁰_R ≅ Spec R`. For `M = 0`,
  `Sym_R 0 = R` sits in degree zero and `Proj R` is empty.
- For `R = k[[t]]` and `X = ℙ¹_R`, the identity alteration of `X` with `j` the identity and
  `X̄_1 = X` satisfies the projectivity conclusion of `semistable_alteration_theorem` for
  `Z = X_s`; a statement recording only properness would also accept a proper non-projective
  compactification.
- `𝔸¹_k` is not projective over `k`: a closed subscheme of `ℙⁿ_k` is proper, and `𝔸¹_k → Spec k`
  is not universally closed.
- The empty scheme is projective over every `R` (the empty closed subscheme of `ℙ⁰_R`, or
  `Proj (Sym_R 0)` itself), so the predicate imposes no nonemptiness.

*Lean:* `Formal.DeJong.alteration_theorem` (with `X̄_1` projective over `k` in the sense of Tau Ceti's
`Scheme.IsProjectiveOver k`).

### 4.20 Traits, `S`-varieties, strict semistability and the semistable alteration theorem

Define `IsTrait R`: `R` is a complete discrete valuation ring (de Jong 1996, 2.12, p. 57); a
morphism of traits is a local homomorphism `R → R'` of complete discrete valuation rings sending a
uniformiser to a nonzero element, equivalently an injective local homomorphism.
Define `TraitHom.ramificationIndex φ hφ` for an injective local homomorphism `φ` of DVRs,
with `hφ : Function.Injective φ`, as the valuation of `φ(π)`; completeness is not needed. A
finite extension of traits means a finite injective local homomorphism `R → R'` of complete DVRs
(de Jong 1996, 2.12, p. 57). No separability of `Frac(R')/Frac(R)` is required. In the separable
case use Tau Ceti's `FiniteDVRExtension R K` (StableReduction Layer 0), and prove that its local
ring is already complete and finite over the complete base; completion is unnecessary here.
The general alteration theorem quantifies directly over `R'`, its algebra structure, finiteness,
locality and injectivity, so it also includes inseparable extensions. Define `IsSVariety f`
for `f : X → Spec R`: `X` integral, `f` separated, flat and of finite type (de Jong 1996, 2.15, p.
59), with *isSVariety_iff_genericFiber_nonempty* and *IsSVariety.toModel* (a proper `S`-variety
with an identification of its generic fibre is Tau Ceti's `Model`). Prove
*IsSVariety.baseChange_component*: for `R → R'` any finite extension of traits
(`R'` dominates `R` and the base change is **horizontal**: `Spec R' → Spec R` is dominant), every reduced
irreducible component of `X ×_R R'` dominates `X` and is an `S'`-variety mapping to `X` by an
alteration, with the structure morphism over `Spec R' → Spec R` (de Jong 1996, 6.8, p. 83).
The statement *IsSVariety.baseChange_component* takes any reduced irreducible component, including
after inseparable extensions; a separate Check retains the `FiniteDVRExtension` case. The
vertical specialisation `ℤ_p → 𝔽_p` is not a morphism of traits and is excluded. Define
`SemistableConditions K f` (de Jong 2.16 (a)–(d) without integrality): the generic fibre is smooth
over `K`, the special fibre is the divisor of a transverse `SNCData` all of whose strata are
smooth over the residue field of the expected codimension; `IsStrictlySemistable K f := IsSVariety f
∧ SemistableConditions K f` (de Jong 1996, 2.16, pp. 59–60; 2.8, p. 55). API:
*IsStrictlySemistable.isRegular*, `.snc_specialFiber` (with perfect residue field, strict
semistability of an `S`-variety with smooth generic fibre is: the special fibre is SNC),
`.smooth_over_model` (Zariski-locally `X` is smooth over `R[t_1..t_r]/(t_1 ⋯ t_r − π)`),
`.local_form` (complete local rings `B[[t_1..t_r]]/(t_1 ⋯ t_r − π)` with `B` formally smooth over
`R`), `.baseChange_etale` (stability under finite unramified extensions of traits). Define
`IsStrictSemistablePair K f H` for an `SNCData` `H` (the horizontal part): `X` strictly semistable,
`X_s ∪ H` strict normal crossings, and every horizontal stratum satisfies the semistable
conditions over `S` (de Jong 1996, 6.2–6.4, pp. 82–83), with `.of_strictlySemistable` (`H = ∅`),
`.horizontal` (horizontal components are flat over `S`), `.restrict` (to opens), `.local_form`
(complete local rings `C[[t, s]]/(π − t_1 ⋯ t_n)`). Prove `faltings_formal_smoothness` in its local form: let `R` be an excellent DVR,
`X` normal and integral, flat of finite type over `Spec R`, and `ξ` a generic point of the special
fibre. A finite extension of fraction fields, with an extending DVR `R'`, makes the normalization
of the reduction of `O_{X,ξ} ⊗_R R'` formally smooth over `R'`: each localization at a maximal
ideal has ramification index one and separable residue extension. This persists under further
extensions with finite fraction-field degree (A. J. de Jong, *Smoothness, semi-stability and
alterations*, Lemma 2.13, p. 57, proof pp. 57–59, credited to Faltings). Smoothness of the generic
fibre and completeness of `R` are not hypotheses of this lemma. Over a trait, apply it at the
finitely many generic points of the special fibre after normalization and take a common extension;
this gives the reduced-special-fibre consequence used in 6.11, p. 84. Reduction before normalization
is essential when base change is inseparable. This is de Jong's lemma, rather than a theorem of
Faltings–Chai about degenerating abelian varieties.

Prove `semistable_alteration_theorem`: let `S = Spec R` be a trait, `f : X → S` an `S`-variety,
and `Z ⊊ X` a closed subset containing `X_s`. There are a finite extension of traits `S_1 → S`,
an `S_1`-variety `X_1`, an alteration `φ : X_1 → X` over `S`, and an open immersion of
`S_1`-varieties `j : X_1 → X̄_1`, where `X̄_1` is projective over `S_1`
(Tau Ceti's `Scheme.IsProjectiveOver`, §4.19) with geometrically irreducible generic fibre. The reduced boundary with support
`B = (X̄_1 ∖ j(X_1)) ∪ j(φ⁻¹(Z))` makes `(X̄_1, B)` a strict semistable pair. In the horizontal
`SNCData H` convention, require the exact equality
`support(X̄_{1,s_1}) ∪ support(H) = (X̄_1 ∖ j(X_1)) ∪ j(φ⁻¹(Z))`.
With `g : X̄_1 → S_1` and `f_1 : X_1 → S_1`, both `j ≫ g = f_1` and
`f_1 ≫ (S_1 → S) = φ ≫ f` must hold (A. J. de Jong 1996, Theorem 6.5 and Diagram 6.6,
p. 83; strict pairs: 6.2–6.4, pp. 82–83). *Needs:* §0.3, §0.21,
§4.11, §4.13, §4.15, §4.16, §4.17, §4.18, §4.19; Tau Ceti `FiniteDVRExtension`, `genericFiber`, `specialFiberι`, `Model`;
StableReduction Layers 0, 2–3; Mathlib `IsDiscreteValuationRing`, `IsAdicComplete`, `Smooth`.

In the curve-family step, apply §4.18 with its fibrewise dimension and smooth-locus hypotheses,
obtained on the modified source by the relative projection in de Jong §6.13, after the
finite trait extensions and normalization of §§6.8–6.12. This uses the relative argument,
not the algebraically closed field helper over the original fraction field. Enlarge `D₁` by the discriminant and apply induction to the base pair.
The pulled-back family is still split (de Jong 1996, 2.22, p. 61). So `nodal_family_resolution`
applies over the regular base of the strict semistable pair, with its strict normal crossings
boundary, and carries the inverse image of `D₁` and the disjoint smooth sections through
(de Jong, §§6.14–6.16, pp. 85–87). The special-fibre boundary remains part of the resulting pair.

**Checks.**
- Over a perfect field `k` of characteristic `p > 0`,
  `k[[t]] → k[[u]]`, `t ↦ u^p`, is finite free of rank `p` and local, with a purely inseparable
  fraction-field extension. It is allowed by Theorem 6.5 and cannot be a `FiniteDVRExtension`.
- With the same rings, `X = Spec k[[u]]` is normal and finite flat
  over `Spec k[[t]]`, although its generic fibre is not smooth. After `t ↦ v^p`, the base-change
  ring is `k[[v]][u]/((u − v)^p)`; its reduction and normalization are `k[[v]]`, formally smooth
  over the new base. This tests both the absence of a generic-smoothness hypothesis in Lemma 2.13
  and the need to reduce before normalizing.
- For `X = Spec R`, take `Z = X_s`; the identity alteration
  and compactification have `H = ∅` and boundary exactly `X_s`. If `X_s` is nonempty, `Z = ∅`
  fails the input condition; adding a horizontal divisor requires its inverse image in the boundary.
- `ℤ_p` is a trait with uniformiser `p`.
- `ℤ_{(p)}` is a DVR and not a trait (not complete).
- `k[[t]]` is a trait with uniformiser `t`.
- A field is not a trait: its maximal ideal is zero, so it is not a discrete
  valuation ring.
- The injective local map `ℤ_p → ℤ_p[x]/(x² − p)` has ramification index `2`.
- `Spec ℚ_p` is a `ℤ_p`-variety with empty special fibre.
- `Spec 𝔽_p → Spec ℤ_p` is not flat, hence not an `S`-variety.
- `ℤ_p → 𝔽_p` is not a `FiniteDVRExtension`, so
  *baseChange_component* does not apply to it; for `ℤ_p → ℤ_p[√p]` the base change of a smooth
  `S`-variety is a component dominating it.
- `Spec ℤ_p[x,y]/(xy−p)` and `𝔸¹_{ℤ_p}` are strictly semistable. The model
  `xy−p²` is not regular at the node, while `x²−p` has nonreduced special fibre.
  Over `ℤ_p[ϖ]` with `ϖ² = p`, `xy−p` becomes `xy−ϖ²` and needs a blow-up
  to restore strict semistability.
- A strictly semistable `X` gives the pair `(X,X_s)` with empty horizontal divisor.
  On `Spec ℤ_p[x,y,z]/(xy−p)`, the horizontal divisor `V(z)` is transverse.
  The divisor `V(x−y)` on `xy−p` is not transverse to the special fibre.

*Lean:* `Formal.DeJong.IsTrait`, `Formal.DeJong.IsSVariety`, `Formal.DeJong.SemistableConditions`,
`Formal.DeJong.IsStrictlySemistable`, `Formal.DeJong.IsStrictSemistablePair`,
`Formal.DeJong.semistable_alteration_theorem`.

### 4.23 Henselian-invariant finitary functors and the separated completion

Let `B` be a commutative topological ring (Mathlib `IsTopologicalRing`), with the uniform structure
of its additive group, and `B̂` its separated completion, Mathlib's `UniformSpace.Completion B` with
its `B`-algebra structure. Let `B′ ⊆ B` be an open nonunital subring (Mathlib `NonUnitalSubring`)
such that every neighbourhood of `0` in `B` contains an open ideal of `B′`, and such that the image
of `B′` in its unitization, the kernel of the augmentation
`Unitization.fstHom : Unitization ℤ B′ → ℤ`, is a henselian ideal (Mathlib `HenselianRing`). By Tau
Ceti's `TauCeti.henselianRing_iff_forall_exists_isRoot_X_pow_mul_X_sub_one_add` (the root condition
of §0.14's *henselian_pair_characterisations*; Stacks, Lemma 15.11.6 (09XI)) the last condition says
that every `x ∈ B′` has some `y ∈ B′` with `(1 + x)(1 + y) = 1`, and that for every `N ≥ 1` and
`a_0, …, a_N ∈ B′` the polynomial `T^N(T − 1) + a_N T^N + ⋯ + a_0` has a root in `1 + B′`, computed
in `B`.

Prove *completion_cauchyNet_quotient*: let `Λ` be the set of open ideals of `B′`, directed by
reverse inclusion, `C` the ring, under termwise operations, of the nets `c : Λ → B` that are Cauchy
(for every `J ∈ Λ` there is `J₀ ∈ Λ` with `c(K) − c(K′) ∈ J` for all `K, K′ ∈ Λ` contained in `J₀`),
and `C₀ ⊆ C` the ideal of the nets converging to `0`; then sending a net to its limit is a
surjective ring map `C → B̂` with kernel `C₀`. Prove *henselian_algebraization*: let `F` be a
functor from `B`-algebras (Mathlib `CommAlgCat B`) to sets that preserves filtered colimits (Mathlib
`PreservesFilteredColimits`) and such that `F(A) → F(A/J)` is bijective for every `B`-algebra `A`
and every ideal `J ⊆ A` with `(A, J)` henselian; then the map `F(B) → F(B̂)` induced by `B → B̂` is
bijective. No Noetherian hypothesis is made, and the topology of `B` need not be first countable.
(BC22, §§2.1.12–2.1.15, pp.11–13). Both statements rest on that source and are not derived here.

*Needs:* §0.14; Tau Ceti `TauCeti.henselianRing_iff_forall_exists_isRoot_X_pow_mul_X_sub_one_add`;
Mathlib `IsTopologicalRing`, `UniformSpace.Completion`, `NonUnitalSubring`, `Unitization`,
`Unitization.fstHom`, `HenselianRing`, `CommAlgCat`, `PreservesFilteredColimits`.

**Checks.**
- For a henselian pair `(A, I)`, give `B = A` the topology whose neighbourhoods of `0` are the
  subsets containing `I`, and take `B′ = I`: the closure of `0` is `I`, so `B̂ = A/I`, and the
  conclusion is the hypothesis on `F` for `(A, I)`.
- The henselian condition on `B′` cannot be dropped. For `B = ℤ_(3)` with the `3`-adic topology
  and `B′ = 3ℤ_(3)`, quasi-inverses exist, but `T(T − 1) − 3`, of discriminant `13`, has no root
  in `ℚ`. The functor `F(A) = {x ∈ A : x² − x − 3 = 0}` preserves filtered colimits and, `13` being
  a unit of `ℤ_(3)`, is represented by a finite étale `ℤ_(3)`-algebra, so §0.14's
  *henselian_finiteEtale_equivalence* makes it bijective on every henselian pair; yet `F(ℤ_(3))`
  is empty while `F(ℤ_3)` has two elements, the roots lifting `0` and `1` modulo `3`.
- For a ring `R ≠ 0`, let `R[t]^h` be the henselization of `(R[t], (t))`; then
  `B = R[t]^h[1/t]`, with the `t^n R[t]^h` as a basis of neighbourhoods of `0`, and
  `B′ = tR[t]^h` satisfy the hypotheses, `B′` is not an ideal of `B` (it does not contain
  `t^{−1}·t = 1`), and `B̂ = R[[t]][1/t]`.

### 4.24 Torsors under finite locally free groups over adically complete rings

Let `C` be a ring and `a ∈ C` such that `C` is `a`-adically complete and separated (Mathlib's
`IsAdicComplete (Ideal.span {a}) C`); `C` need not be Noetherian. Let `G` be a group scheme over
`Spec C` (a `GrpObj` in `Over (Spec C)`) whose structure morphism is finite and locally free
(Mathlib `IsFinite`, `Flat`, `LocallyOfFinitePresentation`), and for `n ≥ 1` let `C_n = C/a^nC`
and `G_n = G ×_{Spec C} Spec C_n`. A **compatible system of torsors** is a family of
`G_n`-torsors `P_n` over `Spec C_n` (§1.15's `IsTorsor`, for the group space
*GroupSpace.ofGroupScheme* of §1.13) with isomorphisms of `G_n`-torsors
`φ_n : P_{n+1} ×_{Spec C_{n+1}} Spec C_n ≅ P_n`; its morphisms are families of torsor isomorphisms
commuting with the `φ_n`. Prove *Torsor.adicCompleteEquiv*: the functor sending a `G`-torsor `P`
over `Spec C` to `(P ×_{Spec C} Spec C_n)_n`, with the canonical `φ_n`, is an equivalence from the
groupoid of `G`-torsors over `Spec C` to the groupoid of compatible systems of torsors.

For commutative `G` (Mathlib `IsCommMonObj`), the sets `H¹(C, G)` and `H¹(C_n, G)` of §1.15's
`torsorClasses` are commutative monoids under the contracted product (Tau Ceti's
`CategoryTheory.Sheaf.NonabelianH1.mk_mul_mk`, for the classes of torsors under a sheaf of
commutative groups): the product of the classes of `P` and `Q` is the class of §1.16's
`pushforwardTorsor` of the `G × G`-torsor `P × Q` along the multiplication `G × G → G`. They are
abelian groups, written additively below, since Tau Ceti's
`CategoryTheory.Sheaf.NonabelianH1.mulEquivSheafH` (§2.3's `equivSheafH`) identifies the torsor
classes of an abelian sheaf, with this product, with its first cohomology group. Prove
*Torsor.adicComplete_exact*: the sequence

`0 → lim¹_n G(C_n) → H¹(C, G) → lim_n H¹(C_n, G) → 0`

is exact. Here `lim¹_n G(C_n)` is Tau Ceti's `TauCeti.ModuleTower.limOne` of the tower of the
`G(C_n)`, the cokernel of `(h_n)_n ↦ (h_n − h_{n+1}|_{C_n})_n` on `∏_{n ≥ 1} G(C_n)`, the second map
is base change, and the first sends the class of `(g_n)_n` to the torsor that
*Torsor.adicCompleteEquiv* attaches to the system of trivial torsors `G_n` with `φ_n` the
translation by `g_n`; a change of the trivializations changes `(g_n)_n` by an element of the image
of the displayed map. (Česnavičius–Scholze 2019, Lemma 5.6.4 and its proof, pp.72–73). Both
statements rest on that source and are not derived here.

*Needs:* §1.13, §1.15, §1.16, §2.3, §2.11 (for the Checks); Tau Ceti
`CategoryTheory.Sheaf.NonabelianH1.mk_mul_mk`,
`CategoryTheory.Sheaf.NonabelianH1.mulEquivSheafH`, `TauCeti.ModuleTower.limOne`; Mathlib
`IsAdicComplete`, `GrpObj`, `IsCommMonObj`, `IsFinite`, `Flat`, `LocallyOfFinitePresentation`.

**Checks.**
- For the trivial group every compatible system is trivial and the sequence is
  `0 → 0 → 0 → 0 → 0`.
- For `C = ℤ_p`, `a = p` with `p` odd and `G = μ_p`, `μ_p(ℤ/p^n) = 1 + p^{n−1}ℤ/p^nℤ` has order `p`
  for `n ≥ 2` and the transition maps are zero, so `lim¹ = 0`; by §2.11's `fppf_kummer_sequence`,
  `H¹(ℤ_p, μ_p) = ℤ_p^×/(ℤ_p^×)^p ≅ ℤ/p` and `H¹(ℤ/p^n, μ_p) ≅ ℤ/p` for `n ≥ 2`, with bijective
  transition maps, matching the sequence.
- Completeness cannot be dropped: for `C = ℤ_(p)`, `a = p` and `p` odd, again `lim¹ = 0` and
  `lim_n H¹(ℤ/p^n, μ_p) ≅ ℤ/p`, while `H¹(ℤ_(p), μ_p) = ℤ_(p)^×/(ℤ_(p)^×)^p` is infinite, the
  primes `ℓ ≠ p` having independent classes.

### 4.25 `H²` of punctured neighbourhoods under maps with the same adic quotients

Let `R → R′` be a map of Noetherian rings and `I ⊆ R` an ideal such that `(R, I)` and
`(R′, IR′)` are henselian (Mathlib's `HenselianRing`) and the induced maps `R/I^n → R′/I^nR′` are
isomorphisms for every `n ≥ 1`. Let `U ⊆ Spec R` be an open subscheme containing
`Spec R ∖ V(I)`, `U′ = U ×_{Spec R} Spec R′`, and `G` a commutative group scheme over `Spec R` (a
`GrpObj` in `Over (Spec R)` with `IsCommMonObj`) whose structure morphism is finite and locally
free, with `h_G` its abelian sheaf of points lifted to `AddCommGrpCat.{u+1}` by §2.9a's
*Scheme.fppfSheafLift*. Prove *henselian_punctured_H2_injective*: the restriction map
`H²_fppf(U, h_G) → H²_fppf(U′, h_G)` of §2.9a, with `U` and `U′` as schemes over `Spec R`, is
injective. (BC22, Corollary 2.3.5(c), pp.30–31; Česnavičius–Scholze 2019, Corollary 5.6.13,
p.77). The statement rests on these sources and is not derived here.

*Needs:* §1.13, §2.9a, §2.11 (for the Checks); Mathlib `HenselianRing`, `IsNoetherianRing`,
`GrpObj`, `IsCommMonObj`, `IsFinite`, `Flat`, `LocallyOfFinitePresentation`.

**Checks.**
- For `I = 0` the hypothesis makes `R → R′` an isomorphism, and the map is bijective.
- The henselian hypothesis on `(R, I)` cannot be dropped: for `ℤ_(3) → ℤ_3` and `I = (3)`, with
  `U = Spec ℚ` and `G = μ_3`, the map is `H²(ℚ, μ_3) = Br(ℚ)[3] → H²(ℚ_3, μ_3) = Br(ℚ_3)[3]`
  (§2.11's `fppf_kummer_sequence`, the Picard group of a field being zero), and it kills the
  nonzero class with invariants `1/3` at `2`, `−1/3` at `5` and `0` at every other place.

### 4.26 Ideal sheaves monomial along a strict normal crossings support

Let `R` be a local ring with maximal ideal `m`. Elements `x₁, …, xₙ ∈ m` are *part of a regular system of
parameters* when their classes in `m/m²` are linearly independent over `R/m` (Mathlib's
`Ideal.toCotangent`). An ideal `𝔞 ⊆ R` is *monomial* when `𝔞 = (x₁^{e₁} ⋯ xₙ^{eₙ})` for some `n ≥ 0`, some
part `x₁, …, xₙ` of a regular system of parameters and exponents `eᵢ ≥ 1`; for `n = 0` this is `𝔞 = R`.
For a scheme `Y`, a closed set `D ⊆ Y` and a set `M` of ideal sheaves on `Y`, *`SNC(D, M)`* holds when
(i) `Y` is regular, (ii) every irreducible component `C` of `D` is regular in its reduced structure, and
(iii) every `y ∈ Y` has an affine open `V ∋ y` and `t₁, …, t_r ∈ Γ(V)`, `r ≥ 0`, such that `C₁, …, C_r`
are the distinct irreducible components of `D` through `y` with `I(Cᵢ)(V) = (tᵢ)`, the germs of the `tᵢ`
at `y` are part of a regular system of parameters of `𝒪_{Y,y}`, `t₁ ⋯ t_r` is a nonzerodivisor of `Γ(V)`
generating `I(D)(V)`, and every `J ∈ M` has `J(V) = (t₁^{e₁} ⋯ t_r^{e_r})` for some `eᵢ ≥ 0`. Prove:

- (a) for `R` regular local, each `xᵢ` of a part of a regular system of parameters generates a prime
  ideal, the `xᵢ` are pairwise non-associate, for `n ≥ 1` with every `eᵢ ≥ 1` the minimal primes of
  `(x₁^{e₁} ⋯ xₙ^{eₙ})` are exactly the `(xᵢ)` and its radical is `(x₁ ⋯ xₙ)`; and if
  `𝔟·𝔠 = (x₁^{e₁} ⋯ xₙ^{eₙ})` for ideals `𝔟` and `𝔠`, then `𝔟 = (x₁^{f₁} ⋯ xₙ^{fₙ})` with `0 ≤ fᵢ ≤ eᵢ`;
- (b) `SNC(∅, M)` holds exactly when `Y` is regular and every member of `M` is the unit ideal sheaf; for
  `Y` regular and Noetherian, `SNC(D, ∅)` holds exactly when `D` is a strict normal crossings support
  (Tau Ceti's `AlgebraicGeometry.Scheme.IsSNCSupport`), the support of a strict normal crossings divisor
  of §4.17;
- (c) if `Y` is integral and regular, `I` is an ideal sheaf whose stalk `I_y` is monomial at every `y`,
  and `M` is a finite set of ideal sheaves with `I_y = J_y·𝔠` for an ideal `𝔠` of `𝒪_{Y,y}`, for every
  `y` and every `J ∈ M`, then `SNC(V(I), M)` holds;
- (d) for `Y` regular and Noetherian, `SNC(D, M)` holds exactly when there is a transverse datum of
  §4.17 (Tau Ceti's `AlgebraicGeometry.Scheme.SNCData` with
  `AlgebraicGeometry.Scheme.SNCData.IsTransverse`), with components `E₁, …, E_m`, whose divisor
  `E₁ ⋯ E_m` has support `D`, such that every `J ∈ M` is a product `E₁^{e₁} ⋯ E_m^{e_m}` with `eᵢ ≥ 0`.
  For `M = ∅` this is the comparison of (b).

Route. (a): `x₁` generates a prime and `R/(x₁)` is regular (Tau Ceti's
`TauCeti.IsRegularLocalRing.span_singleton_isPrime_of_notMem_sq` and
`TauCeti.IsRegularLocalRing.quotient_span_singleton`); the cotangent space of `R/(x₁)` is
`m/(m² + (x₁))`, so the images of `x₂, …, xₙ` stay independent, and induction makes each `xᵢ` prime;
`xᵢ = u·xⱼ` with `i ≠ j` would make the classes dependent. `R` is factorial (Tau Ceti's
`TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`), so a prime containing the product contains some
`xᵢ`, and the `(xᵢ)` are pairwise incomparable with intersection `(x₁ ⋯ xₙ)`. For the divisors: if
`n = 0` then `𝔟 = R`; otherwise `𝔟` is invertible, hence principal in the local domain `R`, generated by
a divisor of `∏xᵢ^{eᵢ}`, which by unique factorization is a unit times `∏xᵢ^{fᵢ}` with `fᵢ ≤ eᵢ`. (b):
with `D = ∅`, `r = 0` at every point and the conditions say `J(V) = Γ(V)`. For the comparison, forward:
the vanishing ideals of the finitely many components of `D` form a datum of Tau Ceti's
`AlgebraicGeometry.Scheme.SNCData` whose divisor has stalk `(∏tᵢ) = I(D)_y` at `y`, so its support is
`D`; it is transverse, because a stratum through `y` is cut out by the `tᵢ` of a nonempty subset, and
iterating `TauCeti.IsRegularLocalRing.quotient_span_singleton` makes the quotient regular of the right
dimension. Converse: at `y`, Tau Ceti's `exists_stalkIdeal_eq_span` (in the namespace
`AlgebraicGeometry.Scheme.SNCData.IsTransverse`) gives local equations `fᵢ` of the components through
`y`, part of a regular system of parameters, whose
product generates the stalk of the divisor; by (a) the `(fᵢ)` are the distinct minimal primes of the
stalk of `I(D)`, one for each component through `y`; a component `C` is regular, since `I(C)_z = (f)`
with `f` a parameter at `z ∈ C`; the finitely many equalities of stalks at `y` hold on an affine `V`,
which can be shrunk into the one irreducible component of `Y` through `y`, so that `t₁ ⋯ t_r ≠ 0` in the
domain `Γ(V)`. (c): at `y` write `I_y = (t₁^{e₁} ⋯ t_r^{e_r})`. The irreducible closed subsets of `V(I)`
through `y` correspond to the primes of `𝒪_{Y,y}` containing `I_y`, and the components to the minimal
ones, which are the `(tᵢ)` by (a). So the components through `y` are distinct, `I(Cᵢ)_y = (tᵢ)` and
`I(V(I))_y = (t₁ ⋯ t_r)`. Each `J_y` is a monomial in the `tᵢ` by (a). Each component `C` is regular,
since at `z ∈ C`, `I(C)_z` is a minimal prime of the monomial `I_z`, generated by a parameter `t` by (a),
and `𝒪_{Y,z}/(t)` is regular. The equalities spread to an affine `V ∋ y` with `t₁ ⋯ t_r ≠ 0` in the
domain `Γ(V)`. (d): forward, take the datum of (b) with one component `Eᵢ = I(Dᵢ)` for each irreducible
component `Dᵢ` of `D`. For `J ∈ M`, the exponent of `tᵢ` in (iii) is the same at every point of `Dᵢ`: it
is the order of `J` at the generic point of `Dᵢ`, whose local ring is a discrete valuation ring with
uniformizer `tᵢ` in which the other `tⱼ` are units. So `J` and `∏ Eᵢ^{eᵢ}` have the same stalks at every
point and are equal (Tau Ceti's `AlgebraicGeometry.Scheme.IdealSheafData.le_iff_forall_stalkIdeal_le`).
Converse: at `y`, the local equations `fᵢ` of the converse of (b) have `(Eᵢ)_y = (fᵢ)` for the
components through `y`, the others having unit stalk, so `J_y = (∏ fᵢ^{eᵢ})`; with (i), (ii) and the
components as in (b), these equalities spread to an affine `V ∋ y`.

*Needs:* §4.17; Tau Ceti `AlgebraicGeometry.Scheme.SNCData`,
`AlgebraicGeometry.Scheme.SNCData.IsTransverse` (with `exists_stalkIdeal_eq_span` in its namespace),
`AlgebraicGeometry.Scheme.IsSNCSupport`, `AlgebraicGeometry.Scheme.IdealSheafData.stalkIdeal`,
`AlgebraicGeometry.Scheme.IdealSheafData.le_iff_forall_stalkIdeal_le`,
`TauCeti.IsRegularLocalRing.span_singleton_isPrime_of_notMem_sq`,
`TauCeti.IsRegularLocalRing.quotient_span_singleton`,
`TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`; Mathlib `IsRegularLocalRing`, `Ideal.toCotangent`,
`AlgebraicGeometry.Scheme.IdealSheafData`.

**Checks.**
- `R` is monomial with `n = 0`, while the zero ideal of the domain `R` is not monomial.
- In `R = k[x, y]_{(x, y)}`, `(y² − x³)` is not monomial, as its irreducible generator lies in `m²`, and
  `(xy(x + y))` is not monomial, as it has three pairwise non-associate prime factors while a part of a
  regular system of parameters of the two-dimensional `R` has at most two elements.
- On `𝔸²_k`, `SNC(V(xy), {(x²y)})` holds, with `t = (x, y)` at the origin and `(x²y) = t₁²t₂`;
  `SNC(V(xy(x − y)), ∅)` fails at the origin; `SNC(V(x), {(x, y)})` fails at the origin, because `(x, y)`
  is not principal there; and for `char k ≠ 2`, `SNC(V(y² − x²(x + 1)), ∅)` fails, the node being
  irreducible and not regular at the origin.
- In (c) divisibility is needed: with `I = (x)` and `M = {(x, y)}` on `𝔸²`, `(x, y)·𝔠 = (x)` at the
  origin would make `(x, y)` invertible, hence principal, and `SNC(V(x), {(x, y)})` fails.
- In (d) the datum needs one component for each irreducible component of `D`: on `𝔸¹_k`, with
  `D = {0, 1}` and `M = {(x²(x − 1))}`, `SNC(D, M)` holds; the datum with the single component
  `(x(x − 1))` is transverse with divisor supported on `D`, but `(x²(x − 1))` is no power of
  `(x(x − 1))`, while the datum with components `(x)` and `(x − 1)` gives `(x)²·(x − 1)`.

### Examples

`uv = t` (the node and its smoothing), `Spf ℤ_p` and `Spf k[[t]]` against their spectra, the
completion of `𝔸¹` at the origin, the blow-up of `𝔸²` at the origin as the standing modification,
`xy − p`, `xy − p²` and `x² − p` over `ℤ_p` as the three semistability tests, `M̄_{0,3} = Spec ℤ`.

### Dependencies

Layer 0: §0.7a (linear Noether normalization, for the finite linear projection of §4.18), §0.9
(limits), §0.17–§0.21 (Serre conditions, Nagata, excellence), §0.23 (universal homeomorphisms).
Layer 1: §1.18–§1.20 (stacks). Layer 2: §2.3 (torsors), §2.6 (quasi-coherent
cohomology). Layer 3: §3.6 (Picard schemes of curves, for level structures). Mathlib and Tau Ceti
as listed; StableReduction Layers 0–4, 9; JacobianChallenge Layers C, E.

Layer 0's §0.14 (henselian pairs) is used by §4.23; Layer 1's §1.13, §1.15 and §1.16 (group
spaces, torsors and their classes, contracted products) by §4.24, and §1.13 by §4.25; Layer 2's
§2.9a (fppf cohomology) by §4.25, and §2.11 (the Kummer sequence) by the Checks of §§4.24 and 4.25.

## Layer 5: intersection theory and Riemann–Roch

Intersection theory in the generality of Fulton's *Intersection Theory*, restricted to the
operations the arithmetic consumers use: Chow groups by rational equivalence, proper pushforward,
flat pullback, the first Chern class, projective bundles, Chern classes with the splitting principle,
the normal cone and refined Gysin maps for regular immersions, the intersection product on smooth
varieties with the projection and excess formulas, a geometric `K_0`/`G_0` package with the
K-theoretic pushforward, Grothendieck–Riemann–Roch, and the surface theory (relative intersection
pairing, adjunction, Riemann–Roch, numerical equivalence, Nakai–Moishezon, Hodge index) with the
product-of-curves route to the Weil bound. Inputs: Mathlib's algebraic cycles with weighted
pushforward, Tau Ceti's Weil and Cartier divisors and line-bundle classes, Layer 3's degrees and
Riemann–Roch on curves, Layer 2's coherent duality on surfaces, Layer 0's relative Proj, Layer 4's
blow-ups and deformation theory, and StableReduction Layer 4's intersection numbers on arithmetic
surfaces, which the relative pairing specialises to. The surface theory of §§5.9–5.10 holds over
algebraically closed fields of every characteristic and is built here in that generality.

**Conventions of this layer.** The geometric Chow API uses schemes locally of finite
type over one fixed field `k`, with morphisms over `Spec k`. Properness, separation
and finite type are added on targets that require them;
`Z_k(X)` is Mathlib's `AlgebraicCycle X ℤ` graded by dimension; `CH_k(X)` is its quotient by rational
equivalence using locally finite families of supporting integral closed subschemes (§5.1); on a smooth variety of pure dimension `n`, `CH^p(X) := CH_{n−p}(X)` and `A(X) = ⊕ CH^p(X)`, and the two gradings are never mixed on a singular scheme. Rational coefficients are the
separate carrier `CH_k(X)_ℚ := CH_k(X) ⊗ ℚ`, named on every target that uses them; nothing proved
with `ℚ`-coefficients is exported integrally. Degrees of zero-cycles are taken on proper schemes
only. `ℙ(E) := relativeProj (Sym E^∨)` (§0.3 on AlgebraicVectorBundles L2A's graded symmetric
algebra) with `O(1)` the tautological quotient of `p^* E^∨`: `ℙ(E)` parametrises lines in `E`, the
convention of Fulton 1998, Appendix B.5; the Grothendieck convention `ℙ(E) = Proj Sym E`
parametrising rank-one quotients of `E` is §4.14's for its Grassmannians, and the two are
related by `E ↔ E^∨`, recorded in `projectiveBundle_dual_convention`.

### 5.1 Rational equivalence, Chow groups and the divisor class comparison

Cycles graded by dimension, rational equivalence and Chow groups are Tau Ceti's, for any locally
Noetherian scheme (namespace `TauCeti.AlgebraicGeometry.Chow`, `TauCeti/AlgebraicGeometry/Chow/Basic.lean`):
`cyclesOfDimension X k` (`:86`), the subgroup of Mathlib's `AlgebraicCycle X ℤ` supported at points
`x` with `Order.height x = n` for a natural number `n = k` (`mem_cyclesOfDimension_iff`, `:92`; it is
zero for `k < 0`, `cyclesOfDimension_eq_bot_of_neg`, `:97`); `RatEquivFamily X k` (`:112`, integral closed
subschemes `i_j : W_j ↪ X` of dimension `k + 1`, nonzero `r_j ∈ κ(W_j)ˣ` and a **locally finite family of
closed supports** `|W_j|`) and `RatEquiv X k` (`:257`), the cycles `Σ_j (i_j)_* div(r_j)` of such
families, with `mem_ratEquiv_iff` (`:271`); `ChowGroup X k := Z_k(X) / RatEquiv X k` (`:295`) with
`cycleClass` (`:304`), surjective (`cycleClass_surjective`, `:308`) with kernel `RatEquiv X k`
(`cycleClass_eq_zero_iff`, `:314`), `TauCeti.AlgebraicGeometry.Chow.ChowGroup.lift` (`:328`) and `TauCeti.AlgebraicGeometry.Chow.ChowGroup.equivIntOfUnique` (`:369`,
`CH_0(Spec K) ≃ ℤ`); `AlgebraicCycle.div` with `div_mul` (`TauCeti/AlgebraicGeometry/AlgebraicCycle/Principal.lean:71`,
`:83`), and closed-immersion pushforward `TauCeti.AlgebraicGeometry.Chow.ChowGroup.pushforward` with `TauCeti.AlgebraicGeometry.Chow.ChowGroup.equivOfIso`
(`Chow/ClosedImmersion.lean:211`, `:243`) (Stacks, Definitions 42.8.1 (02QR), 42.19.1 (02RW), Remark
42.19.6). In Mathlib's scheme order `x ≤ y ↔ y ⤳ x`, so height is the dimension of the closure of
`x`, while coheight measures codimension (Lemma 42.7.5 (02QO)). No quasi-compactness or separation is
imposed; for quasi-compact `X` the family of nonempty supports is finite, recovering the finite-sum
convention. The operations of this layer restrict these carriers to schemes locally of finite type over
a fixed field `κ`, which are locally Noetherian. `Suggested.lean` states its coproduct theorem on
Tau Ceti's `TauCeti.AlgebraicGeometry.Chow.cyclesOfDimension` and
`TauCeti.AlgebraicGeometry.Chow.RatEquiv`, for any family of locally Noetherian schemes.

The rational graded group uses a direct sum over degrees. Flat pullback requires
that every irreducible component of every fibre has dimension `d`; external products in this
section are over a field. The input is Tau Ceti's native `PureRelativeDimension d f`;
Tau Ceti's `pureRelativeDimension_iff_relativeDimensionLE_and_isPureDimensional_fiber`
(`TauCeti/AlgebraicGeometry/Morphisms/PureRelativeDimension.lean:89`) identifies it with the expanded
fibre condition.

Prove `equiv_iff_pone` (for separated finite-type `X`, `α ∼ 0` iff
`α = Σ p_*([V_i(0)] − [V_i(∞)])` for finitely many integral `V_i ⊆ X × P¹` dominating `P¹`;
Fulton, Proposition 1.6), `CH_top_free` (for finite-type `X` of dimension `n`, `CH_n(X)` is free
on its `n`-dimensional irreducible components), `CH_coprod`
(for any small family, a `k`-cycle on `∐_i X_i` is rationally equivalent to zero iff its
restriction to every `X_i` is; as `k`-cycles on `∐_i X_i` are the families of `k`-cycles on the
`X_i`, restriction gives `CH_k(∐_i X_i) ≃ ∏_i CH_k(X_i)`, for a finite family also a direct
sum), and `CH_rat` (the `Q`-carrier with `CH_k(X) → CH_k(X)_Q`). The coproduct comparison follows
componentwise from the locally finite support contract, since an integral `W_j` lies in a single
`X_i`; it uses a product for infinitely many components. A coproduct of locally Noetherian schemes
is locally Noetherian (`Chow.isLocallyNoetherian_sigma`, from Mathlib's
`isLocallyNoetherian_iff_openCover` applied to `sigmaOpenCover`), so Tau Ceti's rational equivalence
is defined on it. Prove
`chow_divisorClass_comparison`: for `X` integral separated of finite type of dimension `n`, Tau Ceti's divisor class group
(`SchemeWeilDivisor` modulo principal divisors) is `CH_{n−1}(X)` through
`SchemeWeilDivisor.toAlgebraicCycle`. For normal such `X`, compose the map
`picardToClassGroup` of §3.4 with this isomorphism: it sends `L` to
`c₁(L) ∩ [X] ∈ CH_{n−1}(X)` and is an isomorphism for locally factorial `X`.
The pinned reverse map `classGroupToLineBundleClass` is compared only on regular curves
(Fulton 1998, §2.1; Stacks, Section 42.24 (02SI)). *Needs:* §3.4's Cartier comparison
and `picardToClassGroup`; Tau Ceti `TauCeti/AlgebraicGeometry/Chow/`, `SchemeWeilDivisor`; Mathlib
`AlgebraicCycle`, `Scheme.ord`.

**Checks.**
- The zero cycle has empty support and belongs in every degree, including degree `−1`.
- In degree `−1` the cycle group is zero: no point has height a negative integer.
- On `Spec κ`, the unique point has height zero, so the degree-zero cycle group is `ℤ`
  and the degree-one cycle group is zero. On `𝔸¹_κ`, the generic point has height one
  and the origin height zero; their cycles belong in degrees one and zero respectively,
  excluding the codimension grading.
- On `E = ∐_{n∈N} A¹_κ`, the locally finite cycle
  `α = Σ_n [0_n]` belongs to `RatEquiv E 0`, using the coordinate function on each component,
  and `cycleClass α = 0`. Indeed `CH_0(E) = ∏_n CH_0(A¹) = 0`.
- infinitely many copies of one nonempty integral subscheme
  do not form a locally finite supporting family, even if all functions are `1` and all their
  divisors vanish. This rejects the weaker support test.
- `CH_0(∐_n Spec κ) ≃ ∏_n Z`, whereas its degree `−1` group is zero.
  Rank-one homotopy invariance identifies the latter with `CH_0(E)` above.
- Every class has a cycle representative.
- On a DVR, the closed point has closure dimension and height zero,
  and coheight one.
- For a DVR `R` with fraction field `K`,
  `Spec K → Spec R` is an open immersion with zero-dimensional fibres, but its
  generic point has closure dimension zero in `Spec K` and one in `Spec R`.
  Absolute dimension therefore cannot give the stated degree-zero pullback on
  this general base. A positive-dimensional local DVR is not locally of finite
  type over a field; the geometric Chow API excludes it. Arithmetic pairings in
  §5.9 are separate and do not extend this grading to DVR bases.
- Two `k`-points of `ℙ¹` are rationally equivalent and `CH_0(ℙ¹) ≅ ℤ` by degree.
- On an elliptic curve over `k̄`, `[P] − [Q] ∼ 0` iff `P = Q`.
- `CH_0(𝔸¹) = 0`.
- On a regular curve `CH_0 = Cl`, Tau Ceti's `classGroupAddEquivLineBundleClass`
  composed with the comparison.
- `CH_2(𝔸²) = ℤ`, `CH_1(𝔸²) = 0`.

- respectively `RatEquiv = 0` for
  zero-cycles on a field point, `RatEquiv = 0` on the empty scheme in every degree, and
  `RatEquiv = all zero-cycles` on the affine line over a field (Fulton, §1.3).
- `CH₀(Spec K) ≃ ℤ`, all groups of the empty scheme
  vanish, and `CH₋₁(X) = 0` (Fulton, §1.3).
- The cycle-class quotient is
  bijective on a field point, is not injective on zero-cycles of the affine line, and sends zero
  to zero, agreeing with `QuotientAddGroup.mk'` (Fulton, §1.3).

*Lean:* `Chow.isLocallyNoetherian_sigma`, `Chow.CH_coprod` (the restriction criterion for rational
equivalence on a coproduct of locally Noetherian schemes, on Tau Ceti's
`TauCeti.AlgebraicGeometry.Chow.cyclesOfDimension` and `TauCeti.AlgebraicGeometry.Chow.RatEquiv`). Citations of *ratEquiv_mem_iff*, *Chow.div*, `div_mul`, *Chow.cycleClass*
and *CH_of_isIso* to §5.1 resolve to `mem_ratEquiv_iff`, `AlgebraicCycle.div`, `AlgebraicCycle.div_mul`,
`TauCeti.AlgebraicGeometry.Chow.cycleClass` and `TauCeti.AlgebraicGeometry.Chow.ChowGroup.equivOfIso`.

### 5.2 Proper pushforward, flat pullback and the localisation sequence

Construct *Chow.properPushforward*: for `f : X → Y` proper, Mathlib's `AlgebraicCycle.map` with
residue-degree weights (`f_*[V] = [K(V) : K(f(V))][f(V)]` when `dim f(V) = dim V`, `0` otherwise)
preserves rational equivalence and gives `f_* : CH_k(X) → CH_k(Y)` with `(g f)_* = g_* f_*`; for
`X` proper over `k`, `deg : CH_0(X) → ℤ` is well defined and `deg f_* = deg` (Fulton 1998, Theorem
1.4; Stacks, Sections 42.12, 42.20, 42.41 (02R3, 02S0, 0AZ0)); without properness pushforward fails
(`𝔸¹ → Spec k`: the point class is `∼ 0` on `𝔸¹` and has degree `1`). Construct
*Chow.flatPullback*: for
`f : X → Y` flat with all fibres of pure dimension `n` (relative dimension `n`), `f^*[V] := [f⁻¹(V)]` (with the multiplicities of the components, the lengths at generic points) gives `f^* : CH_k(Y) → CH_{k+n}(X)` with `(g f)^* = f^* g^*`; and the **base-change square**: for a cartesian
square

```text
X' --g'--> X
|f'        |f
Y' --g---> Y
```

with `f : X → Y` flat of relative dimension `n` and `g : Y' → Y` proper, the induced `f' : X' → Y'`
is flat of relative dimension `n`, `g' : X' → X` is proper, and `f^* g_* = g'_* f'^* : CH_k(Y') → CH_{k+n}(X)` (Fulton 1998, Theorem 1.7 and Proposition 1.7; Stacks, Sections 42.14, 42.15, 42.20
(02RA, 02RF, 02S0)); the two pullbacks are the flat ones `f^*` on `Y` and `f'^*` on `Y'`, and the
two pushforwards are `g_*` and `g'_*`, each shifting dimension as stated
(`flatPullback_properPushforward`). Prove `localization_exact`: for `Y ⊆ X` closed with complement
`U`, `CH_k(Y) → CH_k(X) → CH_k(U) → 0` is exact (Fulton 1998, Proposition 1.8; Stacks, Section 42.19
(02RV)). For the total space `p : E → X` of a finite locally free sheaf `E` of constant rank `r`
(Tau Ceti's `TauCeti.AlgebraicGeometry.totalSpaceScheme X` applied to an object of
`FiniteLocallyFreeSheaf.FixedRank X r`), prove that `p^* : CH_k(X) → CH_{k+r}(E)` is surjective,
by localization and the affine case (Fulton 1998, Proposition 1.9). Its injectivity, and with it
the isomorphism `chow_affine_bundle`, are §5.13's. *Needs:* §5.1; Mathlib `AlgebraicCycle.map`,
`IsProper`, `Flat`, `Scheme.Hom.residueDegree`; Tau Ceti `totalSpaceScheme`,
`FiniteLocallyFreeSheaf.FixedRank`.

**Checks.**
- For `ℙ¹ → Spec k`, `f_*[P] = [κ(P) : k][pt]`.
- On `𝔸¹`, `[0] ∼ 0` but `deg [0] = 1`; the pushforward along
  `𝔸¹ → Spec k` is not defined on `CH_0`.
- For `g : Spec k' → Spec k` finite of degree `d` and `f : 𝔸¹_k → Spec
  k`, both sides of `f^* g_* = g'_* f'^*` on `[pt]` are `d [𝔸¹_k]`.
- `CH_0(𝔸¹) → CH_0(𝔾_m) → 0` with kernel generated by `[0] = 0`.

### 5.3 The first Chern class

Define *Chow.c1* `L`, a map `CH_k(X) → CH_{k−1}(X)`, for an invertible sheaf `L` on `X`: for `V ⊆ X` integral of
dimension `k`, `c_1(L) ∩ [V] := [C]` for `C` the Weil divisor of any Cartier divisor on `V`
representing `L|_V` (Tau Ceti's `CartierDivisor` and `SchemeWeilDivisor`), extended linearly; it
descends to rational equivalence (Fulton 1998, §§2.3–2.5; Stacks, Sections 42.25, 42.28 (02SN,
02TG)). Hypotheses: `X` algebraic over `k`; no smoothness. API: `inter_additive` (`c_1(L ⊗ M) =
c_1(L) + c_1(M)`), `inter_comm` (`c_1(L) ∩ c_1(M) ∩ α = c_1(M) ∩ c_1(L) ∩ α`; Fulton, Theorem 2.4),
`proper_pushforward` (the projection formula `f_*(c_1(f^* L) ∩ α) = c_1(L) ∩ f_* α`; Proposition
2.5 (c)), `flat_pullback` (`c_1(f^* L) ∩ f^* α = f^*(c_1(L) ∩ α)`; Proposition 2.5 (d)),
`eq_cartier_divisor` (`c_1(O(D)) ∩ [V] = [D ∩ V]` when `V ⊄ D`), `c1_degree_curve` (on a proper
curve, `deg(c_1(L) ∩ [C])` is §3.3's degree). *Needs:* §3.3, §5.1, §5.2; Tau Ceti
`CartierDivisor`, `LineBundleClass`, `SchemeWeilDivisor`.

**Checks.**
- `deg(c_1(O(m)) ∩ [ℙ¹]) = m`.
- `c_1(O_X) ∩ α = 0`.
- `c_1(O(P − Q)) ∩ [E] ≠ 0` for `P ≠ Q` on an elliptic curve over `k̄`.
- On a proper curve the degree is `χ(L) − χ(O_C)`.

### 5.4 Projective bundles and Chern classes

Construct `projectiveBundle E := relativeProj (gradedSymmetricAlgebra E^∨)` for `E` locally free of
rank `e + 1` on `X` (§0.3; AlgebraicVectorBundles L2A), with `p : ℙ(E) → X`, `O(1)` and the
tautological quotient `p^* E^∨ → O(1)`. API: `structure_flat_proper` (`p` is flat and proper of
relative dimension `e` with fibres `ℙ^e_{κ(x)}`), `fibre`, `pullback` (`ℙ(f^* E) = X' ×_X ℙ(E)`),
`projectiveBundle_dual_convention` (the comparison with the quotient convention), `chow_basis`
(`CH_k(ℙ(E)) = ⊕_{i ≤ e} c_1(O(1))^i ∩ p^* CH_{k−e+i}(X)`; Fulton 1998, Theorem 3.3 (b); Stacks,
Section 42.36 (02TV)). The projective bundle is planned here because the splitting principle and
Chern classes need it; AlgebraicModuliForArithmeticGeometry imports it. Define Segre classes `s_i(E) ∩ α := p_*(c_1(O(1))^{e+i} ∩ p^* α)` and *Chow.chernClass* `E i`, the components of the inverse `c(E) = 1 + c_1(E) + ⋯` of the Segre series `s(E) = 1 + s_1 + ⋯`, acting on `CH_*(X)` (Fulton 1998,
Proposition 3.1, Theorem 3.2; Stacks, Sections 42.37, 42.43 (02TZ, 02UK)). Hypotheses: `E` locally
free of constant finite rank. The projective-bundle formula for Segre classes applies to positive
rank. In rank zero define `s₀(0)=c₀(0)=id` and `s_i(0)=c_i(0)=0` for `i>0`;
`ℙ(0)=∅` does not compute the constant term by pushforward. Chern classes of coherent sheaves
are defined only on smooth quasi-projective schemes through §5.7's `K_0`. API: `vanishing` (`c_i(E) = 0` for `i > rank`),
`commutativity`, `projection_formula`, `pullback`, `whitney_sum` (`c(E) = c(E') c(E'')` for a short
exact sequence), `splitting_principle` (there is a flat `f : X' → X` with `f^*` injective on `CH_*`
and `f^* E` carrying a filtration with invertible quotients; Fulton, §3.2), `chernCharacterOp` and
`toddClassOp` (`ch(E) = Σ e^{x_i}`, `td(E) = ∏ x_i/(1 − e^{−x_i})` as operators on `CH_*(X)_ℚ` by
the splitting principle, graded by degree, with `td_1 = c_1/2` and `td_2 = (c_1² + c_2)/12`),
`c1_eq` (agreement with §5.3 in rank one). *Needs:* §0.3, §5.2, §5.3; AlgebraicVectorBundles
L0B–L0C, L2A; Tau Ceti `totalSpaceScheme`; StableReduction Layer 2.

**Checks.**
- On `Spec k`, `ℙ(0)=∅`, `s₀(0)=c₀(0)=id` and all positive
  classes vanish; Whitney sum with `0` gives `c(E ⊕ 0)=c(E)`.
- `ℙ(O^{e+1}) = ℙ^e × X`; `CH_*(ℙ^e_k) = ℤ[h]/(h^{e+1})`;
  `ℙ(L) ≅ X`; `ℙ(O ⊕ O(1))` over `ℙ¹` has an intersection form
  different from `ℙ¹ × ℙ¹`.
- `c_1(E)` of §5.4 agrees with §5.3 in rank one; `c(O^n) = 1`; `c(T_{ℙ^n}) = (1 + h)^{n+1}` by the Euler sequence; `c_i(E^∨) = (−1)^i c_i(E)`.
- `ℙ(E)` in Fulton's convention is `ℙ(E^∨)` in the quotient convention, and
  `O(1)` corresponds to `O(1)`.
- `td_1 = c_1/2` and `td_2 = (c_1² + c_2)/12` as
  operators.

- The native free sheaf on `Fin r` has rank `r`;
  all ranks hold on the empty scheme; a sheaf cannot have two different constant ranks on a
  nonempty scheme. These test Tau Ceti's constant-rank predicate `isConstantRank` against
  `SheafOfModules.free` (Stacks, Section 17.14).
- The rank-zero projection
  is an isomorphism, the total space on the empty scheme is empty, and a rank-one bundle on
  `Spec K` is `Spec K[t]` over `Spec K` (Fulton, §3.3). Both `totalSpaceScheme` and its projection
  are tested as objects over the base.

### 5.5 Normal cones, deformation to the normal cone and refined Gysin maps

Define the normal cone `normalCone i := Spec_X (⊕ I^n/I^{n+1})` of a closed immersion `i : X → Y`
with ideal `I` (relative Spec of the Rees quotient algebra, §0.2 and Mathlib's `reesAlgebra`), the
conormal sheaf `conormal i = I/I²` on the native quasicoherent carrier, and the
normal bundle `normalBundle i := ((AlgebraicVectorBundles.linearSpecScheme X).obj (op (conormal i))).obj`
with its projection in `Over X`, for `i` a regular immersion (`I` locally generated by a
regular sequence, Mathlib's `RingTheory.Sequence.IsRegular`). Prove `conormal_regular`
and `normalBundle_dual_conormal`: this relative spectrum is canonically the owner's
`totalSpaceScheme` of `(I/I²)∨`, by finite locally free biduality. Prove `normalCone_eq_normalBundle` for
regular immersions and `normalCone_pullback` for the base change `X' = X ×_Y Y'` (`C_{X'} Y' ⊆ f^* N_X Y`). Here `N` as a sheaf always means `(I/I²)∨`; the excess sheaf is
`f^*((I/I²)∨) / (I'/I'²)∨`. The determinant and top Chern class in self-intersection
are those of this normal sheaf. In particular `c₁(N) = −c₁(I/I²)` for a Cartier divisor.
These conventions also identify the normal sheaf of the zero section of `E` with `E`
(Fulton, §4.1 and Theorems 6.2–6.3). Construct `deformationToNormalCone i`: the blow-up `M := Bl_{X × {∞}} (Y × ℙ¹)` minus the
strict transform of `Y × {∞}`, flat over `ℙ¹`, with fibre `Y` over `0` and `C_X Y` over `∞`
(StableReduction Layer 4's blow-up). The construction inside this subsection has the
following order (Fulton 1998, §5.2; Stacks, §42.29 (02T7)):

1. Construct `cartierIntersection` on supported Chow groups from divisor orders,
   using the restricted divisor line on components lying in the divisor. Prove
   descent through rational equivalence and `cartierIntersection_supported_zero`
   for a Cartier divisor with trivial normal line, independently of general Gysin.
2. Pull `α ∈ CH_k(Y)` back along the flat projection `Y × A¹ → Y` on the
   complement of the special fibre. This class lies in `CH_{k+1}(Y × A¹)`.
3. Use §5.2's localization surjectivity to choose a lift in `CH_{k+1}(M)`.
4. Intersect the lift with the special Cartier fibre. Prove
   `specialization_independent_lift`: replacing a lift by `lift + (i_∞)_*β`
   has no effect, since the special fibre's normal line is trivial.
5. Define general refined Gysin only after this specialization, the normal-cone
   embedding and vector-bundle homotopy invariance are available.

The equivalent cycle construction `specializationCycle` takes each integral
support `W` to the special fibre of the closure of `W × A¹` in `M`, with
scheme-theoretic multiplicities, and extends to locally finite cycles.
`specializationCycle_ratEquiv` proves descent; `specialization` is the induced
quotient homomorphism, with `specialization_cycleClass` and
`specialization_pullback` for flat morphisms of fixed pure relative dimension.
Prove `specialization_eq_cartier_lift` for every lift of the open flat pullback,
`specialization_pushforward` for proper maps of closed pairs, and
`specializationCycle_locallyFinite` for locally finite input supports. No pullback along `M → Y`
is used: that morphism need not be flat. Use the locally finite rational equivalence of §5.1
throughout. Here `homotopy_invariance` is an alias for §5.13's `chow_affine_bundle`, on the same
carriers, Tau Ceti's `totalSpaceScheme` on `FiniteLocallyFreeSheaf.FixedRank X r`; its inverse is
supplied before Gysin is defined.
After constructing Gysin, prove *zeroSection_gysin_eq_homotopy_inverse*: for the zero section of
a constant-rank vector bundle, its Gysin map is this inverse (Fulton 1998, Chapter 6). Define the
external product *Chow.externalProduct* (`CH_k(X) ⊗ CH_l(Y) → CH_{k+l}(X ×_{Spec κ} Y)`) over the fixed field `κ`, with
`external_product_pushforward` and `_pullback` (Fulton 1998, §1.10). Define *Chow.IsRegularImmersion* `i d` for a closed immersion `i`: around every point the ideal of `i` is generated by a regular sequence of length `d`, and the refined Gysin map *Chow.gysin* `i f`, a map `CH_k(Y') → CH_{k−d}(X')`, for such a closed `i : X → Y` with normal bundle `N` and any `f : Y' → Y`, `X' := X ×_Y Y'`: specialise to the normal cone `C_{X'} Y' ⊆ f^* N` and apply the inverse of `homotopy_invariance` for `f^* N` (Fulton 1998, §6.1; Stacks, Section 42.54 (0FBI)); `i^* := i^!` for `f = 𝟙`. Hypotheses: `i` regular of constant codimension `d`; no hypothesis on `f`. API: `pushforward_compat` (`i^! g_* = g'_* i^!` for `g` proper), `pullback_compat` (for `g` flat), `commutes_with_c1`, `excess_intersection` (`i^! α = c_{d−d'}(f^* N / N') ∩ i'^* α` when `i' : X' → Y'` is regular of codimension `d'`; Fulton, Theorem 6.3),
`functoriality` (`(j i)^! = i^! j^!`; Theorem 6.5), *divisor_case* (agreement with §5.3 for `d =
1`), `gysin_self_intersection` (`i^! i_* α = c_d(N) ∩ α` for `α ∈ CH_*(X)` and
`N = N_{X/Y}` on `X`) (Fulton 1998, Theorems 6.2, 6.3, 6.5). *Needs:*
§0.2, §0.3, §5.2, §5.3, §5.4, §5.13; Mathlib `reesAlgebra`, `RingTheory.Sequence.IsRegular`; StableReduction Layer
4; Tau Ceti `totalSpaceScheme`.

A regular immersion need not be closed. It is an immersion `i : X → Y` that is a closed regular
immersion into some open `U ⊆ Y`, and the condition does not depend on `U` (Stacks, Definition
31.22.1 (063J)). The diagonal of a smooth scheme that is not separated, and the graph of a morphism
to such a scheme, are of this kind (§5.6). Extend *Chow.gysin* `i f` to such `i` of constant
codimension `d` as follows.
- Choose an open `U ⊆ Y` in which `i(X)` is closed, for instance the complement of
  `closure(i(X)) ∖ i(X)`, and let `i_U : X → U` be the induced closed regular immersion.
- Put `U' := f⁻¹(U)`, so that `X' = X ×_U U'`, and set
  *Chow.gysin* `i f` to be *Chow.gysin* `i_U (f|_{U'})` composed with `res`. Here `res : CH_k(Y') → CH_k(U')` is flat
  pullback along the open immersion (§5.2).
- The normal bundle of `i` is that of `i_U`.

Prove `gysin_open_independent`: two such opens `U_1`, `U_2` give the same map. Indeed `U_1 ∩ U_2`
is a third such open, `i_{U_j}` base changes to `i_{U_1 ∩ U_2}` along `U_1 ∩ U_2 → U_j`, and
`pullback_compat` for that open immersion identifies the composites. For `U = Y` the extension is
the closed construction.

Prove `gysin_immersion_api`: `pushforward_compat`, `pullback_compat`, `commutes_with_c1`,
`excess_intersection` and `functoriality` hold for regular immersions. Each identity is checked on
an open of the ambient scheme in which every immersion of the statement is closed. For
`X → Y → Z`, take `Z` minus `closure(Y) ∖ Y` and `closure(X) ∖ X`. Restriction to an open is flat
pullback, which commutes with proper pushforward in cartesian squares, with flat pullback and with
`c_1` (§§5.2–5.3). `gysin_self_intersection` stays a statement about closed immersions, since `i_*`
needs `i` proper. Source: Stacks, Section 42.59 (0FEZ), whose regular immersions are these
immersions; Definition 42.59.4 (0FF3); Lemma 42.59.3 (0FF2).

**Checks.**
- `j : 𝔾_m = A¹ ∖ {0} → A¹` is a regular immersion of codimension zero
  and is not closed. With `U = 𝔾_m`, `j^!` is restriction `CH_*(A¹) → CH_*(𝔾_m)`, sending `[A¹]`
  to `[𝔾_m]` and `[0]` to `0`.
- Take the origin `i : {0} → A¹`, refined along
  `f : A¹ → A¹`, `z ↦ z²`, so that `X' = Spec k[z]/(z²)`. The opens `U = A¹` and `U = A¹ ∖ {1}`
  give the same `i^![A¹] = [X'] = 2[pt]` in `CH_0(X')`. In the second case the preimage `U'` omits
  the roots of `z² = 1`.
- For `{1} → 𝔾_m → A¹`, the composite is the closed point and
  `(j i)^![A¹] = [1]`. Also `i^! j^![A¹] = i^![𝔾_m] = [1]`, an instance of `functoriality` with a
  factor that is not closed.
- adding `i_*β` to a lift leaves the
  intersection unchanged when the Cartier normal line is trivial.
- The supported map for the empty divisor is zero.
- intersection with the origin of `A¹_κ`
  identifies `CH₁(A¹_κ)` with `CH₀(Spec κ)` with positive multiplicity one.
- specialization for
  the identity immersion is bijective on cycles and Chow groups.
- An empty centre gives zero maps.
- The fundamental
  one-cycle of `A¹_κ` specializes nontrivially to its normal line and induces an
  isomorphism on `CH₁`.
- In the origin-in-`A²` deformation chart,
  `κ[x,y] → κ[t,a,b]`, `x ↦ ta`, `y ↦ tb`, induces a nonflat morphism.
  Modulo `x`, the nonzero class of `a` annihilates `y`; there is no flat
  pullback along this projection.

- The identity has zero conormal sheaf
  and the normal-bundle projection is an isomorphism.
- For the standard line
  `D = ℙ¹ ⊂ ℙ²` cut out by the third homogeneous coordinate, `I/I² = O_D(−1)`
  and the normal sheaf is `O_D(1)`. The Check uses the graded coordinate
  quotient, checks that the conormal has no nonzero global section while its
  dual does, rejects self-duality, and compares the normal bundle
  over `D` with the owner's total space of its dual. Thus its determinant has
  degree `+1` and its first Chern class is the positive hyperplane class.
- For a non-self-dual line
  bundle `L`, the zero section of `totalSpace(L)` has conormal `L∨` and normal
  bundle `totalSpace(L)` over the base, including the example `L = O_{ℙ¹}(1)`.

- For a hypersurface `D ⊆ Y`, `N = O(D)|_D`.
- For `X` a point of a curve `Y`, `σ[Y] = [N]`.
- A single finite locally free `E : X.Modules` on a proper curve over `κ`, with
  the owner’s constant-rank hypothesis, supplies `vectorBundleDegree`, the
  projection of Tau Ceti's `totalSpaceScheme`, `homotopy_invariance` and `chernClass`.
  The rank predicates in Layers 3 and 5 are definitionally the owner’s predicate.
- The total-space points are exactly Tau Ceti's
  `totalSpaceHomEquiv`, with the same base projection and pullback of `E`.

- `CH_*(X × 𝔸¹) = CH_{*−1}(X)`.
- For transversal smooth `X, Y'` in `Y`, `i^! [Y'] = [X ∩ Y']`.
- `deg i^* [C] = C · C` for a smooth curve on a smooth surface.
- `i^! [X] = c_d(N) ∩ [X]`, not `[X]`.
- For the zero section of a bundle, `s^!` is the inverse of flat pullback.

- The identity is regular of codimension zero; the condition on an empty source is vacuous; the
  residue point of `Spec K[ε]/ε²` is not a regular immersion of codimension one because `ε` is
  a zero divisor (Fulton, Appendix B.7).
- The cone projection of
  identity is an isomorphism, the cone on an empty source is empty, and the cone of a regular
  codimension-one `K`-point is the affine line over `K` (Fulton, §4.1). The last comparison is
  an isomorphism over the point and tests the projection as well as the scheme.

### 5.6 Intersection products on smooth varieties

Define *Chow.intersect*: for `Y` smooth of pure dimension `n` over `k` and `X, X' → Y` locally of
finite type over `k`, `α · β := δ^!(α × β) ∈ CH_{a+b−n}(X ×_Y X')` for `α ∈ CH_a(X)`, `β ∈ CH_b(X')`. Here `δ : Y → Y × Y` is the
diagonal, a regular immersion of codimension `n` because `Y` is smooth (Stacks, Lemma 37.62.18
(0FDP)). It is closed exactly when `Y` is separated over `k`, and `δ^!` is the extended Gysin map
of §5.5 (Stacks, Section 42.60 (0FBR)). `×` is the external
product of §5.5. For `X = X' = Y`, `A(Y) = ⊕ CH^p(Y)` is a commutative graded ring with unit `[Y]`
(Fulton 1998, §8.1, Proposition 8.1.1; Stacks, Section 42.62 (0FC0), which defines the product
`Δ^!(α × β)` for schemes locally of finite type over the smooth `Y`). Hypotheses: `Y` smooth over
`k`, `X` and `X'` locally of finite type over `k`; no separatedness is assumed. Without
smoothness the diagonal is not regular and the product is undefined.

Define *Chow.graphPullback* `f`, a map `CH_a(Y) → CH_{a+m−n}(X)`, that is `CH^p(Y) → CH^p(X)`, for a
morphism `f : X → Y` over `k` of smooth `k`-schemes of pure dimensions `m` and `n`.
- The graph `γ_f : X → X ×_k Y` is a section of the smooth projection to `X`, hence a regular
  immersion of codimension `n` (Stacks, Lemma 31.23.8 (067R)). It is closed when `Y` is separated
  over `k`, and in general only an immersion.
- Put `f^* y := γ_f^!(pr_Y^* y)`. Here `pr_Y : X ×_k Y → Y` is flat of relative dimension `m`,
  `pr_Y^* y = [X] × y`, and `γ_f^!` is the extended Gysin map of §5.5.
- This is the Gysin map `γ_f^! ∘ pr_Y^*` of the local complete intersection morphism `f` (Stacks,
  Definition 42.59.4 (0FF3)). It does not depend on the smooth factorization (Lemma 42.59.3
  (0FF2)), and for flat `f` it is flat pullback (Lemma 42.59.5 (0FF4)).
- Fulton 1998, §8.1, builds the refined product through the same graph.

API: `assoc`, `comm`, `one`, `pullback_ring_hom` (*Chow.graphPullback* `f`, a map `A(Y) → A(X)`, is a ring
map; Proposition 8.3 (a)), `projection_formula` (`f_*(f^* x · y) = x · f_* y` for `f` proper;
Proposition 8.3 (c)), `c1_eq_mul` (`c_1(L) ∩ α = c_1(L) · α`), `proper_intersection` (for `V`, `W`
meeting properly, `[V] · [W] = Σ_Z i(Z; V · W)[Z]` with positive multiplicities; Proposition 8.2),
`intersect_gysin` (for a regular immersion `i : X → Y` of smooth `k`-schemes,
*Chow.graphPullback* `i` is `i^*`; Lemma 42.59.3 compares the factorizations `𝟙_Y ∘ i` and
`pr_Y ∘ γ_i`). *Needs:* §5.1, §5.2, §5.3, §5.4, §5.5; Mathlib `Smooth`.

**Checks.**
- `A(ℙ^n) = ℤ[h]/(h^{n+1})` with `deg h^n = 1`.
- plane curves of degrees `d`, `e` without common components meet in `de` points
  counted with multiplicity.
- On `C × C` for a smooth proper curve of genus `g`, `Δ² = 2 − 2g`, and for a
  morphism `f : C → C` with transversal fixed points, `Γ_f · Δ = #Fix(f)` (Fulton, §8.1).
- On the cone over a smooth quadric surface, no ring structure on `CH_*` extends the
  intersections of the two rulings integrally (`CH_*` of a non-smooth variety has no product).
- Let `L` be `A¹_k` glued to itself along `A¹ ∖ {0}`, with
  origins `0₁` and `0₂`. It is smooth of pure dimension one and not separated. On the chart
  `A¹ × A¹` of `L × L` given by the two copies, the diagonal is `{(t, t) : t ≠ 0}`, and its
  closure contains `(0₁, 0₂)`. So `δ_L` is a regular immersion of codimension one that is not
  closed, and the closed construction of §5.5 does not apply to it. It is closed in
  `U = L × L ∖ {(0₁, 0₂), (0₂, 0₁)}`, through which the intersection product on `L` is defined.
- `[0₁] · [L] = [0₁]` in `CH_0({0₁})`. The product cycle
  `{0₁} × L` passes through `(0₁, 0₂)`, a point of the closure of the diagonal that is not on it.
  Restriction to `U` removes that point. What remains meets the diagonal transversally at
  `(0₁, 0₁)`.
- For the separated `A¹_k` the diagonal `V(x − y) ⊆ A²` is closed. The
  open `U = A¹ × A¹` is allowed, and the extension is the closed construction of §5.5. Here
  `[0] · [A¹] = [0]` and `[A¹] · [A¹] = [A¹]`.
- For `pr_1 : ℙ¹ × ℙ¹ → ℙ¹`, the graph pullback of `[p]` along `pr_1` is
  `[{p} × ℙ¹]`, the flat pullback.
- For the constant map `f : ℙ¹ → ℙ¹` with value `p`, `f^*[p] = 0` in
  `CH^1(ℙ¹)`, although `f⁻¹(p) = ℙ¹`. The excess normal bundle is `f^*T_pℙ¹`, which is trivial,
  so `excess_intersection` gives `c_1(O) ∩ [ℙ¹] = 0`. This agrees with `f^*[q] = 0` for `q ≠ p`,
  since `[p] = [q]`.
- For the inclusion `j_1 : A¹ → L` of the first chart, the
  graph `γ_{j_1} : A¹ → A¹ × L` is not closed: its closure contains `(0, 0₂)`. So
  the graph pullback along `j_1` needs the extended Gysin map. It is restriction to the chart. On
  cycles it sends `[L]` to `[A¹]`, `[0₁]` to `[0]` and `[0₂]` to `0`.

### 5.7 Coherent and perfect classes: `K_0`, `G_0` and the K-theoretic pushforward

Define *Chow.K0 X* and *Chow.G0 X* by specialization of
[GrothendieckEulerForms](../GrothendieckEulerForms/README.md) Layer 2's exact Grothendieck group,
using the induced exact structures on the extension-closed full subcategories of finite locally
free and finitely presented module sheaves, respectively. Use AlgebraicVectorBundles L0B's
`FiniteLocallyFreeSheaf X` and the native finitely presented sheaf carrier; on Noetherian `X`
the latter is the abelian category of coherent sheaves. Conflations are exactly the ambient
short exact sequences with terms in the chosen subcategory. The exact structures
*Chow.finitelyPresentedExact* and *Chow.finiteLocallyFreeExact* specialize
`TauCeti.ExactStructure.abelian` via `ExactStructure.fullSubcategory`, whose extension-closure,
zero and binary-product hypotheses are proved here; `K0` and `G0` are `TauCeti.ExactK0` of these
structures, with no second quotient presentation.
Compare the Noetherian `G0` specialization with the owner's abelian-category construction,
identifying sheaf classes and exact-sequence relations. Consume GrothendieckEulerForms Layer 3
for finite-resolution comparison, with the finite locally free resolutions built here under
the regularity and resolution-property hypotheses below. The geometric API here gives `K0`
a commutative ring under `⊗`, with `[O_X]=1`, and `G0` a `K0`-module. API: *K0.pullback* (`f^* : K_0(Y) → K_0(X)`, a ring map), *K0.rank*,
*K0.det* (the determinant homomorphism to the additive form of `Pic(X)`, using Tau Ceti's
`LineBundleClass X`, taking a line-bundle generator to its isomorphism class), *K0.toG0* (the natural map `[E] ↦ [E]` on a Noetherian `X`), *G0.additivity* (short
exact sequences), *Chow.kPushforward* (`f_! [F] := Σ (−1)^i [R^i f_* F]` for `f` proper with
Noetherian target, well defined by additivity and the finiteness of `R^i f_*` (§2.6), with
`(g f)_! = g_! f_!` by the Leray spectral sequence (§2.2); the higher direct images are coherent,
not assumed locally free, and a torsion coherent sheaf is a valid input), *G0.projection_formula*
(`f_!(f^* a · b) = a · f_! b` for `a ∈ K_0(Y)`), *G0.localization_sequence* (`G_0(Z) → G_0(X) →
G_0(U) → 0`), *G0.flat_pullback*. Define *Chow.HasResolutionProperty X*: every finitely presented
module is a quotient of a finite locally free one, and prove `resolutionProperty_of_quasiProjective`
(for `X` quasi-projective over `k`, from §2.6's `ample_serre_vanishing`). Prove
*K0.toG0_bijective*: for `X` Noetherian, regular (§4.13) and with the resolution property, every
coherent sheaf has a finite resolution by finite locally free sheaves (it is perfect, Stacks, Lemma
36.11.8 (0FDC), so it is a bounded complex of finite locally free sheaves, Lemma 36.37.2 (0F8F)), and
`K_0(X) → G_0(X)` is an isomorphism (Lemmas 36.38.4 (0FDI), 36.38.5 (0FDJ)); hence for `f : X → Y` proper
between smooth quasi-projective varieties, `f_! : K_0(X) → K_0(Y)` is defined by transport, and for
`E` locally free `f_! [E] = Σ (−1)^i [R^i f_* E]` lands in `K_0(Y)` through that isomorphism, not in
the locally free sheaves themselves (SGA 6, Exposé 0, Appendice; Fulton 1998, §15.1, Example
15.1.8). Prove *K0.toG0_not_injective_of_det*: for Noetherian `X`, a class `a ∈ K_0(X)` with
`K0.toG0(a) = 0` and nontrivial determinant proves this map is not injective (the determinant
homomorphism of Fulton 1998, §15.1). Define `chernCharacter : K_0(X) → A(X)_ℚ` for `X` smooth of finite pure dimension (a ring map, by the splitting
principle, §5.4). For arbitrary smooth schemes locally of finite type use the degreewise
`chernCharacterOp` of §5.4. Define `chernClass_coherent` for coherent sheaves on smooth quasi-projective `X` as
`c(F) := c(Σ (−1)^i [E_i])` for a locally free resolution, independent of the resolution by
*K0.toG0_bijective* (Fulton 1998, §15.1, Example 15.1.5). *Needs:* §2.2, §2.6, §4.13, §5.4;
AlgebraicVectorBundles L0B; Tau Ceti `FinitelyPresentedSheaf`; JacobianChallenge Layer C (coherence
of proper higher direct images, Stacks 02O5); StableReduction Layer 2;
GrothendieckEulerForms Layers 2–3 (`TauCeti.ExactK0` and finite-resolution comparison).

**Checks.**
- `K_0(Spec k) = ℤ` by rank; `K_0(ℙ¹) = ℤ²` with basis `[O]`,
  `[O(−1)]`.
- Take the split irreducible cubic `C : y²z = x²(x + z)` over `ℂ`, with node
  `q`, normalization `ν : ℙ¹ → C` and the two points over `q`. For `λ ∈ ℂˣ`, `λ ≠ 1`, glue the
  fibres of `O_{ℙ¹}` at those points by `λ` to obtain `L_λ`. It is nontrivial: automorphisms of
  `O_{ℙ¹}` are constant scalars and cannot change `λ` (Stacks, Lemma 53.15.5 (0C1M)). The
  normalization sequences
  `0 → O_C → ν_*O_{ℙ¹} → k(q) → 0` and
  `0 → L_λ → ν_*O_{ℙ¹} → k(q) → 0` give `[L_λ] = [O_C]` in `G_0(C)`. In `K_0(C)` the
  difference has determinant `L_λ ≠ O_C`; it is a nonzero kernel class, so *K0.toG0* is not
  injective and not an isomorphism.
- For `a` over `q` and `b` over a smooth point `p`,
  `[k(a)] = [k(b)]` in `G_0(ℙ¹)` by the rational-point divisor sequences. Finite pushforward
  gives `[k(q)] = [k(p)] = [O_C] − [O_C(−p)]` in `G_0(C)`, so the node's skyscraper class is
  in the image of *K0.toG0*.
- The completed local ring at the node is `ℂ[[u,v]]/(uv)`.
  Its residue field has a minimal free resolution starting with `(u v)` and continuing with
  alternating `diag(v,u)` and `diag(u,v)`. This infinite minimal tail precludes finite projective
  dimension, in agreement with Stacks, Proposition 10.110.5 (00OC). Faithfully flat completion
  thus rules out a finite locally free resolution of the skyscraper on `C`, despite the
  preceding class equality.
- On a smooth curve the skyscraper at a point is `[O] − [O(−P)]` in
  `K_0`, and its Chern character does not depend on the resolution.
- For `f : ℙ¹ → Spec k`, `f_! [O(n)] = n + 1` in `K_0(Spec k) = ℤ`.
- On a smooth scheme of finite pure dimension, `ch(L) = e^{c_1(L)}`.
- On `X=⨿_{n≥0} ℙⁿ_k`, with `L|_{ℙⁿ}=O(1)`,
  each degree `ch_i(L)` is nonzero on some component. These degreewise classes do not give an
  element of the uncompleted direct sum over all degrees.
- glue two copies of `A²_k` away from the origin.
  For any vector bundle, its restrictions `E₁,E₂` to the two planes are identified on
  the punctured plane. Their finite locally free Hom sheaves have depth two at the origin;
  §0.6's coherent Hartogs extends the identification and its inverse to the whole plane.
  The compositions are identity by the same uniqueness. A morphism to the coherent ideal
  of only the first origin is, on that plane, a morphism `E₁ → (x,y) ⊂ O`.
  Transport it through the extended identification. Hartogs uniqueness for `E₂^∨` forces
  the morphism on the second plane to have image in `(x,y)` as well. It cannot surject
  onto the stalk `O` at the second origin, so this ideal is no quotient of any vector bundle.
  This regular Noetherian scheme fails the resolution property (Thomason–Trobaugh,
  *Higher algebraic K-theory of schemes and of derived categories*, Exercise 8.6;
  [Hoyois, Algebraic K-theory, Lecture 21](https://hoyois.app.uni-regensburg.de/SS20/ktheory/lect21.pdf)).
- `Spec A` has the resolution property for every ring `A`: a finitely
  presented module is `M~` with `M` a finitely presented `A`-module, a quotient of some `A^n`.
- The empty scheme has the resolution property, every module on it
  being zero.
- `ℙ¹_k`, which is not affine, has the resolution property:
  a finitely presented `F` is a quotient of `O(−n)^m` for `n ≫ 0` (the case of
  `resolutionProperty_of_quasiProjective`).

*Lean:* nothing of this subsection. The exact structures need the extension closure of the
finitely presented and of the finite locally free module sheaves, which the pinned libraries do
not prove, so *Chow.K0*, *Chow.G0*, *Chow.K0.toG0*, *Chow.K0.det*, *Chow.K0.toG0_bijective* and
*Chow.K0.toG0_not_injective_of_det* are specified in this README only, as is
*Chow.HasResolutionProperty*.

**Chow blow-up decomposition — `chow_blowup_formula`.**
For smooth quasi-projective `Y` over `k` and a smooth closed centre `i:X↪Y` of constant
positive codimension `d`, let `p:Bl_X Y→Y`, `j:E↪Bl_X Y`, `q:E→X`, and
`ξ=c₁(O_E(1))`. Construct the isomorphism
`CH_k(Y) ⊕ ⨁_{i=1}^{d−1} CH_{k−i}(X) ≃ CH_k(Bl_X Y)` sending
`(α,(β_i))` to `p^*α + Σ_i j_*(ξ^(d−1−i) ∩ q^*β_i)`.
Here `p^*` is §5.6's pullback between smooth schemes, not flat pullback;
`q^*` is flat of relative dimension `d−1`. The first inverse component is `p_*`;
extract the exceptional components by the projective bundle decomposition of `j^*`
with `j^*j_*=-ξ`, subtracting components in descending powers of `ξ`.
Prove these maps are inverse, using localization, the excess formula and the
projective bundle relation. Source: Fulton 1998, Theorem 6.7, combined with
§3.3's projective bundle formula. *Needs:* §§5.2–5.6; StableReduction Layer 4's blow-up.

**Checks.**
- For `d=1` the exceptional sum is empty and blowing up a Cartier divisor is an
  isomorphism; the map is `p^*` with inverse `p_*`.
- Blowing up a rational point of `ℙ²` gives `CH₁=ℤ·H ⊕ ℤ·E` and
  `E²=−1`; the exceptional generator is exactly `j_*[E]`.
- Blowing up a rational point of `ℙ³` adds one `ℤ` in each of dimensions one and two;
  its exceptional terms are `j_*(ξ∩[ℙ²])` and `j_*[ℙ²]`, respectively.

### 5.8 Grothendieck–Riemann–Roch and Hirzebruch–Riemann–Roch

Prove `grothendieck_riemann_roch`: for `f : X → Y` projective between smooth quasi-projective
varieties over `k` and `α ∈ K_0(X)`, `ch(f_! α) · td(T_Y) = f_*(ch(α) · td(T_X))` in `A(Y)_ℚ`, with
`f_!` the K-theoretic pushforward of §5.7, `ch` and `td` the Chern character and Todd class of
§5.4 (through the splitting principle and `K_0(X) = G_0(X)`), and `f_*` the proper pushforward of
§5.2 on `A(Y)_ℚ`; proof halves: projective bundles `ℙ^n_Y → Y` and closed immersions through
deformation to the normal cone (§5.5) and §5.7's `chow_blowup_formula` (Fulton 1998, Theorem 15.2, §15.2;
Stacks, Section 42.66 (02UO), states the case of a proper smooth `f` and a locally free `E` whose
higher direct images are locally free, with the relative tangent bundle `T_{X/Y}`). Prove `hirzebruch_riemann_roch`: for `X` smooth projective of dimension
`n` and `E` locally free, `χ(X, E) = deg (ch(E) · td(T_X))_n` (Fulton 1998, Corollary 15.2.1), and
its instances: Riemann–Roch for curves (§3.3) and for surfaces (§5.10). Hypotheses: `X`, `Y` smooth
quasi-projective; `f` projective; `ℚ`-coefficients. *Needs:* §2.2, §2.6, §4.11, §5.2, §5.4, §5.5,
§5.7, including `chow_blowup_formula`; StableReduction Layers 2, 4.

**Checks.**
- For `X → Spec k` and `E` locally free, GRR is HRR.
- `χ(E) = deg E + r(1 − g)` on a curve (§3.3).
- `χ(ℙ^n, O(d)) = binom(n + d, n)`.
- For a smooth divisor `i : D → X`, `ch(i_* O_D) = 1 − e^{−[D]}`.

### 5.9 Surfaces: the relative intersection pairing and the comparison with arithmetic surfaces

**Surface pairing.** *surface_pairing*
Provides the divisor/curve intersection on a smooth projective surface over any field, in every
characteristic, as the degree of the restricted line bundle, together with the local-length and
arithmetic formulas below.

Define `Chow.intersectionNumber k S L M := χ(O_S) − χ(L⁻¹) − χ(M⁻¹) + χ(L⁻¹ ⊗ M⁻¹) ∈ ℤ` for
invertible sheaves `L`, `M` on a scheme `S` over a field `k`, with Tau Ceti's
`InvertibleSheaf.dual` and `InvertibleSheaf.tensorProduct`
(`TauCeti/AlgebraicGeometry/LineBundle/Dual.lean:44`, `LineBundle/TensorProduct.lean:65`) and
`χ = Σ_{i<3} (−1)^i dim_k H^i`, Tau Ceti's `Scheme.Modules.eulerCharBelow k S _ 3`; for divisors
`C`, `D` it is read on `O(C)`, `O(D)` through `Pic(S)` (§5.3), and `L · M` abbreviates it. For `S`
proper over `k` of dimension at most two, `H^i` of a coherent sheaf is finite-dimensional
(§2.6) and vanishes for `i ≥ 3` (Stacks, Proposition 20.20.7 (02UZ)), so the sum is the Euler
characteristic; `(n₁, n₂) ↦ χ(S, L^{⊗n₁} ⊗ M^{⊗n₂})` is a numerical polynomial of total degree at
most two (Lemma 33.45.1 (0BEM)), and the alternating sum is its second mixed difference at the
origin, which is the coefficient of `n₁n₂`: Stacks' intersection number `(L · M · S)`
(Definition 33.45.3 (0BEP); Hartshorne 1977, V.1, Exercise 1.1). For `S` smooth projective over
`k`, prove that it equals `deg(c_1(L) ∩ c_1(M) ∩ [S])` (Stacks, Lemma 42.41.4 (0BFI)) and that it
is the unique symmetric bilinear form on `Pic(S)` with `C · D = Σ_{P ∈ C ∩ D} [κ(P) : k]` for transversal smooth curves, and `C · D = Σ_P [κ(P) : k] · length O_{S,P}/(f, g)` for curves without common components (Hartshorne 1977, V.1, Theorem 1.1).
For integral `C`, prove that `C · D` is §3.3's residue-weighted Euler degree
`deg_C(O(D)|_C)`, over every field and in every characteristic (Hartshorne 1977, V.1,
Proposition 1.4, stated there over an algebraically closed field; the weights `[κ(P) : k]` carry the
general case). It equals the degree of the pullback of `O(D)` to the normalization of `C`, by
§3.3's `vectorBundleDegree_pullback` for the birational normalization map.
For a regular locally Noetherian scheme `S` of dimension two, proper and flat over a field
or a Dedekind scheme `B`, first take **effective Cartier divisors** `C, D` with finite
intersection and no common component. Their intersection function on the closed points of `B`
is
`b ↦ Σ_{P ∈ C ∩ D, P ↦ b} [κ(P) : κ(b)] · length_{O_{S,P}}(O_{S,P}/(f_P, g_P))`,
where `f_P, g_P` are local equations in the local ring. For signed Cartier divisors with no
common component and finite intersection of their supports, write their associated Weil
divisors as `C = Σ_i a_i C_i`, `D = Σ_j d_j D_j`, and extend this function as
`Σ_{i,j} a_i d_j (C_i · D_j)`. Regularity makes each integral component Cartier; the integer
coefficients retain signs, while lengths are used only for effective components
(Hartshorne 1977, V.1, Theorem 1.1; Liu 2002, §9.1, Definition 9.1.14).

For a Dedekind base, consume StableReduction Layer 4's intersection with a vertical divisor:
for an integral component `E` over a closed point `b` and any Cartier divisor `D`, its value
at `b` is `deg_{κ(b)}(O_S(D)|_E) = χ_{κ(b)}(E, O_S(D)|_E) − χ_{κ(b)}(E, O_E)`,
and it is zero away from `b`. Here `E` is proper over `κ(b)` and §3.3 supplies Euler degree;
when `H⁰(E, O_E) = κ_E` is larger than `κ(b)`, this is `[κ_E : κ(b)]` times the degree
over `κ_E`. Extend by integer linearity in the vertical divisor. This includes common
components and self-intersections; it does not require an effective moving representative
inside the fibre (Stacks, Lemma 55.9.6 (0C64), formula (55.9.6.1) (0C65); Liu 2002,
§9.1, Proposition 9.1.21).

The relative comparison API is:

- Prove that the effective local-length formula is independent of the chosen local equations
  and additive in each effective divisor wherever the intersections are finite; its signed
  extension is symmetric and additive whenever all terms are defined. The same length is
  used over a field and over a Dedekind base, with the residue weight over the image point.
- Prove that the signed length formula agrees with the degree construction whenever one
  divisor is vertical and the supports have no common component. On vertical divisors the
  degree construction is a symmetric bilinear pairing with no proper-intersection restriction
  (Stacks, Lemma 55.9.6 (0C64), proof using the zero divisor of the restricted section).
- For a smooth projective surface over a field, identify the signed proper-intersection
  formula with the surface pairing above; use that pairing for arbitrary divisor classes,
  including self-intersections (Hartshorne 1977, V.1, Proposition 1.4).
- Over a DVR identify the vertical pairing with StableReduction Layer 4's pairing. For a
  special fibre `F = Σ_i m_i E_i`, prove `F · E_j = 0` and negative semidefiniteness of the
  component matrix: off-diagonal entries are nonnegative and the vector of positive
  multiplicities is in its kernel. This also treats disconnected fibres componentwise;
  no one-dimensional-kernel claim is made without connectedness (Stacks, Lemmas 55.2.3
  (0C5X) and 55.9.7 (0C66)).

*Needs:* §3.3 for Euler degree and residue weights; §5.3 and §5.6 for the field surface
comparison; StableReduction Layer 4 for arithmetic intersections and blow-ups; Tau Ceti
`length_quotient_span_pair_comm`, `SchemeWeilDivisor.relativeDegree_principalDivisor`.

**Checks.**
- Two distinct lines in `ℙ²_k` have `L · L' = 1` and `L² = 1`, whereas `(-L) · L' = -1`.
  Replacing a signed divisor by its support would incorrectly give `1` in the last computation.
- A conic and a tangent line have intersection `2`: locally the quotient is `k[t]/(t²)`,
  of length two, although their set-theoretic intersection has only one point.
- Over `ℝ`, the conic `x² + y² = z²` and the line `z = 0` meet at one closed point with
  residue field `ℂ`, contributing `2 · 1 = 2`, not `1`.
- Blow up `ℙ¹_R` at a rational special-fibre point, for any DVR `R`. The exceptional curve
  `E ≅ ℙ¹_κ` has `O(E)|_E ≅ O(-1)`, so `E² = χ(O(-1)) − χ(O) = 0 − 1 = -1`.
  The strict transform `C ≅ ℙ¹_κ` meets `E` once transversally, so `E · C = 1`;
  `F = E + C` has trivial associated line bundle, giving `C² = -1` and matrix
  `[[-1,1],[1,-1]]`. It sends `(1,1)` to `(0,0)` and has value `-(a-b)²` on `(a,b)`.
  Thus a nonnegative-length definition of self-intersection would fail.
- The trivial line bundle has degree zero on every vertical component. Inverting a line
  bundle negates its degree: on the exceptional curve above, `O(-E)|_E ≅ O(1)` gives
  `χ(O(1)) − χ(O) = 2 − 1 = 1`, the negative of `E²`.
- On `ℙ¹ × ℙ¹`, with `χ(O(a, b)) = (a + 1)(b + 1)`, the Euler-characteristic form gives
  `O(a, b) · O(c, d) = 1 − (1 − a)(1 − b) − (1 − c)(1 − d) + (1 − a − c)(1 − b − d) = ad + bc`; so
  `O(1, 0) · O(0, 1) = 1`, `O(1, 0)² = 0` and `O(1, 1)² = 2`. On `ℙ²`, `O(1)² = χ(O) − 2χ(O(−1)) +
  χ(O(−2)) = 1 − 0 + 0 = 1`, two lines meeting once.
- The `H²` term is needed: `χ(O(−2, −2)) = 1` on `ℙ¹ × ℙ¹` comes from `H² ≅ H⁰(O)^∨`, so truncating
  `χ` at `H¹` (the curve formula `eulerCharBelow k S _ 2`) gives `O(1, 1)² = 1 − 0 − 0 + 0 = 1`
  instead of `2`. A degree-type formula `χ(L ⊗ M) − χ(O)` gives `3` for `O(1, 0)`, `O(0, 1)`
  instead of `1`.
- Agreement with Tau Ceti's `LineBundleClass.intersectionNumber` (the Euler-characteristic degree
  of a class restricted to a curve `ι : C → S`): for `S` proper over `k` of dimension two and an
  effective Cartier divisor `C` on `S`, `O(C) · M = deg(M|_C)` (Stacks, Lemma 33.45.8 (0BEU)).
  For a conic `C ⊂ ℙ²` and `M = O(1)`, `O(2) · O(1) = 2` and
  `deg(O(1)|_C) = χ(O_{ℙ¹}(2)) − χ(O_{ℙ¹}) = 3 − 1 = 2`.

*Lean:* `Chow.intersectionNumber` (the Euler-characteristic form on Tau Ceti's invertible
sheaves). Its comparison with `c_1 ∩ c_1 ∩ [S]`, the local-length formula and the relative
pairing over a Dedekind base are specified in this README only.

### 5.10 Adjunction, Riemann–Roch on surfaces, Noether's formula, numerical equivalence, Hodge index

For `S` smooth projective over an algebraically closed field `k` with canonical class `K` (the
class of `Ω²_S`, `ω_S` of §2.20): prove `adjunction`: `2p_a(C) − 2 = C · (C + K)` for an integral
curve `C ⊆ S` with `p_a` its arithmetic genus (Hartshorne 1977, V.1, Proposition 1.5 for smooth `C`,
Exercise 1.3 for the `p_a` form); `surface_riemann_roch`: `χ(O(D)) = ½ D · (D − K) + χ(O_S)` with
Serre duality `h²(D) = h⁰(K − D)` from §2.20 (Hartshorne 1977, V.1, Theorem 1.6, Remark 1.6.1); and
**Noether's formula** in the form `12 χ(O_S) = K² + deg c_2(T_S)` with `c_2(T_S)` the second Chern
class of §5.4, an instance of Hirzebruch–Riemann–Roch (§5.8) for `E = O_S` (Fulton 1998, §15.2,
Example 15.2.2); the identification of `deg c_2(T_S)` with the ℓ-adic Euler characteristic `Σ (−1)^i
dim H^i(S, ℚ_ℓ)` is a downstream étale Gauss–Bonnet comparison, for a smooth proper surface over algebraically closed `k`
and `ℓ` invertible in `k`. Noether's algebraic formula here uses §5.8 independently of this
étale comparison.

**Numerical equivalence.** *Chow.NumericallyEquivalent* / *Num*
Provides one numerical divisor quotient and its induced pairing for smooth projective surfaces
`S` over algebraically closed fields of any characteristic (Fulton 1998, §19.1).
This subsection owns *Chow.NumericallyEquivalent*, `D ≡ D'` iff `D · C = D' · C` for every `C`, on
`Pic(S)`, and
`Num S := Pic(S)/≡`, with the descended pairing. Testing on all divisor classes agrees with
testing on integral curves, since on a smooth surface these curves are Cartier divisors and
generate the divisor group. The definitions do not depend on characteristic, and both
`hodge_index` and `hodge_index_signature` use this single carrier.

**Numerical Néron–Severi finiteness.** *Num.free_finiteRank*
Provides finite generation of the numerical divisor group and finite-dimensionality of its real
span, over algebraically closed fields of every characteristic.

Prove torsion-freeness of `Num S`: if `nD ≡ 0` with `n ≠ 0`, cancel `n` in each integer
intersection number to obtain `D ≡ 0`.
Prove finite generation for smooth projective surfaces over algebraically closed fields of every
characteristic (the Néron–Severi theorem, Lang–Néron 1959, as cited in Hartshorne 1977,
V, the note to Exercise 1.7; `Num S` is a quotient of the Néron–Severi group).
Combine this with torsion-freeness to obtain `Num.free_finiteRank`: `Num S` is free abelian of
finite rank, the Picard number `ρ`; `hodge_index` does not use this finiteness input.

Prove `hodge_index`: for invertible sheaves `H` and `D` on `S` (smooth projective and integral over
the algebraically closed `k`) with `H² > 0` and `D · H = 0`, `D² ≤ 0`, with equality iff `D ≡ 0`;
the pairing is §5.9's `Chow.intersectionNumber`. Hence the form is negative semidefinite on the
real span of any finite set of classes orthogonal to `H`, and negative definite on its image in
`Num S ⊗ ℝ`. An ample `H` has `H² > 0` (Stacks, Lemma 33.45.9 (0BEV)), so this contains
Hartshorne's form with `H` ample (Hartshorne 1977, V.1, Theorem 1.9). Conversely the form with
`H² > 0` follows from the ample one, applied to an ample `A` on `S` (which projectivity provides).
If `D · H = 0` and `D² > 0`: the ample form applied to `H` gives `H · A ≠ 0`, and
`E = (D · A)H − (H · A)D` has `E · A = 0` and `E² = (D · A)²H² + (H · A)²D² > 0`, which the ample
form excludes. If `D² = 0` and `D · M ≠ 0` for some `M`: `M' = H²M − (M · H)H` has `M' · H = 0` and
`D · M' = H²(D · M) ≠ 0`, and for an integer `t` with the sign of `D · M'` and `|t|` large,
`(tD + M') · H = 0` while `(tD + M')² = 2t(D · M') + M'² > 0`, contradicting the first part. This is
the hyperplane form of the signature in Hartshorne's Remark 1.9.1. Prove
`hodge_index_signature`, which takes `Num.free_finiteRank` as an
input: on `Num S ⊗ ℝ` the intersection form has signature `(1, ρ − 1)`. Proof inputs:
`surface_riemann_roch` with Serre duality, giving `h⁰(nD) + h⁰(K − nD) ≥ ½ n² D² + O(n)`, and the
ample-section estimate of Lemma 1.7 controlling the duality term `H⁰(K − nD)`.
For `D · H = 0`, `(K − nD) · H = K · H` is constant, so growing `n` does not
justify a vanishing claim (Hartshorne 1977, V.1, Lemma 1.7, Corollary 1.8, Theorem 1.9); the Hodge
inequality `(D · H)² ≥ D² H²` for `H` ample follows (Exercise 1.9). *Needs:* for the statement,
§5.9's `Chow.intersectionNumber` and Tau Ceti's `Scheme.IsProjectiveOver` (§4.19), with Mathlib's
`SmoothOfRelativeDimension` and `IsIntegral`; for the route, `surface_riemann_roch` with Serre
duality (§2.20) and an ample class from the projective embedding (StableReduction Layer 2).

**Nakai–Moishezon.** *nakai_moishezon*
Provides the Nakai–Moishezon ampleness criterion on smooth projective surfaces over algebraically
closed fields of every characteristic.

Prove `nakai_moishezon`: a divisor `D` on `S` is ample iff `D² > 0` and `D · C > 0` for every
integral curve `C ⊆ S` (Hartshorne 1977, V.1, Theorem 1.10; Kleiman 1966), with ampleness
StableReduction Layer 2's notion ("some power is very ample"); it is not an input to
`hodge_index`. *Needs:* §2.20, §3.3,
§5.4, §5.8, §5.9; StableReduction Layer 2.

**Checks.**
- A smooth plane curve of degree `d` has genus `(d − 1)(d − 2)/2`.
- On `ℙ¹ × ℙ¹`, `χ(O(a, b)) = (a + 1)(b + 1)`.
- `12 · 1 = 8 + 4`; `12 · 1 = 9 + 3`.
- `Num ℙ² = ℤ`, generated by a line `L` with `L² = 1`. For an elliptic curve `E` over `k̄`,
  `Num(E × E)` has rank `2 + rank End(E)`: `3` when `End(E) = ℤ`, `4` when `End(E)` is an order
  in an imaginary quadratic field, and `6` for a supersingular curve, whose `End(E)` is an order
  in a quaternion algebra; `Num ≠ Pic`, since `Pic⁰(E × E) ≠ 0`. Rank `3` occurs in every
  characteristic: in characteristic `p` an endomorphism outside `ℤ` forces `j(E) ∈ 𝔽̄_p` (by
  Deuring's lifting theorem `(E, α)` lifts to a curve with complex multiplication in
  characteristic zero, whose `j` is a root of a monic integral class polynomial), so for `p` odd
  the Legendre curve `y² = x(x − 1)(x − t)` over an algebraic closure of `𝔽_p(t)`, with
  `j = 2⁸(t² − t + 1)³/(t²(t − 1)²)` transcendental over `𝔽_p`, has `End(E) = ℤ` and rank `3`. An
  ordinary curve in characteristic `p` has rank `4` exactly when `j(E) ∈ 𝔽̄_p`: `y² = x³ + x` over
  `𝔽̄_p` has `j = 1728`, rank `4` for `p ≡ 1 mod 4` (ordinary, `End(E) ⊇ ℤ[i]`) and rank `6` for
  `p ≡ 3 mod 4` (supersingular).
- On `ℙ¹ × ℙ¹`, in every characteristic, `O(a, b)` is ample iff `a, b > 0`: the two fibre classes
  give `O(a, b) · O(1, 0) = b` and `O(a, b) · O(0, 1) = a`, and `O(a, b)² = 2ab`.
- `D = (1, −1)` has `D · H = 0` for `H = (1, 1)` and `D² = −2 < 0`.
- A numerically trivial class gives equality `D² = 0` although it
  need not be trivial in `Pic`.
- `−H` for `H` ample has `(−H)² > 0` and `(−H) · C < 0` for every integral curve `C`, so the
  curve condition of `nakai_moishezon` is needed in every characteristic.
- On `ℙ¹ × ℙ¹`, `Num` is free on the two fibre classes with intersection matrix
  `[[0,1],[1,0]]`, of eigenvalues `1` and `−1`: signature `(1, 1) = (1, ρ − 1)` with `ρ = 2`, as
  `hodge_index_signature` states, over `ℤ`, `ℚ` and `ℝ` alike.
- A numerically trivial class has numerically
  trivial inverse, whereas any nonzero pairing detects failure of numerical triviality
  (Fulton, §19.1). Together with the vanishing of all intersections of a principal divisor, these
  test numerical equivalence.
- `hodge_index` needs `H² > 0`, not `H² ≥ 0`: on `ℙ¹ × ℙ¹` the fibre class `H = O(1, 0)` has
  `H² = 0`, and `D = O(1, 0)` has `D · H = 0` and `D² = 0` but `D · O(0, 1) = 1`, so `D ≢ 0`. With
  `H² < 0` the inequality fails: `H = O(1, −1)` has `H² = −2`, and `D = O(1, 1)` has
  `D · H = 1 − 1 = 0` and `D² = 2 > 0`.
- `hodge_index` needs `S` integral (connected): on `S = ℙ² ⊔ ℙ²`, where `χ` and the pairing add
  over the two components, `H = (O(1), O(1))` has `H² = 2`, and `D = (O(1), O(−1))` has
  `D · H = 1 − 1 = 0` and `D² = 1 + 1 = 2 > 0`.
- `hodge_index` covers classes with `H² > 0` that are not ample. On the blow-up of `ℙ²` at a point,
  with `Pic = ℤL ⊕ ℤE`, `L² = 1`, `E² = −1` and `L · E = 0`, the class `H = 2L + E` has `H² = 3` but
  `H · E = −1`, so it is not ample; `D = L + 2E` has `D · H = 2 − 2 = 0` and `D² = 1 − 4 = −3 < 0`,
  as the theorem says.

*Lean:* `hodge_index`, with `S` projective in the sense of Tau Ceti's `Scheme.IsProjectiveOver k`,
smooth of relative dimension two and integral, and `D ≡ 0` written as `∀ M, D · M = 0`. Adjunction,
surface Riemann–Roch, Noether's formula, `Num S`, `hodge_index_signature` and Nakai–Moishezon are
specified in this README only.

### 5.11 The Weil bound via surfaces

Prove `weil_bound_via_surfaces`: for `C` a smooth projective geometrically irreducible curve of
genus `g` over `𝔽_q`, with `C̄ = C ×_{𝔽_q} 𝔽̄_q`, `S = C̄ × C̄`, `Γ ⊆ S` the graph of the `q`-power
Frobenius `F : C̄ → C̄` (the `q`-power Frobenius of §0.29, base-changed from `C/𝔽_q` so it fixes algebraic-closure scalars), `Δ` the
diagonal, and for a point `P ∈
C̄(𝔽̄_q)` the fibres `F_1 := {P} × C̄` and `F_2 := C̄ × {P}`: (i) `Γ · F_1 = 1` (one point `(P,
F(P))`), `Γ · F_2 = q` (the fibre of `F` over `P` has degree `q`, inseparable), `Δ · F_1 = Δ · F_2 =
1`, `F_1² = F_2² = 0`, `F_1 · F_2 = 1`; (ii) `Δ² = 2 − 2g` and `Γ² = q(2 − 2g)`, both by adjunction
(§5.10) on `S` with `K_S = pr_1^* K_C + pr_2^* K_C`: `Δ ≅ C̄` and `Γ ≅ C̄` (the image of `(1, F)`),
so `2g − 2 = Δ² + K_S · Δ = Δ² + 2(2g − 2)` and `2g − 2 = Γ² + K_S · Γ = Γ² + (1 + q)(2g − 2)`,
since `pr_1|_Γ` has degree `1` and `pr_2|_Γ = F` has degree `q`; (iii) `Γ · Δ = #C(𝔽_q)`: `Γ` and
`Δ` meet exactly at the points `(P, P)` with `F(P) = P`, the `𝔽_q`-rational points, and the
intersection is transversal at each because `dF = 0` so the tangent spaces of `Γ` and `Δ` are the
horizontal and the diagonal directions (Milne 2024, Definition 11.12, p. 9, and the
Frobenius fixed-point calculation following Example 11.55, p. 38); (iv) put `Γ_0 := Γ − q F_1 − F_2` and `Δ_0 := Δ −
F_1 − F_2`; then `Γ_0 · F_1 = Γ_0 · F_2 = 0`, `Δ_0 · F_1 = Δ_0 · F_2 = 0`, `Γ_0² = Γ² − 2q(Γ · F_1)
− 2(Γ · F_2) + q² F_1² + 2q(F_1 · F_2) + F_2² = q(2 − 2g) − 2q − 2q + 0 + 2q + 0 = −2gq`, `Δ_0² = Δ²
− 2(Δ · F_1) − 2(Δ · F_2) + F_1² + 2(F_1 · F_2) + F_2² = (2 − 2g) − 2 − 2 + 0 + 2 + 0 = −2g`, and
`Γ_0 · Δ_0 = Γ · Δ − Γ · F_1 − Γ · F_2 − q(F_1 · Δ) + q F_1² + q(F_1 · F_2) − F_2 · Δ + F_2 · F_1 +
F_2² = #C(𝔽_q) − 1 − q − q + 0 + q − 1 + 1 + 0 = #C(𝔽_q) − (q + 1)`, the nine terms being expanded with the displayed intersection products; (v) the Hodge index theorem (§5.10)
for the ample class `H := F_1 + F_2`: `Γ_0` and `Δ_0` lie in `H^⊥`, on which the form is negative
semidefinite, so the Cauchy–Schwarz inequality `(Γ_0 · Δ_0)² ≤ Γ_0² Δ_0²` holds, giving `|#C(𝔽_q) −
(q + 1)|² ≤ 4 g² q`, that is `|#C(𝔽_q) − (q + 1)| ≤ 2g √q` (Castelnuovo–Severi); (vi) the degenerate
cases: for `g = 0`, `Γ_0² = Δ_0² = 0` and the inequality reads `#C(𝔽_q) = q + 1`, which is the count
for a conic with a rational point (a genus-zero curve over a finite field has a point by
Wedderburn); for `q = 1` there is no finite field and the statement is empty; the elliptic case `g =
1` is Tau Ceti's `WeierstrassCurve.hasse_bound`, with which the theorem agrees
(`weilBound_eq_hasse`). Hypotheses: `C` smooth projective geometrically irreducible of genus `g`
over `𝔽_q`. The intersection formulas and inequality are those of J. S. Milne, *Algebraic
Geometry*, Chapter 11, *Surfaces* (2024-11-04), Theorem 11.53, Corollary 11.54 and Example 11.55,
p. 37, applied to Frobenius on p. 38. Milne's horizontal `C_1 × {P}` is our `F_2`, and his
vertical `{P} × C_2` is our `F_1`; thus the degrees `q` and `1` must be swapped when translating
his subscripts. The negative signs in `Γ_0² = −2gq` and `Δ_0² = −2g` agree with his nonnegative
equivalence defect. The Weil-conjectures roadmap imports this as
one of its two routes; the curve-cohomological route is a downstream comparison retaining
smooth proper geometric connectedness and invertible `ℓ`. *Needs:* §5.6, §5.9, §5.10, §3.3;
§0.29 (the `q`-power Frobenius and its iterates: the relative `q`-power map after base change from
`𝔽_q`); §3.1 (the genus under the base change to `𝔽̄_q`); Tau Ceti `WeierstrassCurve.hasse_bound`.

**Checks.**
- All products in (i)–(iv) as separate equalities. This geometric
  table needs a construction of `O(Γ)`, `O(Δ)` and the two fibre classes from a curve and its
  relative Frobenius, with Cartier-divisor and degree comparisons, which Tau Ceti's
  `LineBundleClass.intersectionNumber` (the degree of a line-bundle class restricted to a curve
  mapping to the surface, not a pairing of two classes) does not supply. Those constructions are targets of
  §5.6, using the scheme map §0.29 /
  the `q`-power Frobenius of §0.29 after base change from the finite field. Given the table,
  (iv) is a computation with the pairing alone: it fixes the signs `Γ_0² = −2gq`, `Δ_0² = −2g`
  and `Γ_0 · Δ_0 = #C(𝔽_q) − (q + 1)`; it does not assert that arbitrary four line-bundle classes
  come from this geometry.
- At `g = 0`, the inequality `(N − (q + 1))² ≤ 0` forces
  `N = q + 1`; this is the arithmetic edge-case example, conditional on the geometric inequality.
- `g = 0`, `#ℙ¹(𝔽_q) = q + 1`.
- For `g = 1` the bound is `WeierstrassCurve.hasse_bound`.
- At a rational point `(P, P)`, `T Γ = graph(dF) = graph(0)` and
  `T Δ` are complementary in `T_P C̄ ⊕ T_P C̄`.
- The Hermitian curve `y^q + y = x^{q+1}` over `𝔽_{q²}` attains the bound.

*Lean:* `weil_bound` (the inequality `|#C(𝔽_q) − (q + 1)| ≤ 2g√q` for a smooth proper geometrically
integral curve over a finite field, with Tau Ceti's `X.genus k` and the rational points as sections
of the structure map). The intersection-theoretic proof and its tables are specified in this README only.

### 5.12 Bézout's inequality

Prove `bezout_inequality`: for equidimensional closed subschemes `V`, `W ⊆ ℙ^n_k` of degrees `deg
V`, `deg W` (degrees of the top-dimensional cycles), `Σ_Z deg Z ≤ deg V · deg W` over the
irreducible components `Z` of `V ∩ W`, with equality `Σ_Z i(Z; V · W) deg Z = deg V · deg W` when
`dim V + dim W ≥ n` and the intersection is proper (every component has the expected dimension `dim
V + dim W − n`; for `dim V + dim W < n` the intersection may be empty and only the inequality
remains); no smoothness of `V`, `W` and no properness of the intersection is needed for the
inequality, which is the form the height applications use (Fulton 1998, Example 8.4.6, §12.3,
Theorem 12.3, Example 12.3.1). *Needs:* §5.2, §5.3, §5.6.

**Checks.**
- Two plane curves of degrees `d`, `e` with no common component meet in
  at most `de` closed points (the intersection is then finite and every closed point has degree `≥ 1`).
- A line and itself: one component of degree `1 ≤ 1`.
- Two skew lines in `ℙ³` do not meet: `0 ≤ 1`, and no equality is
  asserted since `1 + 1 < 3`.
- The twisted cubic and a plane have scheme-theoretic intersection of length three,
  which need not consist of three distinct points.

### 5.13 Homotopy invariance for vector bundles

This subsection owns `chow_affine_bundle`: for the total space `p : E → X` of a finite locally free
sheaf `E` of constant rank `r` (Tau Ceti's `TauCeti.AlgebraicGeometry.totalSpaceScheme X` applied to
an object of `FiniteLocallyFreeSheaf.FixedRank X r`), `p^* : CH_k(X) → CH_{k+r}(E)` is an
isomorphism. Surjectivity is §5.2's; construct injectivity using the projective completion
`ℙ(E ⊕ 1)` and §5.4's projective bundle theorem (Fulton 1998, Theorem 3.3(a); Stacks, Lemma 42.36.3
(02TY), with the dual convention of this layer). This construction precedes and uses no Gysin map.
§5.5 consumes this isomorphism and identifies its inverse with zero-section Gysin. *Needs:* §5.2
(flat pullback, localization and the surjectivity of `p^*`); §5.4 (`chow_basis`); Tau Ceti
`totalSpaceScheme`, `FiniteLocallyFreeSheaf.FixedRank`.

**Checks.**
- For `pr : X × 𝔸¹ → X`, `pr^*` is the isomorphism `CH_k(X) ≅ CH_{k+1}(X × 𝔸¹)`.

### Examples

`A(ℙ^n) = ℤ[h]/(h^{n+1})`, Bézout in the plane, `C × C` with `Δ² = 2 − 2g`, Noether's formula on
`ℙ²` and `ℙ¹ × ℙ¹`, the Hermitian curve attaining the Weil bound, and `K_0(C) ≠ G_0(C)` for the
nodal cubic.

### Dependencies

Layer 0: §0.2–§0.3 (relative Spec and Proj). Layer 2: §2.2, §2.6 (spectral sequences,
quasi-coherent cohomology), §2.20 (duality on surfaces). Layer 3: §3.3–§3.4. Layer 4: §4.11
(modifications), §4.13 (regular schemes). Mathlib and Tau Ceti as listed; AlgebraicVectorBundles
L0B–L2B; StableReduction Layers 2, 4; JacobianChallenge Layer C (proper coherence, for §5.7);
§0.29 (the `q`-power Frobenius and its iterates; §5.11 uses the finite-field map after base change).

## Downstream consumers

The perfectoid and adic roadmaps import henselian pairs over Tau Ceti's henselization (§§0.12–0.14), the excellence package
(§0.21) and the pro-étale site foundations (§2.17). EtaleCohomologyFoundations §§F.0–F.4 /
`VanishingCycles.constructibleEtale`, `VanishingCycles.etaleTateTwists`,
`VanishingCycles.universalHomeomorphismEtaleEquivalence`,
`VanishingCycles.finiteCoefficientCohomology`, `VanishingCycles.etaleBaseChange`,
`VanishingCycles.etaleProetaleAdicComparison` consume our sites and abelian D⁺ functors
(§§2.1–2.2), coefficient sheaves and Kummer theorem (§§2.9–2.11), universal-homeomorphism geometry
(§§0.23–0.23a) and pro-étale foundations (§2.17), retaining their finite/adic coefficient hypotheses.
FiniteFlatGroupsAndIntegralPadicHodgeTheory
consumes §0.29 for scheme Frobenius and constructs the group-specific Frobenius and Verschiebung.
DerivedModuleAlgebra constructs the full cotangent complex and derived module algebra downstream;
§4.6 here uses Mathlib's two-term complex. EtaleCohomologyFoundations constructs scheme
compactifications, Nagata existence and common refinements downstream.
InverseGaloisAndArithmeticFundamentalGroups §§IG.0.T1–IG.0.T2 /
`VanishingCycles.curveEndomorphismTrace` consumes
§§2.11, 2.16, 5.6 and 5.9 for smooth proper geometrically connected curves and invertible `ℓ`;
`VanishingCycles.etaleTraceFormulaFinite` uses our Noether normalization and dimension geometry.
ComplexComparisonPartII §§C6.3–C6.6 / `artinComparison`, `artinComparisonCompactSupport`,
`relativeArtinComparison`, `adicArtinComparison` consume the generic site/D⁺ foundations with
their finite-type complex, ctf and compact-support separatedness hypotheses.
AlgebraicModuliForArithmeticGeometry imports torsors and their classes (§1.15), algebraic stacks
(§§1.18–1.23), the Picard torsors of curves (§3.6) and projective bundles (§5.4).
NeronModelsAndSemistableAbelianVarieties imports formal functions and algebraization (§§4.9–4.10)
and the semistable alteration theorem (§4.20). NeronModelsAndSemistableAbelianVarietiesPartII §1.9
uses the schemehood of separated locally quasi-finite algebraic spaces over a scheme (§1.9a).
EtaleDualityAndPerverseSheaves imports coherent
duality (§§2.18–2.21) and the pro-étale foundations. AbelianSchemesAndArithmeticModuli imports Chow
groups (§§5.1–5.8) and numerical equivalence of divisors on surfaces (§5.10) in every
characteristic. The Weil-conjectures roadmap imports the Weil bound (§5.11). IntegralHeckeAndGaloisDeterminants imports `Ring.IsJapanese.of_complete_local` and
`Ring.IsNagata.of_complete_local` (§0.20) and `IsAzumaya.exists_etale_matrix_splitting` with its
finite-cover form (§2.22). JacobianChallenge Layer C's Grothendieck Picard construction consumes
`Scheme.Modules.Cohomology.formalFunctionsIso` from §4.9, after its own
proper-cohomology finiteness and coherent-pushforward prerequisites. The same
completion and coherent-cohomology carriers serve both sides. StableReduction and ModularCurves
consume nothing from this roadmap.
WeightedBlowUps §0.3 uses §1.26 (*finiteLocallyFree_quotient_coarse*) for the coarse spaces of
quotients of affine schemes by finite diagonalizable groups, and through it its §§1.3, 2.2, 2.3,
4.5 and 6.3; its §§1.5 and 3.5 use §1.27 (*Stacks.GradedQCohAlg*, *GradedQCohAlg.pullback* and
`O_X[t]`), and through them its §§4.7, 4.8 and 6.5.
QuasicoherentSheavesOnPrestacks §8.4 uses §1.29, the twists of quasi-projective schemes by
torsors, for the fibres of `[X/G] → BG`.

FlatCohomologyOfHenselianAndCompleteRings uses the G-rings of §0.31 in its §2.2; the henselian
lifting of §1.31 and the henselian torsor and `H²` comparisons of §1.32 in its §§1.2 and 2.2;
the algebraization of henselian-invariant finitary functors of §4.23 in its §2.3; torsor
effectivity over adically complete rings (§4.24) in its §1.3; and the punctured `H²` injectivity
of §4.25 in its §2.6. PrismaticCohomologyPartIII §6.36 uses the fppf-local splitting of §2.25 to
show that the coboundary of the Bégueri resolution is fppf-locally surjective, and
FlatCohomologyOfHenselianAndCompleteRings §§1.2 and 1.5 import that resolution.

CrystallineCohomologyPartII §1.5 uses part (i) of the flattening of §4.12a over reduced affine
Noetherian bases with several irreducible components, and AdicCoefficientsAndComparisonsPartII §0.6
takes both parts of §4.12a at their stated generality.

RankGapsOnThickCrosses uses the direct images along affine and finite locally free morphisms of
§0.33 in its §§2.5, 6.2 and 6.3, the diagonal of a universally injective morphism (§0.34) in its
§3.2, Frobenius on line bundles, thickenings and fibres (§0.35) in its §§1.3, 1.4, 4.1, 4.2, 6.2
and 6.3, the étale direct images along integral morphisms and their geometric lifts (§2.27) in its
Conventions and its §§2.5 and 2.8, the Godement cochains on the small étale site (§2.28) in its
§§2.1–2.3, 2.7 and 2.10, the divisor sequences and Euler characteristics along nilpotent ideals
(§2.29) in its §§1.2, 3.2, 5.1, 5.2, 6.3 and 7.2, and the Euler characteristics of generically
bijective maps (§2.30) in its §7.2.

## Scope and ownership

The geometric operations on Chow groups graded by absolute closure dimension
are restricted to schemes locally of finite type over a fixed field, with maps over
that field (§5); the Chow carriers themselves are Tau Ceti's, defined for every locally
Noetherian scheme (§5.1). General bases, including DVRs, need a different grading and are
outside this API. Section 4.6 uses Mathlib's two-term cotangent complex for algebra
lift classes with an existing flat lift. The non-affine Brauer comparison of §2.22 includes
the construction of the gerbe of local splittings.


**This roadmap owns** the shared scheme-, space-, site- and coherent-sheaf foundations that the
pinned libraries lack: the comparisons of Tau Ceti's relative Proj (base change, Veronese, closed
immersions, the finitely generated case), the extension of finite-type, finitely presented and
coherent modules, henselian pairs over Tau Ceti's henselization (the henselization at a point of a
scheme, integral base change, the finite étale equivalence and Elkik's lifting), the unibranch
criteria, the Hartogs characterisation of `(S_2)`, CM- and `(S_n)`-quasi-excellence, the Nagata
theorems beyond Tau Ceti's predicates, the J-2, quasi-excellent and excellent predicates with their
theorems, the perfection of schemes, the
universal-homeomorphism equivalence of small étale sites (§0.23a),
the remaining statements on Tau Ceti's scheme Frobenius (§0.29),
quasi-affine morphisms of schemes (§0.2a), effective descent of quasi-affine morphisms along fpqc
and fppf morphisms, of affine morphisms along fppf morphisms that need not be quasi-compact and of
separated locally quasi-finite morphisms along fppf morphisms, with the descent datum of a sheaf
representable after base change (§1.1a), the schemehood of separated locally quasi-finite algebraic
spaces over a scheme (§1.9a), effective descent along faithfully flat quasi-compact morphisms of
schemes carrying a compatibly descended relatively ample invertible module (§1.28; StableReduction
§2.8 states this descent for étale morphisms, ModularCurves 0E for projective relative curves, and
AlgebraicModuliForArithmeticGeometry §3.5, `ModuliDescent.polarizedDescentComparison`, for proper
schemes of finite presentation along fppf coverings, with comparisons of descended pairs; along
quasi-compact morphisms these are cases of §1.28), the twists by torsors of schemes with a
linearized relatively ample invertible module (§1.29),
the ideal-sheaf comparison API, algebraic spaces beyond Tau Ceti's predicate with their small étale sites,
group algebraic spaces, groupoids, torsors and their classes, categorical and geometric quotient predicates,
projective quotients by finite groups, algebraic stacks, cohomologically affine morphisms of
stacks with linear reductivity of group schemes over a base (§1.22a), moduli spaces, Galois gerbs, the
functoriality of sheaf cohomology on sites, the comparison of the topologies of a scheme with the coefficient sheaves `𝔾_a`, `𝔾_m`, `μ_n`, the
Nisnevich site, the coefficient universe of abelian sheaves on the big fppf site with fppf cohomology and
fppf cohomology with supports (§2.9a), the pro-étale site foundations (replete topoi, w-contractible covers,
left-completeness), coherent Grothendieck duality in the generality of the Stacks Project, the Brauer
group of a scheme, abelian-extension boundaries, equivariant sheaf cohomology, the curve and Picard theory that no curve roadmap
states, formal deformation theory with elementary obstruction theories, adic thickening systems, coherent existence and algebraization of compatible morphisms,
strict transforms, flattening by admissible blow-ups over quasi-compact quasi-separated bases (§4.12a)
and alterations, the moduli stack of stable pointed curves, the operations on Tau
Ceti's Chow groups,
Chern classes, refined Gysin maps, intersection products, a K-theoretic pushforward for
Riemann–Roch, and surfaces. Formal geometry here uses chosen ideals and level-preserving adic thickening
systems. Comparison with the category of topologically locally ringed formal schemes and
independence from ideals of definition are outside this scope. Polarized algebraization of
formal schemes and a category equivalence for polarized systems are also outside this scope. The
character eigenparts of equivariant `O_X`-modules and of their push-forwards to a quotient, the
linearisations of tensor products, ideal sheaves, restrictions and pull-backs that they use, and
the statements on Tau Ceti's module-level carrier `Representation.charEigenspace` that they need
(§2.23a), and the equivariant surjectivity of restriction to finitely many disjoint sections of a
projective scheme over a Noetherian ring (§2.23b) are owned here.

**Owned elsewhere and consumed here.** The following objects have one owner; this roadmap states
comparisons to them and never a second carrier.

- *Sheaves of modules, locally free sheaves, tensor, dual, determinant, symmetric and exterior
  powers, quasi-coherent algebras, relative Spec and its anti-equivalence, graded algebras and the
  symmetric algebra*: Tau Ceti `TauCeti.AlgebraicGeometry.QuasicoherentAlgebra`,
  `CategoryTheory.CommMon.relativeSpec`, `TauCeti.AlgebraicGeometry.relativeSpec`,
  `SheafOfModules.dual`, `SheafOfModules.monoidalClosed`, and
  [AlgebraicVectorBundles](../AlgebraicVectorBundles/README.md) Layers L0A–L2B. A finite locally
  free sheaf of rank `r` is Mathlib's `SheafOfModules.IsLocallyFree` together with
  AlgebraicVectorBundles L0B's rank predicate; the degree theory of Layer 3 and the Chern classes
  of Layer 5 are stated on that predicate. That predicate is Tau Ceti's
  `FiniteLocallyFreeSheaf.isConstantRank X r` (`TauCeti/AlgebraicGeometry/VectorBundle/FixedRank.lean:52`),
  and `Suggested.lean` takes bundles of rank `r` as objects of its full subcategory
  `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank X r` (`:71`). AlgebraicVectorBundles
  leaves projective bundles and Chern classes to successors; they are Layer 5 here.
- *Relative Proj of a finitely generated graded quasi-coherent algebra, projective morphisms,
  relative ampleness, the relative dualising sheaf of a proper flat finitely presented Gorenstein
  curve (contract J-B / SR-2), the curve-family specialisations of coherent higher direct images and
  base change (the general proper-coherence API is JacobianChallenge Layer C), finite
  extensions of discrete valuation rings (`TauCeti.FiniteDVRExtension`), models over a discrete
  valuation ring, nodal local models over a discrete valuation ring, prestable, semistable and
  stable families, blow-ups, admissible blow-ups, strict transforms of closed subschemes along
  blow-ups and intersection numbers on regular arithmetic surfaces, effective étale descent of
  polarised schemes*: [StableReduction](../StableReduction/README.md) Layers 0–4. Layer 0 here
  states relative Proj for an arbitrary graded quasi-coherent algebra with the comparison to
  StableReduction's; Layer 4 states strict transforms along arbitrary modifications with the
  comparison to StableReduction's along blow-ups, and the Noetherian-base nodal local structure with
  the comparison to StableReduction's over a discrete valuation ring.
- *Group objects* (the convention `GrpObj (Over.mk f)` in `Over S`), *finite locally free group
  schemes, finite affine invariant quotients (`TauCeti.AffineInvariantQuotient.quotient` and
  `.projection`), finite étale schemes and Galois sets, effective descent of affine schemes and
  of finite locally free schemes along a faithfully flat morphism, polarised descent of projective
  curves, Weil restriction, the
  relative Grassmannian, the further properties of Tau Ceti's strict henselization and the openness
  of the regular locus of a finite-type
  scheme over an excellent base, the Artinian test algebras `ArtinianTestAlgebra` over `W(k)`,
  coarse schemes of finite quotient problems*: [ModularCurves](../ModularCurves/README.md) Layers
  0B–0G, 4D, 7D and 9D. ModularCurves consumes nothing from this roadmap, and two of these are
  inputs here: 0C's quotient of an affine scheme by an equivalence relation with finite locally free
  projections, which §1.9a uses, and 0E's effective descent of schemes affine over the source of a
  flat surjective quasi-compact morphism, which §1.1a uses. Of the others, §0.10 uses Tau Ceti's
  strict henselization `TauCeti.StrictHenselization.algebra`, §4.14
  states the relative Grassmannian of a locally free sheaf that Quot schemes need, and Tau Ceti
  supplies the finite quotients of affine schemes. Group algebraic spaces here are `GrpObj` in
  `Over h_S`; the comparison functor from group objects in `Over S` is a target of Layer 1.
- *Invertible sheaves and the Picard group (`TauCeti.AlgebraicGeometry.LineBundleClass`, a
  commutative group), coherent cohomology of a proper curve over a field with the genus,
  Riemann–Roch and Serre duality for line bundles, relative cohomology and base change, the Picard
  functor of a curve with a rational point, the Jacobian, Abel–Jacobi, the Picard–Brauer
  obstruction*: [JacobianChallenge](../JacobianChallenge/README.md) Layers A–F. The theorem on
  formal functions used by the Picard construction in its Layer C is owned here in §4.9,
  at `TauCeti/AlgebraicGeometry/Cohomology/FormalFunctions.lean`, with shared API
  `Scheme.Modules.Cohomology.formalFunctionsIso` (a proposed file and name; neither is in the pinned
  libraries). Its coherent higher-direct-image
  and finiteness theorems are inputs to that API; its Picard construction is a consumer.
- *Function fields, places, divisors, `L(D)`, the genus, Riemann–Roch, the different and Hurwitz's
  formula, constant-field extensions, the regular projective model of a function field and the
  anti-equivalence with regular projective curves*: [AlgebraicCurves](../AlgebraicCurves/README.md)
  Layers 0–12. Layer 3 here restates nothing of this; its Riemann–Hurwitz is the scheme form.
  AlgebraicCurves comes later in the merge order and is not an input here: the comparisons of
  Layer 3's scheme forms with its function-field forms (Hurwitz, constant-field extensions, the
  dictionary of its Layer 12) are AlgebraicCurves 12E's.
- *Brauer groups of fields, crossed products and `Br(K) ≅ H²(G_K, K^{s×})`
  (`TauCeti.brauerCohomologyEquiv`), continuous Galois cohomology, Hilbert 90 for fields and Kummer
  theory*: Tau Ceti, [ClassFieldTheory](../ClassFieldTheory/README.md),
  [ProfiniteCohomology](../ProfiniteCohomology/README.md) and
  [QuadraticFormInvariants](../QuadraticFormInvariants/README.md) Layer 7B.
- *Exact categorical Grothendieck groups and resolution comparison*:
  [GrothendieckEulerForms](../GrothendieckEulerForms/README.md) Layers 2–3,
  implemented by `TauCeti.ExactK0`, `TauCeti.ExactK0.lift` and the resolution API.
  Section 5.7 specializes these carriers to sheaves and constructs the geometric operations.

The sites, the coefficient sheaves `𝔾_a`, `𝔾_m`, `μ_n`, Hilbert 90, the Kummer and Artin–Schreier
sequences, `𝔾_m` on curves, Tsen and Brauer groups remain owned here, together with the Galois,
limit, Hochschild–Serre, Gabber and hypercovering theorems for arbitrary abelian sheaves and the
pro-étale site foundations. In particular, §§2.1–2.2 own `Sheaf.derivedPushforward`,
`Sheaf.higherDirectImage` and `leray_spectral_sequence` for generic sites and abelian D⁺ complexes.
Scheme compactifications, Nagata existence and common refinements are constructed downstream
in EtaleCohomologyFoundations. The full cotangent complex, polynomial resolutions, general
square-zero obstruction API and derived module algebra are constructed downstream in
DerivedModuleAlgebra. These are client developments of the foundations here, not inputs to
this roadmap. Section 2.19 constructs coherent upper shriek locally and compares it with
any given open-proper factorization.
Finite-module twists, finite and adic étale comparisons, trace formulas, complex comparison,
Tate modules and étale cycle classes are downstream applications of these foundations;
they are not prerequisites for any target here. Section 2.9 exports `muEtale`, and §2.11
exports its Kummer sequence. The downstream twist owner identifies its degree-one twist
with this sheaf for invertible order.

**Already stated or built elsewhere.** The following are stated by another roadmap or built in the
pinned libraries; each is cited where it lives and is not a target here.

- Quasi-coherent algebras, relative Spec with its universal property, anti-equivalence, pullback and
  base change, symmetric and graded algebras: Tau Ceti `TauCeti.AlgebraicGeometry.RelativeSpec.*`
  (`CategoryTheory.CommMon.relativeSpec`, `relativeSpecToBase`, `isAffineHom_relativeSpecToBase`,
  `isPullback_relativeSpecCover`, `TauCeti.AlgebraicGeometry.relativeSpecAffineIso`) and
  AlgebraicVectorBundles L1A (`pullbackQuasicoherentAlgebra`), L1B (`relativeSpecHomEquiv`,
  `relativeSpecEquiv`, `relativeSpecBaseChangeIso`) and L2A (`GradedQuasicoherentAlgebra`,
  `symmetricAlgebra`, `gradedSymmetricAlgebra`; graded pieces `SheafOfModules.symmetricPower`).
- The henselization of a pair, ind-étale algebras and the elementary permanence of henselian pairs:
  Tau Ceti `TauCeti.Henselization.*` (`TauCeti/RingTheory/Henselization/`): the étale
  neighbourhoods `IsNeighbourhood`, `Neighbourhood`, `neighbourhood_isFiltered`,
  `neighbourhood_essentiallySmall`, the henselization `algebra I` with `extended I`, `stage`, the
  instance `henselian`, the universal property `existsUnique_lift` (with `lift`) and
  `bijective_algebraMap_of_henselianRing` (Stacks 0A02), the local case `existsUnique_isLocalHom`
  (0A03), `algEquivOfHenselianRing` (a henselian pair is its own henselization, `Lift.lean:142`),
  `henselianLocalRing` and `residueField_map_bijective` (along a maximal ideal the henselization is
  a henselian local ring with the same residue field, `Local.lean:60`, `:85`), `map` with `map_id`
  and `map_comp`, `quotient_bijective`, `extended_le_jacobson`,
  `indEtale`, `quotientPowEquiv` and `completionEquiv` (0AGU), `isNoetherianRing` and
  `faithfullyFlat_adicCompletion` (0AGV), `directLimitEquiv` (0A04), `algEquivOfRadicalEq` (0F0L) and
  `quotientBaseChangeEquiv` (the quotient case of 0DYE); ind-étale algebras
  `TauCeti.Algebra.IndEtale` with `of_etale`, `of_equiv`, `flat`, `baseChange`, `localization`
  (`TauCeti/RingTheory/Etale/IndEtale.lean`) and `weaklyEtale` (`Etale/Weakly.lean`); henselian
  pairs under surjections `RingHom.henselianRing_of_surjective`, products
  `Ideal.henselianRing_pi_iff`, directed colimits `Ring.DirectLimit.henselianRing`, radicals
  `Ideal.henselianRing_radical` and smaller ideals `Ideal.henselianRing_of_le`,
  `Ideal.henselianRing_iff_quotient`, and the étale-section characterisation
  `TauCeti.henselianRing_iff_forall_comp_surjective` with `TauCeti.HenselianRing.comp_bijective`
  (Stacks 09XI (1)⇔(2); files `TauCeti/RingTheory/Henselian/`); the complete case is Mathlib's
  `IsAdicComplete.henselianRing`. Citations of `Henselization.algebra`, `Henselization.extended`,
  `Henselization.henselian`, `Henselization.existsUnique_lift` and
  `Henselization.fixed_of_henselian` to §0.12 resolve to `TauCeti.Henselization.algebra`,
  `extended`, `henselian`, `existsUnique_lift` and `bijective_algebraMap_of_henselianRing`. §§0.12–0.14
  state what these lack.
- The following objects are Tau Ceti's; the subsection named states what they lack. The algebra
  `f_* O_X` (§0.1, `TauCeti/AlgebraicGeometry/Modules/Algebra/RegularFunctions.lean`); the morphism
  properties of relative spectra (§0.2, `RelativeSpec/MorphismProperties.lean`); quasi-coherence of
  kernels, cokernels, images, colimits and qcqs direct images, and the extension of quasi-coherent
  modules and submodules along quasi-compact open immersions (§0.4,
  `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/`); local dimension and the dimension theory of
  schemes locally of finite type over a field (§0.7, `TauCeti/Topology/KrullDimension/Local.lean`,
  `Scheme/LocalDimension.lean`); étale coordinates of smooth morphisms (§0.8,
  `TauCeti/AlgebraicGeometry/Morphisms/Smooth/EtaleCoordinates.lean`); Cohen–Macaulay schemes and
  the annihilator ideal sheaf (§0.18,
  `Scheme/CohenMacaulay.lean`, `Modules/Annihilator.lean`); perfect schemes (§0.24,
  `Frobenius/Perfect.lean`); the quasi-coherent pseudofunctor (§1.1, `Descent/QuasicoherentSheaf.lean`);
  cohomology pullback (§2.1, `TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean`); torsors and
  `NonabelianH1` (§2.3, `TauCeti/CategoryTheory/Sites/NonabelianCohomology/Torsor.lean`); slice-site
  cohomology and the Godement resolution (§2.5, `SheafCohomology/Over.lean`,
  `TauCeti/Topology/Sheaves/Godement.lean`); uniform vanishing of quasi-coherent cohomology (§2.6,
  `Cohomology/QuasiSeparated.lean`); `𝔾_a`, `𝔾_m`, `μ_n` on the big site (§2.9,
  `Sites/Big/StructureSheaf.lean`); repleteness (§2.17, `TauCeti/CategoryTheory/Limits/Replete.lean`);
  global functions on geometrically integral schemes and the degree of bundles of constant rank
  (§3.3, `Geometrically/GlobalSections.lean`, `VectorBundle/Degree.lean`). Base change of `Proj` and the
  relative Proj with its twisting sheaves (§0.3,
  `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/BaseChange.lean`, `RelativeProj/`); pseudo-coherent
  modules and module sheaves (§0.5, `TauCeti/Algebra/Module/PseudoCoherent/`,
  `TauCeti/AlgebraicGeometry/Modules/PseudoCoherent/`); unibranch local rings and schemes and the strict
  henselization (§0.10, `TauCeti/RingTheory/LocalRing/Unibranch.lean`,
  `TauCeti/AlgebraicGeometry/Scheme/Unibranch.lean`, `TauCeti/RingTheory/StrictHenselization/`); catenary and
  universally catenary rings (§0.16, `TauCeti/Order/Catenary.lean`, `TauCeti/RingTheory/Catenary.lean`,
  `UniversallyCatenary.lean`); depth, Cohen–Macaulay modules and rings and Serre's conditions (§0.17,
  `TauCeti/RingTheory/Depth/`, `CohenMacaulay/`, `SerreCondition/`); Japanese, universally Japanese and
  Nagata rings (§0.20, `TauCeti/RingTheory/Japanese.lean`, `UniversallyJapanese.lean`, `Nagata.lean`);
  geometric regularity, regular ring maps, the regular locus and G-rings (§0.21,
  `TauCeti/RingTheory/RegularLocalRing/`); universal homeomorphisms (§0.23,
  `TauCeti/AlgebraicGeometry/Morphisms/UniversalHomeomorphism.lean`); flat base change of annihilators and
  cokernels (§0.27, `TauCeti/RingTheory/Flat/Annihilator.lean`); scheme Frobenius in characteristic `p`
  (§0.29, `TauCeti/AlgebraicGeometry/Frobenius/`, `Scheme/Characteristic.lean`); normal schemes,
  codimension-one points and ramification at a point, and regular quotients of regular local rings
  (§0.30, `TauCeti/AlgebraicGeometry/Scheme/Normal.lean`, `Morphisms/CodimensionOne/`,
  `Morphisms/RamificationIdx/`, `TauCeti/RingTheory/RegularLocalRing/Quotient.lean`); the algebraic-space
  predicate (§1.3, `TauCeti/AlgebraicGeometry/AlgebraicSpace/Basic.lean`); thickenings (§4.1,
  `Morphisms/Thickening.lean`); modifications (§4.11, `Morphisms/Modification/`); regular schemes,
  resolution of curves and Serre's normality criterion (§4.13, `Scheme/Regular/`, `Normalization/`,
  `TauCeti/RingTheory/SerreCondition/Normal.lean`); cycles of dimension `k`, rational equivalence and Chow
  groups of locally Noetherian schemes (§5.1, `TauCeti/AlgebraicGeometry/Chow/`).
- A connected locally Noetherian scheme with domain stalks is irreducible:
  `TauCeti.AlgebraicGeometry.irreducibleSpace_of_connected_of_isDomain_stalk`, which with Mathlib's
  `AlgebraicGeometry.isReduced_of_isReduced_stalk` and `isIntegral_of_irreducibleSpace_of_isReduced` gives the
  integral case.
- The sheaf of homomorphisms and the dual of an `O_X`-module: `SheafOfModules.monoidalClosed`,
  `SheafOfModules.dual`, `SheafOfModules.ihomObjEquiv`, `ihomStalkEquiv`
  (`TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Closed`, `.InternalHom.Basic`,
  `.FinitePresentation`); quasi-coherence of the internal Hom from a finitely presented source is
  AlgebraicVectorBundles L0B.
- The Jacobson property of finite-type algebras and finiteness of residue fields of closed points:
  Mathlib `isJacobsonRing_of_finiteType`, `finite_of_finite_type_of_isJacobsonRing`,
  `AlgebraicGeometry.LocallyOfFiniteType.jacobsonSpace`, Tau Ceti
  `AlgebraicGeometry.Scheme.finite_Γevaluation_of_isClosed`.
- The colimit of an `𝔽_p`-algebra along Frobenius: Mathlib `PerfectClosure K p` with
  `PerfectClosure.of`, `PerfectClosure.lift`, its `PerfectRing` instance and `IsPerfectClosure`.
- Effective descent of affine schemes along one flat surjective quasi-compact morphism and of
  finite locally free schemes: ModularCurves 0E.
- Quotients of affine schemes by finite groups with the universal property, integrality and
  surjectivity of the projection and the orbit description of fibres:
  `TauCeti.AffineInvariantQuotient.quotient` and `.projection`
  (`TauCeti.AlgebraicGeometry.Quotient.Affine`, `.FiniteGroup.Affine`) and ModularCurves 0C.
- The cohomological Brauer group of a field as the Brauer group: `TauCeti.brauerCohomologyEquiv`
  (`TauCeti.Algebra.CrossedProduct.Comparison`) and QuadraticFormInvariants Layer 7B; the
  finite-field case `Subsingleton (BrauerGroup k)` is `TauCeti.subsingleton_brauerGroup_of_finite`.
- The nonsingular projective model of a normal curve: AlgebraicCurves 12B–12C. On a proper integral
  genus-one curve over `k` whose codimension-one local rings are discrete valuation rings, with `k`
  integrally closed in `k(X)`, a Weil divisor of degree one is linearly equivalent to a point of
  residue degree one:
  `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.exists_linearlyEquivalent_ofPoint_of_genus_eq_one`
  (`TauCeti/AlgebraicGeometry/WeilDivisor/Scheme/GenusOne.lean:147`); its function-field form, a
  divisor of degree one on a function field of genus one is linearly equivalent to a place of degree
  one, is `TauCeti.Divisor.exists_linearlyEquivalent_ofPoint_of_genus_eq_one`
  (`TauCeti/FieldTheory/FunctionField/Elliptic/Basic.lean:97`). The line-bundle form is §3.2's
  *genus_one_curves*.
  The Picard–Brauer obstruction and its vanishing given a rational point: JacobianChallenge Layer D.
  `Cl⁰(X) ≃ Pic⁰(X)`, `Pic⁰` as degree-zero divisors modulo principal divisors and `Pic(X)/Pic⁰(X) ≅
  ℤ`: `SchemeWeilDivisor.classGroupPicZeroAddEquivPicZero`,
  `weightedDegreeZeroQuotientAddEquivPicZero`, `picQuotientPicZeroAddEquivInt`
  (`TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.PicZero`); the rational points of the Jacobian as
  degree-zero line bundles given a rational point: StableReduction contract J-D.
- Parameter spaces for subgroup schemes: ModularCurves 0G. The Grassmannian of a locally free
  sheaf that Quot schemes need is stated in §4.14. Regularity of stalks of smooth schemes and of
  blow-ups of nodes: `TauCeti.AlgebraicGeometry.isRegularRing_iff_isRegularLocalRing_stalk_Spec`,
  `isRegularLocalRing_stalk_of_smooth`, `TauCeti.NodeAlgebra.isRegularLocalRing_stalk_blowup_iff`.
  Density of the free locus: `Module.dense_interior_freeLocus_of_finiteType`.
- The rank-one and curve cases of degrees and duality: `InvertibleSheaf.eulerDegree`,
  `InvertibleSheaf.eulerCharBelow_eq_relativeDegree_add_one_sub_genus`,
  `InvertibleSheaf.nonempty_cohomologyOneDualEquivCohomologyZero_tensor_dual`,
  `SchemeWeilDivisor.classGroupAddEquivLineBundleClass`,
  `SchemeWeilDivisor.relativeDegree_principalDivisor`, `TauCeti.length_quotient_span_pair_comm`, the
  degree bounds of line bundles on smooth proper curves cited in §3.2 (`H¹ = 0` and
  `h⁰ = deg + 1 − g` above `2g − 2`, effectivity from degree `g`, no sections in negative degree,
  global generation from degree `2g` over an algebraically closed field), the degree of vector
  bundles of constant rank with its additivity cited in §3.3, and the Hasse bound for elliptic
  curves `WeierstrassCurve.hasse_bound`; Layer 3 and Layer 5 state only what these do not.
- ModularCurves 7D's `ArtinianTestAlgebra` is the case `Λ = W(k)`, `k` algebraically closed, of
  §4.2's Artinian coefficient category `C_Λ`; that identification is a comparison on the side of ModularCurves, which
  comes later, and is not a target here.
- Pieces that exist and are cited inside a kept target: Mathlib's `TensorProduct.AlgebraTensorModule.tensorQuotientEquiv` is
  the affine case of §0.27; Mathlib's `Functor.relativelyRepresentable.of_diag`, `diag_iff`,
  `respectsIso`, `MorphismProperty.relative.rep`, `relative_map_iff` and
  `GroupExtension.rightHom_inl` are helper lemmas of §1.3 and §1.25;
  Mathlib's `CategoryTheory.Sheaf.H'` (cohomology of an object of a site,
  `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean`) is an input of §2.5, and
  `CategoryTheory.Sheaf.cohomologyPresheafObjIsoOverH` and
  `TauCeti.Topology.subsingleton_H_succ_of_isFlasque` are helper lemmas of §2.5.

**Interfaces consumed by the arithmetic roadmaps.** The crystalline, prismatic, analytic and ℓ-adic
roadmaps consume this roadmap through comparison maps whose theorems they own; this roadmap fixes only
its side of each interface. (i) Cohomology is Mathlib's `Sheaf.H` on the named site; the pro-étale
ℓ-adic coefficient is `Scheme.ellAdicSheaf`, not a discrete constant sheaf; `Br′(X)` is the torsion of
`H²_ét(X, 𝔾_m)`, distinct from the Azumaya Brauer group until §2.22's comparison applies
(Bhatt–Scholze 2014, Def. 6.8.1, Lemma 6.8.2). (ii) Over `ℂ`, algebraic de Rham to Betti cohomology
(Grothendieck 1966, Thm. 1′) and finite-coefficient étale to Betti cohomology with its relative form
(SGA 4 XVI, Thm. 4.1) are taken on Layer 2's sites; over `ℝ` the Galois-equivariant Betti groups carry
the sign twist (Benoist–Wittenberg 2020, §1.1; Benoist 2019, (1.1) and (2.16)). (iii) Let `A` be an adic space, `S` a scheme and
`A → S` a morphism of locally ringed spaces. For schemes `X, Y` locally of finite type over `S`,
a proper `S`-morphism `f : X → Y`, a torsion ring `Λ` and `K ∈ D⁺(X_ét, Λ)`, form
`X^ad = X ×_S A`, `Y^ad = Y ×_S A` with site maps `φ_X, φ_Y`. The canonical map
`φ_Y^* Rf_* K → Rf^ad_* φ_X^* K` is an isomorphism (R. Huber, *Étale Cohomology of Rigid Analytic
Varieties and Adic Spaces*, setup 3.7.1, p. 225, Theorem 3.7.2, p. 226). This proper comparison
allows arbitrary torsion coefficients, including residue-characteristic torsion; the bounded-below
condition on `K` is part of the statement. The scheme–adic fibre products and site maps belong to
the analytic roadmap, so this is a README-only interface here. Comparisons with diamonds in
characteristic `p` are separate (Scholze 2017, §§26–27). (iv) `R lim_n RΓ_ét(X, ℤ/ℓⁿ)` with its Galois action is compared
with pro-étale `ℤ_ℓ`-cohomology by derived completeness, and `lim H^q` replaces `H^q R lim` only under a
stated `lim¹` vanishing (Bhatt–Scholze 2014, Def. 3.4.1, Prop. 3.4.2, Cor. 5.1.6). (v) Prismatic,
crystalline and `A_inf` specializations (Bhatt–Scholze 2022, Thm. 1.8; Bhatt–Morrow–Scholze 2018,
Thms. 14.3–14.5) and the `B_dR` comparison with its trace-normalized period line (Betts–Stix,
Props. 3.19–3.21) are consumed with derived tensor products and Frobenius twists written out.
(vi) Cycle classes `cl^r : CH^r(X) → H^{2r}_ét(X, Λ(r))`, `X` smooth over a perfect field and `n`
invertible, are defined by the ℓ-adic roadmaps on §5.1 and §5.6 (Milne LEC, §23, Thm. 23.4), compatible
with products, proper pushforward and Gysin maps.

**Owned here for others.** Henselian pairs over Tau Ceti's henselization (§§0.12–0.14), the
Hartogs characterisation of `(S_2)` (§0.17), CM- and `(S_n)`-quasi-excellence, quasi-excellence
and excellence (§§0.19–0.21), site-cohomology functoriality and étale cohomology of limits (§§2.1, 2.15), the
pro-étale site foundations (§2.17), Picard torsors (§3.6), adic thickening systems and algebraization of compatible morphisms
(§§4.7–4.10), deformation functors and Schlessinger's theorem (§§4.3–4.5), Hilbert and Quot schemes
and Chow's lemma (§§4.12, 4.14), flattening by admissible blow-ups over quasi-compact
quasi-separated bases (§4.12a), the moduli stack of stable pointed curves with its finite projective
cover (§4.15), de Jong's alterations (§§4.16–4.20), the theorem on formal functions (§4.9, consumed by
JacobianChallenge Layer C), and projective bundles with the splitting principle (§5.4) are planned
here for the roadmaps that import them. So are the strict local rings of schemes (§0.12, on Tau
Ceti's strict henselization), the étale-site functor of a morphism (§0.23a), the sheaf functors
`f^{-1} ⊣ f_*` of the small étale sites (§2.1), their slices (§2.5) and the single étale/pro-étale
comparison `ν` with its change of coefficient universe (§2.10).

## Exact supplier contracts

- `SheafOfModules`, `SheafOfModules.toSheaf`, and `SheafOfModules.unit`,
  `Mathlib/Algebra/Category/ModuleCat/Sheaf.lean`: the module carrier, its underlying abelian sheaf,
  and the structure-sheaf module. §2.9 supplies the big-site section functor on these carriers.
- `SheafOfModules.free`, `Mathlib/Algebra/Category/ModuleCat/Sheaf/Free.lean`, and
  `Scheme.Modules.restrictFunctor`, `Mathlib/AlgebraicGeometry/Modules/Sheaf.lean`: finite free
  terms and open restriction for §0.5's resolutions.
- `DerivedCategory.Q`, `DerivedCategory.singleFunctor`,
  `Mathlib/Algebra/Homology/DerivedCategory/Basic.lean`: localization and degree-zero complexes;
  §2.18's pseudo-coherence criterion is a property of this existing derived category.
- `Functor.mapDerivedCategory`, `Functor.mapDerivedCategoryCompIso`,
  `Mathlib/Algebra/Homology/DerivedCategory/ExactFunctor.lean`: the derived functor of an exact
  functor and its composition comparison; §2.18's derived restriction and its nested-open
  comparisons are these, applied to `Scheme.Modules.restrictFunctor`.
- `AlgebraicGeometry.Scheme.ord`, `Mathlib/AlgebraicGeometry/OrderOfVanishing.lean`: the
  principal-divisor coefficients in §5.1. Rational equivalence additionally allows locally
  finite families of integral closed subschemes.


- `AlgebraicGeometry.Scheme.Modules.pullbackComp`, `Mathlib/AlgebraicGeometry/Modules/Sheaf.lean`:
  composition of module-sheaf pullback functors; use it for the quasi-coherent restriction.

- `AdicCompletion.flat_of_isNoetherian`, `Mathlib/RingTheory/AdicCompletion/AsTensorProduct.lean`:
  flatness of the completion of a Noetherian ring, including the local-ring instances.
- `TauCeti.AlgebraicGeometry.PureRelativeDimension`,
  `TauCeti/AlgebraicGeometry/Morphisms/PureRelativeDimension.lean`: the dimension hypothesis for
  flat pullback and its stability under base change.
- `IsDiscreteValuationRing.eq_unit_mul_pow_irreducible`,
  `Mathlib/RingTheory/DiscreteValuationRing/Basic.lean`: the nonzero DVR parameter
  factorization. §4.18 additionally retains the zero branch, positivity in the maximal
  ideal and the coordinate equivalence with the supplier's local model.
- `TauCeti.NodeAlgebra`, `TauCeti/RingTheory/Node/Basic.lean`, and
  `TauCeti.NodeAlgebra.jacobianQuotientEquiv`,
  `TauCeti/RingTheory/Node/Jacobian/Locus.lean`: the model `uv=a` and its Jacobian
  quotient `R/(a)`. The Lean statements of §4.18 use the defining polynomial quotient
  `R[u, v]/(uv − a)` and its coordinate ideal directly.
  StableReduction Layer 1 supplies the étale local charts with either `uv=0` or
  `uv=π^n`, `n≥1`; §4.18 compares those charts and their completions with its
  general local parameter.
- `AlgebraicGeometry.AlgebraicCycle`,
  `Mathlib/AlgebraicGeometry/AlgebraicCycle/Basic.lean`: cycles with locally finite support.
  Tau Ceti's `TauCeti.AlgebraicGeometry.Chow.cyclesOfDimension` restricts this carrier to support of
  one dimension (§5.1).
- `Representation.charEigenspace`, `TauCeti/RepresentationTheory/LinearCharacter/Eigenspace.lean`:
  the eigenpart `⨅ g, Module.End.eigenspace (ρ g) (ψ g)` of a representation for a character
  `ψ : G →* R^×`, with its membership, kernel, functoriality, twist and character-sum lemmas and,
  for `|G|` a unit, `Representation.range_charSum` and
  `Representation.IntertwiningMap.charEigenspaceMap_surjective`; the module-level carrier of §2.23a
  and the last step of §2.23b. The twist is `Representation.charTwist`,
  `TauCeti/RepresentationTheory/Character/Twist.lean`.
- `Representation.intertwiningMapOfLinearCharacterEquiv`,
  `TauCeti/RepresentationTheory/LinearCharacter/Intertwining.lean`, and `Representation.weightSpace`
  with `Representation.weightSpace_eq_iInf_eigenspace`,
  `TauCeti/RepresentationTheory/WeightSpace.lean`: evaluation at `1` as a linear equivalence from
  intertwining maps out of the line of a character `ψ : G →* R^×` onto the weight space of
  `(Units.coeHom R).comp ψ`, over a commutative semiring and for a monoid `G`, and, over a ring,
  that weight space as the intersection of the eigenspaces `Module.End.eigenspace (ρ g) (ψ g)`;
  §2.23a's `charEigenspaceHomEquiv` transports the equivalence to `Representation.charEigenspace`.
- `Representation.mem_invariants_iff_of_closure_eq_top`,
  `TauCeti/RepresentationTheory/Invariants.lean`, `Representation.invariantsBaseChangeEquiv`,
  `TauCeti/RepresentationTheory/BaseChange.lean`, and
  `Representation.invariantsBaseChangeEquivOfIsUnit`,
  `TauCeti/RepresentationTheory/BaseChange/InvertibleOrder.lean`: invariance tested on a
  generating set, and invariants commuting with flat base change for a group finitely generated as
  a monoid and with every base change for a finite group of invertible order; §2.23a transfers them
  to eigenparts through the twist.
- `AlgebraicGeometry.Scheme.Modules.isQuasicoherent_kernel`,
  `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Kernels.lean`, and
  `AlgebraicGeometry.Scheme.Modules.isQuasicoherent_biprod`,
  `TauCeti/AlgebraicGeometry/Modules/Biprod.lean`: kernels and binary direct sums of quasi-coherent
  modules are quasi-coherent; §2.23a's `eigenSheaf_isQuasicoherent`.
- `AlgebraicGeometry.Scheme.Modules.isFinitePresentation_pushforward_of_isFinite`,
  `TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Pushforward/Finite.lean`: the push-forward of a
  quasi-coherent module of finite type along a finite morphism to a locally Noetherian scheme is
  finitely presented; §2.23a's `quotientEigenSheaf_coherent`.
- `AdicCompletion.faithfullyFlat_of_le_jacobson`,
  `TauCeti/RingTheory/AdicCompletion/Flat/Basic.lean`, and
  `Module.exists_flat_localizedModule_away_of_finiteType`,
  `TauCeti/RingTheory/Spectrum/Prime/GenericFreeness.lean`: a flat adic completion along an ideal in
  the Jacobson radical is faithfully flat, and a finite module over a finite-type algebra over a
  domain is flat after inverting one nonzero element of the domain; §2.23b, steps (b) and (d).

`Submodule.baseChange_map` in `TauCeti/LinearAlgebra/TensorProduct/Submodule.lean`
supplies compatibility of extension of submodules with linear-map images; §0.27 uses
this theorem directly. `AdicCompletion.of_bijective` in
`Mathlib/RingTheory/AdicCompletion/Basic.lean` supplies the canonical bijection for
complete rings, including the rings of §4.2's category `Ĉ_Λ` and `AdicRing`.
Recovering actual global sections of `Spf` additionally requires the formal-scheme
comparison of §4.7.

**From Mathlib** (`1b1ccf4b`). `AlgebraicGeometry.Scheme`, `Spec`, `Scheme.Opens`, `affineOpens`,
`AffineZariskiSite`, gluing, `Limits.pullback` of schemes; the morphism classes `Flat`, `Smooth`,
`SmoothOfRelativeDimension`, `Etale`, `IsProper`, `IsSeparated`, `IsFinite`, `IsDominant`,
`IsClosedImmersion`, `IsOpenImmersion`, `IsAffineHom`, `LocallyOfFiniteType`,
`LocallyOfFinitePresentation`, `LocallyQuasiFinite`, `QuasiCompact`, `QuasiSeparated`,
`UniversallyClosed`, `Surjective`, `FormallyUnramified`, each with `IsStableUnderBaseChange` and
`IsStableUnderComposition` instances; `Scheme.IdealSheafData` with `subscheme`, `subschemeι`,
`comap`, `map`, `support`, `ker` and the product and power operations; `Scheme.Modules` with
`SheafOfModules.IsQuasicoherent`, `IsFinitePresentation`, `IsLocallyFree`,
`LocalGeneratorsData`, `Scheme.Modules.pullback`, `tilde`; `Scheme.functionField`, `Scheme.ord`,
`AlgebraicCycle`, `AlgebraicCycle.map`; `Scheme.Hom.normalization`, `fromNormalization`,
`residueField`, `residueFieldMap`, `finrank`, `residueDegree`; `Scheme.Birational`, `AffineSpace`,
`Scheme.IsQuasiAffine`;
`Scheme.zariskiPrecoverage`, `etalePrecoverage`, `zariskiTopology`, `etaleTopology`,
`fppfTopology`, `fpqcTopology`, `smallEtaleTopology`, `ProEt.topology`, `ellAdicSheaf`,
`EllAdicCohomology`; `CategoryTheory.Sheaf.H`, `Sheaf.H.map`, `Sheaf.H.equiv₀`,
`PresheafOfGroups.H1`, `MayerVietorisSquare`, `GrothendieckTopology.over`, `Functor.sheafPullback`,
`sheafPushforwardContinuous`, `Presheaf.IsSheaf`, `IsLocallySurjective`; `Pseudofunctor`,
`Pseudofunctor.IsStack`, `DescentData`, `CoGrothendieck`, `Functor.relativelyRepresentable` with
`diag_iff`, `MorphismProperty.presheaf`, `relative`, `universally`, `IsLocalAtSource`,
`IsLocalAtTarget`; `GrpObj`, `ModObj`, `MonObj`, `IsMonHom`, `CommMon`, `GradedObject`;
`DerivedCategory`, `HasExt`, `Functor.rightDerived`, `CochainComplex`; `CommAlgCat`,
`CommHopfAlgCat`, `Algebra.Etale`, `Algebra.FormallySmooth`, `Algebra.FiniteType`,
`Module.FinitePresentation`, `Module.Flat`, `Module.Projective`, `IsAzumaya`, `BrauerGroup`,
`HenselianRing`, `HenselianLocalRing`, `IsSepClosed`, `separableClosure`, `IsRegularRing`,
`IsRegularLocalRing`, `RingTheory.Sequence.IsRegular`, `IsWeaklyRegular`, `ModuleCat.depth`,
`Ideal.depth`, `IsLocalRing.depth`, `Ideal.height`, `ringKrullDim`, `topologicalKrullDim`,
`Module.supportDim`,
`AdicCompletion`, `IsAdicComplete`, `IsDiscreteValuationRing`, `Localization.AtPrime`,
`integralClosure`, `IsIntegralClosure`, `PerfectClosure`, `PerfectRing`, `MvPowerSeries`,
`PowerSeries`, `DualNumber`, `TrivSqZeroExt`, `GroupExtension`, `krullTopology`,
`Field.absoluteGaloisGroup`, `localCohomology`, `CommRing.Pic`, `Proj`, `Proj.toSpecZero`,
`GradedAlgebra`, `Submodule.baseChange`; `exists_integral_inj_algHom_of_fg` and
`exists_finite_inj_algHom_of_fg` (`Mathlib/RingTheory/NoetherNormalization.lean`, Noether
normalization over every field, with parameters that need not be linear in the generators),
`AlgebraicIndependent`, `MvPolynomial.funext`, `AlgebraicGeometry.IsFinite.SpecMap_iff`;
`Scheme.Hom.isConstructible_image` (`Mathlib/AlgebraicGeometry/Morphisms/FinitePresentation.lean`,
Chevalley's theorem), for §§0.9a–0.9b, and `WeierstrassCurve.HasGoodReduction`
(`Mathlib/AlgebraicGeometry/EllipticCurve/Reduction.lean`, a property of a minimal equation), for
§0.9a. Everything
named is used with its Mathlib meaning and never rebuilt.

The local-cohomology supplier is `localCohomology` in
`Mathlib/Algebra/Homology/LocalCohomology.lean`, with its colimit-of-Ext meaning;
`localCohomology.isoSelfLERadical` and `localCohomology.isoOfSameRadical` already supply
the Noetherian radical comparisons. §2.7 supplies comparison with geometric support,
not another module local-cohomology functor. The affine Ext computations in §3.3 use
`Ext` from `Mathlib/CategoryTheory/Abelian/Ext.lean`; global sheaf Ext uses
`CategoryTheory.Abelian.Ext` from
`Mathlib/Algebra/Homology/DerivedCategory/Ext/Basic.lean`.

**From Tau Ceti** (`2fd255d9`). `TauCeti.AlgebraicGeometry.preservesFiniteLimits_tildeFunctor`
(`TauCeti/AlgebraicGeometry/Modules/Tilde/Basic.lean`: `M ↦ M~` is left exact, so with Mathlib's
right exactness it is exact and has `Functor.mapDerivedCategory`);
`AlgebraicGeometry.Scheme.Modules.restrictFunctorAdditive` and
`AlgebraicGeometry.Scheme.Modules.restrictFunctorIsRightAdjoint` (restriction of module sheaves
along an open immersion is additive and a right adjoint; with Mathlib's left adjoint it is exact,
which §2.18's `derivedRestrict` uses; `TauCeti/AlgebraicGeometry/Modules/Restriction/Basic.lean`,
imported through `TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Kernels`);
`TauCeti.AlgebraicGeometry.QuasicoherentAlgebra`,
`CategoryTheory.CommMon.relativeSpec`, `CommMon.sectionsPresheaf`,
`CommMon.isLocalization_basicOpen`; `Scheme.Modules.Cohomology`, `Scheme.Modules.eulerCharBelow`
(`TauCeti/AlgebraicGeometry/Cohomology/EulerCharacteristic.lean`), `AlgebraicGeometry.Scheme.genus`
(`TauCeti/AlgebraicGeometry/Cohomology/Genus.lean`, guarded by finite-dimensionality of
`H¹(X, (InvertibleSheaf.trivial X).obj)`), `finrank_cohomology_zero_sub_one_eq_add`;
`TauCeti.AlgebraicGeometry.InvertibleSheaf`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank` with `isConstantRank` and `pullback`
(`TauCeti/AlgebraicGeometry/VectorBundle/FixedRank.lean`), `LineBundleClass` (with its `CommGroup` instance), `SchemeWeilDivisor`, `CartierDivisor`,
`Scheme.CartierDivisor.principalSubgroup_eq_ker` and
`Scheme.CartierDivisor.classGroupAddEquivLineBundleClass` (on an integral scheme, Cartier divisors
modulo principal divisors are the line-bundle classes;
`TauCeti/AlgebraicGeometry/CartierDivisor/ClassGroup.lean:61`, `:123`),
`CodimensionOnePoint`, `SchemeWeilDivisor.toInvertibleSheaf`, `classGroupToLineBundleClass`;
`AlgebraicGeometry.Scheme.Hom.functionFieldMap` with `eq_functionFieldMap_iff` (the map
`K(Y) → K(X)` of a dominant morphism `X → Y` of irreducible schemes, the unique one compatible with
the canonical morphisms from the spectra of the function fields;
`TauCeti/AlgebraicGeometry/Morphisms/Dominant.lean:151`, `:170`), used in §3.3 and §4.16;
`TauCeti.Model`, `genericFiber`, `specialFiberι`, `FiniteDVRExtension`;
`TauCeti.CommHopfAlgCat.fppfQuotientSheaf`, `isPullback_fppfQuotientTorsor`,
`TauCeti.ConstantGroup.groupScheme`, `linearlyReductiveAffineGroupSchemeProperty`;
`TauCeti.Coalgebra.isLinearlyReductive_iff_forall_fixedMap_surjective_of_surjective`
(`TauCeti/Algebra/Coalgebra/Comodule/LinearlyReductive/Exact.lean:54`: a commutative Hopf algebra
over a field is linearly reductive iff taking invariants keeps surjections of finite-dimensional
comodules surjective) and `TauCeti.Comodule.Hom.fixedMap_surjective_of_isLinearlyReductive`
(`TauCeti/Algebra/Coalgebra/Comodule/LinearlyReductive/Fixed.lean:184`: over a linearly reductive
coalgebra this holds for arbitrary comodules), for §1.22a, whose Checks also use
`TauCeti.DiagonalizableGroup.linearlyReductiveAffineGroupSchemeProperty_groupScheme`,
`TauCeti.AdditiveGroup.not_isLinearlyReductive`,
`TauCeti.HopfAlgebra.natCast_card_ne_zero_of_isLinearlyReductive` and
`TauCeti.GeneralLinear.linearlyReductiveCommHopfAlgProperty_coordinateHopfAlgebra`;
`TauCeti.AlgebraicGeometry.AbelianVariety` with `dim`; `TauCeti.derivationToTrivSqZeroExtEquivLift`
(derivations `A → M` against points `A → TrivSqZeroExt B M` over the tower's point `A → B`; the
dual-number case is `M = B`);
`TauCeti.AffineInvariantQuotient.quotient` and `.projection`; `SheafOfModules.dual`, `monoidalClosed`;
`TauCeti.AlgebraicGeometry.FinitelyPresentedSheaf`;
`TauCeti.IsIntegralClosure.finite_mvPolynomial_of_isPurelyInseparable`, `finite_of_injective`;
`TauCeti.ScalarAut.instMulSemiringAction`; for §§0.2a and 1.1a, `TauCeti.DescentDatum`
(`TauCeti/CategoryTheory/Limits/Shapes/Pullback/DescentDatum.lean:86`) with `Hom`, `baseChange` and
`pullbackAlong`, `Hom.descend` and `Hom.descendIso` (`TauCeti/CategoryTheory/EffectiveEpi/Descent.lean`),
`AlgebraicGeometry.IsAffineHom.descendsAlong_surjective_inf_flat_inf_quasiCompact`
(`TauCeti/AlgebraicGeometry/Descent/MorphismProperty.lean`), `CommMon.relativeSpecLift`,
`Scheme.Hom.pushforwardStructureAlgebra` and `Scheme.Hom.relativeSpecFunctionsToScheme`; for
§§1.28–1.29, `TauCeti.DescentDatum.exists_baseChange_hom_isIso_of_isAmple`
(`TauCeti/AlgebraicGeometry/Descent/Ample.lean`: along a flat surjective morphism of affine
schemes, a descent datum on a scheme covered by the nonvanishing loci of invariant global sections
of positive powers of an ample class is effective), the ampleness predicate
`TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`,
`TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple` with `.quasiCompact`,
`.quasiSeparated`, `.of_isPullback`, `isRelativelyAmple_iff_isAmple` (over an affine base),
`isRelativelyAmple_iff_of_iSup_eq_top` (locality on the base) and
`isRelativelyAmple_of_isAffineHom` (`TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean`),
`TauCeti.DescentDatum.exists_isAffineHom_baseChange_hom_isIso_of_quasiCompact`
(`TauCeti/AlgebraicGeometry/Descent/Fpqc.lean`, for a Check of §1.28),
`CategoryTheory.Sheaf.Torsor.contractedProductCompIsoOfSection`
(`TauCeti/CategoryTheory/Sites/NonabelianCohomology/ContractedProduct.lean`),
`CategoryTheory.Sheaf.Torsor.exists_isAffineHom_nonempty_contractedProduct_representableBy`
(`TauCeti/AlgebraicGeometry/GroupScheme/ContractedProduct.lean`, with no hypothesis on the group
scheme), `AlgebraicGeometry.Scheme.OpenCover.exists_hom_mem_nonempty_representableBy`
(`TauCeti/AlgebraicGeometry/Sites/Big/Representability.lean`: representability of a Zariski
sheaf on schemes over `S` is local on `S`) and
`AlgebraicGeometry.Flat.descendsAlong_surjective_inf_flat_inf_quasicompact`
(`TauCeti/AlgebraicGeometry/Morphisms/Flat/Descent.lean`), with Mathlib's
`AlgebraicGeometry.UniversallyOpen.of_flat` (`Mathlib/AlgebraicGeometry/Morphisms/UniversallyOpen.lean`)
and the `DescendsAlong` instance for `LocallyOfFinitePresentation` along surjective flat
quasi-compact morphisms (`Mathlib/AlgebraicGeometry/Morphisms/LocalFlatDescent.lean`); for §2.9a,
`CategoryTheory.Sheaf.relativeH'` with its long exact sequences
(`TauCeti/CategoryTheory/Sites/SheafCohomology/Relative.lean`),
`TauCeti.CategoryTheory.freeYonedaSheafFunctor`, `cohomologyZeroSectionsEquiv`,
`Sheaf.cohomologyPresheafObjIsoOverH`, `TauCeti.CommAlgCat.fppfTopology` and `isCoverDense_algSpec`;
`TauCeti.brauerCohomologyEquiv`,
`subsingleton_brauerGroup_of_finite`; `TauCeti.NodeAlgebra`; `TauCeti.Topology.subsingleton_H_succ_of_isFlasque`;
`TauCeti.ringKrullDim_eq_of_injective_of_isIntegral_mvPolynomial`
(`TauCeti/RingTheory/KrullDimension/FiniteType.lean`: an injective integral map from a polynomial
ring in `s` variables forces Krull dimension `s`; §0.7a consumes it for its dimension clause);
the henselization `TauCeti.Henselization.algebra I` of a pair `(R, I)` with `R : Type u` (an object of
`CommAlgCat.{u} R`), `extended`, the instance `henselian`, `existsUnique_lift` (for every henselian
pair `(S, J)` under `R`, in any universe, with `IS ⊆ J`, a unique `R`-algebra map `algebra I → S`
carrying `extended I` into `J`), `bijective_algebraMap_of_henselianRing`, `existsUnique_isLocalHom`,
`algEquivOfHenselianRing`, `henselianLocalRing`, `residueField_map_bijective`, `map`, `indEtale`,
`quotientPowEquiv`, `completionEquiv`, `isNoetherianRing`,
`faithfullyFlat_adicCompletion`, `quotientBaseChangeEquiv` (`TauCeti/RingTheory/Henselization/`),
with no Noetherian hypothesis except in `isNoetherianRing` and `faithfullyFlat_adicCompletion`; `TauCeti.Algebra.IndEtale` (one universe for
the base, the algebra and the indexing category) with `flat`, `baseChange`, `localization`;
`TauCeti.henselianRing_iff_forall_comp_surjective`, `TauCeti.HenselianRing.comp_bijective`,
`TauCeti.HenselianRing.bijOn_quotient_mk_isIdempotentElem`,
`TauCeti.HenselianLocalRing.comp_bijective`, `RingHom.henselianRing_of_surjective`,
`Ideal.henselianRing_pi_iff`, `Ring.DirectLimit.henselianRing` (directed systems of pairs over a
nonempty directed preorder), `Ideal.henselianRing_radical`, `Ideal.henselianRing_of_le`
(`TauCeti/RingTheory/Henselian/`); `TauCeti.StrictHenselization.lift`
(`TauCeti/RingTheory/StrictHenselization/Lift.lean:105`: the `R`-algebra map from the strict
henselization to a henselian local `R`-algebra `S` determined by an `R`-algebra map `Ω → κ(S)`),
for §0.10; `AlgebraicGeometry.Scheme.Hom.isBaseChange_pullbackSections_of_isQuasiSeparated`
(`TauCeti/AlgebraicGeometry/Modules/Pullback/BaseChange.lean:506`: for `R → S` flat, `M`
quasi-coherent on an `R`-scheme `X`, `g : X ×_R S → X` and `U ⊆ X` a quasi-compact quasi-separated
open, `Γ(g⁻¹U, g^*M) = S ⊗_R Γ(U, M)`), for §§0.1, 0.11;
`CategoryTheory.CommMon.relativeSpec_etale_iff`
(`TauCeti/AlgebraicGeometry/RelativeSpec/MorphismProperties.lean:108`: `Spec_S(A) → S` is étale
iff `A(U)` is étale over `O_S(U)` for every affine open `U`), for §0.2;
`AlgebraicGeometry.Scheme.Modules.exists_isQuasicoherent_restrict_iso` and
`exists_mono_restrict_iso_of_isQuasicoherent`
(`TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Extension.lean:51`, `:62`: along a quasi-compact
open immersion `j : U → X`, every quasi-coherent `O_U`-module is `j^*G` for a quasi-coherent `G`,
and every quasi-coherent submodule of `j^*G` is `j^*G'` for a quasi-coherent submodule `G' ⊆ G`;
Stacks, Lemma 28.23.1 (01PE), parts (1) and (2)), for §0.4;
`AlgebraicGeometry.SmoothOfRelativeDimension.exists_etale_affineSpace` and
`AlgebraicGeometry.Smooth.exists_etale_affineSpace`
(`TauCeti/AlgebraicGeometry/Morphisms/Smooth/EtaleCoordinates.lean:86`, `:98`: for `f : X → S`
smooth of relative dimension `n`, respectively smooth, every point of `X` has an affine open
neighbourhood `V` with an étale morphism `V → 𝔸^n_S` over `S`, for some `n` in the second case),
for §0.8; `AlgebraicGeometry.FormallyUnramified.iff_formallyUnramified_fiberToSpecResidueField`
(`TauCeti/AlgebraicGeometry/Morphisms/FormallyUnramified.lean:132`: a morphism locally of finite
type is formally unramified iff each of its fibres over the residue fields of the target is), for §0.11;
`TauCeti.Algebra.FormallyUnramified.ext_of_quotient_eq`
(`TauCeti/RingTheory/Unramified/Diagonal.lean:86`: two algebra maps out of an essentially finite
type unramified algebra that agree modulo an ideal contained in the Jacobson radical of the target
are equal), for §§0.12–0.13; `TauCeti.Ring.IsJapanese.of_field`,
`TauCeti.Ring.IsUniversallyJapanese.of_finiteType` and
`IsUniversallyJapanese.of_forall_isIdempotentElem` (`TauCeti/RingTheory/Japanese.lean:210`,
`UniversallyJapanese.lean:95`, `:140`: fields are Japanese, an algebra of finite type over a
universally Japanese ring is universally Japanese, and a ring all of whose elements are idempotent
is universally Japanese), for §0.20;
`AlgebraicGeometry.Scheme.Hom.isCohenMacaulay_of_syntomic_of_field`
(`TauCeti/AlgebraicGeometry/Morphisms/Syntomic/CohenMacaulay.lean:41`: a scheme syntomic of fixed
relative dimension over a field is Cohen–Macaulay), for §0.18;
`TauCeti.AlgebraicGeometry.SchPseudofunctor` (`TauCeti/AlgebraicGeometry/Stack/Basic.lean:37`: the
pseudofunctors `LocallyDiscrete Scheme.{u}ᵒᵖ → Cat.{u, u + 1}`), for Layer 1 (its introduction and
§1.18);
`AlgebraicGeometry.Scheme.Modules.exists_subsingleton_cohomology`
(`TauCeti/AlgebraicGeometry/Cohomology/QuasiSeparated.lean:169`: on a quasi-compact quasi-separated
scheme, quasi-coherent cohomology vanishes above a bound independent of the module) and the
twisting-sheaf cohomology of projective space in
`TauCeti/AlgebraicGeometry/Cohomology/ProjectiveSpace/` and
`TauCeti/AlgebraicGeometry/Cohomology/ProjectiveLine/NegativeTwist.lean`, for §2.6;
`AlgebraicGeometry.Scheme.muToGm` (`TauCeti/AlgebraicGeometry/Sites/Big/StructureSheaf.lean:217`,
the inclusion `μ_n → 𝔾_m`), for §2.9;
`TauCeti.AlgebraicGeometry.projectivePlaneCurve`, `projectivePlaneCurve.smoothOfRelativeDimension`
and `projectivePlaneCurve.genus_eq` (`TauCeti/AlgebraicGeometry/Curves/PlaneCurve/`: the plane
curve `Proj (R[X₀, X₁, X₂] ⧸ (G))`, its smoothness of relative dimension one and its genus
`(d − 1)(d − 2)/2` when nonsingular and irreducible), `TauCeti.irreducible_of_isHomogeneous` and
`MvPolynomial.exists_ne_zero_forall_aeval_eq_zero` (`TauCeti/RingTheory/MvPolynomial/CommonZero.lean`:
irreducibility of a nonsingular form of positive degree in at least three variables, and a
nonzero common zero of at most `n` forms of positive degree in `n + 1` variables over an
algebraically closed field),
`MvPolynomial.locally_isStandardSmoothOfRelativeDimension_quotient` and
`Algebra.PreSubmersivePresentation.isStandardSmoothOfRelativeDimension_localizationAway`
(`TauCeti/RingTheory/Smooth/`: smoothness of a hypersurface away from its singular locus, and of a
submersive presentation localized at its Jacobian), `Proj.isPullback_baseChange`
(`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/BaseChange.lean`) and
`Scheme.Hom.genericPoint_eq_of_isDominant` (`TauCeti/AlgebraicGeometry/Morphisms/Dominant.lean`),
for §§0.9a–0.9b; and the declarations cited by name, file and
line in §§0.1–0.5, 0.7, 0.10, 0.16–0.18, 0.20, 0.21, 0.23, 0.24, 0.27, 0.29, 0.30, 1.1, 1.3, 2.1, 2.3,
2.5, 2.6, 2.9, 2.17, 3.1, 3.2, 3.3, 4.1, 4.11, 4.13, 5.1 and 5.9,
with the hypotheses stated there. In particular, scheme Frobenius takes characteristic `p` as
`(p : Γ(X, ⊤)) = 0` with `[Fact p.Prime]` and has absolute and relative maps with distinct codomains;
normality is stalkwise; the ramification index at a point is Mathlib's `Ideal.ramificationIdx` of the
stalk maximal ideal; and Chow groups are graded by `Order.height`.

**From TauCetiRoadmap.AlgebraicVectorBundles**: L0A (monoidal closed `X.Modules`), L0B
(`FiniteLocallyFreeSheaf`, `isFiniteLocallyFreeOfRank`, `rank`), L0C (`dual`, `determinant`,
`symmetricPower`, `exteriorPower`), L1A–L1B (`pullbackQuasicoherentAlgebra`, `relativeSpecHomEquiv`,
`relativeSpecEquiv`, `relativeSpecBaseChangeIso`), L2A (`GradedQuasicoherentAlgebra`,
`gradedSymmetricAlgebra`). L2B's total space is built in Tau Ceti and consumed from there:
`TauCeti.AlgebraicGeometry.totalSpaceScheme X : FiniteLocallyFreeSheaf X ⥤ AffineSchemeOver X`
(`TauCeti/AlgebraicGeometry/VectorBundle/TotalSpace.lean:99`, `𝕍(E) = Spec_X (Sym E^∨)`, covariant in
`E`), its points `totalSpaceHomEquiv` (`:130`, morphisms `T → 𝕍(E)` over `X` are sections of `q^* E`)
and base change `totalSpaceSchemeBaseChangeIso` (`:229`), with the graded form
`TauCeti.AlgebraicGeometry.totalSpace X : FiniteLocallyFreeSheaf X ⥤ GeometricVectorBundle X`
(`TauCeti/AlgebraicGeometry/VectorBundle/Geometric.lean:221`) and `totalSpaceForgetIso` (`:248`:
forgetting the grading of `totalSpace X` gives `totalSpaceScheme X`). `Suggested.lean` imports no
roadmap module: its bundles of rank `r` are objects of Tau Ceti's `FiniteLocallyFreeSheaf.FixedRank X r`,
whose defining predicate `isConstantRank X r` is the owner's rank predicate; the total space and
projection of §§5.2–5.5 and §5.13 are Tau Ceti's `totalSpaceScheme`, and the finite-presentation condition is
exactly the owner’s. **From StableReduction**: Layer 0 (`FamilyOfCurves`, relative dimension,
models), Layer 1 (nodal families and the local normal form over a DVR, normalization, dual graphs),
Layer 2 (coherent curve theory, the Gorenstein `ω_{X/S}`, projective morphisms and relative Proj of
finitely generated algebras, relative ampleness, polarised descent), Layer 3 (prestable, semistable,
stable and `n`-pointed families), Layer 4 (blow-ups, strict transforms along blow-ups, intersection
numbers on arithmetic surfaces). **From JacobianChallenge**: C (coherence of `R^q f_* F` for `f`
proper over a locally Noetherian base and `F` coherent, finiteness of `H^q(X, F)` over a Noetherian
affine base, Stacks, Proposition 30.19.1 (02O5) and Lemma 30.19.2 (02O6); relative effective
Cartier divisors and symmetric powers), D (Picard functor, `Pic⁰`, Picard–Brauer obstruction),
E (abelian varieties), F (Abel–Jacobi). The objects of its Layers A–B and flat base change over an
affine base are consumed from Tau Ceti, where they are built: `LineBundleClass`,
`InvertibleSheaf.eulerDegree`, `Scheme.Modules.Cohomology`, `AlgebraicGeometry.Scheme.genus`,
`InvertibleSheaf.eulerCharBelow_eq_relativeDegree_add_one_sub_genus` (Riemann–Roch for a line bundle
on a proper integral curve with a rational point,
`TauCeti/AlgebraicGeometry/WeilDivisor/Scheme/RiemannRoch/Basic.lean:263`),
`nonempty_cohomologyOneDualEquivCohomologyZero_tensor_dual` (Serre duality for line bundles,
`TauCeti/AlgebraicGeometry/LineBundle/SerreDuality.lean:105`), `FinitelyPresentedSheaf`,
`homologyCechComplexIsoCohomology` (`Cohomology/Cech/Basic.lean:103`) and
`bijective_cohomologyBaseChange` (`Cohomology/FlatBaseChange.lean:185`: `R' ⊗_R Hⁿ(X, M) ≅ Hⁿ(X_{R'}, M_{R'})`
for `R → R'` flat, `M` quasi-coherent and `X` quasi-compact with affine diagonal). **From ClassFieldTheory** Layers 5 and 10 and **ProfiniteCohomology**
Layers 9–10 (continuous cohomology, Hilbert 90 and Kummer theory for fields). **From ModularCurves**:
0C, item 3 (for an affine scheme `X` and an equivalence relation `R ⇉ X` with finite locally free
projections, the quotient `X/R` is affine, `X → X/R` is finite locally free and surjective,
`R = X ×_{X/R} X`, and `X/R` represents the fppf quotient sheaf; Stacks, Groupoids, Proposition
39.23.9 (03BM)), for §1.9a; 0E, its Layer 0.5 (along a flat surjective quasi-compact `p : S' ⟶ S`,
every `TauCeti.DescentDatum p X` with `X ⟶ S'` affine is effective; Stacks, Lemma 35.37.1 (0245)),
for §1.1a.

### Scheme and site contracts owned here

| Section | Interface and convention |
| --- | --- |
| §0.23a / `universalHomeomorphismEtaleEquivalence` | Scheme base change gives the equivalence of small étale sites, preserving and reflecting covers, with coherent composition and arbitrary base change. |
| §0.12 / *Scheme.strictLocalRing* | The étale local ring at an unbundled geometric point `Spec (.of Ω) ⟶ S`, `Ω` separably closed, as the fibre of the étale structure presheaf; it is strictly henselian, and *Scheme.isHenselization_strictLocalRing* identifies it with Tau Ceti's strict henselization `TauCeti.StrictHenselization.algebra` of the Zariski local ring. |
| §0.23a / `smallEtaleBaseChange` | Base change on Mathlib's small étale sites for every morphism of schemes: continuous, finite-limit preserving and pseudofunctorial; the universal-homeomorphism equivalence is this functor. |
| §2.1 / *Scheme.etalePullback*, *Scheme.etalePushforward*, *Scheme.etaleAdjunction* | `f^{-1} ⊣ f_*` on `Sheaf (Scheme.smallEtaleTopology X) A` for `X : Scheme.{u}` and every `A` with `Category.{u} A`, colimits of size `u` and weak sheafification on `X_ét`; `f^{-1}` is exact for Grothendieck abelian `A`; no Noetherian, separatedness or finiteness hypothesis. |
| §2.9a / *Scheme.fppfSheafLift*, *Scheme.fppfCohomology*, *Scheme.fppfCohomologyWithSupport* | Abelian sheaves on `Scheme.fppfTopology.over S` for `S : Scheme.{u}` take values in `AddCommGrpCat.{u+1}`; §2.9's `AddCommGrpCat.{u}`-valued big-site sheaves enter through *Scheme.fppfSheafLift* only. Cohomology with supports is Tau Ceti's `Sheaf.relativeH'`, generalized to that coefficient universe. |
| §2.5 / *Etale.overEquiv* | The slice of the small étale site of `X` at `U` is the small étale site of `U.left`, as a site. |
| §2.10 / *Scheme.toProEt*, *Scheme.proetalePushforward* | `ν^* ⊣ ν_*` between sheaves on the small étale and pro-étale sites, with coefficients in universe `u + 1` on the pro-étale side; coefficients change universe only in *Scheme.proetaleComparison*. |

## References

- Stacks: *The Stacks Project*, https://stacks.math.columbia.edu (tags in parentheses).
- Cheng–Lian–Murayama: R. Cheng, C. Lian and T. Murayama,
  [*Projectivity of the Moduli of Curves*](https://par.nsf.gov/servlets/purl/10585475),
  Stacks Project Expository Collection, Chapter 1, especially §§1.5–1.7.
- Fulton 1998: W. Fulton, *Intersection Theory*, 2nd ed., Ergebnisse 3/2, Springer 1998.
- Hartshorne 1977: R. Hartshorne, *Algebraic Geometry*, GTM 52, Springer 1977.
- Liu 2002: Q. Liu, *Algebraic Geometry and Arithmetic Curves*, Oxford GTM 6, 2002.
- Kleiman 1966: S. Kleiman, *Toward a numerical theory of ampleness*, Ann. of Math. 84 (1966).
- EGA I: Grothendieck–Dieudonné, *EGA I*, Publ. IHÉS 4 (1960).
- EGA IV₃: Grothendieck–Dieudonné, *EGA IV, troisième partie*, Publ. IHÉS 28 (1966).
- SGA 4 XVI: M. Artin, *Théorème de changement de base par un morphisme lisse, et applications*, SGA
  4, Exposé XVI, LNM 305.
- SGA 6: Berthelot–Grothendieck–Illusie, *Théorie des intersections et théorème de Riemann–Roch*,
  LNM 225.
- Schlessinger 1968: M. Schlessinger, *Functors of Artin rings*, Trans. AMS 130 (1968).
- Grothendieck 1957: *Sur quelques points d'algèbre homologique*, Tôhoku Math. J. 9 (1957).
- Grothendieck 1966: *On the de Rham cohomology of algebraic varieties*, Publ. IHÉS 29 (1966).
- Grothendieck Brauer I: [*Le groupe de Brauer I. Algèbres d’Azumaya et interprétations diverses*](https://www.numdam.org/item/SB_1964-1966__9__199_0/),
  Séminaire Bourbaki, exposé 290 (1964/65), pp. 199–219; all Brauer I page references use this edition.
- Grothendieck Brauer II: [*Le groupe de Brauer II. Théories cohomologiques*](https://www.numdam.org/item/SB_1964-1966__9__287_0/),
  Séminaire Bourbaki, exposé 297 (1965/66), pp. 287–307; all Brauer II page references use this edition.
- Grothendieck Brauer III: *Le groupe de Brauer III*, Dix exposés sur la cohomologie des schémas (1968).
- Deligne–Mumford 1969: *The irreducibility of the space of curves of given genus*, Publ. IHÉS 36.
- Deligne 1985: *Le lemme de Gabber*, Astérisque 127,
  [Lemme 1.6, pp. 133–134; §2, p. 136; §§3.3–3.7, pp. 138–141](https://www.numdam.org/item/AST_1985__127__131_0.pdf).
- Knudsen 1983, II: *The projectivity of the moduli space of stable curves, II:
  The stacks `M_{g,n}`*, Math. Scand. 52, 161–199,
  [Corollary 2.6 and Theorem 2.7, p. 179](https://journals.msp.org/mscand/article/download/1622/1621/1653).
- de Jong 1996: A. J. de Jong, [*Smoothness, semi-stability and alterations*](https://www.numdam.org/item/PMIHES_1996__83__51_0.pdf),
  Publ. IHÉS 83 (1996), pp. 51–93.
- Morel–Voevodsky 1999: *A¹-homotopy theory of schemes*, Publ. IHÉS 90.
- Milne 2024: J. S. Milne, [*Algebraic Geometry*, Chapter 11, *Surfaces*](https://www.jmilne.org/math/CourseNotes/AG11.pdf),
  version 2024-11-04, chapter-local pagination; available at [the author’s site](https://www.jmilne.org/math/).
- Huber 1996: *Étale cohomology of rigid analytic varieties and adic spaces*, Aspects of Mathematics
  E30, Vieweg.
- Scholze 2017: *Étale cohomology of diamonds*, https://arxiv.org/abs/1709.07343.
- Bhatt–Scholze 2014: *The pro-étale topology for schemes*, https://arxiv.org/abs/1309.1198v2.
- Bhatt–Scholze 2017: *Projectivity of the Witt vector affine Grassmannian*,
  https://arxiv.org/abs/1507.06490v3.
- Bhatt–Scholze 2022: *Prisms and prismatic cohomology*, Ann. of Math. 196,
  https://arxiv.org/abs/1905.08229.
- Bhatt–Morrow–Scholze 2018: *Integral p-adic Hodge theory*, Publ. IHÉS 128,
  https://arxiv.org/abs/1602.03148.
- Bhatt–Ma–Patakfalvi et al. 2020: *Globally +-regular varieties and the minimal model program for
  threefolds in mixed characteristic*, https://arxiv.org/abs/2012.15801v3.
- Zhu 2017: *Affine Grassmannians and the geometric Satake in mixed characteristic*,
  https://arxiv.org/abs/1407.8519v3.
- Clausen–Mathew–Morrow 2021: *K-theory and topological cyclic homology of henselian pairs*,
  https://arxiv.org/abs/1803.10897v2.
- Česnavičius 2018: *Purity for the Brauer group*, https://arxiv.org/abs/1711.06456v4.
- Česnavičius–Scholze 2019: *Purity for flat cohomology*, https://arxiv.org/abs/1912.10932v3.
- Rydh 2013: *Existence and properties of geometric quotients*, J. Algebraic Geom. 22 (2013),
  629–669. Quotient locators here use the [2012-05-04 author manuscript](https://davidrydh.se/papers/quotients20120504.pdf),
  whose pagination is 1–36.
- Česnavičius 2020: *Grothendieck–Serre in the quasi-split unramified case*,
  https://arxiv.org/abs/2009.05299v7.
- Česnavičius 2021: *Macaulayfication of Noetherian schemes*, https://arxiv.org/abs/1810.04493v2.
- Boxer–Calegari–Gee–Pilloni 2021: *Abelian surfaces over totally real fields are potentially
  modular*, https://arxiv.org/abs/1812.09269v3.
- Klevdal–Patrikis 2024: *Compatibility of canonical ℓ-adic local systems on adjoint Shimura
  varieties*, https://arxiv.org/abs/2303.03863v2.
- Couveignes 2019: *Enumerating number fields*, https://arxiv.org/abs/1907.13617v2.
- Kisin 2017: *Mod p points on Shimura varieties of abelian type*, J. AMS 30 (2017), 819–914,
  https://doi.org/10.1090/jams/867. Section numbers and pages here are those of the
  [author manuscript](https://people.math.harvard.edu/~kisin/dvifiles/lr.pdf), whose pagination
  is 1–99.
- van Hoften 2024: *Mod p points on Shimura varieties of parahoric level*,
  https://arxiv.org/abs/2010.10496v4.
- Flicker–Scheiderer–Sujatha 1998: *Grothendieck's theorem on non-abelian H² and local-global
  principles*, J. AMS 11 (1998), 731–750, https://arxiv.org/abs/math/9803113v1. Section numbers and
  pages here are those of the arXiv version.
- Kottwitz 2014: *B(G) for all local and global fields*, https://arxiv.org/abs/1401.5728v1.
- Poonen 2017: *Rational points on varieties*, GSM 186, AMS.
- Cadman 2005: *Using stacks to impose tangency conditions on curves*,
  https://arxiv.org/abs/math/0312349v3.
- Kempf 1978: G. Kempf, *The Grothendieck–Cousin complex of an induced representation*,
  Adv. Math. 29 (1978), no. 3, 310–396, https://doi.org/10.1016/0001-8708(78)90021-X.
- Conrad 2005: *The Keel–Mori theorem via stacks*,
  https://math.stanford.edu/~conrad/papers/coarsespace.pdf.
- Abramovich–Olsson–Vistoli 2008: *Tame stacks in positive characteristic*,
  https://arxiv.org/abs/math/0703310v1.
- Alper 2013: J. Alper, [*Good moduli spaces for Artin stacks*](https://www.numdam.org/item/10.5802/aif.2833.pdf),
  Ann. Inst. Fourier 63 (2013), no. 6, 2349–2402; locators are to this version of record.
- Alper–Hall–Rydh 2020: J. Alper, J. Hall and D. Rydh, *A Luna étale slice theorem for algebraic
  stacks*, Ann. of Math. 191 (2020); section and page locators are to
  https://arxiv.org/abs/1504.06467v3.
- Rydh 2015: D. Rydh, *Noetherian approximation of algebraic spaces and stacks*, J. Algebra 422
  (2015); Theorem (8.7) is on p. 29 of https://arxiv.org/abs/0904.0227v4.
- Nitsure 2005: *Construction of Hilbert and Quot schemes*, https://arxiv.org/abs/math/0504590v1.
- Harpaz–Wittenberg 2023: *The Massey vanishing conjecture for number fields*,
  https://arxiv.org/abs/1904.06512v2.
- Kings–Sprang 2019: *Eisenstein–Kronecker classes, integrality of critical values of Hecke
  L-functions and p-adic interpolation*, https://arxiv.org/abs/1912.03657v4.
- Yun–Zhang 2017: *Shtukas and the Taylor expansion of L-functions*,
  https://arxiv.org/abs/1512.02683.
- Poonen–Stoll 1999: *The Cassels–Tate pairing on polarized abelian varieties*, Ann. of Math.
  150, 1109–1149, https://arxiv.org/abs/math/9911267.
- Bhargava–Gross–Wang 2017: *A positive proportion of locally soluble hyperelliptic curves over ℚ
  have no point over any odd degree extension*, https://arxiv.org/abs/1310.7692.
- Betts–Stix: *Galois sections and p-adic period mappings*,
  https://www.math.uni-frankfurt.de/~stix/research/preprints/.
- Benoist–Wittenberg 2020: *On the integral Hodge conjecture for real varieties, I*, Invent. Math.
  222.
- Benoist 2019: *The period-index problem for real surfaces*, Publ. IHÉS 130.
- Milne, *Algebraic Groups* (2017), https://www.jmilne.org/math/Books/iAG2017.pdf.
- Milne LEC: *Lectures on Étale Cohomology* (v2.21),
  https://www.jmilne.org/math/CourseNotes/LEC.pdf.
- Milne 2008: *Abelian Varieties* (course notes v2.00),
  https://www.jmilne.org/math/CourseNotes/AV.pdf.
- Milne AG 2024: J. S. Milne, [*Algebraic Geometry*](https://www.jmilne.org/math/CourseNotes/AG.pdf),
  course notes v6.10 (2024-11-11); Chapter 2, Proposition 2.42 to Remark 2.47, pp. 52–53.
- Milne CA 2020: J. S. Milne, [*A Primer of Commutative Algebra*](https://www.jmilne.org/math/xnotes/CA.pdf),
  v4.03 (2020); Theorem 8.1 and Remark 8.4, pp. 34–35.
- The Tau Ceti roadmaps cited by name are those of https://github.com/TauCetiProject/TauCetiRoadmap.
- BC22: Alexis Bouthier and Kęstutis Česnavičius, *Torsors on loop groups and the Hitchin
  fibration*, arXiv:1908.07480v4, preprint pagination, https://arxiv.org/pdf/1908.07480v4.
- BG80: Lucile Bégueri, *Dualité sur un corps local à corps résiduel algébriquement clos*,
  Mémoires de la SMF, nouvelle série 4 (1980), https://www.numdam.org/item/MSMF_1980_2_4__1_0.pdf.
- R70: Michel Raynaud, *Spécialisation du foncteur de Picard*, Publications Mathématiques de
  l’IHÉS 38 (1970), pp.27–76, https://www.numdam.org/item/PMIHES_1970__38__27_0/.
- SGA1: A. Grothendieck and M. Raynaud, *Revêtements étales et groupe fondamental (SGA 1)*,
  Lecture Notes in Math. 224 (1971); retyped edition, Documents Mathématiques 3, Société
  Mathématique de France (2003), arXiv:math/0206203v2, <https://arxiv.org/abs/math/0206203v2>.
  Printed pages of that edition are PDF pages minus 16.
- Silliman 2020: Jesse Silliman, *Group Ring Valued Hilbert Modular Forms*, arXiv:2009.14353 (2020),
  https://arxiv.org/abs/2009.14353; locators are to v2.

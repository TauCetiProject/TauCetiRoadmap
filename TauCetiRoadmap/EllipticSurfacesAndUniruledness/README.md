# Roadmap: elliptic surfaces, birational invariants and uniruledness

**Summary.** Let X be a smooth projective variety of dimension n over an algebraically closed
field k. Its plurigenera are P_m(X) = h⁰(X, ω_X^(⊗m)) and its Hodge numbers of type (p, 0) are
h^(p,0)(X) = h⁰(X, Ω^p_X). This roadmap proves, in every dimension and every characteristic, that
nonzero regular p-forms and pluricanonical forms pull back to nonzero forms along every dominant
separable rational map between smooth projective varieties of the same dimension, so that P_m and
h^(p,0) are birational invariants. It defines uniruled and separably uniruled varieties and proves
the first headline theorem: **a separably uniruled smooth projective variety has P_m = 0 for every
m ≥ 1**. In characteristic zero uniruled and separably uniruled agree, so a smooth
projective variety with some P_m > 0 (m ≥ 1) is not uniruled, and it satisfies generic-point
rigidity: if K ⊇ k is a field and φ : P¹_K → X is a morphism over k sending some K-point of P¹_K
to a point lying over the generic point of X, then φ is constant. In positive characteristic the
separability hypothesis cannot be dropped: the Fermat quartic surface in characteristic three is
unirational and has p_g = 1.

For a smooth projective surface S the roadmap also uses p_g = P_1, the irregularity
q = h¹(S, O_S), h^(1,0) = h⁰(S, Ω¹_S) and χ(O_S) = 1 − q + p_g; it proves that q and χ(O_S) are
birational invariants in every characteristic, and that the surface statements (P_n and h^(1,0)
are birational invariants, ruled surfaces have P_n = 0, a surface with some P_n > 0 is not
separably uniruled) are the case n = 2 of the general ones. With the Castelnuovo–Zariski
criterion it proves Zariski's form of Castelnuovo's theorem: **a separably unirational smooth
projective surface is rational, in every characteristic**; in characteristic zero
every unirational surface is rational.

The second part treats elliptic surfaces f : S → C over a smooth projective curve C of genus g, in
every characteristic. Here elliptic means that the generic fibre is smooth; the quasi-elliptic
fibrations of characteristics 2 and 3 have no j-invariant and are excluded. For a relatively
minimal elliptic fibration with a section (a Jacobian elliptic surface), the fundamental line
bundle 𝕃 = (R¹f_*O_S)^∨ has degree d = χ(O_S) ≥ 0, the surface is the minimal resolution of its
Weierstrass model, given by local Weierstrass equations y² + a₁xy + a₃y = x³ + a₂x² + a₄x + a₆
with aᵢ a local section of 𝕃^(⊗i), glued by changes of coordinates (globally, with
aᵢ ∈ H⁰(C, 𝕃^(⊗i)), when C = P¹ or char k ∉ {2, 3}); the discriminant Δ is a nonzero section of
𝕃^(⊗12), so deg Δ = 12χ(O_S), and Ogg's formula ord_p Δ = e(F_p) + δ_p identifies its local
orders with the fibre Euler numbers corrected by the Swan conductor δ_p, which vanishes unless
char k ∈ {2, 3}. The functional j-invariant j = c₄³/Δ has degree at
most 12d. When d > 0, q = g, p_g = g − 1 + d and P_n = n(2g − 2 + d) + 1 − g for n ≥ 1 when
2g − 2 + d > 0; over C = P¹ this reads q = 0 and p_g = d − 1. The second headline theorem, in
every characteristic: if f : X → P¹ is a relatively minimal elliptic fibration, with or without a
section, whose functional j-invariant has degree greater than 24, then χ(O_X) ≥ 3 and
p_g(X) ≥ 2. Hence X, and every smooth projective surface birational to it, is not separably
uniruled, and in characteristic zero not uniruled. Degree greater than 12 already gives p_g ≥ 1
and the same conclusion.

The roadmap consumes the genus-one fibration theory of NeronModelsAndSemistableAbelianVarietiesPartII:
the fibration carrier, the Kodaira fibre types, the canonical bundle formula, the degree of the
Hodge line and the regular minimal Jacobian fibration; its Castelnuovo–Zariski rationality
criterion is used in Layer 1. NeronModelsAndSemistableAbelianVarieties supplies the elliptic
conductor, its Swan part and Ogg's formula in every residue characteristic.
K3SurfacesAndSymplecticBoundedness supplies the comparison of a genus-one fibration with its
Jacobian, including χ(O_X) = χ(O_J). SchemeAndStackFoundations supplies coherent cohomology, Serre
duality, Riemann–Roch on curves and surfaces, Noether's formula and the reflexive extension
theorem. In the other direction, the GenusOneCurvesAndJacobians roadmap consumes the Weierstrass
data, Weierstrass models and invariants of Layer 3, and computes the functional j-invariant of the
genus-one fibration given by a binary quartic, to which the second headline applies. Layer 1 also
proves the birational invariance of two-forms and their vanishing on ruled surfaces, which
K3SurfacesAndSymplecticBoundedness asks SchemeAndStackFoundations to supply.

Layer 0 defines the invariants of smooth projective varieties and surfaces and computes them on
products. Layer 1 pulls forms back along rational maps, proves birational invariance and the
vanishing of plurigenera along P¹-families, and proves the surface rationality theorems. Layer 2
defines uniruledness and proves the non-uniruledness and generic-point rigidity theorems in every
dimension. Layer 3 develops Jacobian elliptic surfaces in every characteristic: Weierstrass data
and models, invariants, the discriminant with Ogg's formula, and the functional j-invariant.
Layer 4 combines these into the second headline.

## How to read the build

| Layer | Content | Characteristic |
| --- | --- | --- |
| 0 | Smooth projective varieties: Ω^p, ω, P_m, h^(p,0); surfaces: p_g, q, h^(1,0), χ and Serre duality identities; Hodge symmetry; Künneth and products | all; Hodge symmetry in characteristic zero |
| 1 | Pullback of forms along rational maps; birational invariance of P_m and h^(p,0) in every dimension; vanishing of P_m along P¹-families; birational invariance of q and χ for surfaces; separably unirational surfaces are rational | all |
| 2 | Uniruled and separably uniruled; P_m = 0 on separably uniruled varieties; generic-point rigidity, in every dimension | all; agreement and rigidity in characteristic zero |
| 3 | Jacobian elliptic surfaces, fundamental line bundle, Weierstrass data and models, invariants, discriminant and Ogg's formula, functional j-invariant, elliptic fibrations without section | all, for elliptic (not quasi-elliptic) fibrations; short Weierstrass form for char k ∉ {2, 3} |
| 4 | Degree of j against χ, p_g and uniruledness; rational and K3 cases over P¹ | all, for elliptic fibrations |

`Suggested.lean` states the invariants of smooth projective varieties and surfaces, the
uniruledness predicates, the injectivity and birational invariance theorems in every dimension,
the vanishing of plurigenera on separably uniruled varieties, generic-point rigidity, the surface
statements q = P_2 = 0 and rationality for separably unirational surfaces, the Weierstrass weight
and j-degree bounds over k[t], and the second headline for surfaces birational to a Jacobian
elliptic surface over P¹ (stated through function fields). The elliptic-surface statements of §§3.1, 3.3–3.5,
3.7, §4.2 and the case of §4.1 without a section use the genus-one fibration carrier of
NeronModelsAndSemistableAbelianVarietiesPartII §2.1 and are specified in this README.

## Conventions

1. **Base field.** k is an algebraically closed field. Every layer holds in every characteristic
   unless a statement says otherwise; statements marked "characteristic zero" assume `CharZero k`.
   In Layers 3 and 4 the fibrations are elliptic (Convention 7). When char k ∉ {2, 3} every
   genus-one fibration with regular generic fibre is elliptic
   (NeronModelsAndSemistableAbelianVarietiesPartII §4.16), the fibres are tame (δ_p = 0 in
   Convention 11) and Weierstrass data have a short form (§3.2).
2. **Varieties and surfaces.** A smooth projective variety of dimension n over k is a scheme `X`
   with `[X.Over (Spec (.of k))]` satisfying `IsSmoothProjectiveVariety k X n`: Mathlib's
   `SmoothOfRelativeDimension n` and `GeometricallyIntegral` for `X ↘ Spec (.of k)`, and Tau Ceti's
   `Scheme.IsProjectiveOver k`. A smooth projective surface is the case n = 2
   (`IsSmoothProjectiveSurface`). Over algebraically closed k geometric integrality is integrality.
   A curve is a smooth projective integral scheme of dimension one over k, with genus
   `Scheme.genus k C = h¹(C, O_C)` (Tau Ceti `AlgebraicGeometry/Cohomology/Genus.lean`).
3. **Differentials and the canonical sheaf.** Ω¹_X is Tau Ceti's `Scheme.relativeDifferentials k X`,
   finite locally free of rank n by `FiniteLocallyFreeSheaf.relativeDifferentials`, and
   Ω^p_X = ⋀^p Ω¹_X is Tau Ceti's `SheafOfModules.exteriorPower X.sheaf p` applied to it. The
   canonical sheaf is
   `canonicalSheaf k X := FiniteLocallyFreeSheaf.det (FiniteLocallyFreeSheaf.relativeDifferentials k X)`,
   that is ω_X = Ω^n_X. It is identified with SchemeAndStackFoundations §2.20's
   `relativeDualizingModule` by `relativeDualizingModule_smooth`, and Serre duality is used only
   through that identification. ω_X^(⊗0) = O_X and ω_X^(⊗(m+1)) = ω_X^(⊗m) ⊗ ω_X, with Tau Ceti's
   `InvertibleSheaf.tensorProduct`. Negative powers use `InvertibleSheaf.dual`.
4. **Invariants.** All dimensions are over k of Tau Ceti's `Scheme.Modules.Cohomology`:
   P_m = h⁰(ω^(⊗m)) for m ≥ 0 (so P_0 = 1) and h^(p,0) = h⁰(Ω^p). For a surface S, p_g = P_1,
   q = h¹(O_S), h^(1,0) = h⁰(Ω¹_S), and χ(O_S) = h⁰(O) − h¹(O) + h²(O), Tau Ceti's
   `Scheme.Modules.eulerCharBelow k S O_S 3`. The letter q always means h¹(O_S), as in Hartshorne,
   Remark III.7.12.3, and Bombieri–Mumford. In positive characteristic h^(1,0) and q are distinct invariants and
   no relation between them is asserted; in characteristic zero they agree (§0.3).
5. **Birational maps.** Rational and partial maps are Mathlib's `Scheme.RationalMap` and
   `Scheme.PartialMap`; dominance is `RationalMap.IsDominant`. A birational map over k between
   surfaces is a `Scheme.PartialIso` satisfying `PartialIso.IsOver` for the two structure
   morphisms; the same applies to varieties of any dimension. A dominant rational map φ : X ⇢ Z of
   integral schemes of finite type over k is separable when k(X) is a separable extension of k(Z)
   along φ; this is equivalent to the existence of a representative whose underlying morphism is
   smooth on a dense open, and `Suggested.lean` uses the second form. A variety of dimension n is
   unirational (separably unirational) when it admits a dominant (separable) rational map from
   P^n_k, equivalently from (P¹_k)^n. A surface is rational when it is birational over k to P²_k,
   equivalently to P¹_k × P¹_k (Mathlib's `Scheme.BirationalOver`, the form `Suggested.lean` uses),
   and ruled over a curve C when it is birational over k to P¹ × C; P¹_k is Tau Ceti's
   `projectiveLine k`.
6. **Uniruledness.** X integral of finite type over k is uniruled when there are an integral
   scheme Y of finite type over k with dim Y + 1 = dim X and a dominant rational map
   P¹_k ×_k Y ⇢ X over k; it is separably uniruled when the map can be chosen separable
   (Kollár, Definition IV.1.1). Dimensions are Mathlib's `topologicalKrullDim`.
7. **Elliptic fibrations.** A genus-one fibration is NeronModelsAndSemistableAbelianVarietiesPartII
   §2.1's carrier: a proper flat f : S → C from a smooth projective surface onto a curve whose
   generic fibre is regular, geometrically integral, with H⁰ = k(C) and arithmetic genus one. It
   is elliptic when the generic fibre is smooth, quasi-elliptic otherwise (possible only in
   characteristics 2 and 3, NeronModelsAndSemistableAbelianVarietiesPartII §4.16), and relatively
   minimal when no fibre contains a (−1)-curve. A Jacobian elliptic surface is a relatively minimal elliptic fibration together
   with a section O : C → S. Fibres F_p = f⁻¹(p) are scheme-theoretic.
8. **Fundamental line bundle.** For a Jacobian elliptic surface, 𝕃 := (R¹f_*O_S)^∨ (Miranda's
   fundamental line bundle). NeronModelsAndSemistableAbelianVarietiesPartII §4.1 writes
   R¹f_*O = L ⊕ T; for a Jacobian surface T = 0 and 𝕃 = L⁻¹, so deg 𝕃 = χ(O_S). Write d = deg 𝕃.
9. **Weierstrass data.** The coefficient aᵢ has weight i: Weierstrass data with line bundle 𝕃
   consist of an open affine cover (Uₐ) of C and on each Uₐ a Weierstrass equation whose
   coefficient aᵢ is a section of 𝕃^(⊗i) over Uₐ, i ∈ {1, 2, 3, 4, 6}, such that on Uₐ ∩ U_b the two
   equations differ by a change of coordinates x ↦ x + r, y ↦ y + sx + t with r, s, t sections of
   𝕃², 𝕃, 𝕃³ (Mathlib's `WeierstrassCurve.VariableChange` with u = 1, in graded form;
   Cossec–Dolgachev–Liedtke, §4.4, (4.4.8)). The data are split when one equation on U = C
   suffices, so that aᵢ ∈ H⁰(C, 𝕃^(⊗i)); every datum is split when C = P¹ or char k ∉ {2, 3}
   (§3.2), but not in general. The quantities b₂, b₄, b₆, b₈, c₄, c₆, Δ are Mathlib's
   `WeierstrassCurve` polynomials; c₄, c₆ and Δ are invariant under the gluing changes and so are
   global sections of 𝕃⁴, 𝕃⁶ and 𝕃¹², read in the graded ring ⊕_n H⁰(C, 𝕃^(⊗n)). Over P¹ with 𝕃 = O(d), in the chart with coordinate t the data are polynomials with
   deg aᵢ ≤ i·d; at s = 1/t the coefficients are aᵢ′(s) = s^(i·d) aᵢ(1/s), and Δ′(s) = s^(12d) Δ(1/s).
   For d = 1 this is NeronModelsAndSemistableAbelianVarietiesPartII §4.10's weight convention.
   Weierstrass data are minimal at a closed point p when no admissible change of coordinates makes
   ord_p aᵢ ≥ i for every i; in characteristic not 2 or 3, after completing the square and the cube
   to y² = x³ + Ax + B with A = −c₄/48, B = −c₆/864, minimality at p means ord_p A < 4 or ord_p B < 6.
10. **The j-invariant.** j = c₄³/Δ, Mathlib's `WeierstrassCurve.j` convention, so the curve
    y² = x³ + x has j = 1728 and y² = x³ + 1 has j = 0; Miranda's J is j/1728. The functional
    j-invariant of an elliptic fibration f : X → C is the j-invariant of the Jacobian of its generic
    fibre, an element of k(C). For C = P¹ its degree is `ratFuncMapDegree j = max(deg num, deg denom)`
    of j in lowest terms, which is the degree of the induced morphism P¹ → P¹ when j is
    nonconstant and 0 when j is constant. The fibration is isotrivial when j is constant.
11. **Fibre Euler numbers.** For a Kodaira symbol (EllipticCurves Layer 4's `ReductionSymbol`), set
    e(I₀) = 0, e(Iₙ) = n (n ≥ 1), e(II) = 2, e(III) = 3, e(IV) = 4, e(Iₙ*) = n + 6 (n ≥ 0),
    e(IV*) = 8, e(III*) = 9, e(II*) = 10. Equivalently e = m − 1 + ε, where m is the number of
    geometric components of the symbol and ε = 0, 1, 2 for good, multiplicative and additive
    reduction. These are the topological Euler numbers of the fibres over ℂ and the ℓ-adic Euler
    characteristics of the fibres in every characteristic
    (NeronModelsAndSemistableAbelianVarieties §5.3c), but here they are combinatorial labels. For a
    closed point p of C, δ_p is the Swan conductor δ(E) of NeronModelsAndSemistableAbelianVarieties
    §5.3a for the generic fibre over the completed local field k((t_p)); δ_p = 0 when
    char k ∉ {2, 3}, at good or multiplicative reduction, and when char k = 0.

## Layer 0: varieties, surfaces and their numerical invariants

### 0.1 The canonical sheaf and the invariants

Define `IsSmoothProjectiveVariety`, `IsSmoothProjectiveSurface`, `differentialForms` (Ω^p),
`canonicalSheaf`, `canonicalPower`, `plurigenus`, `hodgeNumberZero` (h^(p,0)), and for surfaces
`geometricGenus`, `irregularity`, `hodgeOneZero` and `eulerCharStructureSheaf`, as in the
Conventions and `Suggested.lean`. Prove the basic API for a smooth projective variety X of
dimension n:

- Ω^p_X is finite locally free of rank C(n, p), Ω^0 = O_X, Ω^1 = Ω¹_X (Tau Ceti
  `SheafOfModules.exteriorPowerZeroIso`, `exteriorPowerOneIso`), Ω^p = 0 for p > n, and
  Ω^n_X ≅ ω_X; hence h^(0,0) = 1, h^(n,0) = P_1 and `hodgeOneZero = hodgeNumberZero 1` for
  surfaces.
- Finiteness: every coherent cohomology group of X is finite dimensional and vanishes in degrees
  above n (SchemeAndStackFoundations §2.6), so the `finrank` in each definition is the honest
  dimension.
- h⁰(X, O_X) = 1, since X is proper and integral over algebraically closed k (Tau Ceti
  `finrank_cohomology_zero_trivial_eq_one_of_surjective`); hence P_0 = 1.
- Invariance under isomorphisms over k: an isomorphism X ≅ X′ over k induces isomorphisms
  Ω^p_(X′) → Ω^p_X, ω_(X′)^(⊗m) → ω_X^(⊗m) and equalities of all invariants.
- Invariance under extension of algebraically closed fields k ⊆ K: X_K is a smooth projective
  variety over K, Ω^p and ω commute with base change (Tau Ceti
  `isIso_pullbackExteriorPowerComparison_app`), and every invariant is unchanged, by flat base
  change of coherent cohomology (Tau Ceti `cohomologyBaseChangeLinearEquiv`).
- `canonicalSheaf` agrees with Ω^n and with `relativeDualizingModule` (Convention 3).

**Checks.**

- Pⁿ: ω = O(−n − 1), so P_m = 0 for m ≥ 1, and h^(p,0) = 0 for 1 ≤ p ≤ n. For surfaces: P²
  has q = 0, χ = 1, and P¹ × P¹ (ω = O(−2, −2)) the same values.
- A smooth surface of degree m in P³ has ω = O(m − 4), q = 0 and
  p_g = h⁰(P³, O(m − 4)) = (m − 1)(m − 2)(m − 3)/6: the quartic has p_g = 1 and χ = 2, the quintic
  p_g = 4 and χ = 5. The cubic has p_g = 0 and is rational.
- An abelian variety A of dimension g has Ω¹_A ≅ O_A^g, so h^(p,0) = C(g, p) and P_m = 1 for every
  m. An abelian surface has p_g = 1, q = 2, h^(1,0) = 2 and χ = 0.
- A smooth hypersurface of degree n + 2 in P^(n+1) has ω ≅ O and P_m = 1 for every m.
- P_0 = 1 for every variety, so the hypothesis m ≥ 1 in §§1.3 and 2.3 is necessary.

*Needs:* SchemeAndStackFoundations §§2.6, 2.20; Tau Ceti `Scheme.relativeDifferentials`,
`SheafOfModules.exteriorPower`, `FiniteLocallyFreeSheaf.det`, `InvertibleSheaf.tensorProduct`,
`Scheme.Modules.Cohomology`, `Scheme.Modules.eulerCharBelow`, `cohomologyBaseChangeLinearEquiv`.

### 0.2 Serre duality identities

For a smooth projective surface S prove h²(O_S) = p_g, h²(ω_S) = 1, h^i(ω^(⊗n)) =
h^(2−i)(ω^(⊗(1−n))), and χ(O_S) = 1 − q + p_g (`eulerCharStructureSheaf_eq`). Prove
h²(Ω¹) = h^(1,0) and h¹(Ω¹) finite, and record χ(ω_S) = χ(O_S).

Apply SchemeAndStackFoundations §2.20's `cm_serre_duality` for locally free sheaves to O_S and
ω^(⊗n), through the identification of Convention 3. For Ω¹, the wedge pairing
Ω¹ ⊗ Ω¹ → Ω² = ω is perfect because Ω¹ has rank two, so (Ω¹)^∨ ⊗ ω ≅ Ω¹ and
h²(Ω¹) = h⁰((Ω¹)^∨ ⊗ ω) = h^(1,0).

**Checks.**

- For P², h²(O) = h⁰(O(−3)) = 0, and χ = 1 − 0 + 0 = 1.
- For a quartic K3, h²(O) = h⁰(ω) = 1, and χ = 1 − 0 + 1 = 2.
- Omitting the H² term would give χ = 1 for the quartic; the truncation `eulerCharBelow _ _ _ 2`
  is the curve Euler characteristic and is not used here.

*Needs:* §0.1; SchemeAndStackFoundations §2.20 (`cm_serre_duality`,
`relativeDualizingModule_smooth`).

### 0.3 Hodge symmetry in characteristic zero

In characteristic zero prove `hodgeNumberZero_eq_finrank_cohomology`: for a smooth projective
variety X and every p, h⁰(X, Ω^p_X) = h^p(X, O_X), the instance h^(p,0) = h^(0,p) of Hodge
symmetry. For surfaces this gives `hodgeOneZero_eq_irregularity`, h^(1,0)(S) = q(S), and
h⁰(ω) = h²(O).

Reduce to k = ℂ: X is defined over a finitely generated subfield k₀ ⊆ k, which embeds in ℂ, and
by §0.1 the invariants are unchanged under the extensions k₀ ⊆ k and k₀ ⊆ ℂ (descent of the
dimensions along k₀ → k uses flat base change from the model over k₀, constructed by
SchemeAndStackFoundations §0.9). Over ℂ compare algebraic and analytic coherent cohomology by
projective GAGA (ComplexComparisonPartII §C1.9) and apply Hodge symmetry on the compact Kähler
manifold X^an (ComplexKahlerGeometry K6.1, with the Fubini–Study Kähler structure on a complex
submanifold of ℂPⁿ, K7.2 and K6.0).

**Checks.**

- For C × D with curves of genera g, h, both sides equal g + h (§0.4).
- For an abelian variety of dimension g both sides equal C(g, p).
- No positive-characteristic statement is made: the proof uses an embedding of a field of
  definition into ℂ.

*Needs:* §0.1; SchemeAndStackFoundations §0.9; ComplexComparisonPartII §C1.9; ComplexKahlerGeometry
K6.1, K6.0, K7.2.

### 0.4 Künneth and products

Prove the coherent Künneth formula for schemes over a field: for quasi-compact schemes X, Y over
k with affine diagonal and quasi-coherent F on X, G on Y,
H^n(X ×_k Y, pr₁*F ⊗ pr₂*G) ≅ ⊕_(p+q=n) H^p(X, F) ⊗_k H^q(Y, G), naturally in F and G (Stacks,
Lemma 33.29.1, tag 0BED). SchemeAndStackFoundations does not state it, so it is built here. This is
the statement that CrystallineCohomologyPartII (§6.8, and `gap:quasi-coherent-kunneth` in its
supplier contract "From TauCetiRoadmap.SchemeAndStackFoundations") asks SchemeAndStackFoundations to
provide; this section proves it.

For schemes X, Y smooth over k prove Ω¹_(X×Y) ≅ pr₁*Ω¹_X ⊕ pr₂*Ω¹_Y, hence
Ω^p_(X×Y) ≅ ⊕_(i+j=p) pr₁*Ω^i_X ⊗ pr₂*Ω^j_Y, ω_(X×Y) ≅ pr₁*ω_X ⊗ pr₂*ω_Y and
ω^(⊗m) ≅ pr₁*ω_X^(⊗m) ⊗ pr₂*ω_Y^(⊗m). For smooth projective X, Y deduce
P_m(X × Y) = P_m(X) · P_m(Y) and h^(p,0)(X × Y) = Σ_(i+j=p) h^(i,0)(X) h^(j,0)(Y). The case used in
§1.3: for every Y smooth over k with Y affine and every m ≥ 1,
H⁰(P¹ × Y, ω_(P¹×Y)^(⊗m)) ≅ H⁰(P¹, O(−2m)) ⊗_k H⁰(Y, ω_Y^(⊗m)) = 0.

For curves C, D of genera g, h this gives P_n(C × D) = h⁰(C, ω_C^(⊗n)) · h⁰(D, ω_D^(⊗n)),
p_g = gh, q = h^(1,0) = g + h and χ = (1 − g)(1 − h). In particular P_n(P¹ × C) = 0 for every
n ≥ 1 and every curve C, and q(P¹ × C) = h^(1,0)(P¹ × C) = g(C).

**Checks.**

- P¹ × P¹: P_n = 0, q = 0, χ = 1, agreeing with §0.1.
- E × E′ for elliptic curves: p_g = 1, q = 2, χ = 0, an abelian surface as in §0.1.
- C × D with g = h = 2: p_g = 4, q = 4, χ = 1, and P_2 = 3 · 3 = 9.
- P¹ × C has P_2 = h⁰(P¹, O(−4)) · h⁰(C, ω_C^(⊗2)) = 0 even when g(C) ≥ 2: the vanishing comes
  from the P¹ factor. Likewise P_m(P¹ × Y) = 0 for every smooth projective Y and m ≥ 1, while
  h^(p,0)(P¹ × Y) = h^(p,0)(Y) need not vanish.

*Needs:* §0.1; SchemeAndStackFoundations §2.6; Mathlib `Limits.pullback` and the base-change
comparison `KaehlerDifferential.tensorKaehlerEquiv`, applied to both factors; Tau Ceti
`relativeDifferentialsRestrictIso`; SchemeAndStackFoundations §3.3 for h⁰(C, ω_C^(⊗n)) by
Riemann–Roch.

### Examples

For the blowup S′ of a quartic K3 at a point, the invariants are p_g = 1, q = 0, χ = 2 and P_n = 1,
as for the quartic, while K² changes from 0 to −1; §1.2 and §1.4 explain the first four equalities.

### Dependencies

SchemeAndStackFoundations §§0.9, 2.6, 2.20, 3.3; ComplexComparisonPartII §C1.9; ComplexKahlerGeometry
K6.0, K6.1, K7.2; Tau Ceti cohomology, line-bundle and differential APIs.

## Layer 1: pullback of forms and birational invariance

### 1.1 Rational maps from smooth varieties and pullback of forms

Let X be a smooth integral scheme of finite type over k, Z proper over k, and φ : X ⇢ Z a
rational map over k. Prove that φ is defined on an open U ⊆ X whose complement has codimension at
least two: the local ring of X at each codimension-one point is a discrete valuation ring and Z is
proper (Mathlib's valuative criterion `UniversallyClosed.eq_valuativeCriterion`; Hartshorne,
Lemma V.5.1 for birational maps from normal projective varieties, and the proof of Theorem II.8.19
in every dimension). Prove that
restriction H⁰(X, F) → H⁰(U, F) is an isomorphism for every locally free F on X
(SchemeAndStackFoundations §0.6 `reflexive_extension_of_depth`, since a regular local ring of
dimension at least two has depth at least two).

For Z smooth, define the pullback of forms φ* : H⁰(Z, Ω^p_Z) → H⁰(X, Ω^p_X) for every p as the
composite of pullback of sections along φ|_U, the map φ|_U* Ω^p_Z → Ω^p_U induced by ⋀^p of the
canonical map on differentials, and the inverse of restriction. When dim X = dim Z = n, define
φ* : H⁰(Z, ω_Z^(⊗m)) → H⁰(X, ω_X^(⊗m)) in the same way from det(dφ) : φ*ω_Z → ω_X. Prove:

- Agreement on morphisms: for a morphism X → Z these are the ordinary pullbacks.
- Independence of the representative: equivalent partial maps give the same φ*.
- Functoriality: (ψ ∘ φ)* = φ* ∘ ψ* when φ is dominant, so that ψ ∘ φ is defined (Mathlib
  `RationalMap.comp`).
- Compatibility with products: φ*(α ∧ β) = φ*α ∧ φ*β, and φ*(αβ) = φ*α · φ*β for pluricanonical
  forms.

**Checks.**

- The identity rational map induces the identity on forms.
- For the projection P¹ × C → C and a one-form α on C, the pullback is pr₂*α, nonzero when α is.
- A constant map P¹ → Z pulls back every form of positive degree to zero.

*Needs:* §0.1; SchemeAndStackFoundations §0.6; Mathlib `Scheme.RationalMap`,
`RationalMap.comp`, `UniversallyClosed.eq_valuativeCriterion`; Tau Ceti
`Scheme.relativeDifferentials` functoriality, `SheafOfModules.exteriorPower` and
`FiniteLocallyFreeSheaf.det`.

### 1.2 Injectivity along separable dominant maps; birational invariance of P_m and h^(p,0)

Let φ : X ⇢ Z be a dominant separable rational map of smooth projective varieties over k. Prove
that φ is smooth on a dense open subset of its domain, so dφ : φ*Ω¹_Z → Ω¹_X is injective with
locally free cokernel there, and deduce that φ* is injective on every H⁰(Ω^p). When
dim X = dim Z, φ is étale on a dense open, dφ is an isomorphism there, and φ* is also injective on
every H⁰(ω^(⊗m)). Conclude h^(p,0)(Z) ≤ h^(p,0)(X) always, and P_m(Z) ≤ P_m(X) when
dim X = dim Z; `plurigenus_le_and_hodgeNumberZero_le_of_isDominant` states both inequalities in
the case dim X = dim Z. Conclude also `plurigenus_eq_of_partialIso` and
`hodgeNumberZero_eq_of_partialIso`: P_m and h^(p,0) are invariant under birational maps over k
between smooth projective varieties of every dimension (Hartshorne, Theorem II.8.19 and
Exercise II.8.8).

For the étale locus use that a dominant generically finite separable morphism of smooth varieties
of the same dimension is unramified at the generic point, so the cokernel of dφ is a torsion
sheaf; in general, a dominant separable morphism of integral schemes of finite type over k is
smooth at the generic point of the source. A nonzero section of a locally free sheaf on an
integral scheme does not vanish on a dense open set.

The surface statements are the case n = 2: P_n, p_g and h^(1,0) are birational invariants of
smooth projective surfaces (`plurigenus_eq_of_partialIso`, `hodgeOneZero_eq_of_partialIso`), and
P_n(S) ≤ P_n(X), h^(1,0)(S) ≤ h^(1,0)(X) along a dominant separable rational map X ⇢ S of surfaces
(`plurigenus_le_and_hodgeOneZero_le_of_isDominant`).

**Checks.**

- In characteristic p > 0 the relative Frobenius F : A → A^(p) of an abelian variety is dominant
  and purely inseparable; it pulls every one-form back to zero because d(x^p) = 0, although
  h^(1,0)(A^(p)) = dim A. The separability hypothesis is therefore necessary.
- A birational map is separable, so the inequality becomes equality in both directions.
- For a double cover of P² branched along a smooth sextic (characteristic not 2), the cover is a K3
  surface with p_g = 1 while P² has p_g = 0: the inequality goes in the stated direction only.
- The projection P¹ × C → C shows that h^(p,0) can be compared across dimensions, while P_m cannot:
  P_1(C) = g(C) but P_1(P¹ × C) = 0.

*Needs:* §1.1; Mathlib `Etale`, `Smooth`; Tau Ceti `Scheme.Hom.functionFieldMap`.

### 1.3 Vanishing of plurigenera along P¹-families

Prove `plurigenus_eq_zero_of_isSeparablyUniruled`: let X be a smooth projective variety of
dimension n, Y an integral scheme of finite type over k of dimension n − 1, and Φ : P¹ × Y ⇢ X a
dominant separable rational map over k. Then P_m(X) = 0 for every m ≥ 1 (Kollár, Corollary
IV.1.11).

Y is generically smooth over the perfect field k, so replace Y by a smooth affine dense open Y°;
Φ stays dominant and separable. By §1.1 applied to the smooth source P¹ × Y° and proper X, Φ is
defined off a closed subset of codimension at least two, and every pluricanonical form on X pulls
back to a regular section of ω_(P¹×Y°)^(⊗m). This pullback is injective by the argument of §1.2
(Φ is étale on a dense open, since both sides have dimension n), and its target is zero by §0.4.
No smooth projective model of Y is needed.

Surface corollaries. If S admits a dominant separable rational map from P¹ × C for some curve C,
then P_n(S) = 0 for every n ≥ 1 and h^(1,0)(S) ≤ g(C) (§1.2). If S is ruled over C, then
P_n(S) = 0 for every n ≥ 1, h^(1,0)(S) = g(C) and, with §1.4, q(S) = g(C). If S is rational,
P_n(S) = 0 for n ≥ 1 and q(S) = h^(1,0)(S) = 0. For smooth projective surfaces, §§1.2–1.3 prove the
statements that K3SurfacesAndSymplecticBoundedness's `gap:ruled-surface-two-forms` (Part II
§birational-surface-forms) asks SchemeAndStackFoundations to provide, by a different route:
invariance by pulling forms back along rational maps and extending them across codimension two
(§1.1) rather than by factorization into point blowups, and vanishing by §0.4's Künneth formula.

**Checks.**

- Pⁿ and every smooth projective variety birational to P¹ × Y have P_m = 0 for m ≥ 1.
- The Hirzebruch surfaces F_e are rational: P_n = 0 and q = 0.
- An abelian variety, a K3 surface and a smooth quintic surface have P_1 > 0, so none of them is
  dominated separably by P¹ × Y with dim Y = dim X − 1.
- P¹ × E for an elliptic curve E is ruled over E with q = 1 and P_n = 0; it is not rational,
  because q ≠ 0.

*Needs:* §§0.4, 1.1, 1.2, 1.4; Mathlib `Smooth` (generic smoothness over a perfect field).

### 1.4 Birational invariance of q, h²(O) and χ in every characteristic

Prove `irregularity_eq_of_partialIso` and `eulerCharStructureSheaf_eq_of_partialIso`:
h^i(S, O_S) for i = 0, 1, 2, and hence q, p_g = h²(O) and χ(O_S), are invariant under birational
maps over k between smooth projective surfaces, in every characteristic. Record K²_(S′) = K²_S − 1 for a point blowup S′ → S.

Use NeronModelsAndSemistableAbelianVarietiesPartII §4.0: a birational map of smooth projective
surfaces over algebraically closed k has a common resolution by point blowups (Stacks, Lemmas
54.17.1–54.17.2, tags 0C5R and 0C5S), and for a point
blowup π : S′ → S one has π_*O_(S′) = O_S and R^iπ_*O_(S′) = 0 for i > 0, together with
K_(S′) = π*K_S + E and E² = −1. Leray (SchemeAndStackFoundations §2.2) then gives
H^i(S′, O) ≅ H^i(S, O).

**Checks.**

- Blowing up P² once keeps (q, p_g, χ) = (0, 0, 1) and changes K² from 9 to 8; it agrees with
  NeronModelsAndSemistableAbelianVarietiesPartII §4.0's coherent vanishing for rational surfaces.
- χ is birationally invariant but K² is not, so Noether's formula 12χ = K² + c₂ forces c₂ to grow
  by one under a point blowup.

*Needs:* NeronModelsAndSemistableAbelianVarietiesPartII §4.0 (common resolution, point-blowup
cohomology, canonical class of a blowup); SchemeAndStackFoundations §§2.2, 5.10.

### 1.5 Rational surfaces and Castelnuovo's criterion

Prove that a rational surface has q = P_2 = 0 (§§1.3–1.4). The converse, Castelnuovo's rationality
criterion (Beauville, Theorem V.1, over ℂ) in the characteristic-free form of Zariski (Zariski
1958: a smooth projective surface over an algebraically closed field with q = P_2 = 0 is
rational), is consumed from NeronModelsAndSemistableAbelianVarietiesPartII §6.1, which owns it;
HilbertModularSurfaces consumes it from the same place.

**Theorem (Castelnuovo; Zariski in positive characteristic).** A separably unirational smooth
projective surface S over k is rational, in every characteristic (Zariski 1958; Liedtke,
Theorem 9.2): `birationalOver_of_separablyUnirational`, with rationality as birationality over k
to P¹ × P¹ (Convention 5). In characteristic zero every dominant rational map is separable, so
every unirational surface is rational.

Prove `irregularity_eq_zero_and_plurigenus_two_eq_zero_of_separablyUnirational`: q(S) = 0 and
P_2(S) = 0, and conclude by the criterion. Let P¹ × P¹ ⇢ S be dominant and separable.

- P_2(S) ≤ P_2(P¹ × P¹) = 0 by §1.2, so p_g(S) = h²(S, O_S) = 0 (§0.2).
- The Picard scheme Pic_S of S exists (ComplexComparisonPartII §C3.2d.2); prove here that its
  tangent space at the identity is H¹(S, O_S) and that it is smooth when H²(S, O_S) = 0 (Kleiman,
  *The Picard scheme*, Theorem 5.11 and Proposition 5.19). Hence q(S) = dim Pic⁰_S, and Pic⁰_S is
  an abelian variety (Kleiman, Theorem 5.4, for normal S).
- Resolve the map by a morphism π : X → S from a smooth projective surface X obtained from
  P¹ × P¹ by point blowups (§1.1 and NeronModelsAndSemistableAbelianVarietiesPartII §4.0). Over
  the dense open S° ⊆ S over which π is finite, π is finite flat of some degree e, and the norm
  of line bundles satisfies Nm_π ∘ π* = (·)^e on Pic(S°) = Pic(S) (complement of finitely many
  points of a smooth surface). Pic(X) is discrete (generated by the two rulings and the
  exceptional curves), so π* kills Pic⁰_S and Pic⁰_S(k) is killed by e; an abelian variety with
  this property is a point. So q(S) = 0.

This is the route of Liedtke, proof of Theorem 9.2 (Albanese triviality plus Castelnuovo–Zariski),
with the Albanese replaced by Pic⁰. The separability enters only through §1.2: without it P_2 can
be positive.

**Checks.**

- The Fermat quartic in characteristic three is unirational (K3Surfaces, Layer 0, Examples; Shioda
  1974 for Fermat surfaces of degree p^ν + 1 in characteristic p) with p_g = 1, so it is not
  rational; the dominant map P² ⇢ S is inseparable and kills its two-form. The separability
  hypothesis is necessary in positive characteristic, and Zariski's surfaces z^p = f(x, y) give
  further unirational nonrational examples in every characteristic p (Zariski 1958).
- An Enriques surface has q = p_g = 0 but P_2 = 1 (EnriquesSurfaces, Conventions), so q = p_g = 0
  alone does not imply rationality; the criterion needs P_2.
- P² is separably unirational and rational; P¹ × E is separably uniruled but not unirational, and
  q(P¹ × E) = 1 ≠ 0.

*Needs:* §§0.2, 1.1–1.4; NeronModelsAndSemistableAbelianVarietiesPartII §§4.0, 6.1
(Castelnuovo–Zariski); ComplexComparisonPartII §C3.2d.2 (representability of the Picard functor);
SchemeAndStackFoundations §§2.2, 2.6.

### Examples

For S = P¹ × C with g(C) = 2, q = 2 and P_n = 0; for a rational elliptic surface (§3.4, d = 1,
C = P¹) q = 0 and P_2 = 0, consistent with §1.5.

### Dependencies

Layer 0; NeronModelsAndSemistableAbelianVarietiesPartII §§4.0, 6.1; ComplexComparisonPartII
§C3.2d.2; SchemeAndStackFoundations §§0.6, 2.2, 2.6, 5.10; Mathlib rational maps, valuative
criterion and generic smoothness.

## Layer 2: uniruledness

### 2.1 Uniruled and separably uniruled varieties

Define `IsUniruled k X` and `IsSeparablyUniruled k X` as in Convention 6 and `Suggested.lean`.
Prove the API:

- Separably uniruled implies uniruled; separably unirational implies separably uniruled.
- Birational invariance: if X and X′ are birational over k, X is (separably) uniruled iff X′ is.
- Domination: if X is (separably) uniruled and X ⇢ Z is a dominant (separable) rational map with
  dim Z = dim X, then Z is (separably) uniruled.
- Family criterion: let X be integral, proper over k, of dimension n, T an integral scheme of
  finite type over k and Φ : P¹ × T → X a dominant morphism over k such that Φ is nonconstant on
  P¹ × {t} for t in a dense open subset of T. Then X is uniruled (Kollár, §IV.1). Proof: if
  dim T > n − 1, a general fibre of Φ has positive dimension and is not contained in a slice
  P¹ × {t}, so its image in T has positive dimension; a general hyperplane section T₁ of T
  (irreducible when dim T ≥ 2 by Bertini's irreducibility theorem, LefschetzPencilsAndVanishingCycles
  §5.1, spread to a dense open set of hyperplanes by Stacks, Lemma 37.27.5, tag 0559) meets it,
  so P¹ × T₁ → X is still dominant. Induct down to dim T = n − 1.
- Normal form for surfaces: S is (separably) uniruled iff there are a curve C and a dominant
  (separable) rational map P¹ × C ⇢ S. Replace Y by the smooth projective model of the normalization
  of its reduced one-dimensional function field (AlgebraicCurves Layer 12, the scheme and
  function-field dictionary).
- P¹ × Y is separably uniruled for every Y; ruled and rational surfaces are separably uniruled.

**Checks.**

- P² is separably uniruled: it is birational to P¹ × P¹, which is P¹ × Y with Y = P¹.
- The Fermat quartic in characteristic three is uniruled (it is unirational) and, by §2.3, not
  separably uniruled: the two notions differ in positive characteristic.
- In the family criterion the nonconstancy hypothesis is necessary: the constant family
  P¹ × X → X, (s, x) ↦ x, is dominant for every X.

*Needs:* Layer 1 for birational maps; AlgebraicCurves Layer 12; LefschetzPencilsAndVanishingCycles
§5.1; Mathlib `Scheme.PartialMap`, `IsDominant`, `Smooth`, `topologicalKrullDim`.

### 2.2 Agreement in characteristic zero

Prove `isUniruled_iff_isSeparablyUniruled` in characteristic zero, for integral schemes locally of
finite type over k: a dominant morphism of integral schemes of finite type over a field of
characteristic zero is smooth on a dense open subset of the source (generic smoothness, Hartshorne,
§III.10), applied on an affine open of the domain of the rational map.

**Checks.**

- In characteristic zero every finitely generated field extension is separable, so the smooth locus
  of a dominant morphism of varieties is nonempty; in characteristic p the Frobenius of §1.2 is
  dominant and nowhere smooth.

*Needs:* §2.1; Mathlib `Smooth`; GenericDoublePointInterpolation §2.0 (relative generic
smoothness).

### 2.3 Plurigenera of separably uniruled varieties

Prove `plurigenus_eq_zero_of_isSeparablyUniruled`: a separably uniruled smooth projective variety
X has P_m(X) = 0 for every m ≥ 1 (Kollár, Corollary IV.1.11); so, by contraposition, if P_m(X) > 0
for some m ≥ 1, X is not separably uniruled. In characteristic zero,
`not_isUniruled_of_plurigenus_pos`: if P_m(X) > 0 for some m ≥ 1, X is not uniruled.

The first statement is §1.3 applied to the map in the definition of separable uniruledness. In
characteristic zero apply §2.2. For surfaces, the case n = 2, m = 1: p_g(S) > 0 implies S is not
uniruled in characteristic zero.

**Checks.**

- K3 and abelian surfaces in characteristic zero are not uniruled (p_g = 1); nor is any smooth
  hypersurface of degree at least n + 2 in P^(n+1) (P_1 > 0).
- An Enriques surface has p_g = 0 and P_2 = 1; the theorem applies with m = 2 and shows it is not
  separably uniruled, although p_g = 0.
- A rational surface has every P_n = 0 for n ≥ 1, consistent with being uniruled; the converse
  (P_m = 0 for all m ≥ 1 implies uniruled) is Enriques' theorem for surfaces, conjectural in
  higher dimension (Kollár, Conjecture IV.1.12), and is not asserted here.

*Needs:* §§1.3, 2.1, 2.2.

### 2.4 Generic-point rigidity

Prove `eq_const_of_plurigenus_pos`, in characteristic zero: let X be a smooth projective variety
of dimension n with P_m(X) > 0 for some m ≥ 1, K ⊇ k a field, x : Spec K → X a morphism over k
whose image is the generic point of X, and φ : P¹_K → X a morphism over k with φ(t₀) = x for some
section t₀ of P¹_K → Spec K. Then φ is the constant map P¹_K → Spec K → X through x. The surface
case with p_g(S) > 0 is n = 2, m = 1.

Spread out: φ, t₀ and x are defined over a finitely generated k-subalgebra A ⊆ K
(SchemeAndStackFoundations §0.9), giving Φ : P¹ × T → X over an integral affine T = Spec A, a
section τ of P¹ × T → T and ξ = Φ ∘ τ : T → X dominant, so Φ is dominant. If φ is nonconstant, then
Φ is nonconstant on P¹ × {t} for t in a dense open subset of T, and §2.1's family criterion makes X
uniruled, contradicting §§2.2–2.3.

The characteristic-zero hypothesis enters only through §2.2.

**Checks.**

- For X = P², which has P_m = 0, the line through x and a second K-point is a nonconstant
  φ through x; the hypothesis P_m > 0 cannot be dropped.
- For n = 1 the theorem says that P¹_K maps constantly to a curve of genus at least one.
- For the Fermat quartic S in characteristic three, choose a dominant rational map P² ⇢ S, a lift of
  the generic point of S to P² over an algebraic closure K of k(S), and a line through it not
  contracted by the map: this gives a nonconstant φ through the generic point although p_g(S) = 1.
  The characteristic-zero hypothesis is necessary.
- If x lies over a closed point instead of the generic point, the conclusion fails on surfaces
  with p_g > 0 containing a rational curve, for instance a quartic K3 surface containing a line.

*Needs:* §§2.1–2.3; SchemeAndStackFoundations §0.9 (limits and spreading out); Tau Ceti
`projectiveLine`.

### Examples

The headline application of §2.4 is Layer 4: an elliptic surface over P¹ whose j-map has degree
greater than 12 has p_g ≥ 1, so in characteristic zero every morphism from P¹_K through its generic
point is constant.

### Dependencies

Layers 0–1; SchemeAndStackFoundations §0.9; LefschetzPencilsAndVanishingCycles §5.1;
GenericDoublePointInterpolation §2.0; AlgebraicCurves Layer 12.

## Layer 3: Jacobian elliptic surfaces in every characteristic

### 3.1 Jacobian elliptic surfaces and the fundamental line bundle

Define a Jacobian elliptic surface over a curve C as a pair (f, O) of a relatively minimal elliptic
fibration f : S → C in the sense of NeronModelsAndSemistableAbelianVarietiesPartII §2.1 and a
section O : C → S of f. Do not introduce a second fibration carrier. Prove:

- f has no multiple fibres and R¹f_*O_S is invertible (K3SurfacesAndSymplecticBoundedness §6.0b,
  Jacobian comparisons), so the torsion T of NeronModelsAndSemistableAbelianVarietiesPartII §4.1
  vanishes and 𝕃 = (R¹f_*O_S)^∨ is a line bundle on C.
- deg 𝕃 = χ(O_S) (NeronModelsAndSemistableAbelianVarietiesPartII §4.2 with T = 0).
- 𝕃 ≅ O^*(N_(O/S))^∨, the dual of the normal bundle of the section, so O² = −χ(O_S) (adjunction on
  the section, SchemeAndStackFoundations §5.10; Miranda, Lecture II).
- Canonical bundle formula: ω_S ≅ f*(ω_C ⊗ 𝕃), consumed from
  NeronModelsAndSemistableAbelianVarietiesPartII §4.1 with no multiple-fibre term. Hence K_S² = 0
  and K_S is numerically (2g − 2 + d)·F for a fibre F.
- f_*O_S = O_C and f_*ω_(S/C) ≅ 𝕃 (relative duality, consumed with §4.1 there).

**Checks.**

- E × C → C with the section {0} × C: 𝕃 = O_C, d = 0, ω = pr₂*ω_C.
- A rational Jacobian elliptic surface over P¹: d = 1, O² = −1, ω = f*O(−1), agreeing with
  NeronModelsAndSemistableAbelianVarietiesPartII §4.4.
- A Jacobian elliptic K3 surface over P¹: d = 2, O² = −2, ω = O, agreeing with
  K3SurfacesAndSymplecticBoundedness §6.0b. Using L = R¹f_*O in place of 𝕃 would give ω = f*O(−4)
  here.

*Needs:* NeronModelsAndSemistableAbelianVarietiesPartII §§2.1, 4.1, 4.2; K3SurfacesAndSymplecticBoundedness
§6.0b (Jacobian comparisons); SchemeAndStackFoundations §§2.20, 5.10.

### 3.2 Weierstrass data on a curve

Define Weierstrass data on C as in Convention 9: a line bundle 𝕃 and local Weierstrass equations
with coefficients aᵢ local sections of 𝕃^(⊗i), glued by changes of coordinates, with b₂, …, c₄,
c₆, Δ as there; split data are those given by one equation with aᵢ ∈ H⁰(C, 𝕃^(⊗i)). Define
nondegenerate (Δ ≠ 0), minimal at p and minimal (at every closed point), and isomorphism of
Weierstrass data: an isomorphism of line bundles together with local sections r, s, t of 𝕃², 𝕃,
𝕃³ acting by Mathlib's `WeierstrassCurve.VariableChange` formulas in graded form, compatibly with
the gluing. Prove that c₄, c₆ and Δ are global sections, transforming by u⁴, u⁶ and u¹², so that
j = c₄³/Δ ∈ k(C) is an invariant of the isomorphism class (Cossec–Dolgachev–Liedtke, §4.4,
Proposition 4.4.5 for Δ).

Prove that Weierstrass data are split in the following cases, in every characteristic unless
stated:

- C = P¹ and 𝕃 = O(d), d ≥ 0. The obstructions to splitting lie in H¹(P¹, O(jd)) for j ≥ 1,
  which vanish.
- char k ∉ {2, 3}: every Weierstrass datum is isomorphic to one with a₁ = a₂ = a₃ = 0, that is
  y² = x³ + Ax + B with A ∈ H⁰(𝕃⁴), B ∈ H⁰(𝕃⁶), unique up to (A, B) ↦ (u⁴A, u⁶B) with u ∈ k^×,
  and then Δ = −16(4A³ + 27B²) and c₄ = −48A. Locally, requiring a₁ = a₂ = a₃ = 0 fixes s, r and t
  (completing the square uses 2 invertible, removing a₂ uses 3 invertible), so the normalized
  local equations glue with r = s = t = 0.

Over a curve of positive genus in characteristic 2 or 3 split data need not exist
(Cossec–Dolgachev–Liedtke, §4.4, pp. 397–403, where the global forms in characteristics 2 and 3
require only partial splittings).

Over C = P¹ with 𝕃 = O(d), identify Weierstrass data with Weierstrass equations over k[t] of
weight at most d (`HasWeightAtMost`), glued to the chart at s = 1/t by Convention 9, and prove
`natDegree_c₄_Δ_le`: deg c₄ ≤ 4d and deg Δ ≤ 12d. For d = 1 this is
NeronModelsAndSemistableAbelianVarietiesPartII §4.10's `BoundedWeierstrass`, whose reversal
identities are reused at weight i·d.

**Checks.**

- y² = x³ + tx + 1 over P¹ with d = 1: Δ = −16(4t³ + 27), c₄ = −48t and
  j = c₄³/Δ = 6912t³/(4t³ + 27). At s = 1/t, A′ = s³ and B′ = s⁶, so Δ′ = −16(4s⁹ + 27s¹²) has order
  9 at s = 0. The data are minimal there since ord A′ = 3 < 4.
- y² = x³ + (t¹² − 1) with d = 2: Δ = −432(t¹² − 1)² has degree 24 = 12d, and at s = 1/t,
  B′ = 1 − s¹² does not vanish.
- The reversal at weight 6d of the constant 1 is s^(6d); for d = 1 this is
  NeronModelsAndSemistableAbelianVarietiesPartII §4.10's check that weight-six reversal sends 1 to
  t⁶.
- In characteristic 2, y² + txy = x³ + t over P¹ (d = 1) has a₁ = t, so it has no short form.
  Mathlib's general formulas give b₂ = t², b₄ = b₆ = 0, b₈ = t³, c₄ = t⁴ and Δ = t⁷, so
  j = t⁵; at s = 1/t, Δ′ = s⁵ and c₄′ = 1, so the fibre at ∞ is multiplicative.

*Needs:* Mathlib `WeierstrassCurve`, `WeierstrassCurve.VariableChange`, `Polynomial.reflect`;
NeronModelsAndSemistableAbelianVarietiesPartII §4.10; Tau Ceti `InvertibleSheaf.tensorProduct`;
SchemeAndStackFoundations §3.3.

### 3.3 The Weierstrass model

Prove the correspondence between Jacobian elliptic surfaces over C and minimal nondegenerate
Weierstrass data on C:

- (Surface to data.) For a Jacobian elliptic surface (f, O) with fundamental line bundle 𝕃,
  Eₙ := f_*O_S(nO) is locally free of rank n for n ≥ 1, E₁ = O_C, and Eₙ₊₁/Eₙ ≅ 𝕃^(⊗−(n+1))
  (Cossec–Dolgachev–Liedtke, Lemma 4.4.1, whose L is our 𝕃⁻¹ and whose part 5 prints the
  exponent of the quotient as n where the computation gives n + 1; Miranda, Lemma II.4.2). Locally on C, sections x, y of
  E₂ ⊗ 𝕃² and E₃ ⊗ 𝕃³ lifting the unit sections of the quotients satisfy a Weierstrass equation
  with coefficients local sections of 𝕃^(⊗i), the lifts are unique up to x ↦ x + r and
  y ↦ y + sx + t, and the local equations form Weierstrass data in the sense of Convention 9,
  unique up to isomorphism (Cossec–Dolgachev–Liedtke, §4.4, (4.4.8)). The morphism S → P(E₃)
  given by f*E₃ → O_S(3O) (projective bundle in the quotient convention of
  AlgebraicModuliForArithmeticGeometry §1.1) has image the Weierstrass model W
  (Cossec–Dolgachev–Liedtke, Definition 4.4.2), contracts exactly the fibre components disjoint
  from O, and the data are minimal (Miranda, Lectures II–III, in characteristic zero). When the
  data are split (§3.2), E₃ ≅ O_C ⊕ 𝕃^(⊗−2) ⊕ 𝕃^(⊗−3) and W ⊂ P(O ⊕ 𝕃^(⊗−2) ⊕ 𝕃^(⊗−3)) is cut out by
  one global equation.
- (Data to surface.) Minimal nondegenerate data define an elliptic curve E over k(C); its regular
  minimal Jacobian model J → C with zero section
  (NeronModelsAndSemistableAbelianVarietiesPartII §4.17) is a Jacobian elliptic surface whose
  fundamental line bundle is isomorphic to 𝕃 and whose Weierstrass data are isomorphic to the given
  ones.
- These constructions are mutually inverse on isomorphism classes, where isomorphisms of Jacobian
  elliptic surfaces over C commute with f and preserve O.

The argument for C = P¹ and d = 1 is NeronModelsAndSemistableAbelianVarietiesPartII §§4.11–4.14
(positive section twist cohomology, rank-three splitting, relative cubic contraction and the global
equation). Generalize the first, third and fourth steps to arbitrary C and 𝕃, replacing O(−1) by
𝕃⁻¹, and replace the global equation by the glued local equations above. The rank-three
splitting does not generalize as it stands: §4.12 there splits the section filtration of
f_*O_S(3O) because H¹ of positive twists on P¹ vanishes, and over a base of genus g ≥ 1 the
corresponding groups need not vanish (for E × C with 𝕃 = O_C, the extension group
Ext¹(𝕃^(⊗−2), O_C) = H¹(C, O_C) has dimension g). The construction above needs no splitting; when
char k ∉ {2, 3} the short form of §3.2 supplies one.

**Checks.**

- For d = 0 and 𝕃 = O_C, constant data with Δ ∈ k^× give E × C.
- For y² = x³ + tx + 1 the Weierstrass model is smooth at the fibre over ∞ except at one point where
  it has a rational double point of type E₇; its resolution adds the seven components of III* not
  meeting O.
- Minimality matters. In characteristic not 2, 3 or 31, the weight-two data A = t⁴, B = t⁶ over
  P¹ have Δ = −496t¹², of order 12 at t = 0 and, since A′ = s⁴ and B′ = s⁶, of order 12 at ∞. They
  are minimal at neither point; removing t⁴, t⁶ at both points gives the weight-zero data
  y² = x³ + x + 1, whose surface is E × P¹ with no singular fibre. The count of §3.5 applies only to
  minimal data.

*Needs:* §§3.1–3.2; NeronModelsAndSemistableAbelianVarietiesPartII §§2.3, 4.11–4.14, 4.17;
AlgebraicModuliForArithmeticGeometry §1.1; SchemeAndStackFoundations §§2.6, 3.3.

### 3.4 Invariants of a Jacobian elliptic surface

Let (f, O) be a Jacobian elliptic surface over C of genus g with d = deg 𝕃. Prove:

- d ≥ 0, and d = 0 iff Δ has no zero iff f is smooth (§3.5).
- If d > 0: h⁰(C, 𝕃⁻¹) = 0, so q(S) = g, p_g(S) = g − 1 + d and χ(O_S) = d. For C = P¹:
  q = 0 and p_g = d − 1.
- If d > 0 and 2g − 2 + d > 0: P_n(S) = n(2g − 2 + d) + 1 − g for every n ≥ 1. If 2g − 2 + d < 0,
  that is g = 0 and d = 1, then P_n(S) = 0 for every n ≥ 1. If g = 0 and d = 2, then ω_S ≅ O_S
  and P_n = 1.
- If d = 0: q(S) = g + h⁰(C, 𝕃⁻¹) and p_g(S) = h⁰(C, ω_C ⊗ 𝕃), with q = g + 1 and p_g = g when
  𝕃 ≅ O_C.
- K_S² = 0 and, by Noether's formula (SchemeAndStackFoundations §5.10), deg c₂(T_S) = 12d.

For q use the Leray five-term sequence (SchemeAndStackFoundations §2.2) with f_*O_S = O_C:
0 → H¹(C, O_C) → H¹(S, O_S) → H⁰(C, R¹f_*O_S) → H²(C, O_C) = 0. For P_n use §3.1's canonical
bundle formula, the projection formula and Riemann–Roch on C (SchemeAndStackFoundations §3.3):
h⁰(C, (ω_C ⊗ 𝕃)^(⊗n)) = n(2g − 2 + d) + 1 − g when n(2g − 2 + d) > 2g − 2.

**Checks.**

- C = P¹, d = 1: (q, p_g, χ) = (0, 0, 1), P_2 = 0, rational by §4.2.
- C = P¹, d = 2: (0, 1, 2) and ω ≅ O, a K3 surface by §4.2.
- C = P¹, d = 3: (0, 2, 3), P_n = n + 1, ω = f*O(1).
- C elliptic, d = 1: (q, p_g, χ) = (1, 1, 1) and P_n = n.
- E × P¹: d = 0, q = 1, p_g = 0, matching §0.4; the formula p_g = g − 1 + d would give −1, so the
  hypothesis d > 0 is necessary.
- χ = 1 − q + p_g holds in every row, as §0.2 requires.

*Needs:* §§3.1, 3.3; SchemeAndStackFoundations §§2.2, 3.3, 5.10.

### 3.5 The discriminant and Ogg's formula

For minimal Weierstrass data of a Jacobian elliptic surface and a closed point p of C prove Ogg's
formula ord_p(Δ) = e(F_p) + δ_p, where F_p has Kodaira symbol given by
NeronModelsAndSemistableAbelianVarietiesPartII §2.3's geometric realization and e, δ_p are as in
Convention 11; δ_p = 0, so ord_p(Δ) = e(F_p), when char k ∉ {2, 3}. Deduce
Σ_p (e(F_p) + δ_p) = deg Δ = 12d, that Σ_p e(F_p) = 12d when char k ∉ {2, 3}, and that the set of
singular fibres is the zero set of Δ (Cossec–Dolgachev–Liedtke, (4.4.32) and Corollary 4.4.10).

The equality deg Δ = 12d holds because Δ is a nonzero section of 𝕃^(⊗12) (§3.2). For the local
orders: over the completed local ring Ô_(C,p) ≅ k[[t]], with perfect residue field k, the minimal
data restrict to a minimal Weierstrass equation over the complete discrete valuation ring k[[t]],
and ord_p(Δ) is the valuation of its minimal discriminant. EllipticCurves Layer 4's Tate algorithm
assigns its `ReductionSymbol`, and NeronModelsAndSemistableAbelianVarietiesPartII §2.3 identifies
the algorithm's symbol with the geometric fibre type, in every residue characteristic. When
char k > 0, NeronModelsAndSemistableAbelianVarieties §5.3e gives v(Δ_min) = f(E) + m − 1 with
f(E) = ε(E) + δ(E) (§5.3a there) and m the number of geometric components (§5.3b there), so
v(Δ_min) = (m − 1 + ε) + δ = e(F_p) + δ_p by Convention 11 (Ogg 1967; T. Saito 1988).
When char k = 0, or more generally when char k ≥ 5, v(Δ) = e(symbol) for every symbol by Silverman,
*Advanced Topics*, IV.9, Table 4.1.

**Checks.**

- y² = x³ + tx + 1 (d = 1): three I₁ fibres at the roots of 4t³ + 27 and a III* fibre at ∞
  (ord A′ = 3, ord B′ = 6, ord Δ′ = 9), with 1 + 1 + 1 + 9 = 12.
- y² = x³ + (t¹² − 1) (d = 2, char k ∉ {2, 3}): twelve fibres of type II, with 12 · 2 = 24.
- A Jacobian elliptic K3 surface whose singular fibres are all of type I₁ has exactly 24 of them.
- In characteristic 2 the curve y² + txy = x³ + t of §3.2 has ord_0(Δ) = 7 and an I₅ fibre at ∞,
  with 7 + 5 = 12 = 12d; at t = 0 the reduction is additive, and Ogg's formula reads
  7 = e(F_0) + δ_0.
- The correction is needed: for y² = x³ − x over ℚ₂, NeronModelsAndSemistableAbelianVarieties
  §5.3e records v(Δ_min) = 6, m = 2 and f = 5, so δ = 3 and e = m − 1 + ε = 3 < 6; the same
  phenomenon occurs over F̄₂((t)).

*Needs:* §§3.2–3.4; EllipticCurves Layer 4 (Tate's algorithm, `ReductionSymbol`,
`localMinimalDiscriminant`); NeronModelsAndSemistableAbelianVarietiesPartII §§2.3, 2.5;
NeronModelsAndSemistableAbelianVarieties §§5.3a, 5.3b, 5.3e.

### 3.6 The functional j-invariant and its degree

Prove, in every characteristic: the functional j-invariant of a Jacobian elliptic surface is
j = c₄³/Δ ∈ k(C) for its minimal Weierstrass data. Its pole order at p is
max(0, −ord_p j) ≤ ord_p(Δ), since c₄ is regular; it is positive iff F_p is potentially
multiplicative (Silverman, *The Arithmetic of Elliptic Curves*, Proposition VII.5.5). Hence
deg j ≤ deg Δ = 12d, with equality iff every singular fibre has type Iₙ, that is, iff ord_p c₄ = 0
wherever ord_p Δ > 0 (multiplicative reduction). j is constant (the fibration is isotrivial) iff
every fibre has potentially good reduction. For C = P¹ this is `ratFuncMapDegree_j_le` together
with the equality deg j = degree of j : P¹ → P¹ (Convention 10).

When char k ∉ {2, 3}, the table of §3.5 makes this explicit: the pole order is n if F_p has type
Iₙ or Iₙ* (n ≥ 1) and 0 otherwise (Miranda, Lecture IV); at Iₙ, v(c₄) = 0 and v(Δ) = n; at Iₙ*,
v(c₄) = 2 and v(Δ) = n + 6; at the additive potentially good types 3v(c₄) ≥ v(Δ). For the
polynomial form over k[t], c₄³ and Δ have degree at most 12d, and reducing the fraction does not
increase degrees.

**Checks.**

- y² = x³ + tx + 1: j = 6912t³/(4t³ + 27) has degree 3, the number of I₁ fibres; at ∞ the III*
  fibre has j = 1728, finite.
- y² = x³ + (t¹² − 1) is isotrivial with j = 0 although d = 2: isotrivial does not mean d = 0.
- A non-isotrivial Jacobian elliptic surface has a potentially multiplicative fibre, hence d ≥ 1.
- A Jacobian elliptic K3 surface with only I₁ fibres has deg j = 24 = 12d; this is the extreme
  case, and deg j ≤ 24 for every Jacobian elliptic K3 surface over P¹.
- In characteristic 2, y² + txy = x³ + t has j = t⁵, of degree 5 ≤ 12: the pole at ∞ comes from
  the I₅ fibre, and the additive fibre at 0 contributes ord_0 Δ = 7 to deg Δ but nothing to deg j.

*Needs:* §§3.2, 3.5; Mathlib `WeierstrassCurve.j`, `RatFunc.num`, `RatFunc.denom`.

### 3.7 Genus-one fibrations without a section

Let f : X → C be a relatively minimal elliptic fibration, with no section assumed, and
j : J → C its regular minimal Jacobian fibration with zero section
(NeronModelsAndSemistableAbelianVarietiesPartII §4.17). Prove:

- χ(O_X) = χ(O_J) (K3SurfacesAndSymplecticBoundedness §6.0b, Jacobian comparisons), and the
  functional j-invariant of X equals that of J, both being the j-invariant of Pic⁰ of the generic
  fibre. Hence deg j_X ≤ 12 χ(O_X).
- p_g(X) ≥ h⁰(C, ω_C ⊗ L⁻¹) where R¹f_*O_X = L ⊕ T as in NeronModelsAndSemistableAbelianVarietiesPartII
  §4.1, with deg L⁻¹ = χ(O_X) + length T ≥ χ(O_X). For C = P¹ and χ(O_X) ≥ 1 this gives
  p_g(X) ≥ χ(O_X) − 1.

The canonical bundle formula ω_X ≅ f*(ω_C ⊗ L⁻¹) ⊗ O_X(Σ aᵢFᵢ) with effective Σ aᵢFᵢ
(NeronModelsAndSemistableAbelianVarietiesPartII §4.1; Bombieri–Mumford, §1, Theorem 2) gives an
injection f*(ω_C ⊗ L⁻¹) → ω_X, and the projection formula with f_*O_X = O_C gives the bound.

**Checks.**

- A bielliptic surface (E × F)/G has an elliptic fibration over F/G ≅ P¹ with multiple fibres,
  χ(O_X) = 0 and constant j; the bound p_g ≥ χ − 1 = −1 is empty, and p_g = 0.
- For X Jacobian, T = 0 and L⁻¹ = 𝕃, and the bound is the equality p_g = d − 1 of §3.4 when
  C = P¹ and d ≥ 1.
- The bound is attained with multiple fibres: an Enriques surface in characteristic not 2 has a
  genus-one fibration over P¹ with two double fibres, χ = 1 and p_g = 0 = χ − 1.

*Needs:* §§3.1, 3.4, 3.6; NeronModelsAndSemistableAbelianVarietiesPartII §§4.1, 4.2, 4.17;
K3SurfacesAndSymplecticBoundedness §6.0b.

### Examples

The three Weierstrass equations y² = x³ + tx + 1 (rational, deg j = 3), y² = x³ + (t¹² − 1) (K3,
isotrivial) and, for d = 3, any minimal data y² = x³ + A(t)x + B(t) with deg A ≤ 12, deg B ≤ 18
and only I₁ fibres (36 of them, deg j = 36, p_g = 2) run through every target of the layer.

### Dependencies

Layers 0–2; NeronModelsAndSemistableAbelianVarietiesPartII §§2.1, 2.3, 2.5, 4.0–4.2, 4.10–4.14, 4.17;
NeronModelsAndSemistableAbelianVarieties §§5.3a–5.3e; K3SurfacesAndSymplecticBoundedness §6.0b;
EllipticCurves Layer 4; SchemeAndStackFoundations §§2.2, 2.6, 2.20, 3.3, 5.10;
AlgebraicModuliForArithmeticGeometry §1.1.

## Layer 4: the degree of the j-map, the geometric genus and uniruledness

### 4.1 Large j-degree forces positive geometric genus

**Theorem.** Let k be algebraically closed of any characteristic, and f : X → P¹ a relatively
minimal elliptic fibration, with or without a section, whose functional j-invariant has degree
deg j. For every integer m ≥ 0, deg j > 12m implies χ(O_X) ≥ m + 1 and p_g(X) ≥ m. In particular:

- deg j > 12 implies χ(O_X) ≥ 2 and p_g(X) ≥ 1;
- deg j > 24 implies χ(O_X) ≥ 3 and p_g(X) ≥ 2.

Consequently, when deg j > 12: X and every smooth projective surface birational to X are not
separably uniruled (§§2.1, 2.3); in characteristic zero they are not uniruled, and the
generic-point rigidity of §2.4 applies to them.

Combine §3.7 (deg j ≤ 12 χ(O_X) and p_g(X) ≥ χ(O_X) − 1) with Layers 1–2. Neither step uses the
characteristic: §3.6's bound needs only that c₄ is regular, and §3.7's canonical bundle formula
includes the wild fibres of characteristics 2 and 3 through the torsion T. For X birational to
a Jacobian elliptic surface over P¹, given by its function field and the Weierstrass curve over
k(t) of the generic fibre, this is `le_eulerCharStructureSheaf_and_le_geometricGenus_of_j`, whose
isomorphism of function fields is over k through `functionFieldAlgebraMap`, the structure map
k → k(S); by §1.4 no relative minimality hypothesis is needed there.

The main application takes X to be the smooth relatively minimal model of a genus-one curve
z² = g(x) over k(t), with g a binary quartic over k(t). The GenusOneCurvesAndJacobians roadmap, a
consumer of Layer 3 (Downstream consumers below), writes its Jacobian as an explicit Weierstrass
curve in terms of the invariants I and J of g and computes the functional j-invariant and its
degree; this theorem converts a degree above 24 into p_g ≥ 2 and non-uniruledness. The theorem
uses only the element j ∈ k(t) and `ratFuncMapDegree k j`, and its proof uses nothing of that
construction.

**Checks.**

- A rational elliptic surface has χ = 1 and deg j ≤ 12; deg j = 3 for y² = x³ + tx + 1.
- A Jacobian elliptic K3 surface with only I₁ fibres has deg j = 24 and p_g = 1, so the bound
  "deg j > 24 implies p_g ≥ 2" is sharp; "deg j ≥ 24" would be false.
- deg j = 36 gives χ ≥ 3 and p_g ≥ 2, with equality when the fibration is Jacobian with only I₁
  fibres.
- An isotrivial fibration (deg j = 0) gives no information: E × P¹ (p_g = 0) and
  y² = x³ + (t¹² − 1) (p_g = 1) are both isotrivial.

*Needs:* §§1.2, 2.3, 2.4, 3.6, 3.7.

### 4.2 Rational, K3 and properly elliptic Jacobian surfaces over P¹

Let (f, O) be a Jacobian elliptic surface over P¹ with d ≥ 1. If d = 1, S is rational, by
NeronModelsAndSemistableAbelianVarietiesPartII §6.1 (its Hodge degree is d, since 𝕃 = L⁻¹ by
Convention 8). Prove:

- d = 2 implies S satisfies K3Surfaces' `IsAlgebraicK3`: ω_S ≅ O_S and H¹(S, O_S) = 0 by §3.4, and
  ⋀²Ω¹ = ω (Convention 3).
- d ≥ 3 implies p_g = d − 1 ≥ 2, K_S = (d − 2)F with F a fibre, and S is not separably uniruled.
- Conversely, p_g = d − 1 (§3.4), so the three cases are distinguished by p_g ∈ {0}, {1}, {≥ 2}.

**Checks.**

- y² = x³ + tx + 1 is rational; y² = x³ + (t¹² − 1) is a K3 surface; a d = 3 surface has
  K_S² = 0 but K_S = F effective and nonzero, so it is neither rational nor K3.
- The canonical class of a d = 2 surface is trivial, not merely numerically trivial, because 𝕃 ≅ O(2)
  and ω_(P¹) ⊗ 𝕃 ≅ O; an Enriques surface has K numerically trivial but nontrivial.

*Needs:* §§2.3, 3.1, 3.4; K3Surfaces §0.1 (`IsAlgebraicK3`); NeronModelsAndSemistableAbelianVarietiesPartII
§6.1 (the case d = 1).

### Examples

For X → P¹ a genus-one fibration with deg j = 36: χ(O_X) ≥ 3, p_g(X) ≥ 2, and, in characteristic
zero, a morphism P¹_K → X sending a K-point to a point over the generic point of X is constant.

### Dependencies

Layers 1–3; K3Surfaces §0.1; NeronModelsAndSemistableAbelianVarietiesPartII §6.1.

## Downstream consumers

- The GenusOneCurvesAndJacobians roadmap, Layer 6, consumes Conventions 9 and 10 (Weierstrass data,
  minimality, `ratFuncMapDegree` and the functional j-invariant), §3.2 (`HasWeightAtMost`, reduction
  to short form), §3.3 (the Weierstrass model), §3.4 (χ(O_S) = d) and §3.7 (fibrations without a
  section). Applications of its quartic j-maps use §4.1 here to conclude non-uniruledness.
- The HilbertModularSurfaces roadmap, §§5.1–5.2, consumes Convention 4 and §0.3 (the invariants
  of a smooth projective surface, with h^(1,0) = q over ℂ), §§1.2 and 1.4 (birational invariance
  of P_m, p_g, q and χ along its contractions to a minimal model) and §1.3 (P_m = 0 for m ≥ 1 on
  rational surfaces), in the case n = 2, k = ℂ.

## Scope and ownership

**Owned here.** The invariant carriers Ω^p, P_m and h^(p,0) of smooth projective varieties of
every dimension, and for surfaces p_g, q, h^(1,0), χ(O_S) with their Serre-duality identities;
characteristic-zero Hodge symmetry h^(p,0) = h^(0,p); coherent Künneth over a field and the
invariants of products (Layer 0); pullback of forms along rational maps, injectivity along
separable dominant maps, birational invariance of P_m and h^(p,0) in every dimension, the
vanishing of plurigenera along dominant separable P¹-families, birational invariance of q, h²(O)
and χ for surfaces, the tangent space and smoothness of the Picard scheme of a surface with
h²(O) = 0, and Zariski's theorem that separably unirational surfaces are rational (Layer 1);
uniruled and separably uniruled varieties, the family criterion, their agreement in characteristic
zero, the vanishing of plurigenera on separably uniruled varieties, and generic-point rigidity, in
every dimension (Layer 2); Jacobian elliptic surfaces over an arbitrary curve in every
characteristic, Weierstrass data (glued and split) and models for every degree of the fundamental
line bundle, the invariants of Jacobian elliptic surfaces, the global discriminant count with
Ogg's local formula, the functional j-invariant and the bound deg j ≤ 12χ, and the bounds for
elliptic fibrations without a section (Layer 3); the j-degree theorem, and for Jacobian elliptic
surfaces over P¹ with d ≥ 1 the K3 case d = 2, the properly elliptic case d ≥ 3 and the
distinction of the three cases by p_g, in every characteristic (Layer 4).

**Consumed, not restated.** The genus-one fibration carrier, the Kodaira fibre classification and
geometric realization, the canonical bundle formula, the degree of the Hodge line, the
rational-surface blowup prerequisites, the d = 1 Weierstrass construction over P¹, the regular
minimal Jacobian fibration, the Castelnuovo–Zariski criterion and the rationality of Jacobian
elliptic surfaces over P¹ with d = 1 (the case d = 1 of §4.2) are
NeronModelsAndSemistableAbelianVarietiesPartII's (§§2.1, 2.3, 2.5, 4.0–4.2, 4.10–4.14, 4.17, 6.1).
The elliptic conductor, its Swan part, the special-fibre component count and Ogg's formula
v(Δ_min) = f + m − 1 in every residue characteristic are NeronModelsAndSemistableAbelianVarieties
§§5.3a–5.3e. The comparison of a genus-one fibration with its Jacobian is
K3SurfacesAndSymplecticBoundedness §6.0b. Representability of the Picard functor is
ComplexComparisonPartII §C3.2d.2. Intersection theory, adjunction, surface Riemann–Roch and
Noether's formula are SchemeAndStackFoundations §§5.9–5.10. Tate's algorithm and the reduction
symbols are EllipticCurves Layer 4. Bertini's irreducibility theorem is
LefschetzPencilsAndVanishingCycles §5.1, and relative generic smoothness in characteristic zero is
GenericDoublePointInterpolation §2.0.

**Corollaries elsewhere.** HilbertModularSurfaces §5.1 cites the complex surface case of the
birational invariance of P_m, p_g, q and χ for its minimal-model API: the case n = 2, k = ℂ of
§§1.2 and 1.4.

**Not owned here.** The Enriques–Kodaira classification, the Kodaira dimension, minimal models and
Castelnuovo's contractibility criterion (over ℂ these are HilbertModularSurfaces §§5.1–5.2);
Enriques' theorem that P_12 = 0 implies ruled, and the converse of §2.3 in any form; the
classification of rational surfaces; free rational curves and rational connectedness; birational
invariance of h^i(O) for i ≥ 1 in dimension at least three; Mordell–Weil lattices and Shioda–Tate
(NeronModelsAndSemistableAbelianVarietiesPartII §§4.7–4.8); quasi-elliptic fibrations, which
have no j-invariant (NeronModelsAndSemistableAbelianVarietiesPartII §4.16,
K3SurfacesAndSymplecticBoundedness §6.0b); étale or topological Euler characteristics of fibres
(Convention 11 uses labels only); the binary-quartic Jacobian, Weil's theorem, the j-invariant of
E_(I,J) and the degree of the j-map of a quartic family (GenusOneCurvesAndJacobians, which consumes
Layer 3).

## Exact supplier contracts

### From Mathlib

`AlgebraicGeometry.Scheme`, `Scheme.Over`, `SmoothOfRelativeDimension`, `Smooth`, `Etale`,
`GeometricallyIntegral`, `IsProper`, `IsIntegral`, `IsDominant`, `genericPoint`, `Limits.pullback`;
`Scheme.RationalMap`, `Scheme.PartialMap`, `RationalMap.IsDominant`, `RationalMap.comp`,
`Scheme.PartialIso`, `PartialIso.IsOver`, `Scheme.Birational`, `Scheme.BirationalOver`
(`Mathlib/AlgebraicGeometry/Birational/`); `UniversallyClosed.eq_valuativeCriterion`;
`topologicalKrullDim`; `WeierstrassCurve` with `c₄`, `c₆`, `Δ`, `j`, `VariableChange`,
`IsMinimal` and `minimal` (`Mathlib/AlgebraicGeometry/EllipticCurve/`); `RatFunc`, `RatFunc.num`,
`RatFunc.denom`, `Polynomial.natDegree`, `Polynomial.reflect`; `KaehlerDifferential`.

### From Tau Ceti

`Scheme.relativeDifferentials` and `FiniteLocallyFreeSheaf.relativeDifferentials`
(`AlgebraicGeometry/Modules/Differentials/`); `SheafOfModules.exteriorPower`,
`SheafOfModules.exteriorPowerZeroIso`, `SheafOfModules.exteriorPowerOneIso`
(`Algebra/Category/ModuleCat/Sheaf/ExteriorPower/Basic.lean`) and
`isIso_pullbackExteriorPowerComparison_app`
(`AlgebraicGeometry/Modules/ExteriorPower/Pullback/Quasicoherent.lean`); `FiniteLocallyFreeSheaf.det`
(`AlgebraicGeometry/VectorBundle/Determinant/LocallyConstantRank.lean`); `InvertibleSheaf`,
`InvertibleSheaf.trivial`, `InvertibleSheaf.tensorProduct`, `InvertibleSheaf.dual`
(`AlgebraicGeometry/LineBundle/`); `Scheme.Modules.Cohomology`, `Scheme.Modules.eulerCharBelow`,
`Scheme.genus`, `finrank_cohomology_zero_trivial_eq_one_of_surjective`,
`cohomologyBaseChangeLinearEquiv` (`AlgebraicGeometry/Cohomology/`); `Scheme.IsProjectiveOver`
(`AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver.lean`); `projectiveLine`
(`AlgebraicGeometry/ProjectiveSpectrum/ProjectiveLine.lean`); `Scheme.Hom.functionFieldMap`
(`AlgebraicGeometry/Morphisms/Dominant.lean`).

### From NeronModelsAndSemistableAbelianVarietiesPartII

§2.1, the genus-one fibration carrier with elliptic and relatively minimal predicates and
scheme-theoretic fibres. §§2.3 and 2.5, the geometric realization of EllipticCurves Layer 4's
`ReductionSymbol` and the classification of fibres, with agreement with Tate's algorithm on a
minimal equation over a perfect-residue DVR. §4.0, common resolutions of birational smooth
projective surfaces by point blowups, Pic and K of a point blowup, and π_*O = O, R^iπ_*O = 0 for a
point blowup. §4.1, the splitting R¹f_*O = L ⊕ T and the canonical bundle formula
ω ≅ f*(ω_C ⊗ L⁻¹) ⊗ O(Σ aᵢFᵢ) with 0 ≤ aᵢ < mᵢ. §4.2, deg L⁻¹ = χ(O_S) + length T. §4.10,
`BoundedWeierstrass` and weight reversal at d = 1; §§4.11–4.14, the d = 1 global Weierstrass
construction over P¹, generalized in §3.3. §4.16, quasi-elliptic fibrations occur only in
characteristics 2 and 3. §4.17, the regular minimal Jacobian fibration with its zero
section. §6.1, the Castelnuovo–Zariski criterion: a smooth projective surface over an algebraically
closed field is rational iff H¹(O) = H⁰(ω^(⊗2)) = 0; and the rationality of a relatively minimal
Jacobian elliptic surface over P¹ with Hodge degree one (d = 1), used in §4.2.

### From NeronModelsAndSemistableAbelianVarieties

§5.3a, the elliptic conductor exponent f(E) = ε(E) + δ(E) over a complete discrete valuation field
with perfect residue field of characteristic p > 0, with ε = 0, 1, 2 for good, multiplicative and
additive reduction and δ the Swan conductor, zero for p ≥ 5. §5.3b, the number m of geometric
components of the special fibre of the minimal regular model, matching the Kodaira symbol. §5.3c,
χ(X_k̄) = m − 1 + ε. §5.3e, Ogg's formula v(Δ_min) = f(E) + m − 1 in every residue
characteristic (Saito's conductor–discriminant theorem).

### From K3SurfacesAndSymplecticBoundedness

§6.0b, Jacobian comparisons: a Jacobian fibration has no multiple fibres, R¹j_*O_J is invertible
and ω_J ≅ j*(ω_C ⊗ (R¹j_*O_J)⁻¹); χ(O_X) = χ(O_J) for a relatively minimal genus-one fibration and
its Jacobian, in every characteristic; the section–fibre Gram matrix [[−χ, 1], [1, 0]].

### From SchemeAndStackFoundations

§0.6, `reflexive_extension_of_depth` (sections of a locally free sheaf extend across a closed subset
of depth at least two). §0.9, limits and spreading out. §2.2, the Leray
spectral sequence. §2.6, finiteness and vanishing of quasi-coherent cohomology on proper schemes.
§2.20, `relativeDualizingModule`, `relativeDualizingModule_smooth` and `cm_serre_duality`. §3.3,
degrees and Riemann–Roch on curves. §§5.9–5.10, the surface pairing, adjunction, surface
Riemann–Roch and Noether's formula 12χ(O_S) = K² + deg c₂(T_S).

### From EllipticCurves

Layer 4: Tate's algorithm over a Henselian DVR with perfect residue field, its `ReductionSymbol`
output, the local minimal discriminant and its valuation.

### From K3Surfaces and EnriquesSurfaces

K3Surfaces §0.1: `IsAlgebraicK3`, and Layer 0, Examples: the Fermat quartic in
characteristic three is unirational with Picard number 22 (used in Checks). EnriquesSurfaces,
Conventions: p_g = 0, h¹(O) = 0 and K^(⊗2) ≅ O with K nontrivial, so P_2 = 1 (used in Checks).

### From ComplexComparisonPartII and ComplexKahlerGeometry

ComplexComparisonPartII §C1.9, projective coherent GAGA. ComplexComparisonPartII §C3.2d.2,
representability of the relative Picard sheaf (used for the Picard scheme of a smooth projective
surface in §1.5). ComplexKahlerGeometry K6.1, Hodge
decomposition and symmetry h^(p,q) = h^(q,p) on compact Kähler manifolds, with K6.0 and K7.2 for the
Kähler structure of a projective manifold.

### From AlgebraicCurves and AlgebraicModuliForArithmeticGeometry

AlgebraicCurves Layer 12, the scheme and function-field dictionary for curves (smooth projective
model of a function field of transcendence degree one). AlgebraicModuliForArithmeticGeometry §1.1,
projective bundles in the quotient convention.

### From LefschetzPencilsAndVanishingCycles and GenericDoublePointInterpolation

LefschetzPencilsAndVanishingCycles §5.1, Bertini's irreducibility theorem: for X geometrically
irreducible of finite type over a field and g : X → P^r with dim g(X) > s, the inverse image of the
generic linear subspace of codimension s is geometrically irreducible. GenericDoublePointInterpolation
§2.0, relative generic smoothness: a dominant morphism of integral schemes of finite type over a
field of characteristic zero is smooth on a dense open subset of the source.

## References

- Arnaud Beauville, *Complex Algebraic Surfaces*, 2nd edition, LMS Student Texts 34, Cambridge
  University Press, 1996. Theorem V.1 (Castelnuovo's rationality criterion over ℂ; §1.5).
- Enrico Bombieri and David Mumford, *Enriques' classification of surfaces in char. p, II*, in
  Complex Analysis and Algebraic Geometry, Cambridge University Press, 1977, 23–42. §1, Theorem 2
  (canonical bundle formula; §3.7).
- François Cossec, Igor Dolgachev and Christian Liedtke, *Enriques Surfaces I*, 2024 author
  edition ([PDF](https://sites.lsa.umich.edu/idolga/wp-content/uploads/sites/1334/2024/08/EnriquesOne.pdf)).
  §4.4, Lemma 4.4.1, Definition 4.4.2, the gluing (4.4.8) and Proposition 4.4.5, pp. 393–403
  (Weierstrass models and glued Weierstrass data in every characteristic; Convention 9,
  §§3.2–3.3); (4.4.32) and Corollary 4.4.10, pp. 411–412 (Ogg's formula and deg Δ = e(J); §3.5).
- Robin Hartshorne, *Algebraic Geometry*, GTM 52, Springer, 1977. Theorem II.8.19 and
  Exercise II.8.8 (birational invariance of p_g, of the plurigenera and of h^(p,0); §§1.1–1.2),
  §III.10 (generic smoothness; §2.2), Lemma V.5.1 (the fundamental points of a birational map from a
  normal projective variety have codimension at least two; §1.1), Remark III.7.12.3 (q = h¹(O_S)
  for a surface; Convention 4).
- Steven L. Kleiman, *The Picard scheme*, in Fundamental Algebraic Geometry, Mathematical Surveys
  and Monographs 123, AMS, 2005; [arXiv:math/0504020v1](https://arxiv.org/abs/math/0504020v1).
  Theorem 5.4, p. 37 (Pic⁰ projective for normal X), Theorem 5.11, p. 42 (T₀Pic = H¹(O)),
  Proposition 5.19, p. 47 (smoothness when H²(O) = 0); §1.5.
- János Kollár, *Rational Curves on Algebraic Varieties*, Ergebnisse der Mathematik 3. Folge 32,
  Springer, 1996. Definition IV.1.1 and §IV.1 (uniruled and separably uniruled varieties, rational
  curves through general points; Convention 6, §2.1), Corollary IV.1.11 (a separably uniruled
  smooth proper variety has no nonzero pluricanonical forms; §§1.3, 2.3), Conjecture IV.1.12 (the
  converse; §2.3).
- Christian Liedtke, *Algebraic surfaces in positive characteristic*, in Birational Geometry,
  Rational Curves, and Arithmetic, Simons Symposia, Springer, 2013, 229–292;
  [arXiv:0912.4291v4](https://arxiv.org/abs/0912.4291v4). Theorem 4.6, p. 21
  (Castelnuovo–Zariski), Theorem 9.2 and its proof, p. 38 (separably unirational surfaces are
  rational); §1.5.
- Rick Miranda, *The Basic Theory of Elliptic Surfaces*, Dottorato di Ricerca in Matematica, ETS
  Editrice, Pisa, 1989. Lectures II–IV (Weierstrass fibrations and data, the fundamental line
  bundle, the canonical bundle formula, singular fibres and the j-map, in characteristic zero;
  Conventions 8 and 10, §§3.1, 3.3, 3.6); Lemma II.4.2 (f_*O(nO)/f_*O((n − 1)O) ≅ 𝕃^(⊗−n); §3.3),
  Table IV.3.1 (pole order of J at Iₙ and Iₙ*; §3.6).
- Andrew P. Ogg, *Elliptic curves and wild ramification*, American Journal of Mathematics 89
  (1967), 1–21 (v(Δ) = f + m − 1; §3.5).
- Takeshi Saito, *Conductor, discriminant, and the Noether formula of arithmetic surfaces*, Duke
  Mathematical Journal 57 (1988), 151–173 (Ogg's formula in every residue characteristic; §3.5).
- Joseph H. Silverman, *The Arithmetic of Elliptic Curves*, 2nd edition, GTM 106, Springer, 2009.
  Proposition VII.5.5 (potential good reduction iff j is integral; §3.6).
- Joseph H. Silverman, *Advanced Topics in the Arithmetic of Elliptic Curves*, GTM 151, Springer,
  1994. §IV.9, Tate's algorithm and Table 4.1 (v(Δ) by Kodaira type; §3.5).
- Tetsuji Shioda, *An example of unirational surfaces in characteristic p*, Mathematische Annalen
  211 (1974), 233–236 (unirational Fermat surfaces; §1.5).
- Oscar Zariski, *On Castelnuovo's criterion of rationality p_a = P_2 = 0 of an algebraic surface*,
  Illinois Journal of Mathematics 2 (1958), 303–315 (the characteristic-free criterion, separably
  unirational surfaces are rational, and unirational nonrational surfaces z^p = f(x, y); §1.5).
- The Stacks Project: Lemma 33.29.1 ([tag 0BED](https://stacks.math.columbia.edu/tag/0BED), Künneth
  formula; §0.4); Lemma 37.27.5 ([tag 0559](https://stacks.math.columbia.edu/tag/0559), geometrically
  irreducible generic fibre spreads to an open set of the base; §2.1); Lemmas 54.17.1–54.17.2 ([tag
  0C5R](https://stacks.math.columbia.edu/tag/0C5R), [tag
  0C5S](https://stacks.math.columbia.edu/tag/0C5S), factorization of birational maps of regular
  surfaces into point blowups; §1.4).

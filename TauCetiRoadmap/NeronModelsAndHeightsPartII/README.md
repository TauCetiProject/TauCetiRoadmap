# Roadmap: Néron models and heights, part II: Frobenius polynomials, local factors and heights

**Summary.** The result this part serves is the theorem that, for every abelian variety `A` over a
global function field `K`, `Ш(A/K)` is finite and `L(A, s)` has at `s = 1` the order and the leading
coefficient of the Birch–Swinnerton-Dyer formula, which DivisorClassesOnSurfacesOverFiniteFields states
given named inputs. One of those inputs, that the formula follows once one primary part of `Ш(A/K)` is
finite, has a formal proof through three statements: one on Néron models, stated by
NeronModelsAndHeights, and one each on local factors and heights, stated here; FunctionFieldLeadingTerms
compares them with the objects of the formula.

This part works over the base curves of DivisorClassesOnSurfacesOverFiniteFieldsPartIII: a smooth
projective geometrically connected curve over a finite field of characteristic `p`, with function field
`K` and places `v`. It builds the Frobenius polynomial of a commutative group over a finite field, local
polynomials of commutative groups, in particular of an abelian variety at every place, and heights and
regulators of dual triples. The headline theorems:

- *Frobenius polynomials.* For a smooth geometrically connected commutative group scheme `G` of
  dimension `d` over `𝔽_q` there is exactly one monic `P_G ∈ ℚ[X]` with `P_G(0) ≠ 0`, complex roots of
  absolute value at most `q^(−1/2)` and `∏_α (1 − α^n) = #G(𝔽_(q^n))/q^(nd)` for all `n ≥ 1`; for
  `ℓ ≠ p` it is the characteristic polynomial of geometric Frobenius on `V_ℓ G(𝔽̄_q)`, and for an
  abelian variety it has degree `2d` and constant term `q^(−d)`.
- *Local factors.* For every abelian variety `A` over `K` and every place `v` there is exactly one
  `P ∈ ℚ[t]` with `P(t) = det(1 − (t/q_v)σ)` on the inertia invariants of `H¹(A_K̄, ℚ_ℓ)` for every
  geometric Frobenius `σ` and every `ℓ ≠ p`; for every Néron model `N`, `P(0) = 1`, `P(1) > 0`, the
  number `c_v` of rational components of the fibre `N_v` is not zero, `#N_v(κ(v))/#Lie(N_v)(κ(v))`
  is `P(1)·c_v`, and when `N_v` is connected `P` is the reverse of `P_(N_v)` and `c_v = 1`. No
  semistability is assumed.
- *Residue tests.* For a henselian, integrally closed local domain of characteristic `p` with residue
  field `𝔽_q`, the integral closure in an algebraic closure of the fraction field is local, for
  `m ≥ 1` an automorphism `σ` has `σ(x)^m ≡ x` modulo the maximal ideal for every integral `x` exactly
  when `σ(ζ)^m = ζ` for every root of unity `ζ`, and some automorphism does so for `m = q`.
- *Heights and Mordell–Weil.* `A(K)` is finitely generated; for every dual triple `(A, D, P)` there is
  exactly one biadditive `h : A(K) × D(K) → ℚ` giving, at points that extend to a section of good
  models, the degree in units of `log p` of the rigidified extension of `P` along it; `h` has a
  positive regulator; and on every proper model the degree of the pulled-back class differs from `h`
  by a bounded amount.

It rests on NeronModelsAndHeights (Néron and identity models over the base curves, volumes) and on
NeronModelsAndSemistableAbelianVarieties, AbelianVarietiesOverFiniteFields and
HeightsRationalPointsAndObstructions, in which it states the local polynomial through the identity
component, the Frobenius polynomial of a smooth connected commutative group, and the Néron–Tate
pairing by degrees on Néron models.

## How to read the build

Layer 1 below defines fitted polynomials and proves the Frobenius polynomial theorem. Layer 2 proves
the residue tests, defines local polynomials, proves the local factors theorem, and compares local
polynomials with the local Euler factors. Layer 3 defines absolute degrees, heights, witnesses and
regulators and proves the Mordell–Weil package, the comparison with proper models and the finite
generation of sections of abelian schemes over the torus.

## Conventions

- **Bases.** A *base* `B` is a base in the sense of DivisorClassesOnSurfacesOverFiniteFields §10.4
  and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1: a finite field `k` of characteristic
  `p`, `q = #k`, and `π : X → Spec k` smooth, projective and geometrically connected with `X` of
  dimension one; `K` is the function field, `η : Spec K → X` the generic point, the places `v` are
  the closed points, with local ring `O_v`, residue field `κ(v) = k_v`, `q_v = #k_v`, adic completion
  `Ô_v` (a complete discrete valuation ring of characteristic `p`), `K_v = Frac Ô_v` and
  `loc_v : K → K_v`. Write `deg B = log_p q` and `deg v = log_p q_v`, so that `deg B` divides `deg v`.
  In `Suggested.lean` a base is a morphism `π : X ⟶ Spec k` that is Mathlib's
  `AlgebraicGeometry.SmoothOfRelativeDimension` of relative dimension `1`, Tau Ceti's
  `TauCeti.AlgebraicGeometry.IsProjective` and Mathlib's `AlgebraicGeometry.GeometricallyConnected`,
  with `X` integral; `η` is `genericSpec`, Mathlib's `AlgebraicGeometry.Scheme.fromSpecStalk` at the
  generic point with its source written as the spectrum of `AlgebraicGeometry.Scheme.functionField`.
- **Commutative groups.** A commutative group over a scheme `S` is a commutative group scheme over
  `S` in the sense of the Conventions of DivisorClassesOnSurfacesOverFiniteFieldsPartIII: an object of
  `Over S` with Mathlib's `CategoryTheory.GrpObj` and `CategoryTheory.IsCommMonObj`, separated and of
  finite type over `S`. AbelianDualityAndLifting §1.1 describes the same objects by their points over
  ring-valued points of `S`, natural in the ring, and compares the two descriptions. `G(T)` is the
  group of `T`-points over `S`, written additively; for a ring map `i : k → R`, the points of a
  `k`-group over `i` are the morphisms from `pointOver i`, `Spec R` as a `k`-scheme through `Spec i`.
  `G` is *good* when its structure morphism is smooth with geometrically connected fibres
  (`IsGoodGroup` also records separatedness and quasi-compactness). Over a field, every relative
  dimension of a group of finite type is its dimension. An abelian variety is Tau Ceti's
  `TauCeti.AlgebraicGeometry.AbelianVariety`; an abelian scheme is one in the sense of
  AbelianSchemesAndArithmeticModuli Layer A0, which is Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianScheme`
  (a group object over the base whose structure morphism is proper and smooth with geometrically
  connected fibres).
- **Tate modules.** For an abelian group `M` and a prime `ℓ`, `V_ℓ M = ℚ_ℓ ⊗ T_ℓ M` with `T_ℓ M` the
  plain inverse limit of the `M[ℓ^n]` under multiplication by `ℓ` (Tau Ceti `TauCeti.TateModule`;
  `RationalTateModule` in `Suggested.lean`). A homomorphism induces a `ℚ_ℓ`-linear map on `V_ℓ`
  (`rationalTateMap`). For a field `L`, an `L`-point `i` of `Spec k` and a ring endomorphism `σ` of
  `L` with `σ ∘ i = i`, `σ_*` is the transport `a ↦ a ∘ Spec σ` of
  DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 on `G(L)` (`transportHom`) and the induced map
  on `V_ℓ G(L)`.
- **Frobenius.** For an algebraically closed field `Ω` over a finite field with `q` elements, a ring
  endomorphism `σ` of `Ω` is a *geometric Frobenius* if `σ(x)^q = x` for all `x`, and an *arithmetic
  Frobenius* if `σ(x) = x^q`. The map `x ↦ x^q` is an automorphism of `Ω`, arithmetic, and its inverse
  is the only geometric Frobenius. Witness: on `V_ℓ 𝔾_m(Ω) = ℚ_ℓ(1)` a geometric Frobenius acts as
  multiplication by `q⁻¹`, because it sends a root of unity `ζ` of order prime to `p` to `ζ^(1/q)`.
- **Dual triples.** A *dual triple* `(A, D, P)` over a field is a pair of abelian varieties and a class
  `P ∈ Pic(A × D)` such that `D` is dual to `A` with Poincaré class `P` in the sense of
  DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (b): `D` represents `(A, 0)` with family `P`.
  `Suggested.lean` restates that predicate with the bodies of
  DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 as `Represents`, with `IsAlgebraicallyTrivial`,
  `IsNeutral`, `IsBased` and `IsPrimitive`. *The class of the dual* is the statement of
  AbelianDualityAndLifting §2.4; "given the class of the dual" makes it a hypothesis of the statement
  that says so.
- **Étale cohomology.** For a scheme `Y`, `Hⁱ(Y, F)` is Mathlib's `CategoryTheory.Sheaf.H` on the small
  étale site `AlgebraicGeometry.Scheme.smallEtaleTopology`, with pullback along morphisms that of
  SchemeAndStackFoundations §2.1, as in the Conventions (i) of TwistedBundlesAndHermitianPencils.
  `Pic Y` is Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass`, written additively.
- **Logarithms.** Absolute degrees (§3.3) are measured with logarithms to base `p`; the heights of
  DivisorClassesOnSurfacesOverFiniteFields Layer 4 use natural logarithms with weight `log q_v` at
  `v`, so the two differ by the factor `log p`.
- **Statuses.** *T1*: the route written is complete from Mathlib, the pinned Tau Ceti, the cited
  sections of other roadmaps and earlier sections. *T2*: the statement is exact and the route is an
  outline naming, in order, the steps of the formal library OAI26lib, whose side conditions are the
  library's. "Proved in the collection's Lean development" is said only of a statement whose class in
  OAI26lib has a closed term (FunctionFieldBSD, Assembly/BirchSwinnertonDyer.lean); that library works
  in universe `0` (`k : Type`, `Scheme.{0}`) with objects of its own (its étale site and cohomology,
  its line classes), and the status refers to that case and those objects. The statements below are
  made on the objects of these Conventions; no statement here asserts the identification of the
  library's cohomology and line classes with them, which DivisorClassesOnSurfacesOverFiniteFieldsPartII
  §1.1 describes.
- **Numbering.** Layer 1 holds §§1.1 and 1.6, Layer 2 §§2.1, 2.2, 2.7 and 2.8, Layer 3 §§3.3–3.6.
  Clause letters inside a section are cited with it (`§2.2 (g)`). The roadmaps of this family cite
  six sections of other roadmaps and one count under the labels *addition (1)* to *addition (5)*, with
  *(3b)* and *(3c)*: addition (1) is AbelianVarietiesOverFiniteFields §1.9, addition (2)
  SchemeAndStackFoundations §3.9, addition (3c) NeronModelsAndSemistableAbelianVarieties §5.8,
  addition (3) NeronModelsAndSemistableAbelianVarieties §5.9, addition (3b)
  AbelianSchemesAndArithmeticModuli §A4.15, addition (4) the count `#N_k(k) = #Φ_A(k)·#N⁰_k(k)` in the
  route of §2.7 (b), from RelativeJacobiansAndIntegralCurveModels §4.1 (the map `N_k(k) → Φ_A(k)` is
  onto when the residue field is finite) and NeronModelsAndSemistableAbelianVarieties §2.2 (its kernel
  is `N⁰_k(k)`, and `Φ_A(k)` is the set of Galois-fixed components of `N_k ⊗ k̄`), and addition (5)
  HeightsRationalPointsAndObstructions §1.20.

## Layer 1: Frobenius polynomials of commutative groups over finite fields

This layer attaches to every commutative group over a finite field a polynomial fitted to its
normalized point counts, and proves that for a good group the polynomial exists, is unique, and is
the characteristic polynomial of geometric Frobenius on the Tate module. The point counts of tori,
unipotent groups and abelian varieties behind the existence are AbelianVarietiesOverFiniteFields §1.9.

### 1.1 The geometric Frobenius polynomial

Let `k` be a finite field, `q = #k`, and `G` a commutative group over `Spec k`.

**(a) Fitted polynomials.** Call `P ∈ ℚ[X]` *fitted to the counts of `G`* if `P` is monic,
`P(0) ≠ 0`, every complex root `α` of `P` has `|α|² ≤ 1/q`, and, for every natural number `d` such
that every relative dimension of `G` is `d`, every finite field `k′` with a ring map `k → k′` and
every `n` with `#k′ = q^n`, the product of `1 − α^n` over the complex roots `α` of `P`, counted with
multiplicity (Mathlib `Polynomial.aroots`), equals `#G(k′)/(#k′)^d`. The *geometric Frobenius
polynomial* `P_G` is a polynomial chosen among the fitted ones, and an arbitrary polynomial when
there is none; elsewhere in this family it is called the Frobenius polynomial of `G`. Its *trace*
`tr_G` is minus the coefficient of `X^(deg P_G − 1)`, and `0` when `P_G` has degree `0` (Mathlib
`Polynomial.nextCoeff`). Its *arithmetic polynomial* is `P_G(0)⁻¹·X^(deg P_G)·P_G(1/X)`, the inverse
of the constant term times the reverse (Mathlib `Polynomial.reverse`). For an abelian variety, given
(b), the arithmetic polynomial is the characteristic polynomial of the Frobenius endomorphism of
AbelianVarietiesOverFiniteFields §1.2 (see (d)). In `Suggested.lean`, `IsFittedToCounts k G d P` is the
condition for one `d`, which is fittedness when every relative dimension of `G` is `d`, with `#G(k′)`
the number of morphisms from `pointOver i` to `G`. (OAI26lib, FunctionFieldBSD/FrobeniusPolynomials,
Defs.lean, FFPoly.ByCounts, FFPoly.poly and FFPoly.tr; Spec.lean, FFPoly.arithPoly.)

- Fittedness depends only on the numbers `#G(k′)` and the relative dimension: isomorphic groups over
  `k` have the same fitted polynomials. For a group over a field every relative dimension is the
  dimension, so the count condition is never vacuous for a group of finite type.
- If `P` is fitted, its reverse is `∏_α (1 − αX)`, it takes the value `1` at `0`
  (`Polynomial.coeff_zero_reverse`), and the arithmetic polynomial is monic of the degree of `P`.
- The trace of a monic polynomial split over `ℂ` is the sum of its complex roots
  (`Polynomial.Splits.nextCoeff_eq_neg_sum_roots_of_monic`).

**(b) The theorem for `G`.** Say that *the theorem holds for `G`* if:

- (i) `P_G` is fitted to the counts of `G`;
- (ii) every polynomial fitted to the counts of `G` is `P_G`;
- (iii) for every algebraically closed field `Ω` with a ring map `i : k → Ω` and every prime `ℓ` with
  `ℓ ≠ 0` in `k`, the group `G(Ω)[ℓ]` is finite;
- (iv) for such `Ω`, `i`, `ℓ` and every ring endomorphism `σ` of `Ω` with `σ(x)^q = x` for all `x`
  and `σ ∘ i = i`, the image of `P_G` in `ℚ_ℓ[X]` is the characteristic polynomial (Mathlib
  `LinearMap.charpoly`) of `σ_*` on `V_ℓ G(Ω)`, which is finite-dimensional by (iii);
- (v) if `G` is an abelian variety of dimension `d`, `P_G` has degree `2d`; and
- (vi) in that case `P_G(0) = q^(−d)`.

(OAI26lib, Spec.lean, FFPoly.Result.)

**(c) The Frobenius-polynomial hypothesis** is the statement that the theorem holds for every
finite field `k` and every good commutative group `G` over `k`. It is a hypothesis of the formal
library's route to §2.2 (c). §1.6 proves it from AbelianVarietiesOverFiniteFields §1.9. (OAI26lib,
Spec.lean, the class FFPoly.Available; its closed term FFPoly.Available.functionBSD takes classes of the
library on étale local surjectivity and base change, finiteness of its étale realization, the Weil
theorem for its cohomology, Gysin maps over fields, a Frobenius determinant class and the resolution
statement (R₀) of DivisorClassesOnSurfacesOverFiniteFields §10.6.)

**(d) Consequences.** Prove, for `G` with all relative dimensions `d` and the theorem holding for
`G`:

- the trace is the sum of the complex roots of `P_G`; the reverse of `P_G` is `∏_α (1 − αX)` and
  takes the value `1` at `0`; `P_G(1) = #G(k)/q^d`;
- if `G` is an abelian variety, the arithmetic polynomial takes the value `#G(k)` at `1`;
- for every `Ω`, `i`, `ℓ` as in (b) (iii), `V_ℓ G(Ω)` is finite-dimensional; for `σ` as in (b) (iv),
  the trace of `P_G` is the trace of `σ_*` on `V_ℓ G(Ω)`, and the reverse of `P_G` evaluated at `t` is
  `det(1 − tσ_*)` on `V_ℓ G(Ω)`;
- for every ring endomorphism `σ` of `Ω` with `σ(x) = x^q` for all `x` and `σ ∘ i = i`, the arithmetic
  polynomial is the characteristic polynomial of `σ_*` on `V_ℓ G(Ω)`; so the roots of `P_G` are the
  inverses of the eigenvalues of an arithmetic Frobenius;
- *extension of the field*: if `k′` is a finite field with a ring map `k → k′` and `#k′ = q^n`, `G′` is
  a good commutative group over `k′` identified by a cartesian square over `Spec k′ → Spec k` with the
  base change of a good `G`, and the theorem holds for `G` and for `G′`, then the complex roots of
  `P_(G′)` are the `n`-th powers of those of `P_G`, with multiplicity, and `tr_(G′)` is the sum of
  these powers.

Route. Over `ℂ` a monic polynomial with nonzero constant term has the reverse `∏(1 − αX)`; `P_G(1)` is
the count for `k′ = k` and `n = 1`; the trace is minus the subleading coefficient. For an endomorphism
`f` of a finite-dimensional space, the reverse of its characteristic polynomial at `t` is
`det(1 − tf)` (Mathlib `Matrix.reverse_charpoly`, with `Matrix.charpolyRev` `= det(1 − X·M)`). An
arithmetic Frobenius `σ′` is inverse to the geometric one on `V_ℓ G(Ω)`, and the characteristic
polynomial of an inverse is `(−1)^n det(σ)⁻¹` times the reverse (Mathlib `Matrix.charpoly_inv`); with
`det(σ)·det(σ′) = 1` and the constant term `(−1)^n det σ` of the characteristic polynomial of `σ`, this
is the arithmetic polynomial. For an abelian variety, `deg P_G = 2d`, `P_G(0) = q^(−d)` and the
reverse at `1` is `P_G(1)`, so the arithmetic polynomial at `1` is `q^d·#G(k)/q^d = #G(k)`. Extension:
`Q = ∏(X − α^n)` is rational (symmetric in the roots), monic, nonzero at `0`, has roots of absolute
value at most `(#k′)^(−1/2)`, and has the counts of `G′`, because a finite `k″` over `k′` with
`#k″ = (#k′)^m` has `q^(nm)` elements and `G′(k″) = G(k″)`; so `Q` is fitted to `G′` and is `P_(G′)`
by (b) (ii) for `G′`. Both kinds of Frobenius exist and fix `i`: `x ↦ x^q` is an injective ring
endomorphism of `Ω`, onto as `Ω` is algebraically closed, and it fixes `k`. Status: T1 given the
theorem for `G`. (OAI26lib, API.lean and Extension.lean.)

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; Tau Ceti
`TauCeti.TateModule`; Mathlib `Polynomial.aroots`, `Polynomial.reverse`, `Polynomial.nextCoeff`,
`Polynomial.coeff_zero_reverse`, `Polynomial.Splits.nextCoeff_eq_neg_sum_roots_of_monic`,
`LinearMap.charpoly`, `Matrix.charpolyRev`, `Matrix.reverse_charpoly`, `Matrix.charpoly_inv`.

**Checks.**

- `𝔾_m`: `#𝔾_m(𝔽_(q^n))/q^n = 1 − q^(−n)`, so `P = X − 1/q`, `tr = 1/q`, and the arithmetic polynomial
  is `X − q`, whose value at `1` is `−(q − 1)`, not `#𝔾_m(k) = q − 1`: the value `#G(k)` of (d) is
  asserted for abelian varieties only. Geometric Frobenius acts on `V_ℓ 𝔾_m = ℚ_ℓ(1)` by `1/q`
  (Conventions), in agreement with (b) (iv).
- *Direction of Frobenius.* The polynomial `X − q`, which an arithmetic Frobenius would give for
  `𝔾_m`, has the root `q` with `|q|² = q² > 1/q`: the root bound excludes the arithmetic convention.
- `𝔾_a` and the trivial group: the counts are `1`, so `P = 1`, of degree `0`, with trace `0`; and
  `V_ℓ 𝔾_a(Ω) = 0`, whose characteristic polynomial is `1`.
- An elliptic curve `E` with `#E(k) = q + 1 − a` has `P_E = X² − (a/q)X + 1/q`, trace `a/q`, arithmetic
  polynomial `X² − aX + q`, `P_E(1) = #E(k)/q`, degree `2 = 2d` and `P_E(0) = q^(−1)`.
- *Extension of the field.* For `q = 2`, `a = 1` and `k′ = 𝔽_4`: the roots of `P_E` are the inverses
  `α⁻¹, ᾱ⁻¹` of the roots of `X² − X + 2`, their squares sum to `(a² − 2q)/q² = −3/4`, so
  `P_(E′) = X² + (3/4)X + 1/4` and `P_(E′)(1) = 2 = #E(𝔽_4)/4`, with `#E(𝔽_4) = 4 + 1 − (a² − 2q) = 8`.

### 1.6 The Frobenius-polynomial hypothesis holds

Prove: for every finite field `k` and every good commutative group `G` over `k`, the theorem of
§1.1 (b) holds for `G`; in particular the Frobenius-polynomial hypothesis §1.1 (c) holds. In
`Suggested.lean`: `existsUnique_isFittedToCounts` is (i) and (ii), `charpoly_rationalTateModule` is
(iii), (iv) and the finite dimension of `V_ℓ G(Ω)`, and `isFittedToCounts_abelianVariety` is (v) and
(vi), for `G` of relative dimension `d` (Mathlib `AlgebraicGeometry.SmoothOfRelativeDimension`),
geometrically connected, separated and quasi-compact.

Route. Let `d = dim G` and `q = #k`. A finite field `k′` with a ring map `k → k′` and `#k′ = q^n` is an
extension of degree `n ≥ 1`, `k`-isomorphic to every other one (Mathlib
`FiniteField.algEquivExtension`), so `#G(k′)` depends only on `n`; hence fitted polynomials are the
polynomials of AbelianVarietiesOverFiniteFields §1.9 (a), which give (i) and (ii); that section writes
`P^geom_G` for `P_G`. For (iii), AbelianVarietiesOverFiniteFields §1.9 (b) makes `G(k̄)[ℓ^m]` finite for
an algebraic closure `k̄` and every `m`, so the kernel of `ℓ^m` is a group of finite type over `k` with
finitely many geometric points, hence finite over `k`; its points with values in `Ω` therefore lie in
the algebraic closure `k̄_Ω` of `k` in `Ω`, and `G(Ω)[ℓ^m] = G(k̄_Ω)[ℓ^m]`. For (iv), `σ` maps `k̄_Ω` to
itself and restricts there to its geometric Frobenius, and `V_ℓ G(Ω) = V_ℓ G(k̄_Ω)` compatibly with
`σ_*`, so AbelianVarietiesOverFiniteFields §1.9 (b) gives the characteristic polynomial. (v) and (vi)
are AbelianVarietiesOverFiniteFields §1.9 (c). Status: T1.

*Needs:* §1.1; AbelianVarietiesOverFiniteFields §1.9; Mathlib `FiniteField.algEquivExtension`,
`AlgebraicGeometry.SmoothOfRelativeDimension`.

**Checks.**

- For `G = 𝔾_m × E` with `E` as in §1.1, the counts multiply, `P_G = (X − 1/q)(X² − (a/q)X + 1/q)`, and
  `V_ℓ G(Ω) = ℚ_ℓ(1) ⊕ V_ℓ E(Ω)`; AbelianVarietiesOverFiniteFields §1.9 (d) (multiplicativity in exact
  sequences) is the general form.
- *Connectedness is needed.* For the constant group `ℤ/2` over `𝔽_q` (smooth, not geometrically
  connected) the counts are `2` for every `n`, while a fitted `P` would need `∏(1 − α^n) = 2` for
  every `n` with `|α| < 1`; letting `n → ∞` the left side tends to `1`, so no polynomial is fitted and
  (i) fails.

### Examples

The multiplicative and additive groups, an elliptic curve over `𝔽_2` with `a = 1`, and its base
change to `𝔽_4`; the constant group `ℤ/2`, where the theorem fails.

### Dependencies

§1.1 uses DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 (transport of points), Tau Ceti's Tate
modules and Mathlib's polynomial and characteristic-polynomial API. §1.6 uses §1.1 and
AbelianVarietiesOverFiniteFields §1.9, with Mathlib's `FiniteField.algEquivExtension`.

## Layer 2: Local factors at every place

This layer proves that, in equal positive characteristic, the residue tests for inertia and
Frobenius agree with the tests on roots of unity; defines local polynomials of a commutative group
along a map of fields by geometric Frobenius on the inertia invariants of first ℓ-adic cohomology;
proves that the local polynomial of an abelian variety at a place of a base exists and is unique and
computes its value at `1` through the special fibre of a Néron model; and identifies it with the local
Euler factor.

### 2.1 Residue tests in equal positive characteristic

Let `O` be a henselian local domain of prime characteristic `p` that is integrally closed in its
fraction field `F`, with finite residue field of `q` elements. Let `F^alg` be an algebraic closure of
`F`, `Gal_F` the group of `F`-automorphisms of `F^alg`, and `O^alg` the integral closure of `O` in
`F^alg`; every `σ ∈ Gal_F` maps `O^alg` onto itself. For `m ≥ 1`, say that `σ` *inverts the `m`-th
power on residues* if for every `x ∈ O^alg` the element `σ(x)^m − x` is not a unit of `O^alg`: the
`m`-th power of the residue of `σ(x)` is the residue of `x`, so on residues `σ` undoes the `m`-th power
map rather than applying it. Prove:

- (a) `O^alg` is a local ring;
- (b) for every `m ≥ 1`, `σ` inverts the `m`-th power on residues if and only if `σ(ζ)^m = ζ` for every
  root of unity `ζ ∈ F^alg`; for `m = 1`, if and only if `σ` fixes every root of unity;
- (c) some `σ ∈ Gal_F` has `σ(ζ)^q = ζ` for every root of unity `ζ`.

In `Suggested.lean` this is `residueTests`, with the condition of (b) as `InvertsPowOnResidues` (for
every `x ∈ O^alg` some `y ∈ O^alg` equals `σ(x)` and `y^m − x` is not a unit, which says the same as
`σ` preserves `O^alg`) and the roots of unity as the elements of finite order (Mathlib
`IsOfFinOrder`).

Route. (a) `O^alg` is the union of the finite `O`-subalgebras of `F^alg`, each a domain integral over
the henselian `O`, hence local (SchemeAndStackFoundations §0.14), with local inclusions; so `O^alg`
is local. Let `C ⊂ F^alg` be the algebraic closure of `𝔽_p`. Every nonzero `c ∈ C` lies in a finite
field, so `c^(#𝔽 − 1) = 1` (Mathlib `FiniteField.pow_card_sub_one_eq_one`): `C` is `{0}` with the
roots of unity, and `C ⊂ O^alg`. The residue map `r : O^alg → κ` is injective on the field `C`, and
onto: `κ` is algebraic over the finite residue field of `O`, so each nonzero element of `κ` is a root
of `X^n − 1` for some `n` prime to `p`, and the `n` distinct roots of `X^n − 1` in `C` map
injectively to the at most `n` roots in `κ`. (b) If `σ` inverts the `m`-th power on residues and `ζ`
is a root of unity, `w = σ(ζ) ∈ C` has `r(w^m) = r(ζ)`, so `w^m = ζ`. Conversely, for `x ∈ O^alg`
choose `z ∈ C` with `r(z) = r(x)` (`z = 0` if `x` is not a unit); then
`r(σ(x)^m) = r(σ(z))^m = r(σ(z)^m) = r(z) = r(x)`, as `σ(x) − σ(z)` lies in the maximal ideal and
`σ(z)^m = z`, so `σ(x)^m − x` is not a unit. (c) An element of `F` algebraic over `𝔽_p` is integral
over `O`, hence in `O` (integrally closed), and the residue map is injective on such elements;
Hensel's lemma puts the `q` roots of `X^q − X` in `O`; so `F ∩ C = 𝔽_q`. Then `F ⊗_(𝔽_q) C` is the
field `FC ⊂ F^alg`, its automorphism `1 ⊗ φ⁻¹`, with `φ` the `q`-power map of `C`, extends to an
`F`-embedding of `F^alg` into itself (Mathlib `IsAlgClosed.lift`), which is onto because `F^alg` is
algebraic over `F`. Status: T1.

*Needs:* SchemeAndStackFoundations §0.14; Mathlib `HenselianLocalRing`, `integralClosure`,
`AlgebraicClosure`, `FiniteField.pow_card_sub_one_eq_one`, `IsAlgClosed.lift`, `IsOfFinOrder`.

**Checks.**

- *Characteristic `p` is needed.* For `O = ℤ_p` (characteristic `0`, residue field `𝔽_p`) and `ζ` a
  primitive `p²`-th root of unity (`ζ = i` when `p = 2`), `ℚ_p(ζ)/ℚ_p` is totally ramified of degree
  `p(p − 1) ≥ 2`, so some `σ` in the inertia group of `ℚ_p` moves `ζ`; such a `σ` acts trivially on the
  residue field of `O^alg`, so `σ(x) − x` lies in the maximal ideal for every `x ∈ O^alg`, while
  `σ(ζ) ≠ ζ`. The residue test for `m = 1` holds and the root-of-unity test fails. A primitive `p`-th
  root of unity would not do for `p = 2`: it is `−1 ∈ ℚ_2`, fixed by every `σ`.
- *Integral closedness is needed for (c).* `O = 𝔽_p + t·𝔽_(p²)[[t]]` is a complete, hence henselian,
  local domain with residue field `𝔽_p` and fraction field `𝔽_(p²)((t))`. Every `σ ∈ Gal_F` fixes
  `𝔽_(p²) ⊂ F`, but `σ(ζ)^p = ζ` would force `σ(ζ) = ζ^p ≠ ζ` for `ζ ∈ 𝔽_(p²) ∖ 𝔽_p`: no automorphism
  passes the test for `m = q = p`.
- *The exponents that occur are the powers of `q`.* If `σ(ζ)^m = ζ` for every root of unity `ζ`, then
  `x ↦ x^m` is the inverse of `σ` on `C`, a field automorphism fixing `F ∩ C = 𝔽_q`. Additivity forces
  `m` to be a power of `p` (for `p` odd, `m = 2` fails: squaring is not additive), and fixing `𝔽_q`
  forces a power of `q` (for `O = 𝔽_4[[t]]`, `m = 2` fails: squaring swaps the two roots of
  `X² + X + 1` in `𝔽_4 ⊂ F`). Conversely the identity passes for `m = 1` and `1 ⊗ φ^(−j)` for `m = q^j`.
- For `O = 𝔽_q[[t]]`: an automorphism acting on `t^(1/n)` through `μ_n` (`n` prime to `p`) and trivially
  on `C` passes the test for `m = 1`; one acting on `𝔽_q((t)) ⊗ 𝔽̄_q` by `1 ⊗ φ⁻¹` passes it for `m = q`.
- *Direction.* For `O = 𝔽_2[[t]]` and `m = q = 2`, `1 ⊗ φ⁻¹` passes the test and `1 ⊗ φ`, which squares
  the constants, fails it: for `a ∈ 𝔽_8` with `a³ + a + 1 = 0`, `1 ⊗ φ⁻¹` sends `a` to `a⁴` and
  `(a⁴)² = a⁸ = a`, while `(a²)² = a⁴ = a² + a ≠ a`.
- *The field case.* For `O = 𝔽_q`, `O^alg = 𝔽̄_q` has zero maximal ideal, both tests read `σ(x)^m = x`,
  and the `q`-th root map of `𝔽̄_q` passes them for `m = q`.

### 2.2 Local polynomials at the places of a base

Clauses (a) and (b) are made for every field `K`, every map of fields `K → K_v` and every commutative
group `A` over `K`, proper or not. The later clauses name their own data: (d) is made for every
abelian variety over every field; (c), (e), (f) and (g) at a place `v` of a base `B`, with `K` its
function field and `K → K_v` the map `loc_v`, and (c) and (e) for an abelian variety `A` over `K`.

**(a) Local Galois data.** Let `K` be a field, `A` a commutative group over `K`, `K → K_v` a map of
fields, `K_v^alg` an algebraic closure of `K_v` and `Gal_v` the group of `K_v`-automorphisms of
`K_v^alg`. An element `σ ∈ Gal_v` is *inertia* if it fixes every root of unity of `K_v^alg`, and a
*geometric Frobenius for* a natural number `q` if `σ(x)^q = x` for every root of unity `x` of
`K_v^alg`. Let `K̄` be the algebraic closure of `K` inside `K_v^alg`; every `σ` restricts to a
`K`-automorphism of `K̄`, and acts on `A_K̄ = A ×_K K̄` by `id × Spec(σ|_K̄)`. For a prime `ℓ`, `H_ℓ(A)`
is the first `ℓ`-adic cohomology of `A_K̄`: `ℚ_ℓ` tensored with the inverse limit of the
`H¹(A_K̄, ℤ/ℓ^n)` (Conventions). `σ` acts on `H_ℓ(A)` by pullback along `id × Spec(σ|_K̄)`, and the
inertia invariants `H_ℓ(A)^I` are the vectors fixed by every inertia `σ`. (OAI26lib,
NeronModels/LocalPoly.lean: LocalPoly.Gal, inertia, geomFrob, bar, semi, H, act and invSpace.)

**(b) Local polynomials.** `P ∈ ℚ[T]` is a *local polynomial of `A` at `K → K_v` for `q`* if some
`σ ∈ Gal_v` is a geometric Frobenius for `q`; for every prime `ℓ` nonzero in `K`, `H_ℓ(A)` is
finite-dimensional over `ℚ_ℓ`; and for every such `ℓ` and every geometric Frobenius `σ` for `q`, `σ`
maps `H_ℓ(A)^I` into itself and `P(t) = det(1 − (t/q)·σ | H_ℓ(A)^I)` for every `t ∈ ℚ_ℓ`. At a place
`v` of a base, the map is `loc_v` and `q = q_v`. For an abelian variety at a place, §2.8 identifies
`P(t)` with the factor `P_v(A, T)` of ArithmeticGaloisRepresentations §6.3 at `T = t/q_v`. (OAI26lib,
LocalPoly.lean, IsLocalPoly.)

**(c) The local factors theorem.** Prove: for every base `B`, every abelian variety `A` over `K` and
every place `v`, with the map `loc_v` and `q = q_v`, there is exactly one local polynomial `P` of `A` at
`v`; and for every Néron model `N` of `A` (NeronModelsAndHeights §2.2 (a)) and every local polynomial
`P` of `A` at `v`:

- `P(0) = 1` and `P(1) > 0`;
- the component number `c_v(N)` of NeronModelsAndHeights §2.2 (a) (the components of the fibre of `N`
  over an algebraic closure of `k_v` fixed by every `k_v`-automorphism) is not `0`;
- the local volume of `N` at `v` of NeronModelsAndHeights §3.4 (c) (the number of `k_v`-points of the
  fibre divided by that of its Lie algebra) is `P(1)·c_v(N)`;
- for every good commutative group `G` over `k_v` with a cartesian square identifying `G` with the fibre
  of `N` at `v`, `P` is the reverse of `P_G` (§1.1) and `c_v(N) = 1`.

No semistability is assumed: every reduction type is covered, and a good fibre need not be an abelian
variety. Status: T2; proved in the collection's Lean development (OAI26lib, NeronModels/LocalFactors.lean,
LocalFactorFacts and the class LocalFactors; the closed term LocalFactors.functionBSD applies an
instance taking the class of the dual, the class of Néron models of NeronModelsAndHeights §2.2 (b) and
the Frobenius-polynomial hypothesis to their closed terms, the last of which passes through (R₀)).
DivisorClassesOnSurfacesOverFiniteFields §4.3 (a) states `P_v(0) = 1`, integrality and independence of
`ℓ` for the local Euler factor, and §4.5 there states `c_v ≥ 1`, with `c_v = 1` at good places, for the
Néron model of NeronModelsAndSemistableAbelianVarieties. The statement is not stated in
`Suggested.lean`: its module docstring says what the pins lack.

**(d) The comparison with the Tate module.** Prove, given the class of the dual: for every field `K`,
every map of fields `K → K_v`, every abelian variety `A` over `K` and every prime `ℓ` nonzero in `K`,
`H_ℓ(A)` is finite-dimensional and there is a `ℚ_ℓ`-linear isomorphism
`e : V_ℓ A(K_v^alg) → H_ℓ(A)` with `σ(e(x)) = q·e(σ_* x)` for every natural number `q`, every geometric
Frobenius `σ` for `q` and every `x`. It is with `V_ℓ` of `A` itself, not of its dual nor of a linear
dual; it is equivariant only up to the factor `q`, so that `H_ℓ(A)` is `V_ℓ A` twisted by the inverse
cyclotomic character on the elements tested; `e` depends on a compatible system of roots of unity, a
dual and an isogeny to it; nothing is said of an element that is a geometric Frobenius for no `q`.

Route, the library's steps in order: `K̄` is algebraically closed; a compatible system `z` of primitive
`ℓ^n`-th roots of unity identifies `ℤ/ℓ^n` with `μ_(ℓ^n)`; the Kummer sequence
(SchemeAndStackFoundations §2.11) gives `0 → Γ(A_K̄, O)^×/ℓ^n → H¹(A_K̄, μ_(ℓ^n)) → Pic(A_K̄)[ℓ^n] → 0`,
whose first term vanishes because the global functions of the proper, connected and reduced `A_K̄`
are the constants; these maps are compatible with `n` and with pullbacks, so `z` gives
`ε_z : H_ℓ(A) ≅ V_ℓ Pic(A_K̄)`; for `g = id × Spec(σ|_K̄)` with `σ` a geometric Frobenius for `q`, `g^*`
carries the identification by `z` to that by `σ(z)`, and `z = σ(z)^q`, so `ε_z(g^*c) = q·g^*ε_z(c)`;
choose a dual `(D, P)` and an isogeny `f : A → D` (the clauses of existence and of an isogeny of
AbelianDualityAndLifting §2.4); `f` is bijective on `V_ℓ`, and the row map of `P` is bijective from
`V_ℓ D` to `V_ℓ Pic(A_K̄)` (injective rows and the torsion clause there); `g^*` of the row at `y` is the
row at `σ_* y`, and `f` is defined over `K`, so `e = ε_z⁻¹ ∘ (rows) ∘ V_ℓ(f)` has
`σ(e(x)) = q·e(σ_* x)`; `V_ℓ A(K̄)` is finite-dimensional, `A(K̄)[ℓ]` being the finite kernel of the
isogeny `[ℓ]` (the multiplication clause); and `V_ℓ A(K̄) = V_ℓ A(K_v^alg)`, since the points of the
finite `K`-scheme `A[ℓ^n]` in `K_v^alg` are algebraic over `K`. Status: T2. (OAI26lib,
NeronModels/LocalFactors: Kummer.lean, Dual.lean and Galois.lean, with KummerCohomology/PicTate.lean.)

**(e) The library's route to (c).**

- (e1) *The unramified ring.* `Ô_v` has a coefficient field `k_v ⊂ Ô_v` (the finite field `k_v` is
  smooth over `𝔽_p` and lifts along the henselian `Ô_v`, SchemeAndStackFoundations §0.14), and
  `R = Ô_v ⊗_(k_v) k̄_v` is a henselian discrete valuation ring with maximal ideal `m_v R` and residue
  field `k̄_v`: it is free and integral over `Ô_v` with `R/m_v R = k̄_v`, so `m_v R` is its only maximal
  ideal, a non-unit is divisible by a uniformizer `π` of `Ô_v`, a prime not containing `π` consists of
  elements divisible by every power of `π`, which vanish by freeness, so `R` is a domain and a discrete
  valuation ring, henselian as it is integral over `Ô_v`. Its fraction field `F` embeds in `K_v^alg`,
  where the image of `k̄_v` is the algebraic closure of `𝔽_p`, which holds the roots of unity; the
  geometric Frobenius `fr` of `k̄_v` extends to `φ = 1 ⊗ fr` on `R` and to `τ` on `F`, and `τ` extends
  to an automorphism of `K_v^alg`, a geometric Frobenius for `q_v`. An element of `Gal_v` is inertia
  if and only if it fixes `F`, and a geometric Frobenius for `q_v` if and only if it restricts to `τ`.
- (e2) Through `e` of (d), `H_ℓ(A)^I` is `V_ℓ A(F)`, on which `σ` acts as `q_v·τ_*` (Galois descent from
  `K_v^alg` to `F` on torsion prime to the characteristic; inertia is the case `q = 1`).
- (e3) `A(F) = N(F) ← N(R)` is bijective by clause (4) of NeronModelsAndHeights §2.2 (b), as
  `m_v R = m_R`.
- (e4) Reduction `N(R) → G(k̄_v)`, `G` the fibre at `v`, is bijective on `V_ℓ`
  (NeronModelsAndSemistableAbelianVarieties §5.8); so `H_ℓ(A)^I` is `V_ℓ G(k̄_v)` with `σ` acting as
  `q_v·fr_*`.
- (e5) `V_ℓ G⁰ = V_ℓ G`, the identity component `G⁰` having finite index; by §1.6 and the determinant
  clause of §1.1 (d) for the good group `G⁰`, the reverse of `P_(G⁰)` is a local polynomial, and the
  only one, since two of them agree at every point of the infinite field `ℚ_ℓ` for one `ℓ ≠ p` and one
  `σ`. Then `P(0) = 1` and `P(1) = #G⁰(k_v)/q_v^d > 0` (§1.1 (d)). The projection
  `G → π₀(G/k_v)` is faithfully flat with kernel `G⁰` (NeronModelsAndSemistableAbelianVarieties §2.2),
  so `0 → G⁰ → G → π₀(G/k_v) → 0` is exact with smooth terms and `G⁰` connected, and Lang's theorem
  over the finite field `k_v` makes `G(k_v) → π₀(G/k_v)(k_v)` onto (ReductiveGroupsPartII §RG2.3.7 (c));
  its kernel is `G⁰(k_v)`, and `c_v = #π₀(G/k_v)(k_v) ≥ 1` (NeronModelsAndHeights §2.2 (a)), so
  `#G(k_v) = c_v·#G⁰(k_v)`. With `#Lie(G)(k_v) = q_v^d` this gives the volume `P(1)·c_v`; if `G` is
  good, `G⁰ = G`, `P` is the reverse of `P_G` and `c_v = 1`.

Status: T2. (OAI26lib, NeronModels/LocalFactors: Unram.lean, Model.lean, Reduction.lean, Special.lean,
Dvr.lean, Count.lean and InertiaInvariants.lean.)

**(f) Inertia and Frobenius in equal characteristic.** EtaleCohomologyFoundations §F.3a defines the
inertia group of a henselian trait as the kernel of the map to the Galois group of the residue field.
Here `K_v ≅ k_v((t))` has characteristic `p`, the roots of unity of `K_v^alg` are the nonzero elements
of the algebraic closure of `𝔽_p` in it, and the maximal unramified extension is the extension of
constants of (e1); so an automorphism is inertia in the sense of §F.3a there if and only if it fixes
these constants, which is the test of (a), and it lifts the geometric Frobenius of `k̄_v` if and only if
it acts on them by the inverse of the `q_v`-th power, which is the test for `q_v`; (g) proves these
equivalences in the form of residues.

**(g) The local setup.** For a place `v` let `O_v^alg` be the integral closure of `Ô_v` in `K_v^alg`,
and say that `σ ∈ Gal_v` inverts the `m`-th power on residues if for every `x ∈ O_v^alg` there is
`y ∈ O_v^alg` with `y = σ(x)` and `y^m − x` not a unit (§2.1). Prove: for every base and every place,
`O_v^alg` is a local ring; `σ` inverts the first power on residues, that is acts trivially on them, if
and only if `σ` is inertia; `σ` inverts the `q_v`-th power on residues if and only if `σ` is a geometric
Frobenius for `q_v`; and some `σ` is a geometric Frobenius for `q_v`.

Route. `Ô_v` is a complete discrete valuation ring of characteristic `p` with residue field of `q_v`
elements (DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 (b)), henselian as it is adically
complete (Mathlib `IsAdicComplete.henselianRing`) and integrally closed; apply §2.1 with `m = 1` and
`m = q_v`. DivisorClassesOnSurfacesOverFiniteFields §10.4 proves that every place satisfies the setup
conditions there (`O_v^alg` local and an element passing the residue test for `q_v`); (g) adds the
equivalence of the residue tests with the root-of-unity tests. Status: T1; proved in the collection's
Lean development (OAI26lib, StatementComparison/LocalSetup.lean, the class LocalSetup; closed term
StatementComparison.LocalSetup.functionBSD, with no class argument; route in
NeronModels/LocalFactors/Residue.lean).

*Needs:* §§1.1, 1.6 and 2.1; NeronModelsAndHeights §§2.2 and 3.4; AbelianDualityAndLifting §2.4;
DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1;
NeronModelsAndSemistableAbelianVarieties §§2.1, 2.2 and 5.8; ReductiveGroupsPartII §RG2.3.7;
SchemeAndStackFoundations §§0.14, 2.1 and 2.11; EtaleCohomologyFoundations §F.3a; Mathlib
`CategoryTheory.Sheaf.H`, `AlgebraicGeometry.Scheme.smallEtaleTopology`, `IsAdicComplete.henselianRing`,
`AlgebraicClosure`, `LinearMap.det`.

**Checks.**

- *Split multiplicative reduction of type `I_n`.* The identity component of the fibre is `𝔾_m`,
  `P = 1 − t/q_v`, `P(1) = (q_v − 1)/q_v > 0`, `c_v = n`, and the volume is `n(q_v − 1)/q_v`, the number
  `n(q_v − 1)` of points of the fibre divided by `q_v`.
- *Nonsplit multiplicative reduction.* The identity component is the norm-one torus `T` of the
  quadratic extension, with `#T(𝔽_(q^n)) = q^n − (−1)^n`, so `P_T = X + 1/q_v` and `P = 1 + t/q_v`,
  with `P(1) = (q_v + 1)/q_v = #T(k_v)/q_v`.
- *Additive reduction.* The identity component is unipotent, `P = 1` and the volume is `c_v`.
- *Good reduction.* The fibre is an elliptic curve `E` with `#E(k_v) = q_v + 1 − a`, which is good, so
  `P = 1 − (a/q_v)t + (1/q_v)t²`, the reverse of `P_E`, with `P(1) = #E(k_v)/q_v` and `c_v = 1`.
- *The normalization `t/q`.* With `det(1 − tσ)` in (b) in place of `det(1 − (t/q)σ)`, split
  multiplicative reduction would give `1 − t`, whose value at `1` is `0`; the clause `P(1) > 0` of (c)
  excludes that normalization.
- *A group that is not proper.* For `A = 𝔾_m` over the function field `K` of a base and a place `v`,
  Kummer theory gives `H¹(𝔾_(m,K̄), μ_(ℓ^n)) = ℤ/ℓ^n`, generated by the class of the coordinate, which is
  defined over `K`; so `H_ℓ(𝔾_m) = ℚ_ℓ(−1)`, fixed by inertia, and a geometric Frobenius for `q_v` acts
  on it by `q_v` (Conventions). The local polynomial of `𝔾_m` at `v` is `det(1 − (t/q_v)·q_v) = 1 − t`,
  with value `0` at `1`: (a) and (b) apply to `𝔾_m`, and (c) asserts `P(1) > 0` for abelian varieties
  only.
- *The zero abelian variety.* `H_ℓ = 0`, the empty determinant gives `P = 1`, `c_v = 1`, and the volume
  is `1/1 = P(1)·c_v`.

### 2.7 The local polynomial through the identity component over a local field

Let `K` be a nonarchimedean local field with ring `R`, finite residue field `k` of `q` elements, `A` an
abelian variety over `K` of dimension `d` with Néron model `N` over `R`, `N⁰` its identity component
(NeronModelsAndSemistableAbelianVarieties §2.1), `Φ_A = π₀(N_k/k)` (NeronModelsAndSemistableAbelianVarieties
§2.2) and `ℓ ≠ char k`. Prove:

- (a) the local Euler factor `P_v(A, T)` of ArithmeticGaloisRepresentations §6.3 is the reverse of the
  Frobenius polynomial `P_(N⁰_k)` of §1.1 evaluated at `qT`;
- (b) `P_v(A, 1/q)·#Φ_A(k) = #N_k(k)/q^d`, and `P_v(A, 1/q) = #N⁰_k(k)/q^d > 0`.

Route. NeronModelsAndSemistableAbelianVarieties §5.9 gives `P_v(A, T) = det(1 − qT·Φ | V_ℓ N⁰_k(k̄))`
with `Φ` geometric Frobenius. The identity fibre `N⁰_k` is smooth and geometrically irreducible, hence
good, so §1.6 and §1.1 (d) make the reverse of `P_(N⁰_k)` at `t` equal to `det(1 − tΦ | V_ℓ N⁰_k(k̄))`;
take `t = qT`. For (b), `P_v(A, 1/q)` is the reverse of `P_(N⁰_k)` at `1`, which is
`P_(N⁰_k)(1) = #N⁰_k(k)/q^d` (§1.1 (d)). The map `N_k(k) → Φ_A(k)` is onto, the residue field being
finite (RelativeJacobiansAndIntegralCurveModels §4.1), with kernel `N⁰_k(k)`, the kernel of
`N_k → Φ_A` being `N⁰_k` (NeronModelsAndSemistableAbelianVarieties §2.2); so
`#N_k(k) = #Φ_A(k)·#N⁰_k(k)`, and `#Φ_A(k)` is the number of components of `N_k ⊗ k̄` fixed by
`Gal(k̄/k)` (NeronModelsAndSemistableAbelianVarieties §2.2). Status: T1.

*Needs:* §§1.1 and 1.6; NeronModelsAndSemistableAbelianVarieties §§2.1, 2.2 and 5.9;
RelativeJacobiansAndIntegralCurveModels §4.1; ArithmeticGaloisRepresentations §6.3.

**Checks.**

- Split `I_n`: the reverse of `P_(𝔾_m) = X − 1/q` is `1 − X/q`, which at `qT` is `1 − T`, the factor of
  NeronModelsAndSemistableAbelianVarieties §5.6; `P_v(A, 1/q)·n = n(q − 1)/q = #N_k(k)/q`.
- *Rational, not geometric, components.* Nonsplit `I_3` over `𝔽_2`: Frobenius acts on the geometric
  component group `ℤ/3` by `−1`, so `#Φ_A(k) = 1`; `N⁰_k` is the norm-one torus, with `3` points, so
  `#N_k(k) = 3` and `P_v(A, 1/2)·1 = (1 + 1/2)·1 = 3/2 = #N_k(k)/2`. The geometric count `3` in place of
  `#Φ_A(k)` would give `9/2`.
- Good elliptic reduction with `#E(k) = q + 1 − a`: the reverse of `X² − (a/q)X + 1/q` at `qT` is
  `1 − aT + qT²`, the factor of NeronModelsAndSemistableAbelianVarieties §5.0c.
- *Evaluation point.* Evaluating the reverse at `T` instead of `qT` would give `1 − T/q` at a split
  multiplicative place, which is not the factor `1 − T` of
  NeronModelsAndSemistableAbelianVarieties §5.6.
- *Mixed characteristic.* For split `I_2` over `ℚ_3`, `P_v(A, 1/3)·2 = (2/3)·2 = 4/3 = #N_k(𝔽_3)/3`.

### 2.8 Local polynomials are the local Euler factors

Prove, given the class of the dual: for every base `B`, every abelian variety `A` over `K`, every place
`v` and every `P ∈ ℚ[T]`, `P` is a local polynomial of `A` at `v` (§2.2 (b)) if and only if
`P(t) = P_v(A, t/q_v)` for every prime `ℓ ≠ p`, with `P_v(A, T)` the factor of
ArithmeticGaloisRepresentations §6.3 for `A` over `K_v`. So §2.2 (c) is a statement about `P_v(A, T)`,
whose value at `1/q_v` is `P(1)`, and its route (e2)–(e5) is the library's route to
NeronModelsAndSemistableAbelianVarieties §5.9 and to the count of §2.7 (b).

Route. By §2.2 (f) and (g), the inertia elements of §2.2 (a) are those of the inertia group `I_v`, the
geometric Frobenius elements for `q_v` are the lifts of the geometric Frobenius `Φ`, and one exists.
Inertia is the case `q = 1` of §2.2 (d), so `e` carries `V^(I_v)`, `V = V_ℓ A(K_v^alg)`, onto
`H_ℓ(A)^I` and `q_v·σ_*` to `σ`; the determinant of §2.2 (b) is `det(1 − tΦ | V^(I_v))`. This is
`P_v(A, t/q_v)`, because `Hom(V, ℚ_ℓ) ≅ V(−1)` equivariantly (AbelianSchemesAndArithmeticModuli §A4.15,
through a polarization of `A` defined over `K`: `A` is projective over `K` by
AbelianSchemesAndArithmeticModuli §A2.8 (1), and an ample class `L` on it gives the polarization `φ_L`
of AbelianSchemesAndArithmeticModuli §A2.5) and, by the tests of §2.2 (a), `I_v` fixes `ℚ_ℓ(1)` while
`Φ` acts on it by `q_v⁻¹`. `P_v` does not depend on `ℓ` (NeronModelsAndSemistableAbelianVarieties §5.6).
DivisorClassesOnSurfacesOverFiniteFields §10.4 makes the same identification for the families of local
polynomials of its statement file, defined with the residue tests of §2.2 (g). Status: T1 given
§2.2 (d).

The manuscript defines `P_v` with `H¹` of `A` over an algebraic closure of `K`, inertia invariants and
geometric Frobenius at every place, bad places included, and `c_v` as the number of rational components
of the Néron fibre (OAI26TCD, §1.2, p. 2); it treats the bad places with sheaves on the curve, using
that multiplication by `ℓ` is étale and surjective on the identity component and that `V_ℓ A ≅ H¹(1)`
through a polarization (Lemma 13.12 and its proof, p. 70). The library's polynomial is in `t = qT`, so
its value at `1` is `P_v(1/q_v)`; it uses an isogeny to a dual where the manuscript has a polarization;
it argues place by place with the unramified ring of §2.2 (e) rather than with sheaves on the curve; and
it uses étaleness of multiplication by `ℓ^n` on the whole Néron model and on every smooth commutative
group (NeronModelsAndSemistableAbelianVarieties §5.8), where the manuscript uses the identity component.

*Needs:* §§2.1 and 2.2; AbelianDualityAndLifting §2.4; AbelianSchemesAndArithmeticModuli §§A2.5, A2.8
and A4.15; ArithmeticGaloisRepresentations §6.3; NeronModelsAndSemistableAbelianVarieties §5.6;
EtaleCohomologyFoundations §F.3a.

**Checks.**

- At a split multiplicative place `P(t) = 1 − t/q_v` (§2.2) and `P_v(A, T) = 1 − T`, so
  `P(t) = P_v(A, t/q_v)`; with the arithmetic convention on homological invariants the factor would be
  `1 − qT` (NeronModelsAndSemistableAbelianVarieties §5.6) and the equivalence would fail.
- At a good place `P(t) = 1 − (a/q_v)t + (1/q_v)t²` and `P_v(A, T) = 1 − aT + q_vT²`, and
  `P_v(A, t/q_v) = 1 − (a/q_v)t + (1/q_v)t²`.

### Examples

The four reduction types of an elliptic curve (good, split and nonsplit multiplicative, additive) at a
place of `𝔽_q(t)`; the ring `𝔽_q[[t]]` with its tame inertia and its Frobenius `1 ⊗ φ⁻¹`; `ℤ_p` and the
ring `𝔽_p + t·𝔽_(p²)[[t]]`, where the residue tests and the root-of-unity tests part.

### Dependencies

§2.1 uses SchemeAndStackFoundations §0.14 and Mathlib's henselian rings, integral closures, finite
fields and extension of embeddings. §2.2 uses §§1.1, 1.6 and 2.1; NeronModelsAndHeights §§2.2 and 3.4;
AbelianDualityAndLifting §2.4; DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; NeronModelsAndSemistableAbelianVarieties §§2.1,
2.2 and 5.8; ReductiveGroupsPartII §RG2.3.7; SchemeAndStackFoundations §§0.14, 2.1 and 2.11;
EtaleCohomologyFoundations §F.3a. §2.7 uses §§1.1 and 1.6, NeronModelsAndSemistableAbelianVarieties
§§2.1, 2.2 and 5.9, RelativeJacobiansAndIntegralCurveModels §4.1 and ArithmeticGaloisRepresentations
§6.3. §2.8 uses §§2.1 and 2.2, AbelianDualityAndLifting §2.4,
AbelianSchemesAndArithmeticModuli §§A2.5, A2.8 and A4.15, ArithmeticGaloisRepresentations §6.3,
NeronModelsAndSemistableAbelianVarieties §5.6 and EtaleCohomologyFoundations §F.3a.

## Layer 3: Heights, regulators and finite generation

This layer measures line bundles on the base curve by absolute degrees, defines the height of a dual
triple by degrees on all good models with connected fibres, and proves finite generation, existence
and uniqueness of heights, positivity of regulators, the bounded difference with heights on proper
models, and finite generation of the sections of an abelian scheme over the torus.

### 3.3 Absolute degrees, heights, witnesses and regulators

Fix a base `B`.

**(a) Absolute degree.** The absolute degree of a line bundle `L` on `X` is `deg B` times its degree
over `k` (Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree`), an integer: for a rational
section with divisor `Σ n_v v` it is `Σ n_v deg v`, each place weighted by `log_p q_v`. In
`Suggested.lean` it is `absDeg`. (OAI26lib, Heights/NeronTateHeight.lean, Base.absDeg.)

**(b) Height.** For commutative groups `A`, `D` over `K`, a class `P ∈ Pic(A × D)` and a biadditive
`h : A(K) × D(K) → ℚ`, `h` is a *height for `(A, D, P)`* if: for all good commutative groups `G`, `H`
over `X`, all identifications of `A` and `D` with the generic fibres of `G` and `H` by cartesian squares
over `η`, every `L ∈ Pic(G ×_X H)` restricting to `P` on `A × D` and with trivial pullback along the
zero section of `G ×_X H`, all `x ∈ A(K)`, `y ∈ D(K)` and every section `z` of `G ×_X H → X` whose
restriction to `η` is `(x, y)`, `h(x, y)` is the absolute degree of `z^*L`. The condition is asked for
all such `G`, `H` and `L`; it is vacuous if none exists or if `(x, y)` does not extend. In
`Suggested.lean` it is `IsHeight`, with the identifications as isomorphisms of groups from `A` and `D`
to the base changes along `η` and the restriction to `A × D` along `genericFibreMap`.
(NeronTateHeight.lean, IsHeight.)

**(c) Witness.** A *height witness* for `(A, D, P)` is `G`, `H`, the two cartesian identifications and
`L` as in (b) such that for all `x`, `y` there are natural numbers `m, n > 0` and a section of
`G ×_X H` extending `(mx, ny)` (`IsHeightWitness` in `Suggested.lean`). Prove: given a witness, a height
is unique, since two heights `h`, `h′` have `mn(h − h′)(x, y) = 0` and `ℚ` is torsion-free. Status: T1.
(Heights/Witness.lean, HeightWitness.)

**(d) Regulators.** For an abelian group `M`, `M/tors` is its quotient by the torsion subgroup
(Mathlib `AddCommGroup.torsion`); a tuple `x_1, …, x_n` in `M` is a *basis modulo torsion* if its images
form a `ℤ`-basis of `M/tors` (Mathlib `Module.Basis`). For biadditive `h : M × M′ → ℚ`, `r ∈ ℚ` is a
*regulator of `h`* if there are `n` and tuples `x_1, …, x_n` in `M` and `y_1, …, y_n` in `M′`, both
bases modulo torsion, with `r = |det(h(x_i, y_j))|`; for `n = 0` the empty determinant is `1`
(`IsRegulator` in `Suggested.lean`). (Heights/Reg.lean, BasisMod and IsRegulator.)

DivisorClassesOnSurfacesOverFiniteFields §10.4 defines `NT(h)` for the class of a dual pair itself (the
sign of `P` here), by limits of degrees on proper models divided by `n²`, with natural logarithms
weighting `v` by `log q_v`; so its Néron–Tate pairing is `log p` times a height of (b). That
identification is made downstream (Downstream consumers below); HeightsRationalPointsAndObstructions
§1.20 states the corresponding pairing by degrees on Néron models. The manuscript takes the regulator as
the absolute determinant of the Néron–Tate pairing on integral bases of the free quotients of `A(K)` and
`A^∨(K)`, with natural logarithms, and characterizes the height by the Néron model of `A` and the
identity component of that of `A^∨` (OAI26TCD, §1.2, p. 2, and the proof of Lemma 13.7, pp. 65–67);
here the degree is in logarithms to base `p` and every good model with connected fibres is tested.

*Needs:* DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; DivisorClassesOnSurfacesOverFiniteFieldsPartII
§1.2; Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass`,
`TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree`; Mathlib `AddCommGroup.torsion`, `Module.Basis`,
`Matrix.det`.

**Checks.**

- *Absolute degree.* For `B = ℙ¹` over `𝔽_4`, `deg B = 2`: `O(1)` has absolute degree `2`, and a place
  of degree `3` over `k` has `q_v = 64` and weight `log_2 64 = 6 = 2·3`. With natural logarithms the
  weight would be `6 log 2`, which is not an integer.
- For `A = 0`, `A(K) = 0`, the empty tuples are bases modulo torsion and `r = 1`.
- Replacing `P` by `−P` replaces a height `h` by `−h` and leaves `|det|` unchanged: the sign convention
  does not change the regulator.
- For `M = ℤ ⊕ ℤ/2`, `M′ = ℤ` and `h((a, b), c) = 2ac`, both `(1, 0)` and `(1, 1)` are bases modulo
  torsion and give `r = 2`: the regulator does not depend on the torsion part of a basis.
- If `M/tors` is not free (`M = ℚ`) there is no regulator; a regulator forces `M/tors` and `M′/tors` to
  have equal finite ranks.
- *The normalization along the zero section.* For `A = D = 0` over `ℙ¹_(𝔽_4)` with `G = H = X`, the
  trivial class gives `h(0, 0) = 0`; the class `O(1)`, of absolute degree `2`, is excluded because its
  pullback along the zero section is not trivial.

### 3.4 Finite generation, heights and regulators

**(a) The weak Mordell–Weil hypothesis** is the statement that for every prime `p` and every abelian
scheme `A` over the torus `𝕋_p = Spec 𝔽_p[T, T⁻¹]` there is `n ≥ 2` with `A(𝕋_p)/nA(𝕋_p)` finite. It
is stated over the torus only and for some `n` only; §3.6 proves it. (OAI26lib, Heights/Weak.lean, the
class WeakMW; its closed term WeakMW.functionBSD takes the library's classes of Hochschild–Serre for
the extension of constants, of bounds for the cohomology of lisse sheaves of `ℤ/ℓ^j`-modules on the
torus over an algebraic closure of `𝔽_p`, and of tameness of abelian varieties over the torus; its
route embeds `A(𝕋_p)/ℓ`, for a prime `ℓ > p`, in `H¹` of the torus with coefficients in `A[ℓ]`.)

**(b) The Mordell–Weil package.** Prove: for every base `B`, for every abelian variety `A` over `K`,
`A(K)` is a finitely generated abelian group; and for every dual triple `(A, D, P)` over `K` there is
exactly one height for `(A, D, P)` (§3.3 (b)), a height witness exists (§3.3 (c)), and for every height
`h` there is a regulator `r` of `h` with `r > 0`. In `Suggested.lean`, `mordellWeilPackage` states the
clauses on heights, witnesses and regulators, with the dual triple given by `Represents`; the clause on
finite generation is HeightsRationalPointsAndObstructions §5.13b, cited in step (4).

Route.

- (1) *Identity models.* Let `N` and `M` be the Néron models of `A` and `D` and `G ⊂ N`, `J ⊂ M` their
  identity components, which satisfy every clause of an identity model but H-quasi-projectivity
  (NeronModelsAndHeights §2.3 (b), (c)): good, open immersions of groups, with unique extension of
  homomorphisms from good groups with a cartesian arrow over `η`, and with `G(X) → A(K)`, `J(X) → D(K)`
  injective with finite cokernels. They are H-quasi-projective over `X` (a quasi-compact immersion into
  some `ℙⁿ_X` over `X`) when `N` and `M` are, as NeronModelsAndHeights §2.2 (b) (2) gives under the
  resolution statement (R₀)_k for the constant field `k`, which (R₀) gives for a base of universe `0`;
  only the library's route below uses that.
- (2) *Extension.* `G ×_X J` is smooth over the regular `X`, hence regular (Tau Ceti
  `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`) with factorial local rings (Tau Ceti
  `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`), and integral. Every class on its generic
  fibre, a Noetherian integral scheme whose local rings are local rings of `G ×_X J`, is the class of a
  Weil divisor (Tau Ceti `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.weilToLineBundleClassHom_surjective`);
  the closure of a prime divisor of the generic fibre is a prime divisor of `G ×_X J`, and classes and
  Weil divisors agree on a locally factorial scheme compatibly with restriction
  (SchemeAndStackFoundations §3.4), so `P` extends to a class on `G ×_X J`; this is the case of a generic
  fibre of the surjectivity of `Pic` along flat monomorphisms that DivisorClassesOnSurfacesOverFiniteFieldsPartIII
  states in SchemeAndStackFoundations Layer 3. Subtract the pullback of its restriction to the zero
  section. The fibres of `G ×_X J` are smooth and connected, hence
  geometrically integral, so a class trivial on the generic fibre is pulled back from `X`
  (SchemeAndStackFoundations §3.9); the normalized extension `L` is therefore unique, and biadditive in
  the sense of the theorem of the square, the two sides of each identity agreeing on the generic fibre
  and along the zero sections.
- (3) *Height and witness.* `e(s, t) = absdeg((s, t)^*L)` is biadditive on `G(X) × J(X)`; extend it to
  `A(K) × D(K)` by the finite indices, `ℚ` being divisible. Any good `G′`, `J′` with cartesian arrows
  map to `G`, `J` by the extension property, and their normalized class is the pullback of `L` by
  uniqueness; so `e` is a height, `(G, J, L)` is a witness with `m`, `n` the indices, and the height is
  unique by §3.3 (c).
- (4) *Finite generation.* `K` is finitely generated over `𝔽_p`, so `A(K)` and `D(K)` are finitely
  generated (HeightsRationalPointsAndObstructions §5.13b).
- (5) *Regulator.* `G` and `J`, open subgroups with connected fibres containing the generic fibres, are
  the identity components `N⁰`, `M⁰` (NeronModelsAndSemistableAbelianVarieties §2.1), so `L` is the
  rigidified extension `𝒫` of HeightsRationalPointsAndObstructions §1.20 (a), `absdeg = λ/log p`, and by
  §1.20 (a) and (b) there the height is `⟨x, y⟩/log p` for its pairing `⟨ , ⟩`. By §1.20 (d) there,
  `⟨ , ⟩` is `log q` times the Néron–Tate height of `P` in the normalization of
  HeightsRationalPointsAndObstructions §0.10, through a polarization the form of its §0.21; after `D`
  is identified with `A^∨` by `P`, this is the Néron–Tate pairing of
  DivisorClassesOnSurfacesOverFiniteFields §4.4 (b), defined by the same height. That pairing is
  nondegenerate modulo torsion, with `rank A(K) = rank D(K)` (DivisorClassesOnSurfacesOverFiniteFields
  §4.4 (c)), and its absolute determinant on bases modulo torsion is `Reg(A/K) ≠ 0` (§4.4 (d) there). So
  bases modulo torsion of `A(K)` and `D(K)` (finitely generated by step (4)) have the same length `n`,
  and `r = |det(h(x_i, y_j))|`, which is `Reg(A/K)/(log p)^n`, is a regulator of `h` and is positive.

Status: T2 for the library's route below; the route above is T1. The theorem is proved in the
collection's Lean development (OAI26lib, Heights/MWSpec.lean, the class MWPackage; the closed term
MWPackage.functionBSD applies an instance taking the class of the dual, the classes of Néron models and
identity models of NeronModelsAndHeights §§2.2 and 2.3, a class on Weil restrictions, the weak
Mordell–Weil hypothesis (a) and the base tools of NeronModelsAndHeights §1.1 (d) to their closed
terms). The library's steps, in order, are (1)–(3) above, then: Northcott's property for
`x ↦ h(x, fx)` with `f : A → D` from the polarization clause and the diagonal formula
`(1, f)^*P = L₀ + [−1]^*L₀` of the class of the dual, since sections of bounded degree of a fixed very
ample bundle on the H-quasi-projective `G` are finitely many over a finite field; weak Mordell–Weil over
`K` by a model over the projective line whose sections over the torus are `A(K)`, a Weil restriction of
`N` along a cover of the line by `X` that is étale over the torus (that model is constructed downstream,
Downstream consumers below), with (a) for it; the descent theorem (Mathlib `AddCommGroup.fg_of_descent`,
with `a = 2`, `b = n²`, `c = 2q(g)`, as `2 < n²` for `n ≥ 2`); and step (5) through finiteness of
sublevel sets, the left kernel being torsion and the right one by the exchange of the dual triple. The
theorem of Lang and Néron is not on the library's route. The manuscript cites the finite generation of
the Lang–Néron group (OAI26TCD, Definition 13.3, p. 63, citing Conrad06, Theorem 7.1).
DivisorClassesOnSurfacesOverFiniteFields §4.4 states finite generation over a global function field,
the Néron–Tate pairing through the Poincaré bundle, its nondegeneracy modulo torsion and
`Reg(A/K) ≠ 0`.

*Needs:* §3.3; NeronModelsAndHeights §§2.2 and 2.3; DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2;
NeronModelsAndSemistableAbelianVarieties §2.1; SchemeAndStackFoundations §§3.4 and 3.9;
HeightsRationalPointsAndObstructions §§1.20 and 5.13b;
DivisorClassesOnSurfacesOverFiniteFields §4.4; Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety`,
`TauCeti.AlgebraicGeometry.IsRegular.of_smooth`, `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`,
`TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.weilToLineBundleClassHom_surjective`.

**Checks.**

- Rank zero (`A(K)` finite, for instance `A = 0`): the empty bases give `r = 1`.
- A constant elliptic curve `E₀` over `K = k(X)` has `E₀(K) = Mor(X, E₀)`, finitely generated though
  possibly infinite (for `X = E₀`, the identity is a point of infinite order). A constant point has
  height `0`, so a nonzero constant point of infinite order would contradict `r > 0`; over the finite
  constant field the constant points form the finite group `E₀(k)`, so they are torsion.

### 3.5 Heights on proper models

Prove: for every base `B`,

- (model) for every dual triple `(A, D, P)` there are a proper morphism `M → X`, a morphism
  `A × D → M` making the square with `η` cartesian, and `L ∈ Pic M` restricting to `P`;
- (extend) for every proper `M → X`, every `K`-point of `M` over `η` extends to exactly one section of
  `M → X`;
- (bound) for every dual triple, every height `h`, every proper `M → X` with a cartesian identification
  of `A × D` with its generic fibre and every `L ∈ Pic M` restricting to `P`, there is `C ∈ ℚ` with
  `|absdeg(s^*L) − h(x, y)| ≤ C` for all `x`, `y` and every section `s` of `M` extending `(x, y)`.

Flatness of `M` is not asked. In `Suggested.lean` this is `properHeights`, with the cartesian squares
as isomorphisms of `A × D` with the base change of `M` along `η`.

Route. (extend): spread the `K`-point over an open of `X` and extend it over the regular curve `X` by
the valuative criterion (Mathlib `AlgebraicGeometry.IsProper.eq_valuativeCriterion`); uniqueness by
separatedness. (model): the abelian variety `A × D` is projective over `K`
(AbelianSchemesAndArithmeticModuli §A2.8 (1), `Spec K` being Noetherian and normal); for an ample class
`H` on it, `P ⊗ H^m` and `H^m` are very ample for large `m` (AlgebraicModuliForArithmeticGeometry §1.4),
so `P` is the difference of two very ample classes; embed `A × D` by both into `X × ℙ^a × ℙ^b`, take the
scheme-theoretic image, whose generic fibre is `A × D` since forming the image commutes with the flat
`η`, and let `L` be the difference of the two `O(1)`. (bound): with the identity models `G`, `J`, the
normalized class `L′` of §3.4, the indices `m`, `n` and `z = [m] × [n]`, compare `mn·L` on `M` with `L′`
through the closure of the graph of `z` in `M ×_X (G ×_X J)`: a class trivial on the generic fibre
acquires a nonzero section after twisting by the pullback of a fixed line bundle from `X`, so its degree
along sections is bounded below; applied to both signs this gives `|mn·absdeg(s^*L) − h(mx, ny)| ≤ c`,
and `h(mx, ny) = mn·h(x, y)` with `mn ≥ 1`. This is HeightsRationalPointsAndObstructions §1.20 (c) read
through the identification `h = ⟨ , ⟩/log p` of §3.4, with HeightsRationalPointsAndObstructions §0.34.
Status: T2; proved in the collection's Lean development (OAI26lib, Heights/ProperSpec.lean, the class
ProperHeights; the closed term ProperHeights.functionBSD applies an instance taking the class of Néron
models, the class of identity models and the class of the dual to their closed terms).
DivisorClassesOnSurfacesOverFiniteFields §10.4 uses the same three facts in its clause `NT`. The
manuscript argues the comparison by a projective compactification and very ample differences (OAI26TCD,
proof of Lemma 13.7, p. 65).

*Needs:* §§3.3 and 3.4; NeronModelsAndHeights §§2.2 and 2.3; HeightsRationalPointsAndObstructions §§0.34
and 1.20; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1;
AbelianSchemesAndArithmeticModuli §A2.8; AlgebraicModuliForArithmeticGeometry §1.4; Mathlib
`AlgebraicGeometry.IsProper.eq_valuativeCriterion`; Tau Ceti `TauCeti.AlgebraicGeometry.IsProjective`.

**Checks.**

- For `A = D = 0`: `M = X` with `L = 0` is a model, the only section is the identity, `h = 0`, and
  (bound) holds with `C = 0`.
- *Flatness is not needed.* The disjoint union of a proper model with a reduced point over a place is
  proper with the same generic fibre, and, `X` being connected, has the same sections; (extend) and
  (bound) are unchanged.
- *Uniform in the section, not in the model.* For `A` an elliptic curve with `D = A`, replacing `L` by
  `L ⊗ π^*O(v)` changes `absdeg(s^*L)` by `deg v` for every section: the constant `C` depends on
  `(M, L)`, while the limit of `absdeg(s_n^*L)/n²` does not.

### 3.6 Sections of abelian schemes over the torus

Prove: for every connected Dedekind scheme `S` whose function field `K` is finitely generated over
its prime field and every abelian scheme `A` over `S`, the group `A(S)` is finitely generated; hence
`A(S)/nA(S)` is finite for every `n ≥ 1`. In particular, for `S = 𝕋_p`, with function field `𝔽_p(T)`,
the weak Mordell–Weil hypothesis §3.4 (a) holds, with every `n ≥ 2`.

Route. `A` is the Néron model of its generic fibre `A_K`
(NeronModelsAndSemistableAbelianVarieties §1.8), and the mapping property for the smooth test object
`S` makes `A(S) → A_K(K)` bijective; `A_K(K)` is finitely generated
(HeightsRationalPointsAndObstructions §5.13b). For `S = 𝕋_p` and `n` prime to `p`, the finiteness of
`A(S)/nA(S)` is also HeightsRationalPointsAndObstructions §1.6 for the generic fibre over the global
field `𝔽_p(T)`, a comparison that the route does not use. Status: T1.

*Needs:* NeronModelsAndSemistableAbelianVarieties §1.8; HeightsRationalPointsAndObstructions §5.13b;
Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme`.

**Checks.**

- For the constant abelian scheme `E₀ × 𝕋_p`, `A(𝕋_p)` is the set of morphisms `𝕋_p → E₀`, all constant
  (a morphism from `𝔾_m` to an elliptic curve extends to `ℙ¹` and is constant), so `A(𝕋_p) = E₀(𝔽_p)`,
  finite.
- `n = 1` gives the trivial quotient; `n = 0` would assert finiteness of `A(S)`, which fails for
  `S = E₀` an elliptic curve over `𝔽_q` and the constant abelian scheme `E₀ × E₀ → E₀`, whose sections
  include the diagonal, of infinite order: so `n ≥ 1` is asked.
- *The function field must be finitely generated.* `S = Spec ℤ_p` is a connected Dedekind scheme whose
  function field `ℚ_p` is not finitely generated over `ℚ`, and for an elliptic curve `E` over `ℤ_p` the
  group `E(ℤ_p) = E(ℚ_p)` is uncountable (a compact `p`-adic Lie group of dimension one), so not finitely
  generated.

### Examples

The zero abelian variety; a constant elliptic curve over `k(X)`, with its torsion constant points and
its nonconstant points of positive height; `ℙ¹` over `𝔽_4` for absolute degrees; constant abelian
schemes over the torus.

### Dependencies

§3.3 uses DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1, DivisorClassesOnSurfacesOverFiniteFieldsPartII
§1.2, Tau Ceti's line classes and degrees and Mathlib's torsion, bases and determinants. §3.4 uses §3.3,
NeronModelsAndHeights §§2.2 and 2.3, DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2,
NeronModelsAndSemistableAbelianVarieties §2.1, SchemeAndStackFoundations §§3.4 and 3.9,
HeightsRationalPointsAndObstructions §§5.13b and 1.20, DivisorClassesOnSurfacesOverFiniteFields §4.4,
and Tau Ceti's regularity of schemes smooth over a regular base, factoriality of regular local rings
and Weil divisors on factorial schemes. §3.5 uses
§§3.3 and 3.4, NeronModelsAndHeights §§2.2 and 2.3, HeightsRationalPointsAndObstructions §§0.34 and
1.20, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1, AbelianSchemesAndArithmeticModuli §A2.8,
AlgebraicModuliForArithmeticGeometry §1.4 and Mathlib's valuative criterion. §3.6 uses
NeronModelsAndSemistableAbelianVarieties §1.8, HeightsRationalPointsAndObstructions §5.13b and Tau Ceti's
abelian schemes.

## Downstream consumers

- TransferToTheTorus uses §1.1 (the Frobenius polynomial, its trace and the hypothesis), §3.3, the
  height and witness clauses of §3.4 (b) with steps (1)–(3) of its route, and
  SchemeAndStackFoundations §3.9; it constructs the model over the projective line on the library's
  route to §3.4 (b).
- FunctionFieldLeadingTerms and its Parts II and IV use §1.1, §1.6, §2.2 (b), (c) and (g), §2.7, §3.3,
  §3.4 (b) and §3.5, and Part II uses HeightsRationalPointsAndObstructions §1.20 (e); Part IV compares
  the height, the local setup and the heights on proper models with the objects of the statement of
  DivisorClassesOnSurfacesOverFiniteFields §10.8, the formal route to the theorem this part serves.
- CrystalsAndSyntomicWindowsPartV uses §1.1 (a)–(c) and AbelianVarietiesOverFiniteFields §1.9: the
  degree and the trace of the Frobenius polynomial.

## Scope and ownership

This roadmap owns §§1.1, 1.6, 2.1, 2.2, 2.7, 2.8 and 3.3–3.6 above: the Frobenius polynomial of a
commutative group over a finite field and its theorem; the residue tests in equal positive
characteristic; local polynomials at the places of a base with their existence, uniqueness, values and
comparison with the local Euler factors; absolute degrees, heights characterized by all good models,
witnesses and regulators; the Mordell–Weil package; heights on proper models; and finite generation of
the sections of abelian schemes over the torus. It states six sections in other roadmaps, each in that
roadmap's generality: AbelianVarietiesOverFiniteFields §1.9, SchemeAndStackFoundations §3.9,
NeronModelsAndSemistableAbelianVarieties §§5.8 and 5.9, AbelianSchemesAndArithmeticModuli §A4.15
and HeightsRationalPointsAndObstructions §1.20 (Exact supplier contracts below).

It leaves to named roadmaps:

- Néron models over the base curves, their class, identity models, the Lie bundle and volumes:
  NeronModelsAndHeights §§2.2, 2.3 and 3.4, with the finite index of the sections of the identity
  component, NeronModelsAndSemistableAbelianVarieties §2.10, which NeronModelsAndHeights states. The base
  tools of NeronModelsAndHeights §1.1 enter only the library's route to §3.4 (b).
- The class of the dual and the description of commutative groups by points: AbelianDualityAndLifting
  §§2.4 and 1.1.
- Bases, places and completions: DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 and
  DivisorClassesOnSurfacesOverFiniteFields §10.4; duality by a Poincaré class:
  DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2, whose predicate `Suggested.lean` restates.
- Local Euler factors over local fields: ArithmeticGaloisRepresentations §6.3, with integrality and
  independence of `ℓ` in NeronModelsAndSemistableAbelianVarieties §5.6; the inertia group of a
  henselian trait: EtaleCohomologyFoundations §F.3a. Surjectivity of `N_k(k) → Φ_A(k)` for a Néron
  model over a discrete valuation ring with finite residue field: RelativeJacobiansAndIntegralCurveModels
  §4.1; rational components as the Galois-fixed ones: NeronModelsAndSemistableAbelianVarieties §2.2.
- The objects of the statement file (`NT`, `Setup(v)`, families of local polynomials, Néron models and
  volume data): stated by DivisorClassesOnSurfacesOverFiniteFields §10.4, which also proves that every
  place satisfies `Setup(v)`; §2.2 (g) is kept beside it for the equivalence of the residue tests with
  the root-of-unity tests. The Euler-factor facts `P_v(0) = 1`, `c_v ≥ 1` and `c_v = 1` at good places:
  DivisorClassesOnSurfacesOverFiniteFields §§4.3 (a) and 4.5; §2.2 (c) is kept for the library's local
  polynomial, the volume `P(1)·c_v` and the reverse of `P_G`. Finite generation, the Néron–Tate
  pairing, its nondegeneracy and `Reg(A/K) ≠ 0` over a global function field:
  DivisorClassesOnSurfacesOverFiniteFields §4.4; §3.4 (b) is kept for the height characterized by all
  good models, the witness and the rational regulator.
- Finite generation of points over fields finitely generated over the prime field, Néron–Tate
  heights and the height kernel: HeightsRationalPointsAndObstructions §§5.13b, 0.18–0.21 and 1.11.
- The Chevalley decomposition, Lang's theorem and the structure of smooth connected unipotent groups,
  on the route of AbelianVarietiesOverFiniteFields §1.9: NeronModelsAndSemistableAbelianVarieties §2.3,
  ReductiveGroupsPartII §RG2.3.7 and AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3; Lang's
  theorem also in step (e5) of §2.2.
- Already in the library: factoriality of regular local rings (Tau Ceti
  `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`), regularity of schemes smooth over a regular
  base (Tau Ceti `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`) and the surjection from Weil divisors
  to line-bundle classes on a Noetherian integral scheme with factorial local rings (Tau Ceti
  `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.weilToLineBundleClassHom_surjective`), used in
  step (2) of §3.4 and in HeightsRationalPointsAndObstructions §1.20.

This roadmap does not treat the formal library's route to the Frobenius-polynomial hypothesis through
its own étale cohomology of groups, nor the comparison of its objects with those of the statement file
(Downstream consumers).

## Exact supplier contracts

### From Mathlib

`Polynomial.aroots`, `Polynomial.reverse`, `Polynomial.nextCoeff`, `Polynomial.coeff_zero_reverse`,
`Polynomial.Splits.nextCoeff_eq_neg_sum_roots_of_monic`, `LinearMap.charpoly`, `LinearMap.det`,
`Matrix.charpolyRev` (`det(1 − X·M)`), `Matrix.reverse_charpoly` (the reverse of the characteristic
polynomial is `charpolyRev`), `Matrix.charpoly_inv` (for invertible `A`,
`charpoly(A⁻¹) = (−1)^n·det(A)⁻¹·charpolyRev(A)`), `FiniteField.algEquivExtension`,
`FiniteField.pow_card_sub_one_eq_one`, `HenselianLocalRing`, `IsAdicComplete.henselianRing` (an
adically complete ring is henselian), `integralClosure`, `AlgebraicClosure`, `IsAlgClosed.lift`,
`IsOfFinOrder`, `CategoryTheory.Sheaf.H`, `AlgebraicGeometry.Scheme.smallEtaleTopology`,
`CategoryTheory.GrpObj`, `CategoryTheory.IsCommMonObj`, `AddCommGroup.torsion`, `Module.Basis`,
`Matrix.det`, `AlgebraicGeometry.IsProper.eq_valuativeCriterion` (properness is the valuative criterion
with quasi-compactness, quasi-separatedness and finite type); `AlgebraicGeometry.SmoothOfRelativeDimension`,
`AlgebraicGeometry.GeometricallyConnected`, `AlgebraicGeometry.Scheme.fromSpecStalk` and
`AlgebraicGeometry.Scheme.functionField` in the statements of `Suggested.lean`; on the library's route
only, `AddCommGroup.fg_of_descent` (the descent theorem, with a Northcott hypothesis on `h`); for
comparison, `WeierstrassCurve.localPolynomial`, whose four values (`1 − aT + qT²`, `1 − T`, `1 + T`,
`1`) are those of the Checks of §§2.2 and 2.7 at `T = t/q_v`.

### From Tau Ceti

`TauCeti.TateModule` (the plain `ℓ`-adic Tate module of an abelian group);
`TauCeti.AlgebraicGeometry.AbelianVariety`; `TauCeti.AlgebraicGeometry.AbelianScheme` (abelian schemes,
in §§3.4 (a) and 3.6); `TauCeti.AlgebraicGeometry.LineBundleClass` with
`TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree` (the degree `χ(L) − χ(O)` on a proper curve);
`TauCeti.AlgebraicGeometry.IsProjective`; `TauCeti.AlgebraicGeometry.IsRegular.of_smooth` (a scheme
smooth over a regular scheme is regular); `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid` (a
regular local ring is factorial); `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.weilToLineBundleClassHom_surjective`
(on a Noetherian integral scheme with factorial local rings every line-bundle class is that of a Weil
divisor). On the route of AbelianVarietiesOverFiniteFields §1.9: `TauCeti.GroupScheme.surjective_langMap`
(Lang's theorem for geometrically connected commutative group schemes locally of finite presentation
over a finite field, on `CommGrp (Over (Spec k))`). Beside SchemeAndStackFoundations §3.9:
`AlgebraicGeometry.Scheme.Hom.pullback_genericFiberι_eq_one_iff` (over a discrete valuation ring, a
class on a Noetherian locally factorial integral scheme whose generic point lies outside the special
fibre restricts to `1` on the generic fibre exactly when it is a product of powers of the classes of the
components of the special fibre). For comparison with the Checks of §§2.2 and 2.7:
`WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction` and
`WeierstrassCurve.localPolynomial_eq_of_not_hasGoodReduction` (over a discrete valuation ring with finite
residue field of `q` elements, Mathlib's `WeierstrassCurve.localPolynomial` is `1 − aT + qT²` at good and
`1 − aT` at bad reduction, `a` the Frobenius trace `q + 1 − #W(k)` of the reduction of a minimal model,
its singular point counted).

### From TauCetiRoadmap.NeronModelsAndHeights

§2.2 (a) (Néron models of a commutative group over `K` in the library's shape, and the component number
`c_v(G)`), §2.2 (b) (the class of Néron models, with clause (4): bijectivity of `N(s) → N(t)` along every
local map `O_v → R` to a discrete valuation ring with `m_v R = m_R`), §2.3 (b) and (c) (identity models:
good, H-quasi-projective, open immersions of groups into `N`, unique extension of homomorphisms from good
groups, injective evaluation with finite cokernel; the identity component of every Néron model satisfies
every clause but H-quasi-projectivity, and that one when the Néron model is H-quasi-projective, as
§2.2 (b) (2) there gives under (R₀)_k for the constant field `k`, which (R₀) gives for a base of
universe `0`), §3.4 (c) (the local volume `#G(κ(v))/#Lie_v(G)`), and the section
it states in NeronModelsAndSemistableAbelianVarieties, §2.10 there (finite index of the sections of the
identity component over a connected Dedekind scheme), behind the finite indices of §3.4. The base tools
of §1.1 (d) there enter only the library's route recorded in §3.4.

### From TauCetiRoadmap.AbelianDualityAndLifting

§1.1 (commutative groups over a base described by their points, good groups, cartesian arrows,
pairings and their comparison with group schemes); §2.4 (the class of the dual, with the clauses of
existence, of an isogeny to the dual, of injective rows, of torsion, of multiplication, of polarization
and the diagonal formula).

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFields

§10.4 (bases, completions, the statement-file notions `NT`, `Setup(v)`, families of local polynomials,
Néron models and volume data, with the proof that every place satisfies `Setup(v)`); §4.4 (b)–(d) (the
Néron–Tate pairing `A(K) × A^∨(K) → ℝ` through the Poincaré bundle, `log q` times the form of
HeightsRationalPointsAndObstructions §0.21 in the normalization of its §0.10, nondegenerate modulo
torsion with `rank A(K) = rank A^∨(K)`, and `Reg(A/K) ≠ 0`; used in step (5) of §3.4); §§4.3 (a) and
4.5 (for comparison, as stated under Scope and ownership above); §10.6 ((R₀), named in the statuses of
the library's closed terms only).

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartII

§1.1 (points, transport `a ↦ a ∘ Spec σ`, good groups, and the description of what would identify the
library's line classes and cohomology with Tau Ceti's); §1.2 (b) (`D` dual to `A` with Poincaré class
`P`: `D` represents `(A, 0)` with family `P`), restated in `Suggested.lean` with its bodies.

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartIII

The Conventions (commutative group schemes over `S`, bases); §1.1 (`Ô_v` a complete discrete valuation
ring, `loc_v`, `deg B` and `deg v`, windows and covers).

### From TauCetiRoadmap.TwistedBundlesAndHermitianPencils

Conventions (i): étale cohomology as Mathlib's `CategoryTheory.Sheaf.H` on the small étale site, with
pullback as in SchemeAndStackFoundations §2.1.

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.14 (henselian pairs: lifting along étale algebras, integral extensions of henselian rings); §2.1
(pullback on cohomology); §2.11 (the Kummer sequence); §3.4 (`classGroup_picard_locallyFactorial`:
line-bundle classes and Weil divisor classes agree on a normal integral locally Noetherian locally
factorial scheme); and §3.9 (addition (2), *Picard groups of faithfully flat families*): for `f : X → Y`
faithfully flat and quasi-compact or open, `X`, `Y` locally Noetherian, `Y` normal, and every fibre of
`f` over a point of codimension one of `Y` integral, every invertible `O_X`-module trivial on the fibres
over the generic points of `Y` is `f^*` of an invertible `O_Y`-module (EGA4-4, Corollaire 21.4.13,
p. 361, with Proposition 21.4.9, p. 358, and Corollaire 21.4.11, p. 360); in particular, for `S`
Noetherian, regular and integral and `π : X → S` smooth, separated, of finite type, with geometrically
integral fibres and generic fibre `X_η`, the kernel of `Pic X → Pic X_η` is `π^* Pic S`. Used in step (2)
of §3.4 and in HeightsRationalPointsAndObstructions §1.20.

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarieties

§1.1 (the Néron mapping property), §1.8 (abelian schemes are Néron models), §1.9 (spreading out),
§1.10 (étale and unramified base change), §2.1 (identity component; `M⁰_k` geometrically irreducible),
§2.2 (component group: the projection `G → π₀(G/k)` is faithfully flat with kernel `G⁰`, and rational
components are the Galois-fixed ones; used in §§2.2 and 2.7), §2.3 (the Chevalley
decomposition of every smooth connected commutative group over a perfect field), §5.0a (finite-étale
specialization of torsion of abelian schemes over a henselian discrete valuation ring), §§5.0b–5.0c and
5.6 (local Euler polynomials at good and at bad places), and the two sections:

- §5.8 (addition (3c), *Torsion of a smooth commutative group over a henselian local ring*): for `R` a
  henselian local ring with residue field `k`, `G` a smooth commutative group scheme over `R` and `n`
  invertible in `R`, `G(R)[n] → G(k)[n]` is bijective, hence so are the maps on `T_ℓ` and `V_ℓ` for `ℓ`
  invertible; used in step (e4) of §2.2.
- §5.9 (addition (3), *The local Euler polynomial through the identity component*): for `K` a
  nonarchimedean local field with ring `R` and residue field `k` of `q` elements, `A` over `K` with Néron
  model `N`, identity component `N⁰` and `ℓ ≠ char k`, `V_ℓ A(K^sep)^I` is identified, equivariantly for
  the decomposition group, with `V_ℓ N⁰_k(k̄)`, and `P_v(A, T) = det(1 − qT·Φ | V_ℓ N⁰_k(k̄))` with `Φ`
  geometric Frobenius, for every reduction type; used in §2.7.

### From TauCetiRoadmap.RelativeJacobiansAndIntegralCurveModels

§4.1, reduction to the full special fibre: for a Néron model `N` of `A` over a henselian discrete
valuation ring with residue field `k`, the image of `A(K) = N(R)` in `Φ_A(k)` is that of `N_k(k)`, and
when `H¹(k, N⁰_k) = 0`, in particular when `k` is finite (Lang's theorem), `N_k(k) → Φ_A(k)` is onto
and `A(K)/A₀(K) ≅ Φ_A(k)`; used in §2.7 (b), with the kernel `N⁰_k(k)` from
NeronModelsAndSemistableAbelianVarieties §2.2, for the count `#N_k(k) = #Φ_A(k)·#N⁰_k(k)` (addition (4)
of the Conventions).

### From TauCetiRoadmap.AbelianVarietiesOverFiniteFields

§1.2 (points over every finite extension, `#A(𝔽_(q^r)) = ∏(1 − α_i^r)`) and the Conventions (Frobenius
`π_A` and its characteristic polynomial `P_A`); and §1.9 (addition (1), *Frobenius polynomials of
smooth connected commutative groups*): for `G` smooth, geometrically connected, commutative, separated
and of finite type over a finite field with `q` elements, of dimension `d`, (a) exactly one monic
`P^geom_G ∈ ℚ[X]` with `P^geom_G(0) ≠ 0`, every complex root of absolute value at most `q^(−1/2)` and
`∏_α (1 − α^r) = #G(𝔽_(q^r))/q^(rd)` for every `r ≥ 1`; (b) for `ℓ ≠ p`, `G(K^sep)[ℓ]` finite and
`P^geom_G` the characteristic polynomial of geometric Frobenius on `V_ℓ G`; (c) for an abelian variety of
dimension `g`, degree `2g`, `P^geom(0) = q^(−g)` and `P^geom_A(X) = q^(−g)·X^(2g)·P_A(1/X)`; (d)
multiplicativity in short exact sequences. `P^geom_G` is the `P_G` of §1.1; used in §1.6.

### From TauCetiRoadmap.AdelicAlgebraicGroups

§2.4, the order of a connected reductive group over a finite field, with
`#T(𝔽_q) = |det(F* − 1 | X*(T) ⊗ ℚ)|` for a torus; on the route of AbelianVarietiesOverFiniteFields
§1.9.

### From TauCetiRoadmap.WeightsInEtaleCohomology

§2.1 (geometric Frobenius acts on `V_ℓ A` as `π_A⁻¹`), on the route of AbelianVarietiesOverFiniteFields
§1.9.

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

§A1.5 (the theorem of the cube, `[2]^*L = L³ ⊗ [−1]^*L`), §A2.3 (the Mumford map,
`(1 × φ_L)^*P = m^*L − p₁^*L − p₂^*L` for rigidified `L`), §A2.5 (polarizations: a relatively ample
`L` gives the polarization `φ_L`), §A2.8 (1) (an abelian scheme over a Noetherian normal base is
projective; with §A2.5, an abelian variety over a field `K` is projective and has a polarization defined
over `K`; used in §§2.8 and 3.5 and in the routes of NeronModelsAndSemistableAbelianVarieties §5.9 and
HeightsRationalPointsAndObstructions §1.20), §A3.5 (Weil pairings), §A4.1 (Tate modules,
the dual and polarized pairings), §A4.4 (2) (`H¹_ét(A, ℤ/ℓ^r) ≅ Hom(A[ℓ^r](k), ℤ/ℓ^r)` over an
algebraically closed field); and §A4.15 (addition (3b), *First étale cohomology over a separably closed
field*): for `A` an abelian variety over a separably closed field `Ω` and `ℓ` invertible,
`H¹_ét(A, ℚ_ℓ) ≅ Hom(V_ℓ A, ℚ_ℓ)` and, through a polarization and the Weil pairing, `≅ V_ℓ A(−1)`,
equivariantly for every automorphism of `Ω` over a subfield over which `A` and the polarization are
defined; used in §2.8.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

§1.4 (`amplePowersAndFixedTwists`: for `f : Y → S` proper over a Noetherian `S`, an `f`-ample `H` and a
fixed invertible `B`, the powers `H^m` and the twists `B ⊗ H^m` are relatively very ample for all large
`m`); used in the route of (model) of §3.5, over `S = Spec K`.

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions

§0.10 (polarized function fields, weights `[k_v : k]`), §§0.18–0.21 (Tate's limit, Néron–Tate heights,
the symmetric form) and §0.34 (model and local heights agree), in step (5) of §3.4, in §3.5 and on the
route of §1.20 there;
§1.6 (weak Mordell–Weil), for comparison in §3.6; §1.10 (Lang–Néron) and §1.11 (positive definiteness
modulo the trace), on the route of DivisorClassesOnSurfacesOverFiniteFields §4.4; §5.13b (finite
generation over a field finitely generated over its prime field), in §§3.4 and 3.6; and §1.20
(addition (5), *The Néron–Tate pairing over a global
function field by Néron models*): for `K` the function field of a smooth projective geometrically
connected curve `X` over a finite field `k` with `q` elements, `A` over `K` with dual `A^∨` and Poincaré
class `P`, `N⁰` and `M⁰` the identity components of the Néron models of `A` and `A^∨`, and
`λ(E) = log q·deg_k E` for a line bundle `E` on `X`: (a) `P` extends to `𝒫` on `N⁰ ×_X M⁰`, unique once
rigidified along the zero section, and `⟨x, y⟩ = λ(s^*𝒫)`, extended by finite index and biadditivity,
is well defined, biadditive and independent of the smooth models with connected fibres used; (b) it is
a sum of local orders `Σ_v log q_v·ord_v(t)`; (c) on every proper model with a class restricting to `P`
the degree differs from it by a bounded amount, so it is the limit of normalized degrees; (d) it is
`log q` times the Néron–Tate height of §0.19 for `P` (through a polarization, the form of §0.21) in the
normalization of §0.10; (e) for `x` extending to a section of `N⁰`, it is
`λ(s_x^*𝒫_y)` for the rigidified extension `𝒫_y` of the restriction of `P` to `A × {y}`. Its route cites
MilneADT (Chapter III, Proposition 9.2, p. 295, and Appendix C, Proposition C.12, p. 323) and Conrad06
(Remark 9.9 and Theorem 9.10, p. 34). Used in steps (2) and (5) of §3.4, with the kernels and the
regulator from DivisorClassesOnSurfacesOverFiniteFields §4.4 (c)–(d), and in §3.5.

### From TauCetiRoadmap.ArithmeticGaloisRepresentations

§6.3, local Euler factors: `H¹_ℓ(A) = V_ℓA^∨` and `P_v(A, T) = det(1 − TΦ_v | H¹_ℓ(A)^(I_v))` with `Φ_v`
geometric Frobenius.

### From TauCetiRoadmap.EtaleCohomologyFoundations

§F.3a, the inertia group of a henselian trait as the kernel of the specialization map.

### From TauCetiRoadmap.ReductiveGroupsPartII

§RG2.3.7, Lang's theorem for smooth connected groups over a finite field, with (b) `H¹(𝔽_q, H) = 1` and
(c) surjectivity on rational points in exact sequences with smooth terms and connected kernel; on the
route of AbelianVarietiesOverFiniteFields §1.9, and (c) in step (e5) of §2.2, for
`0 → G⁰ → G → π₀(G/k_v) → 0`.

### From TauCetiRoadmap.AdditivePolynomialsAndWoundUnipotentGroups

§§4.2–4.3: a smooth connected unipotent group over a perfect field is isomorphic to an affine space as a
scheme; on the route of AbelianVarietiesOverFiniteFields §1.9.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, github.com/openai/math,
  folder lean/OAI, 2026 (machine-written, not refereed): FunctionFieldBSD, the files FrobeniusPolynomials
  (Defs, Spec, API, Tate, Extension), NeronModels (LocalPoly, LocalFactors and LocalFactors/*),
  StatementComparison/LocalSetup, Heights (NeronTateHeight, Witness, Reg, MWSpec, Weak, ProperSpec and
  their support), and the closed terms of Assembly/BirchSwinnertonDyer.lean.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math Release
  preprint, December 19, 2026 edition (not peer reviewed): §1.2 (p. 2), Definition 13.3 (p. 63), Lemma
  13.7 and its proof (pp. 65–67), Lemma 13.12 and its proof (p. 70).
- [EGA4-4] A. Grothendieck, J. Dieudonné, *Éléments de géométrie algébrique IV, quatrième partie*,
  Publ. Math. IHÉS 32 (1967): Proposition 21.4.9 (p. 358), Corollaires 21.4.11 (p. 360) and 21.4.13
  (p. 361).
- [MilneADT] J. S. Milne, *Arithmetic Duality Theorems*, second edition, 2006: Chapter III, Proposition
  9.2 (p. 295), and Chapter III, Appendix C, Proposition C.12 (p. 323).
- [Conrad06] B. Conrad, *Chow's K/k-image and K/k-trace, and the Lang–Néron theorem*, Enseign. Math. 52
  (2006): Theorem 7.1 and Corollary 7.2 (p. 23), Remark 9.9 and Theorem 9.10 (p. 34), in the
  pagination of the author's preprint.

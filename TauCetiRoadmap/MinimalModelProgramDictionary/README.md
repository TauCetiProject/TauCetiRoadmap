# Roadmap: the minimal model program, a dictionary

**Summary.** This roadmap is a dictionary of the vocabulary in which recent work on the minimal
model program states its theorems: the relative program over excellent schemes in mixed and positive
characteristic and over excellent and formal schemes in equal characteristic zero, Mori dream spaces
and their fans, threefold flops and their contraction algebras, degenerations of Fano threefolds,
ℚ-Gorenstein smoothings, and moduli of stable pairs. It defines each notion at the generality those
papers use (pairs and their singularities, contractions, flips and flops, models and runs of the
program, Cox sheaves and Mori dream spaces, contraction algebras, Fano threefolds and Mukai bundles,
ℚ-Gorenstein families, slc pairs and stable families), with the elementary facts and Checks that
show the formal definition is the intended one. It proves none of the papers' theorems: no cone,
contraction, existence, termination, finite-generation, abundance, classification, algebraicity or
projectivity theorem is stated.

Pairs live on normal integral Noetherian excellent schemes with a dualizing complex, in every
characteristic. Threefold singularities need an algebraically closed residue field, nodes and slc
pairs need 2 to be invertible, and T-singularities and stable families over arbitrary bases need
characteristic zero; each layer states its setting.

The headline statements are these.

- *Log pullbacks.* Let X be a normal integral Noetherian excellent scheme with a dualizing complex
  ω•_X, Δ an ℝ-Weil divisor with K_X + Δ ℝ-Cartier, and f : Y → X proper birational with Y normal
  integral. Give Y the dualizing complex f^!ω•_X and take canonical divisors with f_*K_Y = K_X.
  Then f^*(K_X + Δ) − K_Y is the only ℝ-divisor Δ_Y on Y with K_Y + Δ_Y ∼_ℝ f^*(K_X + Δ) and
  f_*Δ_Y = Δ, and the discrepancy −mult_E Δ_Y of a prime divisor E of Y depends only on the
  valuation of E.
- *The Atiyah flop.* Over any field k, the blow-ups X and X⁺ of the threefold node
  Z = V(xy − zw) ⊂ 𝔸⁴_k along the planes x = z = 0 and x = w = 0 are smooth over k, and small and
  crepant over Z, each with a projective line as exceptional curve. The strict transform F of the
  plane x = z = 0 has degree −1 on the exceptional curve of X, X⁺ → Z is the F-flop of X → Z, and
  Z is not ℚ-factorial.
- *A run with scaling.* On the blow-up of ℙ²_k at a rational point, with A = 4H − E, the only run of
  the program with scaling of A that stops, up to isomorphism, has λ₀ = 1, contracts E, has
  λ₁ = 3/4 on ℙ², and stops at the Mori fibre space ℙ² → Spec k.
- *Cox sheaves.* Let X be a normal integral Noetherian scheme over an algebraically closed field k,
  with finitely generated class group and with k^× as its group of invertible functions. Any two
  choices of data give Cox sheaves that are isomorphic as class-group-graded O_X-algebras. Over ℝ
  this fails: on the quadric cone xy = z² two choices give non-isomorphic Cox sheaves.

In Tau Ceti it sits among these neighbours. AlgebraicModuliForArithmeticGeometryPartII supplies ℚ-
and ℝ-Cartier divisors, relative numerical groups and cones of curves, relative nefness and
ampleness, contractions and section rings. SchemeAndStackFoundations supplies excellent schemes,
dualizing complexes and the upper shriek functor, reflexive sheaves, formal schemes and stable
curves. LogCalabiYauPairs and MultiplierIdealsOfPairsAndPointSeparation state discrepancies over
fields and in characteristic zero; those narrower forms are compared here by Checks. The Tau Ceti
library supplies Weil and Cartier divisors and their sheaves, modifications and their iso loci,
blow-ups, relative Proj, strict normal crossings and intersection numbers.

## How to read the build

The layers below are ordered by what the later notions need.

- Layer 0: ℝ-divisors and ℚ-factoriality, the canonical sheaf and canonical divisors,
  discrepancies and the singularity classes, with Du Val points and ordinary double points.
- Layer 1: exceptional loci and small morphisms, birational contractions, relative cones, extremal
  faces and divisorial section rings.
- Layer 2: flips, divisorial contractions, flopping contractions, flops with the Atiyah flop, and
  Mori fibre spaces.
- Layer 3: log minimal models in their competing conventions, dlt modifications, terminalizations
  and canonical models.
- Layer 4: runs of the program, with and without scaling.
- Layer 5: Cox sheaves, Mori dream spaces and Mori fans.
- Layer 6: compound Du Val points, the resolved conifold, simple contractions and contraction
  algebras.
- Layer 7: Fano varieties, del Pezzo and prime Fano threefolds, slope and Gieseker stability, and
  Mukai bundles.
- Layer 8: reflexive relative powers, ℚ-Gorenstein families and T-singularities.
- Layer 9: nodes, demi-normal schemes and slc pairs, stable pairs, stable families and the moduli
  pseudo-functor.

Layers 0–4 form a chain. Layers 5–9 do not use one another, except that Layer 9 uses Layer 8:
Layer 5 rests on Layers 0–1 (its Checks also use the Atiyah flop of 2.4), Layer 6 on Layers 0–2,
Layers 7 and 8 on Layer 0 alone (a Check of 8.1 also uses a cone of 2.4), and Layer 9 on Layers 0
and 8.

## Conventions

- **Schemes.** Schemes are Noetherian unless a statement says otherwise. The *pair setting* is a
  normal integral Noetherian excellent scheme with a dualizing complex (SchemeAndStackFoundations
  §2.21). Normality is Tau Ceti's `TauCeti.AlgebraicGeometry.IsNormalScheme`, integrality Mathlib's
  `AlgebraicGeometry.IsIntegral`, and excellence that of SchemeAndStackFoundations §0.21. A
  projective morphism is one admitting a closed immersion over the base into the projective bundle
  of a finite-type quasi-coherent module, Tau Ceti's `TauCeti.AlgebraicGeometry.IsProjective`. A
  variety over a field is an integral separated scheme of finite type over it.
- **Divisors.** A prime divisor of a normal integral X is a codimension-one point (Tau Ceti
  `TauCeti.AlgebraicGeometry.CodimensionOnePoint`), and a Weil divisor is an element of Tau Ceti's
  `TauCeti.AlgebraicGeometry.SchemeWeilDivisor` (finitely supported). The coefficient of a prime
  divisor E in an ℝ-divisor B is mult_E B. The codimension of a closed subset with generic point ξ
  is dim O_(X,ξ) (BMP23, Definition 2.24). In mixed characteristic this need not equal
  dim X − dim of the subset (BMP23, Remark 2.23).
- **Contractions.** A *contraction* is a projective morphism f : X → Z with O_Z → f_*O_X an
  isomorphism: a Tau Ceti `TauCeti.AlgebraicGeometry.IsContraction` (a proper morphism whose map on
  sections over every open of Z is an isomorphism) that is also a
  `TauCeti.AlgebraicGeometry.IsProjective`. It is the projective case of
  AlgebraicModuliForArithmeticGeometryPartII §3.1's contraction, and it matches BMP23 (p. 23). A
  prime divisor E on Y is *exceptional* over X for a proper birational f : Y → X when f(E) has
  codimension at least 2.
- **Relative ampleness.** Let f : X → S be proper with S Noetherian, and X normal integral or
  demi-normal (9.1). An ℝ-Cartier divisor D on X (0.1, or 9.1 for demi-normal X) is *f-ample*, or
  *ample over S*, when D = Σ_j c_j A_j as ℝ-divisors, with finitely many reals c_j > 0 and Cartier
  divisors A_j (Mumford Cartier divisors of 9.1 for demi-normal X) whose sheaves O_X(A_j) are
  f-ample in the sense of
  AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv). Over S = Spec k with X integral this is
  the ampleness of §1.7 (v). For π projective and X normal integral, D is π-ample exactly when its
  class lies in Amp(X/S) (1.3 (iii)).
- **Discrepancy and log discrepancy.** The discrepancy is a(E, X, Δ) = −mult_E Δ_Y (KOL97,
  Definition 3.3, p. 15). The log discrepancy is 1 + a(E, X, Δ). BMP23 and HW23 write a(E, X, Δ)
  for the log discrepancy 1 − mult_E Δ_Y. Witness: for the blow-up of the origin of 𝔸²_k with
  Δ = 0, the discrepancy of the exceptional curve is 1 and its log discrepancy is 2.
- **Signs of flips.** For a D-flip the divisor −D is ample over the base on the source, and the
  strict transform D⁺ is ample over the base on the target. Witness: on the Atiyah flop (2.4),
  F·ℓ = −1 on X, and the strict transform of F has degree +1 on the exceptional curve of X⁺.
- **Scaling.** λ_i = inf{t ≥ 0 : K_(X_i) + Δ_i + tA_i is nef over S}, and the step contracts a ray
  on which K + Δ + λ_iA is zero. Because K + Δ + A is nef at the start, λ₀ ≤ 1. This matches
  BCHM's 1 ≥ λ₁ ≥ λ₂ ≥ ⋯, which indexes from 1. Witness: on Bl_p ℙ² with A = 4H − E,
  K + tA = (4t − 3)H + (1 − t)E is nef exactly for t ≥ 1.
- **Numbering.** KOL23 is cited in the numbering of its 2021 draft. Every page is the printed page
  of the version recorded in the References.
- **Lean names.** A backticked Lean name in this README is a declaration of Mathlib or Tau Ceti at
  the pins, or one of the few declarations of this roadmap's `Suggested.lean`: ℚ-factoriality
  (0.1), small morphisms (1.1) and the Atiyah flop (2.4). The other notions this roadmap introduces
  are named in words.

## Layer 0: Divisors, canonical divisors and singularities of pairs

### 0.1 ℝ-divisors, pullback, pushforward and ℚ-factoriality

Let X be a normal integral Noetherian scheme with function field K.

- **ℝ-divisors.** WDiv(X)_ℝ := WDiv(X) ⊗ ℝ is the space of finite real combinations of prime
  divisors. B is effective when every coefficient is ≥ 0. ⌊B⌋ and ⌈B⌉ are taken coefficientwise.
  A boundary is an effective B with coefficients in [0, 1].
- **Principal divisors.** The principal divisor of g ∈ K^× is div(g) = Σ_D ord_D(g)·D, with
  Mathlib's `AlgebraicGeometry.Scheme.ord`. B ∼_ℝ B′ when B − B′ lies in the real span of principal
  divisors. B ≡_S B′ over π : X → S, for ℝ-Cartier B and B′, when they have equal degree on every
  integral curve in a fibre (AlgebraicModuliForArithmeticGeometryPartII §0.7).
- **ℝ-Cartier and ℚ-factorial.** B is ℝ-Cartier when it lies in the image of Div(X)_ℝ under the
  real extension of the Cartier-to-Weil map. B is ℚ-Cartier when some positive multiple is the Weil
  divisor of a Cartier divisor (AlgebraicModuliForArithmeticGeometryPartII §0.7). X is ℚ-factorial
  when every Weil divisor is ℚ-Cartier. Define `IsQFactorial` X, for any integral Noetherian scheme
  X, to say that for every Weil divisor D there is an integer m > 0 such that mD lies in the image
  of Tau Ceti's `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom`. The roadmap
  uses it for normal X.
- **Pullback.** Let f : Y → X be a dominant morphism from a normal integral Noetherian Y, and D a
  Cartier divisor on X with local equations g_i on an open cover U_i. The pullback f^*D is the
  Cartier divisor with local equations f^*g_i on f⁻¹(U_i). Dominance gives K → K(Y), so f^*g_i is a
  nonzero rational function. Extend this ℝ-linearly. For B ℝ-Cartier, f^*B is the Weil divisor of
  the pullback of the unique ℝ-Cartier divisor with Weil divisor B.
- **Pushforward.** For f : Y → X proper birational between normal integral Noetherian schemes,
  f_* : WDiv(Y)_ℝ → WDiv(X)_ℝ sends a prime divisor E to f(E) when f(E) is a prime divisor, and to
  0 when E is exceptional. Such an f is a Tau Ceti `TauCeti.AlgebraicGeometry.IsModification`, so
  it is an isomorphism over its iso locus `AlgebraicGeometry.Scheme.Hom.isoLocus`, the largest open
  of X over which it is one, and that open contains every point of codimension ≤ 1 (Tau Ceti
  `AlgebraicGeometry.Scheme.Hom.mem_isoLocus_of_coheight_eq_one`; its complement has codimension
  ≥ 2, `AlgebraicGeometry.Scheme.Hom.two_le_coheight_of_mem_centre`). So every prime divisor of X
  is f(E) for exactly one prime divisor E of Y.

Prove:

- (i) The real extension Div(X)_ℝ → WDiv(X)_ℝ of the Cartier-to-Weil map is injective, so f^*B is
  well defined. The integral map is injective on Noetherian normal integral schemes (Tau Ceti
  `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom_injective`;
  AlgebraicModuliForArithmeticGeometryPartII §0.7), and ℝ is flat over ℤ.
- (ii) A ℚ-divisor that is ℝ-Cartier is ℚ-Cartier. If V is the ℚ-span of the Cartier divisors and
  W = WDiv(X)_ℚ, then (V ⊗ ℝ) ∩ W = V inside W ⊗ ℝ.
- (iii) f_* div_Y(g) = div_X(g) for g ∈ K^×. For B ℝ-Cartier on X, f_*f^*B = B.
- (iv) div : K^× → WDiv(X) has kernel Γ(X, O_X)^×. Tensoring with ℝ keeps the sequence exact, so
  an element β of K^× ⊗ ℝ with div_X(β) = 0 lies in Γ(X, O_X)^× ⊗ ℝ.

*Needs:* Tau Ceti `TauCeti.AlgebraicGeometry.SchemeWeilDivisor`,
`TauCeti.AlgebraicGeometry.CodimensionOnePoint`, `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor`,
`TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom`,
`TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom_injective`,
`TauCeti.AlgebraicGeometry.IsModification`, `AlgebraicGeometry.Scheme.Hom.isoLocus`,
`AlgebraicGeometry.Scheme.Hom.mem_isoLocus_of_coheight_eq_one`,
`AlgebraicGeometry.Scheme.Hom.two_le_coheight_of_mem_centre`; Mathlib
`AlgebraicGeometry.Scheme.ord`, `AlgebraicGeometry.Scheme.functionField`;
AlgebraicModuliForArithmeticGeometryPartII §0.7; SchemeAndStackFoundations §0.6 (Hartogs), §3.4,
§4.11; for the Checks only, Tau Ceti
`TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom_surjective`.

The Check on the threefold node uses its small resolution from 2.4.

**Checks.**

- On the quadric cone Q = V(xy − z²) ⊂ 𝔸³_k, over any field, let L = V(x, z). Then 2L = div(x)
  while L is not Cartier at the vertex (AlgebraicModuliForArithmeticGeometryPartII §0.7; Cl(Q) =
  ℤ/2 by SchemeAndStackFoundations §3.4). So Q is ℚ-factorial and not factorial. The ℝ-divisor
  √2·L = (√2/2)·div(x) is ℝ-Cartier and is not a ℚ-divisor.
- The threefold node Z = V(xy − zw) ⊂ 𝔸⁴_k is not ℚ-factorial (2.4 (v)). Let P = V(x, z), and let
  X → Z be the small resolution of 2.4 with exceptional curve ℓ. If mP were Cartier for some m ≥ 1,
  its pullback mF would have degree 0 on ℓ. But F·ℓ = −1 (2.4).
- **The multiple must be positive.** With m = 0 allowed, 0·D = 0 is the Weil divisor of the zero
  Cartier divisor for every D, and every scheme, the node included, would be ℚ-factorial.
- For the blow-up f of the origin of 𝔸²_k with exceptional curve E, f^*div(x) = x̃ + E, where x̃
  is the strict transform of V(x). Then f_*f^*div(x) = div(x) and f_*E = 0.
- A regular X is ℚ-factorial, with m = 1: its local rings are UFDs, and on a Noetherian integral
  scheme with factorial local rings every Weil divisor is Cartier (Tau Ceti
  `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom_surjective`).

### 0.2 Canonical sheaf and canonical divisors

Let X be a normal integral Noetherian scheme with a dualizing complex ω•_X (SchemeAndStackFoundations
§2.21) and generic point η. Its *dimension function* δ assigns to a point x the unique integer δ(x)
for which ω•_(X,x)[−δ(x)] is a normalised dualizing complex over O_(X,x) (SchemeAndStackFoundations
§2.21, the normalising shift; the dimension function of DeformationAndDerivedPatchingAlgebraPartII
§K0.7, read on affine opens; Stacks, Tag 0AWF). Localising a normalised complex of O_(X,x) at the
prime 0 shifts it by dim O_(X,x) (SchemeAndStackFoundations §2.21, localization of normalised
complexes), so δ(η) − δ(x) = dim O_(X,x) for every x. The *canonical sheaf* is
ω_X := H^(−δ(η))(ω•_X), the lowest nonzero cohomology sheaf.

Prove:

- (i) ω_X is coherent, reflexive and of rank one. At η, ω•_(X,η) ≅ K[δ(η)]. At a codimension-one
  point x, O_(X,x) is a discrete valuation ring, δ(x) = δ(η) − 1, and ω•_(X,x) ≅ O_(X,x)[δ(η)].
  So ω_X is invertible in codimension one. Its stalk at x is H^(−dim O_(X,x)) of the normalised
  complex ω•_(X,x)[−δ(x)], since δ(η) − δ(x) = dim O_(X,x). By (iv) it is (S₂). So ω_X is the
  reflexive hull of its restriction (SchemeAndStackFoundations §0.6).
- (ii) There is a Weil divisor K_X with O_X(K_X) ≅ ω_X. Here O_X(D) is Tau Ceti's
  `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sheaf`. Such divisors, the *canonical divisors*, form
  one linear equivalence class (`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.nonempty_iso_sheaf_of_linearlyEquivalent`
  and its converse for rank-one reflexive sheaves).
- (iii) Replacing ω•_X by ω•_X ⊗ L[n], for L invertible, changes the canonical class by the Weil
  divisor class of L.
- (iv) **The lowest cohomology is (S₂).** Let (A, m) be a Noetherian local ring of dimension d with
  a normalised dualizing complex ω•_A. Then H^i(ω•_A) = 0 for i < −d, and the canonical module
  K_A := H^(−d)(ω•_A) of DeformationAndDerivedPatchingAlgebra §3.9 has property (S₂): for every
  prime 𝔭 of A, depth (K_A)_𝔭 ≥ min(2, dim A_𝔭) (Stacks, Lemma 48.22.3, Tag 0AWK, for a connected
  Noetherian scheme, whose proof reduces to this local statement; BMP23, p. 20). Route:
  - By the normalised local duality of DeformationAndDerivedPatchingAlgebraPartII §K0.7, for a
    finite A-module M the module Ext^(−i)_A(M, ω•_A) is Matlis dual to H^i_m(M). Local cohomology
    vanishes below the depth (SchemeAndStackFoundations §2.7) and above the dimension (§2.7 with
    the Grothendieck vanishing of §2.5 on the punctured spectrum), so Ext^(−i)_A(M, ω•_A) ≠ 0 only
    for depth M ≤ i ≤ dim M. For M = A this gives the vanishing below −d.
  - Let C := τ_(≥ −d+1) ω•_A, so that there is a triangle K_A[d] → ω•_A → C. Each H^j(C) has
    j ≥ −d + 1, so Ext^n_A(C, ω•_A) = 0 for n ≥ d by the previous range. Applying RHom_A(−, ω•_A)
    and RHom_A(ω•_A, ω•_A) = A (SchemeAndStackFoundations §2.21) gives Ext^k_A(K_A, ω•_A) = 0 for
    k ≥ −1 when d ≥ 2, and for k ≥ 0 when d = 1. By duality H^0_m(K_A) = H^1_m(K_A) = 0 for d ≥ 2,
    and H^0_m(K_A) = 0 for d = 1, so depth K_A ≥ min(2, d).
  - At a prime 𝔭, (ω•_A)_𝔭[−dim A/𝔭] is normalised over A_𝔭 (SchemeAndStackFoundations §2.21), so
    (K_A)_𝔭 is K_(A_𝔭) when dim A/𝔭 + dim A_𝔭 = d and is 0 otherwise, by the vanishing over A_𝔭.

Fixed choices:

- For π : X → S separated of finite type over a scheme S with a fixed dualizing complex ω•_S, take
  ω•_X := π^!ω•_S (SchemeAndStackFoundations §2.19, §2.21).
- For f : Y → X proper birational with Y normal integral, take ω•_Y := f^!ω•_X. Over the iso locus
  of f (0.1), which contains every point of codimension ≤ 1, ω_Y and ω_X agree. So a single
  rational section s of ω_X, read on Y, gives canonical divisors K_Y = div_Y(s) and K_X = div_X(s)
  with f_*K_Y = K_X. This is the choice used in 0.3.

This is the general form of LogCalabiYauPairs §2.2's ω_X for normal varieties.
SchemeAndStackFoundations §2.20 covers ω for flat Cohen–Macaulay morphisms only. BMP23 (§2.1,
p. 10) works over a Noetherian local ring R with ω•_R normalised, puts ω•_X := π^!ω•_R and takes
ω_X := H^(−dim X)(ω•_X). The degree −δ(η) is the form that needs no normalisation (last Check).

*Needs:* 0.1; SchemeAndStackFoundations §0.6, §2.5, §2.7, §2.19, §2.20, §2.21;
DeformationAndDerivedPatchingAlgebra §3.9; DeformationAndDerivedPatchingAlgebraPartII §K0.7; Tau Ceti
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sheaf`,
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.nonempty_iso_sheaf_of_linearlyEquivalent`; for the
Checks only, Tau Ceti `TauCeti.AlgebraicGeometry.canonicalDivisorOfSeparating`.

**Checks.**

- For X smooth of dimension n over a field k with ω•_X = π^!k, ω•_X ≅ Ω^n_X[n]. So ω_X ≅ Ω^n_X,
  the relative dualizing module of SchemeAndStackFoundations §2.20.
- **Agreement on curves.** Let X be a smooth proper curve over k with k integrally closed in k(X).
  X satisfies the hypotheses of Tau Ceti's `TauCeti.AlgebraicGeometry.canonicalDivisorOfSeparating`
  (`TauCeti/AlgebraicGeometry/Modules/Differentials/Canonical.lean`), the divisor of dt for a
  separating t ∈ k(X), whose sheaf Tau Ceti identifies with Ω¹_X. By the previous Check, the
  canonical divisors of X for ω•_X = π^!k are exactly the divisors linearly equivalent to it.
- K_(ℙⁿ) = −(n + 1)H.
- On Q = V(xy − z²) ⊂ 𝔸³_k, ω_Q is generated by the residue of dx ∧ dy ∧ dz/(xy − z²). So K_Q = 0
  is Cartier.
- Replacing ω•_X by ω•_X[1] shifts δ by one and leaves ω_X unchanged. Taking a fixed degree such as
  H^(−dim X) instead would fail for a scheme whose dimension function is not normalised at closed
  points, for example Spec of a discrete valuation ring with ω• = R[3].

### 0.3 Pairs, log pullback and discrepancies

A *sub-pair* (X, Δ) is X in the pair setting with an ℝ-Weil divisor Δ. It is a *pair* when Δ ≥ 0
(BMP23, Definition 2.27). Fix ω•_X.

- **Divisors over X.** A divisor over X is a prime divisor E on a normal integral Y with a proper
  birational f : Y → X. Two are identified when they define the same discrete valuation ord_E of K.
  The *centre* c_X(E) is the closure of f(E). E is *exceptional* over X when c_X(E) has codimension
  ≥ 2.
- **Log pullback.** Let K_X + Δ be ℝ-Cartier, and choose ω•_Y = f^!ω•_X and K_Y, K_X with
  f_*K_Y = K_X (0.2). Define Δ_Y := f^*(K_X + Δ) − K_Y.
- **Discrepancies.** a(E, X, Δ) := −mult_E Δ_Y. Then discrep(X, Δ) := inf a(E, X, Δ) over
  exceptional E over X, and totaldiscrep(X, Δ) := inf over all E over X (KOL97, Definition 3.4).

Prove:

- (i) **Uniqueness.** Δ_Y is the only ℝ-divisor B on Y with K_Y + B ∼_ℝ f^*(K_X + Δ) and
  f_*B = Δ. Write the difference of two solutions as div_Y(β) with β ∈ K^× ⊗ ℝ. Then
  div_X(β) = f_*div_Y(β) = 0 (0.1 (iii)). So β ∈ Γ(X, O_X)^× ⊗ ℝ (0.1 (iv)), and units of X pull back
  to units of Y, so div_Y(β) = 0.
- (ii) **Choices.** Δ_Y does not depend on the rational section s of 0.2. Replacing ω•_X by
  ω•_X ⊗ L[n] replaces ω•_Y by ω•_Y ⊗ f^*L[n] and leaves Δ_Y unchanged.
- (iii) **Valuations.** a(E, X, Δ) depends only on ord_E. For g : Y′ → Y proper birational, the
  log pullback of (X, Δ) to Y′ is the log pullback of (Y, Δ_Y), and g is an isomorphism at the
  generic point of the strict transform of E. Two models carrying E are dominated by the
  normalization of the closure of the graph, which is finite because the schemes are excellent.
- (iv) For a prime divisor E of X, a(E, X, Δ) = −mult_E Δ.
- (v) For Γ ℝ-Cartier, a(E, X, Δ + Γ) = a(E, X, Δ) − mult_E f^*Γ.

These are the general forms of LogCalabiYauPairs §2.2 (fields, ℚ-coefficients) and of
MultiplierIdealsOfPairsAndPointSeparation §9.10a (characteristic zero). Both are agreement Checks
below.

*Needs:* 0.1, 0.2; SchemeAndStackFoundations §0.20, §0.21 (finite normalization, for (iii)),
§2.19, §2.21, §4.11; Tau Ceti `TauCeti.AlgebraicGeometry.IsModification`; Mathlib
`AlgebraicGeometry.Scheme.ord`; for the Checks only, LogCalabiYauPairs §2.2 and
MultiplierIdealsOfPairsAndPointSeparation §9.10a.

**Checks.**

- Blow-up of the origin of 𝔸²_k: K_Y = f^*K_X + E, so a(E, 𝔸², 0) = 1. For two lines L₁ + L₂
  through the origin, f^*(L₁ + L₂) = L̃₁ + L̃₂ + 2E, so a(E, 𝔸², L₁ + L₂) = −1.
- Blow-up of the vertex of Z = V(xy − zw) ⊂ 𝔸⁴_k. The blow-up of 𝔸⁴ at the origin has
  K = g^*K + 3E₄, and the strict transform is Z̃ = g^*Z − 2E₄. Adjunction gives K_Z̃ = f^*K_Z + E
  with E ≅ ℙ¹ × ℙ¹, so a(E, Z, 0) = 1.
- **The normalization ω•_Y = f^!ω•_X is needed.** For the blow-up of the origin of 𝔸², the twisted
  dualizing complex f^!ω•_X ⊗ O_Y(E) gives canonical divisors K_Y + E that still push forward to
  K_X. The recipe would then return a(E) = 2 instead of 1.
- **The pushforward condition is needed** (LogCalabiYauPairs §2.2). On Y = X = ℙ¹ with f = id and
  Δ = 0, both B = 0 and B = [0] − [∞] satisfy K_Y + B ∼ K_X. Only B = 0 has f_*B = Δ.
- **Agreement.** For X a normal variety over a field and Δ a ℚ-divisor, a(E, X, Δ) is the
  discrepancy of LogCalabiYauPairs §2.2. Both are −mult_E of the log pullback. LogCalabiYauPairs
  reads a local generator of (ω_X^(⊗m)(mΔ))^(∨∨) as a rational section of ω_Y^(⊗m), which is the
  identification of 0.2. In characteristic zero it is the discrepancy of
  MultiplierIdealsOfPairsAndPointSeparation §9.10a.

### 0.4 Terminal, canonical, klt, plt, dlt and lc pairs

Let (X, Δ) be a pair with K_X + Δ ℝ-Cartier and every coefficient of Δ at most 1.

- **snc locus.** It is the set of points with an open neighbourhood U such that U is regular and
  Supp Δ ∩ U is a strict normal crossings support. The support condition is Tau Ceti's
  `AlgebraicGeometry.Scheme.IsSNCSupport`, built on
  `AlgebraicGeometry.Scheme.IdealSheafData.IsStrictNormalCrossings` (SchemeAndStackFoundations
  §4.17).
- **The classes** (BMP23, Definition 2.28). Each condition runs over every divisor E over X that is
  exceptional over X:
  - terminal: a(E, X, Δ) > 0;
  - canonical: a(E, X, Δ) ≥ 0;
  - klt: a(E, X, Δ) > −1 and ⌊Δ⌋ = 0;
  - plt: a(E, X, Δ) > −1;
  - dlt: a(E, X, Δ) > −1 for every such E whose centre has generic point outside the snc locus;
  - lc: a(E, X, Δ) ≥ −1.
- **Other conventions.**
  - KOL97 (Definition 3.5) allows sub-pairs and states lc through discrep(X, Δ) ≥ −1.
  - HW23 (§2, p. 5) asks plt pairs to have ⌊Δ⌋ irreducible. This is the separately named class
    *plt with irreducible reduced boundary*.
  - HW23's dlt asks for some open U as above. It is the same class.

Prove:

- (i) klt ⇒ plt ⇒ dlt ⇒ lc, and terminal ⇒ canonical. For dlt ⇒ lc, the divisors whose centre has
  its generic point in the snc locus are covered by (iv).
- (ii) Δ ≥ 0 with coefficients ≤ 1. So (X, Δ) is klt exactly when a(E, X, Δ) > −1 for every divisor
  E over X, and lc exactly when totaldiscrep(X, Δ) ≥ −1.
- (iii) **Testing on a log resolution.** A *log resolution* of (X, Δ) is a proper birational
  f : Y → X with Y regular such that f⁻¹(Supp Δ), together with the exceptional set Y ∖ f⁻¹(V) for
  V the iso locus of f (0.1), is a strict normal crossings support
  (`AlgebraicGeometry.Scheme.IsSNCSupport`) (KOL97, 1.1.3, p. 4). Let Δ_Y be the log pullback (0.3).
  Then (X, Δ) is lc exactly when every coefficient of Δ_Y is at most 1, and klt exactly when every
  coefficient of Δ_Y is less than 1. For Δ = 0, X is canonical exactly when a(E, X, 0) ≥ 0 for every
  prime divisor E of Y exceptional over X (KOL97, Corollary 3.13, p. 19, for varieties). Route:
  - The prime divisors in Supp Δ_Y are the strict transforms of the components of Δ, with their
    coefficients in Δ, and prime divisors exceptional over X, so Supp Δ_Y is snc. A divisor E over
    X that is not a prime divisor of Y is exceptional over Y, and a(E, X, Δ) = a(E, Y, Δ_Y)
    (0.3 (iii)).
  - Removing the negative part of Δ_Y lowers a(E, Y, Δ_Y) (0.3 (v)). So (iv) for Y with the
    positive part of Δ_Y, whose snc locus is Y, gives a(E, X, Δ) ≥ −1 when the coefficients are at
    most 1, and a(E, X, Δ) > −1 when they are less than 1.
  - For Δ = 0 with a(E′, X, 0) ≥ 0 on the exceptional prime divisors E′ of Y, Δ_Y ≤ 0, so
    a(E, X, 0) ≥ a(E, Y, 0). That is an integer, since K_Y is Cartier on the regular Y, and it is
    > −1 by (iv), so it is ≥ 0.

  The klt and lc tests are the general form of MultiplierIdealsOfPairsAndPointSeparation §9.10a
  (b), stated there for varieties in characteristic zero. The test on the exceptional divisors of
  one log resolution fails for terminal, canonical, plt and dlt pairs with a nonzero boundary
  (Checks). BMP23 (p. 21) excepts only the terminal and plt conditions.
- (iv) **The local estimate on the snc locus.** Let E be a divisor over X whose centre has its
  generic point ξ in the snc locus, and c := dim O_(X,ξ). Then a(E, X, Δ) ≥ −1, with equality only
  if exactly c components of Supp Δ pass through ξ, each with coefficient 1. This is the local
  estimate of LogCalabiYauPairs §2.3, there for local rings of normal varieties, here for the
  regular excellent local ring O_(X,ξ). Route:
  - Near ξ the components of Supp Δ through ξ are V(t_1), …, V(t_r), where t_1, …, t_c is a
    regular system of parameters and r ≤ c. Raising their coefficients to 1 lowers a(E, X, Δ) by
    Σ_i (1 − mult_(V(t_i)) Δ)·ord_E(t_i) (0.3 (v)), strictly unless every coefficient is 1.
  - For Δ = V(t_1) + ⋯ + V(t_r) the computation of LogCalabiYauPairs §2.3 uses only regularity.
    Blowing up the centre gives a(E; X, Δ) = a(E; X_1, Δ̃ + E_1) + (c − r)·ord_E(E_1), with
    ord_E(E_1) ≥ 1. The centre of E on X_1 is a regular point at which Δ̃ + E_1 is again cut out
    by part of a regular system of parameters, so induction applies.
  - The sequence of blow-ups of the centres of E reaches E after finitely many steps (KM98, Lemma
    2.45, for varieties). Its proof over the excellent local scheme Spec O_(X,ξ) is part of this
    item. When the centre has codimension one, a = −1 or 0 according as it lies on the boundary.

*Needs:* 0.3; SchemeAndStackFoundations §4.17; Tau Ceti `AlgebraicGeometry.Scheme.IsSNCSupport`,
`AlgebraicGeometry.Scheme.IdealSheafData.IsStrictNormalCrossings`; LogCalabiYauPairs §2.3 for the
route of (iv) and the agreement; for the comparison in (iii) and the Checks only,
MultiplierIdealsOfPairsAndPointSeparation §9.10a.

**Checks.**

- **Agreement.** Over a perfect field with ℚ-coefficients, lc and dlt here are LogCalabiYauPairs
  §2.3's. Smooth and regular agree over a perfect field. A non-exceptional lc place is a component
  of ⌊Δ⌋, whose generic point lies in the snc locus. In characteristic zero, klt and lc agree with
  MultiplierIdealsOfPairsAndPointSeparation §9.10a.
- (𝔸², L₁ + L₂) with two lines through the origin is dlt and lc but not plt, since the blow-up of
  the origin has a = −1.
- (𝔸², L₁ + L₂) with two disjoint lines x = 0 and x = 1 is plt. At most one line passes through
  each point, while an exceptional divisor has a centre of codimension 2, so the local estimate
  (iv) gives a > −1 for every exceptional divisor. ⌊Δ⌋ = L₁ + L₂ is reducible, so the pair is not
  plt in HW23's sense.
- Three lines through the origin of 𝔸² give a = 1 − 3 = −2, so the pair is not lc.
- Let X be the cone over a smooth plane curve C of degree d. Its blow-up at the vertex is a log
  resolution with exceptional curve E ≅ C and E² = −d. Adjunction (K_Y + E)·E = d(d − 3) gives
  a(E, X, 0) = 2 − d. So X is canonical and not terminal for d = 2, lc and not klt for d = 3, and
  not lc for d ≥ 4. This uses (iii) for the positive statements.
- (𝔸¹_k, [0]) is terminal, canonical, plt, dlt and lc, since a curve has no exceptional divisors.
  It is not klt because ⌊Δ⌋ = [0]. So BMP23's remark after Definition 2.28 (p. 21), that ⌊Δ⌋ = 0
  is automatic for terminal pairs, needs dimension ≥ 2.
- **Canonical is not tested on a log resolution when Δ ≠ 0.** On 𝔸²_k with coordinate axes L₁, L₂
  and Δ = ⅔L₁ + ⅔L₂, the identity is a log resolution with no exceptional divisor, and the pair is
  klt by (iii). The blow-up of the origin has f^*Δ = ⅔L̃₁ + ⅔L̃₂ + (4/3)E and K_Y = f^*K + E, so
  a(E, 𝔸², Δ) = 1 − 4/3 = −1/3: the pair is neither canonical nor terminal. Asking instead that
  every coefficient of Δ_Y be ≤ 0 would wrongly exclude (𝔸², ½L₁), which is canonical.
- **dlt is not tested on a log resolution.** On X = 𝔸³_k let Δ = S₁ + S₂ with S₁ = V(z) and
  S₂ = V(z − xy). They are tangent at the origin and cross transversally elsewhere along V(z, xy),
  so the snc locus is X minus the origin. The blow-up f of the x-axis is a log resolution: in the
  chart z = yz′ the strict transforms are V(z′), V(z′ − x) and E = V(y), and in the chart y = zy′
  only E = V(z) and V(1 − xy′) appear, crossing transversally. Δ_Y = S₁′ + S₂′ + E, so the pair is
  lc by (iii), and the centre of E, the x-axis, has its generic point in the snc locus. But S₁′, S₂′
  and E meet at a point over the origin, whose blow-up has a = 2 − 3 = −1 with centre the origin.
  So (X, Δ) is not dlt.

### 0.5 Du Val points

Let X be a normal two-dimensional scheme in the pair setting, and p a closed point with algebraically
closed residue field. Then p is a *Du Val point* when X is singular at p and (U, 0) is canonical
(0.4) for some open neighbourhood U of p (KOL23, 2.18, p. 75). KOL23 2.18 lists their equations in
characteristic zero: A_n, D_n, E₆, E₇ and E₈. That list is a cited classification and is not
stated.

*Needs:* 0.4; for the Checks only, McKaySkewGroup §7.3 and
AlgebraicModuliForArithmeticGeometryPartII §4.5.

**Checks.**

- A₁: over an algebraically closed field k of any characteristic, the vertex of
  Q = V(xy − z²) ⊂ 𝔸³_k is Du Val. Its blow-up is a log resolution with a = 0 (0.4 (iii)).
- Let Γ be a finite subgroup of SL₂(ℂ). The exceptional curves of McKaySkewGroup §7.3's minimal
  resolution of ℂ²/Γ are (−2)-curves, so K_Y·C = 0 for each of them. The comparison is local at
  the image of the origin, so run it on a projective compactification: ℙ²/Γ, with Γ acting on the
  first two coordinates, and its singular points resolved minimally, is a regular surface proper
  over ℂ. Negative definiteness there (AlgebraicModuliForArithmeticGeometryPartII §4.5, at the
  image of the origin) forces K_Y = f^*K_X over the origin, so every exceptional curve over it
  has a = 0. For Γ = C₂ and C₃ the curves meet transversally (McKaySkewGroup §7.3, Checks), so the
  resolution is a log resolution and 0.4 (iii) shows that the quotient is Du Val.
- Over an algebraically closed field, the cone over a smooth plane cubic is not Du Val (a = −1,
  0.4).
- A smooth point is not Du Val, since a Du Val point is singular.

### 0.6 Ordinary double points

Let X be locally of finite type over a field k with char k ≠ 2, and p ∈ X. Then X has an *ordinary
double point* at p when the following hold:

- some open neighbourhood of p is a hypersurface V(g) in a smooth k-scheme Y;
- g ∈ m_(Y,p)²;
- the quadratic part of g in m_(Y,p)²/m_(Y,p)³ = Sym²(m_(Y,p)/m_(Y,p)²), a quadratic form over
  κ(p), has rank dim O_(Y,p), the dimension of m_(Y,p)/m_(Y,p)²; at a closed point this is dim_p Y.

The point is a *cA point* when that rank is at least 2 (KOL23, Definition 10.40, p. 371). The draft
prints the condition as "rank_p X = dim_p X". The curve node xy = 0 has rank 2 = dim Y and
dim X = 1, so the intended condition compares the rank with the dimension of the ambient Y at p.

*Needs:* Mathlib `QuadraticMap`, `AlgebraicGeometry.Smooth`.

**Checks.**

- xy = 0 in 𝔸²_k is an ordinary double point at the origin, with rank 2 = dim 𝔸². Under the
  printed condition it would not be one.
- xy = zw in 𝔸⁴_k is an ordinary double point, with rank 4.
- x² + y² + z² + t^m in 𝔸⁴_k, for m ≥ 3, is a cA point and not an ordinary double point (rank 3).
- y² = x³ in 𝔸²_k has rank 1. It is a double point that is neither ordinary nor cA.
- **The rank is compared with dim O_(Y,p).** On X = V(xy) ⊂ 𝔸³_k, the generic point p of the line
  x = y = 0 has O_(𝔸³,p) of dimension 2, and the quadratic part xy has rank 2, so X has an ordinary
  double point at p: the transverse section of X there is the plane node. Compared with
  dim_p 𝔸³ = 3 it would not be one. A closed point q of the line, where dim O_(𝔸³,q) = 3 > 2, is a
  cA point and not an ordinary double point.

### Examples

- The plane with two lines, crossing or disjoint, or with three concurrent lines.
- The cones over smooth plane curves of degrees 2, 3 and 4.
- The quadric cone and the threefold node.
- ℙ¹ with the divisors 0 and [0] − [∞].

### Dependencies

- 0.1 uses Tau Ceti Weil and Cartier divisors, Mathlib's order of vanishing, and
  AlgebraicModuliForArithmeticGeometryPartII §0.7.
- 0.2 uses 0.1, SchemeAndStackFoundations §§0.6, 2.5, 2.7, 2.19–2.21,
  DeformationAndDerivedPatchingAlgebra §3.9 and DeformationAndDerivedPatchingAlgebraPartII §K0.7.
- 0.3 uses 0.1–0.2, SchemeAndStackFoundations §§0.20–0.21 and Tau Ceti modifications.
- 0.4 uses 0.3, SchemeAndStackFoundations §4.17 and Tau Ceti strict normal crossings, with
  LogCalabiYauPairs §2.3 for the route of the local estimate and §§2.2–2.3 for agreement.
- 0.5 uses 0.4.
- 0.6 uses Mathlib quadratic maps and smooth morphisms.

## Layer 1: Birational maps, contractions and cones

### 1.1 Exceptional loci, small and divisorial morphisms, birational contractions

Let f : Y → X be proper birational between normal integral Noetherian schemes, a Tau Ceti
`TauCeti.AlgebraicGeometry.IsModification` (SchemeAndStackFoundations §4.11).

- **Exceptional locus.** Exc(f) := Y ∖ f⁻¹(V) for the largest open V ⊆ X over which f is an
  isomorphism, Tau Ceti's iso locus `AlgebraicGeometry.Scheme.Hom.isoLocus` (0.1).
- **Small and divisorial.** f is *small* when every point of Exc(f) has codimension ≥ 2, and
  *divisorial* when Exc(f) has a point of codimension one (BMP23, Definition 2.24). Define
  `IsSmall` f, for any morphism of schemes f : Y → X, to say that every point y of Y whose image
  lies outside the iso locus of f has coheight at least 2 for the specialization order, that is,
  dim O_(Y,y) ≥ 2.
- **Crepant.** f is *crepant* for a pair (X, Δ) with K_X + Δ ℝ-Cartier when Δ_Y = f⁻¹_*Δ, so that
  K_Y + f⁻¹_*Δ = f^*(K_X + Δ). For Δ = 0 this says K_Y = f^*K_X.

For a birational map φ : X ⇢ X′ between normal integral schemes proper over S:

- **Centres.** Each prime divisor D of X has a centre on X′, by the valuative criterion applied to
  O_(X,D).
- **Exceptional divisors.** D is φ-*exceptional* when its centre on X′ is not a prime divisor.
- **Isomorphism in codimension one.** φ is one when neither φ nor φ⁻¹ has an exceptional divisor.
- **Birational contraction.** φ is a birational contraction when φ⁻¹ has no exceptional divisor
  (BCHM, §3.1; HK00, §1). Equivalently, every prime divisor of X′ is the centre of a prime divisor
  of X.
- **Small ℚ-factorial modification.** A *small ℚ-factorial modification* (SQM) of X over S is a
  birational contraction X ⇢ X′ over S that is an isomorphism in codimension one, with X′ normal,
  ℚ-factorial and projective over S (HK00, Definition 1.8; OHT22, §3).

Prove that a small f has no exceptional divisor. So a small f is never divisorial, and pushforward
and strict transform give mutually inverse bijections between prime divisors of Y and of X.

*Needs:* 0.1, 0.3; Tau Ceti `TauCeti.AlgebraicGeometry.IsModification`,
`AlgebraicGeometry.Scheme.Hom.isoLocus`; Mathlib `Order.coheight`; SchemeAndStackFoundations §4.11;
for the Checks only, Tau Ceti `AlgebraicGeometry.Scheme.Hom.two_le_coheight_of_mem_centre`.

The Checks on the threefold node use its small resolutions and their flop from 2.4.

**Checks.**

- Each small resolution of V(xy − zw) (2.4) is small and crepant. Its exceptional locus is a curve
  of codimension 2.
- The blow-up of a point of a smooth surface is divisorial and not crepant (a = 1, 0.3).
- **Smallness is measured on the source.** For the blow-up of a point of a smooth surface, the
  points over which it is not an isomorphism form one closed point, of codimension 2 in the
  target, but its exceptional curve has codimension 1, so it is not small. Measured on the target,
  every modification of a normal locally Noetherian integral scheme would be small, since the
  complement of its iso locus has codimension ≥ 2
  (`AlgebraicGeometry.Scheme.Hom.two_le_coheight_of_mem_centre`).
- The flop X ⇢ X⁺ of 2.4 is an isomorphism in codimension one, and it is an SQM of X over Z.
- The blow-down Bl_p ℙ² → ℙ² is a birational contraction. Its inverse is not one, since E is
  exceptional for the blow-down.

### 1.2 D-negative and D-non-positive birational contractions

Let φ : X ⇢ X′ be a birational contraction over S of normal integral schemes proper over S. Let D be
an ℝ-Cartier divisor on X with D′ = φ_*D ℝ-Cartier. Take p : W → X and q : W → X′ proper birational
with q = φ ∘ p, W normal. Then φ is *D-non-positive* when p^*D = q^*D′ + E with E ≥ 0 and
q-exceptional. It is *D-negative* when, moreover, every φ-exceptional prime divisor of X has its
strict transform in Supp E (BCHM, Definition 3.6.1, p. 32). Prove that both conditions are
independent of W.

*Needs:* 0.1, 1.1.

**Checks.**

- The identity of X is D-non-positive for every D, with E = 0. It is D-negative, since it has no
  exceptional divisor.
- The blow-down f : Bl_p ℙ² → ℙ² is K-negative. With W = Bl_p ℙ², K = f^*K_(ℙ²) + E and E is the
  exceptional divisor.

### 1.3 Relative bigness, pseudo-effectivity, and the effective, movable, nef and ample cones

Let π : X → S be projective with X normal integral, and N¹(X/S) the real numerical group of
AlgebraicModuliForArithmeticGeometryPartII §1.1.

- **π-big.** An ℝ-Cartier divisor D is π-big when it is a positive combination of Cartier divisors
  D_i whose restrictions to the generic fibre X_η are big. Here η is the generic point of π(X), and
  bigness of Cartier divisors on the integral proper κ(η)-scheme X_η is
  AlgebraicModuliForArithmeticGeometryPartII §1.6 (BMP23, p. 20).
- **The cones.** Inside N¹(X/S):
  - Eff(X/S) is the convex cone spanned by classes of effective Cartier divisors;
  - the closure of Eff(X/S) is the π-pseudo-effective cone;
  - Mov(X/S) is the closure of the convex cone spanned by classes of π-movable Cartier divisors.
    D is π-movable when, for some m ≥ 1, the cokernel of π^*π_*O_X(mD) → O_X(mD) is supported in
    codimension ≥ 2 (OHT22, Definition 2.1 (7)).
  - Nef(X/S) is the cone of π-nef classes (AlgebraicModuliForArithmeticGeometryPartII §1.5).
  - Amp(X/S) is the cone of π-ample classes (AlgebraicModuliForArithmeticGeometryPartII §1.7).

  These are cones in Mathlib's sense, `PointedCone`.

Prove:

- (i) A π-semiample Cartier divisor is π-movable
  (AlgebraicModuliForArithmeticGeometryPartII §3.3). So Nef(X/S) ⊆ Mov(X/S) whenever Nef(X/S) is
  spanned by π-semiample classes.
- (ii) When S carries an ample invertible sheaf A (for instance S affine, with A = O_S, or S
  quasi-projective over a Noetherian affine scheme), Mov(X/S) lies in the closure of Eff(X/S).
  For D π-movable, π_*O_X(mD) is a nonzero coherent sheaf. Since A is ample,
  π_*O_X(mD) ⊗ A^n is generated by global sections for n large (Tau Ceti
  `TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_exists_generatingSections_tensor_tensorPow_of_isAmple`,
  for quasi-coherent sheaves of finite type on any scheme with an ample invertible sheaf). So
  mD + nπ^*A is linearly equivalent to an effective divisor, with the same class as mD in
  N¹(X/S).
- (iii) When X carries a π-ample invertible sheaf (for instance O(1) of a projective embedding over
  S), an ℝ-Cartier divisor D is π-ample (Conventions, relative ampleness) exactly when its class
  lies in Amp(X/S). One direction is the definition of Amp(X/S). For the other, write
  [D] = Σ s_j[A_j] with s_j > 0 and Cartier A_j whose sheaves are π-ample, using Tau Ceti
  `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toLineBundleClass_surjective`. Then
  N = D − Σ s_j A_j has class 0. Since ℝ is flat over ℤ, N = Σ t_k N_k with real t_k and Cartier
  N_k numerically trivial over S. By the criterion of
  AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv), A_1 + c N_k is π-ample for every integer
  c, and for real r the divisor A_1 + r N_k is a convex combination of A_1 + ⌊r⌋N_k and
  A_1 + ⌈r⌉N_k. Splitting s_1A_1 into equal parts, one for each k, shows that D is a positive
  combination of π-ample Cartier divisors.

That Amp(X/S) is the interior of Nef(X/S), for X carrying a π-ample sheaf, is the relative Kleiman
criterion of AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv).

This is the relative form of AlgebraicModuliForArithmeticGeometryPartII §1.6, which treats integral
proper schemes over a field (LM22, Definitions 4.13, 5.8 and 5.10, pp. 23 and 30).

*Needs:* AlgebraicModuliForArithmeticGeometryPartII §1.1, §1.5, §1.6, §1.7, §3.3; 0.1; Mathlib
`PointedCone`; Tau Ceti `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toLineBundleClass_surjective`,
`TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_exists_generatingSections_tensor_tensorPow_of_isAmple`;
for the Checks only, 2.4.

**Checks.**

- On X = Bl_p ℙ²_k, with H the pulled-back line and E the exceptional curve:
  - Nef = ⟨H, H − E⟩ and Eff = ⟨E, H − E⟩;
  - E is effective and not movable, since |mE| = {mE};
  - Mov = Nef, since a movable divisor on a surface has no fixed curve.
- Over S = Spec k, π-big agrees with big in the sense of
  AlgebraicModuliForArithmeticGeometryPartII §1.6.
- For the node Z = V(xy − zw) and the small resolution X → Z of 2.4, N¹(X/Z) = ℝ·[F]. Every class
  is effective, since F and its negative, the strict transform of x = w = 0, are effective. So
  Eff(X/Z) = N¹(X/Z) and Nef(X/Z) = ℝ_(≥0)·[−F]. Every divisor is movable over Z, because X → Z
  is small and reflexive sheaves on the affine Z are globally generated. So Mov(X/Z) = N¹(X/Z).

### 1.4 Extremal faces and rays and their contractions

Let π : X → S be projective with X normal integral, (X, Δ) a pair with K_X + Δ ℝ-Cartier, and NE(X/S)
the closed cone of curves of AlgebraicModuliForArithmeticGeometryPartII §1.4 (written NE‾(X/S)
there).

- **Extremal faces and rays.** A (K_X + Δ)-*negative extremal face* is a subcone
  F = H^⊥ ∩ NE(X/S) with F ≠ 0, where H is a π-nef Cartier divisor and K_X + Δ is negative on
  F ∖ {0}. It is an *extremal ray* when F spans a line (LM22, Definition 11.5, p. 52).
- **Contraction of a face.** A contraction φ : X → Y over S is a contraction of F when a
  π-contracted integral curve C is φ-contracted exactly when [C] ∈ F (LM22, Definition 11.6,
  p. 52).

Prove:

- (i) Let φ be a contraction of F, and NE(φ) ⊆ NE(X/S) the closed convex cone spanned by the
  classes of φ-contracted integral curves. Then NE(φ) ⊆ F, and NE(φ) = 0 exactly when φ is an
  isomorphism. If F is a ray and φ is not an isomorphism, then NE(φ) = F, which is spanned by the
  class of any φ-contracted curve.
- (ii) Two contractions of F are isomorphic under X, by the rigidity of
  AlgebraicModuliForArithmeticGeometryPartII §3.2.

The relative Picard number is AlgebraicModuliForArithmeticGeometryPartII §1.3's ρ(X/Y). The
existence of contractions is the contraction theorem, which is not stated.

*Needs:* AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.4, §1.5, §3.1, §3.2; 0.3.

**Checks.**

- On Bl_p ℙ²_k, NE = ⟨[E], [H − E]⟩. H^⊥ ∩ NE = ℝ_(≥0)·[E], and K·E = −1, so this is a
  K-negative extremal ray. The blow-down is its contraction, with ρ = 1.
- On ℙ¹ × ℙ¹, both rulings span K-negative extremal rays. Their contractions are the two
  projections.
- On a smooth projective curve C of genus g ≥ 1 over S = Spec k, NE = ℝ_(≥0)·[C] and
  K_C·C = 2g − 2 ≥ 0, so no face is K-negative.

### 1.5 Divisorial section rings and the log canonical ring

Let π : X → S be projective with X normal integral, and D an ℝ-Weil divisor. The *divisorial section
ring* is R(X/S, D) := ⊕_(m ≥ 0) π_*O_X(⌊mD⌋), with multiplication induced by
O_X(⌊mD⌋) ⊗ O_X(⌊nD⌋) → O_X(⌊(m + n)D⌋), the product into O_X(⌊mD⌋ + ⌊nD⌋) followed by
the inclusion for ⌊mD⌋ + ⌊nD⌋ ≤ ⌊(m + n)D⌋. These sheaves are Tau Ceti's
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sheaf`, and the products of sections are
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sectionsMul`, or
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.tensorPresheafHom` on the sectionwise tensor product.
The ring is a sheaf of ℕ-graded O_S-algebras, with Mathlib's `GradedAlgebra` on sections. For a pair
(X, Δ), the *log canonical ring* is R(X/S, K_X + Δ), and the m-th *Veronese subring* is
⊕_(j ≥ 0) π_*O_X(⌊jmD⌋) (KOL23, 1.38, p. 30; BCHM, Theorem F, p. 13).

Prove:

- (i) For D Cartier, R(X/S, D) is AlgebraicModuliForArithmeticGeometryPartII §3.3's section ring of
  O_X(D).
- (ii) For linearly equivalent ℤ-divisors, the rings are isomorphic as graded algebras.

*Needs:* 0.1, 0.2; AlgebraicModuliForArithmeticGeometryPartII §3.3; Tau Ceti
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sheaf`,
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sectionsMul`,
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.tensorPresheafHom`; Mathlib `GradedAlgebra`.

**Checks.**

- R(ℙ¹_k/k, K) is k in degree 0 and 0 in every positive degree.
- R(ℙ¹_k/k, ½[0]) has degree-m piece H⁰(O(⌊m/2⌋)). Its Veronese subring of order 2 is the section
  ring of O(1), the polynomial ring k[x₀, x₁].
- For a smooth projective curve C of genus g ≥ 2, the degree-one piece of R(C/k, K_C) has
  dimension g.

### Examples

- Bl_p ℙ² with its cones.
- ℙ¹ × ℙ¹ and its two rulings.
- The small resolutions of the node.
- Section rings on ℙ¹.

### Dependencies

- 1.1 uses 0.1 and 0.3, with Tau Ceti modifications.
- 1.2 uses 1.1.
- 1.3 and 1.4 use AlgebraicModuliForArithmeticGeometryPartII Layer 1, §3.1, §3.2 and §3.3.
- 1.5 uses 0.1–0.2, Tau Ceti Weil-divisor sheaves and AlgebraicModuliForArithmeticGeometryPartII
  §3.3.

## Layer 2: Elementary birational operations

### 2.1 Flipping contractions and D-flips

Let f : X → Z be a small projective birational morphism over S of normal integral schemes in the pair
setting, and D an ℝ-Cartier divisor on X with −D f-ample.

- **D-flip.** A *D-flip* of f is a small projective birational f⁺ : X⁺ → Z from a normal integral
  X⁺ such that the strict transform D⁺ of D is ℝ-Cartier and f⁺-ample. The strict transform goes
  through the isomorphism in codimension one X ⇢ X⁺ (1.1) (HK00, Definition 1.9; BMP23,
  Definitions 2.39–2.40, p. 23).
- **Flipping contraction.** For a pair (X, Δ), a *flipping contraction* is such an f with
  D = K_X + Δ, and its flip is the (K_X + Δ)-flip. BMP23 imposes no Picard-number condition.
- **Extremal flip.** The *extremal* flipping contraction and flip add the conditions that X is
  ℚ-factorial and ρ(X/Z) = 1 (BCHM, Definition 3.10.1, p. 46). They are a separately named
  predicate.
- **Foliated instance.** For a foliation ℱ on a normal variety X with canonical divisor K_ℱ
  (AlgebraicFoliations §7.5), the (K_ℱ + Δ)-flip is the D-flip with D = K_ℱ + Δ (CS25,
  Theorem 1.1).

Prove:

- (i) f and f⁺ are isomorphisms over Z ∖ (f(Exc f) ∪ f⁺(Exc f⁺)). The induced X ⇢ X⁺ is an
  isomorphism in codimension one.
- (ii) For c > 0, the D-flips and the cD-flips of f are the same morphisms.
- (iii) If f⁺ is a D-flip, then f is a (−D⁺)-flip of f⁺.

The uniqueness of D-flips is a cited lemma (HK00, Definition 1.9). It is not stated.

*Needs:* 0.1, 1.1; AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.7; AlgebraicFoliations §7.5
for K_ℱ.

The Checks on the Atiyah flop use 2.4.

**Checks.**

- If D·C = 0 for some f-contracted curve C, then −D is not f-ample, so f has no D-flip in this
  sense.
- The Atiyah flop (2.4) is an F-flip, with F·ℓ = −1 and F⁺·ℓ⁺ = +1.
- (ii) with c = 2 on the Atiyah flop: X⁺ is also the 2F-flip.

### 2.2 Divisorial contractions

For a pair (X, Δ) projective over S, a *divisorial contraction* is a contraction f : X → Z over S
(Conventions) satisfying the following (BCHM, Definition 3.10.4, p. 47, where the pair is log
canonical; BMP23, Definition 2.24):

- f is birational with Z normal;
- X is ℚ-factorial and ρ(X/Z) = 1;
- Exc(f) is a prime divisor;
- −(K_X + Δ) is f-ample.

AlgebraicModuliForArithmeticGeometryPartII plans no divisorial contraction, and its Scope excludes
the cone theorem.

*Needs:* 1.1, 1.4; AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.7, §3.1; for the Checks only,
2.4.

**Checks.**

- Bl_p ℙ²_k → ℙ²_k is a divisorial contraction for Δ = 0, with K·E = −1 and ρ = 1.
- The small resolution X → V(xy − zw) is not divisorial, since its exceptional locus is a curve.

### 2.3 Flopping contractions

A *flopping contraction* is a contraction f : X → Y (Conventions) satisfying the following (KM98,
Chapter 6; BW25, §1.5, p. 6):

- X and Y are in the pair setting;
- f is birational and small (1.1);
- K_X is ℚ-Cartier and K_X ≡_Y 0 (AlgebraicModuliForArithmeticGeometryPartII §§0.7, 1.5).

Y may be a variety or Spec of a complete local ring, as in BW25's crepant contractions over
complete local cDV bases.

*Needs:* 0.2, 1.1; AlgebraicModuliForArithmeticGeometryPartII §0.7, §1.5, §3.1.

The Check on the threefold node uses its small resolution from 2.4.

**Checks.**

- The small resolution X → V(xy − zw) of 2.4 is a flopping contraction: K_X = f^*K_Z = 0.
- The blow-up of a smooth surface point is not small, so it is not a flopping contraction.
- A smooth rational curve C with normal bundle O(−1) ⊕ O(−1) in a smooth threefold has K·C = 0 by
  adjunction: deg K_C = −2 = K·C + deg N.

### 2.4 Flops

Let f : X → Y be a flopping contraction and D an ℝ-Cartier divisor with −D f-ample. The *D-flop* is
the D-flip of f (2.1) (KM98, Chapter 6).

Prove that when K_Y is ℚ-Cartier (for instance when Y is Gorenstein, as Z below is), a D-flop
f⁺ : X⁺ → Y is again a flopping contraction. With ω•_X = f^!ω•_Y and ω•_(X⁺) = (f⁺)^!ω•_Y (0.2), the
Weil divisors K_X and f^*K_Y agree off Exc(f), which has codimension ≥ 2, so they are equal, and
likewise K_(X⁺) = (f⁺)^*K_Y. So K_(X⁺) is ℚ-Cartier and ≡_Y 0, and X⁺, being projective over Y, is
in the pair setting. Without the hypothesis the conclusion fails (last Check).

Prove the Atiyah flop. Let k be any field and Z = V(xy − zw) ⊂ 𝔸⁴_k, the spectrum of
`nodeRing` k = k[x, y, z, w]/(xy − zw). Let X = Bl_(x,z) Z and X⁺ = Bl_(x,w) Z (Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.blowup`), the blow-ups of the ideal sheaves
`planeIdealSheaf` k 2 and `planeIdealSheaf` k 3 of the planes V(x, z) and V(x, w), formed from the
ideals of k[x, y, z, w]/(xy − zw) by Mathlib's `AlgebraicGeometry.Scheme.IdealSheafData.ofIdealTop`.

- (i) X is covered by two charts. One is 𝔸³ with coordinates (x, u, w), where z = xu and y = uw.
  The other is 𝔸³ with coordinates (z, v, y), where x = zv and w = vy. The vertex is the k-point
  given by `nodeVertex` k, the evaluation of x, y, z and w at 0. Over it the ideal (x, y, z, w)
  becomes (x, w) in the first chart and (z, y) in the second, so the fibre is the reduced line
  ℓ ≅ ℙ¹_k glued by u = 1/v: it is isomorphic over k to Tau Ceti's
  `TauCeti.AlgebraicGeometry.projectiveLine` k (`exists_vertex_fiber_iso_projectiveLine`). X → Z is
  an isomorphism elsewhere: at a point of the plane V(x, z) other than the vertex, y or w is a unit,
  and the ideal (x, z) is generated by z or by x respectively. So X is smooth over k and small over
  Z, and likewise X⁺, with z and w exchanged (`smooth_and_isSmall_blowup_plane`). X → Z is crepant, since K_Z = 0 is Cartier.
- (ii) (x, z)·O_X = O_X(−F), where F is the strict transform of the plane P = V(x, z). This ideal
  is the relative O(1) of the blow-up, so −F is ample over Z and F·ℓ = −1: on ℓ its generators x
  and z satisfy x = v·z, so it restricts to O(1). In Tau Ceti's terms, the intersection number
  `TauCeti.AlgebraicGeometry.LineBundleClass.intersectionNumber` with ℓ of the inverse of the class
  of the exceptional ideal is −1, and likewise on X⁺ (`exists_vertex_fiber_iso_projectiveLine`).
- (iii) div(x) = P + P′ on Z, with P′ = V(x, w), each with multiplicity one. So on X⁺ the strict
  transform F⁺ of P is linearly equivalent to −F′, where F′ is the strict transform of P′. By
  (ii) for X⁺, F⁺ is ample over Z.
- (iv) Hence X⁺ → Z is the F-flop of X → Z, and X is the F′-flop of X⁺ → Z.
- (v) Z is not ℚ-factorial (`not_isQFactorial_node`): if mP were Cartier for some m ≥ 1, its
  pullback to X would be the Cartier divisor mF, of degree 0 on the contracted curve ℓ, against
  F·ℓ = −1 (0.1, Checks). The Lean statement takes as an instance argument that
  k[x, y, z, w]/(xy − zw) is a domain, which holds for every field k because xy − zw is irreducible;
  it makes Z integral, so that its Weil divisors are defined.

*Needs:* 0.1 (ℚ-factoriality), 0.2, 1.1 (small morphisms), 2.1, 2.3; Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.blowup`, `AlgebraicGeometry.Scheme.Hom.isoLocus`,
`TauCeti.AlgebraicGeometry.projectiveLine`,
`TauCeti.AlgebraicGeometry.LineBundleClass.intersectionNumber`,
`AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`; Mathlib
`AlgebraicGeometry.Scheme.IdealSheafData.ofIdealTop`, `AlgebraicGeometry.Smooth`, `MvPolynomial`;
SchemeAndStackFoundations §0.3 (relative O(1)); AlgebraicVectorBundles §4.1 for the total space in the
Checks.

**Checks.**

- Swapping z and w exchanges X and X⁺. The exceptional divisor of the blow-up of the ideal (x, z)
  is F, the strict transform of P: in the chart (x, u, w) the ideal (x, z) = (x, xu) is (x), and
  V(x) maps onto P. F is Cartier on X, while P is not ℚ-Cartier on Z (v).
- **The blow-up of the vertex is a resolution that is not small.** In the chart x ≠ 0 of the
  blow-up of 𝔸⁴ at the origin, with y = xy′, z = xz′, w = xw′, the equation becomes
  x²(y′ − z′w′), so the strict transform of Z is the smooth y′ = z′w′. Its exceptional divisor is
  the quadric xy = zw in ℙ³, isomorphic to ℙ¹ × ℙ¹ (0.3, Checks), a prime divisor of the source
  lying over the vertex, so this resolution is divisorial and fails the condition of smallness.
- Let S = Bl_p ℙ²_ℂ, and E ⊂ S the exceptional curve, inside the zero section of the total space of
  K_S. Its normal bundle in the threefold is O_E(−1) ⊕ O_E(−1), the sum of N_(E/S) = O(−1) and
  K_S|_E = O(−1).
- (iv) twice returns X: flopping X⁺ along −F⁺ ∼ F′ gives Bl_(x,z) Z.
- **The hypothesis on K_Y is needed.** Over ℂ, let C₁, C₂ be curves of genus 2, w a Weierstrass
  point of C₂ (so K_(C₂) ∼ 2w), and p ∈ C₁ a point with K_(C₁) − 2p not torsion. Put A = O(p),
  L = O(w), Y := Spec ⊕_m H⁰(C₁ × C₂, A^m ⊠ L^m), X₁ := Spec_(C₁) ⊕_m A^m ⊗ H⁰(C₂, L^m), and X₂
  likewise over C₂, with projections π_i : X_i → C_i. Each X_i → Y is projective, small and
  birational, contracting its zero section Z_i ≅ C_i to the vertex.
  - The fibres of X₁ → C₁ are cones over (C₂, L), whose canonical module is free on a generator of
    degree −2 because K_(C₂) ∼ 2L. So K_(X₁) is the pullback of K_(C₁) − 2p, Cartier of degree 0 on
    Z₁, and X₁ → Y is a flopping contraction.
  - For D = −π₁^*p, −D is ample over Y. The strict transform of π₁^*p on X₂ is the zero divisor of
    the section of A vanishing at p, read in degree one of the algebra of X₂. Its sheaf is π₂^*L⁻¹,
    of degree −1 on Z₂. So D⁺ is Cartier and ample over Y, and X₂ → Y is the D-flop.
  - The fibres of X₂ → C₂ are cones over (C₁, A), with class group Pic(C₁)/ℤ·A. Their canonical
    class is ℚ-Cartier only if n·K_(C₁) ∼ 2n·p for some n ≥ 1, which the choice of p excludes. So
    K_(X₂) is not ℚ-Cartier and X₂ → Y is not a flopping contraction. K_Y is not ℚ-Cartier either.

### 2.5 Mori fibre spaces

Let (Y, Δ_Y) be a pair projective over S, with Y ℚ-factorial and K_Y + Δ_Y ℝ-Cartier. A *Mori fibre
space structure* on it is a contraction φ : Y → V over S with the following properties (BCHM,
Definition 3.10.6, p. 47, where the pair is log canonical):

- dim V < dim Y;
- ρ(Y/V) = 1;
- −(K_Y + Δ_Y) is φ-ample.

No condition on the singularities of (Y, Δ_Y) is imposed, so that a run of the program (4.1) may end
at such a structure for any ℚ-factorial input. A *Mori fibre space for an input pair* (X, Δ), a log
birational model of (X, Δ) carrying such a structure, is defined in 3.1 beside the log minimal
models, since it compares discrepancies on both sides; there the model is also asked to be
ℚ-factorial and dlt, as BMP23 and BIR12 ask.

*Needs:* 0.1, 0.2; AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.7, §3.1; for the Checks only,
0.3 and 0.4.

**Checks.**

- ℙⁿ_k → Spec k is a Mori fibre space structure: ρ = 1 and −K = (n + 1)H is ample.
- ℙ¹ × ℙ¹ → ℙ¹ is one: ρ = 1 relative to the base, and −K has degree 2 on each fibre.
- A birational contraction is never one, because dim V = dim Y.
- **No singularity class is imposed.** On ℙ²_k let L be a line tangent to a smooth conic C, and
  Δ = L + ½C. Blowing up the point of tangency gives a(E₁) = 1 − 3/2 = −1/2, and blowing up the
  point where the strict transforms of L, C and E₁ still meet gives a(E₂) = 1 − (1 + ½ + ½) = −1;
  after that the boundary is snc with coefficients 1, ½, ½, 1. So (ℙ², Δ) is lc (0.4 (iii)) and
  not dlt, since E₂ has a = −1 and its centre, the point of tangency, lies outside the snc locus.
  −(K + Δ) = 3H − H − H = H is ample and ρ(ℙ²/Spec k) = 1, so ℙ² → Spec k is a Mori fibre space
  structure on it. A definition asking the pair to be dlt would exclude it.

### Examples

- The Atiyah flop.
- Bl_p ℙ² → ℙ².
- ℙ¹ × ℙ¹ over ℙ¹.
- ℙⁿ over a point.

### Dependencies

- 2.1 uses 0.1, 1.1, AlgebraicModuliForArithmeticGeometryPartII §§1.3, 1.7, and AlgebraicFoliations
  §7.5 for the foliated instance.
- 2.2 uses 1.4.
- 2.3 uses 0.2 and 1.1.
- 2.4 uses 0.2, 2.1, 2.3 and Tau Ceti blow-ups.
- 2.5 uses 0.1–0.2, with 0.3–0.4 for a Check.

## Layer 3: Models

### 3.1 Log birational models and log minimal models

Let (X, Δ) be a pair, projective over S, with K_X + Δ ℝ-Cartier.

- **Log birational model.** A log birational model of (X, Δ) over S is (Y, Δ_Y) with Y normal and
  projective over S, and a birational map φ : X ⇢ Y over S. Here Δ_Y = φ_*Δ + Σ_j E_j, with the
  E_j the prime divisors of Y exceptional for φ⁻¹, each with coefficient one (BMP23, Definition
  2.37, p. 23; BIR12, Definition 2.1, p. 4).
- **Semiample.** An ℝ-Cartier divisor is semiample over S when it is a positive combination of
  Cartier divisors semiample over S (AlgebraicModuliForArithmeticGeometryPartII §3.3).
- **Relative linear equivalence.** B ∼_(ℝ,S) B′ when B − B′ is a real combination of Cartier
  divisors D_i with O_X(D_i) ≅ π^*M_i for invertible M_i on S. Then
  |D/S|_ℝ := {B ≥ 0 : B ∼_(ℝ,S) D}.

The model conventions are four separately named predicates. They are never identified outside the
hypotheses of an equality proved here.

- (a) **Log minimal model (BMP23, Definition 2.37).** (Y, Δ_Y) is ℚ-factorial and dlt. K_Y + Δ_Y
  is nef over S. a(E, X, Δ) < a(E, Y, Δ_Y) for every prime divisor E of X exceptional for φ. The
  map φ⁻¹ contracts no divisor, so Δ_Y = φ_*Δ. It is *good* when K_Y + Δ_Y is semiample over S.
- (b) **Birkar's weak lc model and log minimal model (BIR12, Definition 2.1).** A *weak lc model*
  has K_Y + Δ_Y nef over S, and a(D, X, Δ) ≤ a(D, Y, Δ_Y) for every prime divisor D of X
  exceptional for φ. A *log minimal model* is a weak lc model that is ℚ-factorial and dlt, with
  the inequality strict. Extracted divisors are allowed, with coefficient one (BMP23, Remark
  2.38).
- (c) **BCHM's weak log canonical and log terminal models (BCHM, Definition 3.6.6, p. 35).** Here
  (X, Δ) is lc, φ is a birational contraction (1.1) and Γ = φ_*Δ.
  - Y is a *weak log canonical model* when φ is (K_X + Δ)-non-positive (1.2) and K_Y + Γ is nef
    over S.
  - Y is a *log terminal model* when φ is (K_X + Δ)-negative, Y is ℚ-factorial and (Y, Γ) is dlt
    with K_Y + Γ nef over S.
  - BCHM Remark 3.6.7 records that the literature has no agreed convention.
- (d) **Terminal minimal model (KM98, Chapter 3).** For Δ = 0 and X terminal, φ is a
  K_X-negative birational contraction with Y terminal and K_Y nef over S. Y need not be
  ℚ-factorial.

The other end of the program, a Mori fibre space, gives two further separately named predicates. A
log birational model (Y, Δ_Y) of (X, Δ) over S is a *Mori fibre space for (X, Δ)* in sense (e), or in
sense (f), when it carries a Mori fibre space structure Y → V over S (2.5) and satisfies the
conditions of that sense:

- (e) **BMP23 (Definition 2.37, p. 23).**
  - (Y, Δ_Y) is ℚ-factorial and dlt;
  - a(E, X, Δ) < a(E, Y, Δ_Y) for every prime divisor E of X exceptional for X ⇢ Y;
  - the map Y ⇢ X contracts no divisor.
- (f) **Birkar (BIR12, Definition 2.2, p. 4).** (Y, Δ_Y) is ℚ-factorial and dlt. Sense (f) drops
  the last condition of (e), so extracted divisors carry coefficient one in Δ_Y (BMP23, Remark
  2.38). It asks that, for every prime divisor D over X, the log discrepancy of D for (X, Δ) be at
  most its log discrepancy for (Y, Δ_Y), with strict inequality when D is a prime divisor of X
  contracted by X ⇢ Y. It also asks Y → V to be a
  (K_Y + Δ_Y)-negative extremal contraction with dim Y > dim V. BIR12 writes a(D, X, Δ) for the
  log discrepancy; the inequalities are the same for discrepancies.

Prove:

- (i) A log minimal model in sense (a) is one in sense (b). Both test the same prime divisors of
  X, those exceptional for φ, with the same strict inequality. BIR12 writes a(D, X, Δ) for the log
  discrepancy 1 + a(D, X, Δ), which gives the same inequalities.
- (ii) A log minimal model in sense (b) is one in sense (a) exactly when φ⁻¹ contracts no
  divisor, that is, when Δ_Y = φ_*Δ.
- (iii) The conditions are invariant under isomorphism of Y over S compatible with φ.

(i) and (ii) follow by unfolding the definitions, since sense (a) is sense (b) with the clause that
φ⁻¹ contracts no divisor added. They are sanity checks that the conventions are nested as intended.

That a log minimal model in sense (a) of an lc pair is a log terminal model in sense (c) follows
from BCHM Lemma 3.6.3 (pp. 32–33) applied to D = K_X + Δ, with the strict inequality of sense (a).
That lemma rests on the negativity lemma (BCHM, Lemma 3.6.2, p. 32). No roadmap supplies the
negativity lemma, so this is a cited remark.

*Needs:* 0.3, 0.4, 1.1, 1.2, 2.5; AlgebraicModuliForArithmeticGeometryPartII §1.5, §3.3.

**Checks.**

- A smooth projective curve of genus ≥ 1 over k is its own log minimal model in every convention.
  K is nef because deg K = 2g − 2 ≥ 0, and the strictness conditions are vacuous for the identity.
- ℙ¹_k has no log minimal model with Δ = 0. Its only normal projective birational model is ℙ¹,
  and deg K = −2.
- (ℙ²_k, L₁ + L₂ + L₃) with three lines in general position. K + Δ = 0. Let Y = Bl_p ℙ² at the
  point p = L₁ ∩ L₂ and Δ_Y = L̃₁ + L̃₂ + L̃₃ + E. Then K_Y + Δ_Y = f^*(K + Δ) ≡ 0, and (Y, Δ_Y) is
  ℚ-factorial and dlt.
  - It is a log minimal model in Birkar's sense (b).
  - It is not one in sense (a), since Y ⇢ ℙ² contracts E.
  - It is not one in sense (c), since ℙ² ⇢ Y is not a birational contraction.

### 3.2 Dlt modifications

Let (X, Δ) be a pair with coefficients at most 1 and K_X + Δ ℝ-Cartier. A *dlt modification* is a
projective birational f : Y → X such that, with Δ_Y := f⁻¹_*Δ + Ex(f) (reduced exceptional
divisor), (Y, Δ_Y) is dlt and K_Y + Δ_Y is nef over X (HW23, Corollary 4.7, p. 22). A flag records
whether Y is required to be ℚ-factorial, as in HW23. When (X, Δ) is lc, a *crepant* dlt modification
is a projective birational f : Y → X such that, with the same Δ_Y, (Y, Δ_Y) is dlt and
K_Y + Δ_Y = f^*(K_X + Δ); nefness over X is not asked.

Prove that a crepant dlt modification is a dlt modification: f^*(K_X + Δ) has degree 0 on every
curve contracted by f, so K_Y + Δ_Y is nef over X.

*Needs:* 0.3, 0.4, 1.1; AlgebraicModuliForArithmeticGeometryPartII §1.5.

**Checks.**

- The identity of a ℚ-factorial dlt pair is a crepant dlt modification.
- Let f be the blow-up of the crossing point of (𝔸²_k, V(xy)), with Δ_Y = x̃ + ỹ + E. Then
  K_Y + Δ_Y = f^*(K + Δ) + (1 − 2 + 1)E = f^*(K + Δ), so f is crepant.
- The blow-up of the origin of (𝔸²_k, 0), with Δ_Y = E, has (K_Y + E)·E = −1 − 1 = −2. So
  K_Y + E is not nef over 𝔸², and f is not a dlt modification.

### 3.3 Terminalizations and ℚ-factorial terminalizations

Let (X, Δ) be a pair with K_X + Δ ℝ-Cartier. A *terminalization* is a projective birational
g : Y → X such that the log pullback Δ_Y (0.3) is effective and (Y, Δ_Y) is terminal (BMP23,
Definition 2.31, p. 21, stated there for klt input). A *ℚ-factorial terminalization* moreover has Y
ℚ-factorial. The case Δ = 0 with X canonical is the classical one.

*Needs:* 0.1, 0.3, 0.4; for the Checks only, 2.4.

**Checks.**

- The identity of a ℚ-factorial terminal pair is a ℚ-factorial terminalization.
- The blow-up of the vertex of Q = V(xy − z²) is the minimal resolution, with Δ_Y = 0 and Y
  regular. It is a ℚ-factorial terminalization.
- Both small resolutions of V(xy − zw) (2.4) are ℚ-factorial terminalizations: they are crepant
  with smooth source. The blow-up of the vertex is not one: there K_Ỹ = f^*K + E, so Δ_Ỹ = −E is
  not effective (0.3).

### 3.4 Canonical and log canonical models

Let (X, Δ) be a pair projective over S with K_X + Δ ℚ-Cartier.

- **lc model.** Assume the log canonical ring R := R(X/S, K_X + Δ) (1.5) is a finitely generated
  O_S-algebra; this is a hypothesis. Put X_can := Proj_S R, the relative Proj of
  SchemeAndStackFoundations §0.3 (Tau Ceti `CategoryTheory.CommMon.relativeProj`). (X, Δ) is of
  *log general type over S* when the induced rational map φ : X ⇢ X_can is birational. Then
  (X_can, φ_*Δ) is the *log canonical model*, and for Δ = 0 the *canonical model* (KOL23,
  Definition 1.38, p. 30, stated there for projective snc pairs over a field).
- **BCHM's ample model** (BCHM, Definition 3.6.4, p. 33) is separately named. It is a rational map
  g : X ⇢ Z over S, where Z is normal, projective over S and carries a divisor H ample over S. On
  every resolution p : W → X, q : W → Z of g, some effective E on W lies below each member B of
  |p^*(K_X + Δ)/S|_ℝ and satisfies p^*(K_X + Δ) ∼_(ℝ,S) q^*H + E; moreover q is a contraction.
  BCHM's log canonical model is this ample model (BCHM, Definition 3.6.6). Its uniqueness is BCHM
  Lemma 3.6.5 (1), cited.

Prove:

- (i) X_can does not depend on the Veronese subring used: Proj_S R ≅ Proj_S R^(m) for every m ≥ 1,
  by the Veronese isomorphism of SchemeAndStackFoundations §0.3.
- (ii) If K_X + Δ is ample over S, then φ is an isomorphism X ≅ X_can. Take m with m(K_X + Δ)
  Cartier; then R^(m) is the section ring of an ample sheaf.

*Needs:* 1.5, 3.1; SchemeAndStackFoundations §0.3; Tau Ceti `CategoryTheory.CommMon.relativeProj`;
AlgebraicModuliForArithmeticGeometryPartII §1.7, §3.3; for the Checks only, CanonicalModelsAndGonality
§3.3.

**Checks.**

- If K_X + Δ is ample over S, the model is X (ii). The identity is also BCHM's ample model, with
  E = 0.
- A hyperelliptic curve of genus g ≥ 2 has K ample, so its canonical model is the curve itself.
  CanonicalModelsAndGonality §3.3's "canonical model" is the image of the canonical map, a rational
  normal curve here. It is a different object, and the two agree only for non-hyperelliptic
  curves.
- Veronese: R(X/S, K_X + Δ) and R^(2) have the same Proj (i).
- Let X be a smooth projective surface with K_X ample, and f : Y = Bl_p X → X. Then
  H⁰(Y, mK_Y) = H⁰(X, mK_X), since K_Y = f^*K_X + E and f_*O_Y(f^*D + mE) = O_X(D) for Cartier D
  (BMP23, p. 23). So Y has canonical model X.
- (ℙ¹_k, 0) is not of log general type: R is k in degree 0, and its Proj is empty.

### Examples

- (ℙ², three lines) and its blow-up at a node.
- The blow-ups of the quadric cone and of the threefold node.
- Curves of genus 0, 1 and ≥ 2.
- Blown-up surfaces of general type.

### Dependencies

- 3.1 uses Layers 0–1 and 2.5.
- 3.2 and 3.3 use 0.3–0.4 and 1.1.
- 3.4 uses 1.5, 3.1, SchemeAndStackFoundations §0.3 and Tau Ceti relative Proj.

## Layer 4: The program

### 4.1 Runs of the relative log minimal model program

Let (X, Δ) be a pair, projective over S, with X ℚ-factorial and K_X + Δ ℝ-Cartier. A *run of the
(K_X + Δ)-MMP over S* is a finite or ℕ-indexed sequence of pairs (X_i, Δ_i), projective over S, with
(X₀, Δ₀) = (X, Δ), every X_i ℚ-factorial, and birational maps φ_i : X_i ⇢ X_(i+1) over S. Each step
starts from a (K_(X_i) + Δ_i)-negative extremal ray R_i (1.4) and a contraction f_i : X_i → Z_i of
R_i over S with ρ(X_i/Z_i) = 1. Then:

- either f_i is a divisorial contraction (2.2), X_(i+1) = Z_i and φ_i = f_i;
- or f_i is small, and X_(i+1) → Z_i is its extremal (K_(X_i) + Δ_i)-flip (2.1).

Moreover Δ_(i+1) = (φ_i)_*Δ_i. A finite run with last pair (X_n, Δ_n) *terminates* in one of two
ways:

- K_(X_n) + Δ_n is nef over S;
- the contraction of some (K_(X_n) + Δ_n)-negative extremal ray is a Mori fibre space structure
  (2.5).

No existence or termination of runs is asserted (BCHM, §3.10, pp. 46–49; BMP23, §9; LM22, §11).

Prove that two finite runs, where the last pair of the first is the first pair of the second,
concatenate to a run. That each step is (K_(X_i) + Δ_i)-negative (1.2) uses the negativity lemma
(BCHM, Lemmas 3.6.2–3.6.3, pp. 32–33). It is a cited remark.

*Needs:* 1.2, 1.4, 2.1, 2.2, 2.5.

**Checks.**

- A pair with K_X + Δ nef over S has the zero-step run, which terminates.
- Bl_p ℙ²_k → ℙ²_k is a step for Δ = 0. Followed by the Mori fibre space ℙ² → Spec k, the run
  terminates.
- A step is never the contraction of a ray on which K + Δ is zero: the ray is required to be
  negative.
- **Termination needs no dlt hypothesis.** For the lc and not dlt pair (ℙ²_k, L + ½C) of 2.5,
  Checks, K + Δ has degree −1 on a line, so it is not nef. The one ray of NE(ℙ²) is
  (K + Δ)-negative and its contraction ℙ² → Spec k is a Mori fibre space structure (2.5), so the
  zero-step run terminates.

### 4.2 Runs with scaling

Let (X, Δ) be ℚ-factorial and dlt, projective over S, and let A ≥ 0 be ℝ-Cartier with K_X + Δ + A nef
over S. A *run of the (K_X + Δ)-MMP with scaling of A* is a run (4.1) together with the following
data, with A₀ = A and A_(i+1) = (φ_i)_*A_i:

- the reals λ_i := inf{t ≥ 0 : K_(X_i) + Δ_i + tA_i is nef over S};
- whenever λ_i > 0, the ray R_i of step i satisfies (K_(X_i) + Δ_i + λ_iA_i)·R_i = 0;
- K_(X_(i+1)) + Δ_(i+1) + λ_iA_(i+1) is nef over S.

A finite run with scaling, with last pair (X_n, Δ_n), *stops* when λ_n = 0, or when some
(K_(X_n) + Δ_n)-negative extremal ray R_n with (K_(X_n) + Δ_n + λ_nA_n)·R_n = 0 has a contraction
that is a Mori fibre space structure (2.5) (BCHM, Remark 3.10.9, pp. 48–49, where the last nefness
is derived for their runs; BIR12, Definition 2.4). A run that stops terminates (4.1): the set of t
in the definition of λ_n is closed, so λ_n = 0 makes K_(X_n) + Δ_n nef over S.

Prove:

- (i) λ₀ ≤ 1, and λ_(i+1) ≤ λ_i for every i. Both follow by unfolding the definitions, from the
  nefness of K_X + Δ + A and from the third datum. This is a sanity check that the data record a
  decreasing sequence.
- (ii) On X = Bl_p ℙ²_k at a rational point, with H the pulled-back line, E the exceptional curve,
  Δ = 0 and A the effective divisor L̃ + L₁ + L₂ + L₃, where L̃ is the strict transform of a line
  through p and L₁, L₂, L₃ are the pull-backs of three general lines, so that A has class 4H − E:
  - A is ample, and K + tA = (4t − 3)H + (1 − t)E is nef exactly for t ≥ 1, so λ₀ = 1.
  - The only ray with (K + A)·R = 0 is ℝ_(≥0)·[E]: H·E = 0 and H·(H − E) = 1. Its contraction is
    Bl_p ℙ² → ℙ², with A₁ = 4H.
  - On ℙ², K + tA₁ = (4t − 3)H, so λ₁ = 3/4. The one ray of NE(ℙ²) has
    (K + (3/4)A₁)·line = 0, and its contraction ℙ² → Spec k is a Mori fibre space structure.
  - Up to isomorphism of the models, this is the only run with scaling of A that stops. At X₀ the
    ray must be ℝ_(≥0)·[E], whose contraction is unique up to isomorphism under X (1.4 (ii)), and
    no step follows ℙ², whose one contraction is not birational.

*Needs:* 0.4, 1.4, 4.1; AlgebraicModuliForArithmeticGeometryPartII §1.4, §1.5.

**Checks.**

- λ₀ = 0 when K_X + Δ is nef over S.
- The computation (ii): λ₀ = 1, λ₁ = 3/4, stopping at ℙ² → Spec k.
- **Stopping is not terminating.** In (ii), the sequence with no step is also a run with scaling of
  A, with λ₀ = 1, and it terminates (4.1): the ray ℝ_(≥0)·[H − E] has K·(H − E) = −2, and its
  contraction Bl_p ℙ² → ℙ¹ is a Mori fibre space structure. It does not stop, since
  (K + A)·(H − E) = 1 and the only ray with (K + A)·R = 0 is ℝ_(≥0)·[E], whose contraction is
  birational.
- With A = 2H − E on Bl_p ℙ², K + tA = (2t − 3)H + (1 − t)E is nef exactly for t ≥ 2. Here
  K + A = −H + 0·E is not nef, so A is not an admissible scaling divisor.

### Examples

- Bl_p ℙ² with A = 4H − E.
- ℙ² over a point.

### Dependencies

- 4.1 uses Layers 1–2.
- 4.2 uses 0.4, 1.4, 4.1 and AlgebraicModuliForArithmeticGeometryPartII §§1.4–1.5.

## Layer 5: Cox rings, Mori dream spaces and Mori fans

### 5.1 Cox sheaves and Cox rings with choice data

Let X be a normal integral Noetherian scheme over a field k, whose class group Cl(X)
(SchemeAndStackFoundations §3.4) is finitely generated.

- **Choice data** (BGLM24, Construction 2.9, p. 10; ADHL, Construction 4.2.1, p. 28). A finitely
  generated subgroup K ⊆ WDiv(X) mapping onto Cl(X), with kernel K⁰, and a homomorphism
  χ : K⁰ → k(X)^× with div(χ(E)) = E for every E ∈ K⁰.
- **Divisorial algebra.** S_K := ⊕_(D ∈ K) O_X(D), with the products
  O_X(D) ⊗ O_X(D′) → O_X(D + D′) of Tau Ceti
  `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sectionsMul` and
  `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.tensorPresheafHom` (BGLM24, Definition 2.7, p. 9).
  Here χ(E) is a global section of O_X(−E), and multiplication by it is
  `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sheafMul`, from O_X(D) to O_X(D − E).
- **Cox sheaf and Cox ring.** The ideal sheaf I_χ is generated by the sections 1 − χ(E), E ∈ K⁰.
  The *Cox sheaf* is R := S_K/I_χ, graded by Cl(X) = K/K⁰. The *Cox ring* is Γ(X, R).
- **Free case.** When K → Cl(X) is an isomorphism, K⁰ = 0 and R = S_K (ADHL, Construction 4.1.1,
  p. 25).

Prove:

- (i) I_χ is homogeneous for the Cl(X)-grading.
- (ii) For every D ∈ K with class c, the composite O_X(D) → S_K → R_c is an isomorphism.
- (iii) Over an algebraically closed k with Γ(X, O_X^×) = k^×, any two choice data give Cox sheaves
  that are isomorphic as Cl(X)-graded O_X-algebras (ADHL, Proposition 4.2.2, p. 29; ADHL works in
  characteristic 0, and the argument below uses no hypothesis on the characteristic).
  - For a fixed K, two characters differ by a homomorphism K⁰ → k^×. It extends to K because k^×
    is divisible, and multiplying O_X(D) by the extension gives the isomorphism.
  - For two groups K and K′, extend χ to (K + K′)⁰ with the divisor condition. Any choice ψ on
    the finitely generated free group (K + K′)⁰ differs from χ on K⁰ by a homomorphism to
    Γ(X, O_X^×) = k^×, which extends to (K + K′)⁰ by divisibility again. The inclusion
    S_K → S_(K+K′) then induces a graded morphism of Cox sheaves, an isomorphism in each degree by
    (ii). So both choice data compare with choice data on K + K′, where the first step applies.

Without these hypotheses the isomorphism classes are governed by Ext¹(Cl(X), Γ(X, O_X^×)) (BGLM24,
Remark 2.10, cited).

*Needs:* 0.1; SchemeAndStackFoundations §3.4; Tau Ceti
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sheaf`,
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sectionsMul`,
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.tensorPresheafHom`,
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sheafMul`; Mathlib `GradedAlgebra`.

**Checks.**

- ℙ¹_k with K = ℤ·[∞] has Cox ring ⊕_n H⁰(O(n)) = k[x₀, x₁], ℤ-graded with deg x_i = 1.
- ℙ¹ × ℙ¹ with K spanned by the two rulings has Cox ring k[x₀, x₁, y₀, y₁], bigraded. In the free
  case K⁰ = 0 and there is no χ to choose.
- **Over ℝ the choice matters.** Let Q = V(xy − z²) ⊂ 𝔸³_ℝ, L = V(x, z), K = ℤ·L and
  K⁰ = ℤ·2L, with Γ(Q, O^×) = ℝ^×.
  - For χ₊(2L) = x, the section u = 1 of O(L) satisfies u² = x in the Cox ring.
  - For χ₋(2L) = −x, the Cox ring is ℝ[u′, v′] with x = −u′², y = −v′² and z = −u′v′. Here
    u′ = 1 ∈ O(L) and v′ = z/x ∈ O(L). A degree-[L] element w is an odd polynomial, and w² = x
    is impossible: evaluating at the real point (1, 0) gives w(1, 0)² = −1.
  - So the two Cox sheaves are not isomorphic as graded O_Q-algebras. This matches
    Ext¹(ℤ/2, ℝ^×) = ℝ^×/(ℝ^×)² ≅ ℤ/2 (BGLM24, Remark 2.10).

### 5.2 Mori dream spaces

Four separately named predicates. They are never identified outside the hypotheses of a stated
comparison.

- (a) **Projective (HK00, Definition 1.10, p. 5).** X is a normal ℚ-factorial projective variety
  over a field, and:
  - Pic(X)_ℚ → N¹(X)_ℚ is an isomorphism;
  - Nef(X) is spanned by finitely many semiample classes;
  - there are finitely many SQMs f_i : X ⇢ X_i (1.1), each X_i with Nef(X_i) spanned by finitely
    many semiample classes, such that Mov(X) = ∪_i f_i^*Nef(X_i).
  Here f_i^*Nef(X_i) is the convex cone of the classes in N¹(X) of the strict transforms of the nef
  ℝ-Cartier divisors of X_i. These strict transforms are ℝ-Cartier because X is ℚ-factorial, and
  the cone is formed from divisors, with no map from N¹(X_i) to N¹(X).
- (b) **Relative (OHT22, Definition 3.1, p. 9).** π : X → S is projective with X normal integral
  and ℚ-factorial, and:
  - Pic(X/S)_ℚ := (Pic(X)/π^*Pic(S)) ⊗ ℚ → N¹(X/S)_ℚ is an isomorphism;
  - Nef(X/S) is spanned by finitely many π-semiample classes;
  - there are finitely many SQMs g_i : X ⇢ X_i over S, each satisfying the previous conditions,
    with Mov(X/S) = ∪_i g_i^*Nef(X_i/S) (cones of 1.3, and g_i^* on cones as in (a)).
- (c) **Over a formal base, algebraizable case.**
  - Setting: A is a Noetherian ring complete for an ideal I (Mathlib `IsAdicComplete`). V is a
    formal scheme over Spf A isomorphic to the I-adic completion P̂ of a projective A-scheme P
    (SchemeAndStackFoundations §§4.7–4.8).
  - V is a Mori dream space over Spf A when P is one over Spec A in sense (b).
  - Prove that this does not depend on P: a projective A-scheme with completion isomorphic to V is
    unique up to unique isomorphism, by the algebraization of morphisms in SchemeAndStackFoundations
    §4.10.
  - AAB25 (Definition 3.35, p. 35) states its conditions on V directly, asking Pic(V/W) to be
    finitely generated in place of Pic_ℚ = N¹_ℚ. For a generic open Kulikov degeneration, AAB25
    Remark 3.34 algebraizes the morphism from its total space to its affinization.
- (d) **Cox-finite (BGLM24, §1.5, p. 4).** X is normal over a field k, Cl(X) is finitely generated,
  and for some choice data the Cox ring (5.1) is a finitely generated k-algebra.

HK00 Proposition 2.9 compares (a) and (d) for ℚ-factorial projective varieties with
Pic_ℚ = N¹_ℚ. It is a cited remark.

*Needs:* 1.1, 1.3, 5.1; AlgebraicModuliForArithmeticGeometryPartII §1.1, §3.3;
SchemeAndStackFoundations §4.7, §4.8, §4.10; Mathlib `IsAdicComplete`; for the Checks only, 2.4.

**Checks.**

- ℙⁿ_k satisfies (a): Pic = ℤ·H = N¹, Nef = Mov = ℝ_(≥0)·H with H globally generated, and the one
  SQM is the identity.
- ℙ¹ × ℙ¹ satisfies (d), with Cox ring k[x₀, x₁, y₀, y₁] (5.1).
- Bl_p ℙ² satisfies (a). Nef = Mov = ⟨H, H − E⟩, where H is the pullback from ℙ² and H − E the
  pullback from ℙ¹ along the ruling, so both are semiample.
- The small resolution X → V(xy − zw) satisfies (b) over Z:
  - X is smooth;
  - Pic(X) = ℤ by degree on ℓ, Pic(Z) = 0, and N¹(X/Z) = ℝ·[F];
  - Nef(X/Z) = ℝ_(≥0)·[−F] is spanned by the f-ample −F;
  - Mov(X/Z) = N¹(X/Z) is the union of Nef(X/Z) and the pullback of Nef(X⁺/Z) = ℝ_(≥0)·[F⁺]
    (1.3, 2.4).

### 5.3 Mori fans

Let X be a Mori dream space over S in sense (a) or (b). For a birational map g : X ⇢ X′ over S and
an ℝ-Cartier divisor D′ on X′, the pullback is the ℝ-divisor g^*D′ := p_*q^*D′, computed on the
normalization W of the closure of the graph, with p : W → X and q : W → X′. It is ℝ-Cartier because
X is ℚ-factorial. Let g^*Nef(X′/S) be the convex cone of the classes [g^*D′] ∈ N¹(X/S) of the
pullbacks of the nef ℝ-Cartier divisors D′ on X′ over S. For each birational contraction
g : X ⇢ X′ over S onto a normal ℚ-factorial X′, projective over S, put

C_g := g^*Nef(X′/S) + ⟨[E] : E a g-exceptional prime divisor of X⟩ ⊆ N¹(X/S).

The *Mori fan* is the collection of the C_g and their faces (AAB25, §3.6, pp. 35–36; for the
chambers over a field, HK00, Proposition 1.11 (2), p. 5). For V in sense (c), it is the Mori fan
of its algebraization P.

Prove:

- (i) g^* does not depend on W.
- (ii) C_id = Nef(X/S).
- (iii) For an SQM g, C_g = g^*Nef(X′/S) ⊆ Mov(X/S). Let A′ be a Cartier divisor on X′ whose sheaf
  is ample over S, and m ≥ 1 with O(mA′) generated over S and m·g^*A′ Cartier. X and X′ share an
  open subset U whose complements have codimension ≥ 2, so the sections of O_X(m·g^*A′) over the
  preimages of opens of S are those of O_(X′)(mA′) (SchemeAndStackFoundations §0.6), and they
  generate O_X(m·g^*A′) on U. So g^*A′ is movable. An ℝ-Cartier D′ ample over S is a positive
  combination of such A′ (Conventions), a nef D′ is the limit of D′ + εA′ as ε → 0, and Mov(X/S) is
  a closed convex cone.

The cones are formed from divisors. That g^* descends to a linear map N¹(X′/S) → N¹(X/S) rests on
the negativity lemma (BCHM, Lemma 3.6.2), which is not stated, and none of the above uses it.

That these cones form a fan with finitely many maximal cones and support the closure of Eff(X/S) is
recorded in AAB25 §3.6. Over a field, HK00 Proposition 1.11 (2) decomposes the closed effective cone
into such chambers with disjoint interiors, in bijection with the birational contractions onto
ℚ-factorial targets, and Proposition 1.11 (3) gives the fan with support Mov(X) formed by the cones
of the SQMs. These are cited theorems and are not stated.

*Needs:* 0.1, 1.1, 1.3, 5.2; SchemeAndStackFoundations §0.6; AlgebraicModuliForArithmeticGeometryPartII
§1.7; Mathlib `PointedCone`; for the Checks only, 2.4.

**Checks.**

- ℙ¹ × ℙ¹: the only birational contraction with ℚ-factorial target is the identity. So there is one
  maximal cone, Nef = Eff = ⟨F₁, F₂⟩. The projections are not birational.
- Bl_p ℙ²: the identity gives ⟨H, H − E⟩, and the blow-down gives ⟨H⟩ + ⟨E⟩ = ⟨H, E⟩. Their union
  is ⟨E, H − E⟩ = Eff. The ruling Bl_p ℙ² → ℙ¹ is not birational and gives no maximal cone.
- The node, over Z: the identity gives ℝ_(≥0)·[−F] and the flop gives ℝ_(≥0)·[F]. X → Z itself
  has non-ℚ-factorial target (0.1). The two half-lines cover N¹(X/Z) = Eff(X/Z), so the fan is
  complete, as AAB25 §3.6 records for birational X → S.

### Examples

- ℙⁿ, ℙ¹ × ℙ¹ and Bl_p ℙ².
- The small resolutions of the node over the cone.
- The quadric cone over ℝ.

### Dependencies

- 5.1 uses 0.1, Tau Ceti Weil-divisor sheaves and SchemeAndStackFoundations §3.4.
- 5.2 uses 1.1, 1.3, 5.1 and SchemeAndStackFoundations §§4.7–4.10.
- 5.3 uses 0.1, 5.2, SchemeAndStackFoundations §0.6 and AlgebraicModuliForArithmeticGeometryPartII §1.7.

## Layer 6: Threefold singularities and contractions of curves

Throughout this layer k is an algebraically closed field.

### 6.1 Compound Du Val points

Let X be a Noetherian scheme that is either of finite type over k or the spectrum of a complete local
Noetherian k-algebra with residue field k, and p a closed point with κ(p) = k and dim O_(X,p) = 3.

- **cDV.** p is a *compound Du Val* (cDV) point when some g in the maximal ideal of Ô_(X,p) gives a
  section Ô_(X,p)/(g) that is a normal two-dimensional local ring whose closed point is smooth or
  Du Val (0.5). This form, in which smooth points are cDV, is the roadmap's choice. The classical
  notion is that of KM98, Chapter 5, and REI83, §0, and BW25 uses it (§1.5, p. 6).
- **cA.** For char k ≠ 2, p is a *cA point* when Ô_(X,p) ≅ k[[x₁, x₂, x₃, x₄]]/(h) with h of order
  2, and the quadratic part of h of rank ≥ 2 (KOL23, Definition 10.40).

The ADE type of a cDV point is that of a general hyperplane section, by Reid's general elephant as
recalled in BW25 §1.5. It is a cited remark.

*Needs:* 0.5, 0.6; Mathlib `MvPowerSeries`, `IsAdicComplete`.

**Checks.**

- xy = zw in 𝔸⁴ is cDV: the section g = z − w gives k[[x, y, z]]/(xy − z²), an A₁ point (0.5).
  For char k ≠ 2 it is cA, with rank 4.
- For char k ≠ 2, x² + y² + z² + t^m with m ≥ 3 is cDV (section t, an A₁ point) and cA with rank
  3, and it is not an ordinary double point (0.6). In characteristic 2 the section is
  (x + y + z)². For odd m the threefold is singular along the surface x + y + z = t = 0; for even
  m = 2j the equation is the square (x + y + z + t^j)², and the threefold is not reduced.
- A smooth point is cDV, with g a regular parameter.
- In characteristic zero, the vertex of the cone over a smooth cubic surface in ℙ³ is not cDV. Every
  section through it has multiplicity ≥ 3, while Du Val points are double points (KOL23, 2.18).

### 6.2 The resolved conifold

- **Algebraic side.** Y := Tot(O_(ℙ¹_k)(−1)^(⊕2)) := Spec_(ℙ¹) Sym(O(1)^(⊕2)) (AlgebraicVectorBundles
  §§4.1–4.2). A point is ([s : t], a·(s, t), b·(s, t)). The map to Z = V(xy − zw) ⊂ 𝔸⁴_k is
  x = as, y = bt, z = at, w = bs.
- **Symplectic side.** Over ℂ, let the circle act on ℂ⁴ with weights (1, 1, −1, −1). Take the
  moment map of HamiltonianReduction §R1.3, a nonzero constant multiple of
  |z₁|² + |z₂|² − |z₃|² − |z₄|². For a level τ on the side where |z₁|² + |z₂|² > 0, the reduced
  space Q_τ is HamiltonianReduction §R3.0a's regular reduction.

Prove:

- (i) The map Y → Z is Bl_(x,z) Z → Z of 2.4: the ratio [x : z] = [s : t] is the ℙ¹ coordinate.
  Using the other ruling, [x : w], gives X⁺.
- (ii) K_Y = π^*(K_(ℙ¹) ⊗ det(O(−1)^(⊕2))^∨) = π^*(O(−2) ⊗ O(2)) is trivial.
- (iii) The circle acts freely on the level set of τ. There (z₁, z₂) ≠ 0, and the weights are ±1.
- (iv) The invariants x = z₁z₃, y = z₂z₄, z = z₂z₃ and w = z₁z₄ satisfy xy = zw. They descend to
  a map Q_τ → Z(ℂ) whose fibre over the vertex is {z₃ = z₄ = 0}/S¹ ≅ ℙ¹, with
  [z] ↦ [z₁ : z₂] = [x : z] well defined on Q_τ, the ruling of (i).
- (v) The opposite sign of τ uses [z₃ : z₄] = [x : w], the other ruling, and gives X⁺.

The identification of Q_τ with Y(ℂ) as complex manifolds is Kähler reduction, cited and not stated.

*Needs:* 2.4; AlgebraicVectorBundles §4.1, §4.2; HamiltonianReduction §R1.3, §R3.0a.

**Checks.**

- The fibre of Y → Z over the vertex is the zero section ℙ¹.
- Y → Z is an isomorphism off the vertex, and its exceptional curve has codimension 2.
- K_Y is trivial (ii), matching the crepancy of 2.4.

### 6.3 Simple contractions

Let f : X → Y be a birational contraction morphism (Conventions) between normal integral Noetherian
schemes, and p ∈ Y a closed point with κ(p) = k. Then f is *simple at p* when (f⁻¹(p))_red ≅ ℙ¹_k
(BW25, §1.5, p. 6). In BW25's setting, Y = Spec R with R a complete local cDV k-algebra and f
crepant; a *simple flopping contraction* is moreover small (2.3).

*Needs:* 1.1, 2.3, 6.1; for the Checks only, McKaySkewGroup §7.3.

**Checks.**

- Each small resolution of the node is simple at the vertex, and is a simple flopping contraction.
- The blow-up of a point of a smooth surface is simple and not crepant.
- The minimal resolution of an A₂ point is not simple: its exceptional set is two ℙ¹'s
  (McKaySkewGroup §7.3, Check for C₃).
- Over ℂ, the blow-up of the singular line of A₁ × 𝔸¹, completed at a point of the line, is simple,
  crepant and divisorial. The proof of BW25 Corollary 5.2 records its contraction algebra ℂ[[y]].

### 6.4 Contraction algebras of a single curve

Let R be a complete local Noetherian ring with maximal ideal m, k = R/m and k ⊂ R. Let f : U → Spec R
be projective with Rf_*O_U = O_(Spec R) and fibres of dimension ≤ 1, and let the closed fibre C
have C_red ≅ ℙ¹_k (VDB04, §3.4, p. 11). The construction:

- **The bundles.** Choose a line bundle L on U of degree one on C_red; Pic(U) ≅ ℤ by degree is
  VDB04 Lemma 3.4.3, cited. Let r − 1 be the minimal number of generators of the R-module
  H¹(U, L⁻¹), and M the extension 0 → O_U^(r−1) → M → L → 0 given by such a minimal set of
  generators (VDB04, (3.10), p. 14), a vector bundle of rank r. Put N := M^∨ (VDB04, (3.11),
  p. 15) and N_R := H⁰(U, N).
- **The ideal [R].** In the endomorphism ring E := Module.End_R(R ⊕ N_R) (Mathlib `Module.End`),
  [R] is the set of endomorphisms that factor through a finite free R-module.
- **The algebra.** A_con := E/[R] is the *contraction algebra* (DW16, Definitions 2.9 and 2.12,
  pp. 12–13).

Prove:

- (i) [R] is a two-sided ideal (Mathlib `TwoSidedIdeal`).
- (ii) The idempotent of the summand R lies in [R]. So A_con ≅ End_R(N_R)/[R]_N, where [R]_N
  consists of the endomorphisms of N_R that factor through a finite free module.

Independence of the choices up to isomorphism follows from DW16 Lemma 3.9 (p. 18), which identifies
A_con with an endomorphism ring intrinsic to the curve. It is a cited remark. Prorepresentability of
noncommutative deformations by A_con (DW16, Theorem 1.2) is a theorem. It is not stated, and no
deformation functor is needed.

*Needs:* 6.3; Mathlib `Module.End`, `TwoSidedIdeal`, `IsLocalRing`, `IsAdicComplete`; for the Checks
only, 2.4.

**Checks.**

- **The Atiyah flop.** For the completion of a small resolution of xy = zw at the vertex, N_R is
  isomorphic to the ideal I of one of the planes V(x, z), V(x, w) (DW16, Example 3.10 with n = 1).
  - End_R(I) = R, since I is reflexive of rank one over a normal domain.
  - The endomorphisms through free modules form I·I⁻¹. With I⁻¹ the ideal of the other plane
    divided by x, I·I⁻¹ = (x², xw, xz, zw)/x = m.
  - So A_con ≅ R/m = k.
- **The pagoda.** For R̂ = ℂ[[u, v, x, y]]/(uv − (x − yⁿ)(x + yⁿ)) and n ≥ 1, A_con ≅ ℂ[y]/(yⁿ)
  (DW16, Example 3.10, p. 19; BW25, proof of Corollary 5.2). n = 1 is the Atiyah flop.
- **Dividing by [R] is needed.** In the Atiyah case E = End_R(R ⊕ I) is R ⊕ I ⊕ I^∨ ⊕ R as an
  R-module, with I^∨ = Hom_R(I, R), and it has two orthogonal idempotents, so it is not local. Every
  map with source or target R factors through R, so [R] contains three of the four components. Its
  End_R(I)-component is I·I^∨ = m, so E/[R] = k.
- **Width one.** The pagoda with n = 1 is the Atiyah flop, whose exceptional curve has normal bundle
  O(−1) ⊕ O(−1) (2.3, 2.4), not O ⊕ O(−2).

### Examples

- The conifold and its two small resolutions.
- The pagodas.
- A₁ × 𝔸¹ and its resolution.
- x² + y² + z² + t^m.

### Dependencies

- 6.1 uses 0.5–0.6.
- 6.2 uses 2.4, AlgebraicVectorBundles Layer 4 and HamiltonianReduction §§R1.3, R3.0a.
- 6.3 uses 1.1, 2.3 and 6.1.
- 6.4 uses 6.3 and Mathlib module endomorphisms and two-sided ideals.

## Layer 7: Fano threefolds and Mukai bundles

Canonical divisors of projective varieties over a field k use ω•_X = p^!k for p : X → Spec k
(0.2). Top intersection numbers (L₁⋯L_d·V) are those of AlgebraicModuliForArithmeticGeometryPartII
§1.7, built on SchemeAndStackFoundations §§5.2–5.3.

### 7.1 Fano varieties and the Fano index

A *Fano variety* over a field k is a normal projective variety X over k with K_X ℚ-Cartier and −K_X
ample; this is the standard notion, and KS25 (§1.1, p. 1) uses it for threefolds of Picard number
one and index 1 or 2. Ampleness of ℚ-Cartier divisors is
AlgebraicModuliForArithmeticGeometryPartII §1.7 (v). When X is Gorenstein, so that ω_X is invertible,
and of dimension n ≥ 1, the *Fano index* r(X) is the largest integer r ≥ 1 with ω_X⁻¹ ≅ L^(⊗r) for
some invertible sheaf L.

Prove that the index exists for every Gorenstein Fano variety of dimension n ≥ 1. If
ω_X⁻¹ ≅ L^(⊗r), then L is ample, since a positive power of it is
(AlgebraicModuliForArithmeticGeometryPartII §1.7 (v)). Then (−K_X)^n = r^n·(L^n), and (L^n) is a
positive integer by the Nakai–Moishezon criterion applied to X itself, of positive dimension
(AlgebraicModuliForArithmeticGeometryPartII §1.7 (i)). So r ≤ ((−K_X)^n)^(1/n), and r = 1 is always
allowed.

*Needs:* 0.1, 0.2; AlgebraicModuliForArithmeticGeometryPartII §1.7; SchemeAndStackFoundations
§5.3; Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`.

**Checks.**

- ℙ³_k has ω⁻¹ = O(4) and (−K)³ = 64. The bound gives r ≤ 4, so the index is 4.
- A smooth quadric Q ⊂ ℙ⁴_k has ω_Q = O_Q(−3) by adjunction and (−K)³ = 27·2 = 54. The bound gives
  r ≤ 54^(1/3) < 4, so the index is 3.
- A smooth cubic threefold X₃ ⊂ ℙ⁴_k has −K = O(2) and (−K)³ = 8·3 = 24 < 27, so its index is 2.
- A smooth complete intersection X₂,₂ ⊂ ℙ⁵_k of two quadrics has −K = O(2) and (−K)³ = 32. Index 3
  would need 32 = 27·(L³) with (L³) an integer, which fails. So its index is 2.
- A smooth quartic threefold X₄ ⊂ ℙ⁴_k has −K = O(1) and (−K)³ = 4 < 8, so its index is 1.
- **The dimension must be positive.** Spec k is a Gorenstein Fano variety: K = 0 is Cartier, and
  every invertible sheaf on a scheme finite over k is ample. But ω⁻¹ ≅ O ≅ O^(⊗r) for every r ≥ 1,
  so there is no largest r, and the bound has no meaning for n = 0.

### 7.2 Del Pezzo threefolds and prime Fano threefolds

Let k be algebraically closed of characteristic ≠ 2, as 0.6 requires (KS25 works in characteristic 0,
Conventions, p. 9). A variety over k is *nodal* when its singular locus is finite and every singular
point is an ordinary double point (0.6) (KS25, Conventions, p. 9). A *nodal Fano threefold*
is a nodal Fano variety of dimension 3. Its singular points are hypersurface singularities, so it is
Gorenstein and K_X is Cartier.

- **Index-two threefolds.** A *del Pezzo threefold* is a nodal Fano threefold Y of index 2 (7.1). With
  ω_Y⁻¹ ≅ O_Y(2H), its *degree* is d(Y) := (H³).
- **KS25's class.** A *del Pezzo threefold in KS25's sense* is a nodal Fano threefold Y whose Picard
  group is generated by the class of an H with 2H ∼ −K_Y (KS25, §1.1, p. 1). This is a separately named
  predicate. KS25 records d ∈ {1, …, 5} for it, a classification that is not stated here.
- **Prime Fano threefolds.** A *prime Fano threefold* is a nodal Fano threefold X with
  Pic(X) = ℤ·[ω_X⁻¹]. Its *genus* is g(X) := ½(−K_X)³ + 1, so that (−K_X)³ = 2g − 2 (KS25, §1.1,
  p. 1). KS25 records g ∈ {2, …, 10, 12}; that list is not stated.
- **Families.** For a k-scheme S, a *family of nodal prime Fano threefolds of genus g* over S is a
  flat projective morphism f : X → S whose geometric fibres are prime Fano threefolds of genus g with
  at most ordinary double points (KS25, Definition 1.1, p. 3). Families of del Pezzo threefolds in
  KS25's sense of degree d are defined in the same way. Morphisms are fibre product squares.

Prove:

- (i) The degree d(Y) does not depend on H. Two choices differ by a 2-torsion invertible sheaf T.
  Every term of (H + T)³ − (H³) caps with c₁(T), which gives a torsion class in the Chow group
  (SchemeAndStackFoundations §5.3), and torsion classes have degree 0.
- (ii) The families of either kind, with pullback by fibre product, form a pseudo-functor from
  k-schemes to groupoids in the sense of SchemeAndStackFoundations §1.18. The geometric fibres of
  X ×_S T are geometric fibres of X, so pullbacks stay in the class.

The integrality of g, which is Riemann–Roch for Gorenstein Fano threefolds, is not needed for the
definitions and is not stated.

*Needs:* 0.6, 7.1; SchemeAndStackFoundations §1.18, §3.4; AlgebraicModuliForArithmeticGeometryPartII
§1.7.

**Checks.**

- The cubic threefold X₃ is a del Pezzo threefold with H = O(1) and d = 3. X₂,₂ ⊂ ℙ⁵ has d = 4.
- ℙ³ and the quadric threefold have index 4 and 3 (7.1), so they are not del Pezzo threefolds.
- ℙ¹ × ℙ¹ × ℙ¹ has −K = O(2, 2, 2) and (−K)³ = 48. Index 3 would need 48 = 27·(L³), so the index
  is 2, with H = O(1, 1, 1) and d = 6. It is not in KS25's class: the three classes O(1, 0, 0),
  O(0, 1, 0) and O(0, 0, 1) pair with the three coordinate lines by the identity matrix, so the
  Picard rank is at least 3.
- The quartic X₄ has index 1 and (−K)³ = 4, and the complete intersection X₂,₃ ⊂ ℙ⁵ of a quadric
  and a cubic has −K = O(1) and (−K)³ = 6. Once their Picard groups are known to be ℤ·O(1) (the
  Grothendieck–Lefschetz theorem, not stated here), they are prime of genus 3 and 4.

### 7.3 Slope stability and Gieseker stability

Let X be a normal projective variety of dimension n ≥ 1 over a field k, H an ample Cartier divisor,
and F a torsion-free coherent sheaf of rank r > 0.

- **First Chern class.** c₁(F) is the class of a Weil divisor D with (∧^r F)^(∨∨) ≅ O_X(D), unique
  up to linear equivalence as in 0.2 (ii).
- **Degree and slope.** deg_H(F) := deg(c₁(O_X(H))^(n−1) ∩ [D]) (SchemeAndStackFoundations
  §§5.1–5.3), and μ_H(F) := deg_H(F)/r.
- **Slope stability.** F is *μ_H-stable* (resp. *μ_H-semistable*) when μ_H(G) < μ_H(F) (resp. ≤) for
  every subsheaf 0 ≠ G ⊂ F with rk G < r.
- **Gieseker stability.** The reduced Hilbert function is p_H(F, m) := χ(X, F ⊗ O_X(mH))/r. Its
  cohomology is finite-dimensional (SchemeAndStackFoundations §2.6). F is *Gieseker H-stable* (resp.
  *semistable*) when p_H(G, m) < p_H(F, m) (resp. ≤) for every subsheaf 0 ≠ G ⊊ F and every m ≫ 0
  (HL10, §1.2).

Prove:

- (i) deg_H and μ_H are well defined. Linearly equivalent Weil divisors are rationally equivalent
  (SchemeAndStackFoundations §5.1), and c₁ ∩ descends to Chow groups (SchemeAndStackFoundations §5.3).
- (ii) deg_H is additive on short exact sequences of torsion-free sheaves. Off a closed subset of
  codimension ≥ 2 the three sheaves are locally free and the determinants multiply. Rank-one reflexive
  sheaves are determined there (SchemeAndStackFoundations §0.6).
- (iii) Invertible sheaves are μ_H-stable: a nonzero subsheaf of a rank-one sheaf has rank one, so
  the condition is vacuous.

On a smooth projective X, μ_H-stable ⇒ Gieseker-stable ⇒ μ_H-semistable, through the Riemann–Roch
expansion of p_H (HL10, §1.2). This is a cited remark. KS25's (−K_X)-stability is Gieseker stability.
The proof of KS25 Lemma 2.12 (p. 15) bounds slopes strictly and then compares reduced Hilbert
polynomials.

*Needs:* 0.1, 0.2; SchemeAndStackFoundations §0.6, §2.6, §§5.1–5.3; Tau Ceti
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sheaf`.

**Checks.**

- On ℙ¹_k with H a rational point, μ_H(O(a)) = a and p_H(O(a), m) = a + m + 1.
- O(1) ⊕ O(−1) on ℙ¹_k is not μ_H-semistable: the summand O(1) has slope 1 > 0.
- O_X ⊕ O_X is μ_H-semistable and Gieseker-semistable, and stable in neither sense. A rank-one
  subsheaf maps injectively to O_X under one of the projections, so its c₁ is minus an effective
  class and its slope is ≤ 0. The summand O_X ⊕ 0 has equal slope and equal reduced Hilbert
  function.
- An invertible sheaf L is Gieseker-stable. For 0 ≠ G ⊊ L, the quotient L/G is a nonzero torsion
  sheaf. By Serre's theorem, (L/G)(mH) has no higher cohomology and nonzero sections for m ≫ 0, so
  χ(G(mH)) < χ(L(mH)).

### 7.4 Mukai bundles

Let X be a prime Fano threefold of even genus g over an algebraically closed field k (7.2). A *Mukai
bundle* on X is a locally free sheaf U of rank 2 with the following properties (KS25, Definition 1.2,
p. 3):

- U is Gieseker (−K_X)-stable (7.3);
- det U ≅ ω_X, that is, c₁(U) = K_X;
- H^i(X, U) = 0 for every i;
- H⁰(X, End U) = k·id and H^i(X, End U) = 0 for i > 0.

The last condition is KS25's Ext•(U, U) = k, since Ext^i(U, U) = H^i(X, U^∨ ⊗ U) for locally free U.
Cohomology is that of SchemeAndStackFoundations §2.6.

Prove:

- (i) U^∨ ≅ U ⊗ ω_X⁻¹, because a rank-two locally free U has U^∨ ≅ U ⊗ (det U)⁻¹.
- (ii) Ext^i(U^∨, O_X) = H^i(X, U) = 0 for every i. This is the half of KS25's remark that (O_X, U^∨)
  is an exceptional pair that needs no vanishing of H^i(X, O_X).

*Needs:* 7.2, 7.3; SchemeAndStackFoundations §2.6; for the Checks only,
AlgebraicModuliForArithmeticGeometry §1.3 and Tau Ceti `Module.Grassmannian.pluckerHom`.

**Checks.**

- **Genus 4.** Let X = Q ∩ C ⊂ ℙ⁵_k be a smooth complete intersection of a smooth quadric Q and a
  cubic C. Plücker identifies Q with Gr(2, 4) (Tau Ceti `Module.Grassmannian.pluckerHom`;
  AlgebraicModuliForArithmeticGeometry §1.3). Let U be the restriction of the tautological rank-two
  subbundle. Then det U = O_X(−1) = ω_X, by adjunction ω_X = O_X(2 + 3 − 6). U^∨ is a quotient of
  O_X^(⊕4), so it is globally generated. The stability and vanishing conditions are not checked here.
- **A non-example.** O_X ⊕ ω_X has rank 2 and determinant ω_X, but it is not stable. Its summand O_X
  has slope 0, while μ(O_X ⊕ ω_X) = −(2g − 2)/2 < 0. For Gieseker stability, ω_X = O_X(−H) with
  H = −K_X, and χ(O_X(m)) − χ(O_X(m − 1)) has positive leading coefficient (H³)/2, so
  p(O_X, m) > p(O_X ⊕ ω_X, m) for m ≫ 0. Also H⁰(End) has dimension at least 2.

### Examples

- ℙ³, the quadric, cubic and quartic threefolds, X₂,₂, X₂,₃ and ℙ¹ × ℙ¹ × ℙ¹.
- O(a), O(1) ⊕ O(−1) and O ⊕ O on ℙ¹.
- The tautological bundle on the genus-4 threefold.

### Dependencies

- 7.1 uses 0.2 and AlgebraicModuliForArithmeticGeometryPartII §1.7.
- 7.2 uses 0.6, 7.1 and SchemeAndStackFoundations §1.18.
- 7.3 uses 0.1–0.2 and SchemeAndStackFoundations §§0.6, 2.6, 5.1–5.3.
- 7.4 uses 7.2–7.3, with Tau Ceti Grassmannians for the Check.

## Layer 8: ℚ-Gorenstein families and T-singularities

### 8.1 Reflexive relative powers, Kollár's condition and ℚ-Gorenstein families

Let S be a locally Noetherian scheme and f : X → S a flat morphism of finite type whose fibres are
(S₂) (SchemeAndStackFoundations §0.17) and of pure dimension n. Fix an open U ⊂ X such that X ∖ U
meets every fibre in codimension ≥ 2 and f|_U has Gorenstein fibres. Let j : U → X be the inclusion,
and ω_(U/S) the relative dualizing module of the flat Cohen–Macaulay morphism f|_U, which is
invertible (SchemeAndStackFoundations §2.20).

- **Reflexive powers.** ω^([m])_(X/S) := j_*(ω_(U/S)^(⊗m)) for m ∈ ℤ (HP10, Remark 2.2, p. 3).
- **Kollár's condition.** f satisfies *Kollár's condition* when, for every m ∈ ℤ and every morphism
  g : T → S from a locally Noetherian scheme, the natural map g_X^*ω^([m])_(X/S) → ω^([m])_(X_T/T)
  is an isomorphism (HP10, Remark 2.2). Here X_T has the open U_T := g_X⁻¹(U), whose fibres are
  field extensions of fibres of U.
- **ℚ-Gorenstein families.** f is *ℚ-Gorenstein* when it satisfies Kollár's condition and every
  point of X has an open neighbourhood on which ω^([N])_(X/S) is invertible for some integer N ≥ 1
  (HP10, Remarks 2.2 and 2.3, pp. 3–4).
- **Smoothings.** Let X₀ be a scheme of finite type over a field k and P ∈ X₀ a closed point. A
  *ℚ-Gorenstein smoothing* of P ∈ X₀ is a ℚ-Gorenstein family 𝒳 → T, where T is the spectrum of the
  local ring of a smooth k-curve at a k-point, with an isomorphism from the closed fibre to an open
  neighbourhood of P and with smooth generic fibre (HP10, Definition 2.6, p. 4).

Prove:

- (i) ω^([m])_(X/S) does not depend on U. For U′ ⊂ U of the same kind, an invertible sheaf on U is
  the pushforward of its restriction to U′. U ∖ U′ meets every fibre in codimension ≥ 2, the fibres
  are (S₂), and f is flat, so the sheaf has depth ≥ 2 along U ∖ U′ (SchemeAndStackFoundations §0.6,
  §0.17).
- (ii) A base change of a ℚ-Gorenstein family is ℚ-Gorenstein. Kollár's condition is kept by
  composing the natural maps, and under it ω^([N])_(X_T/T) is the pullback of ω^([N])_(X/S), so it
  is invertible wherever that is.
- (iii) If every fibre is Gorenstein, then U = X, ω^([m])_(X/S) = ω_(X/S)^(⊗m), and f is ℚ-Gorenstein
  with N = 1, by base change for relative dualizing modules (SchemeAndStackFoundations §2.20).

The following are cited remarks.

- For normal surfaces whose canonical class is ℚ-Cartier, HP10 (Definition 2.1, p. 3) defines
  ℚ-Gorenstein deformations by equivariant deformations of canonical covers. HP10 Remark 2.2 states
  that this is Kollár's condition, and that then every ω^([m])_(X/S) is flat over S. By Remark 2.3
  some ω^([N])_(X/S) is then invertible, so in HP10's setting the definition above is HP10's.
- Over a smooth curve with fibres that have only quotient singularities, invertibility of one
  ω^([N])_(X/S) suffices (HP10, Remark 2.3, pp. 3–4). In general, invertibility of one reflexive
  power is weaker than Kollár's condition.
- For each m, Kollár's condition says that ω^([m])_(X/S) is a flat family of divisorial sheaves in
  the sense of KOL23 3.26 (pp. 132–133), which is KOL23's condition (3.40.2). Flatness comes from
  KOL23's equivalence (3.26.4) ⇔ (3.26.5).

*Needs:* 0.2; SchemeAndStackFoundations §0.6, §0.17, §2.6, §2.19, §2.20; for the Checks only,
2.4.

**Checks.**

- The family V(xy − z² − t) ⊂ 𝔸³ × 𝔸¹_t → 𝔸¹_t has hypersurface, hence Gorenstein, fibres. By (iii)
  it is ℚ-Gorenstein with ω^([1]) invertible. For char k ≠ 2 it is a ℚ-Gorenstein smoothing of the
  A₁ point at t = 0. In characteristic 2 the partial derivatives are (y, x, 0), so the fibre over
  t = c is singular where x = y = 0 and z² = c, and the generic fibre is not smooth.
- For X₀ normal over k and S a k-scheme, the product X₀ × S → S satisfies Kollár's condition. Its
  reflexive powers are pullbacks of those of X₀, and j_* commutes with flat base change
  (SchemeAndStackFoundations §2.6). When K_(X₀) is ℚ-Cartier it is ℚ-Gorenstein, since ω^([N]) of
  X₀ is the sheaf of N·K_(X₀), invertible once N·K_(X₀) is Cartier.
- **Kollár's condition alone is not enough.** The cone X₀ over (C₁, A) of the last Check of 2.4 is
  a normal surface over ℂ whose canonical class is not ℚ-Cartier. By the previous Check X₀ → Spec ℂ
  satisfies Kollár's condition, but no ω^([N])_(X₀), N ≥ 1, is invertible at the vertex. So it is
  not ℚ-Gorenstein; a definition by Kollár's condition alone would call it ℚ-Gorenstein, although
  no reflexive power of its canonical sheaf is invertible.

### 8.2 Cyclic quotient singularities and T-singularities

Let k be algebraically closed of characteristic 0, and μ_n the n-th roots of unity in k (Mathlib
`rootsOfUnity`).

- **Cyclic quotients.** For n ≥ 1 and gcd(a, n) = 1, 1/n(1, a) is the germ at the origin of
  𝔸²_k/μ_n = Spec k[u, v]^(μ_n), where ζ ∈ μ_n acts by (u, v) ↦ (ζu, ζ^a v) (HP10, p. 4).
- **Quotient surface singularities.** A closed point P of a normal surface X over k is a *quotient
  singularity* when Ô_(X,P) ≅ k[[u, v]]^G for a finite subgroup G ⊂ GL₂(k) acting linearly (Mathlib
  `MvPowerSeries`).
- **Class T.** For d, n, a ≥ 1 with gcd(a, n) = 1, the *T_d-singularity* is
  1/(dn²)(1, dna − 1) (HP10, p. 5).
- **T-singularities.** A quotient surface singularity is a *T-singularity* when it has a ℚ-Gorenstein
  smoothing (8.1) (HP10, Definition 2.6, p. 4).

That a T-singularity is Du Val or of class T is HP10 Proposition 2.7 (Wahl; Kollár–Shepherd-Barron).
It is a cited remark.

Prove:

- (i) gcd(dna − 1, dn²) = 1, so 1/(dn²)(1, dna − 1) is a cyclic quotient. A prime dividing dn²
  divides dna, so it does not divide dna − 1.
- (ii) For n = 1, 1/d(1, −1) is the A_(d−1) point. The invariants x = u^d, y = v^d and z = uv
  generate k[u, v]^(μ_d) and satisfy xy = z^d (HP10, p. 5).

*Needs:* 0.5, 8.1; Mathlib `rootsOfUnity`, `MvPowerSeries`.

**Checks.**

- **1/4(1, 1) is a T-singularity** (d = 1, n = 2, a = 1). Let μ₂ act on 𝒱 := V(xy − z² − t) ⊂
  𝔸³ × 𝔸¹_t by −1 on x, y and z, and trivially on t (HP10, p. 5).
  - On t = 0, V(xy − z²) = Spec k[u, v]^(μ₂) with x = u², y = v², z = uv. The extra −1 is
    multiplication by i on (u, v), so the quotient fibre is 𝔸²/μ₄ = 1/4(1, 1).
  - The fixed point of −1 is the origin, which lies on no fibre with t ≠ 0, so the action is free
    there and the generic fibre of 𝒱/μ₂ is smooth.
  - The relative canonical form σ is the residue of dx ∧ dy ∧ dz/(xy − z² − t), and −1 acts on it by
    (−1)³ = −1. So ω^([m]) of 𝒱/μ₂ is the (−1)^m-isotypic part of O_𝒱 times σ^m. Isotypic parts
    commute with base change in characteristic ≠ 2, which is Kollár's condition, and ω^([2]) is free
    on the invariant σ². So the family is ℚ-Gorenstein with N = 2.
- **1/3(1, 1) has no class-T presentation of the same order.** dn² = 3 forces n = 1 and d = 3,
  which gives 1/3(1, 3a − 1) = 1/3(1, 2) = A₂. Its invariants u³, v³ and uv give embedding
  dimension 3. The invariants of 1/3(1, 1) are minimally generated by u³, u²v, uv² and v³, all of the
  lowest degree, so its embedding dimension is 4. 1/3(1, 1) is not Du Val either, since Du Val points
  are hypersurface double points (KOL23, 2.18).
- **A₁ is a T-singularity.** It is class T with d = 2, n = 1, and V(xy − z² − t) is a Gorenstein,
  hence ℚ-Gorenstein, smoothing (8.1 (iii)).

### Examples

- V(xy − z² − t) and its μ₂-quotient.
- 1/4(1, 1), 1/3(1, 1) and 1/3(1, 2).
- Product families.

### Dependencies

- 8.1 uses 0.2 and SchemeAndStackFoundations §§0.6, 0.17, 2.6, 2.19–2.20, with a cone of 2.4 in its
  Checks.
- 8.2 uses 0.5 and 8.1.

## Layer 9: slc pairs, stable pairs and their families

### 9.1 Nodes, demi-normal schemes and slc pairs

Let X be a reduced Noetherian excellent scheme (SchemeAndStackFoundations §0.21) on which 2 is
invertible, with a dualizing complex ω•_X (SchemeAndStackFoundations §2.21). Its dimension function δ
is defined as in 0.2: ω•_(X,x)[−δ(x)] is a normalised dualizing complex over O_(X,x) (Stacks, Lemma
48.2.7, Tag 0AWF). Assume that δ takes one value d_j at the generic points of each connected
component X_j of X, and put ω_X := H^(−d_j)(ω•_X) on X_j, the lowest nonzero cohomology sheaf there
(Stacks, Section 48.22, Tag 0AWH). Since δ drops by one at each immediate specialisation
(DeformationAndDerivedPatchingAlgebraPartII §K0.7), d_j − δ(x) = dim O_(X,x) for x ∈ X_j. So the
stalk of ω_X at x is the canonical module of O_(X,x), the lowest cohomology of ω•_(X,x)[−δ(x)].

The main case is X of finite type over a field k of characteristic ≠ 2 and of pure dimension n, with
ω•_X the dualizing complex normalised relative to k (Stacks, Definition 48.20.5, Tag 0AUA), which is
p^!k for p : X → Spec k when X is separated (SchemeAndStackFoundations §2.19). There δ(x) is the
dimension of the closure of x (Stacks, Lemma 48.21.2, Tag 0AWM), so ω_X = H^(−n)(ω•_X). The Checks
below, 9.2 and the fibres in 9.3 use this case. The families of 9.3 (a)–(b) also need schemes of
finite type over a discrete valuation ring, which need not be of finite type over any field (a Check
of 9.3).

- **Nodes** (KOL23, Definition 11.9, p. 404). A point x ∈ X whose local ring contains a field is a
  *node* when Ô_(X,x) ≅ κ(x)[[y₁, y₂]]/(y₁² − a·y₂²) for a unit a of κ(x)[[y₁, y₂]], with κ(x) a
  coefficient field. KOL23 defines nodes for local algebras over a field, so a point whose local ring
  contains no field, one of mixed characteristic, is never a node here.
- **Demi-normal** (KOL23, Definition 11.10, p. 404). X is *demi-normal* when it is (S₂)
  (SchemeAndStackFoundations §0.17) and every codimension-one point is regular or a node.
- **Normalization and conductor.** Let π : X̄ → X be the normalization, which is finite
  (SchemeAndStackFoundations §0.20). The conductor D ⊂ X is the closure of the codimension-one nodes,
  and D̄ := π⁻¹(D) with its reduced structure.
- **Mumford divisors.** A *Mumford ℝ-divisor* is a real combination of prime divisors of X at whose
  generic points X is regular, that is, prime divisors that are not components of D. Prime divisors
  are Tau Ceti's `TauCeti.AlgebraicGeometry.CodimensionOnePoint`, and integral combinations are
  elements of `TauCeti.AlgebraicGeometry.SchemeWeilDivisor`. π is an isomorphism over the regular
  codimension-one points, so a Mumford divisor B has a transform B̄ on X̄, the divisorial part of
  π⁻¹(B).
- **Canonical divisor.** For demi-normal X, ω_X is invertible at every point of codimension ≤ 1,
  since its stalks there are canonical modules of regular local rings or nodes, which are Gorenstein.
  A *canonical divisor* K_X is the Mumford divisor of a section of ω_X over a
  dense open subset that generates ω_X at every generic point of X and of D.
- **Cartier divisors.** This item uses only that X is reduced and Noetherian. Let 𝒦_X be the product
  of the sheaves (i_η)_*κ(η) over the finitely many generic points η of X. Its sections over an
  affine open Spec R form the total quotient ring of R, the product of the residue fields of its
  minimal primes, and O_X ⊂ 𝒦_X because X is reduced. A *Cartier divisor* A on X is a global
  section of the quotient sheaf 𝒦_X^×/O_X^×, given by local equations g_i ∈ 𝒦_X^×(U_i) on an open
  cover with g_i/g_j ∈ O_X^×(U_i ∩ U_j). Its sheaf O_X(A) ⊂ 𝒦_X is the invertible sheaf generated
  by g_i⁻¹ on U_i. A is *Mumford* when its local equations are units of O_(X,ξ) at the generic
  points ξ of D. Its Weil divisor is then the Mumford divisor Σ_E ord_E(g_E)·E, over the prime
  divisors E at which X is regular, with g_E a local equation at E and ord_E the valuation of the
  discrete valuation ring O_(X,E). The sum is finite: on an affine open a local equation is a ratio
  of nonzerodivisors, and a nonzerodivisor lies in only finitely many height-one primes, the minimal
  primes over it. For integral X these Cartier divisors are Tau Ceti's
  `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor`, and the Weil divisor of a Mumford one is its
  image under `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom`, whose orders at
  the generic points of D vanish because the local equations are units there. For normal X, D = ∅
  and every Cartier divisor is Mumford.
- **ℝ-Cartier.** A Mumford ℝ-divisor B is ℝ-Cartier when B = Σ r_i B_i with r_i real and B_i the Weil
  divisors of Mumford Cartier divisors (KOL23, 11.34, p. 411). It is ℚ-Cartier when some positive
  multiple of it is the Weil divisor of a Mumford Cartier divisor.
- **slc pairs** (KOL23, Definition 11.11, p. 405). (X, Δ) is *slc* when:
  - X is demi-normal and Δ is an effective Mumford ℝ-divisor;
  - K_X + Δ is ℝ-Cartier;
  - for every connected component X̄_i of X̄, with ω•_(X̄) = π^!ω•_X, the pair
    (X̄_i, (D̄ + Δ̄)|_(X̄_i)) is lc (0.4). This includes the hypothesis of 0.4 that its log canonical
    divisor K_(X̄_i) + (D̄ + Δ̄)|_(X̄_i) be ℝ-Cartier (KOL23, the remark after Definition 11.11).

Prove:

- (i) For normal X, D = ∅ and π is the identity, every prime divisor is Mumford, and (X, Δ) is slc
  exactly when it is lc (0.4).
- (ii) If κ(x) is algebraically closed, a node has Ô_(X,x) ≅ κ(x)[[y₁, y₂]]/(y₁y₂). The unit a has a
  square root c by Hensel's lemma in characteristic ≠ 2, and y₁² − a·y₂² = (y₁ − c·y₂)(y₁ + c·y₂).

*Needs:* 0.1, 0.2, 0.4, 0.6; SchemeAndStackFoundations §0.17, §0.20, §0.21, §2.19, §2.21;
DeformationAndDerivedPatchingAlgebraPartII §K0.7; Tau Ceti `TauCeti.AlgebraicGeometry.SchemeWeilDivisor`,
`TauCeti.AlgebraicGeometry.CodimensionOnePoint`, and, for the integral case,
`TauCeti.AlgebraicGeometry.Scheme.CartierDivisor`,
`TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom`.

**Checks.**

- V(xy) ⊂ 𝔸²_k has a node at the origin: xy = ((x + y)/2)² − ((x − y)/2)². It is the ordinary
  double point of 0.6, of rank 2.
- A reduced curve C over k with only nodes, and Δ = 0, is slc. C is Cohen–Macaulay, hence (S₂), and
  its codimension-one points are its closed points. K_C is Cartier, since C is Gorenstein. The
  normalization is a regular curve with the reduced divisor D̄, and that pair is lc because a curve
  has no exceptional divisors.
- The cusp y² = x³ is not demi-normal. The quadratic part of y₁² − a·y₂² has rank 2, while that of
  y² − x³ has rank 1.
- On a nodal curve, a boundary with a point at a node is not Mumford, so it is not allowed.
- X = V(xy) ⊂ 𝔸³_k, the union of two planes along a line, with Δ = 0 is slc. X̄ is two planes, D̄ is
  a line in each, (𝔸², line) is lc, and K_X is Cartier because X is a hypersurface.
- **Cartier divisors on a reducible X.** On the same X, with D = V(x, y), the function z is a
  nonzerodivisor, since it lies in neither minimal prime (x) nor (y), and it is a unit at the generic
  point of D. So it is the local equation of a Mumford Cartier divisor, whose Weil divisor
  V(x, z) + V(y, z) is one line in each plane, with coefficient 1. X is not integral, so Tau Ceti's
  integral carrier does not contain this divisor. On the nodal curve V(xy) ⊂ 𝔸²_k, by contrast, x + y
  is a nonzerodivisor and defines a Cartier divisor, but it vanishes at the node, the generic point
  of D there, so it is not Mumford and has no Weil divisor in this sense.

### 9.2 Stable pairs and stable varieties

Let k be a field of characteristic ≠ 2.

- **Locally stable pairs** (KOL23, Definition 2.1, p. 68). A *locally stable pair* over k is (X, Δ)
  with X of finite type, pure dimensional and geometrically reduced over k, Δ an effective
  ℝ-divisor, and (X, Δ) slc (9.1, main case). The draft also lists properness here, and again among
  the extra conditions for stable pairs; it belongs to the latter, since a locally stable pair is an
  slc pair and the fibres of the locally stable families of 9.3 need not be proper.
- **Stable pairs.** (X, Δ) is *stable* when, moreover, X is proper over k and K_X + Δ is an ample
  ℝ-Cartier divisor (Conventions, relative ampleness over Spec k; for integral X this is
  AlgebraicModuliForArithmeticGeometryPartII §1.7 (v)).
- **Stable varieties** (KOL23, Definition 1.41, pp. 31–32). A reduced proper k-scheme that is
  smooth or has a node at each codimension-one point, whose normalization with the reduced preimage
  of the non-normal locus is lc on each component, with K ℚ-Cartier, and which is projective with K
  ample.

Prove that over a perfect field k a stable pair (X, 0) is a stable variety in the sense of KOL23
1.41. An ℝ-Cartier divisor with integer coefficients is ℚ-Cartier, by the argument of 0.1 (ii). A
proper scheme with an ample invertible sheaf is projective. Over a perfect field the regular points
of a scheme locally of finite type are its smooth points, so the codimension-one points of the
demi-normal X are smooth points or nodes. The converse fails: 1.41 asks neither pure dimension nor
geometric reducedness, and over an imperfect field the comparison fails too (Checks).

*Needs:* 9.1; AlgebraicModuliForArithmeticGeometryPartII §1.7; for the Checks only,
SchemeAndStackFoundations §4.15.

**Checks.**

- **Stable pointed curves.** Let k be algebraically closed, C connected of dimension one, and
  Δ = p₁ + ⋯ + p_n with distinct smooth points. Then (C, Δ) is a stable pair exactly when
  (C, p₁, …, p_n) is a stable n-pointed curve of SchemeAndStackFoundations §4.15, for any ordering
  of the points. slc means that C is nodal with the p_i away from the nodes, and ampleness of K + Δ is
  ampleness of ω_C(Σ p_i).
- **Weighted curves.** Hassett's weighted pointed stable curves (C, s₁, …, s_n) of type
  (g; a₁, …, a_n) over an algebraically closed field give stable pairs (C, Σ a_j s_j) (HAS03, §2,
  pp. 3–4). Coincident sections add their weights, and the bound Σ a_(i_j) ≤ 1 for coincident
  sections is the coefficient bound of 0.4. This is a comparison of objects: the pair forgets the
  labelling of the sections.
- (ℙ¹_k, 0) is not stable, since deg K = −2. (ℙ¹_k, [0] + [1] + [∞]) is stable, of degree 1.
  (ℙ¹_k, ½ Σ_(i=1)^4 [p_i]) has degree 0 and is not stable, while (ℙ¹_k, ⅔ Σ_(i=1)^4 [p_i]) has degree
  2/3 and is stable.
- A smooth projective curve of genus ≥ 2 is a stable variety.
- **A stable variety need not be a stable pair.** The disjoint union of a smooth projective curve
  of genus 2 and a smooth projective surface with ample canonical class is reduced, proper and
  slc, with K Cartier and ample, so it is a stable variety in the sense of KOL23 1.41. It is not
  pure dimensional, so with Δ = 0 it is not a stable pair.
- **Regular is not smooth over an imperfect field.** Let p ≥ 5 be a prime, k = 𝔽_p(t), and X the
  regular proper curve over k with affine part y² = x^p − t. Over k̄ the equation becomes
  y² = (x − t^(1/p))^p, which is irreducible because p is odd, so X is geometrically integral, of
  arithmetic genus (p − 1)/2 ≥ 2. At the point P where y = 0 and x^p = t the maximal ideal is
  generated by y, since x^p − t = y², so X is regular there and (X, 0) is a stable pair: X is
  normal, K_X is Cartier of degree p − 3 > 0, hence ample. But X is not smooth at P, whose image
  over k̄ is the singular point of y² = (x − t^(1/p))^p, and P is no node, since its local ring is
  a discrete valuation ring. So X fails the smoothness condition of KOL23 1.41 at P.
- **Properness is not a local condition.** For char k ≠ 2 and c ∈ k, the affine curve
  V(xy − c) ⊂ 𝔸²_k with Δ = 0 is a locally stable pair: it has one node for c = 0 and is smooth
  otherwise, hence slc (9.1). It is not proper, so it is not stable. These curves are the fibres of
  the locally stable family of the first Check of 9.3, so with properness among the local conditions
  those fibres would not be locally stable pairs.

### 9.3 Locally stable and stable families

- **(a) Over a regular one-dimensional base** (KOL23, Definitions 2.2–2.3, p. 68, and 2.44, p. 92).
  Let C be a regular one-dimensional excellent scheme on which 2 is invertible. Excellence, which
  makes 9.1 available over C, is automatic when the function fields of C have characteristic 0
  (SchemeAndStackFoundations §0.21, Dedekind domains of characteristic zero). O_C is a dualizing
  complex on C: on an affine open Spec A, the regular ring A of dimension ≤ 1 has finite injective
  dimension over itself, and the other conditions of SchemeAndStackFoundations §2.21 are immediate.
  A scheme X of finite type over C gets the dualizing complex ω•_X normalised relative to O_C
  (Stacks, Definition 48.20.5, Tag 0AUA), which is f^!O_C when f : X → C is separated
  (SchemeAndStackFoundations §2.19).
  - A *family of pairs* over C is a flat morphism of finite type f : X → C with pure dimensional,
    geometrically reduced fibres, and an effective ℝ-divisor Δ on X such that, for every c ∈ C, each
    irreducible component of X_c ∩ Supp Δ meets X_c ∖ Sing X_c, and Supp Δ contains no irreducible
    component of X_c.
  - Such an X satisfies the hypotheses of 9.1. It is reduced, being flat over C with reduced fibres
    over the generic points of C, and excellent (SchemeAndStackFoundations §0.21). Every generic
    point of X lies over a generic point of C, where the dimension function of O_C is 0, and
    δ_X(x) − δ_C(f(x)) is the transcendence degree of κ(x) over κ(f(x)) (Stacks, Lemma 48.21.2,
    Tag 0AWM). So δ_X is the fibre dimension at the generic points of X, which is constant on each
    connected component of X.
  - f is *locally stable* when (X, X_c + Δ) is slc (9.1) for every closed point c ∈ C.
  - f is *stable* when it is locally stable and proper (Mathlib `AlgebraicGeometry.IsProper`), and
    K_(X/C) + Δ is f-ample (Conventions, relative ampleness). Here K_(X/C) is the canonical
    divisor for ω•_X = f^!O_C (SchemeAndStackFoundations §2.19).
- **(b) Over a reduced base, without boundary** (KOL23, Definition 3.1, p. 123). Let S be a reduced
  scheme on which 2 is invertible, and f : X → S flat with reduced (S₂) geometric fibres. f is
  *locally stable* (resp. *stable*) when, for every excellent discrete valuation ring R (Mathlib
  `IsDiscreteValuationRing`) and every Spec R → S, the base change is locally stable (resp. stable)
  in sense (a) with Δ = 0. A discrete valuation ring whose fraction field has characteristic 0 is
  excellent (SchemeAndStackFoundations §0.21), so the restriction to excellent R matters only for R
  of equal characteristic p > 2. Over a scheme of characteristic 0 every discrete valuation ring is
  tested, as in KOL23.
- **(c) KSB families over arbitrary bases in characteristic 0.** Let S be locally Noetherian over a
  field of characteristic 0, and f : X → S a morphism of finite type. The divisors of the set-up are
  the following (KOL23, 4.20, p. 151; Definition–Lemma 4.24, p. 154; Definition 4.29, p. 156;
  Definition 4.78, p. 178).
  - A *divisorial subscheme* of a Noetherian scheme Y is a closed subscheme D such that O_D has no
    embedded points and Supp D has pure codimension one in Y.
  - Let U ⊂ X be open with f|_U flat. A *relative effective Cartier divisor* of U over S is an
    effective Cartier divisor D ⊂ U that is flat over S, Tau Ceti's
    `AlgebraicGeometry.Scheme.IdealSheafData.IsRelativeEffectiveCartier`. Since U is flat over S,
    this is KOL23's relative Cartier divisor (4.24): a local equation of D restricts to a
    nonzerodivisor on the fibre.
  - A *relative generically Cartier effective divisor* is a closed subscheme D ⊂ X for which some
    open U ⊂ X has the following properties: f|_U is flat with (S₂) fibres; X_s ∖ U has codimension
    ≥ 2 in X_s for every s ∈ S; D ∩ U is a relative effective Cartier divisor of U over S; and D is
    the closure of D ∩ U.
  - For f of pure relative dimension n and flat at the codimension-one points of every fibre, a
    *relative Mumford divisor* is a relative generically Cartier effective divisor D such that, for
    every s ∈ S, the fibre X_s is smooth over κ(s) at every generic point of the fibre
    D_s = D ∩ X_s.

  The *basic set-up* (KOL23, 6.11, p. 227) is:
  - f : X → S proper and flat of pure relative dimension n, with demi-normal fibres;
  - closed subschemes D_i ⊂ X, for i in a finite set, that are relative Mumford divisors, flat over
    S, whose fibres (D_i)_s are divisorial subschemes of X_s;
  - distinct reals a_i > 0, and Δ := Σ a_i D_i.

  Fix an open U ⊂ X, with inclusion j, such that X ∖ U meets every fibre in codimension ≥ 2, f|_U
  has Gorenstein fibres, and every D_i ∩ U is a relative effective Cartier divisor of U over S. Put
  ω^([m])_(X/S)(⌊mΔ⌋) := j_*(ω_(U/S)^(⊗m) ⊗ O_U(Σ ⌊m a_i⌋ D_i)), which does not depend on U, as in
  8.1 (i). Such a sheaf F *commutes with base change* when it is flat over S and, for every
  g : W → S, the map g_X^*F → (j_W)_*(g_X^*F|_(U_W)) is an isomorphism (KOL23, 3.26.4, p. 133).
  - **(c1) Without boundary** (KOL23, Definition 3.40, p. 138). Here the basic set-up is not in
    force: f is flat of finite type, of pure relative dimension n, with demi-normal fibres, and need
    not be proper, and Δ = 0. f is *locally stable* when every geometric fibre is slc and
    ω^([m])_(X/S) commutes with base change for every m ∈ ℤ, so that f is ℚ-Gorenstein (8.1). For
    the invertibility of 8.1: the canonical divisor of an slc fibre is ℝ-Cartier with integer
    coefficients, hence ℚ-Cartier (as in 0.1 (ii)), so some ω^([N]) of the fibre is invertible near
    a given point. ω^([N])_(X/S) is flat over S and restricts to that sheaf on the geometric fibre,
    so it is invertible there (descent from κ(s̄) to κ(s), then Nakayama's lemma). f is *stable*
    when moreover f is proper (Mathlib `AlgebraicGeometry.IsProper`) and ω^([M])_(X/S) is an
    f-ample invertible sheaf for some M > 0.
  - **(c2) Standard and major coefficients** (KOL23, 6.19–6.21, pp. 229–230, and 6.25–6.26, p. 231).
    The coefficient sets are the *standard* set {1 − 1/j : j ≥ 3} ∪ {1} and the *major* set
    (1/2, 1] ∩ ℚ. This standard set is KOL23's (6.20.2). BMP23 (Definition 2.27, p. 20) and HW23
    (p. 21) call the larger set {1 − 1/m : m ≥ 1} ∪ {1} standard, which also contains 0 and 1/2.
    Δ is in *reduced normal form* (KOL23, Definition 6.19): its coefficients lie in (1/2, 1] and
    are distinct. A family in the basic set-up, which is proper (KOL23, 6.11 and 6.21.1), is
    *locally KSB-stable* with coefficients in a set 𝒜 when every geometric fibre (X_s̄, Δ_s̄) is
    slc with coefficients in 𝒜, and ω^([m])_(X/S)(⌊mΔ⌋) commutes with base change for every
    m ≥ 0. f is *KSB-stable* when moreover ω^([M])_(X/S)(MΔ) is an f-ample invertible sheaf for
    some M > 0 with every M·a_i ∈ ℤ. For rational coefficients this is KOL23's 6.26.4, that
    K_(X/S) + Δ be an f-ample ℝ-divisor.

  The fibre conditions are imposed on geometric fibres, so that base change keeps them. KOL23 states
  them on the fibres X_s, and over an algebraically closed field the two agree.

Prove:

- (i) In (a), a locally stable f has (X, Δ) slc, so X is demi-normal. Removing the Cartier divisor
  X_c from the boundary raises every discrepancy (0.3 (v)).
- (ii) In (c), a base change of a (locally) KSB-stable family along g : T → S is (locally)
  KSB-stable.
  - Flatness, properness and the geometric fibres are kept.
  - D_i ×_S T is flat over T, and its fibres are field extensions of fibres of D_i, hence divisorial
    subschemes. By flatness its associated points lie over associated points of T and are generic
    points of these fibres, which lie in U_T. So D_i ×_S T is the closure of (D_i ∩ U)_T, a
    relative effective Cartier divisor of U_T over T
    (`AlgebraicGeometry.Scheme.IdealSheafData.IsRelativeEffectiveCartier.comap`), and U_T → T is
    flat with (S₂) fibres. Smoothness of the fibres at the generic points of (D_i)_s is kept by
    field extension, so D_i ×_S T is relative Mumford.
  - A sheaf that commutes with base change pulls back to one that does (KOL23, 3.26.7). Its pullback
    is the sheaf of the base change, since ω_(U/S) commutes with base change
    (SchemeAndStackFoundations §2.20) and so do the Cartier divisors D_i ∩ U.
  - Relative ampleness of an invertible sheaf, ampleness over the preimage of every affine open of
    the base as in AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv), is kept by base change
    along any pullback square (Tau Ceti
    `TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.of_isPullback`).

*Needs:* 0.3, 8.1, 9.1, 9.2; SchemeAndStackFoundations §0.17, §0.21, §2.19, §2.20, §2.21;
AlgebraicModuliForArithmeticGeometryPartII §1.7; Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.IsRelativeEffectiveCartier`,
`AlgebraicGeometry.Scheme.IdealSheafData.IsRelativeEffectiveCartier.comap`,
`TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.of_isPullback`; Mathlib
`AlgebraicGeometry.IsProper`, `IsDiscreteValuationRing`; for the Checks only, SchemeAndStackFoundations
§2.6, §4.15.

**Checks.**

- For char k ≠ 2, V(xy − t) ⊂ 𝔸²_k × 𝔸¹_t → 𝔸¹_t is locally stable in sense (a). X ≅ 𝔸² is
  regular. X₀ = V(xy) is two crossing lines, and (𝔸², L₁ + L₂) is lc (0.4). For c ≠ 0, X_c is a
  smooth curve.
- **Over a discrete valuation ring.** For char k ≠ 2 and R = k[t]_(t), X := Spec R[x, y]/(xy − t)
  is the localization of k[x, y] at the elements g(xy) with g ∈ k[t], g(0) ≠ 0. So X is regular and
  excellent, and it is not of finite type over any field: the maximal ideals (x, y), with residue
  field k, and the kernel of x ↦ t⁻¹, y ↦ t², with residue field k(t), have heights 2 and 1. X₀ is
  two crossing lines, and (X, X₀) is lc by 0.4 (iv), hence slc by 9.1 (i). So the base change of
  the previous family to Spec R is locally stable in sense (a), which is one of the tests of (b).
- A family of stable curves of genus g ≥ 2 with no markings (SchemeAndStackFoundations §4.15), over a
  scheme of characteristic 0, is stable in sense (c1). Its fibres are nodal, hence slc (9.1). ω_(X/S)
  is invertible, so f is ℚ-Gorenstein by 8.1 (iii). ω_(X/S) is f-ample.
- For a stable pair (X₀, Δ₀) over k with standard coefficients, the product X₀ × S → S with the
  D_i × S is KSB-stable. Its sheaves are pullbacks from X₀, and j_* commutes with flat base change
  (SchemeAndStackFoundations §2.6).
- **Relative Cartier is not relative Mumford.** Over S = 𝔸¹_t, let X = V(xy − t) ⊂ 𝔸²_k × 𝔸¹_t and
  D = V(x − y) ⊂ X. X ≅ 𝔸²_(x,y) is regular, D ≅ Spec k[x] is finite and flat of degree 2 over
  k[t] with t = x², and x − y is a nonzerodivisor on X₀ = V(xy). So D is a relative effective
  Cartier divisor (U = X), flat over S with divisorial fibres. Its fibre over 0 is the node of X₀
  with the structure k[x]/(x²), where X₀ is not smooth, so D is not a relative Mumford divisor. No
  section of X → S passes through the node: x(t)·y(t) = t forces one of x(t), y(t) to be a unit.
- **Embedded points.** In 𝔸²_k, V(x², xy) has support the line x = 0, of pure codimension one,
  but x is killed by (x, y), so its structure sheaf has an embedded point at the origin and it is
  not a divisorial subscheme. V(x) is one.

### 9.4 The moduli pseudo-functor of stable pairs

Let k be a field of characteristic 0. Fix n ≥ 1, a coefficient set 𝒜 (standard or major, or the empty
boundary of (c1)), and a rational v > 0.

- **Volume.** For a KSB-stable family (9.3 (c)) and M as in (c2), L := ω^([M])_(X/S)(MΔ) is
  invertible. The volume of a fibre is vol(X_s, Δ_s) := M^(−n)·(L_s^n·X_s). Here X_s is reduced
  and of pure dimension n, and (L_s^n·X_s) is the sum of the intersection numbers (L_s^n·V) of
  AlgebraicModuliForArithmeticGeometryPartII §1.7 over its irreducible components V, each an
  integral closed subscheme of dimension n: the degree of c₁(L_s)^n ∩ [X_s].
- **The pseudo-functor.** For a locally Noetherian k-scheme S, 𝓜_(n,𝒜,v)(S) is the groupoid whose
  objects are the KSB-stable families over S, with coefficients in 𝒜, of relative dimension n and with
  volume v at every geometric point. Its morphisms are isomorphisms of S-schemes carrying each D_i to
  the subscheme with the same coefficient. Pullback is by fibre product (KOL23, 6.10–6.11,
  pp. 226–227, and 6.20–6.21, 6.25–6.26).

Prove:

- (i) The volume does not depend on M, because the sheaves for M and M′ have a common power for MM′.
  It is invariant under extension of the base field (SchemeAndStackFoundations §5.3).
- (ii) 𝓜_(n,𝒜,v), with these pullbacks, is a pseudo-functor from locally Noetherian k-schemes to
  groupoids in the sense of SchemeAndStackFoundations §1.18. Pullbacks stay in the class by
  9.3 (ii), and the volumes of geometric fibres are unchanged.

Nothing further is asserted: not the stack property, algebraicity, separatedness, properness or
projectivity. KOL23 6.10 lists the properties of a good moduli theory. For major coefficients, KOL23
6.27 records that KSB-stability is one as a conjecture.

*Needs:* 9.3; SchemeAndStackFoundations §1.18, §5.3; AlgebraicModuliForArithmeticGeometryPartII §1.7;
for the Checks only, SchemeAndStackFoundations §4.15.

**Checks.**

- n = 1 with empty boundary: over an algebraically closed K, the objects are nodal proper curves with
  ample ω. A connected one of genus g ≥ 2 has volume deg ω = 2g − 2. These are the stable curves
  without markings of SchemeAndStackFoundations §4.15 over K.
- n = 1 with standard coefficients: (ℙ¹_K, ⅔(p₁ + p₂ + p₃ + p₄)) with distinct p_i has volume
  −2 + 8/3 = 2/3, with D₁ the four points and a₁ = 2/3 = 1 − 1/3.
- A pair with a coefficient 1/2 is in neither coefficient set, since reduced normal form needs
  coefficients > 1/2.

### Examples

- Nodal curves, the cusp, and two planes meeting along a line.
- Pointed and weighted curves, and ℙ¹ with four points of weight 2/3.
- The family xy = t, families of stable curves, and product families.

### Dependencies

- 9.1 uses 0.1–0.4, 0.6, SchemeAndStackFoundations §§0.17, 0.20, 0.21, 2.19, 2.21 and
  DeformationAndDerivedPatchingAlgebraPartII §K0.7.
- 9.2 uses 9.1.
- 9.3 uses 8.1, 9.1–9.2, SchemeAndStackFoundations §§0.21, 2.21 and Tau Ceti relative effective Cartier
  divisors.
- 9.4 uses 9.3 and SchemeAndStackFoundations §§1.18, 5.3.

## Downstream consumers

- **Semiorthogonal decompositions of Fano threefolds.** A roadmap on Kuznetsov components and
  crepant categorical resolutions would use crepant morphisms (1.1), del Pezzo and prime Fano
  threefolds (7.2) and Mukai bundles (7.4). This roadmap states no exceptional objects or
  semiorthogonal decompositions.
- **Donaldson–Thomas theory of threefolds.** A roadmap on it would use the resolved conifold (6.2),
  flops (2.4) and contraction algebras (6.4). Its "stable pair" is the Pandharipande–Thomas notion,
  which shares only the name with 9.2.
- **CrystallineCohomologyPartII** states its WO-rationality criteria for a roadmap on the minimal
  model program in positive characteristic. That roadmap would use Layers 0–4.
- **A foliated minimal model program** would build on AlgebraicFoliations and on the foliated flips of
  2.1.
- **Research roadmaps** on the minimal model program, Mori dream spaces, KSBA moduli and threefold
  flops.

## Scope and ownership

**Owned here.** Every notion of Layers 0–9 at the generality stated. In particular:

- the canonical sheaf of a normal scheme with a dualizing complex, and the (S₂) property of the
  lowest cohomology of a normalised dualizing complex (0.2 (iv));
- discrepancies and the singularity classes on excellent schemes in every characteristic;
- relative cones and extremal faces;
- the model conventions and runs;
- Cox sheaves, Mori dream spaces and Mori fans;
- cDV points and contraction algebras;
- slope and Gieseker stability of torsion-free sheaves on normal projective varieties;
- ℚ-Gorenstein families;
- Cartier divisors, their sheaves and their Mumford Weil divisors on reduced Noetherian schemes
  (9.1), whose integral case Tau Ceti has;
- slc pairs and KSB families.

**Narrower forms elsewhere, used as agreement Checks.**

- LogCalabiYauPairs §§2.2–2.3 treat discrepancies, lc and dlt for normal varieties over a field with
  ℚ-coefficients.
- MultiplierIdealsOfPairsAndPointSeparation §9.10a treats discrepancies, klt and lc in characteristic
  zero.
- JetSchemesAndArcSpaces §7.4 treats discrepancies of pairs with ideal coefficients in characteristic
  zero.
- AlgebraicModuliForArithmeticGeometryPartII §1.6 treats bigness over a field. 1.3 here is its
  relative form.
- CanonicalModelsAndGonality §3.3's "canonical model" of a curve is the image of the canonical map, a
  different object from 3.4's.

**Already in the library, cited.** The pinned Tau Ceti states these facts, and the layers above cite
them rather than prove them:

- the injectivity of the Cartier-to-Weil map on Noetherian normal integral schemes, and its
  surjectivity when the local rings are factorial
  (`TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom_injective`,
  `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom_surjective`), used in 0.1;
- the largest open over which a morphism is an isomorphism (`AlgebraicGeometry.Scheme.Hom.isoLocus`),
  and the fact that a proper birational morphism from a reduced scheme onto a normal locally
  Noetherian integral scheme is an isomorphism over every point of codimension one, so that the
  points over which it is not one have codimension ≥ 2 (`AlgebraicGeometry.Scheme.Hom.mem_isoLocus_of_coheight_eq_one`,
  `AlgebraicGeometry.Scheme.Hom.two_le_coheight_of_mem_centre`), used in 0.1, 0.2 and 1.1;
- contractions in the sense of a proper morphism with O_Z ≅ f_*O_X
  (`TauCeti.AlgebraicGeometry.IsContraction`), used in the Conventions.

**Not stated.** None of these is stated here:

- the cone, contraction, flip existence, termination, finite generation and abundance theorems;
- the negativity lemma, which 3.1, 4.1 and 5.3 cite;
- the uniqueness of flips and of ample models;
- the classifications of Du Val points, of T-singularities and of Fano threefolds;
- Mukai's embedding theorems;
- the prorepresentability of noncommutative deformations by contraction algebras;
- Kähler reduction for the conifold;
- the comparison of Mori dream spaces with finite generation of Cox rings;
- the moduli properties of 𝓜_(n,𝒜,v).

These are cited where the text uses them.

**Restrictions.**

- Mori dream spaces over formal bases are stated only for algebraizable formal schemes (5.2 (c)).
  AAB25 Remark 3.34 algebraizes generic open Kulikov degenerations; AAB25 Proposition 3.36, for
  every quasi-projective open Kulikov degeneration, works with the formal schemes directly.
- KSB families are stated without boundary and with standard or major coefficients (9.3 (c)).
  General coefficients over non-reduced bases have several inequivalent theories (KOL23, 6.11.5):
  marked pairs, K-flatness and families of non-flat divisors. They are outside this roadmap.
- Nodes, demi-normal schemes and slc pairs need 2 to be invertible. Nodes are defined at points whose
  local ring contains a field, as KOL23 11.9 defines them for local algebras over a field.
- KS25's moduli stacks of Fano–Mukai pairs (KS25, Definition 1.3) need the étale sheaf of vector
  bundles, and they are outside this roadmap. Their objects over a field are 7.2's threefolds with
  7.4's bundles.
- Log Fano cone singularities and test configurations are outside this roadmap.

**Supply direction.** No supplier below depends on this roadmap.

## Exact supplier contracts

### From Mathlib

- `AlgebraicGeometry.Scheme.ord` (`Mathlib/AlgebraicGeometry/OrderOfVanishing/Basic.lean`): the
  order of vanishing along a codimension-one point of an integral locally Noetherian scheme, for
  principal divisors (0.1, 0.3).
- `AlgebraicGeometry.Scheme.functionField` (`Mathlib/AlgebraicGeometry/FunctionField.lean`) and
  `AlgebraicGeometry.IsIntegral` (`Mathlib/AlgebraicGeometry/Properties.lean`): function fields
  and integrality (Conventions, 0.1).
- `AlgebraicGeometry.IsProper` (`Mathlib/AlgebraicGeometry/Morphisms/Proper.lean`): proper families
  (9.3).
- `AlgebraicGeometry.Smooth` (`Mathlib/AlgebraicGeometry/Morphisms/Smooth.lean`) and `QuadraticMap`
  (`Mathlib/LinearAlgebra/QuadraticForm/Basic.lean`): the ambient smooth scheme and the quadratic
  part of an ordinary double point (0.6), and the smoothness of the small resolutions (2.4).
- `MvPolynomial` (`Mathlib/Algebra/MvPolynomial/Basic.lean`) and
  `AlgebraicGeometry.Scheme.IdealSheafData.ofIdealTop`
  (`Mathlib/AlgebraicGeometry/IdealSheaf/Basic.lean`): the coordinate ring of the threefold node and
  the ideal sheaves of its planes (2.4).
- `CategoryTheory.Limits.pullback` (`Mathlib/CategoryTheory/Limits/Shapes/Pullback/HasPullback.lean`):
  the fibre of a blow-up of the threefold node over its vertex (2.4).
- `Order.coheight` (`Mathlib/Order/KrullDimension.lean`): the codimension of a point of a scheme,
  for the specialization order (1.1).
- `PointedCone` (`Mathlib/Geometry/Convex/Cone/Pointed.lean`): the cones of 1.3, 1.4 and 5.3.
- `GradedAlgebra` (`Mathlib/RingTheory/GradedAlgebra/Basic.lean`): section rings and Cox rings
  (1.5, 5.1).
- `IsAdicComplete` (`Mathlib/RingTheory/AdicCompletion/Basic.lean`), `IsLocalRing`
  (`Mathlib/RingTheory/LocalRing/Defs.lean`) and `MvPowerSeries`
  (`Mathlib/RingTheory/MvPowerSeries/Basic.lean`): formal bases and complete local rings (5.2,
  6.1, 6.4, 8.2).
- `Module.End` (`Mathlib/Algebra/Module/LinearMap/End.lean`) and `TwoSidedIdeal`
  (`Mathlib/RingTheory/TwoSidedIdeal/Basic.lean`): the contraction algebra (6.4).
- `rootsOfUnity` (`Mathlib/RingTheory/RootsOfUnity/Basic.lean`): the groups μ_n (8.2).
- `IsDiscreteValuationRing` (`Mathlib/RingTheory/DiscreteValuationRing/Basic.lean`): the valuative
  test of 9.3 (b).

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.SchemeWeilDivisor` (`TauCeti/AlgebraicGeometry/WeilDivisor/Scheme/Basic.lean`)
  and `TauCeti.AlgebraicGeometry.CodimensionOnePoint`
  (`TauCeti/AlgebraicGeometry/Scheme/CodimensionOnePoint.lean`): Weil divisors on any scheme,
  including the Mumford divisors of 9.1.
- `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sheaf`,
  `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sheafMul` and
  `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.nonempty_iso_sheaf_of_linearlyEquivalent`
  (`TauCeti/AlgebraicGeometry/WeilDivisor/Scheme/Sheaf.lean`): the sheaves O_X(D) on an integral
  locally Noetherian scheme with discrete valuation rings at codimension-one points, multiplication
  by a nonzero rational function g from O_X(D) to O_X(D − div g), and invariance under linear
  equivalence (0.2, 1.5, 5.1, 7.3).
- `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sectionsMul`,
  `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sectionsMulLift` and
  `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.tensorPresheafHom`
  (`TauCeti/AlgebraicGeometry/WeilDivisor/Scheme/TensorProduct.lean`): the product of sections of
  O_X(D) and O_X(E) into O_X(D + E), on pairs of sections, on the tensor product of sections and on
  the sectionwise tensor product of the underlying presheaves (1.5, 5.1).
- `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor`
  (`TauCeti/AlgebraicGeometry/CartierDivisor/Basic.lean`) and
  `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom`
  (`TauCeti/AlgebraicGeometry/WeilDivisor/Scheme/Cartier/Inverse.lean`): Cartier divisors and
  their Weil divisors on an integral Noetherian scheme (0.1, 2.4; the integral case of the Cartier
  divisors of 9.1).
- `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom_injective` and
  `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom_surjective`
  (`TauCeti/AlgebraicGeometry/CartierDivisor/Factorial.lean`): the Cartier-to-Weil map is injective
  on a Noetherian normal integral scheme, and surjective on a Noetherian integral scheme whose local
  rings are unique factorization domains (0.1).
- `AlgebraicGeometry.Scheme.Hom.isoLocus` (`TauCeti/AlgebraicGeometry/Morphisms/IsoLocus.lean`):
  the largest open of the target over which a morphism is an isomorphism (0.1, 1.1, 2.4).
- `AlgebraicGeometry.Scheme.Hom.mem_isoLocus_of_coheight_eq_one` and
  `AlgebraicGeometry.Scheme.Hom.two_le_coheight_of_mem_centre`
  (`TauCeti/AlgebraicGeometry/Morphisms/Modification/IsoLocus.lean`): a modification with reduced
  source and normal, locally Noetherian, integral target is an isomorphism near every point of
  codimension one, and the points over which it is not one have codimension ≥ 2 (0.1, 0.2, 1.1).
- `TauCeti.AlgebraicGeometry.IsContraction` (`TauCeti/AlgebraicGeometry/Morphisms/Contraction.lean`):
  proper morphisms whose map on sections over every open of the target is an isomorphism
  (Conventions).
- `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toLineBundleClass_surjective`
  (`TauCeti/AlgebraicGeometry/CartierDivisor/Representation.lean`): on an integral scheme every
  line-bundle class is that of a Cartier divisor (1.3).
- `TauCeti.AlgebraicGeometry.IsProjective` (`TauCeti/AlgebraicGeometry/Morphisms/Projective.lean`):
  projective morphisms, those admitting a closed immersion over the base into the projective bundle
  of a finite-type quasi-coherent module (Conventions, and every projective morphism).
- `AlgebraicGeometry.Scheme.IdealSheafData.IsRelativeEffectiveCartier` and
  `AlgebraicGeometry.Scheme.IdealSheafData.IsRelativeEffectiveCartier.comap`
  (`TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Relative/Basic.lean`): relative effective
  Cartier divisors, effective Cartier and flat over the base, and their base change (9.3).
- `TauCeti.AlgebraicGeometry.IsNormalScheme` (`TauCeti/AlgebraicGeometry/Scheme/Normal.lean`):
  normality (Conventions).
- `TauCeti.AlgebraicGeometry.IsModification`
  (`TauCeti/AlgebraicGeometry/Morphisms/Modification/Basic.lean`): proper birational morphisms
  (0.1, 0.3, 1.1).
- `CategoryTheory.CommMon.relativeProj` (`TauCeti/AlgebraicGeometry/RelativeProj/Basic.lean`):
  canonical models (3.4).
- `AlgebraicGeometry.Scheme.IdealSheafData.blowup` and
  `AlgebraicGeometry.Scheme.IdealSheafData.blowupToBase`
  (`TauCeti/AlgebraicGeometry/Blowup/IdealSheaf.lean`): the blow-up along an ideal sheaf and its
  structure morphism, for the Atiyah flop (2.4).
- `TauCeti.AlgebraicGeometry.projectiveLine`
  (`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveLine/Basic.lean`) and
  `TauCeti.SymmetricAlgebra.projToSpec`
  (`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/SymmetricAlgebra.lean`): the projective line over
  a ring, Proj of the symmetric algebra of R², with its structure morphism, for the exceptional
  curve of the Atiyah flop (2.4).
- `AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase`
  (`TauCeti/AlgebraicGeometry/Blowup/EffectiveCartier.lean`),
  `AlgebraicGeometry.Scheme.IdealSheafData.IsEffectiveCartier.toInvertibleSheaf`
  (`TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Invertible.lean`),
  `TauCeti.AlgebraicGeometry.LineBundleClass.mk` (`TauCeti/AlgebraicGeometry/LineBundle/Class.lean`)
  and `TauCeti.AlgebraicGeometry.LineBundleClass.intersectionNumber`
  (`TauCeti/AlgebraicGeometry/IntersectionNumber/Basic.lean`): the inverse image of the centre on a
  blow-up is an effective Cartier divisor, its ideal as an invertible sheaf and its class, and the
  intersection number of a line-bundle class with a curve over a field, the Euler-characteristic
  degree of its pullback, for F·ℓ = −1 on the Atiyah flop (2.4).
- `AlgebraicGeometry.Scheme.IdealSheafData.IsStrictNormalCrossings`
  (`TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean`) and
  `AlgebraicGeometry.Scheme.IsSNCSupport` (`TauCeti/AlgebraicGeometry/NormalCrossings/Support.lean`):
  the snc locus (0.4).
- `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`
  (`TauCeti/AlgebraicGeometry/LineBundle/Ample.lean`): ampleness (7.1).
- `TauCeti.AlgebraicGeometry.InvertibleSheaf.eventually_exists_generatingSections_tensor_tensorPow_of_isAmple`
  (`TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Ample.lean`): on a scheme with an ample
  invertible sheaf L, every quasi-coherent sheaf of finite type twisted by L^(⊗n) is generated by
  finitely many global sections for all large n (1.3).
- `TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.of_isPullback`
  (`TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean`): a line-bundle class ample over the
  preimage of every affine open of the base stays so after base change along any pullback square
  (9.3).
- `Module.Grassmannian.scheme` (`TauCeti/AlgebraicGeometry/Grassmannian/Basic.lean`) and
  `Module.Grassmannian.pluckerHom` (`TauCeti/AlgebraicGeometry/Grassmannian/Plucker.lean`):
  Grassmannians and the Plücker map (7.4, Checks).
- `TauCeti.AlgebraicGeometry.canonicalDivisorOfSeparating`
  (`TauCeti/AlgebraicGeometry/Modules/Differentials/Canonical.lean`): the canonical divisor of a
  proper curve, compared only (0.2, Check).

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometryPartII

- §0.7: Cartier, ℚ-Cartier and ℝ-Cartier divisors, the injectivity of the Cartier-to-Weil map and the
  curve pairing (0.1, 2.3).
- §1.1: N¹(X/S) (1.3, 5.2). §1.3: ρ(X/S) (1.4, 2.1, 2.2). §1.4: N₁(X/S) and NE(X/S) (1.4, 4.2).
- §1.5: relative nefness (1.3, 2.3, 3.1, 3.2). §1.6: bigness over a field (1.3).
- §1.7: ampleness, Nakai–Moishezon, Kleiman, the relative criterion, ℝ-Cartier ampleness and
  intersection numbers (Conventions, 1.3, 2.1, 5.3, 7.1, 7.2, 9.2–9.4).
- §3.1: contractions (1.4, 2.2). §3.2: rigidity (1.4). §3.3: semiample sheaves and section rings
  (1.3, 1.5, 3.1, 3.4, 5.2). §4.5: negative definiteness (0.5).

### From TauCetiRoadmap.SchemeAndStackFoundations

- §0.3: Proj, relative Proj, the Veronese isomorphism and O(1) (2.4, 3.4).
- §0.6: reflexive hulls and Hartogs (0.1, 0.2, 5.3, 7.3, 8.1). §0.17: depth and Serre's conditions
  (8.1, 9.1, 9.3). §0.20: Nagata rings and finite normalization (0.3, 9.1). §0.21: excellent rings and
  schemes, with Dedekind domains of characteristic zero among them (Conventions, 0.3, 9.1, 9.3).
- §1.18: pseudo-functors to groupoids (7.2, 9.4).
- §2.6: coherent cohomology, its finiteness, flat base change and Serre vanishing (7.3, 7.4, 8.1,
  9.3).
- §2.5: Grothendieck vanishing (0.2). §2.7: local cohomology and its vanishing and nonvanishing
  in terms of depth (0.2).
- §2.19: the upper shriek functor (0.2, 9.1, 9.3). §2.20: relative dualizing modules, their
  invertibility on the Gorenstein locus and base change (0.2, 8.1, 9.3). §2.21: dualizing complexes,
  normalisation, uniqueness up to shift and localisation (0.2, 9.1, 9.3).
- §3.4: Picard and class groups (0.1, 5.1, 7.2).
- §4.7, §4.8, §4.10: formal spectra, completion and algebraization (5.2).
- §4.11: modifications and strict transforms (0.1, 0.3, 1.1). §4.15: stable pointed curves (9.2–9.4).
  §4.17: strict normal crossings divisors (0.4).
- §§5.1–5.3: Chow groups, proper pushforward and the first Chern class (7.1–7.3, 9.4).

### From TauCetiRoadmap.LogCalabiYauPairs and TauCetiRoadmap.MultiplierIdealsOfPairsAndPointSeparation

- LogCalabiYauPairs §2.2: discrepancies over fields, and the pushforward condition on log pullbacks
  (0.3, Checks). LogCalabiYauPairs §2.3: lc and dlt, and the local estimate, whose computation is
  the route of 0.4 (iv) (0.4, Checks).
- MultiplierIdealsOfPairsAndPointSeparation §9.10a: discrepancies, klt and lc in characteristic zero
  (0.3, 0.4, Checks).

### From TauCetiRoadmap.DeformationAndDerivedPatchingAlgebra and its Part II

- DeformationAndDerivedPatchingAlgebra §3.9: the canonical module, the lowest cohomology of a
  normalised dualizing complex of a local ring (0.2).
- DeformationAndDerivedPatchingAlgebraPartII §K0.7: normalised local duality for finite modules, and
  the dimension function of a dualizing complex, which drops by one at an immediate specialisation
  (0.2, 9.1).

### From other roadmaps

- McKaySkewGroup §7.3: minimal resolutions of Kleinian quotients (0.5, 6.3, Checks).
- AlgebraicVectorBundles §§4.1–4.2: total spaces of vector bundles (2.4 Checks, 6.2).
- HamiltonianReduction §R1.3, §R3.0a: moment maps and regular reduction (6.2).
- AlgebraicModuliForArithmeticGeometry §1.3: Grassmannians and Plücker (7.4, Checks).
- CanonicalModelsAndGonality §3.3: the canonical map of a curve (3.4, Checks).
- AlgebraicFoliations §7.5: the canonical divisor K_ℱ of a foliation on a normal variety (2.1).

## References

Pages are the printed pages of the versions named. KOL23 is cited in the numbering of its 2021 draft.

- [AAB25] V. Alexeev, H. Argüz, P. Bousseau, *The KSBA moduli space of stable log Calabi–Yau
  surfaces*, arXiv:2402.15117v3: Remark 3.34, Definition 3.35, Proposition 3.36, §3.6, pp. 35–36.
- [ADHL] I. Arzhantsev, U. Derenthal, J. Hausen, A. Laface, *Cox Rings*, arXiv:1003.4229v2:
  Construction 4.1.1, p. 25; Construction 4.2.1, p. 28; Proposition 4.2.2, p. 29.
- [BCHM] C. Birkar, P. Cascini, C. D. Hacon, J. McKernan, *Existence of minimal models for varieties
  of log general type*, arXiv:math/0610203v2: Theorem F, p. 13; §3.1; Definition 3.6.1, Lemma 3.6.2,
  p. 32; Lemma 3.6.3, pp. 32–33; Definition 3.6.4 and Lemma 3.6.5, p. 33; Definition 3.6.6,
  Remark 3.6.7, p. 35;
  Definition 3.10.1, p. 46; Definitions 3.10.4 and 3.10.6, p. 47; Remark 3.10.9, pp. 48–49.
- [BGLM24] L. Braun, D. Greb, K. Langlois, J. Moraga, *Reductive quotients of klt singularities*,
  arXiv:2111.02812v3: §1.5, p. 4; Definition 2.7, p. 9; Construction 2.9 and Remark 2.10, p. 10.
- [BIR12] C. Birkar, *Existence of log canonical flips and a special LMMP*, arXiv:1104.4981v3:
  Definitions 2.1 and 2.2, p. 4; Definition 2.4, p. 5.
- [BMP23] B. Bhatt, L. Ma, Z. Patakfalvi, K. Schwede, K. Tucker, J. Waldron, J. Witaszek, *Globally
  +-regular varieties and the minimal model program for threefolds in mixed characteristic*,
  arXiv:2012.15801v3: §2.1, p. 10; Remark 2.23, Definitions 2.24, 2.27, 2.28, 2.31, 2.37, 2.39 and
  2.40, Remark 2.38, pp. 19–23; §9, p. 94.
- [BW25] G. Brown, M. Wemyss, *Local normal forms of noncommutative functions*, arXiv:2111.05900v4:
  §1.5, pp. 5–6; Corollary 5.2 and its proof.
- [CS25] P. Cascini, C. Spicer, *On the MMP for rank one foliations on threefolds*,
  arXiv:2012.11433v2: Theorem 1.1.
- [DW16] W. Donovan, M. Wemyss, *Noncommutative deformations and flops*, arXiv:1309.0698v5:
  Theorem 1.2; Definitions 2.9 and 2.12, pp. 12–13; Lemma 3.9, p. 18; Example 3.10, p. 19.
- [HAS03] B. Hassett, *Moduli spaces of weighted pointed stable curves*, arXiv:math/0205009v1: §2,
  pp. 3–4.
- [HK00] Y. Hu, S. Keel, *Mori dream spaces and GIT*, arXiv:math/0004017v1: Definition 1.8, p. 4;
  Definitions 1.9 and 1.10, Proposition 1.11 (2)–(3), p. 5; Proposition 2.9, p. 14.
- [HL10] D. Huybrechts, M. Lehn, *The geometry of moduli spaces of sheaves*, 2nd edition, Cambridge
  University Press: §1.2.
- [HP10] P. Hacking, Y. Prokhorov, *Smoothable del Pezzo surfaces with quotient singularities*,
  arXiv:0808.1550v2: Definition 2.1 and Remark 2.2, p. 3; Remark 2.3, pp. 3–4; Definition 2.6 and
  Proposition 2.7, p. 4; the T_d-singularities, p. 5.
- [HW23] C. Hacon, J. Witaszek, *On the relative minimal model program for fourfolds in positive and
  mixed characteristic*, arXiv:2009.02631v2: §2, p. 5; p. 21; Corollary 4.7, p. 22.
- [KM98] J. Kollár, S. Mori, *Birational geometry of algebraic varieties*, Cambridge University Press:
  Chapters 3, 5 and 6; Lemma 2.45.
- [KOL97] J. Kollár, *Singularities of pairs*, arXiv:alg-geom/9601026v2: 1.1.3, p. 4; Definitions 3.3,
  3.4 and 3.5, pp. 15–17; Corollary 3.13, p. 19.
- [KOL23] J. Kollár, *Families of varieties of general type*, author-page draft of 30 August 2021:
  1.38, p. 30; Definition 1.41, pp. 31–32; Definitions 2.1–2.3, p. 68; 2.18, p. 75; Definition 2.44,
  p. 92; Definition 3.1, p. 123; 3.26, pp. 132–133; Definition 3.40, p. 138; 4.20, p. 151;
  Definition–Lemma 4.24, p. 154; Definition 4.29, p. 156; Definition 4.78, p. 178;
  6.10, pp. 226–227; 6.11 and 6.11.5, p. 227; Definition 6.19, p. 229; 6.20–6.21, pp. 229–230;
  6.25–6.26 and Conjecture 6.27, p. 231; Definition 10.40, p. 371; Definitions 11.9–11.10, p. 404;
  Definition 11.11, p. 405; 11.34, p. 411.
- [KS25] A. Kuznetsov, E. Shinder, *Derived categories of Fano threefolds and degenerations*,
  arXiv:2305.17213v4: §1.1, p. 1; Definitions 1.1–1.3, p. 3; Conventions, p. 9; Lemma 2.12, p. 15.
- [LM22] S. Lyu, T. Murayama, *The relative minimal model program for excellent algebraic spaces and
  analytic spaces in equal characteristic zero*, arXiv:2209.08732v4: Definitions 4.13, 5.8 and
  5.10, pp. 23 and 30; Definitions 11.5 and 11.6, p. 52; §11.
- [OHT22] R. Ohta, *On the relative version of Mori dream spaces*, arXiv:2012.10894v2: Definition 2.1,
  p. 4; §3; Definition 3.1, p. 9.
- [REI83] M. Reid, *Minimal models of canonical 3-folds*, Adv. Stud. Pure Math. 1 (1983): §0.
- [Stacks] The Stacks Project Authors, *The Stacks Project*, chapter *Duality for Schemes*, version
  ed88ff78: Lemma 48.2.7 (Tag 0AWF); Definition 48.20.5 (Tag 0AUA); Lemma 48.21.2 (Tag 0AWM); Section
  48.22 (Tag 0AWH); Lemma 48.22.3 (Tag 0AWK).
- [VDB04] M. Van den Bergh, *Three-dimensional flops and non-commutative rings*, arXiv:math/0207170v1:
  §3.4 and Lemma 3.4.3, pp. 11–12; (3.10), p. 14; (3.11), p. 15.

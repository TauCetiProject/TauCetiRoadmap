# Roadmap: the 2-converse for elliptic curves with rational two-torsion

**Summary.** For an elliptic curve E over ℚ, let s₂(E) be the ℤ₂-corank of its 2^∞-Selmer group, the
Selmer group with the local Kummer condition at every place. It is the rank of E(ℚ) plus the corank
of Sha(E/ℚ)[2^∞]. This roadmap proves the pointwise 2-converse of OpenAI's preprint of 7 October
2026: if E(ℚ) has a point of order two and s₂(E) is 0 or 1, then L(E,s) vanishes to order exactly
s₂(E) at s = 1, E(ℚ) has rank s₂(E), and all of Sha(E/ℚ) is finite. There is no condition on the
reduction of E at 2 or at any other prime. Curves with complex multiplication, with one rational
point of order two or full rational two-torsion, and with any rational isogeny are all included. The
hypothesis is on the corank, not on dim Sel₂: a curve with full rational two-torsion has dim Sel₂ ≥
2 even when s₂ = 0.

Once the analytic order is known to be 0 or 1, the rank and the finiteness of Sha follow from the
theorem of Gross, Zagier and Kolyvagin, so the content is the passage from s₂(E) to the analytic
order. Both cases place E at the vertex x = 0 of a binary cube. For b ≥ 1, a finite set Q of
auxiliary primes and linear forms λ_q : 𝔽₂^b → 𝔽₂, the parameters h_x = ∏_(q∈Q) (q*)^(λ_q(x)), with
q* = (−1/q)q, give quadratic twists E^(h_x). Suppose every vertex x ≠ 0 has the expected analytic
order and a normalized 2-adic valuation bounded by a constant B that does not grow with b. An
interpolation argument in the group ring of 𝔽₂^b then recovers the analytic order at x = 0. In
corank zero the interpolated quantity is the central value, through an integral determinant built
from Kato's zeta elements over the cyclotomic ℤ₂-extension. In corank one it is the 2-adic index of
a Heegner point, through integral Selmer complexes over the ring class fields of a fixed imaginary
quadratic field K with s₂(E/K) = 1 and Kolyvagin's derivative classes.

The cubes are built from coefficient tests. Waldspurger's theorem turns central values of twists
into squared coefficients of a weight 3/2 form. A weighted ternary theta series on the supersingular
points of X₀(N) modulo an auxiliary prime turns the 2-adic indices of genus-character Heegner points
into coefficients of a second weight 3/2 form modulo 2^M. The minimum 2-adic depth of these
coefficients defines binary symbols on squarefree products of primes. They depend only on Frobenius
labels and on quadratic-residue symbols between the primes, and changing one residue symbol
contracts two primes into one. A combinatorial address theorem, proved with the all-minors
matrix-tree theorem over 𝔽₂, adjoins networks of new primes that make the symbols equal to 1 at
every nonzero vertex at once.

In Tau Ceti the roadmap builds on KatoEulerSystems for the zeta elements and the explicit
reciprocity law, on HeegnerPointEulerSystems and GrossZagierAndArithmeticHeights for Heegner points,
derivative classes and the Gross–Zagier formulas, on HalfIntegralWeightModularForms and
MetaplecticAutomorphicForms for the Shimura–Waldspurger theory and the Weil representation, and on
SelmerIwasawaCohomology and ArithmeticGaloisDuality for Selmer groups, Selmer complexes and duality.
It is the case p = 2, with reducible residual representation, of the low-rank p-converse, beside
CMRankZeroConverse (complex multiplication, rank zero, every p), RankOneConverse (ordinary p ≥ 5)
and RankZeroOneBSDPartII (odd Eisenstein p).

Layer 0 fixes Selmer coranks, the three ranks, parameters and filters. Layer 1 constructs quadratic
twists with a nonzero central value or a simple zero and prescribed local behaviour. Layers 2 and 3
are pure algebra and combinatorics: group rings of binary cubes, determinants over discrete
valuation rings, ultrafilter limits, and graph symbols with the address theorem. Layer 4 sets up
what both towers use at 2: the positive complex over ℚ, the integral Kummer condition, Selmer
complexes over finite Artin rings with their duality, and two local models. Layer 5 proves the
cyclotomic missing-vertex theorem. Layers 6 and 7 build the ring-class towers and Kolyvagin's
derivatives at 2 and prove the fixed-K missing-vertex theorem. Layer 8 builds the coefficient
systems and their symbols, and Layer 9 assembles the two cases and the theorem.

## Conventions

**Curves and points.** An elliptic curve over a field F is a `WeierstrassCurve F` with
`WeierstrassCurve.IsElliptic`, and its F-points are `E.toAffine.Point`. A curve E over ℚ has
*rational two-torsion* if some P ∈ E(ℚ) has P ≠ 0 and 2P = 0. Write E[2] for the 𝔽₂[G_ℚ]-module of
two-torsion points over ℚ̄ and F_E = ℚ(E[2]) for the two-division field. With rational two-torsion,
[F_E : ℚ] is 1 or 2: the other two points of order two are the roots of a quadratic factor of the
two-division polynomial. A good odd prime p is *split* if it splits completely in F_E and *simple*
otherwise. Then t_p = dim_𝔽₂ E[2]^(Fr_p) is 2 at split primes and 1 at simple primes, and
a_p(E) is even.

**Ranks.** For an elliptic curve A over ℚ, r(A) = `Module.finrank ℤ A.toAffine.Point`, finite by
Tau Ceti's Mordell–Weil instance `WeierstrassCurve.Affine.moduleFinite_point_of_numberField`. The
analytic rank a(A) is `analyticOrderAt F 1` for any F with
`LSeries.IsContinuationOn ((↑) ∘ A.LFunction) F U` and 1 ∈ U. It is finite and independent of
(F, U) (Tau Ceti `WeierstrassCurve.analyticOrderAt_ne_top_of_isContinuationOn` and
`LSeries.IsContinuationOn.eqOn_of_subset`), and an entire continuation exists by
EllipticCurveModularity R29.6, "Continuation and the functional equation". The root number
ε(A) ∈ {1, −1} is the sign w_A of the functional equation there. For a product of two such
functions, as in L(A,s)L(A′,s), the order at 1 is the sum of the two orders.

**Selmer groups and Sha.** For an elliptic curve A over a number field F, Sel_(2ⁿ)(A/F) is the
2ⁿ-Selmer group with the local Kummer condition at every place, finite and infinite: Tau Ceti's
`WeierstrassCurve.selmerGroup` over the family of completions
`TauCeti.GlobalNumberFields.Place.Completion`. Sel_(2^∞)(A/F) is their direct limit, the subgroup
of H¹(F, A[2^∞]) cut out by the local Kummer images (SelmerIwasawaCohomology §2.12). The
*2^∞-Selmer corank* s₂(A/F) is its ℤ₂-corank, the ℚ₂-dimension of its rationalized Pontryagin dual
(SelmerIwasawaCohomology §2.11), and s₂(A) = s₂(A/ℚ). Sha(A/F) is Tau Ceti's
`WeierstrassCurve.sha`. When Sha(A/ℚ)[2^∞] is finite its ℤ₂-length is written ℓ₂Sha(A). No
finite-level dimension such as dim_𝔽₂ Sel₂ is ever substituted for s₂: a curve with E(ℚ)[2] ≅ (ℤ/2)²
has dim Sel₂ ≥ 2 even when s₂ = 0, and s₂ = 1 does not supply a point of infinite order.

**Twists and parameters.** For d ∈ ℚ^×, A^(d) is the quadratic twist by the squareclass of d, the
model `A.quadraticTwistOf 0 (-d)` with twisting parameter 4d; up to isomorphism it depends only on
dℚ^(×2), and A^(1) ≅ A. For an odd prime p put p* = (−1/p)p, so p* ≡ 1 mod 4. A *parameter* is a
product h of distinct p* over a finite set of odd primes, the empty product h = 1 included.
Nonempty parameters are exactly the odd fundamental discriminants; h = 1 stands for the untwisted
curve, not for a quadratic field. ω(h) is the number of primes dividing h, and

  w(h) = ½ Σ_(p | h) t_p,

so split primes have weight 1 and simple primes weight ½. For a parameter h with Sha(E^(h)/ℚ)[2^∞]
finite, s(h) = ℓ₂Sha(E^(h)). It is defined whenever s₂(E^(h)) = 0, by Layer 0.

**Support and filters.** Fix E of conductor N. A *support* is a finite set S of primes containing
every prime dividing 2N; constructions may enlarge it by finitely many primes, always before the
variable primes are chosen. A *local filter* is a sign σ ∈ {1, −1} together with a unit squareclass
c_p ∈ ℤ_p^×/ℤ_p^(×2) for every p ∈ S. A parameter h prime to S *lies on* the filter if sgn h = σ and
h ∈ c_p ℚ_p^(×2) for every p ∈ S. Filters are imposed on every Fourier index of the forms in Layer
8, not only on squarefree ones. By the coprime twist root-number formula ε(E^(h)) = χ_h(−N) ε(E)
(EffectiveClassNumbers §2.3), the root number is constant on a filter. Variable primes are always
odd, of good reduction and outside S.

**Valuations and normalized values.** Fix a finite extension of ℚ₂ containing every coefficient
field used below; v is its valuation, normalized by v(2) = 1, with v(0) = +∞. Fix a Néron
differential of E and let Ω⁺, Ω⁻ be its real and imaginary periods. For a parameter h on a filter of
sign σ,

  L_*(h) = L(E^(h), 1) · √|h| / Ω^σ.

Changing the differential, the periods or the curve within its ℚ-isogeny class changes v(L_*(h)) by
a constant independent of h.

**Modular parametrization and Heegner points.** π : X₀(N) → E is a fixed nonconstant morphism over ℚ
with π(∞) = O (EllipticCurveModularity R29.5, "The morphism from X₀ at the conductor"). Points of E
made from CM points of X₀(N) use this π and are never translated by a rational point. For a group
whose 2-adic completion modulo torsion is free of rank one, the *index* j(P) of a point P is the
largest j with P ∈ 2^j(·) modulo torsion, and j(P) = +∞ when P is torsion.

**Order of choices.** Constants are fixed in the following order, and each may depend only on what
is fixed before it (compare OAI §2, p. 6):

1. the curve E, the parametrization π and the periods, with the fixed part of the support and its
   local classes;
2. a bound A on ω(k) for the quadratic companions k, which may vary; the sizes of their primes are
   not fixed here;
3. one companion field K = ℚ(√k), before any cube dimension is chosen;
4. the cube dimension b, the networks of primes, the precision M of the coefficients and the
   arithmetic stage.

"Bounded" and "uniform" mean independent of b and of the number and sizes of the auxiliary primes,
unless a layer says otherwise. Prime sizes and stage thresholds may depend on everything in item 4.

**The prime 2.** Galois cohomology over ℚ keeps the real place and its integral terms; over an
imaginary quadratic field there is no real place. Integral statements at 2 are never replaced by
rational ones unless a target says so, and the projectors (1 ± c)/2 are used only after inverting 2.

## Layer 0: Ranks, coranks and parameters

This layer fixes the three ranks of an elliptic curve over ℚ, the relations among them that the
proof uses, and the bookkeeping of parameters, filters and weights shared by all later layers.

### 0.1 The 2^∞-Selmer corank and its finite-level form

For an elliptic curve A over a number field F and n ≥ 0, prove that the map
Sel_(2ⁿ)(A/F) → Sel_(2^∞)(A/F)[2ⁿ] induced by A[2ⁿ] ⊂ A[2^∞] is surjective with kernel
A(F)[2^∞]/2ⁿA(F)[2^∞]. Together with SelmerIwasawaCohomology §2.12a
(`finiteCotype_primaryDecomposition`: Sel_(2^∞)(A/F) ≅ (ℚ₂/ℤ₂)^s ⊕ Φ with Φ finite and s = s₂(A/F))
deduce the finite-level form of the corank: for s ∈ ℕ, s = s₂(A/F) if and only if there is C with

  2^(sn) ≤ #Sel_(2ⁿ)(A/F) ≤ C · 2^(sn)  for every n ≥ 0.

This is `HasTwoInfinitySelmerCorank` in `Suggested.lean`, stated with Tau Ceti's finite-level
`WeierstrassCurve.selmerGroup`; it makes the hypothesis of the headline theorem statable at the pins
without a carrier for Sel_(2^∞). (OAI §2, p. 4, for the definition of s₂.)

A proof route: the kernel and surjectivity come from the long exact sequence of
0 → A[2ⁿ] → A[2^∞] → A[2^∞] → 0, because both Selmer groups are cut out by the vanishing of the
image in H¹(F_v, A) at every place v. Then #Sel_(2ⁿ) = #(A(F)[2^∞]/2ⁿ) · 2^(sn) · #Φ[2ⁿ], and the
first and last factors lie between 1 and #A(F)[2^∞] and #Φ.

Its API is:

- existence and uniqueness of s, so that s₂(A/F) and the predicate determine each other;
- invariance under isomorphism of Weierstrass models over F;
- s₂(A/F) = 0 exactly when the orders #Sel_(2ⁿ)(A/F) are bounded.

**Checks.**

- For A : y² = x³ − x over ℚ, A(ℚ) = A(ℚ)[2] ≅ (ℤ/2)² and Sel₂(A/ℚ) ≅ (ℤ/2)², so
  #Sel_(2ⁿ) = 4 for every n ≥ 1: s₂(A) = 0 with C = 4, although dim Sel₂ = 2.
- The module ℚ₂/ℤ₂ ⊕ ℤ/2 has 2ⁿ⁺¹ elements killed by 2ⁿ for n ≥ 1: corank one with C = 2, while
  its 2-torsion has dimension two. A definition through dim_𝔽₂ M[2] would give 2.

*Needs:* statement: SelmerIwasawaCohomology §§2.11–2.12a; Tau Ceti `WeierstrassCurve.selmerGroup`.
Route: Tau Ceti `WeierstrassCurve.exact_kummerSelmerMap_selmerShaMap` for the finite descent
sequence; Mathlib `Module.finrank`.

### 0.2 Rank, analytic rank and Selmer corank

For every elliptic curve A over ℚ, prove:

1. the sequence 0 → A(ℚ) ⊗ ℚ₂/ℤ₂ → Sel_(2^∞)(A/ℚ) → Sha(A/ℚ)[2^∞] → 0 is exact, so
   s₂(A) = r(A) + corank_ℤ₂ Sha(A/ℚ)[2^∞];
2. if a(A) ∈ {0, 1}, then r(A) = a(A) and all of Sha(A/ℚ) is finite; hence s₂(A) = a(A).

Part 1 is SelmerIwasawaCohomology §2.12 at p = 2. Part 2 is the forward theorem of Gross–Zagier and
Kolyvagin, supplied for every elliptic curve over ℚ with modular comparison data by
ArithmeticStatisticsPartVI, "Heegner logarithm and low rank"; EllipticCurveModularity R29.3–R29.6
supply the comparison data. In finite-level form, part 1 says s₂(A) = r(A) + c where
#Sha(A/ℚ)[2ⁿ] lies between 2^(cn) and a constant times 2^(cn); this is
`hasTwoInfinitySelmerCorank_iff` in `Suggested.lean`. (OAI Lemma 2.1, p. 4.)

**Checks.**

- s₂(A) = 1 allows r(A) = 0 with Sha(A/ℚ)[2^∞] ⊇ ℚ₂/ℤ₂. A point of infinite order is obtained only
  through part 2, after a(A) = 1 has been proved.

*Needs:* statement: §0.1; SelmerIwasawaCohomology §§2.11–2.12; Tau Ceti `WeierstrassCurve.sha`.
Route: ArithmeticStatisticsPartVI, "Heegner logarithm and low rank" and "Modular comparison data
and twists"; EllipticCurveModularity R29.3–R29.6.

### 0.3 Parity

For every elliptic curve A over ℚ, (−1)^(s₂(A)) = ε(A). This is consumed from
ArithmeticStatisticsPartVI, "Elliptic p-parity", at p = 2, where it is Monsky's theorem for the
modular curve. (OAI Lemma 2.2, p. 5; Monsky 1996; Dokchitser–Dokchitser 2010, Theorems 1.4 and
4.19.)

**Checks.**

- The quadratic twist of y² = x³ − x by d is y² = x³ − d²x, the congruent-number curve for n = |d|.
  For d = 5 the root number is −1 (§0.6), so s₂ is odd; for d = −3 it is +1 and s₂ is even. This
  agrees with SelmerIwasawaCohomology §4.29 for n ≡ 5 and n ≡ 3 modulo 8.

*Needs:* statement: §0.1; EllipticCurveModularity R29.6 for ε(A). Route: ArithmeticStatisticsPartVI,
"Elliptic p-parity".

### 0.4 Isogeny invariance

Let φ : A → A′ be a nonzero isogeny over ℚ of elliptic curves, of any degree, 2-power degrees
included. Prove a(A) = a(A′), r(A) = r(A′), s₂(A) = s₂(A′), and that Sha(A/ℚ) is finite exactly when
Sha(A′/ℚ) is. (OAI Lemma 2.2, p. 5, and Lemma 9.2, p. 76.)

A proof route: a is EllipticCurveModularity R29.3, "Attachment and uniqueness across levels", and
R29.4: ℚ-isogenous curves have the same attached newform, hence the same Dirichlet coefficients and
the same continuations. For r and s₂, φ and its dual compose to multiplication by deg φ in both
orders; these maps respect the local Kummer images, so on A(ℚ) ⊗ ℚ and on the rationalized Tate
modules of Sel_(2^∞) they are mutually inverse up to a nonzero scalar. Finiteness of Sha is Tau Ceti
`TauCeti.Isogeny.Hom.finite_sha_iff`.

**Checks.**

- The statement concerns ranks and coranks, not orders: the 5-isogenous curves 11a1 and 11a2 have
  E(ℚ)_tors ≅ ℤ/5 and E(ℚ)_tors = 0.

*Needs:* statement: §§0.1, 0.2. Route: EllipticCurves Layers 1–2 for isogenies, their duals and Tate
modules; EllipticCurveModularity R29.3–R29.4; Tau Ceti `TauCeti.Isogeny.Hom.finite_sha_iff`.

### 0.5 The quadratic corank identity

Let A be an elliptic curve over ℚ and K = ℚ(√k) a quadratic field. Prove

  s₂(A/K) = s₂(A) + s₂(A^(k)).

Identify A^(k) with A over K and let c generate Gal(K/ℚ). Restriction from the two Selmer groups
over ℚ to Sel_(2^∞)(A/K), and the maps the other way given by corestriction composed with 1 + c and
1 − c, have composites equal to multiplication by 2 up to finite kernels and cokernels. They respect
the local Kummer images at every place, so after rationalization they give the identity of coranks.
No integral decomposition of the Selmer groups is claimed; for odd p the corresponding identity is
SelmerIwasawaCohomology §4.28. When A has complex multiplication by an order in K, A^(k) is
isogenous to A over ℚ and the identity reads s₂(A/K) = 2s₂(A); CMRankZeroConverse §4.3 proves this
doubling for every p. This is `hasTwoInfinitySelmerCorank_baseChange` in `Suggested.lean`. (OAI
Lemma 2.2, p. 5, and Lemma 9.2, p. 76.)

**Checks.**

- The twist of A : y² = x³ − x by k = −1 is isomorphic to A (x ↦ −x), so s₂(A/ℚ(i)) = 2s₂(A) = 0.
- P = (i, 1 − i) lies on y² = x³ − x over ℚ(i) and 2P = (0, 0), so A(ℚ(i)) has a point of order four
  that A(ℚ) lacks, while s₂(A/ℚ(i)) = 0. The identity is about coranks, not torsion or dim Sel₂.

*Needs:* statement: §0.1. Route: SelmerIwasawaCohomology §§2.12 and 4.26; Tau Ceti
`WeierstrassCurve.quadraticTwistOf` and its base-change comparison
`WeierstrassCurve.exists_smul_quadraticTwist_baseChange_eq`.

### 0.6 Parameters, filters and root numbers

Define parameters, ω(h), the Kronecker character χ_h of ℚ(√h) (χ₁ trivial), supports and local
filters as in the Conventions, with the following API:

- h ↦ ℚ(√h) is a bijection from parameters h ≠ 1 to quadratic fields of odd discriminant, and
  the product of two coprime parameters is a parameter;
- for a parameter h prime to N, ε(E^(h)) = χ_h(−N) ε(E) (EffectiveClassNumbers §2.3), so the root
  number is constant on a filter;
- parameters are ≡ 1 mod 4, so a filter contains parameters only if its class at 2 is 1 or 5 modulo
  8; for every such filter, every finite set of excluded primes and every bound X, some parameter on
  the filter avoids the excluded primes and has |h| > X.

(OAI §2, pp. 5–6.)

**Checks.**

- 3* = −3, 5* = 5, 7* = −7, and (−3)·5 = −15 ≡ 1 mod 4 is a fundamental discriminant.
- For E : y² = x³ − x (N = 32, ε(E) = +1), χ₅(−32) = −1 and χ₋₃(−32) = +1, so E^(5) and E^(−3)
  have root numbers −1 and +1. These are the congruent-number curves n = 5 and n = 3.
- h = 1 is a parameter but not a field discriminant; the bijection excludes it.

*Needs:* statement: Mathlib `Int.IsFundamentalDiscr`; Tau Ceti
`TauCeti.Multiquadratic.fundamentalDiscriminantChar`. Route: EffectiveClassNumbers §2.3;
ArithmeticStatisticsPartI §0.6, "Squarefree integers in residue classes".

### 0.7 Two-torsion weights and Sha lengths

Define t_p, w(h) and s(h) as in the Conventions, with the following API:

- if E(ℚ) has a point of order two, t_p ∈ {1, 2} for every good odd prime p, and t_p = 2 exactly
  when p is split; so w(h) − ½ω(h) is half the number of split primes dividing h;
- w is additive on coprime parameters;
- the parity of 2w(h), which is the parity of the number of simple primes dividing h, is constant on
  every filter;
- if s₂(E^(h)) = 0, then Sha(E^(h)/ℚ)[2^∞] is finite (§0.2 and SelmerIwasawaCohomology §2.12a), so
  s(h) is defined.

For the parity statement, every prime ramified in F_E divides 2N and so lies in the support. A prime
p dividing h is simple exactly when χ_(F_E)(p) = −1, so (−1)^(2w(h)) = χ_(F_E)(|h|). This character
is periodic modulo |disc F_E|, so its value is fixed by the sign of h and its classes at the primes
dividing disc F_E. (OAI §2, p. 5, and §7, p. 53.)

**Checks.**

- For E : y² = x³ − x, F_E = ℚ and w(h) = ω(h) for every parameter.
- For E : y² = x³ + x, F_E = ℚ(i), so t_p = 2 exactly when p ≡ 1 mod 4: w(5) = 1, w(−3) = ½ and
  w(−15) = 3/2.

*Needs:* statement: §§0.2, 0.6; SelmerIwasawaCohomology §2.12a. Route: Mathlib's quadratic
reciprocity for Jacobi symbols (`jacobiSym.quadratic_reciprocity`).

### Dependencies

SelmerIwasawaCohomology §§2.11–2.12a supplies coranks, the p^∞ Selmer carrier and the structure of
cofinitely generated 2-primary groups; ArithmeticStatisticsPartVI supplies the forward low-rank
theorem and 2-parity; EllipticCurveModularity supplies continuation, root numbers and isogeny
invariance of L(E,s); EffectiveClassNumbers §2.3 supplies the root numbers of coprime twists. The
finite-level corank of §0.1 and the dyadic quadratic identity of §0.5 are built here.

## Layer 1: Central values of quadratic twists

This layer supplies the auxiliary quadratic twists: nonnegativity of quadratic-twist central values,
a first moment of those values over one residue class with a divisor condition, nonvanishing twists
in every nonempty filter for either root number, and nonvanishing twists whose number of prime
factors is bounded by an absolute constant. Here A is any elliptic curve over ℚ, of conductor N_A
and newform f_A (EllipticCurveModularity R29.5), and supports, local filters and parameters for A
are defined as in Conventions with A in place of E.

### 1.1 Nonnegativity of central values of quadratic twists

Let f be a normalized cuspidal newform of weight two, level N_f and trivial character, and let d be
a fundamental discriminant with gcd(d, N_f) = 1. Write χ_d for
`TauCeti.Multiquadratic.fundamentalDiscriminantChar` at d, so that f ⊗ χ_d is the newform of level
N_f d² with coefficients χ_d(n)a_n(f), and L(s, f ⊗ χ_d) = Σ_(n≥1) χ_d(n)a_n(f)n^(−1/2−s) in the
unitary normalization, continued to an entire function. Prove L(1/2, f ⊗ χ_d) ≥ 0. For f = f_A this
reads L(A^(d), 1) ≥ 0. The completed L-function and every partial L-function with finitely many
Euler factors removed have the same sign at the centre, because every local factor at s = 1/2 is a
positive real number. (Lapid–Rallis 2003, Theorem 1 at n = 2, p. 891, and p. 892, where for n = 2
symplectic means trivial central character; the GL₂ case is due to Guo 1996. OAI uses it in the
proof of Propositions 6.1–6.2, p. 52.)

A proof route: the case n = 2 of Lapid–Rallis §2, pp. 894–900. Let π be the cuspidal automorphic
representation of GL₂(𝔸) generated by f ⊗ χ_d. Its central character is χ_d² = 1. Form the
Eisenstein series E(φ, s) on Sp₄ induced from π ⊗ |det|^s on the Siegel parabolic; along Sp₄ → SO(5)
this parabolic is the one with Levi GL₁ × SO(3), so Shahidi's normalization is
AutomorphicSpectralTheory §2.8 with a = 1, τ = 1, σ = π and ρ = Sym². The global intertwining
operator is M(s) = m(s)R(s) with m(s) = Λ(s, π)ξ(2s)/(ε(s, π)Λ(1 + s, π)ξ(1 + 2s)), Λ the completed
standard L-function and ξ the completed Riemann zeta function. Its residue at s = 1/2 is m₋₁ =
Λ(1/2, π)/(2ε(1/2, π)Λ(3/2, π)ξ(2)). The residue E₋₁(φ) is square-integrable
(AutomorphicSpectralTheory §2.6), and taking residues in the Maass–Selberg relations
(AutomorphicSpectralTheory §3.5) gives ‖E₋₁(φ)‖² = c·m₋₁·(B(1/2)φ, φ) with c > 0, where B(s) is R(s)
composed with the identification of π with its contragredient. The local input is owned here:
Lapid–Rallis Lemmas 1–3 at n = 2 (pp. 898–900). Every local R_v(s) is holomorphic and nonzero on Re
s ≥ 1/2; B_v(0) is a Hermitian involution with a nonzero +1-eigenspace; and a semi-definite form
(B_v(1/2)φ_v, φ_v) has the sign of the form at s = 0, hence is positive semi-definite, and it equals
1 on normalized spherical vectors. The global identity makes each local form semi-definite, so m₋₁
≥ 0. If Λ(1/2, π) ≠ 0, the functional equation gives ε(1/2, π) = 1 and Λ(3/2, π) > 0, since its
Euler product converges absolutely with positive factors; so Λ(1/2, π) > 0.

**Checks.**

- For the curve 11a1, y² + y = x³ − x² − 10x − 20, with ε = +1, and d = −7, the twisted root number
  is χ_(−7)(−11)·ε = sgn(−7)·(−7/11) = −1, so L(A^(−7), 1) = 0: the inequality is not strict in
  general.
- For 11a1 at p = 3, a₃ = −1. The Euler factor at the centre is (1 − a₃χ_d(3)/3 + 1/3)^(−1), equal
  to 3/5 when χ_d(3) = 1 and to 1 when χ_d(3) = −1; both are positive, as the comparison of finite,
  partial and completed values needs.

*Needs:* statement: ModularForms Layers 4, 5 and 9 (primitive twists); EffectiveClassNumbers §2.3
(coprime twist level and coefficients); GL2AutomorphicRepresentationsAndTransfer R16.5.3 (classical
and unitary normalization); Mathlib `Int.IsFundamentalDiscr`; Tau Ceti
`TauCeti.Multiquadratic.fundamentalDiscriminantChar`; route: AutomorphicSpectralTheory §§1.2,
2.4–2.6, 2.8 and 3.5; AutomorphicLFunctionsAndLocalFactors AL.2.4.1 (completed standard L-function
and its functional equation) and AL.3.6.1 (absolute convergence on Re s > 1);
GL2AutomorphicRepresentationsAndTransfer R16.2.1 and R16.3.1 (local components).

### 1.2 The first moment of twisted central values in a progression

Let H ≥ 1 with 8N_A | H, let a be an integer prime to H, let σ ∈ {1, −1} with σa ≡ 1 mod 4, and let
Φ : ℝ → ℝ be smooth, nonnegative, not identically zero, with support in the open interval (1, 2).
For squarefree n ≡ a mod H the integer σn is a parameter prime to H, and the root number ε(A^(σn)) =
χ_(σa)(−N_A)ε(A) does not depend on n (EffectiveClassNumbers §2.3); assume it is +1. For squarefree
b ≥ 1 prime to H and X ≥ 1 put

  S_b(X) = Σ_(n squarefree, n ≡ a mod H, b | n) L(A^(σn), 1)·Φ(n/X).

Prove that there are absolute constants η > 0 and B > 0, independent of A, H, a, σ, Φ, b and X, such
that

  S_b(X) = c·X·∏_(p | b) β_p + O(b^B X^(1−η)),

where the implied constant depends only on (A, H, a, σ, Φ). Here, for p ∤ H, with N_p = (p + 1)² −
a_p(A)² = #A(𝔽_p)·(2p + 2 − #A(𝔽_p)),

  β_p = N_p/(N_p + p²(p + 1)),

so 0 < β_p < 1 and |β_p − 1/p| ≤ C₀/p² with C₀ absolute. The constant is

  c = (2/H)·(∫Φ)·∏_(p | H) L_p(A^(σa), 1)·𝓛_H > 0,

with L_p(A^(σa), 1) the local Euler factor at s = 1 and 𝓛_H = L^(H)(1, Sym² f_A)·∏_(p ∤ H) (1 −
1/p)(1/p + p(p + 1)/N_p)·L_p(1, Sym² f_A)^(−1); the last product converges absolutely with positive
factors, and L^(H)(1, Sym² f_A) > 0. (OAI Lemma 6.3, first assertion, p. 48; proof pp. 48–52.)

A proof route: OAI pp. 48–52. With λ(u) = a_u(A)u^(−1/2) and V(y) = (2πi)^(−1)∫\_(2) e^(z²)Γ(1 +
z)y^(−z)dz/z, the functional equation of A^(σn), of conductor N_A n² and sign +1, gives the
approximate functional equation L(A^(σn), 1) = 2Σ_(u≥1) λ(u)χ_(σn)(u)u^(−1/2)V(2πu/(√N_A·n))
(EffectiveClassNumbers §2.3; EllipticCurveModularity R29.6). Heath-Brown's quadratic large sieve, in
its squarefree form and its square-pair corollary (AnalyticNumberTheoryPartII §5.29), applied to
both pieces gives the second-moment bound Σ_(t ≤ Z) |L(1/2 + δ + iτ, f_A ⊗ χ_(σt))|² ≪ Z^(1+ρ)(1 +
|τ|)^(C_ρ) over squarefree t prime to 2N_A. Expanding μ²(n) and keeping square divisors d² with d ≤
Y = X^δ′ costs O(X^(1+ρ)/Y). Poisson summation in the residue class (Mathlib
`SchwartzMap.tsum_eq_tsum_fourier`), with the quadratic Gauss sums (Mathlib `gaussSum`,
`jacobiSym.quadratic_reciprocity`) evaluated as in OAI p. 51, separates the zero frequency. There
only square moduli occur, Σ_(r≥0) λ(p^(2r))x^r = (1 + x)/((1 − α_p²x)(1 − α_p^(−2)x)) with |α_p| = 1
(EllipticCurves Layer 3, the Hasse bound), and the main term factors through L(1 + 2z, Sym² f_A)
(GL2AutomorphicRepresentationsAndTransfer R17.4.13, including CM forms). Shift to Re z = −1/16 using
polynomial strip bounds (ZerosOfLFunctions §§3.2–3.4). Positivity of the residue uses L(1, Sym²
f_A) > 0: the Rankin–Selberg function L(s, π × π̃) = ζ(s)L(s, Sym² f_A) has a simple pole at s = 1
with positive residue (AutomorphicLFunctionsAndLocalFactors AL.3.6.1, AL.3.6.3). Summing the
residues over d produces c and β_p. The nonzero frequencies are Dirichlet series L(s, f_A ⊗
ξ_prim)·C(s) with C holomorphic on Re s > 1/2 and bounded polynomially in J|ν| with an absolute
exponent; convexity for L(s, f_A ⊗ ξ_prim) (AutomorphicLFunctionsAndLocalFactors AL.3.9.4;
ZerosOfLFunctions §3.4) and a shift to Re s = −1/4 give O(J^(B₃)X^(7/8)). Choosing Y and ρ as in OAI
p. 52 gives η and B; they are absolute because every loss is a power of b or X whose exponent does
not depend on A, H or Φ.

**Checks.**

- For 11a1, a₃ = −1 gives N₃ = 15 and β₃ = 15/51 = 5/17, and a₅ = 1 gives N₅ = 35 and β₅ = 7/37;
  both lie in (0, 1) near 1/p.
- At a supersingular prime, a_p = 0 gives β_p = (p + 1)/(p² + p + 1), which is 6/31 at p = 5. The
  density of squarefree n divisible by p, 1/(p + 1) = 1/6, is a different number: β_p weights by
  central values.
- Expanding Σ_r λ(p^(2r))p^(−r) with |α_p| = 1 reproduces the closed form p(p + 1)/N_p; at p = 5,
  a₅ = 1 both equal 6/7.

*Needs:* statement: EffectiveClassNumbers §2.3; EllipticCurveModularity R29.5–R29.6; EllipticCurves
Layer 3; route: AnalyticNumberTheoryPartII §5.29; GL2AutomorphicRepresentationsAndTransfer R17.4.13;
AutomorphicLFunctionsAndLocalFactors AL.3.6.1, AL.3.6.3 and AL.3.9.4; ZerosOfLFunctions §§3.2–3.4;
Mathlib `SchwartzMap.tsum_eq_tsum_fourier`, `mellinInv_mellin_eq`, `gaussSum`,
`jacobiSym.quadratic_reciprocity`, `PhragmenLindelof.vertical_strip`.

### 1.3 Twists with nonzero value or simple zero on a local filter

Let S_A be a support for A, (σ, (c_p)\_(p ∈ S_A)) a local filter on which some parameter lies, and T
a finite set of primes. The root number ε(A^(d)) = χ_d(−N_A)ε(A) is the same for every parameter d
on the filter (EffectiveClassNumbers §2.3); call it the root number ε of the filter. Prove: if ε =
+1 there are infinitely many parameters d on the filter, prime to T, with L(A^(d), 1) ≠ 0; if ε = −1
there are infinitely many with ord_(s=1) L(A^(d), s) = 1. (OAI Proposition 6.1, p. 48.)

A proof route: RankOneConverse §4.1 supplies the two branches, and this item applies them after its
own choice of D₀, which may have either sign. The filter together with coprimality to T is a union
of reduced residue classes modulo 8∏p, the product over the odd primes of S_A ∪ T; squarefree
integers in such a class give a parameter D₀ on the filter prime to T (ArithmeticStatisticsPartI
§0.6, "Squarefree integers in residue classes"). Let g be the newform of f_A ⊗ χ_(D₀). It has weight
two, trivial character, level N_A D₀² and root number ε(g) = ε. Apply RankOneConverse §4.1 to g with
S₀ = S_A ∪ T ∪ {p | D₀}: the value branch if ε = +1, the derivative branch if ε = −1. In both
branches the returned fundamental discriminant δ is positive (ε(g)δ > 0, resp. ε(g)δ < 0) and every
prime of S₀ splits in ℚ(√δ). So δ ≡ 1 mod 8, δ is prime to D₀ and to S_A ∪ T, and δ ∈ ℚ_p^(×2) for p
∈ S_A. Hence d = D₀δ is a parameter with sgn d = σ and d ∈ c_pℚ_p^(×2) for every p ∈ S_A, prime to
T. The primitive twist of g by δ has coefficient χ_(D₀δ)(q)a_q(A) at good q, so it is the newform of
A^(d) (ModularForms Layer 5), and L(A^(d), s) is its L-function. Distinct δ give distinct d.

**Checks.**

- For 11a1, with ε(A) = +1 and S_A = {2, 11}, the filter σ = −1, c₂ = 5 mod 8, c₁₁ a nonsquare has
  root number sgn(d)(d/11) = (−1)(−1) = +1. Take D₀ = −3 on it and δ = 97: δ is prime, δ ≡ 1 mod 8,
  and 97 is a square modulo 3 and modulo 11. Then D₀δ = −291 ≡ 5 mod 8 and (−291/11) = −1, so −291
  lies on the same filter. This checks the sign and squareclass bookkeeping only.
- The filter σ = −1, c₂ = 1, c₁₁ a square, containing d = −7, has root number −1, so the derivative
  branch applies and again δ > 0. The value branch would return δ < 0, and D₀δ would change sign and
  leave the filter.

*Needs:* statement: EffectiveClassNumbers §2.3; Conventions; route: RankOneConverse §4.1
(`IsPrimitiveQuadraticTwist` and both branches); ModularForms Layers 4, 5 and 9;
ArithmeticStatisticsPartI §0.6; Mathlib `Int.IsFundamentalDiscr`.

### 1.4 Nonvanishing twists with boundedly many prime factors

Prove that there is an absolute integer A₀ with the following property. Let A, S_A and a local
filter on S_A be as in 1.3, with root number +1, and let Y ≥ 1. Then there are infinitely many
parameters d on the filter with L(A^(d), 1) ≠ 0, ω(d) ≤ A₀ and every prime factor of d larger than
Y. The integer A₀ does not depend on A, S_A, the filter or Y; only the size of d does. With η and B
the absolute constants of 1.2, A₀ = ⌊6(B + 1)/η⌋ works. Layer 9 applies this to curves E^(h) that
vary with h, which is why A₀ must not depend on the curve. (OAI Proposition 6.2, p. 48; proof pp.
52–53.)

A proof route: OAI pp. 52–53; Hoffstein–Luo 1997 §2 used the same method. Let H = lcm(8N_A, ∏p) over
the odd primes p of S_A and the odd primes p ≤ Y, and choose by the Chinese remainder theorem a
class a mod H, prime to H, with σa ∈ c_pℤ_p^(×2) for p ∈ S_A. Since the filter contains a parameter,
c₂ is the class of 1 or 5, so σa ≡ 1 mod 4, and the root number in 1.2 is +1. The weights a_n =
μ²(n)·1_(n ≡ a mod H)·L(A^(σn), 1)·Φ(n/X) are nonnegative by 1.1. Sift by the primes p ∤ H. By 1.2
the sieve density is β_p = 1/p + O(p^(−2)), which with Mertens' product (AnalyticNumberTheoryPartI
§0.26) gives the dimension-one condition ∏\_(w ≤ p < v, p ∤ H)(1 − β_p)^(−1) ≤ (log v/log w)(1 +
K/log w), with K depending on A and H. The remainders satisfy |r_b| ≪ b^B X^(1−η). Take θ = η/(2(B +
1)), level D = X^θ and z = D^(1/3). The lower bound of the Rosser–Iwaniec linear sieve
(SieveMethodsAndPrimePatterns §5.2), with f(3) = 2e^γ log 2/3 > 0, and Σ_(b<D)|r_b| ≪ X^(1−η/2) give
a positive sifted sum for X large. A surviving n has a_n > 0, is squarefree, is prime to H, and has
every prime factor at least z = X^(θ/3) > Y. Since n < 2X, SieveMethodsAndPrimePatterns §5.1 gives
ω(n) ≤ ⌊3/θ⌋ for X large. Put d = σn; letting X grow gives infinitely many d.

**Checks.**

- The lower linear sieve needs sifting level s = log D/log z > 2: f(2) = 0 gives no positive lower
  bound, while f(3) = 2e^γ log 2/3 ≈ 0.823 > 0.
- With prime factors at least X^(θ/3) and n < 2X, the count is at most ⌊3/θ⌋ once 2X <
  X^((⌊3/θ⌋+1)θ/3), which holds for X large because (⌊3/θ⌋ + 1)θ/3 > 1.

*Needs:* statement: the setting of 1.3; route: §§1.1, 1.2; SieveMethodsAndPrimePatterns §§5.1–5.2
(roughness and multiplicity; the Rosser–Iwaniec lower bound); AnalyticNumberTheoryPartI §0.26;
Mathlib `Nat.IsAtMostAlmostPrime`.

### Dependencies

Layer 1 uses only Conventions and outside suppliers. RankOneConverse §4.1 supplies both nonvanishing
branches for 1.3. AutomorphicSpectralTheory §§1.2, 2.4–2.6, 2.8 and 3.5 carry the Eisenstein-series
route of 1.1. AnalyticNumberTheoryPartII §5.29, GL2AutomorphicRepresentationsAndTransfer R17.4.13,
AutomorphicLFunctionsAndLocalFactors AL.3.6 and AL.3.9.4, ZerosOfLFunctions §§3.2–3.4 and
EffectiveClassNumbers §2.3 supply the moment 1.2. SieveMethodsAndPrimePatterns §§5.1–5.2 and
AnalyticNumberTheoryPartI §0.26 supply the sieve of 1.4.

## Layer 2: Group rings of binary cubes and determinant algebra

This layer is the pure algebra of the proof, stated in the generality its uses need and with no
arithmetic input. It builds the group rings of the binary cube 𝔽₂^b over Λ = ℤ₂⟦t⟧ and its
completed localization 𝒪, the binary-congruence count, finite models and ultrafilter limits of
based complexes, and the class-dual determinant coordinates over discrete valuation rings with
their switch, minor, specialization and clearing estimates.

### 2.1 Binary cubes and their group rings

Let Λ = ℤ₂⟦t⟧ (Mathlib `PowerSeries` over `PadicInt`), with evaluation at t = 0 the constant
coefficient Λ → ℤ₂, extended to Λ[1/2] → ℚ₂ and written f ↦ f(0). Let 𝒪 be the ring 𝒪_ℰ of
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.1 (`OE`) for k = 𝔽₂, with 𝔖 = W(𝔽₂)⟦u⟧
identified with Λ through Mathlib's `WittVector.equiv` and u = t: the 2-adic completion of Λ[1/t],
a complete discrete valuation ring with uniformizer 2 and residue field Ω = 𝔽₂((t)). Write v_𝒪 for
its valuation, v_𝒪(2) = 1, and v for the 2-adic valuation of ℚ₂. For b ≥ 0 the binary cube is
G = 𝔽₂^b; for a commutative ring R its group ring R[G] is Mathlib's `MonoidAlgebra R G`, with G
written multiplicatively. The rings used are ℤ₂, ℤ/2^M, Λ, Λ[1/2], 𝒪, 𝒪[1/2] = Frac 𝒪 and
Λ_i = Λ/(2^i, t^i). A vertex x ∈ 𝔽₂^b indexes the character ψ_x : G → R^×, g ↦ (−1)^(x·g), where
x·g = Σ_k x_k g_k ∈ 𝔽₂, and the coordinate of z ∈ R[G] at x is

  z_x = Σ_(g∈G) z(g)·(−1)^(x·g),

Tau Ceti's `MonoidHom.charEval` at ψ_x. The vertex x = 0 gives the augmentation, and for
u ∈ Λ[1/2][G] the central value of its x-coordinate is u_x(0). A linear form λ : 𝔽₂^b → 𝔽₂ has the
inertia bit g_λ ∈ G with λ(x) = x·g_λ for every x, so ψ_x(g_λ) = (−1)^(λ(x)). For a ∈ 𝒪 and n ∈ ℤ,
[tⁿ]a ∈ ℤ₂ is the n-th coefficient of the expansion below. (OAI §3.1, p. 7; §5, p. 29; §5.4,
pp. 42–43; Lemma 5.12, p. 43.)

Its API is:

- z ↦ z_x is a ring homomorphism R[G] → R, with ([g])_x = (−1)^(x·g) and z_0 the augmentation
  (Tau Ceti `MonoidAlgebra.charEval_one_apply`); coordinates commute with every ring homomorphism
  R → R′ applied to coefficients (reduction modulo 2^M, evaluation at t = 0 on Λ[1/2][G]) and with
  every ℤ-linear map applied to coefficients, such as [tⁿ] on 𝒪[G].
- z_x ≡ z_0 mod 2R for every x.
- Fourier inversion: if 2 is invertible in R, then z(g) = 2^(−b) Σ_x (−1)^(x·g) z_x, so
  z ↦ (z_x)_x is a ring isomorphism R[G] → R^(𝔽₂^b), with idempotents
  e_x = 2^(−b) Σ_g (−1)^(x·g)[g]. If 2 is a non-zero-divisor in R, z ↦ (z_x)_x is injective.
- Laurent description: 𝒪/2^M 𝒪 ≅ (ℤ/2^M)((t)) for every M ≥ 1, compatibly in M. Every a ∈ 𝒪 has a
  unique expansion Σ_(n∈ℤ) a_n tⁿ with a_n ∈ ℤ₂ and v(a_n) → ∞ as n → −∞; v_𝒪(a) = min_n v(a_n),
  and the coefficient of t^k in ac is the 2-adically convergent sum Σ_n a_n c_(k−n).
- The completed localization: Λ_(2) (Mathlib `Localization.AtPrime` at (2)) is a discrete valuation
  ring (Tau Ceti `IsLocalization.AtPrime.isDiscreteValuationRing_of_height_eq_one` with
  `PowerSeries.height_eq_one_iff_of_isDiscreteValuationRing`), Λ[1/t] ⊂ Λ_(2) ⊂ 𝒪, and the 2-adic
  completion of Λ_(2) is 𝒪. An s ∈ Λ ∖ 2Λ is s = t^d w + 2y with w ∈ Λ^× and d = ord_t(s mod 2), and
  its inverse modulo 2^M is t^(−d) w^(−1) Σ_(j<M) (−2y t^(−d) w^(−1))^j.
- On Λ[1/2] the valuation v_𝒪 is the Gauss valuation, the least valuation of a coefficient. Hence
  𝒪 ∩ Λ[1/2] = Λ inside 𝒪[1/2], and an element of Λ[1/2] with v_𝒪 ≥ −c has all its coefficients in
  2^(−c)ℤ₂.
- t is a unit of 𝒪, so evaluation at t = 0 is defined on Λ[1/2] and on no subring of 𝒪 containing
  t^(−1).
- 𝒪[G], Λ[G] and ℤ₂[G] are local rings; an element is a unit exactly when its augmentation is, and
  an element of 𝒪[G] is a unit exactly when its augmentation is nonzero modulo 2 (Tau Ceti
  `TauCeti.MonoidAlgebra.isLocalRing_of_isPGroup`,
  `TauCeti.MonoidAlgebra.isLocalHom_lift_one_of_isPGroup`).
- λ ↦ g_λ is a group isomorphism from the linear forms to G, and ψ_x is trivial on the subgroup
  generated by g_(λ_1), …, g_(λ_m) exactly when λ_1(x) = … = λ_m(x) = 0.

**Checks.**

- For b = 1 and G = {1, g}, z = α + β[g] ∈ ℤ₂[G] has z_0 = α + β and z_1 = α − β. So
  z ↦ (z_0, z_1) maps ℤ₂[G] onto {(a, c) : a ≡ c mod 2}, of index two; after inverting 2 it is
  onto, with idempotents (1 ± [g])/2.
- (2 + t)^(−1) ∈ 𝒪 has expansion Σ_(j≥0) (−2)^j t^(−j−1), with infinitely many negative terms and
  constant coefficient 0, not the value 1/2 of 1/(2 + t) at t = 0.
- 𝒪/2𝒪 = 𝔽₂((t)) is a field, while the (2, t)-adic completion of Λ is Λ itself, in which t is not a
  unit: 𝒪 is not a completion of Λ at its maximal ideal.

*Needs:* statement: FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.1 (`OE`); Mathlib
`PowerSeries`, `PadicInt`, `WittVector.equiv`, `MonoidAlgebra`, `LaurentSeries`,
`Localization.AtPrime`, `AdicCompletion`; Tau Ceti `MonoidHom.charEval`. Route: Tau Ceti
`IsLocalization.AtPrime.isDiscreteValuationRing_of_height_eq_one`,
`PowerSeries.height_eq_one_iff_of_isDiscreteValuationRing`,
`TauCeti.MonoidAlgebra.isLocalRing_of_isPGroup`,
`TauCeti.MonoidAlgebra.isLocalHom_lift_one_of_isPGroup`; Mathlib `AddChar.sum_eq_ite` for
orthogonality.

### 2.2 Integrality from the Fourier coordinates

Let R ⊆ S be commutative rings such that 2 is a non-zero-divisor in S and S ∩ R[1/2] = R inside
S[1/2]. Let G = 𝔽₂^b, let u ∈ S[1/2][G] have u_x ∈ R[1/2] for every x ∈ 𝔽₂^b, and let C ∈ ℕ with
2^C u ∈ S[G]. Prove 2^C u ∈ R[G]. The case used is R = Λ, S = 𝒪 (§2.1): if u ∈ 𝒪[1/2][G] has every
coordinate in Λ[1/2] and 2^C u ∈ 𝒪[G], then 2^C u ∈ Λ[G], with the same C for every b.
(OAI Lemma 3.3, p. 7.)

A proof route: Fourier inversion (§2.1) gives u(g) = 2^(−b) Σ_x (−1)^(x·g) u_x ∈ R[1/2], while
2^C u(g) ∈ S, so 2^C u(g) ∈ S ∩ R[1/2] = R. The denominator 2^b is absorbed by R[1/2] and costs
nothing in C.

**Checks.**

- u = 2^(−b) Σ_g [g] has u_0 = 1 and u_x = 0 for x ≠ 0, all in Λ, but u ∉ 𝒪[G]: integral
  coordinates do not give integral coefficients. The lemma applies with C = b and no smaller C, and
  gives 2^b u = Σ_g [g] ∈ Λ[G].
- u = t^(−1)·[1] lies in 𝒪[G] but not in Λ[G]; its coordinates t^(−1) are not in Λ[1/2], so the
  hypothesis on the coordinates cannot be dropped.

*Needs:* statement and route: §2.1.

### 2.3 Binary congruences and prescribed bits

Let G = 𝔽₂^b, r ≥ 1, M ≥ 1 and z_1, …, z_r ∈ ℤ₂[G]. If

  b > r(2^(M−1) − 1),

prove that some vertex x ≠ 0 satisfies (z_k)_x ≡ (z_k)_0 mod 2^M for k = 1, …, r. The threshold
depends only on r and M, not on the coefficients; in particular b > r(2^M − 1) suffices. Deduce
the form with prescribed Laurent bits: for a_1, …, a_r ∈ 𝒪[G] and n_1, …, n_r ∈ ℤ, under the same
bound some x ≠ 0 has [t^(n_k)] (a_k)_x ≡ [t^(n_k)] (a_k)_0 mod 2^M for every k, with no condition
on the degrees n_k. (OAI Lemma 3.4, p. 8, and Lemma 5.16, p. 46.)

A proof route: expanding (−1)^(x_i) = 1 − 2x_i gives
z_x = a_∅ + Σ_(I≠∅) 2^|I| a_I x_I with a_I ∈ ℤ₂ and x_I = ∏_(i∈I) x_i. The j-th binary digit of
a ∈ ℤ₂ is the coefficient of Y^(2^j) in (1 + Y)^a ∈ 𝔽₂⟦Y⟧ (Lucas, Mathlib `Choose.lucas_theorem`,
applied modulo 2^M). On the cube the monomial x_I contributes the factor
1 + x_I((1 + Y^(2^|I|))^(a_I) − 1), whose nonconstant terms have Y-degree at least 2^|I|. Since
|I| ≤ 2^(|I|−1), the j-th digit of z_x is a polynomial function of x over 𝔽₂ of degree at most
2^(j−1) for j ≥ 1, and the 0-th digit is constant. The r(M − 1) equations "digit j of (z_k)_x equals
digit j of (z_k)_0", for 1 ≤ j ≤ M − 1, have total degree at most r(2^(M−1) − 1) < b, so by the
Chevalley–Warning theorem over 𝔽₂ (Mathlib `char_dvd_card_solutions_of_sum_lt`) their number of
common zeros in 𝔽₂^b is even. Only this divisibility is used, not Warning's lower bound for the
number of zeros and not a version for congruences modulo prime powers. The zero x = 0 is one
solution, so there is another. For the Laurent form apply this to
z_k = Σ_g [t^(n_k)]a_k(g)·g ∈ ℤ₂[G], which has (z_k)_x = [t^(n_k)] (a_k)_x by §2.1.

**Checks.**

- The threshold cannot be lowered. Take disjoint blocks B_1, …, B_r ⊆ {1, …, b} of size
  2^(M−1) − 1 with b = r(2^(M−1) − 1) and z_k = Σ_(i∈B_k) [e_i]. Then
  (z_k)_x = |B_k| − 2|x ∩ B_k|, which is ≡ (z_k)_0 mod 2^M only if x ∩ B_k = ∅, so x = 0 is the
  only common solution. For M = 2, r = 1, b = 1 this is z = [e_1] with z_1 = −1 ≢ 1 = z_0 mod 4.
- For M = 2, every r-tuple in (ℤ/4)[𝔽₂^b] has a common solution x ≠ 0 when (r, b) is (1, 2),
  (1, 3) or (2, 3), and some r-tuple has none when b = r ≤ 3.
- The degree bound 2^(j−1) is attained: for z = [e_1] + [e_2] ∈ ℤ₂[𝔽₂²],
  z_x = (−1)^(x_1) + (−1)^(x_2) ∈ {2, 0, 0, −2}, and the digit of weight 4 modulo 8 is x_1x_2, of
  degree 2.

*Needs:* statement: §2.1. Route: Mathlib `char_dvd_card_solutions_of_sum_lt`,
`MvPolynomial.sum_eval_eq_zero`, `Choose.lucas_theorem`.

### 2.4 Bounded free models over finite Artin rings

Let (A, 𝔪, k) be an Artinian local ring and D a cochain complex of flat A-modules, of any rank and
not necessarily bounded, such that every H^j(D ⊗_A k) is finite-dimensional and H^j(D ⊗_A k) = 0
for j outside an interval [a, b]. Prove that every D^j is free, and construct a complex C of finite
free A-modules, with C^j = 0 outside [a, b], rank C^j = dim_k H^j(D ⊗_A k) and differential
d_C ≡ 0 mod 𝔪, together with a special contraction of D onto C (Tau Ceti
`TauCeti.SpecialContraction`): chain maps i : C → D and p : D → C and maps h : D^j → D^(j−1) with

  p i = 1,  1 − i p = d h + h d,  h i = 0,  p h = 0,  h h = 0.

(OAI Lemma 4.3 and the paragraph after it, pp. 17–18.)

A proof route: a flat A-module M is free: lift a k-basis of M/𝔪M; the map to M from the free module
on the lifts is surjective because 𝔪 is nilpotent, and its kernel K has K/𝔪K = 0 because Tor₁(M,
k) = 0, so K = 0 (Mathlib `Module.free_of_flat_of_isLocalRing` is the finite case). Decompose D ⊗ k
into its cohomology, with zero differential, and a sum of contractible two-term complexes (disks),
and choose bases of the D^j lifting bases adapted to this splitting. Then d = d₀ + ε, where d₀ is
the lift with entries 0 and 1 of the residual disk differential and ε has entries in 𝔪. The disk
contraction (i₀, p₀, h₀), given by the inclusion and projection of the lifted cohomology basis and
by h₀ inverse to d₀ on the disks, satisfies p₀i₀ = 1, 1 − i₀p₀ = d₀h₀ + h₀d₀ and h₀i₀ = p₀h₀ =
h₀h₀ = 0. If 𝔪^N = 0 then (h₀ε)^N = (εh₀)^N = 0, and the basic perturbation lemma (Tau Ceti
`TauCeti.LinearSpecialContraction.perturb` on the total module ⊕_j D^j, with
`Module.End.isUnit_one_add_of_forall_exists_pow_apply_eq_zero`) gives the model

  d_C = p₀ ε (1 + h₀ε)^(−1) i₀,  i = (1 + h₀ε)^(−1) i₀,
  p = p₀ (1 + εh₀)^(−1),  h = h₀ (1 + εh₀)^(−1),

each inverse being a geometric series that stops after N terms. These are module maps degree by
degree, so infinite rank is allowed.

Its API is:

- A homotopy equivalence between bounded complexes of finite free A-modules whose differentials
  vanish modulo 𝔪 is an isomorphism, so the model is unique up to isomorphism.
- A quasi-isomorphism between bounded complexes of finite free A-modules is a homotopy equivalence.
- Transport of maps: for chain maps f : D → D′ and g : D′ → D″ between complexes with models
  (C, i, p, h), (C′, i′, p′, h′) and (C″, i″, p″, h″), put f_C = p′fi. Then the identity goes to
  the identity, homotopic maps go to homotopic maps,
  g_C f_C − (gf)_C = −(d(p″gh′fi) + (p″gh′fi)d), and Cone(f) and Cone(f_C) are homotopy
  equivalent.
- Transport of pairings: a chain map D ⊗_A D′ → A[−n] composed with i ⊗ i′ pairs the models; its
  adjoint C → Hom_A(C′, A)[−n] is a quasi-isomorphism whenever the adjoint
  D → Hom_A(D′, A)[−n] is.
- Inputs: for a profinite group Γ and a finite free A-module ρ with continuous Γ-action, the
  continuous cochains C_cts(Γ, ρ) are flat and C_cts(Γ, ρ) ⊗_A k = C_cts(Γ, ρ ⊗_A k)
  (ArithmeticGaloisDuality §D7.3, "Cochain tensor comparison for profinite groups"). Finiteness of
  the residual cohomology is an input supplied where the lemma is applied.

**Checks.**

- Over A = ℤ/4, D = [A --3--> A] in degrees 0, 1 has C = 0, and D = [A --2--> A] is already
  minimal, C = D.
- Over A = ℤ/8 take D = [A² → A²] in degrees 0, 1 with matrix (1 2; 2 0) in the bases (e₁, e₂),
  (f₁, f₂). The disk is e₁ ↦ f₁, ε = (0 2; 2 0) and h₀ : f₁ ↦ e₁. The formulas give
  i(e₂) = e₂ − 2e₁, i(f₂) = f₂, p = (0, 1) in degree 0 and (−2, 1) in degree 1, h = h₀ and
  d_C = −4 = 4, so C = [A --4--> A]; the determinant −4 of the matrix agrees up to a unit.
- The ℤ/4-module 𝔽₂ in degree 0 is not flat. Here D ⊗ k = 𝔽₂ has dimension one in degree 0, but
  A in degree 0 is not quasi-isomorphic to D, so flatness cannot be dropped.

*Needs:* statement: Tau Ceti `TauCeti.SpecialContraction`. Route: Tau Ceti
`TauCeti.LinearSpecialContraction.perturb`,
`Module.End.isUnit_one_add_of_forall_exists_pow_apply_eq_zero`, `TauCeti.Contraction.homotopyEquiv`;
Mathlib `Module.free_of_flat_of_isLocalRing`, `HomotopyEquiv`, `CochainComplex.mappingCone`;
ArithmeticGaloisDuality §D7.3, "Cochain tensor comparison for profinite groups", for the inputs.

### 2.5 Limits of finite diagrams along a fixed ultrafilter

Let R be a commutative ring and I_1 ⊇ I_2 ⊇ … ideals with every R/I_j finite and
R → lim_j R/I_j an isomorphism. The cases used are R = Λ and R = Λ[G] with I_j = (2^j, t^j), so
that R/I_i is Λ_i = (ℤ/2^i)[t]/(t^i) or Λ_i[G]. Fix a nonprincipal ultrafilter 𝒰 on ℕ (for example
Mathlib's `Filter.hyperfilter`). All limits of one construction, including evaluations adjoined to
the same stages later, are taken along this one 𝒰. Prove:

1. For every sequence (x_i)_(i≥1) with x_i ∈ R/I_i there is a unique x ∈ R such that, for every j,
   x ≡ x_i mod I_j for 𝒰-almost all i ≥ j. Writing x = lim_𝒰 x_i, the map
   lim_𝒰 : ∏_i R/I_i → R is a surjective ring homomorphism that kills every sequence vanishing on
   a set in 𝒰; applied entrywise, it commutes with sums and products of matrices.
2. Suppose that for 𝒰-almost every i finitely many bounded complexes of finite free R/I_i-modules
   with chosen bases, chain maps, homotopies and further matrices are given, with graded ranks and
   amplitudes bounded independently of i, satisfying a fixed finite list of polynomial identities
   with integer coefficients (d² = 0, chain-map and homotopy relations, inverse and homotopy-inverse
   relations, pairing relations). Then one rank profile occurs on a set in 𝒰, and the entrywise
   limits over that set are bounded complexes of finite free R-modules, chain maps, homotopies and
   matrices satisfying the same identities. A property witnessed by such data, such as a homotopy
   equivalence or the perfectness of a pairing, passes to the limit once its witnesses are
   included.
3. The limits are taken simultaneously for every family of sequences, of any cardinality, for
   example the evaluation matrices of a cochain at every sequence (g_i)_i of group elements; an
   identity holding at each stage for every member of the family holds for all the limits. No
   subsequence and no second ultrafilter is chosen.
4. The limits do not change when the stages outside a set in 𝒰 are altered, when new objects and
   maps are adjoined to the same stages, or when the stage-i data are reduced to R/I_(m(i)) for a
   function m with m(i) ≤ i and m(i) → ∞ along 𝒰.

(OAI Lemma 4.4, pp. 18–19.)

A proof route: at a fixed precision j the reductions of the x_i to the finite ring R/I_j take
finitely many values, so one value is taken on a set in 𝒰 (finite germ evaluation,
DeformationAndDerivedPatchingAlgebra §8.1, "Based models and finite coefficient selection"). These
values are compatible as j varies, and R = lim R/I_j. Sums, products and polynomial identities hold
on a set in 𝒰 at each precision, hence in the limit.

**Checks.**

- A subsequence does not suffice. For T ⊆ ℕ let x^T_i be 1 if i ∈ T and 0 otherwise. For any
  infinite subsequence (i_n), the set T = {i_(2n)} makes (x^T_(i_n)) alternate between 1 and 0, so
  no subsequence makes every x^T converge, whereas lim_𝒰 x^T is 1 if T ∈ 𝒰 and 0 otherwise, for
  all T at once.
- In Λ_i the element t^(i−1) is nonzero, but lim_𝒰 t^(i−1) = 0, since t^(i−1) ∈ (2^j, t^j) once
  i > j.

*Needs:* statement: Mathlib `Ultrafilter`, `Filter.hyperfilter`, `Filter.hyperfilter_le_cofinite`,
`PowerSeries`. Route: DeformationAndDerivedPatchingAlgebra §8.1, "Based models and finite
coefficient selection"; Mathlib `Filter.Germ`.

### 2.6 The outer discrete valuation ring

Let (O_j)_(j∈J) be discrete valuation rings with maximal ideals 𝔪_j, normalized valuations v_j and
uniformizers π_j, and 𝒰 an ultrafilter on J. In the product ring ∏_j O_j put

  𝔞 = {(x_j) : for every n ≥ 0, x_j ∈ 𝔪_j^n for 𝒰-almost all j},  𝒪_∞ = (∏_j O_j)/𝔞.

Prove that 𝔞 is a prime ideal and that 𝒪_∞ is a discrete valuation ring with uniformizer the class π
of (π_j): a class not in 𝔞 has v_j(x_j) = n on a set in 𝒰 for a single n, which is its valuation
v_∞, and it is πⁿ times a unit. Its residue field is the ultraproduct of the O_j/𝔪_j. If all O_j
equal one discrete valuation ring O of characteristic zero, as for O_j = 𝒪 of §2.1 with π_j = 2,
the diagonal O → 𝒪_∞ is an injective local homomorphism with v_∞(x) = v_O(x), so Frac 𝒪_∞ has
characteristic zero. (OAI Proposition 4.11, pp. 26–27, its algebraic part.)

Its API is:

- 𝔞 contains every family vanishing on a set in 𝒰, so 𝒪_∞ is the quotient of the ultraproduct by
  the intersection of the ideals πⁿ.
- A family of matrices (D_j) has a class D_∞ over 𝒪_∞, and identities holding on a set in 𝒰 hold
  for D_∞. The rank of D_∞ over Frac 𝒪_∞ is at most the value r of rank D_j on a set in 𝒰, with
  equality exactly when some family of r-minors has valuations bounded on a set in 𝒰. A nonzero
  r-minor of D_∞ is the class of r-minors Δ_j with v_j(Δ_j) = v_∞(Δ) on a set in 𝒰.
- A family of vectors x_j ∈ O_j^n, each with a unit coordinate for 𝒰-almost all j, has nonzero
  class in 𝒪_∞^n: one coordinate index is a unit on a set in 𝒰.
- If J = ℕ and 𝒰 is nonprincipal, 𝒪_∞ is complete.

**Checks.**

- For nonprincipal 𝒰 on ℕ the family (2^j)\_j lies in 𝔞, so it is 0 in 𝒪_∞ although every entry
  is nonzero. The one-by-one matrices [2^j] have bounded size and unbounded torsion length, and
  their limit is the zero matrix.
- In the ultraproduct the class of (2^j) is nonzero and divisible by every 2ⁿ, so the ultraproduct
  is not Noetherian; the quotient by 𝔞 is needed.
- The diagonal image of 5⁴ − 1 = 624 = 2⁴·39 has valuation 4 in 𝒪_∞. More generally u⁴ − 1 ≠ 0 in
  𝒪_∞ for every u ∈ 1 + 4ℤ₂ with u ≠ 1.

*Needs:* statement: Mathlib `Ultrafilter`, `IsDiscreteValuationRing`; §2.1 for 𝒪. Route: Mathlib
`IsDiscreteValuationRing.ofHasUnitMulPowIrreducibleFactorization`.

### 2.7 Class-dual coordinates under a switch of local conditions

Class-dual coordinates. Let R be an integral domain with fraction field Q and C a bounded complex of
finite free R-modules with chosen bases, such that H^i(C ⊗ Q) is one-dimensional for i = 1, 2 and
zero otherwise. Its inverse determinant line

  𝒟(C) = (det_R C)^(−1) = ⊗_i (det C^i)^((−1)^(i+1)),

in the convention of SelmerIwasawaCohomology §3.14 with the determinant functor of
PadicMeasuresIwasawaAlgebras §5.1, is free of rank one with a basis ω_C given by the chosen bases.
The cohomology determinant over Q (gap:det-cohomology-trivialization) identifies 𝒟(C) ⊗ Q with
H¹(C ⊗ Q) ⊗ H²(C ⊗ Q)^∨. For α ∈ H¹(C ⊗ Q) and φ ∈ H²(C ⊗ Q)^∨ define the class-dual coordinate
u_C(α, φ) ∈ Q by α ⊗ φ = u_C(α, φ)·ω_C. For a cycle z ∈ C¹ ⊗ Q and a functional λ on C² ⊗ Q with
λ ∘ d = 0 write u_C(z, λ). (OAI §5, p. 29, and §5.1, pp. 33–34.)

Its API is:

- u_C is bilinear; changing the bases multiplies it by a unit of R, so over a discrete valuation
  ring its valuation does not depend on the bases; a quasi-isomorphism of based complexes
  transports it along PadicMeasuresIwasawaAlgebras §5.1 `detLine_quasiIso`, up to a unit.
- If C = C′ ⊕ C″ with C″ ⊗ Q acyclic, then u_C = u_(C′)·τ(C″), where τ(C″) is the coordinate of
  the acyclic trivialization (`detLine_acyclic`); a two-term summand [R --a--> R], a ≠ 0, with
  cokernel in degree c contributes a^((−1)^(c+1)) up to a unit.
- Over a discrete valuation ring with uniformizer π, valuation v and fraction field K, for a cycle
  z of C ⊗ K and a closed functional λ,

    v(u_C(z, λ)) = v₁(z) + v₂(λ) + Σ_i (−1)^(i+1) ℓ(H^i(C)_tors),

  where v₁(z) ∈ ℤ is the largest n with [z] ∈ πⁿ·(H¹(C)/torsion) inside H¹(C ⊗ K), and v₂(λ) is
  the valuation of λ on a generator of H²(C)/torsion. Torsion in H¹ raises the valuation by its
  length and torsion in H² lowers it.
- For C = [Rⁿ --D--> Rⁿ] in degrees 1, 2 the coordinate is the adjugate formula of §2.9.

Switch data. Let O be a discrete valuation ring with fraction field K and valuation v. Switch data
over O consist of free O-modules F and S of rank two, the finite and singular planes; a perfect
O-bilinear pairing β : F × S → O; an O-linear isomorphism j : F → S such that ⟨x, x′⟩ = β(x, jx′) is
alternating; and a bounded complex C_rel of finite free O-modules with a chain map loc = (f, s) :
C_rel → (F ⊕ S)[−1], F ⊕ S placed in degree one. Put C_str = fib(loc), C_F = fib(s) and C_S =
fib(f), the mapping fibres Cone(·)[−1] (Mathlib `CochainComplex.mappingCone`). Up to reordering
summands and signs, C_str is the fibre of f on C_F and of s on C_S, and the cone presentations of
PadicMeasuresIwasawaAlgebras §5.1 (`detLine_cone`) give 𝒟(C_F) ≅ 𝒟(C_str) ⊗ det F and 𝒟(C_S) ≅
𝒟(C_str) ⊗ det S. Write ∂ : F_K ⊕ S_K → H²(C_str ⊗ K) for the connecting map and ω((x, y), (x′,
y′)) = β(x, y′) − β(x′, y). A generic duality is a perfect K-bilinear pairing ⟨ , ⟩ : H¹(C_rel ⊗ K)
× H²(C_str ⊗ K) → K with ⟨c, ∂p⟩ = ω(loc c, p) for all c and p. For a class c of C_F its dual
functional c^♮ on H²(C_F ⊗ K) is [η] ↦ ⟨c, η̃⟩ for any lift η̃ ∈ H²(C_str ⊗ K); it is well defined
because s(c) = 0, and the same formula defines c^♮ for classes of C_S.

Given switch data with a generic duality, suppose the generic cohomology of C_str, C_F, C_S and
C_rel vanishes outside degrees one and two, H¹(C_F ⊗ K) = K·A with f(A) = w₀ ≠ 0, and
B ∈ H¹(C_S ⊗ K) has s(B) = j(w₀). Prove that H¹(C_str ⊗ K) = 0, H¹(C_rel ⊗ K) = KA ⊕ KB,
H¹(C_S ⊗ K) = KB, that H²(C_F ⊗ K) and H²(C_S ⊗ K) are lines, and that

  v(u_(C_F)(A, A^♮)) = v(u_(C_S)(B, B^♮)).

More precisely both coordinates are unit multiples of the coordinate of (A* ∧ B*)^∨ ∈ 𝒟(C_str) ⊗ K,
where A*, B* is the basis of H²(C_str ⊗ K) dual to A, B. No primitivity of w₀ in F is assumed, and
the duality need not be integral. (OAI Lemma 5.3, pp. 34–35.)

A proof route: H¹(C_str ⊗ K) lies in H¹(C_F ⊗ K) = KA and f(A) ≠ 0, so it is zero and loc
is injective on V = H¹(C_rel ⊗ K). Exactness of V → F_K ⊕ S_K → H²(C_str ⊗ K) and the adjointness
make loc(V) its own annihilator for ω, so dim V = 2. A and B localize to (w₀, 0) and (0, jw₀), so
V = KA ⊕ KB and H¹(C_S ⊗ K) = KB. Adjointness gives ∂(x, 0) = −⟨x, w₀⟩B* and
∂(0, y) = β(w₀, y)A*. Choose x ∈ F_K with ⟨w₀, x⟩ = 1 and y ∈ S_K with β(w₀, y) = 1. The
determinants of the exact sequences

  0 → KA → F_K → H²(C_str ⊗ K) → H²(C_F ⊗ K) → 0,
  0 → KB → S_K → H²(C_str ⊗ K) → H²(C_S ⊗ K) → 0

send A ⊗ A^♮ and B ⊗ B^♮ to ±(A* ∧ B*)^∨ ⊗ (w₀ ∧ x) and ±(A* ∧ B*)^∨ ⊗ (jw₀ ∧ y). Since ⟨ , ⟩ is
a perfect alternating form on F and (y, y′) ↦ β(j^(−1)y, y′) is one on S, w₀ ∧ x and jw₀ ∧ y are
unit multiples of O-bases of det F and det S, although x and y need not be integral. Every torsion
summand of the integral complexes lies in 𝒟(C_str) and is common to both sides.

**Checks.**

- w₀ = πᵈe₁ is paired with x = π^(−d)e₂ when ⟨e₁, e₂⟩ = 1, and w₀ ∧ x = e₁ ∧ e₂ has unit volume.
- Replacing B by πB, which still spans H¹(C_S ⊗ K), multiplies u_(C_S) by π², since B^♮ is
  linear in B. The normalization s(B) = j(w₀) is what makes the equality exact.
- Take F = S = O², β(x, y) = det(x | y), j = 1, C_rel = [O³ → O] in degrees 1, 2 given by
  (π^k, 0, 0), loc(e₂) = (w₀, 0), loc(e₃) = (0, w₀) and loc(e₁) arbitrary, with the duality forced
  by adjointness (H²(C_rel ⊗ K) = 0). Then A = e₂, B = e₃ and
  u_(C_F)(A, A^♮) = ±π^(−k) = ±u_(C_S)(B, B^♮) for every w₀ ≠ 0: the torsion O/π^k of H²(C_rel)
  enters both coordinates, and the divisibility of w₀ enters neither.

*Needs:* statement: SelmerIwasawaCohomology §3.14; PadicMeasuresIwasawaAlgebras §5.1 (`detLine`,
`detLine_quasiIso`, `detLine_acyclic`, `detLine_cone`); gap:det-cohomology-trivialization; Mathlib
`CochainComplex.mappingCone`. Route: the same, with Mathlib `exteriorPower` for det F and det S.

### 2.8 Choosing an evaluation of rank two

Let 𝒢 be a group, F a field, W a finite-dimensional F-representation of 𝒢 which is simple with
End_(F[𝒢])(W) = F (for example absolutely irreducible), and 𝒢₀ a normal subgroup of 𝒢 acting
trivially on W. Let c_1, c_2 : 𝒢 → W be crossed homomorphisms (Mathlib `groupCohomology.cocycles₁`)
such that a_1c_1 + a_2c_2 is not identically zero on 𝒢₀ for every (a_1, a_2) ∈ F² ∖ {0}. Prove:

1. φ_k = c_k|_(𝒢₀) is a group homomorphism 𝒢₀ → W with φ_k(ghg^(−1)) = g·φ_k(h);
2. the additive group U = {(φ_1(h), φ_2(h)) : h ∈ 𝒢₀} spans W ⊕ W over F;
3. for every F-linear surjection π : W → P onto a two-dimensional F-space, some h ∈ 𝒢₀ makes
   π(φ_1(h)), π(φ_2(h)) a basis of P.

Here c_1 may be any cocycle that is nonzero on 𝒢₀; the hypothesis then asks only that c_2|\_(𝒢₀) is
not a multiple of c_1|_(𝒢₀). In §§7.2, 7.3, π is 1 + τ for a complex conjugation τ on an induced
representation. (OAI Lemma 5.4, p. 35.)

A proof route: (1) is the cocycle identity, since 𝒢₀ acts trivially. For (2), the span of U is a
submodule of W ⊕ W whose projections are nonzero submodules of W, hence equal to W. If it were
proper, Goursat's lemma (Mathlib `Submodule.goursat`) and simplicity would make it the graph of a
𝒢-automorphism of W, a scalar a, and then c_2 − ac_1 would vanish on 𝒢₀. For (3),
Q(p_1, p_2) = det(p_1, p_2) is a nonzero quadratic form on P ⊕ P, and (π ⊕ π)(U) spans P ⊕ P by
(2). If Q vanished on this additive group, so would its polar form (Mathlib `QuadraticMap.polar`),
and Q(Σ_k a_k u_k) = Σ_k a_k² Q(u_k) + Σ_(k<l) a_k a_l polar(u_k, u_l) would vanish on the span.
This argument is valid in characteristic two.

**Checks.**

- Scalar endomorphisms are needed. Let 𝒢 = ℤ² ⋊ ⟨r⟩ with r the quarter turn, acting on W = ℝ²
  through 𝒢 → ⟨r⟩, 𝒢₀ = ℤ², c_1(h, r^k) = h and c_2(h, r^k) = rh. Both are cocycles and
  a_1c_1 + a_2c_2 = (a_1 + a_2 r)h is nonzero on 𝒢₀ for (a_1, a_2) ≠ 0, but U spans only the
  two-dimensional graph {(w, rw)}: End_𝒢(W) = ℂ.
- With c_2 = c_1, which the hypothesis excludes, U is the diagonal, Q vanishes on (π ⊕ π)(U) for
  every π, and no evaluation has rank two.

*Needs:* statement: Mathlib `groupCohomology.cocycles₁`, `Representation`. Route: Mathlib
`Submodule.goursat`, `QuadraticMap.polar`, `Matrix.det`.

### 2.9 Valuation of the class-dual coordinate through a terminal minor

Let O be a discrete valuation ring with uniformizer π, valuation v and fraction field K, and
C = [Oⁿ --D--> Oⁿ] in degrees 1, 2 with D of rank n − 1 over K. Let z ∈ Oⁿ with Dz = 0, and
λ : Oⁿ → K linear with λ ∘ D = 0 and λ(Oⁿ) ⊆ π^(−a)O. Prove that zλ = u·adj(D) as n × n matrices
(Mathlib `Matrix.adjugate`; adj(D) has rank one) for a scalar u that is ± the class-dual coordinate
u_C(z, λ) of §2.7, so that

  u_C(z, λ) = ± z_j λ(e_i) / ((−1)^(i+j) M_ij)

for every nonzero (n − 1)-minor M_ij of D (rows other than i, columns other than j). Consequently,
if some (n − 1)-minor Δ ≠ 0 has v(Δ) ≤ m, then v(u_C(z, λ)) ≥ −a − m. For n = 1, D = 0, the empty
minor is 1 and u_C(z, λ) = ±zλ. The bound depends only on a and m. (OAI Lemma 5.6, pp. 36–37.)

A proof route: permute so that Δ is the upper-left block A of D = (A b; c d). Rank n − 1 forces
d − cA^(−1)b = 0. The triangular changes of determinant one with entries A^(−1)b and cA^(−1) reduce
D to A ⊕ (0) without changing the last coordinate of z or the value of λ on the last target vector,
and the acyclic summand A contributes (det A)^(−1) (§2.7). Mathlib `Matrix.det_fromBlocks₁₁`,
`Matrix.mul_adjugate`.

**Checks.**

- D = diag(π^m, 0), z = e₂, λ = π^(−a)e₂^∨ give u = ±π^(−a−m), so the bound is attained.
- D = (2 4; 1 2) over ℤ_(2), z = (2, −1), λ = (1, −2): zλ = (2 −4; −1 2) = adj(D), so u = ±1, and
  the four minors 2, 1, 4, 2 give the same value. The resulting bounds 0 − m are −1, 0, −2, −1: the
  estimate is best for the minor of least valuation, while u does not depend on the choice.

*Needs:* statement: §2.7. Route: Mathlib `Matrix.adjugate`, `Matrix.mul_adjugate`,
`Matrix.det_fromBlocks₁₁`.

### 2.10 Specializing a complex whose rational ranks do not jump

Let R be an integral domain with fraction field Q and 𝔭 a prime of R such that R_𝔭 is a discrete
valuation ring, with residue field κ. Let C be a bounded complex of finite free R-modules with

  dim_Q H^i(C ⊗ Q) = dim_κ H^i(C ⊗_R κ) = 1 for i = 1, 2, and both zero otherwise.

Let z be a cycle in degree one and λ a functional on degree two with λ ∘ d = 0, for C ⊗ R_𝔭 or for a
based model of C ⊗ R_𝔭 with a specified quasi-isomorphism, and z̄, λ̄ their images over κ. Prove:
(a) C ⊗ R_𝔭 is homotopy equivalent to R_𝔭[−1] ⊕ R_𝔭[−2] with zero differential, so its H¹ and H² are
free of rank one and commute with base change to Q and to κ; (b) the class-dual coordinate u ∈ Q of
(z, λ) with respect to ω_C lies in R_𝔭, and its image in κ is the class-dual coordinate of (z̄, λ̄)
with respect to the image of ω_C in 𝒟_κ(C ⊗ κ) = 𝒟_R(C) ⊗ κ.

For R = Λ and 𝔭 = (t), R_𝔭 = Λ_(t) and κ = ℚ₂. With the central complex
C₀ = C ⊗\_Λ ℤ₂ = C ⊗^L_Λ ℤ₂, the hypothesis says that C ⊗ Frac Λ and C₀ ⊗ ℚ₂ both have cohomology
of dimension one in degrees 1 and 2 and none elsewhere. Then the generic coordinate u is regular at
t = 0, and u(0) is the central coordinate relative to the integral lattice
𝒟_(ℤ₂)(C₀) = 𝒟_Λ(C) ⊗ ℤ₂. By §2.7 its valuation is
v₁(z₀) + v₂(λ₀) + Σ_i (−1)^(i+1) ℓ(H^i(C₀)_tors): all the torsion of C₀ enters, including the part
of H^i(C₀) coming from H^(i+1)(C)[t] in 0 → H^i(C)/t → H^i(C₀) → H^(i+1)(C)[t] → 0. (OAI Lemma 5.8,
p. 39.)

A proof route: over the discrete valuation ring R_𝔭 cancel unit pivots to a model with differential
≡ 0 modulo 𝔭R_𝔭. Its ranks are the κ-dimensions, so it is [R_𝔭 --δ--> R_𝔭] in degrees 1, 2, and
δ = 0 because the generic dimension is one. Determinants commute with termwise reduction
(PadicMeasuresIwasawaAlgebras §5.1 `detLine_baseChange`), and on this model the coordinate is the
product of the coordinate of [z] and the value of [λ], both in R_𝔭.

**Checks.**

- C = Λ[−1] ⊕ Λ[−2] ⊕ [Λ --(t+2)--> Λ] in degrees 1, 2 with z = e₁ and λ = e₂^∨ has
  u = ±(t + 2)^(−1), regular at t = 0 with u(0) = ±1/2; H²(C₀) = ℤ₂ ⊕ ℤ/2 has torsion length
  one = −v(u(0)).
- With t in place of t + 2 the central rational dimensions jump to two and u = ±t^(−1) is not
  regular at t = 0: the hypothesis on central dimensions cannot be dropped.
- The Koszul complex K of (2, t) in degrees 0, 1, 2 has H¹(K) = 0 and H²(K) = 𝔽₂, while
  H¹(K₀) = H²(K₀) = 𝔽₂. H¹(K₀) is the term H²(K)[t] and is invisible in H¹(K)/t. Adding K to C
  keeps the hypotheses and changes u only by a unit of Λ: the contributions +1 in degree one and
  −1 in degree two cancel.

*Needs:* statement: §2.7; Tau Ceti `IsLocalization.AtPrime.isDiscreteValuationRing_of_height_eq_one`
and `PowerSeries.height_eq_one_iff_of_isDiscreteValuationRing` for Λ_(t). Route:
PadicMeasuresIwasawaAlgebras §5.1 (`detLine_baseChange` and "Specialization of determinants and
the Tor correction").

### 2.11 Eliminating finitely many blocks at once in Laurent coordinates

Let A = diag(A_1, …, A_m) be block diagonal with square blocks over Λ such that each det(A_k) mod 2
is a nonzero element of 𝔽₂⟦t⟧ of t-order at most e, and let B = A + 2E with E any matrix over Λ of
the same size. Prove that B is invertible over 𝒪 and that, for every M ≥ 1, no entry of B^(−1) has
a term below t^(−Me) modulo 2^M (in the expansion of §2.1). Prove the same for P − QB^(−1)S whenever
P, Q, S have entries in Λ. The bound depends only on M and e, not on m, the block sizes or E.
Group-ring form: let ℬ be a square matrix over Λ[G] whose augmentation ℬ₀ = A is as above. Then ℬ is
invertible over 𝒪[G], every ℬ_x is A + 2E_x with E_x over Λ, and for 𝒫, 𝒬, 𝒮 over Λ[G] the Schur
complement 𝒫 − 𝒬ℬ^(−1)𝒮 has at every x no term below t^(−Me) modulo 2^M; if 𝒮₀ = 0 its augmentation
is 𝒫₀. (OAI Lemma 5.12, pp. 43–44.)

A proof route: write det A_k = t^(d_k)w_k + 2y_k with d_k ≤ e and w_k ∈ Λ^×, and put
C = diag(adj(A_k)/(t^(d_k)w_k)), whose entries have poles of order at most e. Then BC = 1 + 2F with
the same pole bound for F, and

  B^(−1) ≡ C Σ_(j<M) (−2F)^j mod 2^M.

The j-th term has pole at most (j + 1)e, and a matrix product adds pole bounds whatever its size.
Invertibility over 𝒪[G] is §2.1: the augmentation of det ℬ is det A, nonzero modulo 2.

**Checks.**

- m = 1, A = (t), E = (1): B^(−1) = (t + 2)^(−1) ≡ Σ_(j<M) (−2)^j t^(−j−1) mod 2^M, whose lowest
  term (−2)^(M−1)t^(−M) is nonzero modulo 2^M, so the bound Me is attained.
- A = t·I_m and E the all-ones matrix J with m odd: B^(−1) = t^(−1)I − 2(t(t + 2m))^(−1)J has lowest
  term t^(−M) modulo 2^M for every odd m, although det B mod 2 = t^m has order m. The bound sees the
  blocks, not the size.

*Needs:* statement: §2.1. Route: Mathlib `Matrix.mul_adjugate`, `Matrix.isUnit_iff_isUnit_det`; Tau
Ceti `TauCeti.MonoidAlgebra.isLocalHom_lift_one_of_isPGroup`.

### 2.12 Clearing denominators uniformly over a family

Let G = 𝔽₂^b and let D be a bounded complex of finite free 𝒪[G]-modules with chosen bases, of total
rank Σ_i rank D^i ≤ r₀, whose augmentation D₀ = D ⊗\_(𝒪[G]) 𝒪 has all differential entries in Λ.
Suppose that the central complex D₀ ⊗\_Λ ℤ₂ has one-dimensional rational H¹ and H² and no other
rational cohomology, and total torsion length Σ_i ℓ(H^i(D₀ ⊗\_Λ ℤ₂)\_tors) ≤ ℓ₀. Let z ∈ D¹ be a cycle
and λ ∈ 2^(−a₀)Hom(D², 𝒪[G]) a functional with λ ∘ d = 0. Suppose that for every x the constituent
D_x = D ⊗_(𝒪[G],x) 𝒪 is, over the fraction field, either acyclic or of one-dimensional H¹ and H²
with no other cohomology; let u_x be the class-dual coordinate (§2.7) of (z_x, λ_x) with respect to
the bases induced from D in the second case, and u_x = 0 in the first. Prove that there are
f, d ∈ 𝒪[G] with

  f_x u_x = d_x for every x ∈ 𝔽₂^b,  f₀ ∈ Λ,  v(f₀(0)) ≤ C(r₀, ℓ₀, a₀) < ∞,

with C depending only on r₀, ℓ₀ and a₀. Moreover f depends only on D and a₀: f = 2^(a₀)P with P a
polynomial with ℤ₂-coefficients, of degree at most N(r₀), in the matrix entries of D. So if every
entry of every D_x has no term below t^(−L) modulo 2^M, then no f_x has a term below t^(−N(r₀)L)
modulo 2^M. For η ∈ 𝒪[G] the same f serves for η_x u_x, with d replaced by ηd.
(OAI Lemma 5.13, pp. 44–45.)

A proof route: put the central complex in elementary-divisor form over ℤ₂ (Mathlib
`Submodule.exists_smith_normal_form_of_le`, boundaries inside cycles): disks [ℤ₂ --2^(e_k)u_k--> ℤ₂]
with Σ_k e_k ≤ ℓ₀ and one line in each of degrees 1 and 2. Lift these constant basis changes to D
and cancel the same pivot positions over the localization of 𝒪[G] at the pivot numerators, at most
r₀ operations. Each pivot numerator is a polynomial in the entries of bounded degree, and its
central value is a product of central pivots. Let P₁ be a product of bounded powers of the
numerators clearing every denominator. At x with (P₁)_x ≠ 0 what remains is a 1 × 1 complex in
degrees 1 and 2, and u_x = 2^(−a₀)Q_x/(P₁)_x for some Q ∈ 𝒪[G]; if its differential is nonzero the
projected cycle is zero and so is Q_x. Take f = 2^(a₀)P₁² and d = P₁Q; where (P₁)_x = 0 both sides
vanish.

**Checks.**

- The constant must grow with ℓ₀ and a₀. For D = 𝒪[G][−1] ⊕ 𝒪[G][−2] ⊕ [𝒪[G] --2^e--> 𝒪[G]] in
  degrees 1, 2, z the degree-one generator of the first summand and λ = 2^(−a₀) times the dual of
  the degree-two generator of the second, every u_x is ±2^(−a₀−e) and ℓ₀ = e. Any f with
  f_x u_x ∈ 𝒪 for all x has v(f₀(0)) ≥ v_𝒪(f₀) ≥ a₀ + e.

*Needs:* statement: §§2.1, 2.7. Route: §2.11 for the pole bookkeeping; Mathlib
`Submodule.exists_smith_normal_form_of_le`.

### 2.13 Transfer through a bounded factor

Let G = 𝔽₂^b, f, d ∈ 𝒪[G] and, for every x ∈ 𝔽₂^b, u_x ∈ Λ[1/2] with f_x u_x = d_x. Suppose
f₀ ∈ Λ and c = v(f₀(0)) < ∞, and that for some M > c and L ≥ 0 no f_x has a term below t^(−L)
modulo 2^M. If

  b > (L + 2)(2^(M−1) − 1),

in particular if b > (L + 2)(2^M − 1), prove that some x ≠ 0 satisfies

  v(u_x(0) − u_0(0)) ≥ M − 2c.

The threshold depends only on L and M. (OAI Lemma 5.17, pp. 46–47.)

A proof route: apply §2.3 to the L + 2 tests given by the coefficients of f_x in degrees
−L, …, 0 and the constant coefficient of d_x. At the vertex obtained, every negative coefficient
of f_x is divisible by 2^M: those of degree −L to −1 agree with the zero coefficients of f₀ ∈ Λ,
and those below −L vanish modulo 2^M by hypothesis. Also [t⁰]f_x ≡ f₀(0) mod 2^M has valuation c. So
v_𝒪(f_x) ≤ c, and v_𝒪(u_x) ≥ −c because d_x ∈ 𝒪; likewise v_𝒪(u_0) ≥ −c. By §2.1 the coefficients
of u_x and u_0 lie in 2^(−c)ℤ₂, with none in negative degree. The convolution of §2.1 gives
[t⁰]d_x ≡ [t⁰]f_x·u_x(0) mod 2^(M−c) and [t⁰]d_0 = f₀(0)u_0(0); dividing by f₀(0) proves the
claim. Only the constant coefficient of d_x is tested, whatever its negative part.

**Checks.**

- The negative coefficients of f_x must be tested. For b = 1, f = 1 + t^(−1) − t^(−1)[g],
  u_0 = 1, u_1 = −3 + 2t and d = (1 + t − 3t^(−1)) + (−t + 3t^(−1))[g], one has f_0 = 1,
  f_1 = 1 + 2t^(−1) and f_x u_x = d_x, with [t⁰]d_1 = [t⁰]d_0 = 1 and [t⁰]f_1 = f₀(0) = 1, yet
  u_1(0) − u_0(0) = −4. The coefficient 2 of t^(−1) in f_1 is what spoils the congruence.

*Needs:* statement: §2.1. Route: §§2.1, 2.3.

### Dependencies

Layer 2 uses no earlier layer. It takes the ring 𝒪_ℰ from
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.1; determinant lines, cone presentations,
quasi-isomorphism invariance, acyclic trivializations and base change from
PadicMeasuresIwasawaAlgebras §5.1, with the cohomology determinant requested as
gap:det-cohomology-trivialization; the inverse-determinant convention from SelmerIwasawaCohomology
§3.14; finite germ evaluation from DeformationAndDerivedPatchingAlgebra §8.1; and flat continuous
cochains from ArithmeticGaloisDuality §D7.3. From Tau Ceti it uses group-ring characters and local
group rings, contractions with the basic perturbation lemma, and the height-one localizations of
power-series rings; from Mathlib, Chevalley–Warning, Lucas's theorem, Goursat's lemma, polar forms,
adjugates, Smith normal form, ultrafilters and discrete valuation rings.

## Layer 3: Graph symbols and the address theorem

This layer turns the coefficient tests of Layer 8 into a finite calculus on graphs whose vertices
are primes, whose labels are their local and Frobenius data at the support, and whose edges carry
quadratic-residue bits. Items 3.1 and 3.3–3.10 are combinatorics over 𝔽₂ for an abstract graph
symbol, 3.12 is elementary, and the arithmetic (Hilbert reciprocity, ray classes, Chebotarev) sits
in 3.2 and 3.11 only; item 8.10 proves that the coefficient symbols of Layer 8 are graph symbols.

In this layer F denotes ℚ or a quadratic field (in Layer 9 it is F_E or the companion field K), S a
support, x ∈ 𝔽₂^b an address and b the cube dimension. Bits are written additively: 0 for a
square, 1 for a nonsquare.

### 3.1 Graph data, labels and symbols

Define the following. A *graph alphabet* 𝔄 consists of finite-dimensional 𝔽₂-vector spaces Λ (split
labels) and Λ₀ (rational labels), a linear involution c of Λ, a linear map ρ : Λ → Λ₀ with ρc = ρ,
a linear form χ on Λ₀ with ρ(Λ) = ker χ, and three bilinear *reciprocity forms* ⟨·,·⟩ on Λ × Λ,
⟨·,·⟩₁ on Λ × Λ₀ and ⟨·,·⟩₀ on Λ₀ × Λ₀, the first and third symmetric, with ⟨ct, ct′⟩ = ⟨t, t′⟩
and ⟨ct, m⟩₁ = ⟨t, m⟩₁; and either c = 1 and χ = 0, when the alphabet is *rational*, or χ ≠ 0, when
it is *quadratic*. A *simple label* is an m ∈ Λ₀ with χ(m) = 1.

A *graph datum* X over 𝔄 consists of a finite vertex set V(X), each vertex *split* or *simple*
(simple vertices only in a quadratic alphabet), a label ℓ(v) ∈ Λ at each split vertex and a simple
label ℓ(v) at each simple vertex, and a *residue* z(v→v′) for every ordered pair of distinct
vertices: a pair (z⁺(v→v′), z⁻(v→v′)) ∈ 𝔽₂² when v and v′ are split and 𝔄 is quadratic, and an
element of 𝔽₂ otherwise. The residues satisfy *reciprocity*: for split v, v′ in a quadratic
alphabet, z⁺(v→v′) + z⁺(v′→v) = ⟨ℓ(v), ℓ(v′)⟩ and z⁻(v→v′) + z⁻(v′→v) = ⟨ℓ(v), cℓ(v′)⟩; for split
v, v′ in a rational alphabet, z(v→v′) + z(v′→v) = ⟨ℓ(v), ℓ(v′)⟩; for split v and simple v′,
z(v→v′) + z(v′→v) = ⟨ℓ(v), ℓ(v′)⟩₁; for simple v, v′, z(v→v′) + z(v′→v) = ⟨ℓ(v), ℓ(v′)⟩₀. In 3.2,
z(v→v′) records the quadratic residues of the generators of v at the chosen place of v′, and
reciprocity is Hilbert reciprocity. Isomorphisms of data are bijections of vertex sets preserving
kinds, labels and residues. A *frame* is the vertex set with its kinds and labels, residues
forgotten.

The *oriented bits* of a pair {v, v′} are z⁺ and z⁻ when v, v′ are split and 𝔄 is quadratic, and
the single bit otherwise. *Toggling* an oriented bit y adds 1 to that coordinate of z(v→v′) and of
z(v′→v); the result is X^y, and X^E toggles every bit of a set E. *Reversing* a split vertex v of a
quadratic datum replaces ℓ(v) by cℓ(v) and exchanges z⁺ and z⁻ in z(v→v′) and z(v′→v) for every
split v′; nothing else changes.

The *contraction* X/y along an oriented bit y of {v, v′}, with v and v′ not both simple, is defined
as follows. If y = z⁻, reverse v and contract along z⁺; reversing v′ instead gives the same result
with the merged vertex reversed. Otherwise X/y has vertex set (V(X) ∖ {v, v′}) ⊔ {u}; u is split
when v and v′ are, and simple otherwise; ℓ(u) = ℓ(v) + ℓ(v′) when u is split, and ℓ(u) = ρ(ℓ(v_s)) +
ℓ(v_n) when u is simple, v_s being the split and v_n the simple one of v, v′. For every other vertex
o, the residue z(o→u) is z(o→v) + z(o→v′), computed coordinatewise when u and o are split, and with
z⁺ + z⁻ in place of z(o→v_s) when u is simple and o is split; z(u→o) is the value forced by
reciprocity; residues between other vertices are unchanged. No residue between v and v′ enters X/y;
this is the omission of the whole rational prime in OAI Proposition 7.9(2).

A *graph symbol* over 𝔄 is a function A from graph data to 𝔽₂ with:

- (G0) invariance under isomorphism and under reversal of any split vertex;
- (G1) contraction: for every datum X and oriented bit y of a pair {v, v′},
  A(X) + A(X^y) = A(X/y) when v, v′ are not both simple, and A(X) + A(X^y) = 0 when both are simple;
- (G2) isolation: A(X) = 0 whenever X has at least two vertices and a split vertex v with ℓ(v) = 0
  and z(o→v) = 0 for every o ≠ v.

For a set Γ of simple labels, A satisfies the *twin rule for Γ* if A(X ⊔ {q, q′}) = A(X) for every
datum X ⊔ {q, q′} in which X has at least one vertex, q and q′ are simple, ℓ(q) = ℓ(q′) ∈ Γ, and
z(o→q) = z(o→q′) for every split vertex o of X; the residues between q and q′ and between q, q′ and
simple vertices of X are arbitrary. The symbols, rules and twin rule are those that item 8.10 proves
for the coefficient symbols, through 3.2. (OAI §8 setup, pp. 66–67; Proposition 7.9, p. 64; the
rules as used in Theorem 8.3, p. 68.)

Its API is:

- the data with a given frame are the toggles X^E of any one of them, for a unique set E of oriented
  bits; so a frame and the outgoing residues along a chosen direction of each pair determine X;
- X/y is a graph datum, it is unchanged when residues between v and v′ are changed, and toggling
  commutes with contraction: for an oriented bit y′ of {v, o} or {v′, o}, (X^(y′))/y = (X/y)^(y″)
  with y″ the bit of {u, o} of the induced alignment (the single bit when u is simple), and bits of
  pairs disjoint from {v, v′} pass unchanged;
- a *contraction forest* on a frame is a partition of its vertices into clusters with at most one
  simple vertex each, with a spanning tree of each cluster whose edges are oriented bits;
  contracting its edges one at a time in any order gives the same datum X/Φ up to isomorphism and
  reversal of the merged vertices; a split cluster has label Σ_v c^(σ(v)) ℓ(v), where σ(v) counts
  mod 2 the z⁻ edges on the tree path from a root, and a simple cluster has label ρ(Σ split labels)
  plus its simple label;
- neutral merging: if v is split with ℓ(v) = 0 and z(o→v) = 0 for every o ∉ {v, v′}, then for
  either oriented bit y of {v, v′}, X/y is X with v deleted;
- a *compatible projection* Π from data over 𝔄 to data over 𝔄′ preserves vertex sets and kinds,
  sends split vertices of label 0 with zero incoming residues to such vertices, commutes with
  reversal up to reversal, sends each toggle to a toggle of the same pair and commutes with
  contraction; then A′ ∘ Π is a graph symbol over 𝔄 for every graph symbol A′ over 𝔄′.

**Checks.**

- In the rational alphabet with Λ = Λ₀ = 𝔽₂ and all forms zero, let A(X) be the determinant over 𝔽₂
  of the matrix with entries z(v→v′) off the diagonal and ℓ(v) + Σ_(v′) z(v→v′) on it. It is a graph
  symbol: it expands over spanning forests weighted by their edge bits and by the label sum of each
  tree, and the derivative in one bit is the same expansion for the contracted datum. On two
  vertices of labels 1 and 0 joined by the bit z, A = z and A(X/z) = 1.
- The function "A(X) = 1 exactly when X has one vertex" is not a graph symbol: on two vertices
  A(X) + A(X^z) = 0 while A(X/z) = 1.
- In a quadratic alphabet the two oriented bits of a split pair contract to labels ℓ(v) + ℓ(v′) and
  cℓ(v) + ℓ(v′); they differ when cℓ(v) ≠ ℓ(v), and both have rational projection
  ρℓ(v) + ρℓ(v′).

*Needs:* statement: Mathlib finite-dimensional 𝔽₂-vector spaces and `LinearMap.BilinForm`. Route:
none beyond the definitions.

### 3.2 Arithmetic realization of graph data

Let F be ℚ or a quadratic field and S a finite set of rational primes containing 2, the primes
ramified in F and, when F is quadratic, primes whose prime ideals generate the class group of F;
S_F is the set of places of F above S and above ∞. Put V_S(F) = {α ∈ F^×/F^(×2) : v_𝔭(α) even for
every finite 𝔭 ∉ S_F}, Mathlib's `IsDedekindDomain.selmerGroup` at n = 2.

The *arithmetic alphabet* 𝔄(F, S) is the following graph alphabet. Λ₀ = ∏\_(s ∈ S) ℤ_s^×/ℤ_s^(×2).
For F = ℚ it is rational, with Λ = Λ₀, ρ = 1 and ⟨m, m′⟩ = (m, m′)₂, the Hilbert symbol at 2. For F
quadratic, Λ = ∏\_(𝔰 ∈ S_F) F_𝔰^×/F_𝔰^(×2), c is the action of the nontrivial automorphism of F,
χ(m) = 1 exactly when the primes p ∉ S with local classes m are inert in F, and ρ(t) is the family
of local classes at S of N_(F/ℚ)(t)·u, where u is the signed product of primes of S with the sign
and the valuation parities of N_(F/ℚ)(t). The forms are ⟨t, t′⟩ = Σ_(𝔰 ∈ S_F) (t_𝔰, t′\_𝔰)\_𝔰, ⟨t,
m⟩₁ = Σ_(𝔰 ∈ S_F) (t_𝔰, m_𝔰)_𝔰 and ⟨m, m′⟩₀ = (m, m′)₂, with quadratic Hilbert symbols written
additively.

A *configuration* is a finite set U of rational primes outside S, unramified in F, with data: for
F = ℚ each p ∈ U is a split vertex with generator p; for F quadratic a prime p ∈ U split in F is a
split vertex with a chosen prime 𝔭 | p and a *generator* π_𝔭 ∈ F^× whose divisor away from S_F is 𝔭
(it exists since S_F generates the class group), and π̄_𝔭 generates 𝔭̄; a prime inert in F is a
simple vertex with generator p. Its graph datum X(U) over 𝔄(F, S) has as labels the local classes at
S_F of π_𝔭 (split vertices) and at S of p (simple vertices), and as residues: z⁺(p→q) and z⁻(p→q)
are the quadratic residue bits of π_𝔭 and π̄_𝔭 modulo the chosen place of q when p, q are split;
z(p→q) is the residue bit of π_𝔭 in 𝔽_(q²) for p split and q simple; z(p→q) is the bit of p modulo
the chosen place of q, that is the Legendre symbol (p/q), when p is simple or F = ℚ. A split vertex
of label 0 is *primary*: its generator is a square at every finite place of S_F and positive at
every real place. Prove:

1. X(U) satisfies reciprocity, so it is a graph datum, and 𝔄(F, S) is a graph alphabet; every
   element of Λ is the label of some split vertex, and every simple label of some simple vertex;
2. V_S(F) is finite and V_(S∪U)(F) = V_S(F) ⊕ ⟨π_𝔭, π̄_𝔭 (p ∈ U split), p (p ∈ U simple)⟩; for a
   split vertex q with chosen place 𝔮 and α ∈ V_S(F), the residue bit of α at 𝔮 is
   Σ_(𝔰 ∈ S_F) (π_𝔮, α)\_𝔰; so the restriction of Frob_𝔮 to F(√V_(S∪U)(F)) is determined by ℓ(q)
   and the residues z(p→q), p ∈ U; and for a simple q the restriction of Frob_q to ℚ(√V_(S∪U)(ℚ))
   is determined by ℓ(q), the labels of U and the residues z(p→q);
3. realization: let U be a configuration, Z a finite set of primes and Y a graph datum over 𝔄(F, S)
   whose restriction to the vertices of U is X(U). Then there is a configuration U′ ⊇ U with
   U′ ∖ U disjoint from Z and X(U′) ≅ Y by an isomorphism that is the identity on U;
4. symbols depend only on graph data: let 𝒜 be a function on configurations, invariant under the
   choices of places and generators, such that 𝒜(U ⊔ {q}) depends on the vertex q only through its
   kind and the restriction of its Frobenius to F(√V_(S∪U)(F)) (split q, at its chosen place) or to
   ℚ(√V_(S∪U)(ℚ)) (simple q). Then 𝒜(U) depends only on the isomorphism class of X(U), so
   𝒜 = A ∘ X for a unique function A on graph data over 𝔄(F, S);
5. for F quadratic, sending the datum of a configuration of split vertices to the datum over 𝔄(ℚ, S)
   of the same primes is a well-defined compatible projection (3.1) on data with only split
   vertices.

A primary vertex has rational label 0, so its prime is ≡ 1 mod 8, a square modulo every odd prime of
S, and split in every quadratic field unramified outside S. (OAI Lemma 8.1, p. 67, and the
realization of primary types, p. 68.)

A proof route. Part 1 is Hilbert reciprocity over F applied to (π_𝔭, π_𝔮), (π_𝔭, π̄_𝔮) and (π_𝔭, q),
and quadratic reciprocity over ℚ; only the two endpoint places and S_F contribute. Every label is
realized by part 3 with U = ∅. For part 2, the valuation sequence gives 0 → O_(S_F)^×/2 → V_S(F) →
Cl_(S_F)(F)[2] and the generator description; Frobenius at 𝔮 on F(√α) is the residue bit of α at 𝔮
(Tau Ceti `AlgHom.IsArithFrobAt.apply_eq_self_iff` with n = 2), and the formula for α ∈ V_S(F) is
the product formula for (π_𝔮, α). For part 3 adjoin new vertices one at a time, prescribing their
outgoing residues to the vertices already present; reciprocity then gives the incoming ones. For F
quadratic and a new split vertex of label t, choose β₀ ∈ F^× with local class t at the finite places
of S_F, signs t at the real ones, and the prescribed square classes of units at the places above the
present vertices (Tau Ceti `TauCeti.GlobalNumberFields.exists_fieldUnit_isSquare_div_at_places`);
let 𝔞 be the part of (β₀) away from S_F and 𝔪 the modulus made of high powers of the finite places
of S_F, the places above the present vertices and the real places. A prime 𝔮 of degree one, outside
Z, in the ray class of 𝔞 modulo 𝔪 is 𝔞(γ) with γ ≡ 1 mod^× 𝔪, and π_𝔮 = β₀γ is a generator with the
prescribed data. Such primes exist: the primes whose Frobenius in the ray class field of 𝔪 is the
class of 𝔞 have positive Dirichlet density (Chebotarev Layer 10,
`NumberField.Chebotarev.hasDirichletDensity_frobeniusPrimeSet`; ClassFieldTheory Layer 13,
`TauCeti.ClassFieldTheory.rayClassArtinEquiv`, and Layer 11 for the Artin symbol of an unramified
prime), and primes of degree two have density zero. A new simple vertex, and every new vertex when
F = ℚ, is a prime in prescribed classes modulo 8, the odd primes of S and the primes of U, chosen by
the Chinese remainder theorem and Dirichlet's theorem (Mathlib
`Nat.forall_exists_prime_gt_and_modEq`). Part 4: given U, U′ with X(U) ≅ X(U′), first replace U′ by
a disjoint configuration with the same datum, then replace the vertices of U one at a time by fresh
bridge primes that have, by part 3, the datum of the replaced vertex relative to both sides; each
step preserves 𝒜 by the hypothesis and part 2. Part 5: (p/q) is the sum of the two oriented bits of
p at q and of the residue at q of the signed S-unit N(π_𝔭)/p, which part 2 expresses through ℓ(q)
and ℓ(p); norms are multiplicative along products of generators.

**Checks.**

- F = ℚ, S = {2}: Λ₀ = ℤ₂^×/ℤ₂^(×2) is the group of classes mod 8, and ⟨m, m′⟩ = 1 exactly when
  m ≡ m′ ≡ 3 mod 4. For p = 3, q = 7: z(3→7) = 1 (3 is not a square mod 7), z(7→3) = 0, and their
  sum is ⟨3, 7⟩ = 1.
- F = ℚ, S = {2}: the primary vertices are the primes p ≡ 1 mod 8, such as 17, which splits in
  ℚ(i), ℚ(√2) and ℚ(√−2).
- F = ℚ(i), S = {2}: the vertex 5 with π = 2 + i and the vertex 13 with chosen place (3 + 2i), where
  i ≡ 5: z⁺(5→13) = 1 (7 is not a square mod 13) and z⁻(5→13) = 0 (10 is). Their sum is the bit of
  the Legendre symbol (5/13) = −1, as part 5 requires since N(2 + i) = 5. The reverse residues are
  z⁺(13→5) = 0 and z⁻(13→5) = 1.

*Needs:* statement: Mathlib `IsDedekindDomain.selmerGroup`, Hilbert symbols of local fields
(ClassFieldTheory Layer 14). Route: Tau Ceti `IsDedekindDomain.finite_selmerGroup_of_numberField`,
`AlgHom.IsArithFrobAt.apply_eq_self_iff`,
`TauCeti.GlobalNumberFields.exists_fieldUnit_isSquare_div_at_places` (GlobalNumberFields Layer 1),
`TauCeti.ClassFieldTheory.hilbertProductFormula` (ClassFieldTheory Layer 14),
`TauCeti.ClassFieldTheory.rayClassArtinEquiv` (ClassFieldTheory Layers 11 and 13; GlobalNumberFields
Layer 2), `NumberField.Chebotarev.hasDirichletDensity_frobeniusPrimeSet` (Chebotarev Layer 10);
Mathlib `legendreSym.quadratic_reciprocity`, `Nat.forall_exists_prime_gt_and_modEq`.

### 3.3 Witnesses and partitionable graphs

Let A be a graph symbol over 𝔄. Define: a *witness* is a datum with at least one vertex on which A
is 1. For a datum X and a set Ω of its vertices, the *terminals*, let B_Ω be the set of oriented
bits of pairs in Ω. The *terminal function* f_(X,Ω) : 𝔽₂^(B_Ω) → 𝔽₂ is E ↦ A(X^E), and the
*terminal polynomial* is its unique representative in `MvPolynomial B_Ω (ZMod 2)` of degree at most
one in each variable. For y ∈ B_Ω put Δ_y f(E) = f(E) + f(E + y), and Δ_T = ∏_(y ∈ T) Δ_y for a
finite set T. A frame Ξ is *partitionable* for A if there are a contraction forest Φ on Ξ (3.1) and
a datum X₀ with frame Ξ such that X₀/Φ is a witness; the pair (Φ, X₀) is a *contraction
certificate*. Only the frame is constrained: a datum X with frame Ξ need not have X/Φ a witness
itself. (OAI Definition 8.2 and the terminal polynomial, p. 68; the partitionable lists of §9,
p. 77.)

Its API is:

- the multilinear representative exists and is unique (Mathlib `MvPolynomial.restrictDegree`,
  `MvPolynomial.evalᵢ`, `MvPolynomial.range_evalᵢ`, `MvPolynomial.ker_evalₗ`);
- on representatives Δ_y is the formal partial derivative in y; the Δ_y commute and Δ_y Δ_y = 0;
- f(E + E₀) = Σ_(T ⊆ E₀) (Δ_T f)(E) for all E and finite E₀;
- f is nonzero exactly when its representative is; a nonzero representative of degree d has a
  monomial of degree d with coefficient 1, and Δ over the variables of that monomial is the constant
  function 1; a function with a nonzero iterated difference is nonzero;
- f_(X^E, Ω)(E′) = f_(X, Ω)(E + E′) for E ⊆ B_Ω, so whether f_(X,Ω) vanishes depends only on the
  frame and on the residues not in B_Ω.

**Checks.**

- For f = (1 + z₁)(1 + z₂), the representative is 1 + z₁ + z₂ + z₁z₂ and Δ_(z₁) Δ_(z₂) f = 1.
- For the determinant symbol of 3.1 on vertices v₁, v₂, v₃ of labels 1, 0, 0 and the forest joining
  v₁ and v₂ by their bit, A(X/Φ) = z(v₃→v₁) + z(v₃→v₂). The frame is partitionable, but a datum with
  z(v₃→v₁) = z(v₃→v₂) is not itself certified by this forest.

*Needs:* statement: §3.1; Mathlib `MvPolynomial.restrictDegree`. Route: Mathlib
`MvPolynomial.evalᵢ`, `MvPolynomial.range_evalᵢ`, `MvPolynomial.ker_evalₗ`, `MvPolynomial.pderiv`.

### 3.4 Differences of a graph symbol along forests

Let A be a graph symbol, X a datum and E a finite set of oriented bits of X; put Δ_E A(X) = Σ_(E′ ⊆
E) A(X^(E′)), and let Γ_E be the multigraph on V(X) with one edge for each element of E. Prove:

1. if Γ_E is a forest and no component contains two simple vertices, Δ_E A(X) = A(X/Φ_E), where Φ_E
   is the contraction forest whose clusters are the components of Γ_E, with the edges of E as
   trees; in particular Δ_E A(X) depends on the residues of X only through residues between
   different components, and on those through the sums that define X/Φ_E;
2. if Γ_E is a forest and some component contains two simple vertices, Δ_E A(X) = 0;
3. if Γ_E contains a cycle, Δ_E A(X) = 0; this includes the case where E contains both oriented bits
   of one pair, and holds whatever alignments the edges of the cycle carry.

(OAI Lemma 8.4, p. 69.)

A proof route: induct on #E using (G1) and the commutation of toggles with contraction (3.1). For 2,
contract the edges of a component in an order in which some step joins two clusters that both
contain a simple vertex; that step is a bit between two simple vertices, which (G1) sends to 0.
For 3, first contract a spanning forest of Γ_E; each remaining edge then joins two vertices of one
cluster, and the contracted datum does not depend on it, because no residue between the two merged
vertices enters X/y.

Its API is:

- if a frame is partitionable for A, then for every datum X with that frame the terminal function
  f_(X, V(X)) is nonzero: for a certificate (Φ, X₀), Δ over the edges of Φ of f_(X₀, V(X₀)) at 0 is
  A(X₀/Φ) = 1, and X = X₀^E for some E (3.3).

**Checks.**

- For the determinant symbol of 3.1 on three vertices of labels 1, 0, 0 and one bit z_(ij) per
  pair, A = z₁₂z₂₃ + z₁₂z₁₃ + z₁₃z₂₃, one term for each spanning tree. So Δ_(z₁₂) Δ_(z₂₃) A = 1, the
  value at the one-vertex datum of label 1, while Δ_(z₁₂) Δ_(z₂₃) Δ_(z₁₃) A = 0.

*Needs:* statement: §§3.1, 3.3. Route: §3.1 (G1), whole-prime omission and the contraction API.

### 3.5 Networks of new vertices and the matrix-tree identities

Let A be a graph symbol over 𝔄 and X a datum with at least one vertex; its vertices are *old*. A
*network* 𝒩 on X is a finite set I of new split vertices of label 0, a sign σ_a ∈ {+, −} at every
split old vertex a, and a set P of *programmed pairs*, each a pair of new vertices or a pair {i, a}
with i new and a old; no programmed pair joins two old vertices. X + 𝒩 is the datum extending X by I
in which the programmed bit of each programmed pair is 1 and every other bit involving a new vertex
is 0, the programmed bit being z⁺ on a pair of new vertices, z^(σ_a) on {i, a} for split a, and the
single bit otherwise; residues involving new vertices are symmetric, by reciprocity with label 0.
For f(E) = A(X^E), E a set of oriented bits between old vertices, put (𝒩f)(E) = A(X^E + 𝒩). Let Q be
the matrix over 𝔽₂ on I with Q_ij = 1 exactly when {i, j} ∈ P (i ≠ j) and Q_ii the number of
programmed pairs at i mod 2, and let γ_a ∈ 𝔽₂^I have (γ_a)_i = 1 exactly when {i, a} ∈ P. Prove:

1. 𝒩f = 𝒪_𝒩 f with 𝒪_𝒩 = Σ_T Δ_(F_T), the sum over the sets T ⊆ P that form a forest on I ⊔ V(X)
   in which every component containing a new vertex contains an old one; F_T is any forest of
   oriented bits on the old vertices with the same components among old vertices and the alignments
   σ_a σ_(a′) between old vertices a, a′ of one component, and the term is 0 when a component
   contains two simple old vertices. The *degree* of the term is the number of edges of F_T;
2. if 𝒩₁ and 𝒩₂ are networks on X with disjoint new vertex sets and no programmed pair between
   them, then on the functions E ↦ A(X^E) the network 𝒩₁ ∪ 𝒩₂ (all bits between their new
   vertices 0) acts by 𝒪_(𝒩₁) 𝒪_(𝒩₂); an operator all of whose terms have degree larger than the
   degree of the terminal polynomial of f kills f;
3. the degree-zero part of 𝒪_𝒩 is det Q, and the degree-one part is
   Σ_(a, a′) (γ_aᵀ adj(Q) γ_(a′)) Δ_(y(a, a′)) over unordered pairs of distinct old vertices, where
   y(a, a′) is the oriented bit of {a, a′} of alignment σ_a σ_(a′), and terms with a, a′ both
   simple are 0;
4. the all-minors matrix-tree identities, over any commutative ring R. Let V = I ⊔ Ω be finite and w
   a symmetric R-valued function on pairs of distinct vertices with w(a, a′) = 0 for a, a′ ∈ Ω; let
   L be its Laplacian (L_vv = Σ_(o ≠ v) w(v, o), L_vo = −w(v, o)), Q = L on I × I, γ_a = (w(i,
   a))\_(i ∈ I) and w(F) = ∏\_(e ∈ F) w(e). Then (i) det Q = Σ w(F) over the spanning forests F of the
   complete graph on V in which every tree contains exactly one vertex of Ω; (ii) adj(Q)\_ij = Σ w(F)
   over the spanning forests in which i and j (possibly equal) lie in one tree containing no vertex
   of Ω and every other tree contains exactly one vertex of Ω; (iii) for distinct a, a′ ∈ Ω, γ_aᵀ
   adj(Q) γ_(a′) = Σ w(F) over the spanning forests in which a and a′ lie in one tree containing no
   other vertex of Ω and every other tree contains exactly one vertex of Ω; (iv) for every square
   matrix M over R, vectors γ, γ′ and d ∈ R, det [[M, γ′], [γᵀ, d]] = d·det M − γᵀ adj(M) γ′.

Parts 1–3 over 𝔽₂ are parts (i) and (iii) of 4 for the indicator function of P. (OAI Lemma 8.5,
pp. 70–72; Chaiken 1982 for the all-minors theorem.)

A proof route. For 1, expand f(E + 𝟙) over the subsets of P as in 3.3, with the programmed bits as
variables and all of them 0 at the base point. §3.4 kills the cyclic terms and evaluates the
forest terms; a component with no old vertex contracts to a vertex of label 0 with zero residues,
killed by (G2); in the remaining components the new vertices disappear by neutral merging (3.1), so
the term is the contraction of the old vertices along any tree with the induced alignments. For 2,
the forests of 𝒩₁ ∪ 𝒩₂ are unions of forests of the two networks, a union with a cycle through old
vertices is killed by 3.4 on both sides, and Δ_y lowers the degree of a multilinear polynomial.
Part 3 counts the terms of degree zero and one with parts 4(i) and 4(iii). For 4(iv), expand along
the last row and the last column (Mathlib `Matrix.det_succ_row`, `Matrix.det_succ_column`,
`Matrix.adjugate_fin_succ_eq_det_submatrix`). For 4(i)–(iii), write L = D diag(w) Dᵀ with D the
oriented incidence matrix of the complete graph and apply Cauchy–Binet (Tau Ceti
`TauCeti.det_mul_transpose_eq_sum_plucker_mul`) to rows Y and columns Y′ of equal size:
det L[Y, Y′] = Σ_F w(F) det D[Y, F] det D[Y′, F]. The minor lemma says det D[Y, F] is ±1 when F is a
forest each of whose trees contains exactly one vertex outside Y, and 0 otherwise. Take Y = Y′ = I
for (i). For (iii) take Y = I ∪ {a} and Y′ = I ∪ {a′}, a and a′ last: on a counted F the rows of the
tree through a and a′ sum to zero on its columns, so det D[Y, F] = −det D[Y′, F] and
det L[Y, Y′] = −Σ w(F), while (iv) with γ = −γ_a, γ′ = −γ_(a′), d = 0 gives
det L[Y, Y′] = −γ_aᵀ adj(Q) γ_(a′). Part (ii) is the same argument with Y = I ∖ {j}, Y′ = I ∖ {i}.
LaplacianSpectraAndSpanningTrees §2.2 proves (i) for real weights and states the minor lemma for
Y = Y′ as a route step; DirectedMatrixTreeAndBEST §§2.1–2.3 proves the one-root case over every
commutative ring. Both exclude non-principal minors from their scope, so (ii)–(iv) and the minor
lemma for Y ≠ Y′ are targets here.

**Checks.**

- The path a₀ − 1 − a₁ − 3 − 2 (OAI p. 72): over 𝔽₂, Q = [[0, 0, 0], [0, 1, 1], [0, 1, 0]],
  γ_(a₀) = (1, 0, 0) and γ_(a₁) = (1, 0, 1); det Q = 0, adj Q has its only nonzero entry at (1, 1),
  and γ_(a₀)ᵀ adj(Q) γ_(a₁) = 1, so the network acts by Δ_z with no constant term. Over ℤ with unit
  weights, Q = [[2, 0, 0], [0, 1, −1], [0, −1, 2]] has det Q = 2, the forests {a₀1, a₁3, 32} and
  {1a₁, a₁3, 32}, and the pair coefficient is 1, the path itself.
- The full Laplacian on I ⊔ Ω has determinant 0 for every network; grounding at the old vertices is
  what makes the constant term count rooted forests.
- Identities (i)–(iv) hold for random integer weights with up to four internal and three terminal
  vertices, singular Q included, and (iv) for random integer matrices up to size 5.

*Needs:* statement: §§3.1, 3.3; Mathlib `Matrix.det`, `Matrix.adjugate`. Route: §3.4; Tau Ceti
`TauCeti.det_mul_transpose_eq_sum_plucker_mul`; Mathlib `Matrix.det_succ_row`,
`Matrix.det_succ_column`, `Matrix.adjugate_fin_succ_eq_det_submatrix`, `Matrix.det_updateRow_add`;
LaplacianSpectraAndSpanningTrees §§2.1–2.2 and DirectedMatrixTreeAndBEST §§2.1–2.3 for the
principal and one-root cases.

### 3.6 Singular and nonsingular programs

Define: an *addressed datum* of dimension b ≥ 1 is a graph datum Y whose vertices are split into
*terminals* and *stationary* vertices, with an *activation* for every terminal: a nonzero linear
form μ_a on 𝔽₂^b, or the mark *always*. At x ∈ 𝔽₂^b the datum Y_x is the restriction of Y to the
stationary vertices, the terminals marked always and the terminals with μ_a(x) = 1; the terminal
function at x is that of Y_x with respect to its terminals (3.3). New vertices with nonzero
activations are absent at 0.

Fix an addressed datum Y of dimension b, a target x_* ≠ 0, distinct terminals a₀, a₁ present at x_\*,
and an oriented bit z of {a₀, a₁}. Either every terminal is marked always (stationary case), or
every terminal has a nonzero activation and every nonzero linear form is the activation of some
terminal (moving case). Choose a basis λ₁, …, λ_b of (𝔽₂^b)^* with λ_i(x_\*) = 1 for every i. A
*program* is a network (3.5) on Y with 3b new vertices (i, k), 1 ≤ i ≤ b, 1 ≤ k ≤ 3, the vertex (i,
k) activated by λ_i. In block i of 𝔽₂^(3b) = ⊕\_i 𝔽₂³ use the basis e_i = (1, 1, 1), f_i = (1, 0, 0),
g_i = (0, 1, 0). For b × b matrices T and B over 𝔽₂, B symmetric, let Q be the symmetric bilinear
form for which the e_i are orthonormal and orthogonal to all f_j, g_j, Q(f_i, f_j) = 0, Q(f_i,
g_j) = T_ij and Q(g_i, g_j) = B_ij; Q also denotes its matrix in the coordinates of 𝔽₂^(3b). Put
h_i = Q e_i, which is supported on block i, and let γ_* be the vector with γ_\*·f₁ = 1 and γ_\*·e_j =
γ_\*·g_j = γ_\*·f_(j′) = 0 for all j and all j′ ≠ 1. The programmed pairs are the pairs of new
vertices with Q-entry 1 off the diagonal, and the pairs {(i, k), a} with (γ_a)\_(i,k) = 1, where γ_a
is the sum of the h_i over the blocks i whose *anchor* is a, plus γ_* if a is a₀, a₁ or a₂. The
anchor of block i is a terminal with activation λ_i, or one fixed terminal in the stationary case;
a₂ is a terminal with activation α + β when the activations α, β of a₀, a₁ differ, and there is no
a₂ when α = β or in the stationary case. The signs are σ_(a₁) = the alignment of z and + elsewhere.

The *singular program* 𝒮 has T = 1 + C and B = E₁₁, where C_(i+1,i) = 1 with indices mod b (for
b = 1, T = 0 and B = 1). The *nonsingular programs* 𝒩^(ε), ε ∈ 𝔽₂, have T = 1 + N and B = εE_bb,
where N_(i+1,i) = 1 for i < b. Write 𝒪_x for the operator by which the part of a program present at
x acts on the terminal function at x, and O_(≥d) for a sum of terms of degree at least d (3.5).
Prove:

1. at every x the matrix Q of 3.5 for the present part is the principal restriction Q_J of Q to the
   blocks J = {i : λ_i(x) = 1}: the present columns γ_a sum to the row sums of Q_J;
2. 𝒪^𝒮_(x_\*) = Δ_z + O_(≥2), and 𝒪^𝒮_x = 1 + O_(≥1) for x ≠ x_*;
3. 𝒪^(𝒩^(ε))\_x = 1 + O_(≥1) for all x and ε, and 𝒪^(𝒩^(1))\_x + 𝒪^(𝒩^(0))\_x is Δ_z + O_(≥2) at
   x = x_* and O_(≥2) at x ≠ x_*.

(OAI Lemma 8.6 and the construction before it, pp. 71–72.)

A proof route, through 3.5(3). The blocks are all present exactly at x_\*. For 𝒮: a proper principal
restriction of C is a union of directed paths, so T_J and H_J = [[0, T_J], [T_Jᵀ, B_J]] are
invertible with determinant 1, and det Q_J = 1 off x_\*. For J = all blocks, ker T = ker Tᵀ = ⟨𝟙⟩,
the radical of Q is spanned by r = Σ_i f_i (summing Tᵀu + Bv = 0 uses 𝟙ᵀB𝟙 = 1), and adj Q = r rᵀ in
characteristic two; h_i·r = 0 and γ_\*·r = 1, so the constant is 0 and the only pair coefficient is
that of a₀, a₁ (a₂ is absent at x_\*). For 𝒩^(ε): every T_J is invertible and H(T, B)^(−1) = [[T^(−ᵀ)
B T^(−1), T^(−ᵀ)], [T^(−1), 0]]; Q_J^(−1) h_i = e_i, so pairings with anchors do not depend on ε,
and the change of γ_\*ᵀ Q_J^(−1) γ_* is ((T_J^(−1))_(b1))², which is 1 exactly when J contains the
whole path 1, …, b.

**Checks.**

- b = 1, x_* = 1, T = 0, B = 1: the form is diag(1, 0, 1) in the basis (e, f, g); in coordinates
  Q = [[0, 0, 0], [0, 1, 1], [0, 1, 0]], h = (0, 0, 1) and γ_* = (1, 0, 1). With a₀ as anchor,
  γ_(a₀) = (1, 0, 0) and γ_(a₁) = (1, 0, 1): the path of the check in 3.5.
- b = 2: 1 + C = [[1, 1], [1, 1]] has kernel ⟨(1, 1)⟩ and invertible 1 × 1 restrictions; 1 + N =
  [[1, 0], [1, 1]] is its own inverse with (2, 1) entry 1, and no proper restriction has that entry.
- For b ≤ 5 (every target for b ≤ 3), with α = β and α ≠ β and with random choices of (f_i, g_i) and
  of the nonzero entry of B in 𝒮, direct computation of det Q_J and of all γ_aᵀ adj(Q_J) γ_(a′)
  confirms 1–3.

*Needs:* statement: §3.5. Route: §3.5(3); Mathlib `Matrix.det_permute` and
`Matrix.det_fromBlocks_zero₂₁` (exchange the two block rows of H, then take the triangular
determinant), `Matrix.adjugate`, `Matrix.mul_adjugate`.

### 3.7 The address theorem

Let A₁ and, possibly, A₂ be graph symbols over 𝔄, b ≥ 1 and Y an addressed datum of dimension b
(3.6), in one of two cases:

1. stationary: one symbol, all terminals marked always, at least one terminal, and a nonzero
   terminal function;
2. moving: one or two symbols, every terminal with a nonzero activation, every nonzero linear form
   the activation of some terminal, and at each x ≠ 0 the terminal function of each symbol at x
   nonzero.

Prove that there is an addressed datum Y′ ⊇ Y with the following properties: its new vertices are
terminals, split, of label 0, with nonzero activations; Y′ restricts to Y on the vertices of Y;
every residue between a new vertex and a stationary vertex is 0; and A_k(Y′_x) = 1 for every x ≠ 0
and every k. Stationary vertices may be present in both cases. A nonzero iterated difference of a
terminal function, in particular a partitionable frame (3.4), suffices for the nonvanishing
hypothesis. The statement is finite for each b; Layer 9 realizes the new vertices by fresh primes
with 3.2(3). (OAI Theorem 8.3, p. 68, proof pp. 73–74.)

A proof route. One symbol: at each x ≠ 0 choose a monomial with coefficient 1 in the top
homogeneous part of the terminal polynomial P_x, of degree d_x, and for each of its variables add a
singular program targeted at x, all programs with disjoint new vertices. At x the d_x programs
targeted there have no constant term, so every surviving term spends at least d_x degrees, and one
more kills P_x (3.5(2)); only the designated degree-one terms and the constants 1 of the other
programs survive, and their value is the chosen coefficient 1. Two symbols: multiply the top parts
P_x^top R_x^top in the polynomial ring 𝔽₂[z], before any Boolean reduction; it is a domain, so some
monomial M_x = ∏ z^(ν_xz), ν_xz ∈ {0, 1, 2}, Σ_z ν_xz = d_x + e_x, has coefficient 1. Add a singular
program for each ν_xz = 2 and a nonsingular pair 𝒩^(ε_xz) for each ν_xz = 1, and let Φ(ε) be the
product over x ≠ 0 of the two final values. In Σ_ε Φ(ε) a term using only the constant of some
nonsingular program cancels; the minimum costs add up to the budget D = Σ_(x ≠ 0)(d_x + e_x), so
every surviving term spends exactly one degree in each factor at the target of each singular
program, and exactly one degree in one factor for each nonsingular program, which after summing ε
is Δ_z at its target. The surviving sum at x is
Σ_(J ⊆ Z₁) [z_(Z₂) z_J] P_x^top · [z_(Z₂) z_(Z₁∖J)] R_x^top = [M_x](P_x^top R_x^top) = 1, with Z_ν
the variables of exponent ν; the product over x is 1, so some ε gives value 1 at every x ≠ 0.

**Checks.**

- If both top forms at some x are a single variable z, their product in 𝔽₂[z] is z², which one
  singular program allocates, one degree to each factor; the Boolean reduction z would leave one
  factor undifferentiated.
- With the determinant symbols of 3.1 (one or two label forms w on Λ = 𝔽₂²), b ≤ 3, up to two extra
  terminals and with or without a stationary vertex, the construction above gives value 1 at every x
  ≠ 0 in each of 93 random instances (61 with one symbol, 32 with two), and Σ_ε Φ(ε) = 1 in each
  two-symbol instance.

*Needs:* statement: §§3.1, 3.3, 3.6. Route: §§3.4–3.6; Mathlib's `IsDomain (MvPolynomial σ R)`
instance and `MvPolynomial.coeff`.

### 3.8 Witnesses of least size

Let A be a graph symbol over 𝔄. Prove:

1. if A has a witness all of whose vertices are split, and r ≥ 1 is the least number of vertices of
   such a witness, then on data with r vertices, all split, A depends only on the frame;
2. let 𝔄 be quadratic and let A satisfy the twin rule for a nonempty set Γ of simple labels; for
   s ≥ 0 let r(s) ∈ ℕ ∪ {∞} be the least number of split vertices of a witness with exactly s simple
   vertices. If some witness has a number of simple vertices of parity π, there are r_π ≥ 0 and
   s_π ≥ 1 with s_π ≡ π mod 2 such that r(s) = r_π for every s ≥ s_π with s ≡ π; on data with r_π
   split and s such simple vertices, A depends only on the frame; and a witness with these counts
   stays a witness when any number of disjoint pairs of simple vertices with equal labels in Γ and
   equal residues from the split vertices is added.

A witness with r vertices as in 1, or with r_π split and s ≥ s_π simple vertices as in 2, is a
*minimum seed*. (OAI Lemma 9.3, p. 76.)

A proof route. For 1, a bit derivative of an r-vertex datum is A of an (r − 1)-vertex datum (3.4),
nonempty when r ≥ 2 and so not a witness; for r = 1 there are no bits. For 2, twin insertion gives
r(s + 2) ≤ r(s), so r stabilizes on each parity class; at the stable counts a derivative in a bit
with a split endpoint lowers the split count and keeps s ≥ 1 simple vertices, and a derivative in a
bit between simple vertices is 0 by (G1).

**Checks.**

- In a rational alphabet with all forms zero, for any g : Λ → 𝔽₂ with g(0) = 0 the forest symbol
  A(X) = Σ_F ∏\_(e ∈ F) z_e ∏\_(trees T of F) g(Σ_(v ∈ T) ℓ(v)), over spanning forests F of the
  complete graph with one bit z_e per pair, is a graph symbol (the determinant of 3.1 is the case of
  linear g). For Λ = 𝔽₂², g the indicator of (1, 0), one vertex of label (1, 0) is a witness, so r =
  1; on two vertices of labels (1, 1) and (0, 1), A = z depends on the bit, so the conclusion of 1
  does not extend above the minimum.

*Needs:* statement: §§3.1, 3.3. Route: §3.4.

### 3.9 Partitionable frames from a bounded supply of labels

Let A be a graph symbol over 𝔄 and call the label sum Σ_(split v) ρℓ(v) + Σ_(simple v) ℓ(v) ∈ Λ₀ of
a frame its *rational total*. Prove:

1. let 𝔄 be rational, let r and a minimum seed with labels ℓ₁, …, ℓ_r be as in 3.8(1). Every frame
   with at least r vertices, rational total ℓ₁ + ⋯ + ℓ_r, and r − 1 distinct vertices labelled
   ℓ₁, …, ℓ_(r−1) is partitionable for A;
2. let 𝔄 be quadratic, χ′ a nonzero linear form on Λ₀ (χ′ = χ allowed), Γ = {m : χ(m) = χ′(m) = 1},
   and let A satisfy the twin rule for Γ. Call a split vertex v a *donor* if χ′(ρℓ(v)) = 1 and a
   simple vertex v *bad* if χ′(ℓ(v)) = 0. Let X₀ be a minimum seed as in 3.8(2), with split labels
   ℓ₁, …, ℓ_r and simple labels m₁, …, m_(s₀). There is N, depending only on 𝔄, χ′ and these labels,
   such that every frame with (a) r split *anchors* labelled ℓ₁, …, ℓ_r up to c, (b) the rational
   total of X₀, (c) at least s₀ simple vertices, (d) for every a ∈ ker χ at least N split
   non-anchors with ρℓ = a, and (e) if χ′ ≠ χ, at least N more donors than bad vertices, is
   partitionable for A, by a contraction forest whose clusters are the anchors and stars joining
   each simple vertex to some split vertices.

N does not depend on the number of vertices of the frame. The statement is applied in Layer 9 to
alphabets whose labels are refined by finitely many further characters, so that twin pairs match on
the refined labels; and when A = A′ ∘ Π for a compatible projection Π (3.1), it suffices to match
the seed after Π. (OAI Lemma 9.4, p. 77.)

A proof route. For 1, keep the r − 1 named vertices as singletons and merge all others into one
cluster; its label is forced by the total to be ℓ_r, and 3.8(1) makes the bits immaterial. For 2:
take N = r + (s₀ + #Γ)(#ker χ + 1) and reserve s₀ + #Γ split non-anchors of each rational shift
a ∈ ker χ; if χ′ ≠ χ, (e) leaves a distinct unreserved donor for each bad simple vertex, and
attaching it makes every simple cluster label lie in Γ;
pair simple clusters of equal labels; break pairs or, using shifts in ker χ ∩ ker χ′, make new pairs
until exactly s₀ clusters are unpaired (possible by (c) and because the simple count has the parity
of s₀, the rational total fixing it); shift s₀ − 1 of them to m₁, …, m_(s₀−1) using ker χ = ρ(Λ),
which acts transitively on simple labels; attach every remaining split vertex to the last one, whose
label is then forced to be m_(s₀). The contracted datum has the counts of X₀ plus twin pairs with
labels in Γ, so it is a witness by 3.8(2); fewer than s₀ + #Γ shifts of each kind are used.

**Checks.**

- If χ′ = χ every simple label is in Γ and no donors are needed; if χ′ ≠ χ, attaching a donor v to
  a bad simple vertex v′ gives the label ρℓ(v) + ℓ(v′), with χ = 1 and χ′ = 1.
- For 1 with r = 1 the condition reads: at least one vertex and rational total ℓ₁; the single
  cluster of all vertices has label ℓ₁. With r = 2, the frame (ℓ₁, a, ℓ₂ + a) is partitionable for
  every a ∈ Λ, by merging the last two vertices.

*Needs:* statement: §§3.1, 3.3, 3.8. Route: §§3.4, 3.8.

### 3.10 Packets of labels with total zero

In the setting of 3.9 assume that the rational total of the minimum seed is 0. Prove that there is a
finite list P of labels with kinds (a *packet*) with rational total 0 such that, for every k ≥ 1,
the frame made of k disjoint copies of P satisfies the hypotheses of 3.9(1) or 3.9(2), hence is
partitionable; for χ′ ≠ χ the excess of donors over bad vertices in P can be made as large as
desired. P can be built from the seed labels, one split label of each rational shift a ∈ ker χ and,
when χ′ ≠ χ, one donor label, so it satisfies every condition on labels that these satisfy. (OAI
Lemma 9.5, p. 78.)

A proof route. Take ample copies of the anchor labels, of the chosen shift labels, of s₀ simple
labels and of donors exceeding the possible bad vertices by the margin of 3.9(2)(e), and then
duplicate the whole list: duplication makes every rational coordinate of the total zero and doubles
the donor excess, and a union of k ≥ 1 copies only increases each supply.

**Checks.**

- For 3.9(1) with seed labels ℓ₁, ℓ₂, ℓ₁ + ℓ₂ (r = 3, total 0) the seed itself is a packet: k ≥ 1
  copies have total 0 and 3k ≥ 3 vertices, among them vertices labelled ℓ₁ and ℓ₂.

*Needs:* statement: §3.9. Route: §3.9.

### 3.11 Changing the orientation of split primes

Let K be an imaginary quadratic field and S₀ a finite set of rational primes containing 2 and the
primes ramified in K. Let V₀ = Gal(K_(S₀)/K), where K_(S₀) is the maximal elementary abelian
2-extension of K unramified outside the primes above S₀, with the action c of complex conjugation by
conjugation. For primes p₁, …, p_n ∉ S₀ split in K, with chosen primes 𝔭_i | p_i, put
τ = Σ_i Frob_(𝔭_i) ∈ V₀. Prove:

1. V₀ is finite, and for every finite-dimensional 𝔽₂-vector space W with an involution c, the
   common kernel in W of the linear forms f with f ∘ c = f is (1 + c)W;
2. if Σ_i ψ(Frob_(p_i)) = 0 for every quadratic character ψ of Gal(ℚ̄/ℚ) unramified outside S₀, then
   τ ∈ (1 + c)V₀;
3. replacing 𝔭_i by 𝔭̄_i changes τ by (1 + c)Frob_(𝔭_i) and does not change the Frobenius class of
   p_i over ℚ; so if every element of V₀ is Frob_(𝔭_i) for some i, every element of (1 + c)V₀ is the
   change of τ under one such replacement.

(OAI Lemma 9.13, p. 85.)

A proof route. V₀ is dual to the group of quadratic characters of K unramified outside S₀, finite by
Tau Ceti `TauCeti.finite_unramifiedOutsideKummerCohomology`. In 1, f ∘ c = f exactly when f vanishes
on (1 + c)W, so the common kernel is the double annihilator of (1 + c)W. For 2, a character ψ of
Gal(ℚ̄/K) unramified outside S₀ with ψ ∘ c = ψ extends to Gal(ℚ̄/ℚ) with value 0 at a complex
conjugation, and stays unramified outside S₀ because inertia at primes outside S₀ lies in
Gal(ℚ̄/K); ψ(Frob_(𝔭_i)) is the extension's value at Frob_(p_i). So τ is killed by the c-invariant
characters, and 1 applies. Part 3 holds because Frob_(𝔭̄) = c Frob_𝔭 c⁻¹ restricts to Frob_p.

**Checks.**

- W = 𝔽₂² with c swapping the coordinates: (1 + c)W = ⟨(1, 1)⟩, the invariant forms are 0 and
  x + y, and their common kernel is ⟨(1, 1)⟩; with c = 1, (1 + c)W = 0 and every form is invariant.
- K = ℚ(i), S₀ = {2}: V₀ is dual to ⟨i, 1 + i⟩ ⊂ K^×/K^(×2), c fixes i and sends 1 + i to i(1 + i),
  and (1 + c)V₀ is the set of forms vanishing at i. For one prime p ≡ 1 mod 8 the rational total is
  zero and i is a square modulo 𝔭 (p = 17, 41, 73); for p ≡ 5 mod 8, (2/p) = −1 and i is not a
  square (p = 5, 13, 29).

*Needs:* statement: Mathlib Galois theory (`IsGalois`, `IntermediateField`). Route: Tau Ceti
`TauCeti.finite_unramifiedOutsideKummerCohomology`; Mathlib `Submodule.dualAnnihilator`.

### 3.12 Congruences for a second-order recurrence

Let p be an odd integer, a an integer with a ≡ p + 1 mod 4, κ ∈ {1, 0, −1}, and define b₀ = 1,
b₁ = a − κ and b_(s+1) = a b_s − p b_(s−1) for s ≥ 1. Prove:

1. if κ = ±1, then b_(s+1) − b_s is even and (b_(s+1) − b_s)/2 ≡ (a − κ − 1)/2 mod 2 for every
   s ≥ 0;
2. if κ = 0, put b₋₁ = 0, so that the recurrence also holds at s = 0; then b_s − b_(s−1) is odd for
   every s ≥ 0;
3. if κ = 1 and a ≡ p + 1 mod 2^m for some m ≥ 2, then b_s ≡ p^s mod 2^m for every s ≥ 0.

(OAI Lemma 9.11, p. 81.)

A proof route. Modulo 2 the recurrence is b_(s+1) ≡ b_(s−1), since a is even; this gives the
parities. The differences d_s = b_(s+1) − b_s satisfy the same recurrence, so modulo 4
d_(s+1) ≡ −p d_(s−1); and d₁ − d₀ = (a − κ)(a − 2) − (p − 1) ≡ (p − 1)(p − κ) ≡ 0 mod 4 for
κ = ±1. For 3, p^s satisfies the recurrence with a replaced by p + 1 and has the same first two
terms.

**Checks.**

- p = 3, a = 0: for κ = 1, b = 1, −1, −3, 3, 9, −9, −27, the halved differences −1, −1, 3, 3, −9, −9
  are odd as (a − κ − 1)/2 = −1 is, and b_s ≡ 3^s mod 4; for κ = −1, b = 1, 1, −3, −3, 9, 9, −27 and
  the halved differences 0, −2, 0, 6, 0, −18 are even; for κ = 0, b = 1, 0, −3, 0, 9, 0, −27 with
  b₋₁ = 0, and all differences are odd.
- p = 5, a = −2 ≡ p + 1 mod 8, κ = 1: b = 1, −3, 1, 13, −31, −3, 161 ≡ 1, 5, 1, 5, 1, 5, 1 ≡ 5^s
  mod 8.
- The congruence on a is needed: p = 3, a = 2, κ = 1 gives b = 1, 1, −1, −5, with halved differences
  0, −1, −2 of changing parity.
- For every odd p < 200, every a with |a| ≤ 60 and a ≡ p + 1 mod 4, s < 40 and 2 ≤ m ≤ 8, all three
  statements hold.

*Needs:* statement: Mathlib `Int.ModEq`. Route: induction on s.

### Dependencies

Items 3.1 and 3.3–3.10 use only Mathlib, Tau Ceti's Cauchy–Binet formula
`TauCeti.det_mul_transpose_eq_sum_plucker_mul` and earlier items; the all-minors matrix-tree
identities of 3.5(4) are built here, with LaplacianSpectraAndSpanningTrees §2.2 and
DirectedMatrixTreeAndBEST §§2.1–2.3 covering the principal and one-root cases. Item 3.2 consumes
weak approximation (GlobalNumberFields Layer 1), ray class fields and Artin reciprocity
(ClassFieldTheory Layers 11, 13 and 14, GlobalNumberFields Layer 2), Chebotarev's density theorem
(Chebotarev Layer 10), Tau Ceti's finiteness of Selmer groups of number fields and its Frobenius
power-residue criterion; item 3.11 uses the same finiteness. No item uses Layers 0–2. Item 8.10
supplies the graph-symbol rules for the coefficient symbols, and Layer 9 consumes 3.2 and 3.7–3.12.

## Layer 4: Local conditions and Selmer complexes at 2

This layer gathers the constructions at 2 that hold for any elliptic curve and are used by both
towers: the positive complex of a Galois module over ℚ, which keeps the real place; the integral
Kummer condition at every place; Selmer complexes over the finite Artin rings Λ_i and Λ_i[G] with
their duality; the split local model at an inert prime; and the local invariants of a ramified
quadratic twist at a good odd place. In Layers 4, 6 and 7, E is any elliptic curve over ℚ of
conductor N, with or without complex multiplication; rational two-torsion is not used. Write T =
T₂E, Λ = ℤ₂⟦t⟧, Λ_i = (ℤ/2^iℤ)[t]/(t^i), 𝒪 for the completion of the discrete valuation ring Λ_(2),
Ω = 𝔽₂((t)) for its residue field, and O_c for orders of K. *Ring data* for E is an imaginary
quadratic field K = ℚ(√k), with k < 0 an odd fundamental discriminant, in which every prime dividing
2N splits; equivalently k ≡ 1 mod 8 and k is a nonzero square modulo every odd prime dividing N.

### 4.1 Global cochains relative to the real place

Let Σ be a finite set of primes containing 2 and G_(ℚ,Σ) the Galois group of the maximal extension
of ℚ unramified outside Σ and ∞. Fix ℚ̄ ⊂ ℂ; complex conjugation c_∞ generates the decomposition
group G_ℝ ⊂ G_(ℚ,Σ) of the real place. Let R′ be a complete Noetherian local ring with finite
residue field k of characteristic two, and M a finitely generated R′-module with a continuous
R′-linear action of G_(ℚ,Σ). The *positive complex* of M is the mapping fibre C⁺\_Σ(M) =
Cone(C(G_(ℚ,Σ), M) → C(G_ℝ, M))[−1] of restriction of continuous cochains (ArithmeticGaloisDuality
§D7.3, *Continuous cochains in the derived category*). The real term is the ordinary cochain complex
of G_ℝ in degrees ≥ 0, not the Tate complex, and no condition is imposed at the finite places of Σ.

Prove the following. (a) H⁰(C⁺\_Σ(M)) = 0 and H^i(C⁺\_Σ(M)) = 0 for i ≥ 3; H¹ and H² are finitely
generated, and finite when M is finite. (b) If M is free, then for every surjection R′ → R″ onto a
complete Noetherian local ring the natural map R″ ⊗^L_(R′) C⁺\_Σ(M) → C⁺\_Σ(M ⊗\_(R′) R″) is a
quasi-isomorphism, natural in M and compatible with composition of surjections. (c) If M is free,
C⁺\_Σ(M) is perfect with Tor-amplitude in [1, 2]: it is quasi-isomorphic to a complex R′^(r₁) →
R′^(r₂) in degrees 1 and 2 with r_i = dim_k H^i(C⁺\_Σ(M ⊗ k)), and r₁ − r₂ = rank_(R′) M. (d) If L/ℚ
is a finite totally real Galois extension unramified outside Σ, then C⁺\_Σ(M ⊗\_(ℤ₂) ℤ₂[Gal(L/ℚ)]),
with τ acting on the group ring by multiplication by (τ|\_L)⁻¹, is quasi-isomorphic to the fibre of
RΓ(G_(L,Σ), M) → ⊕\_w RΓ(G_(L_w), M), the sum over the real places w of L. (OAI §3.2, display (3.1)
and Lemma 3.5, pp. 8–9.)

A proof route: for finite M, H⁰ vanishes because invariants under G_(ℚ,Σ) inject into invariants
under G_ℝ. Restriction to the real place is bijective in degrees ≥ 3 (ArithmeticGaloisDuality
§R02.4.3, *Poitou–Tate duality and the nine-term exact sequence*, part (c)) and surjective in degree
2 because Σ contains the finite place 2 (§R02.4.4, *Surjectivity of H² onto finitely many local
H²*), so the fibre vanishes in degrees ≥ 3; its groups are finite by §R02.4.4, *Finiteness of Galois
cohomology with restricted ramification*. For finitely generated M write the cochains of M as the
derived limit of those of M/𝔪^jM (NoncommutativeAndEquivariantIwasawa §F.3); the Milnor sequences
have finite terms, so (a) passes to M, with finite generation from compact Nakayama
(PadicMeasuresIwasawaAlgebras §5.2).

For (b) follow the proof of ArithmeticGaloisDuality §D7.3, *Cohomological finiteness and perfect
amplitude*, which does not apply as stated because cd₂(G_(ℚ,Σ)) is infinite. Resolve R″ by finite
free R′-modules and use that continuous cochains commute with tensor products by finite free modules
with trivial action (§D7.1, *Adic continuous-map flatness*). The n-th stupid truncation of the
resolution differs from R″ by a finitely generated module in degree −n, so by (a) the error term has
cohomology only in degrees ≤ 1 − n; this replaces the bound on cohomological dimension. Then (c) is
(b) for R′ → k followed by §D7.1, *Residual criterion for perfect amplitude*. For the rank identity
put M̄ = M ⊗ k. The fibre gives the exact sequence 0 → H⁰(G_(ℚ,Σ), M̄) → M̄^(c_∞) → H¹(C⁺) →
H¹(G_(ℚ,Σ), M̄) → H¹(G_ℝ, M̄) → H²(C⁺) → H²(G_(ℚ,Σ), M̄) → H²(G_ℝ, M̄) → 0. Combine it with Tate's
formula h⁰ − h¹ + h² = dim M̄^(c_∞) − dim M̄ for G_(ℚ,Σ), with ordinary H⁰ at the real place
(§R02.4.4, *Tate's global Euler characteristic formula*), and with h¹ = h² for the group of order
two. Part (d) is §D7.3, *Compact Shapiro and projection formulas*; at the real place c_∞ fixes L, so
the induced real complex is the sum over the real places of L.

Its API is:

- A short exact sequence of coefficient modules gives an exact triangle of positive complexes,
  natural in the sequence.
- The fibre exact sequence 0 → H⁰(G_(ℚ,Σ), M) → M^(c_∞) → H¹(C⁺) → ⋯ → H²(G_ℝ, M) → 0 holds for
  every M, naturally, and H^i(G_ℝ, M) is killed by 2 for i ≥ 1.
- Shapiro (d) is compatible with corestriction along L ⊂ L′.

**Checks.**

- Σ = {2}, M = 𝔽₂: H¹(G_(ℚ,{2}), 𝔽₂) is spanned by the Kummer classes of −1 and 2, and only −1 is
  negative at ∞; H²(G_(ℚ,{2}), 𝔽₂) is spanned by the quaternion algebra ramified at 2 and ∞, which
  is nonzero at ∞. So C⁺ has cohomology dimensions (1, 0) in degrees (1, 2), spanned by the class of
  2, and r₁ − r₂ = 1. The global complex alone has H^i = 𝔽₂ for every i ≥ 3 and is not perfect
  (ArithmeticGaloisDuality §D7.3, Checks).
- Σ = {2, 3}, M = 𝔽₂: the dimensions are (2, 1). H¹ is spanned by the Kummer classes of 2 and 3, and
  H² by the quaternion algebra ramified exactly at 2 and 3. Again r₁ − r₂ = 1.
- For M of rank two, r₁ − r₂ = 2 whether c_∞ acts trivially on M̄ (real cohomology of dimensions 2,
  2, 2 in degrees 0, 1, 2) or freely (dimensions 1, 0, 0).

*Needs:* statement: ArithmeticGaloisDuality §D7.1 (*Derived tensor, perfect amplitude and Tor*) and
§D7.3 (*Continuous cochains in the derived category*); route: ArithmeticGaloisDuality §R02.4.3 (part
(c)), §R02.4.4 (*Finiteness of Galois cohomology with restricted ramification*, *Surjectivity of H²
onto finitely many local H²*, *Tate's global Euler characteristic formula*), §D7.1 (*Adic
continuous-map flatness*, *Residual criterion for perfect amplitude*), §D7.3 (*Cohomological
finiteness and perfect amplitude*, *Compact Shapiro and projection formulas*);
NoncommutativeAndEquivariantIwasawa §F.3; PadicMeasuresIwasawaAlgebras §5.2.

### 4.2 The integral Kummer local condition

Let F_w be a finite extension of ℚ_p for any prime p, p = 2 included, B an elliptic curve over F_w
of any reduction type, and T_B = T₂B. Put M_w = B(F_w)^∧₂ = lim_n B(F_w)/2ⁿB(F_w). Construct the
*integral Kummer condition* U_w^Kum = M_w[−1] with a morphism kum_w : U_w^Kum → RΓ(F_w, T_B) in
D(ℤ₂), and prove:

1. M_w is a finitely generated ℤ₂-module with torsion submodule B(F_w)[2^∞], free of rank [F_w : ℚ₂]
   modulo torsion when p = 2 and finite when p is odd; H⁰(F_w, T_B) = 0, and H¹(kum_w) is the
   2-adic Kummer injection M_w → H¹(F_w, T_B).
2. For every n ≥ 1, U_w^Kum ⊗^L ℤ/2ⁿ has H⁰ = B(F_w)[2ⁿ] and H¹ = B(F_w)/2ⁿB(F_w), and
   kum_w ⊗^L ℤ/2ⁿ induces the identity of B(F_w)[2ⁿ] = H⁰(F_w, B[2ⁿ]) in degree zero and the Kummer
   injection B(F_w)/2ⁿB(F_w) → H¹(F_w, B[2ⁿ]) in degree one.
3. For the pairing RΓ(F_w, T_B) ⊗^L RΓ(F_w, T_B) → ℤ₂[−2] given by cup product, the Weil pairing
   T_B ⊗ T_B → ℤ₂(1) and the local invariant, the restriction to U_w^Kum ⊗^L U_w^Kum is
   null-homotopic, any two null-homotopies are homotopic, and with this orthogonality datum U_w^Kum
   is its own derived orthogonal complement in the sense of ArithmeticGaloisDuality §D7.7.3: the
   error cone is acyclic.
4. For R = Λ_i or Λ_i[G], with G a finite elementary abelian 2-group and trivial Galois action on R,
   R ⊗^L kum_w is its own derived orthogonal complement for the R-bilinear pairing on
   RΓ(F_w, R ⊗ T_B).

No ordinary filtration, semistability or condition on B[2] is assumed. (OAI Lemma 4.5, p. 20.)

A proof route: item 1 is the structure of B(F_w) (HeightsRationalPointsAndObstructions
§§1.15b–1.17). M_w has projective dimension at most one and τ_(≤1)RΓ(F_w, T_B) ≅ H¹(F_w, T_B)[−1],
which defines kum_w. Item 2 follows by tensoring a two-term free resolution and taking inverse
limits of the Kummer sequences. For item 3, a morphism U ⊗^L U → ℤ₂[−2] is determined by a bilinear
form M_w × M_w → ℤ₂, because the Tor term sits in degree one; this form is the limit of the finite
Kummer self-pairings, which vanish since the Kummer image is its own exact annihilator at each level
(ArithmeticGaloisDuality §D7.6, "Local abelian-variety duality and gerbe evaluation" and "Self-dual
isogenies and their local index", applied to [2ⁿ]; SelmerIwasawaCohomology §2.12a, "All-place Kummer
annihilators"). The induced map Cone(kum_w) → RHom(U_w^Kum, ℤ₂)[−2] is a map of perfect complexes;
modulo 2 it is the perfect pairing of the Kummer quotient with the Kummer image in degree one and
local duality between H²(F_w, B[2]) and B(F_w)[2] in degree two, so the residual criterion of §D7.1
makes its cone zero. Item 4 is the base change of item 3 along ℤ₂ → R.

**Checks.**

- For p odd and B of good reduction, M_w = B(F_w)[2^∞] ≅ B̃(k_w)[2^∞], and its image in H¹ is the
  unramified subgroup T_B/(Fr − 1)T_B, of order 2^(v₂ det(1 − Fr)) = #B̃(k_w)[2^∞].
- For F_w = ℚ₂ the Kummer image B(ℚ₂)/2B(ℚ₂) has 𝔽₂-dimension 1 + dim B(ℚ₂)[2], and H¹(ℚ₂, B[2]) has
  dimension 2 + 2 dim B(ℚ₂)[2] by the local Euler characteristic and self-duality of B[2]: the image
  is half-dimensional.
- When B(F_w)[2] ≠ 0, U_w^Kum ⊗^L 𝔽₂ has H⁰ = B(F_w)[2] ≠ 0. A condition with the same H¹-image but
  zero H⁰ after reduction has H⁰ of its error cone equal to B(F_w)[2], so it is not self-orthogonal:
  the derived degree-zero term cannot be dropped.

*Needs:* statement: ArithmeticGaloisDuality §§D7.3–D7.4, D7.7.3; EllipticCurves Layer 2 (Weil
pairing). Route: HeightsRationalPointsAndObstructions §§1.15b–1.17; ArithmeticGaloisDuality §D7.1
("Residual criterion for perfect amplitude") and §D7.6; SelmerIwasawaCohomology §2.12a.

### 4.3 Local conditions, Selmer complexes and duality over Λ_i and Λ_i[G]

Let K be ring data and R be Λ_i or Λ_i[G] with G a finite elementary abelian 2-group; R is a finite
local ring with residue field 𝔽₂, and it is self-injective, being a zero-dimensional complete
intersection. Let S be a finite set of finite places of K containing the places above 2, and M a
finite free R-module with a continuous R-linear action of G_(K,S), the Galois group of the maximal
extension of K unramified outside S. A *local condition* at v ∈ S is a morphism
i_v : U_v → C(K_v, M) from a bounded complex of finite free R-modules, or the identity of C(K_v, M)
(the *full* condition); the *strict* condition is U_v = 0. The *Selmer complex* is

  C_S(M; U) = Cone( C(G_(K,S), M) ⊕ ⊕\_(v ∈ S) U_v → ⊕_(v ∈ S) C(K_v, M) )[−1],

with continuous inhomogeneous cochains and the arrow restriction minus i_v. Since K has no real
place, this is SelmerIwasawaCohomology §2.21's carrier with only finite places. The conditions used
are: at a place v above 2N where M = R ⊗ T_B for an elliptic curve B over K_v = ℚ_p and R carries
the trivial action, the Kummer condition R ⊗^L kum_v of §4.2; at a place v ∤ 2 where M is
unramified, the unramified condition [M --(Fr_v − 1)--> M] in degrees 0 and 1; the full and strict
conditions; and the four conditions of a split local model.

A *split local model* at a place v ∤ 2 is a deformation retraction (§2.4) of C(K_v, M) onto a
complex L_v = D⁰ ⊕ (Fin_v ⊕ Sing_v)[−1] ⊕ D²[−2] with zero differential and terms free of the rank
of M, together with the same structure L_v^∨ for M^∨ = Hom_R(M, R)(1), such that the transported cup
pairing L_v ⊗ L_v^∨ → R[−2] pairs D⁰ perfectly with (D²)^∨, D² with (D⁰)^∨, Fin_v with Sing_v^∨ and
Sing_v with Fin_v^∨, and vanishes identically on Fin_v ⊗ Fin_v^∨ and on Sing_v ⊗ Sing_v^∨. Its
conditions are U_str = D⁰, U_fin = D⁰ ⊕ Fin_v[−1], U_sing = D⁰ ⊕ Sing_v[−1] and U_rel = D⁰ ⊕ (Fin_v
⊕ Sing_v)[−1]. (OAI §§4.1–4.2, pp. 18–21.)

Prove:

1. The terms of C(G_(K,S), M), of C(K_v, M) and of C_S(M; U) are flat R-modules, reduction modulo
   the maximal ideal is the same construction for M/𝔪M, and the residual cohomology is finite and
   zero outside degrees 0 to 3. So §2.4 gives bounded finite free models with strong deformation
   retractions onto the original cochains.
2. For a finite set S₀ of places containing those above 2N and m ≥ 0, there is C(K, S₀, m) bounding
   dim_𝔽₂ H^j of the residual reductions of all these complexes, for all S ⊇ S₀ with #(S ∖ S₀) ≤ m,
   all M with M/𝔪M ≅ E[2], and split local models of rank two, independently of R and of the stage.
3. Full and strict conditions are derived orthogonal complements; so are the Kummer conditions for B
   and B^∨ = B; for a split local model with zero isotropy homotopies, U_str and U_rel^∨, U_rel and
   U_str^∨, U_fin and U_fin^∨, U_sing and U_sing^∨ are complements. The Kummer, unramified and
   split-model conditions map isomorphically onto local H⁰ and injectively into local H¹.
4. If U_v and U_v^∨ are derived orthogonal complements for every v ∈ S, there is a quasi-isomorphism
   C_S(M; U) ≃ Hom_R(C_S(M^∨; U^∨), R)[−3]. After base change to a field, H^j and H^(3−j) are dual.
5. If M = R ⊗ T ⊗ χ ⊗ Ψ with χ a quadratic character of G_ℚ, possibly trivial, and Ψ : G_(K,S) → R^×
   a character with Ψ(τgτ^(−1)) = Ψ(g)^(−1), then v ↦ Jv, with J = ρ_T(τ), and the Weil pairing
   identify M^∨ with τ^*M, the module M on which g acts as τgτ^(−1). For τ-stable S this identifies
   the dual complex of item 4 with the Selmer complex of M whose condition at v is the τ-transport
   of U_(τv)^∨.

A proof route: continuous cochains with values in a finite free module are the filtered union of the
finite free modules of functions on finite clopen partitions, hence flat (ArithmeticGaloisDuality
§D7.3, "Cochain tensor comparison for profinite groups"); residual finiteness and amplitude come
from §R02.4.4 there (finiteness of Galois cohomology with restricted ramification, and cd₂(G_(K,S))
≤ 2 since K is totally imaginary). For item 2 let KF_E = K(E[2]), a fixed field: Kummer theory
(§R02.3.3, "The Kummer sequence for S-units") bounds H¹(G_(KF_E,S), 𝔽₂) by the S-unit rank and dim
Cl(KF_E)[2], inflation–restriction along Gal(KF_E/K) (§R02.2.2) bounds H¹(G_(K,S), E[2]), H⁰ has
dimension at most two, Tate's global Euler characteristic formula (§R02.4.4) gives h² = h¹ − h⁰ − 2,
and the local terms have bounded dimension. Item 3 is §D7.7.3 together with §4.2 and the definition
of a split local model; item 4 is §D7.7.4 under its condition (P), which holds because K has no real
place, with R as its own dualizing module; item 5 uses the Weil pairing (EllipticCurves Layer 2).

**Checks.**

- For R = Λ₁ = 𝔽₂, M = E[2] and Kummer conditions at the places above 2N, H⁰(C_S) = E(K)[2] and
  H¹(C_S) = Sel₂(E/K): the degree-zero isomorphisms of §4.2 make H¹(C_S) inject into H¹(G_(K,S),
  E[2]). With conditions having zero H⁰, H¹(C_S) would also contain the cokernel of E(K)[2] → ⊕_(v |
  2N) E(K_v)[2].
- Over a field the duality of item 4 pairs H¹ with H², and H⁰ with H³, never H^j with H^(2−j).

*Needs:* statement: §§2.4, 2.5, 4.2; SelmerIwasawaCohomology §§2.21, 2.23; ArithmeticGaloisDuality
§§D7.3, D7.7.3–D7.7.4. Route: ArithmeticGaloisDuality §§R02.2.2, R02.3.3, R02.4.4; EllipticCurves
Layer 2.

### 4.4 A split model of the cochains at an inert prime

Let K be ring data, i ≥ 1, and M = Λ_i ⊗ T ⊗ χ ⊗ Ψ a module as in §4.3 (5) with R = Λ_i. Let ℓ be a
prime inert in K with ℓ² ≡ 1 mod 2^(i+1) such that the Frobenius φ at the place ℓ of K acts
trivially on M. Let σ be a generator of pro-2 tame inertia at ℓ, fixed once for each ℓ (the
orientation), and γ ∈ G_(ℚ_ℓ) the Frobenius lift with γ² = φ. Prove:

1. the complex Fox(ℓ) = [M → M² → M] of the presentation φσφ^(−1) = σ^q, q = ℓ², of the maximal
   pro-2 quotient of G_(K_ℓ) has zero differentials, and the comparison with continuous cochains is
   a deformation retraction of C(K_ℓ, M) onto it; the degree-one coordinates are fin_ℓ(c) = c(φ) and
   sing_ℓ(c) = c(σ), with planes Fin_ℓ = {sing_ℓ = 0} and Sing_ℓ = {fin_ℓ = 0};
2. the cup product followed by the coefficient pairing and the local invariant vanishes identically
   on Fin_ℓ ⊗ Fin_ℓ^∨ and on Sing_ℓ ⊗ Sing_ℓ^∨ as a map of complexes, and on Fin_ℓ ⊗ Sing_ℓ^∨ it is
   (x, y) ↦ ϵ⟨x, Jy⟩ with ϵ ∈ Λ_i^× and ⟨ , ⟩ the Weil form transported by §4.3 (5);
3. hence Fox(ℓ) with zero isotropy homotopies is a split local model (§4.3), and its four conditions
   with the triangles C_str → C_fin → Fin_ℓ[−1] and C_str → C_sing → Sing_ℓ[−1] form a finite
   diagram retained by §2.5; for such data at every stage i, in the limit H⁰ = M_∞, H¹ = Fin_ℓ ⊕
   Sing_ℓ ≅ M_∞² and H² = M_∞, with M_∞ ≅ Λ² the limiting module.

(OAI Lemma 5.1, pp. 29–30.)

A proof route: wild inertia at ℓ acts trivially on 2-primary coefficients and the maximal pro-2
quotient has the stated presentation (Tau Ceti `TauCeti.tameQuotientEquiv`). With trivial action the
Fox resolution has ranks (1, 2, 1), d⁰ = 0 and d¹ = (0, 1 − q), and in its diagonal approximation
the pure-finite term vanishes, the mixed terms are units and the pure-tame term is ±binom(q, 2).
Both 1 − q and binom(q, 2) vanish modulo 2^i because q ≡ 1 mod 2^(i+1). As μ_(2^(i+1)) ⊂ K_ℓ, −1 is
a 2^i-th power, and the norm-residue identity (x, x) = (x, −1) for the 2^i-th power Hilbert symbol
kills the square of each scalar generator; local Tate duality (ClassFieldTheory Layer 5) makes the
cross term a unit. Conjugation transports fin_ℓ by J and sing_ℓ by −J. The vanishing on the pure
planes is this computation; skew symmetry gives nothing in characteristic two.
EulerSystemsAndKolyvaginSystems §1.10 proves the H¹-level self-duality under the same congruence.

**Checks.**

- q ≡ 1 mod 2^(i+1) gives v₂ binom(q, 2) = v₂(q − 1) − 1 ≥ i; for q = 1 + 2^i,
  binom(q, 2) = 2^(i−1)(1 + 2^i) has valuation i − 1, so the extra factor of 2 is needed.
- For ℓ = 7, q = 49 and q − 1 = 2⁴·3, so ℓ² ≡ 1 mod 2^(i+1) holds exactly for i ≤ 3. Every odd ℓ has
  ℓ² ≡ 1 mod 8, so this congruence is automatic for i ≤ 2.
- Over ℚ₃, whose residue field has 3 ≢ 1 mod 4 elements, (−3, −3)₃ = (−3, −1)₃ = −1: the square of a
  tame class need not vanish without the congruence.

*Needs:* statement: §4.3. Route: Tau Ceti `TauCeti.tameQuotientEquiv`; ClassFieldTheory
Layer 5; EulerSystemsAndKolyvaginSystems §1.10; §2.5.

### 4.5 Twisting by a ramified quadratic character at a good odd place

Let F_v be a finite unramified extension of ℚ_p with p odd and residue field k_v, B an elliptic
curve over F_v with good reduction, χ a ramified quadratic character of G_(F_v), B^χ the quadratic
twist, T′ = T₂B ⊗ χ = T₂(B^χ), and t_v = dim_𝔽₂ B̃[2]^(Fr_v). Prove:

1. H⁰(F_v, T′) = 0; H¹(F_v, T′) = B^χ(F_v)^∧₂ = B^χ(F_v)[2^∞] has order 2^(t_v); and length_ℤ₂
   H²(F_v, T′) = t_v. Hence the Kummer condition of §4.2 for B^χ is an isomorphism on H¹, and the
   cone of U_v^Kum → C(F_v, T′) has cohomology only in degree two, of length t_v.
2. B^χ has reduction type I₀*, its geometric component group is isomorphic to B̃[2] as a
   Gal(k̄_v/k_v)-module, and its Tamagawa number is c_v(B^χ) = #B̃(k_v)[2] = 2^(t_v).
3. If F′/F_v is the ramified quadratic extension cut out by χ, the Néron model of
   Res_(F′/F_v)(B_(F′)) is the Weil restriction of the Néron model of B over O_(F′), its special
   fibre is an extension of B̃ by the vector group Lie(B̃), and c_v(Res_(F′/F_v)(B_(F′))) = 1.

(OAI Lemma 5.9, pp. 39–40, and proof of Proposition 5.10, p. 41.)

A proof route: for 1, pro-2 tame inertia acts by −1, so the inertia complex has differential −2,
H⁰ = 0 and H¹ = T′/2T′ ≅ B̃[2], the cyclotomic twist being trivial modulo 2; residue-field
cohomology gives H¹(F_v, T′) = B̃[2]^(Fr_v) and H²(F_v, T′) = B̃[2]/(Fr_v − 1)B̃[2], of equal
dimension. For 2, write F′ = F_v(√ϖ) with ϖ a uniformizer; a model y² = f(x) = x³ + a₂x² + a₄x + a₆
of B with good reduction gives the model y² = x³ + ϖa₂x² + ϖ²a₄x + ϖ³a₆ of B^χ, and Tate's algorithm
(EllipticCurves Layer 4) gives I₀* with the non-identity components of multiplicity one indexed by
the roots of f̃, compatibly with Frobenius (NeronModelsAndSemistableAbelianVarieties §2.8). For 3,
Weil restriction along the finite flat O_(F′)/O_(F_v) preserves smoothness and the Néron mapping
property, because a smooth O_(F_v)-scheme base-changes to a smooth O_(F′)-scheme; the special fibre
is the restriction of B̃ from k_v[ε]/(ε²) to k_v, the tangent bundle of B̃
(AbelianSchemesAndArithmeticModuli §A6.32 (2)).

**Checks.**

- If B̃[2] ⊆ B̃(k_v) then t_v = 2 and c_v(B^χ) = 4; if f̃ is irreducible over k_v then t_v = 0 and
  c_v(B^χ) = 1, although the geometric component group is (ℤ/2ℤ)².
- In 1, H¹ and H² have the same length t_v, one being the kernel and the other the cokernel of
  Fr_v − 1 on B̃[2].

*Needs:* statement: §4.2; EllipticCurves Layer 4; NeronModelsAndSemistableAbelianVarieties §§1.1,
2.2, 2.8; AbelianSchemesAndArithmeticModuli §§A6.30, A6.32, A6.34. Route: Tau Ceti
`TauCeti.tameQuotientEquiv`; ArithmeticGaloisDuality §R02.2.1.

### Dependencies

Layer 4 uses the finite Artin models and the limits along a fixed ultrafilter of §§2.4–2.5, and
nothing else from the earlier layers. ArithmeticGaloisDuality supplies continuous cochains in the
derived category, derived tensor products and perfect amplitude, Poitou–Tate duality and Tate's
Euler characteristic formula, local abelian-variety duality and derived orthogonal complements;
SelmerIwasawaCohomology supplies Selmer complexes as mapping fibres, condition-change triangles and
the all-place Kummer annihilators; NoncommutativeAndEquivariantIwasawa §F.3 and
PadicMeasuresIwasawaAlgebras §5.2 the passage to finitely generated coefficients;
HeightsRationalPointsAndObstructions §§1.15b–1.17 the structure of B(F_w); EllipticCurves Layers 2
and 4 the Weil pairing and Tate's algorithm; NeronModelsAndSemistableAbelianVarieties and
AbelianSchemesAndArithmeticModuli the Néron models of twists and Weil restrictions; Tau Ceti
`TauCeti.tameQuotientEquiv`, ClassFieldTheory Layer 5 and EulerSystemsAndKolyvaginSystems §1.10 the
tame quotient, local duality and self-duality at an inert prime. Layers 5, 6, 7 and 9 use it.

## Layer 5: The cyclotomic missing-vertex theorem

This layer attaches to every binary family of allowed parameters one element u of the group ring
Λ[G] whose central coordinates interpolate the defects D(h_x), with constants fixed before the
family is chosen. From it follow the cyclotomic lower bound and the transfer of an upper bound from
the nonzero addresses of a cube to its base.

### 5.1 The integral scalar family

Throughout this layer E is an elliptic curve over ℚ with rational two-torsion and conductor N, T =
T₂E and V = T ⊗ ℚ₂. Fix a support S and a local filter Φ = (σ, (c_ℓ)\_(ℓ∈S)) as in the Conventions. A
parameter h is *allowed* if it is prime to S and lies on Φ. For an allowed h with s₂(E^(h)) = 0 and
L(E^(h),1) ≠ 0 put D(h) = v(L_*(h)) − 2w(h) − s(h), where s(h) is defined by §0.7.

A *binary family* based at an allowed h₀ is a tuple F = (b, h₀, Q, (λ_q)\_(q∈Q)): an integer b ≥ 0, a
finite set Q of odd primes outside S and prime to h₀, and linear forms λ_q : 𝔽₂^b → 𝔽₂, such that
h_x = h₀ ∏\_(q∈Q) (q*)^(λ_q(x)) is allowed for every x ∈ 𝔽₂^b. Its ramification set is S_F = S ∪
{primes dividing h₀} ∪ Q. Let G = 𝔽₂^b, with the group rings and the coordinates r ↦ r_x of §2.1,
the coordinate at x being induced by the character g ↦ (−1)^(x·g). Since x ↦ χ_(h_x/h₀)(τ) is a
character of 𝔽₂^b, there is a unique homomorphism Ψ : G_ℚ → G with (−1)^(x·Ψ(τ)) = χ_(h_x/h₀)(τ) for
all x.

Let ℚ_∞ be the cyclotomic ℤ₂-extension of ℚ, Γ = Gal(ℚ_∞/ℚ) and ℚ_n ⊂ ℚ(ζ_(2^(n+2))) its layer of
degree 2ⁿ. Fix a topological generator γ of Γ and identify ℤ₂⟦Γ⟧ with Λ = ℤ₂⟦t⟧ by γ ↦ 1 + t (Tau
Ceti `TauCeti.completedGroupAlgebra.powerSeriesCoordinate`). For τ ∈ G_ℚ write [τ] ∈ Λ^× for the
image of τ|\_(ℚ_∞). Put R = Λ[G] and 𝕋 = T ⊗_(ℤ₂) R, an R-module through the second factor, with τ ∈
G_ℚ acting by

  τ(v ⊗ r) = χ_(h₀)(τ) τv ⊗ [Ψ(τ)][τ]⁻¹ r.

So the Galois action on 𝕋 combines the twist by χ_(h₀), the universal twist Ψ and the cyclotomic
action through [τ]⁻¹. It is free of rank two over R and unramified outside S_F and ∞.

An *integral scalar family* for F with constant C is an element u ∈ Λ[G] such that for every x ∈
𝔽₂^b with s₂(E^(h_x)) = 0 the value u_x(0) ∈ ℤ₂ of the coordinate u_x ∈ Λ at t = 0 satisfies:
u_x(0) = 0 if L(E^(h_x),1) = 0, and u_x(0) ≠ 0 with |v(u_x(0)) − D(h_x)| ≤ C if L(E^(h_x),1) ≠ 0.
(OAI §3, p. 6, and §3.1, p. 7; OAI §3.2, p. 8, for Ψ and 𝕋.)

The real place. For a binary family F, with Σ = S_F and the positive complex C⁺\_Σ of §4.1, prove:
H⁰(G_(ℚ,Σ), 𝕋) = 0; 𝕋^(c_∞) = T^(c_∞=σ) ⊗ R is free of rank one; for the connecting map ∂ : 𝕋^(c_∞)
→ H¹(C⁺\_Σ(𝕋)) and a ℤ₂-basis v of T^(c_∞=σ), the *real-place class* a_∞ = ∂(v ⊗ 1) generates the
image of ∂, which is free of rank one; and after inverting 2 there is a splitting C⁺\_Σ(𝕋)[1/2] ≃
RΓ(G_(ℚ,Σ), 𝕋)[1/2] ⊕ R[1/2]·a_∞[−1]. (OAI Lemma 3.5, p. 9.)

A proof route: H⁰(G_(ℚ,Σ), 𝕋) is degree-zero Iwasawa cohomology along an infinite pro-2 tower and
vanishes (SelmerIwasawaCohomology §§3.1–3.2); c_∞ acts as described in the API below, and T^(c_∞=1),
T^(c_∞=−1) are saturated of rank one. After inverting 2 the real complex is 𝕋^(c_∞)[1/2] in degree
zero, and RΓ(G_(ℚ,Σ), 𝕋)[1/2] has no cohomology in degrees ≤ 0, so the restriction map between them
is zero in the derived category and the fibre triangle splits.

Its API is:

- Specialization. For x ∈ 𝔽₂^b, 𝕋_x = 𝕋 ⊗\_(R,x) Λ is T(χ_(h_x)) ⊗ Λ with τ acting on Λ by [τ]⁻¹.
  Setting t = 0 gives T(χ_(h_x)), which the twisting isomorphism identifies with T_(h_x) =
  T₂E^(h_x); put V_(h_x) = T_(h_x) ⊗ ℚ₂. At a character ρ of Γ of finite order the specialization is
  T(χ_(h_x)ρ⁻¹).
- Weight. V is isomorphic to V(f)(1) for the newform f of E, the twist by k − r = 1 at weight two
  (EllipticCurveModularity R29.3–R29.4; KatoEulerSystems Conventions). The Iwasawa variable is added
  after this twist, so t = 0 is the point s = 1 of L(E^(h_x), s).
- Complex conjugation. Every h_x has sign σ, so Ψ(c_∞) = 0 for complex conjugation c_∞, and since
  ℚ_∞ is real, c_∞ acts on 𝕋 by σ·c_∞ ⊗ 1.
- Explicit Ψ. With the inertia bits g_(λ_q) of §2.1 (x·g_(λ_q) = λ_q(x)), Ψ(τ) is the sum of the
  g_(λ_q) over the q ∈ Q with χ_(q*)(τ) = −1.
- Central values. For u ∈ Λ[G] let u(0) ∈ ℤ₂[G] be its value at t = 0, coefficient by coefficient.
  Then u(0)_x = u_x(0), so v(u_x(0)) ≥ 0 for every x.
- Congruences. If M ≥ 1 and b > 2^(M−1) − 1, there is x ≠ 0 with v(u_x(0) − u₀(0)) ≥ M (§2.3 with
  the single test u(0)).
- The real-place class is compatible with base change: a_∞ maps to the real-place classes of 𝕋_x, of
  T_(h_x) and of every quotient of 𝕋.
- Lifting: for y ∈ H¹(G_(ℚ,Σ), 𝕋) the class 2y lifts to H¹(C⁺\_Σ(𝕋)), uniquely up to R·a_∞. The same
  holds after any flat extension of R.
- Degenerate family. For b = 0 the family is the single parameter h₀, G is trivial, R = Λ and 𝕋 =
  T(χ_(h₀)) ⊗ Λ.

**Checks.**

- Take Q = {3, 7}, so 3* = −3 and 7* = −7. With b = 1 and λ₃ = λ₇ the identity of 𝔽₂, h₁ = 21h₀ has
  the sign of h₀ and Ψ(c_∞) = g_(λ₃) + g_(λ₇) = 0. With λ₇ = 0 instead, h₁ = −3h₀ has the opposite
  sign; the tuple is not a binary family on Φ, and c_∞ would act on G through a nonzero element.
- The character ρ of Γ of order two cuts out ℚ₁ = ℚ(√2), so the specialization of 𝕋_x at ρ is
  T(χ_(h_x)χ₈) = T₂E^(2h_x). There ρ = ρ⁻¹; the direction of the cyclotomic action is first visible
  at characters of order four.

*Needs:* statement: Conventions; §§0.6, 0.7, 2.1, 4.1; IntegralIwasawaTheory §§0.1–0.2; Tau Ceti
`TauCeti.completedGroupAlgebra.powerSeriesCoordinate`; EllipticCurveModularity R29.3 (*The newform
of an elliptic curve*) and R29.4 (*The rational Tate-module comparison*); KatoEulerSystems
Conventions (the weight-two twist); route: §§2.1, 2.3; EllipticCurves Layer 5 (the twisting
isomorphism); SelmerIwasawaCohomology §§3.1–3.2.

### 5.2 The positive complex of a family over 𝒪[G]

For every binary family F there is an isomorphism C⁺\_(S_F)(𝕋) ⊗\_R 𝒪[G] ≃ 𝒪[G]²[−1] in the derived
category of 𝒪[G]-modules. Since 𝒪[G] is flat over R, this says that H^i(C⁺\_(S_F)(𝕋)) ⊗\_R 𝒪[G] = 0
for i ≠ 1 and that H¹(C⁺\_(S_F)(𝕋)) ⊗\_R 𝒪[G] is free of rank two. The same holds for C⁺\_(S_F)(𝕋_x)
⊗\_Λ 𝒪 for each x; in particular H²(C⁺\_(S_F)(𝕋_x)) is a torsion Λ-module whose localization at (2)
vanishes, and H¹(C⁺\_(S_F)(𝕋_x)) has rank two and is free over Λ_(2) after localization. (OAI Lemma
3.6, pp. 9–10.)

A proof route, writing M⟦t⟧ = M ⊗ 𝔽₂⟦t⟧ with τ acting on 𝔽₂⟦t⟧ by [τ]⁻¹:

1. 𝒪[G] is local with residue field 𝒪/2𝒪 = 𝔽₂((t)), reached by sending 2 to 0 and every g ∈ G to 1;
   quadratic characters become trivial there. By §4.1(b) along R → 𝔽₂⟦t⟧, C⁺\_(S_F)(𝕋) ⊗^L_R 𝔽₂((t))
   is C⁺_(S_F)(E[2]⟦t⟧) ⊗ 𝔽₂((t)).
2. A rational point of order two gives an exact sequence 0 → 𝔽₂ → E[2] → 𝔽₂ → 0 of G_ℚ-modules,
   hence a triangle C⁺(𝔽₂⟦t⟧) → C⁺(E[2]⟦t⟧) → C⁺(𝔽₂⟦t⟧).
3. In 𝔽₂⟦t⟧, (1 + t)^(2ⁿ) − 1 = t^(2ⁿ), so 𝔽₂⟦t⟧/(t^(2ⁿ)) = 𝔽₂[Gal(ℚ_n/ℚ)]. By §4.1(b) and (d),
   C⁺\_(S_F)(𝔽₂⟦t⟧) ⊗^L 𝔽₂⟦t⟧/(t^(2ⁿ)) is the positive complex of ℚ_n: the fibre of RΓ(G_(ℚ_n,S_F),
   μ₂) → ⊕ RΓ(ℝ, μ₂) over the 2ⁿ real places of ℚ_n.
4. Let s_n be the number of finite places of ℚ_n above S_F. Kummer theory for S_F-units
   (ArithmeticGaloisDuality §R02.3.3, *The Kummer sequence for S-units*), the unit theorem
   (§R02.3.0c) and step 6 give dim H¹(G_(ℚ_n,S_F), μ₂) = 2ⁿ + s_n. By step 5, restriction to the
   real places is surjective in degree one. In degree two, Pic(O_(ℚ_n,S_F))/2 = 0 and the Brauer
   group of O_(ℚ_n,S_F) is the kernel of the sum of invariants on the local Brauer groups at the
   places above S_F and ∞ (SelmerIwasawaCohomology §3.15, *The étale cohomology of G_m on U*).
   Because a place above 2 is present, the 2-torsion of this Brauer group projects onto the real
   components, with kernel of dimension s_n − 1. Hence the positive complex of ℚ_n has cohomology of
   dimension 2ⁿ + s_n − 1 in degree one, s_n − 1 in degree two, and 0 elsewhere.
5. Unit signs. For n ≥ 1 let ζ be a primitive 2^(n+2)-th root of unity and ε = 1 + ζ + ζ⁻¹ ∈ ℚ_n.
   With f₁ = X² − 2 and f_(n+1)(X) = f_n(X² − 2), f_n is the minimal polynomial of ζ + ζ⁻¹ and
   f_n(−1) = −1, so N_(ℚ_n/ℚ)(ε) = −1 and ε is a unit negative at an odd number of real places. The
   real places form a Gal(ℚ_n/ℚ)-torsor, so sign vectors form the regular module over the local ring
   𝔽₂[Gal(ℚ_n/ℚ)]. A vector with odd augmentation is a unit of that ring, so the conjugates of ε
   realize every sign pattern. For n = 0 use −1.
6. The class groups. ℚ_∞/ℚ has exactly one ramified prime, 2, which is totally ramified, and Cl(ℚ) =
   1, so Cl(ℚ_n)[2^∞] = 0 for every n (IntegralIwasawaTheory §3.1, onePrimeBaseClassZero).
   Pic(O_(ℚ_n,S_F)) is a quotient of Cl(ℚ_n), so its 2-part vanishes. No finite prime splits
   completely in ℚ_∞ (IntegralIwasawaTheory §0.3), so s_n is bounded in n.
7. C⁺(𝔽₂⟦t⟧) is perfect over the discrete valuation ring 𝔽₂⟦t⟧ (§4.1(c)), hence the sum of its
   shifted cohomology modules, and the dimension of H^i of its reduction modulo t^(2ⁿ) is 2ⁿ·rank
   H^i plus a quantity bounded in n. Step 4 gives rank one in degree one and zero elsewhere, so
   C⁺(𝔽₂⟦t⟧) ⊗ 𝔽₂((t)) ≃ 𝔽₂((t))[−1], and by step 2, C⁺(E[2]⟦t⟧) ⊗ 𝔽₂((t)) ≃ 𝔽₂((t))²[−1].
8. C⁺_(S_F)(𝕋) ⊗_R 𝒪[G] is a complex 𝒪[G]^(r₁) → 𝒪[G]^(r₂) in degrees one and two (§4.1(c)) whose
   reduction to 𝔽₂((t)) has cohomology only in degree one, of dimension two. The reduced
   differential is surjective, so the differential is split surjective by Nakayama's lemma, and its
   kernel is free of rank r₁ − r₂ = 2.

The statements for 𝕋_x follow by base change along the character x (§4.1(b)) and faithful flatness
of Λ_(2) → 𝒪.

**Checks.**

- n = 1: ε = 1 + √2 has norm −1 and signs (+, −) at the two real places of ℚ(√2); with −1 it
  realizes every sign pattern.
- f₂ = X⁴ − 4X² + 2 and f₂(−1) = −1. For n = 1, 2, 3, 4 the conjugates of 1 + ζ + ζ⁻¹ have product
  −1, with 1, 1, 3 and 5 of them negative.
- At n = 0 the counts of step 4 are those of the Checks of §4.1: Σ = {2} gives (1 + 1 − 1, 1 − 1) =
  (1, 0), and Σ = {2, 3} gives (2, 1).
- The count of step 7 rests on the linear term: for 𝔽₂⟦t⟧[−1] ⊕ (𝔽₂⟦t⟧/t^a)[−2], reduction modulo
  t^N with N ≥ a has dimensions N + a in degree one and a in degree two. A degree-one count bounded
  in n would mean rank zero.

*Needs:* statement: §§2.1, 4.1, 5.1; route: §4.1; IntegralIwasawaTheory §§0.3 and 3.1
(onePrimeBaseClassZero); ArithmeticGaloisDuality §R02.3.0c and §R02.3.3 (*The Kummer sequence for
S-units*); SelmerIwasawaCohomology §3.15 (*The étale cohomology of G_m on U*); Mathlib's structure
theory of finitely generated modules over a principal ideal domain and Nakayama's lemma.

### 5.3 Kato's zeta classes for a binary family

Fix once, depending only on E and the sign σ: the newform f of E (EllipticCurveModularity R29.3,
*The newform of an elliptic curve*); Kato's integral newform lattice V_(ℤ₂)(f) in the cohomological
realization V(f) (KatoEulerSystems §2.0); a G_ℚ-equivariant injection φ_E : V_(ℤ₂)(f)(1) → T with
finite cokernel; a symbol ξ ∈ SL₂(ℤ) with δ(f,1,ξ)^σ ≠ 0; and an integer e ≥ max(2, v(N)). For a
binary family F let m be the product of the primes dividing h₀ and the primes of Q, A_n =
Gal(ℚ(ζ_(m2^(n+2)))/ℚ), and N_odd the odd part of N. Choose integers c, d > 1 with

  c ≡ d ≡ 1 mod 3·N_odd·∏_(ℓ∈S_F, ℓ odd) ℓ,   c ≡ d ≡ 1 + 2^e mod 2^(e+1).

Then cd is prime to 6 and to every prime of S_F, and c ≡ d ≡ 1 modulo N and modulo m. The integers c
and d depend on F; no constant below depends on them. The coefficient map is the ring homomorphism
κ_n : ℤ₂[A_n] → ℤ₂[Gal(ℚ_n/ℚ) × G] = R/((1 + t)^(2ⁿ) − 1), [τ] ↦ χ_(h₀)(τ)[τ|_(ℚ_n)][Ψ(τ)].

Prove the following. (a) Let z_n be Kato's labelled class c,d-z^(2)\_(m2^(n+2))(f, 1, 1, ξ, S_F) of
KatoEulerSystems §2.0 (twist k − r = 1, slot r′ = 1, prime set S_F). Restriction to
G_(ℚ(ζ_(m2^(n+2))),S_F), the Shapiro isomorphism with coefficients ℤ₂[A_n] (τ acting by
multiplication by τ⁻¹), the coefficient map κ_n and φ_E send z_n to classes in H¹(G_(ℚ,S_F), 𝕋/((1 +
t)^(2ⁿ) − 1)) that are compatible in n; their limit is z^sm ∈ H¹(G_(ℚ,S_F), 𝕋). (b) Let σ_c ∈
Gal(ℚ(ζ_(2^∞))/ℚ) act by ζ ↦ ζ^c and put μ = (c² − c[σ_c])(d² − d[σ_d]) ∈ Λ. Then [σ_c] = γ^(n_c)
with v(n_c) = e − 2; μ(0) = c(c − 1)d(d − 1) has valuation 2e; and the image of μ in 𝔽₂((t)) is
nonzero, so μ is a unit of 𝒪 and of 𝒪[G]. Put z^(0) = μ⁻¹z^sm ∈ H¹(G_(ℚ,S_F), 𝕋) ⊗\_R R[1/μ]. (c)
There is a constant C_rec, depending only on E, Φ, φ_E, ξ and e (stage 1 of the order of choices),
such that for every binary family and every x ∈ 𝔽₂^b the following holds. Let z^(0)\_x(0) ∈
H¹(G_(ℚ,S_F), V_(h_x)) be the specialization of z^(0) at x and t = 0, defined since μ(0) ≠ 0, and
for z ∈ H¹(G_(ℚ,S_F), V_(h_x)) let exp*\_x(z) ∈ ℚ₂ be the coordinate of the dual exponential of its
localization at 2 in the basis of Fil⁰D_dR(V_(h_x)) given by a Néron differential of E^(h_x) over
ℚ₂. Then exp*\_x(z^(0)\_x(0)) = 0 if and only if L(E^(h_x),1) = 0, and otherwise
|v(exp*\_x(z^(0)\_x(0))) − v(L_*(h_x)) − ∑_(q∈Q, q∤h_x) v(#E^(h_x)(𝔽_q))| ≤ C_rec. (OAI §3.3, pp.
10–11.)

A proof route: a symbol ξ exists because the vectors δ(f,1,ξ), ξ ∈ SL₂(ℤ), span V(f)
(KatoEulerSystems §5.1, Kato Theorem 13.6). For (a), the hypotheses of KatoEulerSystems §2.0 hold:
S_F contains 2 and the primes of m2^(n+2)N, ξ ∈ SL₂(ℤ), and cd is prime to 6 and to S_F. The classes
are integral, in H¹(ℤ[ζ_(m2^(n+2)), 1/2], V_(ℤ₂)(f)(1)), which injects into cohomology of
G_(ℚ(ζ_(m2^(n+2))),S_F) (SelmerIwasawaCohomology §3.15, *Stalks of j_* and R^q j_\*, and the
degree-one Leray sequence*). Shapiro is ArithmeticGaloisDuality §D7.3, *Compact Shapiro and
projection formulas*. The coefficient map κ_n is a ring homomorphism intertwining the two inverse
actions, because χ_(h₀) and Ψ factor through Gal(ℚ(ζ_m)/ℚ); it needs neither division by |G| nor
surjectivity of a specialization map. The newform norm relation of KatoEulerSystems §2.0 with equal
prime sets S_F has no Euler factor, and corestriction corresponds to the projection of group rings,
so the classes are compatible. H¹(G_(ℚ,S_F), 𝕋) is their inverse limit by SelmerIwasawaCohomology
§§3.1–3.2, the degree-zero terms vanishing.

For (b): c ≡ 1 mod m, so σ_c fixes ℚ(ζ_m), χ_(h₀)(σ_c) = 1 and Ψ(σ_c) = 0; c ≡ 1 mod 4, so σ_c lies
in the subgroup mapping isomorphically onto Γ. The image of γ in 1 + 4ℤ₂ is ≡ 5 mod 8, with
logarithm of valuation 2, while log c has valuation v(c − 1) = e; so v(n_c) = e − 2. Modulo 2, c² −
c(1 + t)^(n_c) ≡ 1 − (1 + t)^(n_c), of t-adic order 2^(e−2). The smoothing factor is the twisted
one: in the coefficients V(f)(1), at weight two with r = r′ = 1, Kato's smoothed classes carry (c² −
cσ_c)(d² − dσ_d) (KatoEulerSystems §3.3, exponents (u, v) = (1, 1); Kato Theorem 6.6 and (4.2.4)).
The untwisted element μ_n = (c² − c²σ_c)(d² − d²σ_d)·(bad-prime factors) of KatoEulerSystems §5.1
becomes this factor under the twist φ₁ of SelmerIwasawaCohomology §3.7.

For (c): at x and t = 0 the construction of (a) yields φ_E of the χ_(h_x)-part ∑\_τ χ_(h_x)(τ)τ(z′)
of Kato's class z′ at conductor m and prime set S_F, the corestriction of z₀ by the norm relation.
Its dual exponential is computed by KatoEulerSystems §5.1 (katoZetaMapConductor at conductor m,
whose values on δ(f,1,ξ) are the labelled classes divided by their smoothing and bad-prime factors,
and its interpolation formula) together with the explicit reciprocity law of PadicFamilies §4.0.2
(Kato §§9.5–9.7). The σ-period of the χ_(h_x)-component is c(c − 1)d(d − 1)·L_(S_F)(f, χ_(h_x),
1)·δ(f,1,ξ)^σ, with σ = χ_(h_x)(−1) (KatoEulerSystems §3.3, Kato Theorem 6.6(1)). Then: (i)
L_(S_F)(f, χ_(h_x), 1) is L(E^(h_x), 1) times the inverse local factors at s = 1 of E^(h_x) at the
primes of S_F not dividing h_x; at an unused q ∈ Q this factor is #E^(h_x)(𝔽_q)/q, at a prime of S
it depends only on the value of χ_(h_x) there, which Φ fixes, and it is nonzero; at q dividing h_x
both local factors are 1. (ii) The χ_(h_x)-part of ℚ(ζ_m) is spanned by the Gauss sum of χ_(h_x),
whose square is h_x; it is a 2-adic unit (Mathlib `gaussSum` and `gaussSum_sq` at each prime of h_x,
with the factorization over coprime conductors). (iii) δ(f,1,ξ)^σ is a fixed nonzero rational
multiple of the σ-period vector, and the period of f differs from Ω^σ by the Manin constant
(KatoEulerSystems §6.3; EllipticCurvePeriodsAndModularParametrizations §§4.4–4.5). (iv) h_x ∈
c₂ℚ₂^(×2), so E^(h_x) ⊗ ℚ₂ is isomorphic to the fixed curve E^(c₂) ⊗ ℚ₂, and the twisted Néron
differential of E differs from a Néron differential of E^(h_x) by a fixed power of 2. The dual
exponential commutes with twist and specialization (KatoEulerSystems §4.6). Every factor other than
L(E^(h_x),1) is nonzero, which gives the vanishing statement.

**Checks.**

- c = 13 satisfies the conditions at 2 and 3 for e = 2: 13 ≡ 5 mod 8 and 13 ≡ 1 mod 3. The twisted
  factor c² − c[σ_c] has central value 13·12 = 156, of valuation 2 = e, and [σ₁₃] generates Γ, so
  modulo 2 the factor is t times a unit. The untwisted factor c²(1 − [σ_c]) has central value 0;
  dividing by it would put a pole at t = 0.
- For y² = x³ − x (conductor 32) and q = 3, #E(𝔽₃) = 4 and a₃ = 0, so the unused factor is 1 ∓ 0 +
  1/3 = 4/3 for either value of χ_(h_x)(3), of valuation 2.

*Needs:* statement: §5.1; EllipticCurveModularity R29.3 and R29.4 (*The rational Tate-module
comparison*); KatoEulerSystems §2.0; PadicHodgeRegulators §1.4; route: KatoEulerSystems §§2.0, 3.3,
4.6, 5.1, 6.3; PadicFamilies §4.0.2; SelmerIwasawaCohomology §§3.1–3.2, 3.7, 3.15;
ArithmeticGaloisDuality §D7.3; EllipticCurvePeriodsAndModularParametrizations §§4.4–4.5;
EllipticCurves Layers 4–5; Mathlib `gaussSum`, `gaussSum_sq`.

### 5.4 Divisibility with the Euler factors at the primes of the family

Fix a binary family F and, for x ∈ 𝔽₂^b, put C_x = RΓ(G_(ℚ,S_F), 𝕋_x) ⊗_Λ Λ[1/2]. Prove the
following.

(a) Local blocks. For an odd prime q ∈ S_F let W_(q,x) = H¹(I_q, V_(h_x)) with its Frobenius action,
and D_(q,x) = det(1 − Fr_q | W_(q,x) ⊗\_(ℚ₂) Λ[1/2]), where Fr_q acts on Λ[1/2] by [Fr_q]⁻¹. Then
D_(q,x) ∈ Λ and D_(q,x)(0) ≠ 0. If q ∈ Q and q ∤ h_x, then D_(q,x) = P_q(Z_(q,x)) with P_q(Z) = 1 −
(a_q(E)/q)Z + Z²/q and Z_(q,x) = χ_(h_x)(Fr_q)[Fr_q]⁻¹. If q | h_x, then D_(q,x) = 1. If q ∈ S, then
D_(q,x) = D_q depends only on E, Φ and q.

(b) Fixed multiplier. Let c₂ be the class of Φ at 2, and θ₂ ∈ Λ a generator of the characteristic
ideal of the torsion Λ-module H²(G_(ℚ₂), T₂E^(c₂) ⊗ Λ), with τ acting on Λ by [τ]⁻¹. Then θ₂(0) ≠ 0.
Put θ_E = θ₂·∏_(ℓ∈S, ℓ odd) D_ℓ ∈ Λ, which depends only on E, S and Φ and satisfies θ_E(0) ≠ 0, and
z_F = θ_E·z^(0).

(c) Comparison. Let f_x be the newform of E^(h_x), and z_x^Ka ∈ H¹(C_x) the image of Kato's zeta
element of f_x at a nonzero vector of the plus line of complex conjugation, twisted by one and
projected to the component on which complex conjugation of ℚ(ζ_(2^∞)) acts trivially (see the
route). Then z^(0)\_x ∈ H¹(C_x) and z^(0)\_x = η_x·ε_x·Eul_S·∏\_(q∈Q, q∤h_x) D_(q,x)·z_x^Ka, with η_x ∈
ℚ₂^×, ε_x ∈ Γ, and Eul_S = ∏\_(ℓ∈S, ℓ odd) Eul_ℓ, where Eul_ℓ ∈ Λ is the inverse local L-factor of
E^(h_x) at ℓ with ℓ^(−s) replaced by ℓ⁻¹[Fr_ℓ]⁻¹. Eul_ℓ does not depend on x, since Φ fixes χ_(h_x)
at ℓ.

(d) Divisibility. For every x and every height-one prime 𝔭 of Λ[1/2], length H²(C_x)\_𝔭 ≤ length
(H¹(C_x)/Λ[1/2]·z_(F,x))_𝔭.

(e) The scalar. Let β be an R-basis of det_R⁻¹C⁺\_(S_F)(𝕋), which exists because R is local. Since μ
∈ 𝒪[G]^×, 2z_F is an integral class of H¹(G_(ℚ,S_F), 𝕋) ⊗\_R 𝒪[G]; choose a lift z̃ ∈ H¹(C⁺\_(S_F)(𝕋))
⊗\_R 𝒪[G] (§4.1) and define u ∈ 𝒪[G] by a_∞ ∧ z̃ = u·β, in the exterior square of the free
𝒪[G]-module H¹(C⁺_(S_F)(𝕋)) ⊗_R 𝒪[G] (§5.2), which is identified with det⁻¹ ⊗ 𝒪[G]. Then u does not
depend on the lift, changes by a unit of R when β changes, and u_x ∈ Λ[1/2] for every x.
Consequently u ∈ Λ[G] (§2.2 with exponent 0). (OAI §3.4, pp. 11–14, and §3.5, displays
(3.11)–(3.12), p. 14.)

A proof route. The fixed sign at 2 is a rational notion. Let Λ_∞ = ℤ₂⟦Gal(ℚ(ζ_(2^∞))/ℚ)⟧ = Λ[{1,
σ₋₁}], with σ₋₁ complex conjugation (Tau Ceti `TauCeti.completedGroupAlgebra.dyadicCoordinate`).
Kato's modules H^i(V(f_x)) = lim_n H^i(ℤ[ζ_(2ⁿ), 1/2], j_*T) ⊗ ℚ
(ModularIwasawaMainConjecturesPartII §8.7) are Λ_∞[1/2]-modules, and Λ_∞[1/2] = Λ[1/2]e₊ × Λ[1/2]e₋
with e_± = (1 ± σ₋₁)/2. These idempotents exist only after inverting 2, so every statement of this
item is over Λ[1/2]; no integral splitting is asserted. The twist φ₁ (SelmerIwasawaCohomology §3.7;
KatoEulerSystems §4.6) carries the e₋-component of the modules of V(f_x) to the e₊-component of the
modules of V(f_x)(1) ≅ V_(h_x), which is Iwasawa cohomology over ℚ_∞; call the resulting complex
C_(j,x). On the e₋-component, the conjugation relation z^Ka(ιγ) = −σ₋₁z^Ka(γ) of KatoEulerSystems
§5.1 shows that z^Ka(γ) depends only on the plus part of γ; this defines z_x^Ka.

Kato's inputs on this component: H¹(C_(j,x)) is free of rank one and H²(C_(j,x)) is torsion
(KatoEulerSystems §4.4, Kato Theorem 12.4); z_x^Ka is not torsion (KatoEulerSystems §7.1, Kato
Theorem 12.5(2)); and at every height-one 𝔭, length H²(C_(j,x))\_𝔭 is at most length
(H¹(C_(j,x))/z_x^Ka)\_𝔭 plus the length of the local term at 2 (KatoEulerSystems §7.2, Kato Theorem
12.5(3)). For f_x without complex multiplication, (f_x, 2) is admissible (KatoEulerSystems §§4.1 and
4.7, with NoncommutativeAndEquivariantIwasawa §4.0). For f_x with complex multiplication,
ModularIwasawaMainConjecturesPartII §8.6 (Burungale–Tian Theorem 2.6) gives equality of
characteristic ideals, with no local term. The local term is H²(G_(ℚ₂), T_(h_x) ⊗ Λ) ⊗ Λ[1/2], and
T_(h_x) ≅ T₂E^(c₂) as G_(ℚ₂)-modules, so its length at 𝔭 is v_𝔭(θ₂).

For (a): at an unused q, V_(h_x) is unramified, W = V_(h_x)(−1), and its Frobenius determinant is
P_q(Z_(q,x)). At an active q, inertia acts on V_(h_x) through the ramified quadratic character, by
−1, so W = 0. At ℓ ∈ S, χ_(h_x) is unramified with value fixed by Φ. D(0) ≠ 0 because the cokernel
of 1 − Fr on W is H²(ℚ_q, V_(h_x)), which is dual to H⁰(ℚ_q, V_(h_x)) = 0 (ArithmeticGaloisDuality
§R02.4.2, with the Weil pairing). The Frobenius eigenvalues on W are 2-adic units, so D ∈ Λ. For
(b): local control in degree two (SelmerIwasawaCohomology §3.3, with cd₂(G_(ℚ₂)) = 2) identifies the
quotient by t of H²(G_(ℚ₂), T₂E^(c₂) ⊗ Λ) with H²(ℚ₂, T₂E^(c₂)), which is finite, dual to
E^(c₂)(ℚ₂)[2^∞]; so the module is torsion and t does not divide its characteristic ideal
(PadicMeasuresIwasawaAlgebras §4.6).

Localization: H¹(C_(j,x)) = H¹(C_x), because every finite place has infinite decomposition group in
ℚ_∞ (SelmerIwasawaCohomology §3.15, *Universal norms and the tower limit in degree one*). In degree
two use the exact triangle of gap:jstar-localization-triangle, whose third vertex at an odd q ∈ S_F
is the two-term complex W_(q,x) ⊗ Λ[1/2] → W_(q,x) ⊗ Λ[1/2] given by 1 − Fr_q in degrees one and
two. Since D_(q,x) ≠ 0, this block has no H¹, and its H² has length v_𝔭(D_(q,x)) at 𝔭. Hence length
H²(C_x)\_𝔭 ≤ length H²(C_(j,x))\_𝔭 + ∑\_(q∈S_F, q odd) v_𝔭(D_(q,x)).

For (c): H¹(C_x) is free of rank one and z_x^Ka is not torsion, so z^(0)\_x = Υ_x·z_x^Ka for a unique
Υ_x in the fraction field of Λ. Evaluate both sides at characters ρ of Γ of finite order by
specialization, localization at 2 and the dual exponential (KatoEulerSystems §4.6). For z^(0)\_x use
the computation in the proof of §5.3(c), at the character χ_(h_x)ρ⁻¹ in place of χ_(h_x); for z_x^Ka
use KatoEulerSystems §5.3 (zetaCriticalInterpolation for f_x at ρ⁻¹). Both give L(E^(h_x) ⊗ ρ⁻¹, 1)
times nonzero explicit factors, the first with the local factors at the odd primes of S_F prime to
h_x removed. Their quotient at ρ is the value at ρ of η_x ε_x Eul_S ∏ D_(q,x); η_x collects the
fixed periods and the Gauss sum of χ_(h_x), and ε_x is the group element produced by the
factorization of the Gauss sum of χ_(h_x)ρ⁻¹ over its coprime conductors. Restrict to ρ whose
conductor exponent has a fixed parity, so that the power of χ_(h_x)(2) in that factorization is
constant. By KatoEulerSystems §4.2 (analyticTwistNonvanishing, Kato §13.5(2)) only finitely many ρ
have L(E^(h_x) ⊗ ρ⁻¹, 1) = 0. After clearing denominators, Υ_x − η_x ε_x Eul_S ∏ D_(q,x) has a
numerator in Λ[1/2] vanishing at infinitely many points ρ(γ) − 1 of the open unit disc, so it is
zero by Weierstrass preparation (Mathlib `PowerSeries.exists_isWeierstrassFactorization`;
PadicMeasuresIwasawaAlgebras §4.3).

For (d), combine the three inequalities. Active primes have D = 1; unused primes contribute
v_𝔭(D_(q,x)) on both sides; the primes of S and the local term at 2 are covered by θ_E; v_𝔭(Eul_S) ≥
0; and η_x, ε_x are units of Λ[1/2].

For (e): two lifts differ by a multiple of a_∞, which does not change the wedge. Base change along x
gives C⁺\_(S_F)(𝕋_x)[1/2] ≃ C_x ⊕ Λ[1/2]a_∞[−1] (the real-place statement of §5.1), so at a
height-one prime 𝔭 of Λ[1/2] the sign rule of SelmerIwasawaCohomology §3.14 (torsion in degree two
subtracts its length, torsion in degree one adds it) gives v_𝔭(u_x) = length
(H¹(C_x)/Λ[1/2]·z_(F,x))_𝔭 − length H²(C_x)_𝔭, which is ≥ 0 by (d). The computation takes place in
the fraction field of Λ, inside that of 𝒪 (base change along x, §4.1(b)), so u_x lies in the
fraction field of Λ. The height-one primes of Λ are (2) and the (P) for P irreducible distinguished,
and every nonzero element of Λ is a power of 2 times a distinguished polynomial times a unit
(PadicMeasuresIwasawaAlgebras §4.3). So an element of the fraction field without pole at the
height-one primes other than (2) lies in Λ[1/2]. Then §2.2 applies to u ∈ 𝒪[G].

**Checks.**

- At a prime ℓ of split multiplicative reduction, W = ℚ₂(−1) and D = 1 − ℓ⁻¹[Fr_ℓ]⁻¹, with D(0) = 1
  − 1/ℓ ≠ 0. Replacing H¹(I_ℓ, V) by V^(I_ℓ)(−1) = ℚ₂ would give 1 − [Fr_ℓ]⁻¹, which vanishes at
  t = 0.
- The direction of Frobenius matters. For a₃ = 0, P₃(Z) = 1 + Z²/3 vanishes where Z² = −3, while
  P₃(Z⁻¹) vanishes where Z² = −1/3; the two give different height-one divisors, and Z_(q,x) =
  χ_(h_x)(Fr_q)[Fr_q]⁻¹ is the one carried by 𝕋_x.
- At 2 the projection e₊ of the element 1 of ℤ₂[{1, σ₋₁}] is (1 + σ₋₁)/2, which is not integral.

*Needs:* statement: §§2.1, 2.2, 4.1, 5.1–5.3; EllipticCurveModularity R29.3; KatoEulerSystems §§4.4,
5.1; PadicMeasuresIwasawaAlgebras §§4.6, 5.1; route: KatoEulerSystems §§4.1, 4.2, 4.4, 4.6, 4.7,
5.1, 5.3, 7.1, 7.2; ModularIwasawaMainConjecturesPartII §§8.6–8.7;
NoncommutativeAndEquivariantIwasawa §4.0; SelmerIwasawaCohomology §§3.3, 3.7, 3.14, 3.15 and
gap:jstar-localization-triangle; ArithmeticGaloisDuality §R02.4.2; PadicMeasuresIwasawaAlgebras
§4.3; Tau Ceti `TauCeti.completedGroupAlgebra.dyadicCoordinate`; Mathlib
`PowerSeries.exists_isWeierstrassFactorization`.

### 5.5 The determinant of a family at the centre

There is a constant C_loc, depending only on E, S, Φ and the data φ_E, ξ, e of §5.3, all fixed at
stage 1 of the order of choices, with the following property. For every binary family F, with u ∈
Λ[G] as in §5.4, and every x ∈ 𝔽₂^b with s₂(E^(h_x)) = 0:

(a) the complex C⁺\_(S_F)(V_(h_x)) has cohomology only in degree one, of dimension two, and u_x(0) is
the coordinate, with respect to the image of β, of a_∞ ∧ z̃′ for any lift z̃′ ∈
H¹(C⁺\_(S_F)(V_(h_x))) of 2z_(F,x)(0); (b) if L(E^(h_x),1) = 0, then u_x(0) = 0; (c) if L(E^(h_x),1)
≠ 0, then u_x(0) ≠ 0 and |v(u_x(0)) − D(h_x)| ≤ C_loc.

In particular u is an integral scalar family for F with constant C_loc (§5.1). (OAI Proposition 3.7
and its proof, pp. 14–15.)

A proof route:

- The centre. Corank zero gives H¹_f(ℚ, V_(h_x)) = 0 (SelmerIwasawaCohomology §4.26). For odd q,
  H¹(ℚ_q, V_(h_x)) = 0 by the local Euler characteristic, H⁰ and H² being zero. Rational Poitou–Tate
  (ArithmeticGaloisDuality §D7.6, *Poitou–Tate for lattices and rational coefficients*) shows that
  H²(G_(ℚ,S_F), V_(h_x)) equals its locally trivial part, which is dual to the locally trivial part
  of H¹(G_(ℚ,S_F), V_(h_x)) through the Weil pairing; the latter lies in H¹_f(ℚ, V_(h_x)) = 0.
  Tate's formula gives dim H¹(G_(ℚ,S_F), V_(h_x)) = 1, as in CMRankZeroConverse §§1.2–1.3. With the
  real line of the real-place statement of §5.1, this is the dimension count of (a).
- Specialization of the determinant. Λ_((t)) is a discrete valuation ring with residue field ℚ₂. By
  §4.1(b) the derived fibre of C⁺\_(S_F)(𝕋_x) at t = 0 is C⁺\_(S_F)(T_(h_x)), whose rational
  cohomology is concentrated in degree one with dimension two, the generic rank (§5.2). Tor over the
  discrete valuation ring then shows that C⁺\_(S_F)(𝕋_x) ⊗ Λ_((t)) has free H¹ of rank two and no
  other cohomology, so det⁻¹ specializes to ∧²H¹(C⁺\_(S_F)(V_(h_x))) (PadicMeasuresIwasawaAlgebras
  §5.1). Since μ(0)θ_E(0) ≠ 0, z_(F,x) has no pole at (t). This proves (a).
- Integral Kummer conditions. For a prime v let Kum_v ⊂ H¹(ℚ_v, T_(h_x)) be the image of the 2-adic
  completion of E^(h_x)(ℚ_v). For v ≠ 2, Kum_v is all of H¹(ℚ_v, T_(h_x)): the quotient T₂H¹(ℚ_v,
  E^(h_x)) vanishes by local duality. Sing₂ = H¹(ℚ₂, T_(h_x))/Kum₂ is free of rank one. exp*_x is
  injective on Sing₂ ⊗ ℚ₂ and maps Sing₂ onto 2^(j₀)ℤ₂, with j₀ depending only on the local curve
  E^(c₂) ⊗ ℚ₂ (SelmerIwasawaCohomology §4.26: H¹_e = H¹_f and the Kummer map is the formal
  exponential; PadicHodgeRegulators §1.4: exp* is adjoint to the exponential under local Tate
  duality and has kernel H¹_g; KatoEulerSystems §6.6 for the logarithm lattice at 2).
- Poitou–Tate count. Let J_x be the image of H¹(G_(ℚ,S_F), T_(h_x)) in Sing₂ and ind_x =
  length(Sing₂/J_x). The Kummer images are exact annihilators at every place, the real place
  included (SelmerIwasawaCohomology §2.12a). The compact–discrete Poitou–Tate sequence for them
  (SelmerIwasawaCohomology §§2.18–2.19), with the complete real-place terms at 2
  (ArithmeticGaloisDuality §R02.4.3, §D7.5 *Duality when p = 2 and K has real places*, and §D7.6;
  §D7.7.4 for the mapping-fibre form), contains the exact sequence 0 → Sing₂/J_x →
  Sel_(2^∞)(E^(h_x)/ℚ)^∨ → H²(G_(ℚ,S_F), T_(h_x)) → ⊕\_(v∈S_F) H²(ℚ_v, T_(h_x)) → E^(h_x)(ℚ)[2^∞]^∨ →
  0, up to real terms killed by 2 of dimension at most two. Sel_(2^∞) is finite of length s(h_x)
  (SelmerIwasawaCohomology §2.12), and H²(ℚ_v, T_(h_x)) is dual to E^(h_x)(ℚ_v)[2^∞]. Hence length
  H²(G_(ℚ,S_F), T_(h_x)) equals s(h_x) − ind_x + ∑_(v∈S_F) length E^(h_x)(ℚ_v)[2^∞] up to an error
  bounded in terms of E and Φ; E^(h_x)(ℚ)[2^∞] injects into E^(c₂)(ℚ₂)[2^∞].
- Determinant. For a perfect ℤ₂-complex with rational cohomology in degree one, the valuation of the
  coordinate of a vector of det⁻¹ is its valuation in ∧² of the free part of H¹, minus the length of
  H², plus the length of the torsion of H¹ (SelmerIwasawaCohomology §3.14). The torsion of
  H¹(C⁺\_(S_F)(T_(h_x))) injects into E^(h_x)(ℚ)[2^∞]. H²(C⁺) differs from H²(G_(ℚ,S_F), T_(h_x)) by
  real terms. a_∞ spans a sublattice of the free part of index bounded by the same torsion. The
  coordinate of 2z_(F,x)(0) in H¹(G_(ℚ,S_F), T_(h_x)) modulo torsion, a free module of rank one
  injecting into Sing₂ with image J_x, has valuation v(exp*\_x(z_(F,x)(0))) − ind_x up to a bounded
  error. The two occurrences of ind_x cancel, and v(u_x(0)) = v(exp*\_x(z_(F,x)(0))) − s(h_x) −
  ∑_(v∈S_F) length E^(h_x)(ℚ_v)[2^∞] up to an error bounded in terms of E, Φ and the data of §5.3.

- Local terms. At q | h_x the curve E has good reduction and inertia acts on E^(h_x)[2^∞] by −1, so
  the inertia invariants are E[2] and the ℚ_q-rational part has length t_q; these lengths sum to
  2w(h_x). At an unused q, reduction identifies E^(h_x)(ℚ_q)[2^∞] with E^(h_x)(𝔽_q)[2^∞], of length
  v(#E^(h_x)(𝔽_q)) (EllipticCurves Layer 4). At ℓ ∈ S the group is that of the fixed local curve
  E^(c_ℓ) ⊗ ℚ_ℓ. Since exp*\_x(z_(F,x)(0)) = θ_E(0)·exp*_x(z^(0)_x(0)), §5.3(c) cancels the unused
  terms and gives (c).
- The vanishing case. If L(E^(h_x),1) = 0, §5.3(c) gives exp*\_x(z_(F,x)(0)) = 0, so the localization
  at 2 lies in H¹_g(ℚ₂, V_(h_x)) = H¹_f(ℚ₂, V_(h_x)) (PadicHodgeRegulators §1.4;
  SelmerIwasawaCohomology §4.26; CMRankZeroConverse §1.4). At odd q there is no condition. Hence
  z_(F,x)(0) ∈ H¹_f(ℚ, V_(h_x)) = 0, the wedge in (a) is zero, and u_x(0) = 0.

**Checks.**

- Sign rule: [ℤ₂ —2^a→ ℤ₂] in degrees one and two has H² = ℤ/2^a, and its inverse determinant
  lattice is 2^aℤ₂ inside the trivialized rational line, so the vector 1 has coordinate 2^(−a) and
  loses a. The opposite sign would add a, and (c) would then compute v(L_*(h)) − 2w(h) + s(h) in
  place of D(h).
- Active terms: for y² = x³ + x, t₃ = 1 and t₅ = 2, since x² + 1 is irreducible over 𝔽₃ and splits
  over 𝔽₅; an active 3 contributes 1 and an active 5 contributes 2 to 2w(h).
- Unused terms: for y² = x³ − x and q = 3, the local length v(#E(𝔽₃)) = v(4) = 2 cancels the
  valuation 2 of the factor 4/3 of §5.3.

*Needs:* statement: §§0.7, 5.1, 5.4; route: §§0.2, 4.1, 5.2–5.4; SelmerIwasawaCohomology §§2.12,
2.12a, 2.18–2.19, 3.14, 4.26; ArithmeticGaloisDuality §§R02.4.2, R02.4.3, R02.4.4, D7.5, D7.6,
D7.7.4; PadicHodgeRegulators §1.4; KatoEulerSystems §6.6; CMRankZeroConverse §§1.2–1.4;
PadicMeasuresIwasawaAlgebras §5.1; EllipticCurves Layer 4.

### 5.6 A uniform lower bound for D(h)

There is a constant C_E, depending only on E, S and Φ, such that every allowed parameter h with
L(E^(h),1) ≠ 0 satisfies v(L_*(h)) ≥ 2w(h) + s(h) − C_E, that is, D(h) ≥ −C_E. The constant does not
depend on the number or the sizes of the primes dividing h. (OAI Theorem 3.1, p. 7, proof p. 16.)

A proof route: by §0.2, L(E^(h),1) ≠ 0 gives s₂(E^(h)) = 0 and finiteness of Sha(E^(h)/ℚ), so s(h)
and D(h) are defined. The tuple (0, h, ∅, ()) is a binary family with trivial G. By §§5.4, 5.5 its
scalar u ∈ Λ is an integral scalar family with constant C_loc, so u₀(0) ∈ ℤ₂ is nonzero and 0 ≤
v(u₀(0)) ≤ D(h) + C_loc. Take C_E = 2C_loc, which also serves §5.7.

*Needs:* statement: §§0.7, 5.1; route: §§0.2, 5.4, 5.5.

### 5.7 The cyclotomic missing-vertex theorem

Let h₀ be an allowed parameter with s₂(E^(h₀)) = 0, let B be a real number, let M be the larger of 1
and the least integer exceeding B + C_loc, and put b_* = 2^(M−1) − 1, which depends only on E, S, Φ
and B. Suppose there is a binary family (b, h₀, Q, (λ_q)) based at h₀ with b > b_* such that
L(E^(h_x),1) ≠ 0 and D(h_x) ≤ B for every x ≠ 0. Then L(E^(h₀),1) ≠ 0 and D(h₀) ≤ B + C_E, with
C_E = 2C_loc as in §5.6, independent of h₀, Q and b. (OAI Theorem 3.2, p. 7, proof p. 16.)

A proof route: for x ≠ 0, §0.2 gives s₂(E^(h_x)) = 0, so §5.5 gives v(u_x(0)) ≤ D(h_x) + C_loc ≤ B +
C_loc. Since b > 2^(M−1) − 1, §5.1 (congruences) gives x ≠ 0 with v(u_x(0) − u₀(0)) ≥ M > B + C_loc.
If u₀(0) were zero or of valuation greater than B + C_loc, then v(u_x(0)) > B + C_loc, a
contradiction. So u₀(0) ≠ 0 and v(u₀(0)) ≤ B + C_loc. Since s₂(E^(h₀)) = 0, §5.5(b) excludes
L(E^(h₀),1) = 0, and §5.5(c) gives D(h₀) ≤ v(u₀(0)) + C_loc ≤ B + 2C_loc. Addresses x ≠ 0 with h_x =
h₀ need no separate treatment, and no constant depends on b, on the number of primes in Q or on the
number of primes dividing h₀.

**Checks.**

- Precision one is automatic: the characters of G take the values ±1 ≡ 1 mod 2, so u_x(0) ≡ u₀(0)
  mod 2 for every x, and at M = 1 the threshold b > 2⁰ − 1 = 0 only asks for a vertex x ≠ 0. The
  threshold carries content from M = 2 on.

*Needs:* statement: §§0.7, 5.1, 5.6; route: §§0.2, 2.3, 5.1, 5.5.

### Dependencies

Layer 5 uses §§0.2, 0.6 and 0.7 (ranks and the forward rank-zero theorem, filters, weights and Sha
lengths) and §§2.1–2.3 (group rings of binary cubes, the integral Fourier intersection and binary
congruences) and the positive complex of §4.1. Kato's classes, smoothing factors, zeta morphisms,
interpolation, structure and bounds come from KatoEulerSystems §§2.0, 3.3, 4.1–4.7, 5.1, 5.3, 6.3,
6.6, 7.1–7.2 and PadicFamilies §4.0.2, the CM bound from ModularIwasawaMainConjecturesPartII
§§8.6–8.7, and the open image from NoncommutativeAndEquivariantIwasawa §4.0. Galois cohomology at 2
with the real place comes from ArithmeticGaloisDuality (R02.3–R02.4, D7.1–D7.7),
NoncommutativeAndEquivariantIwasawa §F.3 and SelmerIwasawaCohomology (§§2.12–2.12a, 3.1–3.3, 3.7,
3.14–3.15, 4.26, with gap:jstar-localization-triangle); the tower and class groups from
IntegralIwasawaTheory §§0.1–0.3 and 3.1; Iwasawa algebra and determinants from
PadicMeasuresIwasawaAlgebras §§4.3, 4.6, 5.1–5.2; the dual exponential from PadicHodgeRegulators
§1.4. Layer 8 consumes §5.6, and Layer 9 consumes §§5.6, 5.7.

## Layer 6: Ring-class towers and their limits

This layer builds, for ring data K (Layer 4), the stage complexes of the twisted Tate modules
T ⊗ χ_h ⊗ Ψ at finite Artin precision over the ring-class tower of K, their limits along one fixed
ultrafilter, and the evaluation maps that test their classes at new primes. E and the notation are
those of Layer 4.

### 6.1 Heegner sums and binary ring families

Let K = ℚ(√k) be ring data (Layer 4). An *active parameter* for K is a parameter h (§0.6) whose
prime factors are good odd primes split in K; then (h, 2Nk) = 1, hk is a parameter, and the primes
dividing h are the *active primes*. For c ≥ 1 prime to N put O_c = ℤ + cO_K and let H_c be its ring
class field. Fix an ideal 𝔫 ⊂ O_K with O_K/𝔫 ≅ ℤ/Nℤ, let x_c ∈ X₀(N)(H_c) be the CM point
ℂ/O_c → ℂ/(𝔫 ∩ O_c)^(−1), and put y_c = π(x_c) ∈ E(H_c). On G_K the character χ_h factors
through Gal(H_|h|/K), and the *primitive Heegner sum* is

  P_h = Σ_(σ ∈ Gal(H_|h| / K)) χ_h(σ) σ(y_|h|).

It satisfies gP_h = χ_h(g)P_h for g ∈ G_K, so the twist isomorphism E^(h) ≅ E over ℚ(√h) makes it a
point of E^(h)(K); for h = 1 it is the Heegner point y_K = Tr_(H₁/K) y₁. Put j_h = j(P_h), the index
of the Conventions in E^(h)(K). Prove: if ord_(s=1) L(E^(h), s)L(E^(hk), s) = 1, then P_h has
infinite order, one of E^(h), E^(hk) has analytic rank one and the other analytic rank zero,
E^(h)(K) has rank one, Sha(E^(h)/ℚ) and Sha(E^(hk)/ℚ) are finite, and Sha(E^(h)/K)[2^∞] is finite;
so j_h, s(h) and s(hk) are finite. (OAI §4, pp. 16–17; §5, p. 29; §9.1, p. 75.)

A *binary ring family* of dimension b for K is a finite set Q of good odd primes split in K and
outside the support S, with a linear form λ_q : 𝔽₂^b → 𝔽₂ for each q ∈ Q, such that

  h_x = ∏_(q ∈ Q) (q*)^(λ_q(x))

is a square in ℚ_p for every prime p | 2N and every x ∈ 𝔽₂^b. Every h_x is an active parameter and
h_0 = 1. With the group G = 𝔽₂^b and its characters indexed by x ∈ 𝔽₂^b as in §2.1, the *inertia
element* g_q ∈ G is the element with g_q(x) = (−1)^(λ_q(x)), and the *universal character*
ε : G_K → G is ε(g) = ∏\_(q ∈ Q) g_q^(n_q(g)), where χ_(q*)(g) = (−1)^(n_q(g)). (OAI §4, p. 17.)

A proof route for the Heegner input: L(E^(h), s)L(E^(hk), s) is the L-function of E over K twisted
by χ_h|\_(G_K), because the induction of χ_h|\_(G_K) to G_ℚ is χ_h ⊕ χ_(hk). The restriction
χ_h|\_(G_K) is a primitive character of Pic(O_|h|): each active prime splits in K and χ_h is ramified
at both places above it. GrossZagierAndArithmeticHeights §8.19, the elliptic form of its §8.15, with
(|h|, N) = 1, every prime of N split, μ(N, D) = 0 and unit index 1, makes ĥ_K(P_h) a nonzero
multiple of the first derivative at s = 1, and §8.3 there gives root number −1, so a simple zero is
a nonzero derivative. The two analytic orders add up to one, so §0.2 gives the ranks of E^(h) and
E^(hk) and the finiteness of their Sha over ℚ; E^(h)(K) ⊗ ℚ is the sum of E^(h)(ℚ) ⊗ ℚ and E^(hk)(ℚ)
⊗ ℚ (AbelianSchemesAndArithmeticModuli §A6.34). For Sha(E^(h)/K)[2^∞], §§0.2 and 0.5 give
s₂(E^(h)/K) = s₂(E^(h)) + s₂(E^(hk)) = 1, which equals the rank of E^(h)(K), so
SelmerIwasawaCohomology §2.12 leaves corank zero for Sha(E^(h)/K)[2^∞]. Only this 2-primary part is
used in Layers 6 and 7.

Its API is:

- K is neither ℚ(i) nor ℚ(√−3), and when E has complex multiplication K is not its CM field: −4 is
  even, 2 is inert in ℚ(√−3), and a field in which every prime of N splits is not the CM field
  (HeegnerPointEulerSystems §7.8). Over G_K, T ⊗ ℚ₂ is absolutely irreducible (§7.8 there and
  NoncommutativeAndEquivariantIwasawa §4.0).
- χ_h is unramified at every prime dividing 2N, and χ_h|_(G_K) is trivial on the decomposition group
  of a place above p | 2N exactly when h ∈ ℚ_p^(×2); so the local twisting class of E^(h) at each
  such place is one of two. Complex conjugation τ acts on Gal(H_c/K) by inversion.
- ord_(s=1) L(E^(h), s)L(E^(hk), s) is odd.
- j_h does not depend on the choice of 𝔫 or of the CM point in its Galois orbit: a Galois translate
  changes P_h by a sign, and a change of 𝔫 acts through Atkin–Lehner involutions, which change π by
  a sign and a rational torsion point (Manin–Drinfeld, EisensteinIdealAndRationalTorsion §7.9).
- In a binary ring family, χ_(h_x)|_(G_K) is the evaluation of ε at x; ε is trivial on the
  decomposition groups above 2N and satisfies ε(τgτ^(−1)) = ε(g).

**Checks.**

- For E of conductor 11 and k = −7: −7 ≡ 1 mod 8 and −7 ≡ 2² mod 11, so ℚ(√−7) is ring data. The
  root number of E is +1 and χ_(−7)(−11) = χ_(−7)(−1)χ_(−7)(11) = −1, so E^(−7) has root number −1
  and L(E, s)L(E^(−7), s) has odd order at s = 1.
- For h = 1, P_1 = y_K, w(1) = 0, and hk = k.

*Needs:* statement: §§0.6, 0.7, 2.1; ClassFieldTheory Layer 13
(`TauCeti.ClassFieldTheory.ringClassField`, `TauCeti.ClassFieldTheory.ringClassArtinEquiv`);
GrossZagierAndArithmeticHeights §0a.2; HeegnerPointEulerSystems §§0.4–0.6, 1.5;
AbelianSchemesAndArithmeticModuli §A6.34. Route: GrossZagierAndArithmeticHeights §§8.3, 8.15, 8.19;
HeegnerPointEulerSystems §7.8; §§0.2, 0.5; SelmerIwasawaCohomology §2.12;
NoncommutativeAndEquivariantIwasawa §4.0; EisensteinIdealAndRationalTorsion §7.9.

### 6.2 Moving characters of finite precision

Let K be ring data and 𝒫 a finite set of good odd primes split in K, with one prime 𝔮 of K above
each q ∈ 𝒫 fixed (the orientation). There is c_E ≥ 0, depending only on E, such that for every i ≥ 1
there are a prime r_i, an integer n_i ≥ 2i and a homomorphism ξ_i : Gal(H_(r_i)/K) → ℤ/2^(n_i)ℤ
with:

1. r_i splits in K, is prime to 2Nk·∏\_(q ∈ 𝒫) q and distinct from r_1, …, r_(i−1), and
   r_i ≡ 1 mod 2^(n_i + c_E + 1);
2. ξ_i is surjective on the inertia group at a fixed prime 𝔯_i of K above r_i;
3. ξ_i(Frob_𝔭) = 0 for every prime 𝔭 of K above 2N, and ξ_i(Frob_𝔮) is odd for every q ∈ 𝒫;
4. v₂(2 + a_(r_i)(E)), v₂(2 − a_(r_i)(E)), v₂ det(1 + Fr_(r_i) | T) and v₂ det(1 − Fr_(r_i) | T) are
   at most c_E.

Put Ψ_i = (1 + t)^(ξ_i) : G_K → Λ_i^×, which is well defined because (1 + t)^(2^(n_i)) = 1 in Λ_i.
The data (r_i, ξ_i, Ψ_i)_(i ≥ 1) form a *moving character* for (K, 𝒫). For an active parameter h
whose prime factors lie in 𝒫 its stage modules are T_i^h = Λ_i ⊗ T ⊗ χ_h ⊗ Ψ_i, free of rank two
over Λ_i. For a binary ring family (§6.1) with Q ⊆ 𝒫, the universal stage modules are T_i^ε = Λ_i[G]
⊗ T, free of rank two over Λ_i[G], on which g ∈ G_K acts by ρ_T(g)Ψ_i(g)[ε(g)]; their evaluation at
x is T_i^(h_x). (OAI Proposition 4.6, pp. 21–23, the definition of Ψ_i, p. 23, and the universal
coefficients, p. 42.)

A *stage diagram* at stage i is a finite diagram over Λ_i, or Λ_i[G] for a fixed G, whose objects
are complexes of §4.3 over K and its completions with coefficients T_i^h or T_i^ε, never cochains of
a ring class field, together with chain maps, homotopies, duality morphisms with their orthogonality
data, and finitely many retained cycles and boundary witnesses. Descent, Shapiro transfer,
coefficient weighting and coset sums are carried out at the stage, and only their images over K
enter. An *inner construction* for (K, S₀, G) is a moving character, the nonprincipal ultrafilter on
the stage index fixed once and for all, and stage diagrams D_i with supports S_i ⊇ S₀ such that
#(S_i ∖ S₀) and the number of objects are bounded in i. It *extends* another inner construction if
each D_i contains the other's stage diagram, for the same ultrafilter. By §4.3 (2) the stage
diagrams have models of bounded rank, and §2.5 gives their limits over Λ or Λ[G], with the
contractions to the original cochains retained. (OAI §4.1, "Target-side data", p. 19.)

A proof route: choose prime ideals 𝔭_1, …, 𝔭_s of K in pairwise distinct conjugate pairs, among them
the oriented primes of 𝒫 with weight w_j = 1, a prime above each p | 2N and split primes generating
Cl(K), these with weight w_j = 0. Choose a basis (m^(a)) of ker(ℤ^s → Cl(K)) and α_a ∈ K^×
generating ∏\_j 𝔭_j^(m_j^(a)). Over K(μ_(2^∞)) prescribe on the 2ⁿ-th roots of α_a/ᾱ_a the
multipliers ζ_(2ⁿ)^(−Σ_j m_j^(a) w_j); valuations at the odd primes of nonzero weight show that
these respect every Kummer relation, and Kummer duality (ClassFieldTheory Layer 5) gives the
automorphism. For r split in a large cyclotomic field, the split ring-class sequence 1 →
(O_K/rO_K)^×/(ℤ/rℤ)^× → Pic(O_r) → Cl(K) → 1 has first term 𝔽_r^×, since O_K^× = {±1}
(ImaginaryQuadraticClassNumber §1.4), and the prescription says that the power-residue character
extends with the stated Frobenius values (ClassFieldTheory Layer 13). For the trace bound, the image
of G_(K(μ_(2^∞))) on T is open in SL₂(ℤ₂) without CM, its commutator subgroup contains an open
subgroup independent of K (NoncommutativeAndEquivariantIwasawa §4.0, AdelicImagesAndModularCurves
§4.1), and it acts trivially on the abelian radical extension; with CM by the field M_E, conjugation
by γ ∈ G_(KM_E) with χ_cyc(γ) = 625 turns σ ∈ G_(KM_E(μ_(2^∞))) into γσγ^(−1)σ^(−625), which fixes
the radicals and acts by ρ_T(σ)^(−624), filling an open subgroup of the norm-one Cartan. The trace
is not identically ±2 on any coset of these open subgroups, and there are finitely many cosets.
Finally a finite Chebotarev condition (Chebotarev Layer 10,
`NumberField.Chebotarev.infinite_frobeniusPrimeSet`) realizes the prescribed element with a chosen
place over r_i, and det(1 ± Fr_r) = 1 ± a_r + r.

Its API is:

- Ψ_i is unramified outside r_i, trivial on the decomposition groups above 2N, and satisfies
  Ψ_i(τgτ^(−1)) = Ψ_i(g)^(−1); so does Ψ_i[ε], and §4.3 (5) applies to T_i^h and T_i^ε.
- In the limit of §2.5, the inertia exponent at the moving prime becomes a unit of ℤ₂, which the
  orientation of the inertia generator makes equal to one, so moving inertia acts by 1 + t; for
  q ∈ 𝒫 the limit of ξ_i(Frob_𝔮) is an odd element of ℤ₂.
- A moving character for 𝒫′ ⊇ 𝒫 is a moving character for 𝒫.

**Checks.**

- In Λ₂ = (ℤ/4ℤ)[t]/(t²), (1 + t)² = 1 + 2t and (1 + t)⁴ = 1, so 1 + t has order 4 ≤ 2^(2·2).
- The inertia group at 𝔯_i in Gal(H_(r_i)/K) is the image of (O_K/r_i)^×/(ℤ/r_i)^× ≅ 𝔽_(r_i)^×,
  cyclic of order r_i − 1. Surjectivity in (2) forces 2^(n_i) | r_i − 1, so no single prime serves
  every stage.
- If r ≡ 1 mod 2^(c+1) and v₂(2 ± a_r) ≤ c, then det(1 ± Fr_r | T) = (2 ± a_r) + (r − 1) has the
  same valuation as 2 ± a_r.

*Needs:* statement: §6.1; ClassFieldTheory Layer 13; ImaginaryQuadraticClassNumber §1.4. Route:
ClassFieldTheory Layer 5; Chebotarev Layer 10; NoncommutativeAndEquivariantIwasawa §4.0;
AdelicImagesAndModularCurves §4.1; HeegnerPointEulerSystems §0.6; EllipticCurves Layer 2.

### 6.3 Characteristic-zero and residual tests

The *characteristic-zero tests* are the fields κ(𝔭) = Frac(Λ/𝔭) for the height-one primes 𝔭 ≠ (2)
of Λ; the *residual test* is Ω = Frac(Λ/(2)). Let K be ring data, h an active parameter, and
(r_i, ξ_i, Ψ_i) a moving character for (K, 𝒫) with every active prime in 𝒫. Let C_r be the limit
(§§2.4, 2.5) of finite models of the full local complexes C(K_v, T_i^h) at the two places above r_i,
and C_p the limit of those at the two places above an active prime p. Prove:

1. C_r ⊗_Λ κ(𝔭) and C_p ⊗_Λ κ(𝔭) are acyclic for every characteristic-zero test;
2. C_r ⊗_Λ Ω and C_p ⊗_Λ Ω are acyclic;
3. on every test the full and strict conditions at these places are quasi-isomorphic, so by §4.3 (4)
   and (5) the Selmer complex with the full condition at r_i and at the active primes is self-dual
   up to conjugate transport.

No prime outside the active primes of h is relaxed. (OAI Lemma 4.7, p. 23.)

A proof route: away from 2 the local complex is the two-direction complex of the tame quotient (Tau
Ceti `TauCeti.tameQuotientEquiv`; ArithmeticGaloisDuality §R02.2.1), with differentials built from
inertia minus one and Frobenius minus one. At r_i the moving inertia acts by 1 + t, so inertia minus
one is t, invertible on every test except κ((t)) = ℚ₂; there both Frobenius differentials have
determinant a unit times r_i + 1 − χ_h(r_i)a_(r_i), of valuation at most c_E by §6.2 since r_i ≡ 1
mod 2^(c_E + 1). At an active place the pro-2 tame inertia acts by −1 through χ_h, so inertia minus
one is −2, a unit in characteristic zero. Over Ω the character χ_h is trivial and Frobenius acts by
zB, with B ∈ GL₂(𝔽₂) the residual Frobenius and z = (1 + t)^a, a odd; z is transcendental over 𝔽₂,
so det(zB − 1) = z² + (tr B)z + 1 ≠ 0, and the second Frobenius differential is p^(−1)zB − 1 = zB −
1 in Ω.

**Checks.**

- If E[2] ⊆ Ẽ(𝔽_p) at an active prime p, then B = 1 and det(zB − 1) = (z + 1)², of t-adic order
  exactly 2 for a odd; for a = 0 it vanishes and C_p ⊗ Ω is not acyclic.
- At the test 𝔭 = (t) the moving inertia acts trivially; acyclicity there comes from the trace bound
  of §6.2, not from the inertia scalar.

*Needs:* statement: §§2.5, 4.3, 6.2. Route: Tau Ceti `TauCeti.tameQuotientEquiv`;
ArithmeticGaloisDuality §R02.2.1.

### 6.4 Residual ranks bounded uniformly in the conductor

For all A, d ≥ 0 there is C(E, A, d) with the following property. Let K be ring data with ω(k) ≤ A,
h an active parameter, (r_i, ξ_i, Ψ_i) a moving character for (K, 𝒫) with every active prime in 𝒫,
and I a set of at most d places of K outside 2Nkhr_i carrying split local models of rank two. Let C
be the limit (§2.5) of the Selmer complexes of T_i^h with the Kummer condition at the places above
2N, the full condition at the places above r_i and the active primes, and one of the four
split-model conditions at each place of I. Then

  Σ_j dim_Ω H^j(C ⊗^L_Λ Ω) ≤ C(E, A, d),

so the minimal free model of C ⊗_Λ 𝒪 has total rank at most C(E, A, d). The bound does not depend on
ω(h), on K beyond ω(k) ≤ A, or on the moving character; it depends only on items 1–2 of the order of
choices and on d. (OAI Lemma 4.8, pp. 23–24.)

A proof route: reduce to 𝔽₂⟦t⟧, where χ_h is trivial. Over Ω the full local complexes at the active
places and their unramified subcomplexes are acyclic (§6.3), so the full condition there may be
replaced by the unramified one, and gap:unramified-change-of-support removes the active places from
the support; this comparison is made at each Artin stage before the limit. The remaining complex has
support 2N, r_i and I, and its Ω-dimensions are bounded by its residual dimensions at t = 0 (a
minimal model over 𝔽₂⟦t⟧). For those, with F_E = ℚ(E[2]) as in the Conventions, KF_E/F_E is at most
quadratic, and the allowed primes Σ of F_E lie above 2N, r_i, I or the primes dividing k, a number
bounded by E, A and d. Kummer theory (ArithmeticGaloisDuality §R02.3.3) bounds the generator rank of
the maximal pro-2 quotient of G_(F_E,Σ), the Schreier bound (ProfiniteProPGroups Layer 3) bounds it
for KF_E, E[2] is trivial over KF_E, and inflation–restriction bounds residual H¹ over K; H⁰, H²
(Euler characteristic) and the local terms follow as in §4.3 (2).

**Checks.**

- The bound concerns ranks only: [𝒪 --2^n--> 𝒪] has total rank two for every n and torsion of length
  n, so no bound on torsion lengths follows from it.

*Needs:* statement: §§4.3, 6.2, 6.3. Route: §2.4; gap:unramified-change-of-support;
ArithmeticGaloisDuality §§R02.2.2, R02.3.3, R02.4.4; ProfiniteProPGroups Layer 3.

### 6.5 Evaluating limit classes on the product of Galois groups

Let K be ring data and (D_i) an inner construction (§6.2), and let C be one of its limiting
complexes: global cochains, or a Selmer complex whose local conditions map isomorphically onto local
H⁰ and injectively into local H¹, with coefficients T_i^h. Put Γ_K = ∏\_i G_K and Γ = Γ_K ⋊ ⟨τ⟩ ⊂ ∏\_i
G_ℚ, with τ acting in every coordinate by one fixed complex conjugation. For g = (g_i) and g′ in
Γ_K, let e⁰_i, e¹_(g,i) and e²_(g,g′,i) be the matrices, with values in Λ_i², of the retained
contraction of the stage-i model into the original cochains, evaluated at 1, at g_i and at (g_i,
g′\_i). Their limits e⁰, e¹_g and e²_(g,g′) along the fixed ultrafilter exist for all g and g′ at
once, and ρ(g) = lim ρ_i(g_i) is a homomorphism Γ_K → GL₂(Λ). Prove:

1. e¹_g d = (ρ(g) − 1)e⁰ and e²_(g,g′) d = ρ(g)e¹_(g′) − e¹_(gg′) + e¹_g.
2. For every field L with a ring map Λ → L, the map x ↦ (g ↦ e¹_g(x)) induces an injection
   H¹(C ⊗_Λ L) → H¹_abs(Γ_K, L²), where H¹_abs is the group of abstract crossed homomorphisms modulo
   principal ones, and e⁰ induces an injection H⁰(C ⊗_Λ L) → (L²)^(Γ_K). The same holds for the
   representation of Γ induced to rank four.
3. On every test of §6.3, H⁰ of the limiting Selmer complex vanishes; with §4.3 (4) its H³ vanishes
   and H¹ and H² are dual.

(OAI Lemma 4.9 and the paragraph after it, pp. 24–25.)

A proof route: at fixed precision every entry lies in the finite ring Λ_j, so one ultrafilter gives
every limit without a diagonal choice. Item 1 holds at each stage as a cochain identity with
finitely many terms. For item 2, at each stage choose at most dim H¹ + 2 group elements (dim H¹ + 4
for the induced module) detecting residual H¹ modulo coboundaries and invariants; evaluation on them
is a chain map to [Λ_i² → (Λ_i²)^d] which is an isomorphism on residual H⁰ and injective on residual
H¹, for Selmer complexes through the localization sequence and the local H⁰ isomorphisms. The
limiting cone has no residual cohomology in degrees at most zero; cancelling unit blocks makes it
start in degree one after every base change, which gives both injections. For item 3: over Ω and at
characteristic-zero tests other than (t), the moving inertia scalar 1 + t ≠ 1 excludes invariants;
at (t), constant sequences act through ρ_T ⊗ χ_h on G_K, which has no invariants by §6.1.

*Needs:* statement: §§2.5, 4.3, 6.2. Route: §§6.1, 6.3; Mathlib `groupCohomology`.

### 6.6 Injectivity of restriction to the common kernel

Let Γ_K^0 ⊂ Γ_K be the subgroup of sequences (g_i) such that every g_i acts trivially on T, on every
ring class field of K and on every quadratic character of G_ℚ. It is normal in Γ and acts trivially
on every stage module T_i^h. Choose g ∈ G_ℚ with ρ_T(g) = ν·1, where ν ∈ 1 + 4ℤ₂ and ν ≠ 1, and put
z_E = g²τg²τ^(−1) and e_E = v₂(ν⁴ − 1). Prove:

1. z_E acts trivially on every ring class field of every imaginary quadratic field and on every
   quadratic character, and ρ_T(z_E) = ν⁴·1; for every x ∈ Γ_K the commutator of x with the constant
   sequence (z_E) lies in Γ_K^0.
2. For every field L of characteristic zero with a ring map Λ → L, restriction
   H¹_abs(Γ_K, L²) → Hom(Γ_K^0, L²) is injective.
3. The same restriction is injective for L = Ω.
4. For every imaginary quadratic field K′, every ring class field H of K′ and every parameter h,
   E^(h)(H)[2^∞] is killed by 2^(e_E).

The constant e_E depends only on E. (OAI Lemma 4.10, p. 25, and proof of Lemma 5.2, p. 31.)

A proof route: g exists because the 2-adic image of G_ℚ is open in GL₂(ℤ₂), or with complex
multiplication contains an open subgroup of (O ⊗ ℤ₂)^× over the CM field, and both contain the
scalars 1 + 2^m for large m (NoncommutativeAndEquivariantIwasawa §4.0). The square g² lies in every
index-two subgroup of G_ℚ, and ring class fields are generalized dihedral over ℚ
(HeegnerPointEulerSystems §0.6), so if g² acts on Gal(H/K′) by σ then z_E acts by σσ^(−1) = 1. For a
crossed homomorphism b vanishing on Γ_K^0, comparing b(z_E x) with b(x z_E) gives (ν⁴ − 1)b(x) = (x
− 1)b(z_E), so b is principal when ν⁴ − 1 is invertible; inflation–restriction (Mathlib
`groupCohomology.H1InfRes_exact`) gives item 2. For item 3 use the sequence of inertia elements at
𝔯_i mapping to the chosen generator of ξ_i: it acts trivially on T, its ring-class image commutes
with every ring-class image, so it is central modulo Γ_K^0, and it acts by 1 + t, which is
invertible in Ω. This needs Γ_K^0 to be defined by the exact actions at every stage, not by actions
converging to the identity. For item 4, z_E fixes H and acts on T₂(E^(h)) = T ⊗ χ_h by ν⁴.

**Checks.**

- For ν = 5, ν⁴ − 1 = 624 = 2⁴·39, so e_E = 4; in general e_E = v₂(ν − 1) + 2 for ν ∈ 1 + 4ℤ₂.
- The scalar ν⁴ is 1 in Ω, so the residual test cannot use z_E; item 3 uses the moving inertia
  scalar 1 + t instead.

*Needs:* statement: §§4.3, 6.2, 6.5. Route: NoncommutativeAndEquivariantIwasawa §4.0;
HeegnerPointEulerSystems §0.6; ClassFieldTheory Layer 13; Mathlib `groupCohomology.H1InfRes_exact`.

### 6.7 Evaluation through the outer limit

Let (C_j)\_(j ∈ J) be limiting Selmer complexes of inner constructions (§§6.2, 6.5), possibly for
different ring data K_j, active parameters and moving characters, completed over 𝒪, whose minimal
𝒪-models have bounded total rank; transport their evaluation matrices through integral contractions
to these models. Let V be a nonprincipal ultrafilter on J, 𝒪_∞ the outer ring of §2.6 (a discrete
valuation ring with uniformizer 2 whose fraction field L_∞ has characteristic zero), C_∞ the complex
over 𝒪_∞ whose matrices are the V-classes of the model matrices, and Γ_∞ = ∏\_j Γ_(K_j). Prove:

1. the evaluation matrices give, for every element of Γ_∞, integral matrices over 𝒪_∞ satisfying the
   identities of §6.5 (1); an outer cycle may be represented by vectors (x_j) with v(d_j x_j) → ∞
   along V, and it still defines a crossed homomorphism;
2. H¹(C_∞ ⊗ L_∞) injects into H¹_abs(Γ_∞, L_∞²);
3. restriction from H¹_abs(Γ_∞, L_∞²) to ∏\_j Γ_(K_j)^0 is injective;
4. these conclusions persist after adjoining to every C_j a fixed finite collection of retained
   integral diagrams.

(OAI Proposition 4.11, arithmetic part, pp. 26–27.)

A proof route: evaluation matrices have entries in Λ and stay integral after the contractions, so
the identities pass entrywise to 𝒪_∞, and a defect d_j x_j of large valuation has evaluations of
large valuation. For item 2, over each Ω choose a detecting list of bounded length as in §6.5,
include the evaluation map to its two-term complex and a unit-pivot contraction of its cone among
the integral diagrams; these pass to 𝒪_∞, and the cone still starts in degree one over L_∞. For item
3, the constant sequence (z_E) of §6.6 is central modulo the product of the exact kernels in every
component with the same scalar ν⁴.

**Checks.**

- The sequence (2^j)\_j lies in the ideal defining 𝒪_∞ and becomes zero, whereas ν⁴ − 1, of valuation
  e_E in every component, becomes 2^(e_E) times a unit: the central-scalar argument survives because
  e_E does not depend on K_j.

*Needs:* statement: §§2.6, 6.5. Route: §6.6.

### 6.8 Irreducible induced representations at the tests

Let L be a characteristic-zero test of §6.3 or the outer field L_∞ of §6.7, and ψ ∈ L^× the image of
the moving inertia scalar 1 + t. Consider the representation of Γ_K, or Γ_∞, on L² from §§6.5 and
6.7 and the induced representation of Γ on L⁴. Prove:

1. if ψ² ≠ 1, the induced representation is absolutely irreducible;
2. if ψ² = 1 at an inner test, it is the sum of the two extensions across τ of the representation of
   Γ_K, which are absolutely irreducible and inequivalent;
3. at L_∞, ψ has infinite order, so item 1 applies.

(OAI Lemma 4.12, p. 27.)

A proof route: the two summands of the restriction to Γ_K are distinguished by moving inertia,
acting by ψ and ψ^(−1). At an inner test constant sequences show that the image contains scalar
multiples of ρ_T(G_K), absolutely irreducible by §6.1. At L_∞ the images of the G_(K_j) have index
at most two in the compact group ρ_T(G_ℚ), which is topologically finitely generated, so there are
finitely many such subgroups (Tau Ceti
`TauCeti.IsTopologicallyFinitelyGenerated.finite_openSubgroup_index_eq`); one of them occurs
V-often, finitely many of its matrices span M₂(ℚ₂) with a fixed nonzero determinant, they are
realized with unit scalars in every component, and the determinant stays nonzero in L_∞. For n ≠ 0,
(1 + t)^n − 1 is nonzero in Ω, hence a unit in 𝒪 and in 𝒪_∞. If ψ² = 1, an equivalence of the two
extensions would be a quadratic self-twist making T ⊗ ℚ̄₂ reducible over G_K, which §6.1 excludes.

**Checks.**

- ψ² = 1 exactly at the tests 𝔭 = (t), where ψ = 1, and 𝔭 = (t + 2), where ψ = −1 and Ψ becomes a
  quadratic character: (1 + t)² − 1 = t(t + 2).

*Needs:* statement: §§6.3, 6.5, 6.7. Route: §6.1; Tau Ceti
`TauCeti.IsTopologicallyFinitelyGenerated.finite_openSubgroup_index_eq`; ProfiniteProPGroups
Layer 3.

### 6.9 Choosing derivative primes by Chebotarev conditions

Let (D_i) be an inner construction for K and w = (w_i) ∈ Γ_K^0. For every precision function i ↦ a_i
≥ i and every finite set of excluded primes at each stage, there are rational primes ℓ_i, one for
each stage, such that:

1. ℓ_i is inert in K, of good reduction, prime to 2Nk, to the moving and active primes, to the
   derivative primes chosen before, and to the excluded set;
2. on a finite Galois extension M_i/ℚ through which the action on T/2^(a_i)T, the ring class fields
   and quadratic characters used at stage i, and all cochain coordinates of D_i factor, Frob_(ℓ_i)
   is the class of τw_i, realized at a chosen place;
3. a_(ℓ_i) ≡ 0 and ℓ_i ≡ −1 mod 2^(a_i), ρ_T(Frob_(ℓ_i)) ≡ J mod 2^(a_i), and the Frobenius at the
   place ℓ_i of K acts on all retained stage-i data as (τw_i)², so the unramified local coordinate
   of a retained cocycle c at ℓ_i is c((τw_i)²);
4. adding the ℓ_i extends the inner construction (§6.2) and leaves every earlier evaluation
   unchanged; for an outer family (§6.7) the choice is made separately for each inner sequence
   before the outer quotient.

For a crossed homomorphism b on Γ and w ∈ Γ_K^0, b((τw)²) = (1 + τ)b(w), and either projection of
the induced module identifies the image of 1 + τ with a free rank-two coefficient module, in
characteristic two as well. No density or size bound on the ℓ_i is asserted. (OAI Lemma 4.13 and the
identity after it, pp. 27–28.)

A proof route: Chebotarev Layer 10 (`NumberField.Chebotarev.infinite_frobeniusPrimeSet`) applied to
M_i/ℚ and the class of τw_i, which is nontrivial on K, gives infinitely many such primes. Exact
triviality of w_i on T, on the ring class fields and on the quadratic characters gives the
congruences and the Frobenius-square statement. For the identity, τ² = 1, w acts trivially on the
coefficients, and the cocycle identity cancels b(τ) + τb(τ) = b(τ²) = 0.

**Checks.**

- b(τwτw) = b(τ) + τb(w) + τb(τ) + b(w) = (1 + τ)b(w).
- ℓ_i ≡ −1 mod 2^(a_i) gives v₂(ℓ_i + 1) ≥ a_i, so the relative ring-class group at ℓ_i, cyclic of
  order ℓ_i + 1, has 2-part of order at least 2^(a_i); and ℓ_i² ≡ 1 mod 2^(a_i + 1).

*Needs:* statement: §§6.2, 6.6. Route: Chebotarev Layer 10; §6.7.

### 6.10 Simultaneous properties of the stage constructions in the limit

Let K be ring data, and (D_i) an inner construction (§6.2) whose stage diagrams consist of Selmer
complexes of the modules T_i^h, or of T_i^ε over Λ_i[G] for a fixed G (§6.2), with the Kummer
condition at the places above 2N, full conditions at the moving and active primes, split local
models at finitely many places, and finitely many retained classes and witnesses. Prove that the
following hold together:

1. every stage diagram has a bounded free model with retained maps to its original cochains, and the
   limits along the fixed ultrafilter of all specified maps, homotopies and dualities exist over Λ,
   or Λ[G], with the same identities (§§2.4, 2.5, 4.3); extending the construction does not change
   earlier limits;
2. after base change to each test of §6.3, the local complexes with the full condition at the moving
   and active primes have no cohomology, the duality of §4.3 is a pairing between H¹ and H², and at
   every place above 2N the Kummer condition retains the whole derived H⁰ (§§4.2, 6.3, 6.5);
3. for the modules T_i^h, the minimal 𝒪-models of the Selmer complexes have total rank at most
   C(E, A, d), for A ≥ ω(k) and d the number of split-model places (§6.4);
4. inner and outer H¹ inject into crossed homomorphisms modulo coboundaries, and stay injective
   after restriction to the exact kernels (§§6.5–6.7); each evaluation, with the identities in
   degree two that it has to satisfy, is enforced by finitely many Chebotarev conditions that leave
   the finite data fixed earlier unchanged (§6.9).

The interface supplies no class and no reciprocity law: every class it is applied to is first built
at the finite stages, together with its local lifts and boundary witnesses. (OAI Theorem 4.14, p.
28.)

*Needs:* statement and route: §§2.4–2.6, 4.2, 4.3, 6.2–6.9.

### Dependencies

Layer 0 supplies parameters, weights, the forward low-rank theorem and the quadratic corank identity
(§§0.2, 0.5–0.7); Layer 2 supplies finite Artin models, limits along a fixed ultrafilter and the
outer discrete valuation ring (§§2.4–2.6); §§4.2, 4.3 supply the Kummer condition and the Selmer
complexes. ArithmeticGaloisDuality supplies derived local and global duality with local conditions
and the finiteness, Kummer and Euler-characteristic inputs; SelmerIwasawaCohomology supplies Selmer
complexes as mapping fibres, condition-change triangles and Kummer annihilators, with
gap:unramified-change-of-support requested from it. GrossZagierAndArithmeticHeights and
HeegnerPointEulerSystems supply the Heegner points and the input of §6.1, ClassFieldTheory and
ImaginaryQuadraticClassNumber the ring class fields, NoncommutativeAndEquivariantIwasawa and
AdelicImagesAndModularCurves the 2-adic images, and Chebotarev the prime realizations.

## Layer 7: Ring-class determinants and the fixed-K transfer

This layer builds Kolyvagin derivative classes at 2 in the complexes of Layer 6, compares their
class-dual determinant coordinates across switches, bounds them at (2) uniformly in the conductor,
identifies their values at t = 0 with Heegner indices and Sha lengths, and transfers nonvanishing to
a missing vertex for fixed K. It proves OAI Corollary 4.1 (§7.8) and Theorem 4.2 (§7.9). E is as in
Layer 4.

### 7.1 Kolyvagin derivatives at 2 and the switch formula

Let K be ring data, h an active parameter with c = |h|, (r_i, ξ_i, Ψ_i) a moving character for (K,
𝒫) with the active primes in 𝒫, and I a finite set of derivative primes chosen successively by §6.9,
with split models from §4.4, whose hypotheses hold for M = T_i^h because §6.9 chooses ℓ with a_i ≥
i. Let C_I be the limiting Selmer complex of T_i^h with the Kummer condition at the places above 2N,
the full condition at the places above r_i and the active primes, and U_sing at the places of I. Let
m_E = 2^(2e_E)·Φ_E, where Φ_E is the least common multiple of the exponents of the geometric
component groups of E at the primes dividing 2N; m_E depends only on E. For n = ∏\_(ℓ ∈ I) ℓ, define
the stage-i class P_I as follows. Take y_(c r_i n) ∈ E(H_(c r_i n)) and apply D_n = ∏\_(ℓ | n) D_ℓ,
where D_ℓ = Σ_(j=1)^ℓ jσ_ℓ^j and σ_ℓ generates Gal(H_(c r_i n)/H_(c r_i n/ℓ)), cyclic of order ℓ +
1, with the orientation of the tame generator of §4.4. Working modulo 2^a with a ≥ i + e_E and with
the ℓ chosen at precision at least a + 1, take the Kummer class of D_n y_(c r_i n); descend
Φ_E·2^(e_E) times it from H_(c r_i n) to H_(c r_i) and multiply the descended class by 2^(e_E);
transfer it to K by Shapiro's lemma and the coefficient map Λ_i[Gal(H_(c r_i)/K)] → Λ_i, [σ] ↦
χ_h(σ)Ψ_i(σ); and retain the resulting cycle, its local lifts and its boundary witnesses in the
stage diagram. Prove that the limits P_I ∈ H¹(C_I) exist, satisfy U_sing at every place of I, and
satisfy, for every finite I and every derivative prime ℓ ∉ I chosen by §6.9,

  fin_ℓ(P_(I ∪ {ℓ})) = 0,  sing_ℓ(P_(I ∪ {ℓ})) = J·fin_ℓ(P_I),

where fin_ℓ(P_I) is read through the unramified localization of P_I at ℓ, which lies in Fin_ℓ. The
integer m_E does not depend on h, on ω(h) or on I. A *ring-class instance* is such a datum (K, h,
moving character, inner construction) with its classes P_I for all I. (OAI Lemma 5.2, pp. 30–33, and
"The paired arithmetic determinant", pp. 33–34.)

A proof route: the relative ring-class group at an inert ℓ is cyclic of order ℓ + 1, and for
distinct primes these groups form a product because the global units ±1 die in the residue-unit
quotients (HeegnerPointEulerSystems §0.4). (σ_ℓ − 1)D_ℓ = (ℓ + 1) − Σ_(j=0)^ℓ σ_ℓ^j
(EulerSystemsAndKolyvaginSystems §3.1). The point relations Tr y_(crn) = a_ℓ y_(crn/ℓ) and ỹ_(crn) =
Fr_ℓ ỹ_(crn/ℓ) (HeegnerPointEulerSystems §§2.2, 2.6) have no cuspidal term because π(∞) = O. With
a_ℓ ≡ ℓ + 1 ≡ 0 to precision above a, the derivative Kummer class is invariant; the descent
obstruction and ambiguity lie in cohomology with coefficients in E(H)[2^a] ⊆ E[2^(e_E)] (§6.6 (4)),
so the factor 2^(2e_E) gives a descent free of ambiguity (EulerSystemsAndKolyvaginSystems §3.5),
performed once from H_(c r_i n). The weighted coset sums of Shapiro's lemma (ProfiniteCohomology
Layer 7) involve no division by the group order. At the places above 2N the extensions are
unramified, H¹ of the connected Néron model over an unramified extension vanishes
(NeronModelsAndSemistableAbelianVarieties §6.4b, with Lang's theorem, ReductiveGroupsPartII
§RG2.3.7), and the remaining obstruction is killed by Φ_E, since geometric component groups do not
change under unramified extension (§1.10 there); transfer keeps the Kummer condition because Ψ_i is
trivial there. At ℓ: the lower field splits at ℓO_K, which is principal; for a 2^a-division point Q
of the lower point X, with Fr the ℓ-power Frobenius on reductions, the finite coordinate is (Fr² −
1)Q̃ = (a_ℓFr − (ℓ + 1))Q̃; the descent cocycle, compared with the actual point (ℓ + 1)/2^a·Y −
a_ℓ/2^a·X, gives singular coordinate (a_ℓ − (ℓ + 1)Fr)Q̃ up to torsion killed by 2^(e_E); and (Fr −
a_ℓ)(a_ℓFr − (ℓ + 1)) = a_ℓ − (ℓ + 1)Fr gives sing = (Fr − a_ℓ)·fin, which is J·fin in the limit.
The reduction of the derivative point is ℓ(ℓ + 1)/2·FrX̃, which is 2^a times a point fixed by Fr²
when v₂(ℓ + 1) ≥ a + 1, so the new finite coordinate vanishes modulo 2^a; passing from E[2^a] to
E[2^i] with a − i ≥ e_E removes the torsion ambiguity. A new switch extends the same stage diagrams
and ultrafilter (§6.10). These local formulas agree with the computation behind Howard 2004,
Proposition 1.7.4, whose odd-p global hypotheses are not used. The identification of C_I with the
complex that has ℓ in its support with the condition U_fin is gap:unramified-change-of-support.

Its API is:

- Over Frac Λ the full local complexes at r_i and the active primes are acyclic (§6.3), so §4.3 (4)
  and (5) give an isomorphism δ_I : H¹(C_I ⊗ Frac Λ) → H²(C_I ⊗ Frac Λ)^*. The *paired functional*
  is ϕ_I = δ_I(P_I). Over 𝒪, over Λ_𝔭 for height-one 𝔭 ≠ (2) and over Λ_(t), it is represented by a
  closed degree-two functional obtained by lifting P_I through integral contractions of those
  acyclic local complexes and composing with the retained integral duality; over 𝒪, 2^(a_E)ϕ_I is
  integral for an a_E depending only on E.
- If H^j(C_I ⊗ Frac Λ) is a line for j = 1, 2 and zero otherwise, the *class-dual coordinate* u_I is
  the coordinate of [P_I] ⊗ ϕ_I ∈ H¹ ⊗ (H²)^* = 𝒟(C_I ⊗ Frac Λ) in a fixed basis of the integral
  line 𝒟(C_I) = (det_Λ C_I)^(−1) (SelmerIwasawaCohomology §3.14); if C_I ⊗ Frac Λ is acyclic,
  u_I = 0. Write u_h = u_∅.
- Changing the basis of 𝒟(C_I) multiplies u_I by a unit of Λ, and replacing P_I by αP_I multiplies
  u_I by α².
- In 𝒟, a summand [𝒪 --π^d--> 𝒪] in degrees one and two contributes π^(−d): torsion in degree two
  lowers the valuation of a coordinate by its length.

**Checks.**

- For ℓ = 3, D = σ + 2σ² + 3σ³ in ℤ[ℤ/4ℤ] and (σ − 1)D = 3 − σ − σ² − σ³ = 4 − (1 + σ + σ² + σ³).
- Σ_(j=1)^ℓ j = ℓ(ℓ + 1)/2: for ℓ = 7 and a = 2, v₂(8) = 3 ≥ a + 1 and 28 = 4·7; for ℓ = 3 and a =
  2, v₂(4) = a and 6 has valuation a − 1, so v₂(ℓ + 1) ≥ a + 1 is needed.
- If X² − aX + ℓ = 0 then (X − a)(aX − (ℓ + 1)) = aX² − (a² + ℓ + 1)X + a(ℓ + 1) = a − (ℓ + 1)X.

*Needs:* statement: §§4.3, 4.4, 6.1, 6.2, 6.6, 6.9, 6.10; SelmerIwasawaCohomology §3.14;
PadicMeasuresIwasawaAlgebras §5.1. Route: HeegnerPointEulerSystems §§0.4, 0.6, 2.2, 2.6;
EulerSystemsAndKolyvaginSystems §§3.1, 3.5; ProfiniteCohomology Layer 7;
NeronModelsAndSemistableAbelianVarieties §§1.10, 2.2, 6.4b; ReductiveGroupsPartII §RG2.3.7;
gap:unramified-change-of-support.

### 7.2 Integrality of the coordinate away from (2)

Let C_∅ be the complex of a ring-class instance (§7.1) with class P_∅, functional ϕ_∅ and coordinate
u_h, and suppose that dim H^j(C_∅ ⊗ Frac Λ) ≤ 1 for j = 1, 2 and that H^j(C_∅ ⊗ Frac Λ) = 0 for
other j. Then u_h ∈ Λ[1/2]. The hypothesis holds whenever the central rational cohomology H^j(C_∅
⊗^L_Λ ℚ₂), at t = 0, has dimensions 0, 1, 1, 0 in degrees 0 to 3; this is so (i) when ord_(s=1)
L(E^(h), s)L(E^(hk), s) = 1, and (ii) for h = 1 when s₂(E/K) = 1. (OAI Proposition 5.5, pp. 35–36.)

A proof route: at t = 0 the full local complexes at r_i and at the active primes are acyclic (§6.3),
so H¹(C_∅ ⊗ ℚ₂) is the rational Kummer Selmer space of E^(h) over K, of dimension s₂(E^(h)/K)
(SelmerIwasawaCohomology §§2.11–2.12, 4.26); H⁰ vanishes by §6.5 (3) and H² is dual to H¹. In case
(i), s₂(E^(h)/K) = s₂(E^(h)) + s₂(E^(hk)) = 1 by §§0.2 and 0.5. Upper semicontinuity bounds the
generic dimensions by the central ones. For the valuation, localize at a height-one prime 𝔭 ≠ (2);
by §6.3 and §6.5 (3) the fibre has cohomology only in degrees one and two, so there is a free model
[Λ_𝔭^s → Λ_𝔭^s] after cancelling unit blocks, and a primitive generic kernel vector has nonzero
fibre image. If s > 1 and ψ² ≠ 1, the induced representation is absolutely irreducible (§6.8); §2.8
and §6.9 give a derivative prime whose finite localization has rank two and is nonzero on the
primitive vector; the relaxed localization image is a self-annihilating plane containing Fin_ℓ,
hence equal to it, so the switched fibre has dimension s − 2, while generically §§2.7 and 7.1 keep
rank one, the class and the valuation. If ψ² = 1, conjugation splits the fibre into two signs whose
Galois summands are inequivalent (§6.8), each sign has a hyperbolic local pairing whose isotropic
lines are the two axes, and a rank-two switch (both signs present) or a rank-one switch followed by
a rank-two switch (one sign) lowers the dimension. At fibre dimension one the minimal self-dual
model is [Λ_𝔭 → Λ_𝔭] with zero differential, the class and functional are integral, and v_𝔭(u_h) ≥ 0
by §2.7. Since Λ is normal, Λ = ∩_𝔭 Λ_𝔭 (PadicMeasuresIwasawaAlgebras §4.1), so u_h ∈ Λ[1/2]. The
two-sign reduction follows Howard 2004, Lemmas 1.5.3 and 1.6.4, without their odd-p hypotheses.

**Checks.**

- Case (ii) concerns s₂, not the rank of E(K): a finite E(K) with Sha(E/K)[2^∞] ⊇ ℚ₂/ℤ₂ would also
  give central dimensions 0, 1, 1, 0.

*Needs:* statement: §§0.2, 0.5, 6.3, 6.5, 7.1; SelmerIwasawaCohomology §§2.11–2.12, 4.26. Route:
§§2.7, 2.8, 4.4, 6.8, 6.9; PadicMeasuresIwasawaAlgebras §4.1.

### 7.3 A bound at (2) uniform over ring-class instances

Fix A ≥ 0. Let 𝒞 be a collection of ring-class instances (§7.1) with ω(k) ≤ A and
dim H¹(C_∅ ⊗ Frac Λ) = 1, and assume:

- (H1) for every d there is R_d such that for every instance in 𝒞 and every set I of at most d
  derivative primes chosen by §6.9, the minimal 𝒪-model of C_I ⊗_Λ 𝒪 has total rank at most R_d;
- (H2) the outer construction of §6.7 and the realization of §6.9 apply to every sequence of
  instances in 𝒞 together with their classes, degree-two cocycle identities and the localization and
  duality triangles of §§4.3 and 4.4;
- (H3) there is a with 2^a ϕ_I integral over 𝒪 for every instance in 𝒞 and every I.

Then there is C such that v_(2)(u_h) ≥ −C for every instance in 𝒞, where v_(2) is the valuation of
Λ_(2); C depends only on E, A, (R_d) and a. (OAI Proposition 5.7, pp. 37–38.)

A proof route: suppose v_(2)(u_j) → −∞ along a sequence of instances. At Ω moving inertia excludes
invariants and self-duality kills H³ and makes H¹ and H² of equal dimension, so the minimal 𝒪-models
are [𝒪^n → 𝒪^n] with n fixed on a V-large set for a nonprincipal ultrafilter V. Transport classes,
cleared functionals, evaluation matrices and witnesses through integral contractions; §6.7 gives 𝒪_∞
(§2.6) with injective evaluation and restriction to the exact kernels, and §6.8 gives absolute
irreducibility over L_∞. A primitive inner kernel vector has a unit coordinate V-often, so the outer
kernel has dimension s ≥ 1. If s > 1, §2.8 applied to two outer classes, one of them the surviving
primitive vector, gives a rank-two evaluation; realize it by inner derivative primes chosen by §6.9
at every inner stage, adjoined to the same stage diagrams and ultrafilters. §2.7 keeps every inner
valuation and the outer rank drops by two; outer cycles need only approximate inner lifts (§6.7
(1)). After finitely many switches the outer rank is one, a nonzero maximal minor of the outer
differential gives inner minors of one finite valuation V-often, and §2.9 bounds v(u_j) from below,
a contradiction.

**Checks.**

- The 1 × 1 matrices [2^j] have bounded size and torsion lengths j → ∞, and their outer limit is the
  zero matrix: (H1) alone gives no bound, and the rank reduction of (H2) is what produces a nonzero
  terminal minor.

*Needs:* statement: §§4.3, 4.4, 6.7, 6.9, 7.1. Route: §§2.6–2.9, 6.8, 7.2.

### 7.4 Heegner index and Sha at the centre

Let K be ring data and h an active parameter with ord_(s=1) L(E^(h), s)L(E^(hk), s) = 1, so that
§6.1 applies, and write ℓ₂Sha(E^(h)/K) for the ℤ₂-length of Sha(E^(h)/K)[2^∞]. There is C_E,
depending only on E and π, such that:

1. With A_h = Res_(K/ℚ)(E^(h)_K) and B_h = E^(h) × E^(hk),

     | ℓ₂Sha(E^(h)/K) − s(h) − s(hk) − Σ_(p | k) t_p | ≤ C_E.

2. For the coordinate u_h of §7.1, which lies in Λ[1/2] (§7.2) and is regular at (t) (§2.10), with
   u_h(0) its image under t ↦ 0,

     | v(u_h(0)) − 2j_h + ℓ₂Sha(E^(h)/K) + 2Σ_(p | h) t_p | ≤ C_E,

   and hence, when ω(k) ≤ A,

     | v(u_h(0)) − 2j_h + s(h) + s(hk) + 4w(h) | ≤ 2C_E + 2A.

C_E does not depend on K, h, ω(h) or the moving character. (OAI Proposition 5.10, pp. 40–42.)

A proof route for 1: A_h(ℚ) = E^(h)(K), Sha(A_h/ℚ) ≅ Sha(E^(h)/K), and there are isogenies A_h ⇄ B_h
whose composites are multiplication by 2 (AbelianSchemesAndArithmeticModuli §A6.34 and
gap:quadratic-abelian-sha). Apply ArithmeticStatisticsPartVI, "Selmer isogeny quotient", built on
HeightsRationalPointsAndObstructions §3.18c, to A_h → B_h at the prime 2; the 2-primary parts of Sha
are finite on both sides (§6.1), so the reduced 2-primary quotients are the full 2-primary groups.
The terms Q(φ) and Q(φ^∨) are at most 2, both sides having rank one; the torsion ratios are bounded
by §6.6 (4), and the real and dyadic factors by the degree. At primes split in K, which include
those dividing 2Nh, A_h ≅ B_h over ℚ_p and the Tamagawa numbers agree; at an odd p | k, §4.5 gives
c_p(B_h) = c_p(E^(hk)) = 2^(t_p) and c_p(A_h) = 1, with unit differential factors since p is odd; at
other odd primes both have good reduction.

A proof route for 2: at stage i the split trace relation Tr_(H_(c r_i)/H_c) y_(c r_i) = (a_(r_i) −
σ_(𝔯_i) − σ_(𝔯̄_i))y_c (HeegnerPointEulerSystems §2.3) shows that at t = 0 the class P_∅ is m_E·β_i
times the Kummer class of P_h, with β_i = a_(r_i) − 2χ_h(r_i), through a comparison of the Kummer
Selmer complex of E^(h) over K with the stage complex modulo t, retained with its boundary witness;
v₂(β_i) ≤ c_E (§6.2), so the central class is nonzero and the generic and central rational ranks are
one. Represent ϕ_∅ over Λ_(t), where the local complexes at the active primes and at r_i contract,
and apply §2.10. In the integral Kummer complex of E^(h) over K, degree-two torsion has the length
of Sel_(2^∞)(E^(h)/K)/div = Sha(E^(h)/K)[2^∞] (by §4.3 (4) and derived base change to ℚ₂/ℤ₂), the
pairing between the free quotients of H¹ and H² is perfect, and torsion in degrees one and three is
bounded by §6.6 (4); the point of index 2^(j_h) and its functional contribute 2j_h. Each of the two
places above an active prime p contributes exactly −t_p by §4.5, with no error term; the places
above r_i contribute at most 2c_E, through the valuation of r_i + 1 − a_(r_i)χ_h(r_i); the places
above 2N, where K is split and the local twisting classes are finitely many (§6.1), contribute an
amount bounded in terms of E. Substitute item 1, Σ_(p | k) t_p ≤ 2ω(k) and 2Σ_(p | h) t_p = 4w(h).

**Checks.**

- Each active prime splits in K and contributes at two places, 2t_p in total, which sums to 4w(h)
  rather than 2w(h).
- For h = 1 the active sum is empty and item 2 reads | v(u_1(0)) − 2j_1 + s(1) + s(k) | ≤ 2C_E + 2A,
  with j_1 the index of y_K in E(K).

*Needs:* statement: §§0.7, 2.10, 6.1, 7.1, 7.2. Route: §§4.2, 4.3, 4.5, 6.2, 6.6;
HeegnerPointEulerSystems §2.3; AbelianSchemesAndArithmeticModuli §A6.34; gap:quadratic-abelian-sha;
ArithmeticStatisticsPartVI, "Selmer isogeny quotient"; HeightsRationalPointsAndObstructions §3.18c;
SelmerIwasawaCohomology §2.12a.

### 7.5 The universal relaxed class and unused primes

Let (Q, (λ_q)) be a binary ring family of dimension b for K (§6.1), G = 𝔽₂^b, ε the universal
character, and (r_i, ξ_i, Ψ_i) a moving character for (K, 𝒫) with Q ⊆ 𝒫. The *universal relaxed
class* z_rel is the limit of the stage classes obtained as in §7.1, with I = ∅, from y_(r_i ∏\_(q ∈
Q) q) and the coefficient map Λ_i[Gal(H_(r_i ∏ q)/K)] → Λ_i[G], [σ] ↦ Ψ_i(σ)[ε(σ)], in the Selmer
complex C_rel of the universal stage modules T_i^ε of §6.2 over Λ[G], with the Kummer condition at
2N and the full condition at r_i and at every q ∈ Q. Its functional ϕ_rel is built over 𝒪[G] as in
§7.1, using that the full local complexes at r_i and at q ∈ Q are acyclic modulo the maximal ideal
of the local ring 𝒪[G] (§6.3). For x ∈ 𝔽₂^b write u_(rel,x) for the class-dual coordinate of the
evaluation at x, and u_x for the coordinate u_(h_x) of §7.1 with the same moving character. For q ∈
Q let θ_q = (1 + t)^(m_q)[ε(Frob_𝔮)] ∈ Λ[G]^× be the full scalar Frobenius at the oriented prime 𝔮,
where m_q ∈ ℤ₂ is the odd limit of ξ_i(Frob_𝔮) (§6.2), and put

  e_q = a_q − θ_q − θ_q^(−1),  l_q = det(1 − q^(−1)θ_q Fr_q | T)·det(1 − q^(−1)θ_q^(−1) Fr_q | T).

Prove: e_q and l_q are units of 𝒪[G] and l_q − e_q² ∈ 2𝒪[G]; for every x and every q with λ_q(x) =
0, removing q from the relaxed set multiplies the class-dual coordinate by l_(q,x)/e_(q,x)², up to a
unit of Λ; and hence

  η = ∏_(q ∈ Q) (1 + ((l_q/e_q² − 1)/2)·(1 + g_q)) ∈ 𝒪[G]

satisfies η_x·u_(rel,x) = (unit of Λ)·u_x for every x. No denominator growing with #Q occurs. (OAI
Lemma 5.11 and the construction before it, pp. 42–43.)

A proof route: when q is unused at x, the split trace relation (HeegnerPointEulerSystems §2.3)
multiplies the class by e_(q,x), the functional, being its dual, is multiplied by e_(q,x) as well,
and the condition-change triangle (SelmerIwasawaCohomology §2.23) with
gap:unramified-change-of-support inserts the singular local complexes at the two places above q,
whose determinants are the two factors of l_(q,x); orientation conventions change only units. Modulo
the maximal ideal (2, augmentation) of 𝒪[G], θ_q becomes (1 + t)^m with m odd, transcendental over
𝔽₂; modulo 2, det(1 − q^(−1)θ Fr_q | T) ≡ 1 + a_qθ + θ², and (1 + a_qθ + θ²)(1 + a_qθ^(−1) +
θ^(−2)) = (a_q + θ + θ^(−1))², so l_q ≡ e_q² mod 2 and both are units. Each factor of η evaluates at
x to l_(q,x)/e_(q,x)² when λ_q(x) = 0 and to 1 when λ_q(x) = 1.

**Checks.**

- (1 + aθ + θ²)(1 + aθ^(−1) + θ^(−2)) = (a + θ + θ^(−1))² holds exactly, since the factors are θ(a +
  θ + θ^(−1)) and θ^(−1)(a + θ + θ^(−1)); the congruence l_q ≡ e_q² mod 2 uses q ≡ 1 and −a ≡ a
  modulo 2.
- (1 + g_q)(x) is 2 when λ_q(x) = 0 and 0 when λ_q(x) = 1; the factor 2 is absorbed by
  l_q/e_q² − 1 ∈ 2𝒪[G].

*Needs:* statement: §§2.1, 6.1–6.3, 7.1. Route: HeegnerPointEulerSystems §2.3;
SelmerIwasawaCohomology §§2.23, 3.14; gap:unramified-change-of-support.

### 7.6 A clearing factor bounded on the family

In the setting of §7.5, assume s₂(E/K) = 1 and that for every x, after evaluation at x and passage
to the fraction field, C_rel either has no cohomology or has one-dimensional H¹ and H² and nothing
else. Then there are f, d ∈ 𝒪[G] with f_x·η_x·u_(rel,x) = d_x for every x, f_0 ∈ Λ, v(f_0(0)) ≤ c_\*,
and, for every M ≥ 1, no power of t below t^(−L(M)) in any f_x modulo 2^M. The constants c_* and
L(M) depend only on E, π and K (items 1–3 of the order of choices), not on b, Q or the moving
character. (OAI Proposition 5.14, p. 45.)

A proof route: at augmentation the localization triangles present C_rel as the base complex C_base
(h = 1, Kummer at 2N, full at r_i) extended by the singular local blocks of the places above the q ∈
Q in degrees one and two, with upper triangular differential (SelmerIwasawaCohomology §2.23 and
gap:unramified-change-of-support); this graded model lifts over Λ[G] by splitting disks over the
local augmentation ring and lifting invertible basis changes. The block of q has determinant
l_(q,0), of residual t-order at most 4: at each of its two places the residual polynomial 1 + a_qθ +
θ² has t-order 0 when a_q is odd and 2 when a_q is even, since θ ≡ (1 + t)^m with m odd. Eliminate
all blocks at once by §2.11; the result has the size of the augmentation C_base, which §4.3 (2)
bounds in terms of K, together with uniform bounds on the poles. By s₂(E/K) = 1 and §6.5 (3), C_base
⊗^L ℤ₂ has one-dimensional rational H¹ and H², and its torsion length is bounded by the length of
the finite group Sel_(2^∞)(E/K)/div (SelmerIwasawaCohomology §2.12a), by §6.6 (4) and by c_E at r_i.
Apply §2.12, with η and the inverse of the eliminated block determinant in the numerator.

**Checks.**

- With an even exponent m = 2^v m′, m′ odd, 1 + θ ≡ m′t^(2^v) to leading order and (1 + θ)² has
  t-order 2^(v+1): the pole bounds would depend on v, which is why every q ∈ Q is prescribed with
  odd exponent.

*Needs:* statement: §§2.11, 2.12, 7.5. Route: §§4.3, 6.2, 6.5, 6.6; SelmerIwasawaCohomology §§2.12a,
2.23; gap:unramified-change-of-support.

### 7.7 Verifying the hypotheses for all ring-class instances

Prove:

1. For every ring data K with ω(k) ≤ A, every active parameter h and every moving character for (K,
   𝒫) with the active primes in 𝒫, the construction of §7.1 is a ring-class instance satisfying the
   hypotheses of §§7.2 and 7.4, and the collection of all such instances satisfies (H1)–(H3) of §7.3
   with R_d = C(E, A, d) from §6.4 and a = a_E. Hence there is C(E, A), depending only on items 1–2
   of the order of choices, with v_(2)(u_h) ≥ −C(E, A) for every such instance with ord_(s=1)
   L(E^(h), s)L(E^(hk), s) = 1.
2. For a binary ring family for K with s₂(E/K) = 1 and a moving character for (K, 𝒫) with Q ⊆ 𝒫, the
   universal class and functional of §7.5 exist over Λ[G] and 𝒪[G]; their evaluation at x agrees
   with the construction of §7.1 for h_x and the same moving character through retained comparison
   matrices and homotopies; at t = 0 the multiplier attached to the universal split prime is a_(r_i)
   − 2[ε(Frob_(𝔯_i))], whose evaluation at x is a_(r_i) − 2χ_(h_x)(r_i); and under the constituent
   condition of §7.6 all hypotheses of §7.6 hold with bounds independent of b and Q.

(OAI Proposition 5.15, pp. 45–46, and the construction on p. 42.)

A proof route: §6.10 retains the classes and witnesses of §7.1 with their evaluations and
exact-kernel restrictions, and each switch extends the same stages, which gives (H2); §6.4 gives
(H1); the integral construction of ϕ_I over 𝒪 gives (H3). The central trace comparison and the
Λ_(t)-representative are those in the proof of §7.4, with §4.5 at the active places. For a family
the target-side construction is made over Λ_i[G] for the fixed G; evaluating at x is compatible with
the finite coefficient map and with each target identity, there are finitely many characters, and
the two Frobenius values at r_i agree because G has exponent two.

**Checks.**

- [ε(Frob_(𝔯̄_i))] = [ε(Frob_(𝔯_i))]^(−1) = [ε(Frob_(𝔯_i))] since G has exponent two, so the
  split-prime multiplier a_(r_i) − [ε(Frob_(𝔯_i))] − [ε(Frob_(𝔯̄_i))] at t = 0 is a_(r_i) −
  2[ε(Frob_(𝔯_i))].

*Needs:* statement: §§4.5, 7.1–7.6. Route: §§4.5, 6.4, 6.10.

### 7.8 The ring-class lower bound

For every A ≥ 0 there is C(E, A), depending only on E, π and A, such that for every ring data K =
ℚ(√k) with ω(k) ≤ A and every active parameter h for K with ord_(s=1) L(E^(h), s)L(E^(hk), s) = 1,

  2j_h ≥ 4w(h) + s(h) + s(hk) − C(E, A).

The bound does not depend on K beyond ω(k) ≤ A, on h, or on ω(h). (OAI Corollary 4.1, p. 17; proof,
p. 42.)

A proof route: take a moving character with 𝒫 the set of active primes (§6.2). §7.7 (1) gives the
hypotheses of §§7.2 and 7.3, so u_h ∈ Λ[1/2] and v_(2)(u_h) ≥ −C. Since Λ is normal, 2^C u_h ∈ Λ
(PadicMeasuresIwasawaAlgebras §4.1), so v(u_h(0)) ≥ −C. Insert this into §7.4 (2).

**Checks.**

- For h = 1 the statement is 2j_1 ≥ s(1) + s(k) − C(E, A), with j_1 the index of y_K in E(K),
  whenever L(E, s)L(E^(k), s) has a simple zero.

*Needs:* statement: §§0.7, 6.1. Route: §§6.2, 7.2–7.4, 7.7; PadicMeasuresIwasawaAlgebras §4.1.

### 7.9 The fixed-K missing-vertex theorem

Let K = ℚ(√k) be ring data with s₂(E/K) = 1, and B ≥ 0. Suppose that for every b₀ there are b ≥ b₀
and a binary ring family of dimension b for K such that for every nonzero x ∈ 𝔽₂^b, ord_(s=1)
L(E^(h_x), s)L(E^(h_x k), s) = 1 and

  2j_(h_x) − 4w(h_x) − s(h_x) − s(h_x k) ≤ B.

Then ord_(s=1) L(E, s)L(E^(k), s) = 1. Neither rank one of E(K) nor finiteness of Sha at the base is
assumed. (OAI Theorem 4.2, p. 17; proof, p. 47.)

A proof route: for a family as in the hypothesis take a moving character for (K, Q) (§6.2). Every
primitive constituent has generic rank at most one, at x ≠ 0 by §7.2 (i) and at x = 0 by §7.2 (ii);
the unused-prime blocks are generically acyclic since l_q ≠ 0; so the constituent condition of §7.6
holds and §7.7 (2) supplies the universal construction. §§7.2 and 7.5 put the corrected coordinates
η_x u_(rel,x) in Λ[1/2]. §7.4 and the hypothesis give v(u_x(0)) ≤ B₁ = B + 2C_E + 2ω(k) for x ≠ 0.
If the derivative of L(E, s)L(E^(k), s) at s = 1 vanished, GrossZagierAndArithmeticHeights §8.19 at
conductor one would make y_K = P_1 torsion, and then u_0(0) = 0: by definition if the generic rank
is zero, and otherwise by §2.10, since the class at t = 0 is m_E·β times the zero rational Kummer
class of y_K (proof of §7.4). §7.6 gives f, d with constants c_* and L(M) independent of the family;
choose M > max(c_\*, B₁ + 2c_\*) and a family with b > (L(M) + 2)(2^M − 1). §2.13 gives x ≠ 0 with
v(u_x(0)) ≥ M − 2c_* > B₁, a contradiction. So the derivative is nonzero, and the root number −1 of
L(E/K, s) (GrossZagierAndArithmeticHeights §8.3) gives order exactly one.

**Checks.**

- B₁, c_* and L(M) depend on the fixed K, and only b grows with M, as items 3 and 4 of the order of
  choices allow.
- The conclusion gives analytic rank one for E over K, so by the forward theorem over ℚ (§0.2) the
  base cannot have E(K) finite with Sha(E/K)[2^∞] ⊇ ℚ₂/ℤ₂, although the hypothesis s₂(E/K) = 1 alone
  allows it.

*Needs:* statement: §§0.1, 0.7, 6.1. Route: §§2.3, 2.10, 2.13, 6.2, 7.2, 7.4–7.7;
GrossZagierAndArithmeticHeights §§8.3, 8.19.

### Dependencies

Layer 6 supplies the complexes, moving characters, evaluation and Chebotarev interface and the
Heegner input; §§4.4 and 4.5 supply the split local model and the ramified good odd place; Layer 2
supplies the outer discrete valuation ring, the determinant switch, the rank-two selection, the
terminal minor, derived specialization, Laurent elimination, clearing and binary transfer (§§2.3,
2.6–2.13). HeegnerPointEulerSystems and EulerSystemsAndKolyvaginSystems supply ring-class groups,
point relations, derivative operators and descent; NeronModelsAndSemistableAbelianVarieties,
ReductiveGroupsPartII and AbelianSchemesAndArithmeticModuli the Néron, Lang and Weil-restriction
inputs; ArithmeticStatisticsPartVI and HeightsRationalPointsAndObstructions the isogeny invariance
of the BSD quotient; GrossZagierAndArithmeticHeights the Gross–Zagier formula at the base. The
requests gap:quadratic-abelian-sha and gap:unramified-change-of-support are addressed to
SelmerIwasawaCohomology.

## Layer 8: Coefficient systems of weight 3/2

This layer builds the two coefficient systems of weight 3/2: the even one from Waldspurger's
theorem, and the odd one from a weighted ternary theta lift of the reduced modular parametrization.
It then normalizes their least valuation under the arithmetic lower bounds and proves the trace,
inertia and contraction identities that Layers 3 and 9 read as binary symbols.

### 8.1 The even coefficient system

Half-integral weight forms follow HalfIntegralWeightModularForms: S_(3/2)(M, ψ) is the space of
weight-3/2 cusp forms with theta multiplier j(γ, z)³ and nebentypus ψ
(HalfIntegralWeightModularForms §§0.3–0.4, so ψ is even), and T(p²) is Shimura's operator
(HalfIntegralWeightModularForms §1.1). For a filter (σ, (c_p)_(p ∈ S)), a Fourier index n ≥ 1 lies
on the filter if σn ∈ c_pℤ_p^(×2) for every p ∈ S; in particular p ∤ n. The squarefree indices on
the filter are the D ≥ 1 with σD a parameter on the filter.

Let (σ, (c_p)\_(p ∈ S)) be a filter of root number +1, and D₀ ≥ 1 squarefree on it with L(E^(σD₀), 1)
≠ 0. Prove that there are an integer M_ev with 4 | M_ev and every prime factor in S, a Dirichlet
character η of 2-power order and conductor dividing M_ev, ψ := ηχ_(−σ), where χ_(−σ) is the
character of ℚ(√−σ) (χ₋₄ for σ = 1, trivial for σ = −1), and g = Σ_(n≥1) a(n)qⁿ ∈ S_(3/2)(M_ev, ψ)
such that:

- for every prime p ∉ S, T(p²)g = η(p)a_p(E)g; equivalently, for all n ≥ 1, a(p²n) = η(p)(a_p(E) −
  (σn/p))a(n) − pη(p)²a(n/p²), so g lies in the component S_(3/2)(M_ev, ψ, F_η) of
  HalfIntegralWeightModularForms §4.6, F_η the newform of f_E ⊗ η;
- a(n) = 0 unless n lies on the filter;
- a(D₀) = 1.

Moreover, for every squarefree D on the filter, let y_D be an integer prime to M_ev with y_D² ≡
D·D₀^(−1) mod M_ev (it exists because D/D₀ is a unit square at every prime of S) and z_D = η(y_D).
Then a(D)/z_D ∈ ℚ and (a(D)/z_D)² = L_\*(σD)/L_\*(σD₀). Hence a(D) ≠ 0 exactly when L(E^(σD), 1) ≠ 0,
and then v(a(D)) is an integer with 2v(a(D)) = v(L_\*(σD)) − v(L_\*(σD₀)). If C ≥ 0 is such that
v(L_\*(h)) ≥ 2w(h) + s(h) − C for every parameter h on the filter with L(E^(h), 1) ≠ 0, then v(a(D))
≥ w(σD) + s(σD)/2 − C_ev for every such D, with C_ev = (C + v(L_*(σD₀)))/2. The level is supported
on S itself, and M_ev, η and g depend only on E, the filter and D₀. (OAI Proposition 7.1, p. 53;
proof pp. 54–55.)

A proof route: OAI pp. 54–55. Existence: L(E^(σD₀), 1) ≠ 0, so gap:waldspurger-packet-existence,
applied to the newform F of E^(−σ) with t = D₀, gives a genuine cuspidal automorphic representation
of Mp₂(𝔸), holomorphic of weight 3/2 at ∞, in the Waldspurger packet of π_F ⊗ χ₋₄ relative to the
additive character 𝐞 fixed there, with a nonzero 𝐞_(D₀)-Whittaker functional. Since χ₋₄ is the
character of ℚ(√−1), π_F ⊗ χ₋₄ is the representation of E^(σ), so its coefficient at D tests the
twist of E^(σ) by χ_D, which is E^(σD). Take
spherical vectors outside S and the holomorphic weight-3/2 vector at ∞. At p ∈ S, project a vector
with nonzero D₀-functional to additive frequency D₀ under a large compact upper-unipotent group,
then onto the isotypic part of a unit character of 2-power order that agrees with the forced action
of −1 (OAI p. 54); the neighbourhoods of 1 and −1 contribute with the same sign, so the functional
stays nonzero. MetaplecticAutomorphicForms §7.49 turns this vector into a classical form of level
supported on S with character ψ of 2-power order; set η = ψχ_(−σ). Restrict the coefficients to the
filter by a combination of twists by quadratic characters of conductor dividing 8∏_(p ∈ S)p and by
principal characters (gap:half-integral-twist); this commutes with T(p²) for p ∉ S and fixes a(D₀).
Shimura's formula (HalfIntegralWeightModularForms §1.1) gives the recurrence, using (ψ/η)(p)(−n/p) =
(σn/p). Orthogonality to unary theta series is automatic: T(p²) is normal, its eigenvalue on a unary
theta series of character ψ′ is ψ′(p)(1 + p) (HalfIntegralWeightModularForms §4.5), and |a_p(E)| ≤
2√p < p + 1 (EllipticCurves Layer 3).

Proportionality: let V be the space of forms in S_(3/2)(M_ev, ψ) satisfying the first two
conditions. Since D/D₀ is a square in ℚ_p for every p | M_ev, the ratio identity with character
(gap:waldspurger-ratio-character) gives a_h(D)² = ψ(D/D₀)·(L_\*(σD)/L_*(σD₀))·a_h(D₀)² for every h ∈
V. Two linear functionals with proportional squares are proportional, so a_h(D) = ξ_D·a_h(D₀) on V
for one scalar ξ_D. Algebraicity: V has a basis with algebraic coefficients
(HalfIntegralWeightModularForms §4.7; the filter conditions are rational), so g may be taken
algebraic. Descent: for γ ∈ Aut(ℂ) acting on 2-power roots of unity by ζ ↦ ζ^e with e odd, put ν =
η^((e−1)/2). Then g^γ, with conjugated coefficients, and g ⊗ ν both lie in a space of the same kind
with character ψ^e = ψν² and eigenvalues η(p)^e a_p(E) = ν(p)²η(p)a_p(E), at a level still supported
on S. Proportionality there gives γ(ξ_D) = ν(D/D₀)ξ_D = z_D^(e−1)ξ_D, while γ(z_D) = z_D^e, so
ξ_D/z_D is rational. Finally ψ(D/D₀) = z_D², which gives the displayed square identity.

**Checks.**

- The identity (ψ/η)(p)(−n/p) = (σn/p): for σ = 1, p = 3 and n = 5, (−1/3)(−5/3) = (−1)(1) = −1 =
  (5/3).
- ψ must be even (HalfIntegralWeightModularForms §0.4), so η(−1) = χ_(−σ)(−1) = −σ; on a positive
  filter η is odd. Taking η = ψ would put (−n/p) in place of (σn/p) in the recurrence when σ = 1,
  which is the recurrence of the opposite sign family.
- At D = D₀, y_D = 1 and z_D = 1, and both sides of the square identity equal 1.
- The packet of gap:waldspurger-packet-existence is that of π_F ⊗ χ₋₄, not π_F. Take F the newform
  of 37a, y² + y = x³ − x, and t = 1. Its root number is −1 (a₃₇ = −1), so L(F, 1) = 0, while F ⊗
  χ₋₄ has root number χ₋₄(−37)·(−1) = +1 and L(F ⊗ χ₋₄, 1) ≈ 2.4514 (from the first 400
  coefficients). So the hypothesis of the request holds at t = 1, but by the normalization no
  automorphic member of the packet of π_F has a nonzero 𝐞₁-Whittaker functional: with π_F in place of
  π_F ⊗ χ₋₄ the request would be false.

*Needs:* statement: HalfIntegralWeightModularForms §§0.3–0.4, 1.1 and 4.5–4.6;
EllipticCurveModularity R29.5; Conventions (L_*, w, s); route: gap:waldspurger-packet-existence and
gap:waldspurger-ratio-character; gap:half-integral-twist and gap:half-integral-conjugation;
MetaplecticAutomorphicForms §7.49; HalfIntegralWeightModularForms §§1.1, 4.5 and 4.7; EllipticCurves
Layer 3.

### 8.2 Kummer detection

First fix the odd data, all chosen before any D varies. The odd filter has sign +1, root number −1
and support S. Choose by 1.3 a parameter h_* < 0, prime to S, with L(E^(h_\*), 1) ≠ 0, h_* ∈
c_pℚ_p^(×2) for p | 2N and |h_\*| > 4: use the value branch for the filter on the primes of 2N with
sign −1 and the classes c_p, whose root number is +1, excluding the other primes of S. Adjoin the
primes of h_* to S with fixed unit classes there. For a parameter D on the odd filter put K_D =
ℚ(√(Dh_\*)). It is imaginary quadratic, every prime of 2N splits in it, its units are ±1, and it is
not the CM field of E, since it ramifies at the primes of h_\*, which do not divide N. Fix an ideal
𝔫_D ⊂ O_(K_D) with O_(K_D)/𝔫_D ≅ ℤ/N, let x_(𝔟,𝔫_D) ∈ X₀(N) for 𝔟 ∈ Pic(O_(K_D)) be the Heegner
points of GrossZagierAndArithmeticHeights §0a.2, and let χ_D be the genus character of K_D attached
to Dh_* = D·h_\*, so χ_D(𝔟) = χ_(h_\*)(N𝔟) for 𝔟 prime to Dh_* (AnalyticNumberTheoryPartI §2.10). Put

  P_D = Σ_(𝔟 ∈ Pic(O_(K_D))) χ_D(𝔟)·π(x_(𝔟,𝔫_D)) ∈ E(L_D),  L_D = ℚ(√D, √h_*).

Let σ_D, τ_D ∈ Gal(L_D/ℚ) negate √D, resp. √h_*, and fix the other root, and put Q_D = (1 + τ_D)(1 −
σ_D)P_D ∈ E(ℚ(√D))^(σ_D = −1) = E^(D)(ℚ); for D = 1 put Q₁ = (1 + τ₁)P₁ ∈ E(ℚ). If ord_(s=1)
L(E^(D), s) = 1, then E^(D)(ℚ) has rank one (ArithmeticStatisticsPartVI, "Heegner logarithm and low
rank") and j(P_D) is the Conventions index of Q_D in E^(D)(ℚ); otherwise j(P_D) = +∞. Fix a positive
integer m₀ that kills E(F)_tors for every number field F of degree at most 4 over ℚ; it exists
because prime-to-p torsion injects into the reduction at a good prime p (EllipticCurves Layer 4),
applied at two good primes of different characteristic.

Now let C be the action of complex conjugation on T₂E for a fixed ℚ̄ ⊂ ℂ, b : T₂E → ℤ₂ a nonzero
linear form with b∘C = b, and D_w a parameter on the odd filter with ord_(s=1) L(E^(D_w), s) = 1
(1.3, derivative branch). Prove that there is C_w, depending only on E, the odd filter, h_*, D_w, b
and m₀, such that for every M₀ there are M ≥ M₀, a prime ℓ ∉ S of good reduction prime to D_w, and a
prime 𝔩 of ℚ̄ above ℓ, with:

- Fr_𝔩 acts on E[2^M] = T₂E/2^M as C does; hence ℓ ≡ −1 mod 2^M, because det C = −1;
- (h_*/ℓ) = −1 and (D_w/ℓ) = 1;
- reduction at 𝔩 identifies E[2^M] with its reduction, and κ_M : E(𝔽_(ℓ²)) → T₂E/2^M, Q ↦ Fr_𝔩²(R) −
  R for any R with 2^M R = Q, is a homomorphism inducing E(𝔽_(ℓ²))/2^M ≅ T₂E/2^M; then λ_M = b∘κ_M :
  E(𝔽_(ℓ²)) → ℤ/2^M satisfies λ_M(Fr_ℓ(Q)) = λ_M(Q);
- v(λ_M(red_𝔩(m₀P_(D_w)))) ≤ C_w, where red_𝔩 : E(L_(D_w)) → E(𝔽_(ℓ²)) is reduction at the prime
  below 𝔩, whose residue field is 𝔽_(ℓ²) by the second condition.

Moreover, for a finite Galois extension F′/ℚ and γ ∈ Gal(F′/ℚ), ℓ and 𝔩 can be chosen with
Fr_𝔩|\_(F′) = γ as well, provided F′ ∩ K_∞ ⊂ ℚ(E[2^∞], √h_\*, √D_w) and γ agrees with complex
conjugation on F′ ∩ K_∞, where K_∞ = ℚ(E[2^∞], 2^(−∞)m₀Q_(D_w), √h_*, √D_w). (OAI §7.2, p. 55, and
Lemma 7.2, p. 55; proof pp. 55–56.)

A proof route (OAI pp. 55–56): put A = E^(D_w) and Q = m₀Q_(D_w) ∈ A(ℚ). Q has infinite order:
L′(E^(D_w), 1) ≠ 0 and L(E^(h_\*), 1) ≠ 0 make P_(D_w) nontorsion by the genus factorization and the
Gross–Zagier formula (GrossZagierAndArithmeticHeights §§0.8 and 8.19), and 4m₀P_(D_w) = m₀Q_(D_w)
because E^(h_*)(ℚ) is finite. V₂A is irreducible: it is semisimple and End_(G_ℚ)(V₂A) = End_ℚ(A) ⊗
ℚ₂ = ℚ₂, also for CM curves (FaltingsFinitenessAndIsogenyTheorems R28.4.5). The 2-adic image of G_ℚ
contains a central scalar z ≠ 1, by openness of the image (NoncommutativeAndEquivariantIwasawa
§4.0). Owned here is the Kummer statement: the division cocycle c_Q, restricted to the kernel of the
action on T₂A, has image containing 2^a T₂A for some a. Otherwise its rational span would be a
proper stable subspace, hence zero, and c(zg) = c(gz) gives (z − 1)c(g) = (g − 1)c(z), so c_Q would
be a coboundary over ℚ₂; this contradicts injectivity of the Kummer map on A(ℚ) ⊗ ℤ₂ (EllipticCurves
Layer 6). Complex conjugation acts on T₂A ≅ T₂E as C because D_w > 0. Modify a lift of conjugation
by a kernel element with translation v, chosen so that v(b(v)) is fixed and finite; the square has
translation (1 + C)v and b((1 + C)v) = 2b(v). Chebotarev (Tau Ceti
`NumberField.Chebotarev.infinite_frobeniusPrimeSet`), in a finite layer of K_∞ composed with F′,
gives ℓ and 𝔩. Lang's theorem and finite-field Kummer theory give E(𝔽_(ℓ²))[2^∞] ≅ T₂E/(Fr_ℓ² −
1)T₂E (AbelianVarietiesOverFiniteFields §7.2), hence the isomorphism mod 2^M. Equivariance and b∘C =
b give the Frobenius sign, and reduction of c_Q at 𝔩 is the detection arranged above.

The odd data have the following API:

- P_D ∈ E(L_D), and for an ideal class 𝔞 the arithmetic Artin element of 𝔞 acts on P_D by χ_D(𝔞)
  (GrossZagierAndArithmeticHeights §0a.2), so Gal(L_D/K_D) acts on P_D by −1 when D ≠ 1.
- 4m₀P_D = m₀Q_D, and 2m₀P₁ = m₀Q₁: by the previous item, 4P_D = Q_D + (1 − τ_D)(1 + σ_D)P_D, and
  the second term lies in the finite group E^(h_*)(ℚ) (ArithmeticStatisticsPartVI, "Heegner
  logarithm and low rank"; GrossZagierAndArithmeticHeights §1.5).
- P_D has finite order exactly when L′(E^(D), 1) = 0, and then j(P_D) = +∞
  (GrossZagierAndArithmeticHeights §§0.8 and 8.19).
- Replacing 𝔫_D by the ideal with the other orientation at p^e ∥ N multiplies P_D by
  w_(p^e)χ_(h_*)(p)^e up to an element killed by m₀, because π∘w_Q = w_Qπ + π(w_Q(∞)) with π(w_Q(∞))
  ∈ E(ℚ)_tors (EisensteinIdealAndRationalTorsion §7.9) and w_Q acts on the CM indices as in
  GrossZagierAndArithmeticHeights §0.12. So j(P_D) does not depend on 𝔫_D.

**Checks.**

- det ρ(Fr_ℓ) = ℓ (Weil pairing) and det C = −1, so M = 4 forces ℓ ≡ 15 mod 16.
- If C swaps the two vectors of a ℤ₂-basis, b(x, y) = x + y satisfies b∘C = b, while b(x, y) = x − y
  has b∘C = −b and would give Frobenius sign −1.
- (D_w h_*/ℓ) = (1)(−1) = −1, so ℓ is inert in K_(D_w); this is what makes conductor-one Heegner
  points reduce to supersingular points in 8.3, 8.4.

*Needs:* statement: §1.3; GrossZagierAndArithmeticHeights §§0a.2 and 0.5; AnalyticNumberTheoryPartI
§§2.10 and 2.25; ArithmeticStatisticsPartVI, "Heegner logarithm and low rank"; EllipticCurves Layers
2 and 4; Conventions (j); route: GrossZagierAndArithmeticHeights §§0.8, 0.12, 1.5 and 8.19;
EisensteinIdealAndRationalTorsion §7.9; FaltingsFinitenessAndIsogenyTheorems R28.4.5;
NoncommutativeAndEquivariantIwasawa §4.0; EllipticCurves Layer 6; AbelianVarietiesOverFiniteFields
§7.2; Tau Ceti `NumberField.Chebotarev.infinite_frobeniusPrimeSet`.

### 8.3 Supersingular reduction of conductor-one Heegner points

Let ℓ ∤ N be prime, B the quaternion algebra over ℚ ramified exactly at ℓ and ∞, R ⊂ B an Eichler
order of level N, X = B^×\B̂^×/R̂^×, and R_z = B ∩ zR̂z^(−1) for z ∈ B̂^×. Fix an embedding ℚ̄ →
ℚ̄_ℓ, that is a prime 𝔩 of ℚ̄ above ℓ, and the Deuring–Eichler bijection Ψ from the supersingular
points of X₀(N) over 𝔽̄_ℓ to X (SerreWeightAndLevelOptimisation §2.6). Ψ carries prime-to-ℓN Hecke
correspondences to Brandt correspondences and the exact-divisor Atkin–Lehner operators to right
multiplication by local Atkin–Lehner elements W_Q. Prove:

- Frobenius. For a uniformizer Π_ℓ of B_ℓ, viewed in B̂^× with trivial components away from ℓ,
  Ψ(Fr(s)) = Ψ(s)Π_ℓ for every supersingular s, where Fr is the ℓ-power Frobenius (E, C) ↦ (E^(ℓ),
  C^(ℓ)). Right multiplication by Π_ℓ is a well-defined involution of X.
- Heegner points. Let K be imaginary quadratic with O_K^× = {±1}, every prime dividing N split and ℓ
  inert, and 𝔫 ⊂ O_K with O_K/𝔫 ≅ ℤ/N. An oriented optimal embedding into R_z is a ring map φ : O_K
  → R_z with φ(K) ∩ R_z = φ(O_K). Its orientation at p^e ∥ N is the summand of ℤ_p ⊗ O_K ≅ ℤ_p × ℤ_p
  acting as 1 on the cyclic level quotient of R_(z,p); here R_(z,p) = End(Λ) ∩ End(Λ′) for lattices
  Λ ⊃ Λ′ with Λ/Λ′ ≅ ℤ/p^e, the cyclic level quotient is Λ/Λ′, and a cyclic module over ℤ_p × ℤ_p
  lies in one summand. Its orientation at ℓ is the map O_K/ℓ → R_(z,ℓ)/rad ≅ 𝔽_(ℓ²). Fix K ⊂ B. Then
  g ↦ ([g], the fixed embedding) identifies the double cosets K^×gR̂^× with K̂ ∩ gR̂g^(−1) = Ô_K
  with the R_z^×-classes of optimal embeddings, z ∈ X; left multiplication by K̂^× induces a simply
  transitive action of Pic(O_K) on the classes with a given orientation tuple. Each x_(𝔟,𝔫) reduces
  at 𝔩 to a supersingular point. Sending it to Ψ(red_𝔩 x_(𝔟,𝔫)) together with the normalized CM
  embedding O_K → End(red_𝔩 x_(𝔟,𝔫)) ≅ R_z (normalized by the action on the tangent space through K
  ⊂ ℂ) is a bijection onto the classes with orientation 𝔫 at every p | N and the orientation at ℓ
  induced by 𝔩. It carries x_(𝔟𝔞,𝔫) to s_𝔞·(image of x_(𝔟,𝔫)) for every idele s_𝔞 ∈ K̂^×
  representing 𝔞.
- Counting. There are 2^(ω(N)+1)·#Pic(O_K) classes in all, a Pic(O_K)-torsor for each of the
  2^(ω(N)+1) orientation tuples, and the stabilizer in R_z^× of an optimal embedding is φ(O_K^×) =
  {±1}.
- Equivariance of the reduced parametrization. Put P(z) = π_ℓ(Ψ^(−1)(z)) ∈ E(𝔽_(ℓ²)), π_ℓ the
  reduction of π at 𝔩. Then Σ_(z′) P(z′) = a_p(E)P(z) for p ∤ Nℓ, the sum over the p + 1 Brandt
  neighbours with multiplicity. For Q = p^e ∥ N, P(zW_Q) = w_Q·P(z) + red_𝔩(c_Q), with w_Q ∈ {±1}
  the Atkin–Lehner eigenvalue of f_E and c_Q = π(W_Q(∞)) ∈ E(ℚ)_tors. Finally P(zΠ_ℓ) = Fr_ℓ(P(z)).

(OAI Lemma 7.3, proof, pp. 56–59, "The supersingular coefficient function" and "The weighted
coefficient comparison"; Jetchev–Kane 2011, Lemma 2.2 and Corollary 2.3; Cornut–Jetchev 2013, §§4.6,
4.8–4.10 and Corollary 4.1, as numbered in the authors' version.)

A proof route: from suppliers this item consumes the class set with stabilizers and the Hecke and
Atkin–Lehner compatibility for every N prime to ℓ, 2-power levels included
(SerreWeightAndLevelOptimisation §2.6); the reduction map of CM points at an inert prime
(EllipticCurvePeriodsAndModularParametrizations §4.10, "CM reduction", with
ComplexMultiplicationAndExplicitReciprocity §§5.1–5.2); the complex Heegner points, oriented
embeddings into R₀(N), the Artin convention and the class-group and Atkin–Lehner actions on CM
indices (GrossZagierAndArithmeticHeights §§0a.2, 0a.3, 0.5, 0.12); and optimal embeddings with their
local embedding numbers (QuaternionArithmetic §§6.1–6.4).
EllipticCurvePeriodsAndModularParametrizations §4.10 works at conductor pⁿ and assumes no
class-group action on the unoriented supersingular set, so the oriented, Pic-equivariant
conductor-one statement, the Frobenius statement and the equivariance of P are built here. The
relative Frobenius Ẽ → Ẽ^(ℓ) has degree ℓ, is an isomorphism on prime-to-ℓ Tate modules respecting
the level subgroup, and acts on the Dieudonné lattice by a uniformizer (Cornut–Jetchev §4.8). In the
adelic description of Ψ this is right multiplication by Π_ℓ. The reduction bijection is
Cornut–Jetchev Corollary 4.1 at conductor one, with Cornut–Jetchev §§4.6 and 4.9–4.10 for the adelic
form of the Galois action and of reduction. Fixing the CM normalization of the embedding fixes the
orientation at ℓ, and 𝔫 fixes the orientations at p | N (GrossZagierAndArithmeticHeights §0a.3). The
torsor and the count follow from QuaternionArithmetic §6.4, with local numbers 2 at split level
primes, 1 − (K|ℓ) = 2 at ℓ and 1 elsewhere. For P, write π as x ↦ φ([x − ∞]) with φ : J₀(N) → E.
T_p(∞) = (p + 1)∞ for p ∤ N, so π∘T_p = a_p(E)π exactly. π∘w_Q = w_Qπ + c_Q, with c_Q torsion by
Manin–Drinfeld (EisensteinIdealAndRationalTorsion §7.9). Reduce at 𝔩 using
SerreWeightAndLevelOptimisation §2.6, and use the Frobenius statement with π defined over ℚ.

**Checks.**

- For N = 1, ℓ = 11, X has two classes with |R_z^×| = 4 and 6 (QuaternionArithmetic §7.1, weights 2
  and 3). K = ℚ(√−23) has 11 inert, since (−23/11) = −1, and class number 3, so there are 2·3 = 6
  classes of optimal embeddings, three for each orientation at 11.
- Conjugation by Π_ℓ induces the nontrivial automorphism of R_(z,ℓ)/rad ≅ 𝔽_(ℓ²), so right
  multiplication by Π_ℓ exchanges the two orientations at ℓ.
- For N = 11 and E = X₀(11) with π the identity, w₁₁ = −1 and c₁₁ = π(0) has order 5, so the
  Atkin–Lehner relation has a nonzero torsion constant and m₀ is divisible by 5.

*Needs:* statement: SerreWeightAndLevelOptimisation §2.6 ("Deuring–Eichler supersingular
comparison"); GrossZagierAndArithmeticHeights §§0a.2–0a.3; QuaternionArithmetic §§1.8, 3.4, 6.1 and
7.1; EllipticCurveModularity R29.5; route: EllipticCurvePeriodsAndModularParametrizations §4.10;
ComplexMultiplicationAndExplicitReciprocity §§5.1–5.2; GrossZagierAndArithmeticHeights §§0.5 and
0.12; QuaternionArithmetic §§6.2–6.4; EisensteinIdealAndRationalTorsion §7.9.

### 8.4 The weighted ternary theta construction

Work at a stage (M, ℓ, 𝔩, λ_M) of 8.2, with B, R, X, Ψ and P as in 8.3 for this ℓ and 𝔩. Put
P_M(z) = λ_M(m₀P(z)) ∈ ℤ/2^M and fix integer lifts. For each p^e ∥ N fix a character α_p : ℤ_p^× →
μ_(2^∞) of 2-power order with α_p(−1) = w_(p^e)·χ_(h_*)(p)^e, chosen once; 𝒪 is the valuation ring
of the 2-adic field of Conventions, which contains their values. Let V = B⁰ with Q(x) = Nrd(x) =
−x², and let f = ∏_p f_p (with the Gaussian at ∞) be the following finite Schwartz function on V:

- for p ∤ 2Nh_*ℓ, f_p is the indicator of R_p ∩ V_p;
- for p^e ∥ N: x ∈ R_p with x² ∈ ℤ_p^(×2) (at p = 2: (1 + x)/2 ∈ R_2 and x² ∈ ℤ_2^(×2)). Then ℤ_p[x]
  (at 2, ℤ_2[(1 + x)/2]) is ℤ_p × ℤ_p, exactly one of its idempotents acts as 1 on the cyclic level
  quotient of R_p, and f_p(x) = α_p(r_x) with r_x the eigenvalue of x on that summand; f_p = 0
  elsewhere. If 2 ∤ N, f_2 is the indicator of {(1 + x)/2 ∈ R_2, x² ∈ ℤ_2^(×2)};
- for p | h_*: R_p = M₂(ℤ_p), and f_p(x) = ε_p(x̄) when x ∈ M₂(ℤ_p)⁰ and v_p(Q(x)) = 1, where x̄ is
  the nonzero nilpotent reduction and ε_p(gX₀g^(−1)) = (det g/p) for X₀ = [[0, 1], [0, 0]]; f_p = 0
  elsewhere;
- for p = ℓ: R_ℓ is the maximal order, the reduction of x ∈ R_ℓ ∩ V_ℓ lies on the trace-zero line of
  R_ℓ/rad ≅ 𝔽_(ℓ²); fix a basis β of that line and put f_ℓ(x) = (t/ℓ) if x̄ = tβ ≠ 0, and 0
  otherwise;
- at every p ∈ S multiply by the indicator of |h_*|^(−1)Q(x) ∈ c_pℤ_p^(×2).

Prove:

- f(u^(−1)xu) = χ_(h_\*)(Nrd u)^(−1)f(x) for u ∈ R̂^×, and f(ax) = α(a)f(x) for a ∈ ℤ̂^×, where the
  scaling character α is α_p at p | N, (a/p) at p | h_\*, (a/ℓ) at ℓ and trivial elsewhere. It is
  even, α(−1) = ∏\_(p^e ∥ N) w_(p^e)χ_(h_\*)(p)^e·χ_(h_\*)(−1)·(−1/ℓ) = ε(E^(h_*)) = 1. Let η_B be the
  Dirichlet character with η_B(d) = α(d) for d > 0 prime to S ∪ {ℓ} (the inverse-idele convention of
  OAI p. 53).
- Put c₀ = 24 and Ξ_M(n) = c₀Σ_(z ∈ X) P_M(z)χ_(h_\*)(Nrd z)|R_z^×|^(−1)Σ_(x ∈ V, Q(x) = n)
  f(z^(−1)xz), where χ_(h_\*)(Nrd z) = ∏\_p χ_(h_\*,p)(Nrd z_p) is the product of the finite local
  components of the idele class character of ℚ(√h_*). The sum does not depend on representatives z,
  because rational reduced norms are positive. Ξ_M = Σ_n Ξ_M(n)qⁿ lies in M_(3/2)(M_B, η_B) for some
  M_B with 4 | M_B and prime factors in S ∪ {ℓ}, and has coefficients in 𝒪. Changing the lifts of
  P_M changes every coefficient by an element of 2^M𝒪.
- For p ∉ S ∪ {ℓ}, Ξ_M(p²n) + η_B(p)(−n/p)Ξ_M(n) + pη_B(p)²Ξ_M(n/p²) ≡ η_B(p)χ_(h_*)(p)a_p(E)Ξ_M(n)
  mod 2^M𝒪.
- g_M = Σ_(n≥1) a_M(n)qⁿ with a_M(n) = Ξ_M(|h_\*|n) lies in M_(3/2)(M_B, ψ_odd), ψ_odd =
  η_B·(|h_\*|/·). With η_odd = η_Bχ_(h_*), both of 2-power order and ψ_odd/η_odd = χ_(−4), it
  satisfies a_M(p²n) ≡ η_odd(p)(a_p(E) − (n/p))a_M(n) − pη_odd(p)²a_M(n/p²) mod 2^M𝒪 for p ∉ S ∪
  {ℓ}. Also a_M(n) = 0 unless n lies on the odd filter, ℓ ∤ n and (n/ℓ) = 1.
- For every squarefree D on the odd filter with (D/ℓ) = 1, a_M(D) ≡
  c₀·2^(ω(N))·ζ_M(D)·λ_M(red_𝔩(m₀P_D)) mod 2^M𝒪, with ζ_M(D) a 2-power root of unity, red_𝔩
  reduction at the prime of L_D below 𝔩, and c₀, m₀ independent of D, M and ℓ.

(OAI Lemma 7.3, p. 56; proof pp. 56–59.)

A proof route: OAI pp. 56–59. The local equivariance of f_p is a direct check at each listed prime.
At p | h_*, ε_p is well defined because the centralizer of X₀ has square determinants. At ℓ, order
units act trivially on the residue line and a uniformizer sends β to −β.

Scalar transformation law, with the dyadic comparison done explicitly. Realize Ξ_M as the classical
form attached by MetaplecticAutomorphicForms §7.49 to the theta kernel θ_φ(g) = Σ_(x ∈ V(ℚ))
ω(g)φ(x) of its §5.1, for φ = φ_∞ ⊗ f weighted by P_M and summed over X; the adelic Weil
representation and its rational splitting are its §§4.4–4.5. Compute the action of the local level
group by the generator formulas of its §2.5, factoring k = n⁻(c/a)m(a)n(b/a) with a ∈ ℤ_p^× and c ∈
p^(A_p)ℤ_p. Integral n(b) fixes f_p because Q is integral on its support. n⁻(p^(A_p)b) fixes f_p
once p^(A_p)Q kills the dual of a translation lattice of f_p (Fourier support, conjugation by w).
m(a) multiplies f_p by α_p(a) times the Weil-index character of (V, Q). At every p, including p = 2
with the finite-level splitting over K₀(4)₂ of its §7.49, compare with the reference space V₀ = (ℚ³,
x² + y² + z²) and 1_(ℤ_p³): by §3.2 the two Weil-index characters differ by the Hilbert symbol (det
Q, a)\_p, which is 1 because det Q = (ab)² for B = (−a, −b). The reference theta series is θ³ ∈
M_(3/2)(4, 1) (HalfIntegralWeightModularForms §2.2), so the classical law of Ξ_M is η_B(d)j(γ, z)³.
The Gaussian at ∞ gives weight 3/2, and positive definiteness gives holomorphy at the cusps.

Integrality: every |R_z^×| divides 24, since the unit groups of definite quaternion orders over ℚ
have orders 2, 4, 6, 8, 12 or 24 (QuaternionArithmetic §3.5), so each c₀/|R_z^×| is an integer. The
Hecke relation is the neighbour count in M₂(ℤ_p) of OAI p. 59: neighbours correspond to lines of
𝔽_p², a primitive nilpotent reduction has one invariant line, a nonzero reduction of norm n has 1 +
(−n/p), and the weights are the Brandt neighbours (QuaternionArithmetic §7.1) with eigenvalue a_p(E)
from 8.3. Scaling at the support contributes η_B(p), and the norm of a neighbour contributes
χ_(h_\*)(p). Extraction is U(|h_*|) (gap:half-integral-U).

Weighted comparison: the x with Q(x) = |h_\*|D and f(z^(−1)xz) ≠ 0 are the images of √(Dh_\*) under
optimal embeddings O_(K_D) → R_z; the 2-adic condition is integrality of (1 + √(Dh_\*))/2. Fix one
embedding and an orientation tuple z₀. Along the Pic(O_(K_D))-orbit of z₀ (8.3) the Schwartz weight
is constant, because (az₀)^(−1)x(az₀) = z₀^(−1)xz₀ for a ∈ K̂_D^×. The norm character contributes
χ_(h_\*)(N𝔞) = χ_D(𝔞), and P_M follows the reduction of the Heegner points, so the orbit sum is a
2-power root of unity times λ_M(red_𝔩(m₀P_D)). Reversing the orientation at p^e ∥ N multiplies the
Schwartz weight by α_p(−1) and the parametrization sum by w_(p^e)χ_(h_\*)(p)^e, through the
Atkin–Lehner relation of 8.3 and GrossZagierAndArithmeticHeights §0.12. At ℓ both factors are −1:
f_ℓ changes sign under conjugation by Π_ℓ since (−1/ℓ) = −1, and χ_(h_*)(ℓ) = −1 with P_M(zΠ_ℓ) =
P_M(z). So the 2^(ω(N)+1) orientation tuples contribute equally, each R_z^×-orbit has |R_z^×|/2
elements, and the factor is c₀·(1/2)·2^(ω(N)+1).

**Checks.**

- For ℓ = 3, B = (−1, −3) is ramified exactly at 3 and ∞ ((−1, −3)₃ = −1, (−1, −3)₂ = 1), and Q(xi +
  yj + zk) = x² + 3y² + 3z² has determinant 9 = 3², so the Hilbert-symbol factor (det Q, a)_p is 1
  everywhere.
- Dropping the character of f_ℓ would make α(−1) = −1. Then η_B would be odd and Ξ_M = 0, since odd
  nebentypus spaces vanish (HalfIntegralWeightModularForms §0.4).
- (|h_\*|/ℓ) = (−1/ℓ)(h_*/ℓ) = (−1)(−1) = 1, so the support condition of f_ℓ forces (D/ℓ) = 1 for
  extracted squarefree indices.

*Needs:* statement: §§8.2, 8.3; HalfIntegralWeightModularForms §§0.3–0.4 and 1.1;
gap:half-integral-U; route: MetaplecticAutomorphicForms §§2.2, 2.5, 4.4–4.5, 5.1, 7.1 and 7.49;
HalfIntegralWeightModularForms §2.2; QuaternionArithmetic §§1.8, 3.5, 6.1–6.4 and 7.1;
GrossZagierAndArithmeticHeights §0.12.

### 8.5 Coefficients of the odd form and Heegner indices

In the setting of 8.4, prove for every squarefree D on the odd filter with (D/ℓ) = 1:

- if L′(E^(D), 1) = 0 then a_M(D) ≡ 0 mod 2^M𝒪;
- v(a_M(D)) ≥ min{M, j(P_D)} − 2;
- if v(a_M(D)) < M then ord_(s=1) L(E^(D), s) = 1, and if moreover v(a_M(D)) < M − 2 then j(P_D) ≤
  v(a_M(D)) + 2;
- for the witness D_w of 8.2 and M > C_w + 3 + ω(N), v(a_M(D_w)) ≤ C_w + 3 + ω(N).

None of the constants depends on M, ℓ or D. (OAI Proposition 7.4, p. 59; proof p. 60.)

A proof route: the genus factorization gives L(s, E, χ_D) = L(E^(D), s)L(E^(h_\*), s)
(GrossZagierAndArithmeticHeights §0.8), and L(E^(D), 1) = 0 because the odd filter has root number
−1. So the derivative at 1 is L′(E^(D), 1)L(E^(h_\*), 1), and by GrossZagierAndArithmeticHeights
§8.19 (c = 1, χ = χ_D, all primes of N split) it is a nonzero multiple of the height of P_D. Thus
P_D is torsion exactly when L′(E^(D), 1) = 0. Next, E^(h_*)(ℚ) is finite
(ArithmeticStatisticsPartVI, "Heegner logarithm and low rank"), so the component (1 − τ_D)(1 +
σ_D)P_D is torsion, and 4m₀P_D = m₀Q_D (2m₀P₁ = m₀Q₁ for D = 1) by the decomposition of
GrossZagierAndArithmeticHeights §1.5. If Q_D lies in 2^j E^(D)(ℚ) plus torsion, then 2^j divides
λ_M(red_𝔩(m₀Q_D)) = 4λ_M(red_𝔩(m₀P_D)). Together with the comparison of 8.4, and v(c₀) = 3, this
gives the bounds. The witness bound is 8.2.

**Checks.**

- From 4y ≡ x mod 2^M and v(x) ≥ min{M, j} one only gets v(y) ≥ min{M, j} − 2; this is the loss
  of 2. For D = 1 the loss is 1, since 2m₀P₁ = m₀Q₁.
- A torsion P_D gives m₀P_D = 0, so the coefficient vanishes modulo 2^M exactly, not just to
  valuation M − 2.

*Needs:* statement: §§8.2 and 8.4; route: GrossZagierAndArithmeticHeights §§0.8, 1.5 and 8.19;
ArithmeticStatisticsPartVI, "Heegner logarithm and low rank".

### 8.6 Least coefficient depth across stages

A stage is a triple (M, ℓ, 𝔩) of 8.2 with the form g_M of 8.4, all for the fixed h_\*, D_w, b and m₀.
A squarefree D is admissible at a stage if it lies on the odd filter, ℓ ∤ D and (D/ℓ) = 1. The odd
hypothesis is the conclusion of item 9.5: there is C_\*, depending only on the data fixed before D
varies, with j(P_D) ≥ w(D) + s(D)/2 − C_* for every parameter D on the odd filter with ord_(s=1)
L(E^(D), s) = 1. Prove:

- Even source. Let g be the form of 8.1 and assume its lower bound hypothesis (supplied by 5.6).
  Then the values v(a(D)) − w(σD), over squarefree D on the filter with a(D) ≠ 0, have a least
  element δ_ev, attained at some D. Define A_ev(D) = 1 if D is squarefree on the filter, a(D) ≠ 0
  and v(a(D)) = δ_ev + w(σD), and A_ev(D) = 0 otherwise. If A_ev(D) = 1 then L(E^(σD), 1) ≠ 0 and
  v(L_\*(σD)) = 2w(σD) + 2δ_ev + v(L_*(σD₀)).
- Odd source. Assume the odd hypothesis. Let (M_k, ℓ_k, 𝔩_k) be stages with M_k → ∞, a_k = a_(M_k),
  and 𝒰 a nonprincipal ultrafilter on ℕ. There is C′ with v(a_k(D)) ≥ min{M_k − 2, w(D) − C′} for
  every k and every D admissible at stage k, and v(a_k(D)) ≥ min{M_k − 2, w(D) + s(D)/2 − C′} when
  ord_(s=1) L(E^(D), s) = 1. Over all sequences (D_k), with D_k admissible at stage k, sup_k w(D_k)
  < ∞ and v(a_k(D_k)) < M_k for 𝒰-many k, the 𝒰-limits of v(a_k(D_k)) − w(D_k) have a least element
  δ_odd, attained by such a sequence. For every W ≥ 0, the set of k with v(a_k(D)) ≥ min{M_k,
  δ_odd + w(D)} for all D admissible at stage k with w(D) ≤ W lies in 𝒰. Define A_k(D) = 1 if D is
  admissible at stage k and v(a_k(D)) = δ_odd + w(D) < M_k, and A_k(D) = 0 otherwise. If A_k(D) = 1
  then ord_(s=1) L(E^(D), s) = 1, and j(P_D) ≤ w(D) + δ_odd + 2 when δ_odd + w(D) < M_k − 2.

A D with A(D) = 1, for A = A_ev or A = A_k, is a *unit* of A. The identity for v(L_*(σD)) at units
of A_ev is the *even unit bound*, and the bound on j(P_D) at units of A_k is the *odd unit bound*.

(OAI Lemma 7.5, p. 60; proof pp. 60–61; the lower bounds are stated on p. 60.)

A proof route (OAI pp. 60–61): the normalized coefficients have integral valuations: rational up to
a 2-power root of unity in the even case (8.1), an integer times a root of unity modulo 2^M in the
odd case (8.4). The fractional part of w is constant on a filter: the parity of the number of simple
primes dividing h is a quadratic character of h, determined by its classes at the primes of 2N ⊂ S.
With the lower bound and the witness D₀, resp. D_w (8.5), this gives the minima. For W: if the
divisibility failed on a 𝒰-large set, choose a violating D_k with w(D_k) ≤ W there; this
bounded-weight sequence has 𝒰-limit below δ_odd, against minimality. The coarse bound comes from 8.5
and the odd hypothesis, since a_k(D) ≡ 0 mod 2^(M_k) at parameters with L′(E^(D), 1) = 0.

**Checks.**

- A bounded sequence in a coset of ℤ need not converge: v(a_k(D_k)) − w(D_k) can alternate between δ
  and δ + 1. Its 𝒰-limit exists and is one of the two values; this is why the odd minimum is taken
  along 𝒰.
- The witness D_w gives a sequence of fixed weight with v(a_k(D_w)) bounded (8.5), so the set over
  which δ_odd is the least element is nonempty.

*Needs:* statement: §§8.1, 8.4 and 8.5; item 5.6 (even lower bound); item 9.5 (odd hypothesis,
stated explicitly); Mathlib `Ultrafilter`, `Filter.cofinite`; route: §§8.1 and 8.5; Conventions
(split and simple weights).

### 8.7 Lower bounds for coefficients and removal of unary terms

A coefficient source is either the even form g of 8.1 with δ = δ_ev and support S_src = S, or a
stage k of 8.6 with g = g_(M_k), δ = δ_odd and S_src = S ∪ {ℓ_k}; η, ψ denote its characters. On
q-expansions let U(p)Σc(n)qⁿ = Σc(pn)qⁿ and V(p)Σc(n)qⁿ = Σc(n)q^(pn). For a finite set U of odd
primes outside S_src let w(U) = Σ_(p ∈ U) t_p/2, and put

  B_U = 2^(−⌈δ + w(U)⌉)·∏_(p ∈ U)(U(p) − η(p)V(p))g,  e_U = ⌈δ + w(U)⌉ − δ − w(U) ∈ {0, 1/2}.

U is matching if e_U = 0 and opposite if e_U = 1/2. B_U lies in M_(3/2) at level multiplied by ∏\_(p
∈ U) p with character ψ_U = ψ∏\_(p ∈ U)(p/·) (gap:half-integral-U, gap:half-integral-V). Write each n
≥ 1 uniquely as n = J·r·m², with J a product of primes of U and r squarefree prime to U, and put D =
r·∏_(p ∈ U, p ∤ J) p. Prove:

- For the even source and every U: B_U has coefficients in 𝒪, B_U[n] = 0 unless D lies on the filter
  and m is prime to S_src, and v(B_U[n]) ≥ w(r) + #{p | J : p simple}/2 − e_U, where w(r) = Σ_(p |
  r) t_p/2.
- For the odd source, for every R ≥ 1 and W ≥ 0: the same holds, with the right side replaced by its
  minimum with R, simultaneously for all U with w(U) ≤ W and all n, at the stages of a set in 𝒰.
- For p | J and n = p^(2s+1)k with p ∤ k, the factor contributed by p is η(p)^(s+1)Δ_s with Δ_s =
  b_(s+1) − b_s, where b₀ = 1, b₁ = a_p(E) − κ, b_(i+1) = a_p(E)b_i − pb_(i−1) and κ = (σD/p). For
  split p, Δ_s is even and Δ_s/2 ≡ c_p(D) = (a_p(E) − (σD/p) − 1)/2 mod 2 at every s. For simple p
  the same holds at s = 0.
- Choose i ∈ {0, 1} with ηχ_(−4)^i odd and put Θ_J = Σ_(m > 0, (m, S_src) = 1)
  η(m)χ_(−4)(m)^i·m·q^(Jm²). It is a weight-3/2 form with character ηχ_(−4)^i(−J/·), whose new level
  primes, those of J, have exponent one. For matching U, H_U = (1/2)(B_U − Σ_J B_U[J]Θ_J), the sum
  over J composed of split primes of U (J = 1 included), has coefficients in 𝒪 (for the odd source
  at the stages of a set in 𝒰, for w(U) ≤ W). For opposite U put H_U = B_U.

(OAI Lemma 7.6, p. 61; proof p. 62; definitions (7.10), p. 61.)

A proof route (OAI p. 62): the recurrence of 8.1, or of 8.4 modulo 2^M, gives the square-shell
multipliers b_s. When p | D, κ = 0 and the b_s alternate 1, 0 mod 2 because a_p(E) is even, so a
prime of U not dividing J contributes an odd factor. When p ∤ D every b_s is odd, so a prime
dividing J contributes an even factor. Subtracting ⌈δ + w(U)⌉ from δ + w(D) + #J gives the bound.
The valuation is an integer and the bound is at least −1/2, so the coefficients are integral. At
split p, a_p(E) ≡ p + 1 mod 4 because E[2] ⊂ E(𝔽_p). With Δ_s = b_(s+1) − b_s, Δ_(s+1) = a_pΔ_s −
pΔ_(s−1) ≡ Δ_(s−1) mod 4 and Δ₁ − Δ₀ = a_p² − a_pκ − 2a_p + 2κ + 1 − p ≡ 0 mod 4, so every Δ_s/2 has
the residue c_p(D). In matching parity the bound vanishes only for r = 1 and J split only, and there
B_U[Jm²] ≡ B_U[J]η(m) mod 2, which is the corresponding coefficient of Θ_J; different J have
disjoint supports. For the odd source, below a weight threshold use 8.6; above it, the coarse bound
pays the normalization and R more factors of 2 once M_k is large. Θ_J is a combination of the unary
series of HalfIntegralWeightModularForms §4.1.

**Checks.**

- At p = 5 split with a₅(E) = 2, which is ≡ 5 + 1 mod 4: (σD/5) = −1 gives c₅ = (2 + 1 − 1)/2 = 1,
  and (σD/5) = 1 gives c₅ = 0.
- The congruences Δ_s ≡ 0 mod 2, Δ_(s+1) ≡ Δ_(s−1) mod 4 and Δ_s/2 ≡ c_p mod 2 hold for every split
  p ≤ 43, every even a_p ≡ p + 1 mod 4 with a_p² ≤ 4p, both κ = ±1 and s ≤ 11; at simple p with κ =
  0, b_s ≡ 1, 0, 1, 0, … mod 2.
- For matching U, J = 1 and r = 1, the bound gives only v ≥ 0; these are exactly the coefficients
  that Θ₁ removes.

*Needs:* statement: §§8.1, 8.4 and 8.6; HalfIntegralWeightModularForms §§1.1 and 4.1;
gap:half-integral-U and gap:half-integral-V; Conventions (t_p, split and simple primes); route: the
recurrences of §§8.1 and 8.4; §8.6.

### 8.8 Galois traces on the space of coefficient forms

Fix a source and U as in 8.7. Multiplication by θ = 1 + 2Σ_(m>0) q^(m²) turns H_U into a weight-two
form with the same reduction mod 𝔪. Let 𝔙 be the finite-dimensional space spanned by θH_U, the
products θB_U[J]Θ_J and their images under the good Hecke operators T_q (q prime to the level) and
the diamond operators (Tau Ceti `diamondOpHom`). 𝔙 ⊗ ℚ̄₂ is a sum of good-Hecke eigensystems, old
multiplicity spaces kept. To each attach its two-dimensional 2-adic Galois representation ρ_i:
Deligne's for cusp forms, and the sum of the two characters for Eisenstein eigensystems
(AutomorphicGaloisRepresentations §1.7). For u ∈ G_ℚ let t(u) and d(u) act on the i-th part by tr
ρ_i(u) and det ρ_i(u), so that t(Fr_q) = T_q and d(Fr_q) = q⟨q⟩. Let 𝓜 be the 𝒪-module generated by
θH_U, the θB_U[J]Θ_J with J split only, and all their good Hecke and diamond translates. Prove: 𝓜 is
a finitely generated 𝒪-submodule of 𝒪[[q]] stable under every t(u) and d(u). On the coefficientwise
reductions mod 𝔪 of the t-orbit of θH_U, d(u)t(u′) = t(u′), t(u)t(u′) = t(uu′) + t(u(u′)^(−1)) and
t(1) = 0. For u₁, …, u_a ∈ G_ℚ and n ≥ 1, the coefficient at n of t(u₁)⋯t(u_a)θH_U mod 𝔪 equals the
coefficient of θH_U at nq₁⋯q_a mod 𝔪, for distinct primes q_i prime to n, to the level and to U,
whose Frobenius elements are close enough to u_i. (OAI Lemma 7.7, p. 63; setup pp. 62–63.)

A proof route (OAI p. 63): the generators are integral: for k prime to the level the diamond
operator acts by ⟨k⟩H_U = ψ_U(k)H_U + (1/2)Σ_J B_U[J](ψ_U(k) − ηχ_(−4)^i(−J/k))Θ_J, and the
difference of the two characters is 0 or twice a unit, because their ratio is quadratic. Finitely
many coefficients inject 𝔙 into a finite-dimensional coefficient space, so 𝓜 is finitely generated.
Chebotarev (Tau Ceti `NumberField.Chebotarev.infinite_frobeniusPrimeSet`) and continuity approximate
t(u) and d(u) by T_q and q⟨q⟩, which preserve 𝓜. (T_q h)[n] = h[qn] + q(⟨q⟩h)[n/q] has no second
term for q ∤ n, which gives the fresh-prime statement. Determinants reduce to 1, since the
characters have 2-power order and the cyclotomic character is ≡ 1 mod 2; a fresh trace kills the
unary corrections, as the tested index nq cannot have squarefree part J. The trace identity is
tr(A)tr(B) = tr(AB) + det(B)tr(AB^(−1)), and t(1) = 2 ≡ 0.

**Checks.**

- For A = diag(λ, μ) and B = diag(λ′, μ′), tr A·tr B = λλ′ + λμ′ + μλ′ + μμ′ and tr AB + det B·tr
  AB^(−1) = (λλ′ + μμ′) + λ′μ′(λ/λ′ + μ/μ′) gives the same, so the identity has no sign error.
- t(1) = tr(Id) = 2, which is 0 only after reduction mod 𝔪; in characteristic zero t(1) ≠ 0.

*Needs:* statement: §8.7; HalfIntegralWeightModularForms §0.3 (products with θ); Tau Ceti
`diamondOpHom`; route: AutomorphicGaloisRepresentations §1.7; Tau Ceti
`NumberField.Chebotarev.infinite_frobeniusPrimeSet`.

### 8.9 Inertia at a new level prime

In the setting of 8.8, let p ∈ U, let τ_p be an element of an inertia group at p on which the
quadratic character (p/·), which V(p) introduces into ψ_U, takes the value −1, and let φ_p be an
arithmetic Frobenius lift in the same decomposition group. Write U(p)^(2) for U(p) on weight-two
forms. Prove, on 𝔙 ⊗ ℚ̄₂ and for every u ∈ G_ℚ,

  U(p)^(2)(t(uτ_pφ_p) − t(uφ_p)) = d(φ_p)(t(uτ_p) − t(u)),

and that this identity commutes with further good traces. (OAI Lemma 7.8, p. 63; proof pp. 63–64.)

A proof route (OAI pp. 63–64): on a constituent old at p, inertia acts trivially and both sides
vanish. Every other constituent has conductor exponent one with ramified quadratic determinant at p,
hence is a principal series with one unramified character, and its U(p) eigenvalue is the Frobenius
eigenvalue λ on the unramified line (AutomorphicGaloisRepresentations §4.4, Carayol's theorem A,
converted to arithmetic Frobenius; GL2AutomorphicRepresentationsAndTransfer R16.6.2). With ρ(τ_p) =
diag(1, −1), ρ(φ_p) = diag(λ, μ) and z the lower-right entry of ρ(u), both sides equal −2zλμ.
Eisenstein pairs give the same calculation, and a unary term is old if p ∤ J and has exactly this
ramified character if p | J.

**Checks.**

- With the matrices above, t(uτ_pφ_p) − t(uφ_p) = −2zμ and t(uτ_p) − t(u) = −2z. The left side is
  λ·(−2zμ) and the right side is λμ·(−2z). If U(p) acted by μ, the eigenvalue on the ramified line,
  the left side would be −2zμ², which differs in general.

*Needs:* statement: §8.8; route: AutomorphicGaloisRepresentations §§1.7 and 4.4;
GL2AutomorphicRepresentationsAndTransfer R16.3.1 and R16.6.2.

### 8.10 The coefficient symbols satisfy the graph rules

For a finite set Σ of primes let Ω_ℚ(Σ) be the maximal elementary abelian 2-extension of ℚ
unramified outside Σ ∪ {∞}, and Ω_F(Σ) that of F_E unramified outside the places above Σ ∪ {∞}. A
label of a split prime q ∉ Σ is the Frobenius Fr_𝔮 ∈ Gal(Ω_F(Σ)/F_E) at a chosen place 𝔮 | q; the
choice of place is its orientation. A label of a simple prime q ∉ Σ is Fr_q ∈ Gal(Ω_ℚ(Σ)/ℚ).
Changing the ramification bit at p ∈ Σ means multiplying the label by an inertia element at a chosen
place above p. For a source of 8.7 with symbol A (A_ev, or A_k at a stage) and a finite set U of odd
good primes outside S_src, write A(U) for A(∏_(p ∈ U) p). Assume the hypotheses of 8.6. For the odd
source every identity below holds, for configurations with w(U) bounded, at the stages of a set in
𝒰, with the cutoff R ≥ 2 in 8.7. Prove:

- Reading. If U is matching, A(U ∪ {q}) = (t(Fr_𝔮)θH_U)[1] mod 𝔪 for every split q ∉ S_src ∪ U, and
  it depends only on the label of q in Gal(Ω_F(S_src ∪ U)/F_E). If U is opposite, A(U ∪ {q}) =
  (t(Fr_q)θB_U)[1] mod 𝔪 for every simple q, and the traces depend only on rational labels in
  Gal(Ω_ℚ(S_src ∪ U)/ℚ).
- Contraction. Let p ∈ U, let q have label u, and let q′ be a prime whose label for the support
  S_src ∪ (U ∖ {p}) is the restriction of uφ_p. Changing the ramification bit of q at p (label uτ_p
  in place of u) changes A(U ∪ {q}) by A((U ∖ {p}) ∪ {q′}), computed from the same form, characters
  and δ with p omitted, unless p and q are both simple, when the change is 0.
- Isolation. If U is matching and q is split with trivial label in Gal(Ω_F(S_src ∪ U)/F_E), then A(U
  ∪ {q}) = 0.
- Twins. If U is matching and q₁ ≠ q₂ are simple primes outside S_src ∪ U with the same label in
  Gal(Ω_ℚ(S_src ∪ U_sp)/ℚ), where U_sp is the set of split primes of U, and #E(𝔽_(q₁))/2 is odd,
  then A(U ∪ {q₁, q₂}) = A(U). For simple q the parity of #E(𝔽_q)/2 is the value at Fr_q of a
  quadratic character unramified outside 2N, so it is a function of the label.

These are coefficient identities; simultaneous realization of labels by primes is item 3.2. (OAI
Proposition 7.9, p. 64; proof pp. 64–65; labels p. 64.)

A proof route (OAI pp. 64–65), claim by claim, at a stage of 8.7 with cutoff R ≥ 2. Reading: take an
index that carries two primes outside U. For matching U with one of them split, the bound of 8.7
grows by at least 3/2 and is an integer, so the coefficient of θH_U there has valuation at least 2
and is still even after the halving that defines H_U; for opposite U the two primes give at least
1 > e_U and the same holds for θB_U. Through the trace identities of 8.8 these vanishing
coefficients give t(u)t(u′) = 0 (for split u′ in matching parity, for every u′ in opposite parity)
and then t(u(u′)²) = t(u), so every trace function factors through an elementary abelian
2-extension, unramified away from the level. One new split prime adds exactly the weight 1 removed
by the halving in H_U, and one new simple prime exactly e_U = 1/2, so the coefficient at q is read
by the trace at coefficient 1. Contraction: with V = U ∖ {p} and D′ = q′∏\_(p′ ∈ V) p′, apply 8.9 at
coefficient 1 with its trace arguments realized by new primes; the first-shell formula of 8.7 writes
the change as 2^(1 + n_V − n_U − m_U + m_V)c_p(D′) times the symbol of the omitted source, where
n_U = ⌈δ + w(U)⌉ and m_U is 1 for matching and 0 for opposite U. The exponent is nonzero only for
simple p and opposite U, that is, for two simple vertices. Changing the inertia bit at p changes c_p
by 1, while the omitted-source symbol does not depend on inertia at p. Isolation: tr(Id) = 2
vanishes modulo 𝔪. Twins: for simple q the coefficient-1 test of T_q² on H_U equals (b·η(q)/2)(a_q +
κ(q − ε) − qε^i(1 + ε)), with b = B_U[1] ≡ A(U), ε = χ_(−4)(q) and κ = (ψ_U/η)(q), and modulo 2 it
is b·#E(𝔽_q)/2. Adding the two primes one at a time reduces arbitrary labels to this computation.

**Checks.**

- For q ≡ 3 mod 4, (q + 1)/2 is even and #E(𝔽_q)/2 ≡ a_q/2 mod 2; for q ≡ 1 mod 4, #E(𝔽_q)/2 ≡
  a_q/2 + 1. These are the two residues of the twin test.
- For y² = x³ + x² − x, with F_E = ℚ(√5), the parity of #E(𝔽_q)/2 is constant on residue classes
  modulo 40 among the 279 simple primes q < 4000; it is a function of the rational label for the
  support {2, 5}.
- Isolation is t(1) = tr(Id) = 2 ≡ 0 mod 𝔪; a definition with t(1) = 1 would make a trivially
  labelled split vertex visible.

*Needs:* statement: §§8.6 and 8.7; item 3.2 for realization; Conventions; route: §§8.7–8.9; Tau Ceti
`NumberField.Chebotarev.infinite_frobeniusPrimeSet`.

### Dependencies

Layer 8 uses 1.3 to choose h_* and D_w, takes D₀ as given in 8.1, uses item 5.6 for the even lower
bound, and states the conclusion of item 9.5 as an explicit hypothesis in 8.6–8.10.
HalfIntegralWeightModularForms supplies the carriers, T(p²), unary theta series, the Shimura
decomposition and fields of definition, and receives gap:waldspurger-packet-existence,
gap:waldspurger-ratio-character, gap:half-integral-twist, gap:half-integral-U, gap:half-integral-V
and gap:half-integral-conjugation. MetaplecticAutomorphicForms supplies the Weil representation, the
theta kernel and the adelic–classical comparison. QuaternionArithmetic,
SerreWeightAndLevelOptimisation §2.6, EllipticCurvePeriodsAndModularParametrizations §4.10,
ComplexMultiplicationAndExplicitReciprocity §§5.1–5.2 and GrossZagierAndArithmeticHeights supply
quaternion orders, supersingular points, CM points and the Gross–Zagier formula.
FaltingsFinitenessAndIsogenyTheorems R28.4.5, NoncommutativeAndEquivariantIwasawa §4.0,
AbelianVarietiesOverFiniteFields §7.2, EisensteinIdealAndRationalTorsion §7.9,
AutomorphicGaloisRepresentations §§1.7 and 4.4, GL2AutomorphicRepresentationsAndTransfer R16.3.1 and
R16.6.2, ArithmeticStatisticsPartVI and Tau Ceti Chebotarev supply the Galois inputs.

## Layer 9: The two cases and the main theorem

Throughout this layer E is a fixed elliptic curve over ℚ with E(ℚ)[2] ≠ 0, of conductor N. The layer
fixes the isogeny orientation, proves the even estimate and the corank-zero case, proves the uniform
lower bound that normalizes the odd symbol, and then proves the corank-one case and the headline
theorem. Its inputs are the two missing-vertex theorems (§§5.7, 7.9), the coefficient symbols and
their rules (Layer 8) and the address theorem (§3.7).

### 9.0 Isogeny orientation, good simple primes and the transfer across a 2-isogeny

If the ℚ-isogeny class of E contains a curve with E(ℚ)[2] ≅ (ℤ/2)², replace E by such a curve; by
§0.4 this changes none of a, r, s₂ or the finiteness of Sha. This is the *full-torsion case*: F_E =
ℚ, every good odd prime is split and w(h) = ω(h). Otherwise E(ℚ)[2] ≅ ℤ/2, φ : E → E′ is the
rational 2-isogeny with kernel E(ℚ)[2], and F = F_E and F′ = F_(E′) are quadratic fields, possibly
equal. This is the *quadratic case*. A simple prime (inert in F) is *good* if it is also inert in
F′; a split prime that is inert in F′ is a *donor*. When F = F′ every simple prime is good.

Prove, in the quadratic case:

1. at a good simple prime p, #E(𝔽_p) ≡ 2 mod 4;
2. there is a constant C, depending only on E, φ and the fixed local data, such that for every
   parameter h on a filter with a(E^(h)) = 0,

   |(v(L_\*(h)) − 2w(h) − s(h)) − (v(L′_*(h)) − 2w′(h) − s′(h))| ≤ C,

   where L′_*, w′ and s′ are formed for E′ with its own split and simple primes.

For (1): E(𝔽_p)[2] has one nonzero point because p is inert in F; a point R of order four in E(𝔽_p)
would map under φ to an 𝔽_p-rational point of order two of E′ other than the generator of the dual
kernel, which is impossible since p is inert in F′. For (2): both twists have analytic rank zero, so
their Sha are finite (§0.2) and the isogeny Euler formula equates their BSD quotients. At an odd
good prime p dividing h the twist has Kodaira type I₀* and Tamagawa number 2^(t_p) (§4.5), so the
Tamagawa products contribute exactly the two weights; the fixed support carries finitely many local
twisting classes; period, differential and torsion indices are bounded by φ and its dual; there is
no regulator in rank zero. (OAI §9.1, pp. 76–77, and §9.4, p. 79.)

**Checks.**

- y² = x³ + x has E(ℚ)[2] ≅ ℤ/2, since x² + 1 is irreducible, but its 2-isogenous curve
  y² = x³ − 4x has full two-torsion: this class is in the full-torsion case after replacement.
- For E : y² = x³ + x² + 2x, F = ℚ(√−7) and F′ = ℚ(√2) (the 2-isogenous curve is
  y² = x³ − 2x² − 7x). The good simple primes 3, 5, 13, 19 have #E(𝔽_p) ≡ 2 mod 4, while the simple
  primes 17, 31, 41 split in F′ and have #E(𝔽_p) ≡ 0 mod 4.

*Needs:* statement: §§0.2, 0.4, 0.7. Route: HeightsRationalPointsAndObstructions §3.18c,
`Selmer_isogenyEulerCharacteristic`, and ArithmeticStatisticsPartVI, "Selmer isogeny quotient",
for the local factors; §4.5 for the Tamagawa count; EllipticCurves Layers 1–2 for φ and its dual.

### 9.1 The even estimate at partitionable parameters

Let A be an even symbol on a filter (§§8.6, 8.10). For every parameter h on the filter that is
partitionable for A (§3.3) and has s₂(E^(h)) = 0, prove

  L_\*(h) ≠ 0  and  v(L_*(h)) − 2w(h) − s(h) ≤ C,

with C depending only on the symbol and the fixed local data, not on h or ω(h). (OAI Proposition
9.6, p. 78.)

A proof route: when h = 1 and A(1) = 1, the even unit bound of §8.6 is the conclusion. In every
other case the primes of h are the stationary terminals of an addressed datum whose terminal
function is nonzero, since h has a contraction certificate (§3.4). For each b, §3.7 in its
stationary one-symbol form, with the new vertices realized by primary primes through §3.2(3), gives
a binary family based at h with A = 1 at every x ≠ 0. At those vertices the even unit bound of §8.6
and s(h_x) ≥ 0 bound v(L_\*(h_x)) − 2w(h_x) − s(h_x) by a constant independent of b. As s₂(E^(h)) =
0, §5.7 turns this into L_*(h) ≠ 0 and the stated inequality.

*Needs:* statement: §§0.7, 3.3, 8.6, 8.10. Route: §§3.2, 3.7, 5.7.

### 9.2 The corank-zero case

If s₂(E) = 0, then L(E, 1) ≠ 0, that is a(E) = 0. (OAI Proposition 9.7, p. 78.)

A proof route: the root number of E is +1 by §0.3, so §1.3 gives D₀ on the filter of 1 with
L(E^(D₀), 1) ≠ 0, and §§8.1 and 8.6 give an even symbol A on that filter, with the support enlarged
as §3.2 requires, by primes whose classes generate the class group of F_E. If A(1) = 1, §8.6 already
gives L(E, 1) ≠ 0. If not, §3.8 gives a minimum seed with at least one vertex; in the quadratic case
it is the stabilized seed of §3.8(2). Fix b, and to each nonzero linear form λ on 𝔽₂^b attach one
copy of a neutral packet (§3.10) whose terminals all have activation λ. At x ≠ 0 the terminals
present form a nonempty union of packets, which §3.9 makes partitionable, so its terminal function
is nonzero (§3.4); at x = 0 none is present. The moving one-symbol form of §3.7, realized through
§3.2(3) by primary primes that keep the local classes of 1, gives a binary family based at h₀ = 1
with A = 1 at every x ≠ 0. The even unit bound of §8.6 at those vertices and §5.7 at the base give
L(E, 1) ≠ 0. No odd coefficient system and no companion field is used.

*Needs:* statement: §§0.1, 0.2. Route: §§0.3, 1.3, 3.7–3.10, 5.7, 8.1, 8.6, 8.10, 9.0.

### 9.3 A companion twist with bounded central value

Fix the positive odd-sign filter of §8.2, prepared in this order: the support of Layer 8, enlarged
as §3.2 requires by primes whose classes generate the class group of F_E, and the even symbols of
§8.6 on it; the genus partner h_* of §8.2; its primes adjoined to the support. Call an imaginary
quadratic field *exceptional* if it is ℚ(i), ℚ(√−3) or the CM field of E.

Prove that there are A and C such that every parameter h on this filter with a(E^(h)) = 1 admits a
negative odd fundamental discriminant k′ with

1. (k′, 2Nh) = 1, k′ a square in ℚ_p for every p dividing 2Nh, and ℚ(√k′) not exceptional;
2. ω(k′) ≤ A;
3. L(E^(hk′), 1) ≠ 0 and v(L_*(hk′)) ≤ 2w(hk′) + s(hk′) + C.

A and C are independent of h and of ω(h). (OAI Lemma 9.8, p. 79.)

A proof route: a frame at the fixed support has finitely many possible rational totals (§3.9). For
each of them, and in the quadratic case for each orientation of §9.0, fix an even symbol of §8.6 on
the corresponding filter of negative sign. The total at |hk′| is nonzero, because its sign class at
2 is that of a negative discriminant; so in the full-torsion case the minimum seed of §3.8(1) has a
vertex, and in the quadratic case use the stabilized seed of §3.8(2). In the quadratic case with F ≠
F′, exchanging the orientation exchanges the numbers of donors and of bad vertices of §3.9(2); use
the orientation in which the primes of h have at least as many donors as bad vertices. Choose by
§3.2(3) a set Q₀ of new primes, of size bounded independently of h, carrying the anchors, simple
vertices and label reserves that §3.9 needs for every fixed symbol and, when F ≠ F′, enough further
donors to cover the reserved donors, the bad vertices in Q₀ and the at most A₀ primes added below.
Apply §1.4 to the twist of E by h∏Q₀, adding at most A₀ further primes to k′ with sign and local
classes prescribed so that k′ is odd, negative, fundamental and a square at 2Nh. Because E^(h) has
root number −1 and k′ is negative and a square at every prime of 2Nh, the twist by k′ has root
number +1 (§0.6), so §1.4 applies. Then §3.9 makes hk′ partitionable, §0.2 gives s₂(E^(hk′)) = 0,
and §9.1 (with §9.0(2) if the other orientation was used) gives the bound. A k′ that is odd,
negative and a square at 2 is ≡ 1 mod 8, so 2 splits in ℚ(√k′); hence ℚ(√k′) is never ℚ(i) or
ℚ(√−3), and it is not the CM field of E because that field is ramified at a prime dividing N.

*Needs:* statement: §§0.6, 0.7, 8.2. Route: §§0.2, 1.4, 3.2, 3.8, 3.9, 9.0, 9.1.

### 9.4 Heegner indices over K compared with those over ℚ

For a parameter h on the odd filter, let j(P_h) be the index of §8.2, built from the conductor-one
genus-character Heegner point P_h over ℚ(√(hh_\*)), and for a negative odd fundamental discriminant
k, square at 2Nh and not exceptional, let j_h(k) be the index j_h of §6.1 for the ring data K =
ℚ(√k), from the conductor-|h| ring-class Heegner sum. Whenever a(E^(h)) = 1 and
L(E^(hk),1)L(E^(h_*),1) ≠ 0, prove

  2j_h(k) − 2j(P_h) = v(L_*(hk)) + O(1).

The error is bounded in terms of E, π, h_* and a bound A on ω(k); for one fixed k it is bounded
independently of h. (OAI Lemma 9.9, p. 80.)

A proof route: apply the explicit Gross–Zagier formula to both points: to the ring-class character
χ_h|\_(G_K), of exact conductor |h|, over K = ℚ(√k), and to the unramified genus character over
ℚ(√(hh_\*)) (GrossZagierAndArithmeticHeights §§8.15, 8.19; Cai–Shu–Tian, Theorem 1.1). The level
factor 2^(μ(N,D)) is 1 because every level prime splits, and the unit index is 1 because the fields
are not exceptional. Use the factorizations L(E/K, χ_h, s) = L(E^(h), s)L(E^(hk), s) and its genus
analogue (GrossZagierAndArithmeticHeights §0.8). In the ratio the factor L′(E^(h), 1) and the
rank-one regulator cancel, the odd factors √|hk| and √|hh_*| have valuation zero, and the comparison
between the free rational line and its two quadratic projections costs a bounded index.

*Needs:* statement: §§6.1, 8.2. Route: GrossZagierAndArithmeticHeights §§0.8, 8.15, 8.19; §0.2.

### 9.5 The uniform lower bound for the odd detector

Every parameter h on the prepared filter of §9.3 with a(E^(h)) = 1 satisfies

  2j(P_h) ≥ 2w(h) + s(h) − C,

with C independent of h and ω(h); in particular j(P_h) ≥ w(h) − C. This is the hypothesis that
Layer 8 places on the odd source. (OAI Proposition 9.10, p. 80.)

A proof route: take k′ = k′(h) from §9.3. The ring-class lower bound §7.8 with ω(k′) ≤ A gives
2j_h(k′) ≥ 4w(h) + s(h) + s(hk′) − C; subtract §9.4 and use §9.3(3) and w(hk′) = w(h) + w(k′) ≤
w(h) + A. Only even symbols and companions with nonzero central value enter, so this precedes the
odd normalization.

*Needs:* statement: §§0.7, 8.2. Route: §§7.8, 9.3, 9.4.

### 9.6 Odd stages and the limit symbol

With §9.5, §§8.5, 8.6 give at every actual stage (a precision M and a detecting prime ℓ, §8.2) an
odd symbol of a fixed minimum normalized depth. Fix a nonprincipal ultrafilter on stages. Prove that
there is a *limit odd symbol*, a graph symbol (§3.1) over the arithmetic alphabet 𝔄(F_E, S) of §3.2,
such that:

1. it satisfies the contraction, whole-prime omission, primary-isolation and good-twin rules of
   §8.10;
2. it has a witness (§3.3);
3. at a unit (§8.6), an advanced enough stage shows a(E^(h)) = 1 and j(P_h) ≤ w(h) + C (§8.6);
4. for every weight bound W and every finite list of divisibility, precision and trace requirements,
   an ultrafilter-large set of stages agrees with the limit symbol on all graph data of weight at
   most W and meets the requirements, with ℓ outside any prescribed finite set.

The *weight* of a graph datum is the number of its split vertices plus half the number of its simple
vertices; for the datum of a configuration U it is w(U) of §8.7.

The label spaces at a stage have dimension bounded independently of the stage, because ℓ adds at
most two places in any fixed quadratic field. At each weight bound there are finitely many frames up
to isomorphism and finitely many tables of values on them, and one of them occurs on an
ultrafilter-large set; restriction makes these choices compatible. Enrichments of the support made
later, for the companion of §9.8, are stabilized on the same ultrafilter. (OAI §9.5, p. 81.)

*Needs:* statement: §§3.1, 8.10. Route: §§8.2, 8.5, 8.6, 9.5; Mathlib `Ultrafilter`,
`Filter.hyperfilter`.

### 9.7 A nonempty K-split witness in the full-torsion case

Suppose E(ℚ)[2] ≅ (ℤ/2)². Let k be a negative parameter, a square at every prime of 2N, prime to the
fixed support and to the primes ramified in ℚ(E[8]), with L(E^(k), 1) ≠ 0 and k a unit (§8.6) of a
fixed even symbol A_ev for E; put K = ℚ(√k). Let S₀ contain the fixed support, the primes dividing
2Nk and primes whose classes generate Cl(K). Prove that on the positive filter of 1 that is a square
at S₀ there is a function A^K with values in 𝔽₂ on nonempty products D of primes split in K,
depending only on the graph datum of D over the arithmetic alphabet 𝔄(K, S₀) of §3.2, such that:

1. A^K has a nonempty witness;
2. A^K satisfies the contraction rule (G1) of §3.1 for the oriented bits between split vertices and
   the isolation rule (G2) for primary vertices (§3.2), for contractions with nonempty output;
3. A^K(D) = 1 implies L(E^(kD), 1) ≠ 0 and v(L_*(kD)) ≤ 2ω(D) + C_k.

(OAI Lemma 9.12, p. 82.)

A proof route: let g be the even form of §8.1 for E^(k), normalized so that a(1) = 1, with ψ/η =
χ₋₄; nonzero weight-3/2 spaces in this normalization have even character, so ψ is even and η is odd.
If A_ev has a witness among nonempty products of primes split in K, use it. Otherwise exact ratios
give v(a(D)) ≥ ω(D) at nonempty K-split D, with equality nowhere, so v(a(D)) ≥ ω(D) + 1. Prove the
trace congruence a_p(E^(k)) ≡ p + 1 mod 8 for every good K-split p outside S₀, by testing the H_p
trace at a Frobenius lift against a fresh matched K-split prime and using §3.12. Then the
further-divided forms ¼(B_U − Σ_J B_U[J]Θ_J) are integral (§8.7, §3.12), §8.8 applies to their
module, and one fresh K-split trace at coefficient 1 reads the deeper bit (2^(−ω(D)−1) a(D) with its
phase removed) modulo 2. Contraction comes from §8.9 and isolation from t(1) = 0. For the witness, K
is not contained in ℚ(E[8]) because of its fresh ramification, so Chebotarev gives a good prime p
inert in K and trivial on E[8]; then p ≡ 1 mod 8 and a_p(E^(k)) ≡ −2 mod 8, the test of t(Fr_p)² at
coefficient 1 is (a_p(E^(k)) − 1 − p)/4 ≡ 1 mod 2, and a fresh prime realizing Fr_p² is split in K
and on the filter.

**Checks.**

- If p ≡ 1 mod 8 is trivial on E[8] then a_p ≡ p + 1 ≡ 2 mod 8 for E, and χ_k(p) = −1 gives
  a_p(E^(k)) ≡ −2 mod 8; then (a_p(E^(k)) − 1 − p)/4 ≡ (−2 − 2)/4 = −1 mod 2, which is odd.

*Needs:* statement: §§0.6, 8.1, 8.10. Route: §§3.4, 3.12, 8.6–8.9; Completed/Chebotarev
(`NumberField.Chebotarev.infinite_frobeniusPrimeSet`); EllipticCurves Layer 2 for ℚ(ζ₈) ⊂ ℚ(E[8]).

### 9.8 The corank-one case

If s₂(E) = 1, then a(E) = 1. (OAI Proposition 9.14, p. 85.)

A proof route:

1. §0.3 gives ε(E) = −1. Use the limit odd symbol of §9.6 on the prepared positive filter of 1. If
   the empty configuration is a unit, an advanced stage gives a(E) = 1. Otherwise fix a nonempty
   minimum seed.
2. Fix the companion: an even symbol for negative discriminants that are squares at 2N, excluding
   the odd support, the primes ramified in ℚ(E[8]) and the exceptional fields; a unit k of it, so
   L(E^(k), 1) ≠ 0. Fix k and K = ℚ(√k) before any cube dimension; advanced stages have ℓ ∤ k.
3. Build common terminal packets of primes split in K such that at each x ≠ 0 both the terminal
   polynomial of the odd symbol and that of an even symbol testing hk are nonzero. In the quadratic
   case use the original even symbol on hk with the primes of k stationary, enrich the labels by the
   primes of k, and pair simple primes into good twins (§§3.9, 8.10); the field independence of K
   from F F′ provides good simple and donor labels when F ≠ F′. In the full-torsion case use §9.7
   with K-oriented labels and §3.11 to move orientations.
4. For each b put a common packet at every nonzero linear form and apply the two-symbol address
   theorem (§3.7), with auxiliaries primary, split in K (and in F in the quadratic case) and neutral
   at the primes of k. Choose an actual stage by §9.6(4) and realize the graph by §3.2. All active h
   are positive, squares at the fixed tests and products of primes split in K; nothing is active
   at 0.
5. At every x ≠ 0, E^(h_x) has analytic rank one and E^(h_x k) rank zero. For the fixed k, §9.4
   combined with the odd and even unit bounds (or with §9.7(3)) gives 2j_(h_x)(k) ≤ 4w(h_x) + C,
   which bounds 2j_(h_x)(k) − 4w(h_x) − s(h_x) − s(h_x k) by C.
6. At x = 0, §0.2 gives s₂(E^(k)) = 0 and §0.5 gives s₂(E/K) = 1. §7.9 makes L(E,s)L(E^(k),s) have a
   simple zero at s = 1, and L(E^(k), 1) ≠ 0 gives a(E) = 1.

*Needs:* statement: §§0.1, 0.2. Route: §§0.2, 0.3, 0.5, 3.2, 3.7, 3.9–3.11, 7.9, 8.10, 9.4, 9.6,
9.7.

### 9.9 The main theorem

Let E be an elliptic curve over ℚ with E(ℚ)[2] ≠ 0 and s₂(E) ∈ {0, 1}. Prove

  a(E) = r(E) = s₂(E),  and Sha(E/ℚ) is finite.

By §9.2 and §9.8, a(E) = s₂(E); then §0.2(2) gives r(E) = a(E) and the finiteness of all of
Sha(E/ℚ). No finite Selmer dimension and no Mordell–Weil rank replaces the corank hypothesis. This
is `analyticOrderAt_eq_finrank_of_twoTorsion` in `Suggested.lean`, with s₂ in the finite-level form
of §0.1; §§9.2 and 9.8 are `apply_one_ne_zero_of_twoSelmerCorank_zero` and
`analyticOrderAt_eq_one_of_twoSelmerCorank_one`. (OAI Theorem 1.1, p. 2, and its proof, p. 87.)

**Checks.**

- For E : y² = x³ − x, s₂(E) = 0 (§0.1) and the theorem gives L(E,1) ≠ 0, rank 0 and finite Sha.
- The congruent-number curve n = 5, y² = x³ − 25x, has full rational two-torsion and root number −1,
  so s₂ is odd (§0.3); if s₂ = 1 the theorem gives a simple zero and rank one.
- The hypothesis is on s₂, so it is not implied by rank E(ℚ) ≤ 1 alone: a curve of rank zero with
  Sha(E/ℚ)[2^∞] ⊇ (ℚ₂/ℤ₂)² would have s₂ = 2.

*Needs:* statement: §0.1; Tau Ceti `WeierstrassCurve.sha`, `LSeries.IsContinuationOn`. Route: §§0.2,
0.4, 9.0, 9.2, 9.8.

### Dependencies

This layer uses Layer 0 for the ranks, parity and the quadratic corank identity; Layer 1 for
auxiliary twists; Layer 3 for the address theorem, seeds, reserves, packets and realization; Layer 4
for the local invariants of ramified twists at good odd places; Layer 5 for the cyclotomic missing
vertex; Layers 6 and 7 for Heegner indices, the ring-class lower bound and the fixed-K missing
vertex; and Layer 8 for the coefficient symbols. Layer 2 enters only through Layers 5–7. From
outside it consumes GrossZagierAndArithmeticHeights §§0.8, 8.15 and 8.19,
HeightsRationalPointsAndObstructions §3.18c and ArithmeticStatisticsPartVI for the isogeny Euler
formula, and Completed/Chebotarev.

## Downstream consumers

CMRankZeroConverse §0.1 defines the rank-r p-converse proposition. Theorem §9.9 proves it at p = 2
for r = 0 and r = 1 for every elliptic curve over ℚ with a rational point of order two, and
RankZeroOneBSDPartII can use these instances beside its odd Eisenstein ones.
ArithmeticStatisticsPartVII §5.9, "P infinity selmer corank distribution in twist families", gives
Smith's distribution of 2^∞-Selmer coranks in quadratic twist families under Smith's Assumption 1.1.
When the curve has rational two-torsion, so does every quadratic twist, and combining that law with
§9.9 gives the analytic density statement of Goldfeld's conjecture for these families: half of the
twists have analytic rank zero and half have analytic rank one. That deduction is a consumer of this
roadmap, not a target of it.

## Scope and ownership

This roadmap owns the pointwise 2-converse for elliptic curves over ℚ with a rational point of order
two, and everything specific to its proof: the finite-level form of the 2^∞-Selmer corank (§0.1) and
the dyadic quadratic corank identity (§0.5); the fixed-progression moment and bounded-factor
nonvanishing of twists (Layer 1); the algebra of binary cubes, integral interpolation in group
rings, finite Artin models, ultrafilter limits of finite diagrams and the outer discrete valuation
ring (Layer 2); the graph-symbol calculus, the all-minors matrix-tree theorem over a commutative
ring and the address theorem (Layer 3); the positive global complex at 2 over ℚ, the integral dyadic
Kummer condition and Selmer complexes at 2 over finite Artin rings (Layer 4); the cyclotomic
missing-vertex theorem (Layer 5); the ring-class towers, Kolyvagin's derivative switch at 2 and the
fixed-K missing-vertex theorem (Layers 6 and 7); the weight 3/2 coefficient systems, the weighted
ternary theta lift and the rules of their symbols (Layer 8); and the assembly (Layer 9).

General theory keeps its owner and is consumed through the contracts below: Selmer groups, coranks,
Selmer complexes and their duality (SelmerIwasawaCohomology, ArithmeticGaloisDuality), modularity,
continuation and root numbers (EllipticCurveModularity, EffectiveClassNumbers §2.3), Kato's Euler
system (KatoEulerSystems), Heegner points, Kolyvagin derivatives and Gross–Zagier formulas
(HeegnerPointEulerSystems, EulerSystemsAndKolyvaginSystems, GrossZagierAndArithmeticHeights),
half-integral weight forms and the Weil representation (HalfIntegralWeightModularForms,
MetaplecticAutomorphicForms), quaternion orders and supersingular points (QuaternionArithmetic,
SerreWeightAndLevelOptimisation), locally prescribed twist nonvanishing (RankOneConverse §4.1),
sieve and large-sieve inputs (SieveMethodsAndPrimePatterns, AnalyticNumberTheoryPartI,
AnalyticNumberTheoryPartII), the forward low-rank theorem and 2-parity (ArithmeticStatisticsPartVI)
and Chebotarev (Completed).

The converse at p = 2 for curves without a rational point of order two, proved in OpenAI's companion
preprint on Goldfeld's analytic density conjecture and the 2-converse (7 October 2026), is not part
of this roadmap, and nothing here uses it. CMRankZeroConverse owns the rank-zero converse for curves
with complex multiplication at every prime; for CM curves with a rational point of order two, §9.2
gives a second proof at p = 2 by a different route. RankOneConverse owns the ordinary converses at p
≥ 5 and RankZeroOneBSDPartII the odd Eisenstein converses.

`Suggested.lean` states the finite-level corank predicate of §0.1, its existence and uniqueness, the
identities of §§0.2 and 0.5, the two cases §§9.2 and 9.8 and the headline §9.9, against the pinned
Tau Ceti carriers for Selmer groups, Sha, Mordell–Weil and continued L-series. The other end
statements lack carriers at the pins, as its module docstring lists; their specification is this
README.

## Exact supplier contracts

### From Mathlib

The pinned Mathlib supplies the curve, its points and its formal L-series: `WeierstrassCurve`,
`WeierstrassCurve.IsElliptic`, `WeierstrassCurve.Affine.Point`, and `WeierstrassCurve.LFunction` and
`WeierstrassCurve.LSeries` in `Mathlib/AlgebraicGeometry/EllipticCurve/LFunction.lean`, lines 79 and
84; neither includes a continuation. Analytic orders are `analyticOrderAt` and `analyticOrderNatAt`
in `Mathlib/Analysis/Analytic/Order.lean`, lines 49 and 63. Fundamental discriminants are
`Int.IsFundamentalDiscr` in `Mathlib/NumberTheory/FundamentalDiscriminant.lean`, line 41, and
torsion subgroups `AddSubgroup.torsionBy` in `Mathlib/Algebra/Module/Torsion/Basic.lean`, line 971.
The Chevalley–Warning parity count used in §2.3 is `char_dvd_card_solutions_of_sum_lt` in
`Mathlib/FieldTheory/ChevalleyWarning.lean`, line 110, with `Choose.lucas_theorem` for binary
digits. Layer 2 also uses `PowerSeries`, `PadicInt`, `WittVector.equiv`, `MonoidAlgebra`,
`LaurentSeries`, `Localization.AtPrime`, `Ultrafilter`, `Filter.hyperfilter`,
`CochainComplex.mappingCone`, `Matrix.adjugate`, `Submodule.goursat`, `QuadraticMap.polar` and
`Submodule.exists_smith_normal_form_of_le`; Layers 1, 6 and 8 use `groupCohomology` (including
`groupCohomology.H1InfRes_exact`), `gaussSum`, `jacobiSym.quadratic_reciprocity`,
`SchwartzMap.tsum_eq_tsum_fourier`, `PhragmenLindelof.vertical_strip` and
`PowerSeries.exists_isWeierstrassFactorization`. Layer 3 uses `IsDedekindDomain.selmerGroup` for
V_S(F); `MvPolynomial.restrictDegree`, `MvPolynomial.evalᵢ`, `MvPolynomial.range_evalᵢ`,
`MvPolynomial.ker_evalₗ` and `MvPolynomial.pderiv` for terminal polynomials, and the
`IsDomain (MvPolynomial σ R)` instance for products of top forms (§§3.3, 3.7);
`Matrix.det_succ_row`, `Matrix.det_succ_column`, `Matrix.adjugate_fin_succ_eq_det_submatrix`,
`Matrix.det_updateRow_add`, `Matrix.det_permute`, `Matrix.det_fromBlocks_zero₂₁` and
`Matrix.mul_adjugate` (§§3.5, 3.6); `legendreSym.quadratic_reciprocity` and
`Nat.forall_exists_prime_gt_and_modEq` (§3.2); and `Submodule.dualAnnihilator` (§3.11). Their
routine use is not a target. Mathlib at the pin has no Cauchy–Binet formula, which Tau Ceti supplies
(below), and no bordered-determinant identity without an invertibility hypothesis
(`Matrix.det_add_replicateCol_mul_replicateRow` needs `IsUnit A.det`), which §3.5(4) builds.

### From Tau Ceti

The finite-level Selmer group is `WeierstrassCurve.selmerGroup` in
`TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/Basic.lean`, line 176, with the
descent sequence `WeierstrassCurve.exact_kummerSelmerMap_selmerShaMap` and
`WeierstrassCurve.selmerShaMap_surjective`, lines 267 and 284. Sha over a number field is
`WeierstrassCurve.sha` in `.../GaloisCohomology/Selmer/NumberField.lean`, line 65, with
`WeierstrassCurve.finite_torsionBy_sha`, line 93; its isogeny invariance is
`TauCeti.Isogeny.Hom.finite_sha_iff` in `.../GaloisCohomology/Isogeny/Sha.lean`, line 213.
Mordell–Weil is the instance `WeierstrassCurve.Affine.moduleFinite_point_of_numberField` in
`.../MordellWeil/FinitelyGenerated.lean`, line 152. Continuations are `LSeries.IsContinuationOn` in
`TauCeti/NumberTheory/LSeries/Continuation.lean`, line 60, with
`LSeries.IsContinuationOn.eqOn_of_subset`, line 110, and
`WeierstrassCurve.analyticOrderAt_ne_top_of_isContinuationOn` in
`TauCeti/AlgebraicGeometry/EllipticCurve/LFunction.lean`, line 87; the statement of the
Birch–Swinnerton-Dyer conjecture whose vocabulary `Suggested.lean` follows is
`WeierstrassCurve.BirchSwinnertonDyer` in `.../BirchSwinnertonDyer/Statement.lean`, line 72.
Quadratic twists are `WeierstrassCurve.quadraticTwistOf` in `.../QuadraticTwist/Basic.lean`, line
164, with `WeierstrassCurve.exists_smul_quadraticTwist_baseChange_eq`, line 608. Completions at all
places are `TauCeti.GlobalNumberFields.Place.Completion` in
`TauCeti/NumberTheory/NumberField/Global/Places/Completion.lean`, line 36.

Further pinned declarations used by the layers:
`TauCeti.Multiquadratic.fundamentalDiscriminantChar`;
`NumberField.Chebotarev.infinite_frobeniusPrimeSet`; `TauCeti.ClassFieldTheory.ringClassField` and
`TauCeti.ClassFieldTheory.ringClassArtinEquiv`; `TauCeti.tameQuotientEquiv`;
`TauCeti.IsTopologicallyFinitelyGenerated.finite_openSubgroup_index_eq`; `MonoidHom.charEval`,
`TauCeti.MonoidAlgebra.isLocalRing_of_isPGroup` and
`TauCeti.MonoidAlgebra.isLocalHom_lift_one_of_isPGroup`; `TauCeti.SpecialContraction` and
`TauCeti.LinearSpecialContraction.perturb`; `TauCeti.completedGroupAlgebra.powerSeriesCoordinate`
and `TauCeti.completedGroupAlgebra.dyadicCoordinate`;
`IsLocalization.AtPrime.isDiscreteValuationRing_of_height_eq_one` and
`PowerSeries.height_eq_one_iff_of_isDiscreteValuationRing`; `diamondOpHom`.

Layer 3 uses the Cauchy–Binet formula `TauCeti.det_mul_transpose_eq_sum_plucker_mul` in
`TauCeti/LinearAlgebra/ExteriorPower/Plucker.lean`, line 194, for two row families over any
commutative ring (§3.5); `IsDedekindDomain.finite_selmerGroup_of_numberField` in
`TauCeti/RingTheory/DedekindDomain/SInteger/SelmerGroup/NumberField.lean`, line 44, and
`TauCeti.finite_unramifiedOutsideKummerCohomology` in
`TauCeti/NumberTheory/NumberField/Kummer/SelmerGroup.lean`, line 53, for the finiteness of V_S(F)
and V₀ (§§3.2, 3.11); the Frobenius power-residue criterion `AlgHom.IsArithFrobAt.apply_eq_self_iff`
in `TauCeti/RingTheory/Frobenius/PowerResidue.lean`, line 109; prescribed square classes at finitely
many places, `TauCeti.GlobalNumberFields.exists_fieldUnit_isSquare_div_at_places` in
`TauCeti/NumberTheory/NumberField/Global/Approximation/SquareClass.lean`, line 40; Hilbert
reciprocity, `TauCeti.ClassFieldTheory.hilbertProductFormula` in
`TauCeti/NumberTheory/ClassFieldTheory/Global/Hilbert/Reciprocity.lean`, line 65; the ray-class
Artin isomorphism `TauCeti.ClassFieldTheory.rayClassArtinEquiv` in
`TauCeti/NumberTheory/ClassFieldTheory/ClassFields/RayClassField.lean`, line 209; and Chebotarev in
Dirichlet density, `NumberField.Chebotarev.hasDirichletDensity_frobeniusPrimeSet` in
`TauCeti/NumberTheory/Chebotarev/Density/Chebotarev.lean`, line 51 (§3.2).

### From TauCetiRoadmap.SelmerIwasawaCohomology

Sections 2.11–2.12a supply coranks, the 2^∞-Selmer carrier with its sequence through E(F) ⊗ ℚ₂/ℤ₂
and Sha[2^∞], `finiteCotype_primaryDecomposition`, and the all-place Kummer annihilators, real
places included (§§0.1, 0.2, 4.2, 5.5). Sections 2.18–2.19 and 2.21 supply Selmer groups as limits,
Poitou–Tate for Selmer structures and Selmer complexes as mapping fibres; §2.23 the condition-change
triangles; §§3.1–3.3 and 3.7 Iwasawa cohomology, Shapiro, control and the twist φ_k; §3.14 the
determinant convention 𝒟 = (det_Λ)^(−1); §3.15 the degree-one j_* comparison and the cohomology of
G_m; §4.26 the elliptic Bloch–Kato comparison at every p, p = 2 included (Layers 0, 5 and 7).
Section 4.28 gives the quadratic corank identity for odd p only; §0.5 proves it at p = 2. The
derived statements with real places are used only over ℚ in Layer 5, through ArithmeticGaloisDuality
§§D7.5–D7.6; over imaginary quadratic fields the hypothesis "p odd or no real places" holds.

What SelmerIwasawaCohomology must provide (gap:unramified-change-of-support): for a number field F,
a complete Noetherian local ring R with finite residue field of characteristic p, finite sets S′ ⊆ S
of finite places containing those above p and a finite free R-module M with continuous action of
G_(F,S′), inflation identifies the Selmer complex over S′ with the Selmer complex over S having the
same conditions at S′ and the unramified condition [M --(Fr_v − 1)--> M] at each v ∈ S ∖ S′, v ∤ p,
compatibly with localization triangles and duality. With §2.23, relaxing such a v then adds exactly
the singular complex in degrees one and two. Used in §§6.4, 7.1, 7.5 and 7.6.

What SelmerIwasawaCohomology must provide (gap:quadratic-abelian-sha): for an abelian variety A over
a number field F and a quadratic extension K/F, identify (Res_(K/F)A_K)(F) with A(K), Sel_(2ⁿ) of
the restriction with Sel_(2ⁿ)(A/K) and Sha of the restriction with Sha(A/K), through Shapiro's lemma
at every place and compatibly with the isogenies Res_(K/F)A_K ⇄ A × A^χ of
AbelianSchemesAndArithmeticModuli §A6.34. This is the request of the same name in RankOneConverse;
only F = ℚ with K imaginary quadratic is used (§7.4).

What SelmerIwasawaCohomology must provide (gap:jstar-localization-triangle): for a number field F, a
prime p, a finite free O-module T with continuous action of G_(F,S), X = Spec O_F[1/p] and j : U → X
the complement of a finite set Σ₀ of places not above p containing the ramification of T, the
truncation triangle j_*T → Rj_*T → R¹j_*T[−1] gives an exact triangle in D(Λ) of Iwasawa cohomology
along the cyclotomic ℤ_p-extension, RΓ_Iw(X, j_*T) → RΓ_Iw(U, T) → ⊕\_(v∈Σ₀) RΓ(G_(k(v)), H¹(I_v, T)
⊗ Λ^ι)[−1], natural in T, whose degree-one part is the Leray sequence of §3.15. Used in §5.4.

### From TauCetiRoadmap.ArithmeticGaloisDuality

Sections R02.2.1–R02.2.2 (Hochschild–Serre, low-degree sequences), R02.3.0c and R02.3.3 (S-units and
their Kummer sequence), R02.4.2–R02.4.4 (local duality, Poitou–Tate with real Tate terms,
finiteness, cohomological dimension, surjectivity of H² onto finitely many local H², Tate's Euler
characteristic formula), D7.1 and D7.3 (perfect amplitude, the residual criterion, continuous
cochains in the derived category, cochain tensor comparison, compact Shapiro), D7.4 (derived local
duality), D7.5 (duality when p = 2 and the field has real places), D7.6 (local abelian-variety
duality, Poitou–Tate for lattices and rational coefficients) and D7.7.3–D7.7.4 (orthogonality data
and Selmer-complex duality). These carry the Galois cohomology of Layers 2 and 4–7. §D7.3,
"Cohomological finiteness and perfect amplitude", assumes bounded cd_p and does not apply over ℚ at
p = 2; §4.1 reruns its proof with the amplitude bound proved there.

### From TauCetiRoadmap.KatoEulerSystems

Section 2.0 supplies Kato's labelled integral classes and their norm relations; §3.3 the archimedean
period identity with the smoothing factor; §§4.1–4.2, 4.4, 4.6–4.7 admissibility at every
coefficient place of an elliptic curve, nonvanishing of almost all twisted critical values, rational
rank one and torsion H², and twisting and specialization; §§5.1 and 5.3 the zeta morphism, its
conjugation relation and the interpolation formula, rational at p = 2; §§6.3 and 6.6 the period
dictionary and the local logarithm lattice; §§7.1–7.2 non-torsion and the cohomological bound with
its local term at p, at every p (Layer 5). PadicFamilies §4.0.2 supplies the explicit reciprocity
law, and ModularIwasawaMainConjecturesPartII §§8.6–8.7 the rational Kato equality for CM newforms at
every prime, with its normalization (§5.4).

### From TauCetiRoadmap.HeegnerPointEulerSystems and TauCetiRoadmap.EulerSystemsAndKolyvaginSystems

HeegnerPointEulerSystems §§0.4–0.6 and 1.5 supply ring-class towers, the conductor-change kernel,
the dihedral action and the Heegner family; §§2.2, 2.3 and 2.6 the inert norm relation, the split
first-step relation and the reduction congruence; §7.8 that K is not the CM field and T ⊗ ℚ₂ is
absolutely irreducible over G_K (Layer 6). EulerSystemsAndKolyvaginSystems §3.1 supplies the
derivative operators, §3.5 descent through maps with bounded kernel, and §1.10 the H¹-level
self-duality of the transverse condition at p = 2, which §4.4 upgrades to a chain-level split model.

### From TauCetiRoadmap.GrossZagierAndArithmeticHeights

Sections 0a.2–0a.3, 0.5 and 0.12 supply CM points of X₀(N), oriented embeddings, the Artin
convention and the class-group and Atkin–Lehner actions on CM indices; §0.8 the genus factorization;
§1.5 rational descent of Mordell–Weil spaces; §8.3 the root number −1 of L(E/K, s) under the Heegner
hypothesis; §§8.15 and 8.19 the Gross–Zagier formula for ring-class characters of any conductor
prime to N (Cai–Shu–Tian, Theorem 1.1) and its elliptic form (§§6.1, 7.9, 8.2, 8.5, 9.4).

### From TauCetiRoadmap.HalfIntegralWeightModularForms and TauCetiRoadmap.MetaplecticAutomorphicForms

HalfIntegralWeightModularForms §§0.3–0.4 supply the carrier with the theta multiplier and the
vanishing for odd nebentypus, §1.1 Shimura's T(p²), §2.2 odd-rank lattice theta series with θ³ ∈
M_(3/2)(4, 1), §§4.1 and 4.5–4.7 unary theta series, the theta subspace, the Shimura decomposition
and fields of definition (Layer 8). MetaplecticAutomorphicForms §§2.2, 2.5, 4.4–4.5, 5.1, 7.1 and
7.49 supply the Weil index and Hilbert symbol, the Weil operators on generators, the adelic Weil
representation with its rational splitting, the theta kernel, the theta multiplier and the
adelic–classical comparison at half-integral weight (§§8.1, 8.4).

What HalfIntegralWeightModularForms must provide (gap:waldspurger-packet-existence): let F be a
newform of weight two and trivial character, π_F its cuspidal automorphic representation of
PGL₂(𝔸), and π′ = π_F ⊗ χ₋₄, with χ₋₄ the character of ℚ(√−1). Fix the additive character 𝐞 of
𝔸/ℚ with 𝐞_∞(x) = e^(2πix), put 𝐞_t(x) = 𝐞(tx) for t ∈ ℚ^×, and normalize Whittaker functionals so
that on the genuine automorphic form of a classical form of weight 3/2
(MetaplecticAutomorphicForms §7.49) the 𝐞_t-Whittaker coefficient at the identity is the t-th
Fourier coefficient. At every place v the local Waldspurger packet of π′\_v relative to 𝐞_v has one
member when π′\_v is a principal series and two when it is a discrete series, and for each t ∈ ℚ_v^×
exactly one member has a nonzero 𝐞_t-Whittaker functional. The packets are normalized so that, for
a cuspidal π of PGL₂(𝔸), a cuspidal automorphic member of the packet of π relative to 𝐞 with a
nonzero global 𝐞_t-Whittaker functional has L(1/2, π ⊗ χ_t) ≠ 0. For π = π′ this value is
L(1/2, π_F ⊗ χ_(−t)) = L(F ⊗ χ_(−t), 1), the twist that the t-th coefficient of a classical form of
weight 3/2 with Shimura lift F tests (HalfIntegralWeightModularForms §5.6 with k = 1); the packet of
π_F itself would test F ⊗ χ_t instead (§8.1, Checks). Prove: if t ≥ 1 is a squarefree integer with
L(F ⊗ χ_(−t), 1) ≠ 0, then the restricted tensor product over v of the members of the packets of
π′\_v that have a nonzero 𝐞_(t,v)-Whittaker functional is a genuine cuspidal automorphic
representation of Mp₂(𝔸), holomorphic of weight 3/2 at ∞, whose global 𝐞_t-Whittaker functional is
nonzero. Used in §8.1. (Waldspurger 1981, Théorème 1, p. 378, is the classical form of this
statement under its conditions (H1) and (H2).)

What HalfIntegralWeightModularForms must provide (gap:waldspurger-ratio-character): §5.6 for every
even Dirichlet character χ, not only χ = 1. Let F be a newform of weight 2k and character χ², χ₀ =
χχ₋₄^k, and χ_t the quadratic character of ℚ(√t). If g ∈ S_(k+1/2)(N, χ, F) is a T(p²)-eigenform for
p ∤ N and t, t′ are squarefree with t/t′ ∈ ℚ_p^(×2) for every p | N, then
a_g(t)²·χ(t′/t)·t′^(k−1/2)·L(1/2, π_F ⊗ χ₀^(−1)χ_(t′)) = a_g(t′)²·t^(k−1/2)·L(1/2, π_F ⊗
χ₀^(−1)χ_t). Nothing is assumed at 2. Waldspurger's proof starts from his condition (H2), that the
local component π_(F,2) is not supercuspidal or that 16 divides the conductor of χ₀ or the level of
F, and observes at its end that (H2) serves only to compare coefficients at indices in different
square classes at 2, which the condition t/t′ ∈ ℚ₂^(×2) rules out. Used in §8.1. (Waldspurger 1981,
Corollaire 2 and the end of its proof, pp. 483–484; (H2) is stated before Théorème 1, p. 378.)

What HalfIntegralWeightModularForms must provide (gap:half-integral-twist): for f ∈ M_(k+1/2)(N, χ)
with 4 | N and a Dirichlet character ν mod r, the twist Σ ν(n)a_f(n)qⁿ lies in M_(k+1/2)(Nr², χν²),
intertwines T(p²) with ν(p)²T(p²) for p ∤ Nr, and preserves cusp forms and the theta subspace. Used
in §8.1.

What HalfIntegralWeightModularForms must provide (gap:half-integral-V): for f ∈ M_(k+1/2)(N, χ) with
4 | N and t ≥ 1, V(t)f = f(tz) lies in M_(k+1/2)(Nt, χ·(4t/·)), and V(t) preserves cusp forms and
the theta subspace. Used in §8.7.

What HalfIntegralWeightModularForms must provide (gap:half-integral-U): for f ∈ M_(k+1/2)(N, χ) and
t ≥ 1 with 4t | N, U(t)f = Σ a_f(tn)qⁿ lies in M_(k+1/2)(N, χ·(4t/·)), with (4t/·) the Kronecker
symbol, and U(t) preserves cusp forms and the theta subspace. Used in §§8.4 and 8.7.

What HalfIntegralWeightModularForms must provide (gap:half-integral-conjugation): for γ ∈ Aut(ℂ),
conjugating the coefficients of f ∈ S_(k+1/2)(N, χ) gives an element of S_(k+1/2)(N, χ^γ), and this
maps the theta subspace onto itself. Used in §8.1.

### From TauCetiRoadmap.PadicMeasuresIwasawaAlgebras

Sections 4.1, 4.3 and 4.6 supply normality of Λ, the Weierstrass theory of O⟦T⟧ and characteristic
ideals; §5.1 determinant lines of perfect complexes with `detLine_quasiIso`, `detLine_shortExact`,
`detLine_baseChange`, `detLine_acyclic` and `detLine_cone`; §5.2 compact Nakayama (Layers 4 and 5).

What PadicMeasuresIwasawaAlgebras must provide (gap:det-cohomology-trivialization): for a
commutative ring A and a bounded complex P of finite projective A-modules whose cohomology modules
are finite projective, a canonical isomorphism det_A(P) ≅ ⊗_i det_A(H^i(P))^((−1)^i) with the sign
conventions of its §5.1, natural for quasi-isomorphisms, compatible with sums and base change, equal
to `detLine_acyclic` when P is acyclic, and carrying `detLine_shortExact` to the determinant of the
long exact cohomology sequence (Knudsen–Mumford, Chapter I). Used to define the class-dual
coordinates of §2.7.

### From TauCetiRoadmap.EllipticCurveModularity and TauCetiRoadmap.EffectiveClassNumbers

EllipticCurveModularity R29.3–R29.4 supply the newform of E, attachment across ℚ-isogeny and the
rational Tate-module comparison; R29.5 the parametrization π with π(∞) = O; R29.6 the entire
continuation, the functional equation and the sign w_E (Layers 0, 1, 5, 8 and 9).
EffectiveClassNumbers §2.3 supplies, for D prime to N, the twist coefficients χ_D(n)a_n(E), the
conductor N|D|² and the root number χ_D(−N)w(E) (§§0.6, 1.2, 1.3).
EllipticCurvePeriodsAndModularParametrizations §§4.4–4.5 supply the Manin constant and §4.10 the
reduction of CM points at an inert prime.

### From TauCetiRoadmap.ArithmeticStatisticsPartVI

"Heegner logarithm and low rank" supplies the forward theorem over ℚ: analytic rank zero or one
implies the same rank and finite Sha, for curves with the modular comparison data of "Modular
comparison data and twists", which EllipticCurveModularity provides for every curve (§§0.2, 8.2,
8.5, 9.9). "Elliptic p-parity" supplies (−1)^(s₂(A)) = w(A) through Monsky's theorem at p = 2
(§0.3). "Selmer isogeny quotient", with HeightsRationalPointsAndObstructions §3.18c
(`Selmer_isogenyEulerCharacteristic`), supplies the isogeny identity of BSD quotients used in §§7.4
and 9.0.

### From TauCetiRoadmap.RankOneConverse

Section 4.1, "General quadratic nonvanishing with local prescriptions", supplies both branches of
locally prescribed twist nonvanishing for weight-two newforms of trivial character; §1.3 applies
them after its own choice of D₀, which may have either sign.

### From TauCetiRoadmap.LaplacianSpectraAndSpanningTrees and TauCetiRoadmap.DirectedMatrixTreeAndBEST

LaplacianSpectraAndSpanningTrees §2.1, "Weights, spanning trees and rooted forests", and §2.2, "The
rooted-forest theorem", prove the principal case §3.5(4)(i) for real weights and state the minor
lemma for equal row and column sets as a route step. DirectedMatrixTreeAndBEST §§2.1–2.3 prove the
one-root case over every commutative ring. Both leave non-principal minors out of scope, so the
two-point adjugate formula, the bordered identity and the minor lemma for unequal row and column
sets are targets of §3.5(4) here, over any commutative ring, not requests to those roadmaps.

### From the analytic suppliers

AnalyticNumberTheoryPartI §0.26 supplies Mertens' product and §§2.10, 2.25 genus characters;
AnalyticNumberTheoryPartII §5.29 Heath-Brown's quadratic large sieve; SieveMethodsAndPrimePatterns
§5.1 roughness and §5.2 the Rosser–Iwaniec lower bound; ZerosOfLFunctions §§3.2–3.4 convexity
bounds; AutomorphicLFunctionsAndLocalFactors AL.2.4.1, AL.3.6.1, AL.3.6.3 and AL.3.9.4 completed
L-functions, the Rankin–Selberg pole and strip bounds; AutomorphicSpectralTheory §§1.2, 2.4–2.6, 2.8
and 3.5 the Eisenstein series, residues, Shahidi normalization and Maass–Selberg relations of the
route to §1.1; GL2AutomorphicRepresentationsAndTransfer R16.2.1, R16.3.1, R16.5.3, R16.6.2 and
R17.4.13 local components, normalizations, U_p eigenvalues and the Gelbart–Jacquet lift;
ArithmeticStatisticsPartI §0.6 squarefree integers in residue classes; ModularForms Layers 4, 5 and
9 primitive twists (Layer 1).

### From the arithmetic-geometric suppliers

EllipticCurves Layers 1–2 (isogenies, Tate modules, Weil pairing), 3 (Hasse bound), 4 (reduction and
Tate's algorithm), 5 (twists), 6 (Mordell–Weil) and 7 (Selmer and Sha).
HeightsRationalPointsAndObstructions §§1.15b–1.17, the structure of B(F_w) (§4.2).
NeronModelsAndSemistableAbelianVarieties §§1.1, 1.10, 2.2, 2.8 and 6.4b, Néron models, component
groups and the local vanishing of H¹ (§§4.5, 7.1); ReductiveGroupsPartII §RG2.3.7, Lang's theorem
(§7.1); AbelianSchemesAndArithmeticModuli §§A6.30, A6.32 and A6.34, Weil restriction and the
quadratic isogeny (§§4.5, 6.1, 7.4); AbelianVarietiesOverFiniteFields §7.2 (§8.2);
FaltingsFinitenessAndIsogenyTheorems R28.4.5, semisimplicity and the Tate isomorphism at ℓ = 2
(§8.2); EisensteinIdealAndRationalTorsion §7.9, Manin–Drinfeld (§§6.1, 8.2, 8.3);
SerreWeightAndLevelOptimisation §2.6, the Deuring–Eichler comparison with Hecke and Atkin–Lehner
compatibility (§8.3); ComplexMultiplicationAndExplicitReciprocity §§5.1–5.2, supersingular reduction
(§8.3); QuaternionArithmetic §§1.8, 3.4–3.5, 6.1–6.4 and 7.1, Eichler orders, class sets, unit
groups, optimal embeddings and Brandt matrices (§§8.3, 8.4).

### From the Galois and class-field suppliers

NoncommutativeAndEquivariantIwasawa §4.0 supplies open 2-adic images, with and without CM, which
give the central scalars and trace bounds of §§5.4, 6.2, 6.6 and 8.2; its §F.3 continuous cochains
as derived limits (§4.1). AdelicImagesAndModularCurves §4.1 supplies commutators of open subgroups
of GL₂(ℤ_ℓ) (§6.2). AutomorphicGaloisRepresentations §1.7 supplies Galois representations of
weight-two eigenforms, Eisenstein included, and §4.4 Carayol's local–global compatibility (§§8.8,
8.9). ClassFieldTheory Layer 5 (local duality, Kummer theory, Hilbert symbols) and Layer 13 (ring
class fields), with ImaginaryQuadraticClassNumber §1.4 (orders and the residue-unit sequence), carry
the ring-class arithmetic of Layers 6 and 7. IntegralIwasawaTheory §§0.1–0.3 and §3.1
(`onePrimeBaseClassZero`) supply the cyclotomic tower and the vanishing of Cl(ℚ_n)[2^∞] (§5.2).
Completed/Chebotarev Layer 10 and Completed/ProfiniteProPGroups Layer 3 supply Chebotarev and
finiteness of open subgroups of given index. GlobalNumberFields Layers 1 (weak approximation and
square classes) and 2 (moduli and ray class carriers), with ClassFieldTheory Layers 11 (global Artin
reciprocity), 13 (ray class fields) and 14 (Hilbert and quadratic reciprocity), carry the
realization of graph data by primes in §3.2. ProfiniteCohomology Layer 7 supplies Shapiro's lemma.
FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.1 supplies the ring 𝒪_ℰ of §2.1,
DeformationAndDerivedPatchingAlgebra §8.1 finite coefficient selection along an ultrafilter (§2.5),
PadicHodgeRegulators §1.4 the dual exponential (§§5.3, 5.5), and CMRankZeroConverse §§1.2–1.4 the
rational central computation that §5.5 reruns.

## References

Locators of the form "OAI §n, p. m" are sections and pages of the linked PDF of the preprint. Other
locators name the theorem or section and, where given, the page of the published version, unless the
entry names another version.

- **OAI.** OpenAI,
  [A pointwise 2-converse for elliptic curves with rational two-torsion](https://raw.githubusercontent.com/openai/math/1581d4cbdd69a0faf34b2089614fe2a814316a6a/preprints/A-pointwise-2-converse-for-elliptic-curves-with-rational-two-torsion-October-7-2026/paper.pdf),
  preprint, 7 October 2026, 91 pp. (openai/math at commit 1581d4cb). The source of every target.
- **OAI-G.** OpenAI,
  [Goldfeld's analytic density conjecture and the 2-converse for elliptic curves](https://github.com/openai/math/blob/1581d4cbdd69a0faf34b2089614fe2a814316a6a/preprints/Goldfelds-analytic-density-conjecture-and-the-2-converse-for-elliptic-curves-October-7-2026/paper.pdf),
  preprint, 7 October 2026. The companion preprint named in Scope and ownership; nothing here uses
  it.
- **Kato.** Kazuya Kato,
  [p-adic Hodge theory and values of zeta functions of modular forms](https://www.numdam.org/item/AST_2004__295__117_0/),
  Astérisque 295 (2004), 117–290. Theorem 6.6(1) and (4.2.4), Theorems 12.4, 12.5(2)–(3) and 13.6,
  all through KatoEulerSystems (§§5.3, 5.4).
- **BT.** Ashay A. Burungale and Ye Tian,
  [A rank zero p-converse to a theorem of Gross–Zagier, Kolyvagin and Rubin](https://doi.org/10.4007/annals.2026.203.1.1),
  Annals of Mathematics 203 (2026), 1–13. Theorem 2.6 as numbered in arXiv:2506.03465v1, through
  ModularIwasawaMainConjecturesPartII §8.6 (§5.4).
- **GZ.** Benedict H. Gross and Don B. Zagier,
  [Heegner points and derivatives of L-series](https://doi.org/10.1007/BF01388809),
  Inventiones Mathematicae 84 (1986), 225–320. Through GrossZagierAndArithmeticHeights.
- **Kolyvagin.** Victor A. Kolyvagin, [Euler systems](https://doi.org/10.1007/978-0-8176-4575-5_11),
  in The Grothendieck Festschrift, Volume II, Progress in Mathematics 87, Birkhäuser (1990),
  435–483. Through EulerSystemsAndKolyvaginSystems and ArithmeticStatisticsPartVI.
- **Howard.** Benjamin Howard,
  [The Heegner point Kolyvagin system](https://doi.org/10.1112/S0010437X04000569),
  Compositio Mathematica 140 (2004), 1439–1472. Proposition 1.7.4 (§7.1); Lemmas 1.5.3 and 1.6.4
  (§7.2).
- **CST.** Li Cai, Jie Shu and Ye Tian,
  [Explicit Gross–Zagier and Waldspurger formulae](https://doi.org/10.2140/ant.2014.8.2523),
  Algebra & Number Theory 8 (2014), 2523–2572. Theorem 1.1, through GrossZagierAndArithmeticHeights
  §§8.15 and 8.19 (§9.4).
- **Waldspurger.** Jean-Loup Waldspurger, Sur les coefficients de Fourier des formes modulaires de
  poids demi-entier, Journal de Mathématiques Pures et Appliquées 60 (1981), 375–484. Corollaire 2,
  pp. 483–484, with the end of its proof; Théorème 1 and the condition (H2), p. 378 (§8.1, through
  gap:waldspurger-packet-existence and gap:waldspurger-ratio-character).
- **Shimura.** Goro Shimura,
  [On modular forms of half integral weight](https://doi.org/10.2307/1970831),
  Annals of Mathematics 97 (1973), 440–481. The operators T(p²), through
  HalfIntegralWeightModularForms §1.1.
- **LR.** Erez Lapid and Stephen Rallis,
  [On the nonnegativity of L(1/2, π) for SO_(2n+1)](https://arxiv.org/abs/math/0402371),
  Annals of Mathematics 157 (2003), 891–917; the arXiv copy carries the journal pagination.
  Theorem 1, p. 891; p. 892; §2, pp. 894–900, with Lemmas 1–3, pp. 898–900 (§1.1).
- **Guo.** Jiandong Guo,
  [On the positivity of the central critical values of automorphic L-functions for GL(2)](https://doi.org/10.1215/S0012-7094-96-08307-6),
  Duke Mathematical Journal 83 (1996), 157–190 (§1.1).
- **HB.** D. R. Heath-Brown,
  [A mean value estimate for real character sums](https://doi.org/10.4064/aa-72-3-235-275),
  Acta Arithmetica 72 (1995), 235–275. Through AnalyticNumberTheoryPartII §5.29 (§1.2).
- **HL.** Jeffrey Hoffstein and Wenzhi Luo,
  [Nonvanishing of L-series and the combinatorial sieve](https://doi.org/10.4310/MRL.1997.v4.n3.a12),
  Mathematical Research Letters 4 (1997), 435–444. §2 (§1.4).
- **FI.** John Friedlander and Henryk Iwaniec, [Opera de cribro](https://doi.org/10.1090/coll/057),
  AMS Colloquium Publications 57 (2010). The Rosser–Iwaniec linear sieve, through
  SieveMethodsAndPrimePatterns §5.2 (§1.4).
- **Monsky.** Paul Monsky,
  [Generalizing the Birch–Stephens theorem. I. Modular curves](https://doi.org/10.1007/PL00004518),
  Mathematische Zeitschrift 221 (1996), 415–420 (§0.3).
- **DD.** Tim Dokchitser and Vladimir Dokchitser,
  [On the Birch–Swinnerton-Dyer quotients modulo squares](https://doi.org/10.4007/annals.2010.172.567),
  Annals of Mathematics 172 (2010), 567–596. Theorems 1.4 and 4.19 (§0.3); §4.1, through
  ArithmeticStatisticsPartVI, "Selmer isogeny quotient" (§§7.4, 9.0).
- **JK.** Dimitar Jetchev and Ben Kane,
  [Equidistribution of Heegner points and ternary quadratic forms](https://doi.org/10.1007/s00208-010-0568-5),
  Mathematische Annalen 350 (2011), 501–532. Lemma 2.2 and Corollary 2.3 as numbered in
  arXiv:0908.3905v1 (§8.3).
- **CJ.** Christophe Cornut and Dimitar Jetchev,
  [Liftings of reduction maps for quaternion algebras](https://doi.org/10.1112/blms/bds098),
  Bulletin of the London Mathematical Society 45 (2013), 370–386. §§4.6, 4.8–4.10 and Corollary 4.1
  as numbered in the authors' version (§8.3).
- **Carayol.** Henri Carayol,
  [Sur les représentations ℓ-adiques associées aux formes modulaires de Hilbert](https://doi.org/10.24033/asens.1512),
  Annales scientifiques de l'École Normale Supérieure (4) 19 (1986), 409–468. Théorème A, through
  AutomorphicGaloisRepresentations §4.4 (§§8.8, 8.9).
- **Chaiken.** Seth Chaiken,
  [A combinatorial proof of the all minors matrix tree theorem](https://doi.org/10.1137/0603033),
  SIAM Journal on Algebraic and Discrete Methods 3 (1982), 319–329 (§3.5).
- **Smith.** Alexander Smith,
  [The distribution of ℓ^∞-Selmer groups in degree ℓ twist families I](https://arxiv.org/abs/2207.05674v2),
  arXiv:2207.05674v2 (2023); Journal of the American Mathematical Society 39 (2026), 1–72.
  Assumption 1.1, through ArithmeticStatisticsPartVII §5.9 (Downstream consumers).

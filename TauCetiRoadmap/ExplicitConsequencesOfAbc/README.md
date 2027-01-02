# Roadmap: explicit consequences of abc

**Summary.** This roadmap states abc-type inequalities with explicit constants as named predicates, and deduces from them bounds of Szpiro type for elliptic curves over number fields and over ℚ. Nothing here asserts that an abc-type inequality holds: every conditional theorem reads "if the predicate holds with constant C, then the conclusion holds with a constant computed from C". The predicates are Q(ε, K), the inequality c ≤ K·rad(abc)^(1+ε) for coprime positive a + b = c; S(d, ε, C) and N(d, ε, A), bounds for the height of every x ≠ 0, 1 in every number field F of degree d by (1 + ε) times its radical plus a discriminant term; and P(C) for radicals of values of separable integer polynomials. The unconditional part is a local theory of Weierstrass equations over any discrete valuation ring whose fraction field has 6 ≠ 0, valid at the primes above 2 and 3, with its weighted sums over a number field; a lower bound for the covolume of the period lattice; and, over ℚ, bounds for the conductor exponent and the Tamagawa numbers.

The headline theorems, for a Weierstrass equation W with Δ ≠ 0, where δ(W) and φ(W) are the normalised logarithmic norms of the minimal discriminant and of the tame conductor, h_∞ is the archimedean part of the height and d_F the logarithm of the root discriminant:

- *Slope 6 + 1/(m+1) over number fields.* If S(d, 1/(36m + 41), C) holds with C ≥ 0, then every W over a number field F of degree d satisfies δ(W), h(j), δ(W) + h_∞(j) ≤ (6 + 1/(m+1))·(φ(W) + d_F) + 7C + 56.
- *Covolume and Faltings height.* The period lattice of an elliptic equation over ℂ has covolume at least max(|c₄|³, |c₆|²)^(−1/6). Hence 12·h_Fal(E/F) ≤ δ(W) + h_∞(j) + log 1729 for every W over a number field F, and h_Fal(E/F) ≤ (1/2 + 1/(m+1))·(φ(W) + d_F) + (4/3)·C + 13 if S(d, 1/(3m + 8), C) holds with C ≥ 0.
- *Modified Szpiro over ℚ.* If Q(ε, K) holds with 0 < ε < 1/5 and K ≥ 1, then every globally minimal equation over ℤ with algorithmic conductor N satisfies max(|c₄|³, c₆², 1728|Δ|) ≤ 6¹²·(K·(36N)^(1+ε))^(6/(1−5ε)), and its Faltings height is at most a twelfth of the logarithm of the right side.
- *Conductor exponents over ℚ.* For a globally minimal equation over ℤ, the algorithmic conductor exponent at a prime p of additive reduction lies between 2 and 2 + ord_p 1728, so the conductor lies between T(W) = ∏_(p ∣ Δ) p^(1 or 2) and 1728·T(W) in the divisibility order.

How it sits in Tau Ceti. EllipticCurves supplies minimal models, Tate's algorithm, the algorithmic conductor and the qualitative implication from abc to modified Szpiro, which this roadmap makes explicit. EllipticCurvePeriodsAndModularParametrizations supplies the period lattice, its covolume as an area integral, and the lattice formulas for the Faltings height defined in ArakelovGeometryAndAbelianHeights. TameSzpiro supplies the exponent 2 at additive primes where 2 and 3 are units; this roadmap adds the primes 2 and 3.

## How to read the build

- Layer 1: the finite and archimedean parts of the height on a number field, and the radical of an element.
- Layers 2–3: the predicates, the named constants, the implications between the predicates, and the passage from S to radicals of polynomial values.
- Layers 4–5: the local theory of a Weierstrass equation over a discrete valuation ring and its weighted sums over a number field.
- Layers 6–7: the bounds over number fields, for δ, h(j), δ + h_∞(j) and the Faltings height, and the covolume bound behind the latter.
- Layers 8–10: over ℚ, minimal pairs, the modified Szpiro inequality in terms of T(W) and of the conductor, the conductor exponent, and the Tamagawa product.

## Conventions

- **Number fields.** F is a number field of degree d = [F : ℚ] ≥ 1 with ring of integers 𝒪_F. v runs over the finite primes of F (Mathlib `IsDedekindDomain.HeightOneSpectrum`), N(v) is the norm of v and ord_v the normalised valuation, with ord_v(0) = +∞. 𝒪_(v) is the localisation of 𝒪_F at v, a discrete valuation ring with fraction field F. σ runs over the d ring homomorphisms F → ℂ. D_F = log abs(disc F) ≥ 0 (Mathlib `NumberField.discr`) and d_F = D_F/d. log is the natural logarithm and log⁺ t = log max(1, t).
- **Heights.** h is the absolute logarithmic height, Mathlib `NumberField.absLogHeight₁`. On F it equals `Height.logHeight₁` divided by d (Tau Ceti `NumberField.absLogHeight₁_eq_div`), and it does not depend on the field (DiophantineApproximationAndTranscendence §0.2; Tau Ceti `NumberField.absLogHeight₁_map`). Its finite and archimedean parts h_fin and h_∞ are those of 1.1.
- **Towers and constants.** T₀(x) = x and T_(k+1)(x) = 2^(T_k(x)) on natural numbers. Exponents associate to the right. Constant functions take natural values. A real constant is assumed nonnegative exactly where a statement says so.
- **Integers.** rad(m) is the product of the primes dividing a nonzero integer m (Mathlib `UniqueFactorizationMonoid.radical`). For an integer x and a nonzero integer k, T(x, k) = ∏_(p ∣ k) p^(1 + [p ∣ x]) (8.1). d(n) is the number of divisors of n ≥ 1.
- **Weierstrass equations.** These are Mathlib `WeierstrassCurve`, with invariants b₂, b₄, b₆, b₈, c₄, c₆, Δ, the relation c₄³ − c₆² = 1728Δ, and j = c₄³/Δ when Δ ≠ 0 (Mathlib `WeierstrassCurve.IsElliptic`). A change of variables with scaling u multiplies (c₄, c₆, Δ) by (u⁻⁴, u⁻⁶, u⁻¹²) and fixes j. When c₄c₆ ≠ 0 we put x = j/1728 = c₄³/(1728Δ); then x ∉ {0, 1}. E denotes the elliptic curve given by W.
- **Models over a discrete valuation ring.** R is a discrete valuation ring with fraction field K and normalised valuation v. A model of W over R is an equation C • W, for a change of variables C over K, whose coefficients lie in R (Mathlib `WeierstrassCurve.IsIntegral`). W is minimal over R when its discriminant has the least valuation among the models (Mathlib `WeierstrassCurve.IsMinimal`), and W.minimal R is a chosen minimal model (Mathlib `WeierstrassCurve.minimal`). Good, multiplicative and additive reduction are Mathlib's predicates on a minimal model.
- **Conductors.** Two conductors occur.
  - The algorithmic conductor is that of EllipticCurves §4.4 and Layer 8 (Tau Ceti `WeierstrassCurve.algorithmicConductor`), with the algorithmic Ogg exponent at each prime. Over ℚ, N(W) is the norm of the algorithmic conductor of a globally minimal W.
  - The tame conductor 𝔣(W) of 5.1 has exponent 0, 1 or 2 at a prime, according to the reduction type there. It divides the algorithmic conductor. Over ℚ its norm is T(W) = T(c₄, Δ) on a globally minimal equation, and the two conductors agree at every p ≥ 5 (9.2).
- **The Faltings height.** h_Fal(E/F) is the Faltings height of ArakelovGeometryAndAbelianHeights §3.1. EllipticCurvePeriodsAndModularParametrizations §5.2 writes it for every equation W as (1/d)·(−(1/12)·log(abs(N_(F/ℚ) Δ)/N(𝔇)) − (1/2)·Σ_σ log covol Λ_σ(W)), where 𝔇 is the minimal discriminant ideal and Λ_σ(W) is the period lattice of σW (Tau Ceti `WeierstrassCurve.periodLattice`, covolume Mathlib `ZLattice.covolume`). This lattice expression is what Layers 7 and 10 bound.
- **Names.** The quantity n(W) = δ(W) + h_∞(j) of 5.1 has no name here. EllipticCurves Layer 8 uses "naive height" for another quantity, the height of the minimal pair. The predicate N is called "the predicate with the discriminant outside the bracket". It is not a relative statement over an extension L/K.
- **Routes.** Every route below is complete from Mathlib, Tau Ceti, the cited sections of the supplier roadmaps and earlier sections, with one exception: the one-field statement of 3.3 is the source's theorem, and 3.3 outlines its induction, saying what each of the functions q₁, …, q₁₅ of 3.2 bounds, while their explicit values are the source's computations. Where a route is not the source's, the section says so.
- **Formal statements.** `Suggested.lean` states the headline theorems 6.2, 7.1, 9.2 and 10.1(a), with the definitions of 1.1, 1.3, 2.2, 2.3, 4.1, 5.1 and 8.1 that they need; the Lean names are given at those sections. The Faltings-height bounds of 7.2, 7.3 and 10.1(b) are not stated there: neither Mathlib nor Tau Ceti has the Faltings height of an elliptic curve at the pins, and no formula-defined height is put in its place. Their analytic input, the covolume bound 7.1, is stated. The other targets are stated in this README only, and none of them is a headline theorem. Outside Layer 3 they are steps toward these theorems or short consequences of them; the Tamagawa bounds 10.2 and 10.4, for instance, follow in a few lines from 8.3(a), 9.1, the divisor bound 10.3 and Tau Ceti's index bound. Layer 3 is a separate branch: no later layer uses it, and its reduction 3.3 is what the Part II of this roadmap consumes.
- **Sources.** AAC26 locates the statements. Write P5 = projects/05-szpiro-fueter-polya-faltings-cosets/src/P and P10 = projects/10-szpiro-over-rationals/src/P. Below them, MD = SzpiroConjecture/MinimalDiscriminants, SA = SzpiroConjecture/SzpiroFromAbc, AS = AbcPolynomialMethod/AbcStatements and PVR = DiophantineApplications/PolynomialValueRadicals. ST = statements and FS = further/statements. The statements here are self-contained, and none of the source's machine-made identifiers is used.

## Layer 1: Heights and radicals on a number field

### 1.1 The finite and archimedean parts of the height

For x ∈ F put h_∞(x) = (1/d)·Σ_σ log⁺ abs(σx), the sum over the infinite places with their multiplicities, and h_fin(x) = (1/d)·Σ_v max(0, −ord_v x)·log N(v), a finite sum. In Lean, `archimedeanHeight` is h_∞, written as the sum over Mathlib's infinite places weighted by their multiplicity 1 or 2. Then:

- (a) h(x) = h_fin(x) + h_∞(x), with h_fin, h_∞ ≥ 0. h_fin(x) = 0 exactly when x is integral, and h_fin(m) = 0, h_∞(m) = log abs(m) for a nonzero integer m.
- (b) h_fin(xy) ≤ h_fin(x) + h_fin(y) and h_fin(x + y) ≤ h_fin(x) + h_fin(y). h_∞(xy) ≤ h_∞(x) + h_∞(y) and h_∞(x + y) ≤ h_∞(x) + h_∞(y) + log 2. In particular h_∞(cx) ≤ log abs(c) + h_∞(x) for an integer c ≠ 0.
- (c) The height facts used below are Mathlib's: h(xy) ≤ h(x) + h(y), h(x + y) ≤ h(x) + h(y) + log 2, h(xⁿ) = n·h(x), h(1/x) = h(x) for x ≠ 0, and h(m) = log abs(m) for a nonzero integer m.

Route. (a) Mathlib `NumberField.logHeight₁_eq` splits logHeight₁ into the infinite sum and the finite sum Σ_v log⁺ ‖x‖_v, and log⁺ ‖x‖_v = max(0, −ord_v x)·log N(v); divide by d. (b) Place by place: max(1, ab) ≤ max(1, a)·max(1, b), and max(1, abs(a + b)) ≤ c·max(1, abs a)·max(1, abs b), with c = 2 at an infinite place and c = 1 at a finite one; the multiplicities at the infinite places sum to d (Mathlib `NumberField.totalWeight_eq_finrank`). (c) Mathlib `Height.logHeight₁_mul_le`, `Height.logHeight₁_add_le`, `Height.logHeight₁_pow`, `Height.logHeight₁_inv`, with Tau Ceti `NumberField.absLogHeight₁_eq_div`.

*Needs:* Mathlib `NumberField.logHeight₁_eq`, `NumberField.absLogHeight₁`; Tau Ceti `NumberField.absLogHeight₁_eq_div`; DiophantineApproximationAndTranscendence §0.2.

**Checks.**

- x = 3/2 in ℚ: h_fin = log 2, h_∞ = log(3/2), sum log 3 = h(3/2).
- x = i in ℚ(i): h_fin(i) = h_∞(i) = 0.
- x = 1 + i: h_∞ = (1/2)·2·log √2 = (1/2)·log 2 and h_fin = 0. A version without the multiplicity 2 at the complex place would give (1/4)·log 2.

(AAC26, P5/MD/JInvHxdef.lean (the finite-place sums bounded by the height through Mathlib's decomposition by places); P5/AS/NaturalAndRelativeAbc.lean.)

### 1.2 Norm sums of valuations

- (a) For a nonzero integer m, Σ_v ord_v(m)·log N(v) = d·log abs(m).
- (b) For y ∈ F with y ≠ 0, Σ_v max(0, ord_v y)·log N(v) = d·h_fin(1/y) ≤ d·h(y).

Route. (a) The left side is the logarithm of the absolute norm of the ideal (m), which is abs(N_(F/ℚ) m) = abs(m)^d (Mathlib `Ideal.absNorm_span_singleton`). (b) max(0, ord_v y) = max(0, −ord_v(1/y)); then 1.1(a) and h(1/y) = h(y).

*Needs:* 1.1; Mathlib `Ideal.absNorm`, `Ideal.absNorm_span_singleton`.

**Checks.**

- F = ℚ(i), m = 2: the only prime above 2 is (1 + i), with ord 2 and norm 2, so 2·log 2 = d·log 2.
- F = ℚ(√2), m = 6: ord 2 at (√2) of norm 2, and 3 is inert of norm 9, so 2·log 2 + log 9 = 2·log 6.
- y = 1/2 in ℚ: the left side of (b) is 0 and h_fin(2) = 0.

(AAC26, P5/MD/JInvHxdef.lean (b); P5/MD/HeightOneSpectrumLog.lean ((a) for m = 6).)

### 1.3 The radical of an element

For x ∈ F with x ≠ 0, 1, rad_F(x) = (1/d)·Σ log N(v), the sum over the finitely many v at which x or x − 1 is not a unit. In Lean, `logRadical` is rad_F, with "unit at v" read as v-adic valuation 1; at x = 0 and x = 1 the sum is infinite and the finite-sum convention gives 0, a value no statement uses. Then:

- (a) rad_F(x) ≥ 0, and rad_F is invariant under x ↦ 1/x and x ↦ 1 − x, hence under the six substitutions permuting {0, 1, ∞}.
- (b) rad_F(−1) ≤ log 2.
- (c) Over ℚ, for coprime integers a, c with c > 0 and a ∉ {0, c}: rad_ℚ(a/c) = log rad(a·(c − a)·c) and h(a/c) = log max(abs a, c).

Route. (a) x is a v-unit and x − 1 is a v-unit exactly when 1/x and 1/x − 1 = (1 − x)/x are; the same holds for 1 − x and −x. (b) −1 is a unit, and −2 is a unit at every v not above 2. So rad_F(−1) ≤ (1/d)·Σ_(v ∣ 2) ord_v(2)·log N(v) = log 2 by 1.2(a). (c) a/c or (a − c)/c fails to be a p-unit exactly when p divides a·c·(c − a); the height is Mathlib `Rat.logHeight₁_eq_log_max`.

*Needs:* 1.2; Mathlib `Rat.logHeight₁_eq_log_max`, `UniqueFactorizationMonoid.radical`.

**Checks.**

- x = 1/9 over ℚ: rad_ℚ(1/9) = log rad(1·8·9) = log 6 and h(1/9) = log 9.
- x = −1 over ℚ(i): only (1 + i) counts, so rad = (1/2)·log 2 < log 2. Over ℚ, rad_ℚ(−1) = log 2, so (b) is attained.
- Witness for (a) over ℚ: x = 2 and 1 − x = −1 give rad_ℚ = log 2 for both.

(AAC26, ST/AbcInequalityFields.lean (the logarithmic radical); P5/AS/NaturalAndRelativeAbc.lean.)

### Examples

1.3(c) turns an abc triple over ℚ into an element of ℚ ∖ {0, 1}. The triple 1 + 8 = 9 becomes x = 1/9 with h(x) = log 9 and rad_ℚ(x) = log 6.

### Dependencies

Mathlib heights on number fields and the absolute norm of ideals; DiophantineApproximationAndTranscendence §0.2.

## Layer 2: abc-type predicates with explicit constants

### 2.1 Towers and the named constants

The development names the constants below, used with ε = 1/(n+1) (C₁, C₂, C₅ and A₅ also take a degree d):

- K_n = T₃(12n + 90) and K′_n = T₃(36n + 180);
- C₁(d, n) = T₃(M₁) with M₁ = ((d+3)!)^(80(d+1))·(n+2)^(d+1);
- C₂(d, n) = T₂(M₂) with M₂ = ((d+3)!)^160·(n+2)²;
- C₅(d, n) = T_(100(d+1))(d + n);
- A₅(d, n) = T₂(2500·2^d·(n+2)).

Theorems:

- (a) T_k(x) is increasing in k and in x, and x < T₁(x).
- (b) K_n ≤ K′_n, and C₂(d, n) ≤ C₁(d, n) for all d and n.
- (c) (k, x) ↦ T_k(x) is primitive recursive (Mathlib `Primrec₂`), and so are K, K′, C₁, C₂, C₅ and A₅.

Route. (a) Induction on k, from x < 2^x. (b) 12n + 90 ≤ 36n + 180. Since d + 1 ≥ 1, M₂ ≤ M₁², and M₁² ≤ 2^M₁ because M₁ ≥ 16. So T₂(M₂) ≤ T₂(2^M₁) = T₃(M₁). (c) The tower is an iteration of n ↦ 2^n (Mathlib `Primrec.nat_iterate`), and the other constants are compositions with polynomials and factorials.

*Needs:* Mathlib `Primrec`, `Primrec₂`.

**Checks.**

- T₀(3) = 3, T₁(3) = 8, T₂(3) = 256, T₂(0) = 2, T₃(0) = 4.
- C₂(1, 0) = T₂(24^160·4) and C₁(1, 0) = T₃(24^160·4): here M₁ = M₂, and C₂ < C₁.
- d = 0: M₁ = 6^80·(n+2) < M₂ = 6^160·(n+2)², so M₂ ≤ M₁ fails; still M₂ ≤ M₁² ≤ 2^M₁, and C₂(0, n) ≤ C₁(0, n).

(AAC26, ST/AbcInequalityRationals.lean, ST/AbcInequalityFields.lean; P5/AbcPolynomialMethod/TowerConstants/AbcStatementTower.lean, AbcInequality.lean; P5/SzpiroConjecture/ExplicitConstants/IntegerConstant.lean.)

### 2.2 The predicate over ℚ and its signed form

For real ε and K:

- Q(ε, K) says: c ≤ K·rad(abc)^(1+ε) for all natural numbers a, b > 0 with gcd(a, b) = 1 and c = a + b.
- Q±(ε, K) says: for nonzero integers a, b, c with a + b = c and g = gcd(a, b), max(abs a, abs b, abs c) ≤ K·g·rad((a/g)(b/g)(c/g))^(1+ε).

In Lean, `AbcBound ε K` is Q(ε, K): it is the inner statement of Tau Ceti `TauCeti.abcConjecture_iff_nat` with the constant fixed.

Theorems:

- (a) Q(ε, K) implies Q(ε′, K′) for ε ≤ ε′ and K ≤ K′.
- (b) Q(ε, K) implies K ≥ 2^(−ε) > 0.
- (c) Q(ε, K) implies Q±(ε, K), for all real ε and K.
- (d) A sanity check that Q is the library's notion with the constant fixed: Tau Ceti's abc conjecture `TauCeti.AbcConjecture` holds exactly when for every ε > 0 there is K with Q(ε, K). It is Tau Ceti `TauCeti.abcConjecture_iff_nat` read through the definition of Q, and asks for no proof of its own.

Route. (a) rad(abc) ≥ 1, and K > 0 by (b). (b) Apply Q to 1 + 1 = 2. (c) a/g, b/g and c/g are pairwise coprime and nonzero. The largest of their absolute values is the sum of the other two: if a/g and b/g have the same sign it is abs(c/g), otherwise the larger of abs(a/g) and abs(b/g). Apply Q to that arrangement and multiply by g. (d) Tau Ceti `TauCeti.abcConjecture_iff_nat`, whose right side is ∀ ε > 0, ∃ K, Q(ε, K).

*Needs:* Mathlib `UniqueFactorizationMonoid.radical`; Tau Ceti `TauCeti.AbcConjecture`, `TauCeti.abcConjecture_iff_nat`.

**Checks.**

- 12 + (−3) = 9 has g = 3 and reduced triple 4, −1, 3 with 4 = 1 + 3. Q gives 4 ≤ K·6^(1+ε), hence 12 ≤ K·3·6^(1+ε).
- Q(ε, 2^(−ε)) holds on 1 + 1 = 2 with equality.
- Non-example: Q(0, K) fails for every K. For a = 1 and b = 3^(2^n) − 1 with n ≥ 1, 2^(n+2) divides b, so c/rad(abc) ≥ 2^(n+1)/3, which is unbounded.

(AAC26, ST/AbcInequalityRationals.lean; P5/AS/NaturalAndRelativeAbc.lean; P10/MD/GcdGcdPosOfNeZeroLeft.lean (signed triples).)

### 2.3 The predicates over number fields of fixed degree

For d ≥ 1 and reals ε, C, A:

- S(d, ε, C) says: for every number field F of degree d and every x ∈ F with x ≠ 0, 1, h(x) ≤ (1 + ε)·(rad_F(x) + d_F) + C.
- N(d, ε, A) says: for every such F and x, h(x) ≤ (1 + ε)·rad_F(x) + A·(1 + D_F). The discriminant term is not divided by d.

In Lean, `AbcBoundOfDegree d ε C` is S(d, ε, C), quantified over the number fields of one universe. This is no restriction: every number field is isomorphic to one in the smallest universe, and h, rad_F and D_F are invariant under field isomorphisms.

Theorems:

- (a) S is monotone in ε and C, and N in ε and A.
- (b) Positivity, for ε > −1 and every F of degree d: S(d, ε, C) gives (1 + ε)(log 2 + d_F) + C ≥ 0, and N(d, ε, A) gives (1 + ε)·log 2 + A·(1 + D_F) ≥ 0.
- (c) For ε ≥ −1 and A ≥ max(C, (1 + ε)/d), S(d, ε, C) implies N(d, ε, A). In particular, for 0 ≤ ε ≤ 1, S(d, ε, C) implies N(d, ε, max(C, 2)).
- (d) For d ≥ 1, S(d, 1/(n+1), C₂(d, n)) implies S(d, 1/(n+1), C₁(d, n)).
- (e) Over ℚ the predicates are the rational one: for real ε and C, S(1, ε, C), N(1, ε, C) and Q(ε, e^C) are equivalent.

Route. (a) rad_F + d_F ≥ 0. (b) Take x = −1, with h(−1) = 0 and 1.3(b). (c) (1 + ε)·D_F/d ≤ A·D_F, D_F ≥ 0 and C ≤ A. (d) 2.1(b) and (a). (e) A number field of degree 1 is ℚ, where D_ℚ = 0, and h and rad_F are invariant under field isomorphisms. For coprime positive a, b and c = a + b, put x = a/c. By 1.3(c), the inequality at x is log c ≤ (1 + ε)·log rad(abc) + C, which gives Q(ε, e^C). Conversely, x ∈ ℚ ∖ {0, 1} is a/c in lowest terms with c > 0, and 2.2(c) applied to a + (c − a) = c gives h(x) ≤ C + (1 + ε)·rad_ℚ(x).

*Needs:* 1.1–1.3, 2.1, 2.2; Mathlib `NumberField.discr`.

**Checks.**

- S(1, ε, C) at x = 1/9 reads log 9 ≤ (1 + ε)·log 6 + C, which is Q at 1 + 8 = 9.
- Positivity over ℚ(i) at x = −1: rad = (1/2)·log 2, and (1 + ε)·((1/2)·log 2 + d_F) + C ≥ 0.
- The threshold in (c): for d = 2 and ε = 4, (1 + ε)/d = 5/2 > 2, outside the range 0 ≤ ε ≤ 1 of the particular case; for d = 1, D_ℚ = 0 and any A ≥ C will do.

(AAC26, ST/AbcInequalityFields.lean; P5/AS/NaturalAndRelativeAbc.lean, P5/AS/SharpInequalityAt.lean.)

### Examples

From a proof of Q(1/(n+1), K_n) for all n, 2.2(c) gives the signed form, and 2.3(e) gives S(1, 1/(n+1), log K_n). A proof of S(d, 1/(n+1), C₂(d, n)) gives the forms with C₁ by 2.3(d) and with the discriminant outside the bracket by 2.3(c).

### Dependencies

Layer 1; Mathlib radicals and primitive recursion; Tau Ceti's abc conjecture.

## Layer 3: Radicals of values of polynomials

### 3.1 The polynomial-value predicate

For f ∈ ℤ[X] and x ∈ F, N_f(x) = (1/d)·Σ log N(v), the sum over the v with ord_v(x) < 0 or ord_v(f(x)) > 0; the poles of x are counted. For C : ℕ⁴ → ℕ, P(C) says: for every f ∈ ℤ[X] separable over ℚ and all natural numbers H, d ≥ 1 and n, if every coefficient of f has absolute value at most H, then for every number field F of degree d and every x ∈ F with f(x) ≠ 0,

(deg f − 1 − 1/(n+1))·h(x) ≤ N_f(x) + d_F + C(deg f, H, d, n).

Theorems:

- (a) For deg f ≤ 1 the inequality holds for every C, since the left side is ≤ 0.
- (b) For f = X(X − 1), N_f(x) = rad_F(x) for x ≠ 0, 1.

Route. (a) h ≥ 0. (b) ord_v x < 0 exactly when ord_v(x − 1) < 0, and then neither x nor x − 1 is a unit; ord_v(x(x − 1)) > 0 exactly when x or x − 1 is a non-unit of nonnegative valuation.

*Needs:* 1.1, 1.3.

**Checks.**

- f = X² + 1 over ℚ, x = 2: N_f(2) = log 5, and the inequality reads (1 − 1/(n+1))·log 2 ≤ log 5 + C.
- f = X(X − 1), x = 1/9: N_f = log 6 = rad_ℚ(1/9).
- f = X² is not separable and is excluded. With it, x = 2^k would give N_f = log 2 against h = k·log 2, so for n ≥ 1 the inequality (n/(n+1))·k·log 2 ≤ log 2 + C would fail for large k; at n = 0 its left side is 0.

(AAC26, P5/PVR/CastRingHomSeparableCondition.lean; P5/ExplicitAbcCorollaries/PowerFreeValueCounts/CastRingHomSeparableCondition.lean.)

### 3.2 The constants of the descent

For natural numbers e, H put:

- q₁(e, H) = (2H² + 1)^(e²) and q₂(e, H) = (2e + 1)^(2e+1)·(H + 1)^(2e);
- q₃(e, H) = 4(e + 1)²H² + 16(e + 1)²·(2·q₂(e, H²))⁴ + 1;
- q₄(e, H) = 2^e·(e + 1)·H and q₅(e, H) = 2^e·(e + 1)·H³;
- q₆(e, H) = e·(q₁(e, H) + 1) and q₇(e, H) = 2·((q₁(e, H) + 1)·(2H)^q₁(e, H))^(2e);
- q₈(e, H) = (e + 2)·q₃(q₆(e, H), q₇(e, H)) + q₇(e, H)·(H·q₅(e, H))^e + 1;
- q₉(e, H) = (e + 2)·q₃(e, q₅(e, H) + 1) + 1;
- q₁₀(e, H) = e·q₃(e, eH) + e·q₃(e, H) + (e + 1)H·((e + 1)H + 1)^e + 1;
- q₁₁(e, H) = eH² + 2^(e²)·(e² + 1)·(e + 1)H·((e + 1)H + 1)^e;
- q₁₂(e, H) = (2(e + 1)⁴(H + 1)²)^e and q₁₃(e, H) = (e + 1)·q₄(e, H)^(e+1) + q₄(e, H)^e;
- q₁₄(e, H) = 2(e + 2)·(2q₁₃(e, H) + 1)^e·q₁₂(e, q₄(e, H)) + 1;
- q₁₅(e, H) = H + q₄(e, H) + q₁₁(2e + 1, q₄(e, H) + q₄(2e + 1, q₁₄(e, H))).

The descent step sends s = (e, H, n) to s⁺ = ((2e + 1)², q₁₅(e, H), e(n + 1)). On triples s = (e, H, n):

- Φ₀(s) = (n + 1)(q₆(e, H) + 1) and Φ_(k+1)(s) = max(Φ₀(s), Φ_k(s⁺));
- Ψ₀(s) = q₈(e, H) and Ψ_(k+1)(s) = max(Ψ₀(s), Ψ_k(s⁺) + q₁₀((2e + 1)², q₁₅(e, H)) + q₉((2e + 1)², q₁₅(e, H) + H)).

Their roles in the route of 3.3 below are as follows. A polynomial g ∈ ℚ[X] has bounds (e, H) when m·g lies in ℤ[X] for some integer 0 < m ≤ H, has degree at most e and has coefficients of absolute value at most H. For polynomials with bounds (e, H), q₃(e, H) is the constant of the height comparison: for coprime P and Q, h(P(x)/Q(x)) differs from max(deg P, deg Q)·h(x) by at most q₃(e, H), and a root of a nonzero P has height at most q₃(e, H). q₂ is an auxiliary bound inside q₃. q₄(e, H) bounds the coefficients of a rational multiple in ℤ[X] of a factor, and the cofactor of a factor has bounds (e, q₅(e, H)). In the case of rational roots, q₁ bounds the exponents of the identity used there, q₆ and q₇ the degree and the coefficients of its polynomials, and q₈ is the additive constant. In the descent step, q₁₂ bounds the polynomial whose roots are the critical values, q₁₃ the linear polynomials, q₁₄ the product of X with all of them, and q₁₁ the two polynomials the step produces. q₁₅ collects these into the bounds of the next step. q₁₀ is the additive constant of passing through a polynomial map, and q₉ that of passing to a factor.

Put D_pol(e, H, n) = Φ_e(e, H + 1, n) and C_pol(e, H, n) = Ψ_e(e, H + 1, n). Theorems:

- (a) With s^(+i) the i-th descent step from s and c(s) = q₁₀((2e + 1)², q₁₅(e, H)) + q₉((2e + 1)², q₁₅(e, H) + H), Φ_k(s) = max_(i ≤ k) Φ₀(s^(+i)) and Ψ_k(s) = max_(i ≤ k) (Ψ₀(s^(+i)) + Σ_(j < i) c(s^(+j))).
- (b) Φ_k(s) and Ψ_k(s) are increasing in k.
- (c) D_pol and C_pol are primitive recursive.

Route. (a) Induction on k, unfolding the recursion at s⁺. (b) From (a), as c ≥ 0. (c) Each qᵢ is a composition of sums, products and powers; the descent step is iterated and the maxima are bounded (Mathlib `Primrec.nat_iterate`, `Primrec.nat_rec`).

*Needs:* Mathlib `Primrec`.

**Checks.**

- q₁(1, 1) = 3, q₂(1, 1) = 27·4 = 108, q₄(1, 1) = 4, q₆(1, 1) = 4.
- e = 0: Φ₀ = Φ_e, so D_pol(0, H, n) = (n + 1)(q₆(0, H + 1) + 1) = n + 1.
- s⁺ of (1, 1, 0) is (9, q₁₅(1, 1), 1).

(AAC26, FS/BuchiProblem.lean (the constants); P5/PVR/Corollaries6.lean, P5/PVR/DescendedBlowupData.lean.)

### 3.3 From the predicate S to radicals of polynomial values

*One-field statement.* Let f ∈ ℤ[X] be separable over ℚ, let H and n be natural numbers such that every coefficient of f has absolute value at most H, let F be a number field and B a real number. Suppose h(y) ≤ (1 + 1/(D_pol(deg f, H, n) + 1))·(rad_F(y) + B) for all y ∈ F with y ≠ 0, 1. Then (deg f − 1 − 1/(n+1))·h(x) ≤ N_f(x) + B + C_pol(deg f, H, n) for every x ∈ F with f(x) ≠ 0.

*Reduction.* Let C′ : ℕ² → ℕ satisfy S(d, 1/(t+1), C′(d, t)) for all d ≥ 1 and all t. Then P(C) holds with C(e, H, d, n) = C′(d, D_pol(e, H, n)) + C_pol(e, H, n).

Route. The reduction is complete: with δ = 1/(D_pol(deg f, H, n) + 1) and C′ ≥ 0, S(d, δ, C′) gives h(y) ≤ (1 + δ)(rad_F(y) + d_F + C′), so B = d_F + C′(d, D_pol(deg f, H, n)) is admissible in the one-field statement.

The one-field statement is the source's theorem, proved by the induction outlined below. Bounds (e, H) are those of 3.2, N_g is defined for g ∈ ℚ[X] by the formula of 3.1, r(g) is the number of complex roots of g that are not rational, and ε = 1/(n + 1).

- *The induction statement.* For k ≥ 0 and s = (e, H, n), let g ∈ ℚ[X] be separable with bounds (e, H) and r(g) ≤ k, and let F be a number field and B a real number with h(y) ≤ (1 + 1/(Φ_k(s) + 1))·(rad_F(y) + B) for all y ∈ F with y ≠ 0, 1. Then (deg g − 1 − ε)·h(x) ≤ N_g(x) + B + Ψ_k(s) for every x ∈ F with g(x) ≠ 0. The one-field statement is the case k = deg f and s = (deg f, H + 1, n), since r(f) ≤ deg f and f has the bounds (deg f, H + 1). The hypothesis at y = −1 gives B ≥ −log 2 by 1.3(b), which the steps below use.
- *All roots rational, r(g) = 0.* Then g = c·∏_(i ≤ m)(X − αᵢ) with distinct rational αᵢ and m ≤ e, and for m ≤ 1 the left side is ≤ 0. For m ≥ 2 let b₁, …, b_m be the coprime integers proportional to 1/∏_(j ≠ i)(αᵢ − α_j), all nonzero, so that Σᵢ bᵢ·αᵢ^l = 0 for 0 ≤ l ≤ m − 2. Put A = ∏(X − αᵢ)^max(bᵢ, 0), C = ∏(X − αᵢ)^max(−bᵢ, 0) and E = A − C. Then A and C are coprime, deg A = deg C, E ≠ 0, and deg E ≤ deg A + 1 − m, since A/C = exp(−Σ_(l ≥ 1) (Σᵢ bᵢαᵢ^l)/(l·X^l)) = 1 + O(X^(1−m)) at infinity. The bᵢ are at most q₁(e, H) in absolute value, and A, C and E have bounds (q₆(e, H), q₇(e, H)). If E(x) = 0, then h(x) ≤ q₃(q₆, q₇). Otherwise y = A(x)/C(x) lies in F ∖ {0, 1} and h(y) ≥ deg A·h(x) − q₃(q₆, q₇). A prime at which y or y − 1 = E(x)/C(x) is not a unit is a pole of x, a zero of g(x) or of E(x), or divides an integer n₀ ≤ q₇·(H·q₅(e, H))^e, the product of the denominators of E, of the X − αᵢ and of the cofactors g/(X − αᵢ). So rad_F(y) ≤ N_g(x) + deg E·h(x) + q₃(q₆, q₇) + log n₀, by 1.2 and the height comparison for E. As Φ₀(s) + 1 > (n + 1)(deg A + 1), the hypothesis holds with exponent 1 + ε/(deg A + 1), and with deg E ≤ deg A + 1 − m the two bounds give (m − 1 − ε)·h(x) ≤ N_g(x) + B + Ψ₀(s). Thus Φ₀ is the index this step needs, and Ψ₀ = q₈ collects the two height comparisons, the case E(x) = 0, log n₀ and log 2.
- *Descent, r(g) ≥ 1.* Write g = c·g₁·p, where g₁ is the product of X − l over the rational roots l of g and p ∈ ℚ[X], of degree r(g), carries the other roots. Let a be the product of X, of a linear polynomial with root p(l) for each rational root l, and of a polynomial whose roots are the critical values of p, the values of p at the roots of p′ (Tau Ceti `Polynomial.criticalValues`). Let g⁺ be a rational multiple of the squarefree part of a. The non-rational roots of g⁺ are critical values of p, at most deg p′ = r(g) − 1 of them, so r(g⁺) < r(g). Every critical value of p is a root of g⁺, and at a root z of p′ of multiplicity k, p − p(z) vanishes to order k + 1, so p′ divides g⁺∘p: g⁺∘p = p′·G for some G ∈ ℚ[X]. As the roots of g⁺ are simple, G vanishes to order exactly 1 at every root of g⁺∘p and nowhere else, so g⁺∘p divides a power of G. Every root of g is a root of g⁺∘p (the roots of p go to 0, a rational root l to p(l)), hence of G, so g divides G. Here deg p ≤ e, deg g⁺ ≤ 2e + 1 and deg G = deg p·(deg g⁺ − 1) + 1 ≤ (2e + 1)², and p, g⁺ and G have bounds ((2e + 1)², q₁₅(e, H)): these are the first two coordinates of s⁺.
- *Transfer to G and to g.* Put (e′, H′) = ((2e + 1)², q₁₅(e, H)). Since Φ_(k+1)(s) ≥ Φ_k(s⁺), the induction hypothesis applies to g⁺ at s⁺, with exponent 1/(e(n + 1) + 1) ≤ ε/deg p; this is what the third coordinate e(n + 1) of s⁺ ensures. Take y = p(x). If p′(x) = 0, then h(x) ≤ q₃(e′, e′H′). Otherwise h(p(x)) ≥ deg p·h(x) − q₃(e′, H′); a prime counted in N_(g⁺)(p(x)) is a pole of x, a zero of G(x), or a divisor of an integer of logarithm at most (e′ + 1)H′·((e′ + 1)H′ + 1)^(e′); and deg G − 1 = deg p·(deg g⁺ − 1). So G satisfies the conclusion with exponent ε and constant B + Ψ_k(s⁺) + q₁₀(e′, H′). Passing from G to its factor g costs q₉(e′, H′ + H), for the bounds (e′, H′ + H) of G and g: with G = g·u, N_G(x) ≤ N_g(x) + deg u·h(x) + q₃ at the bounds of u, by 1.2(b) and the height comparison for u, and a root x of u has h(x) at most that q₃. These two costs are the additive term of Ψ_(k+1).

The height comparison under a rational map is Mathlib `Height.logHeight_eval_le` and `Height.logHeight_eval_ge`, applied to the pair of forms Y^N·P(X/Y), Y^N·Q(X/Y) with N = max(deg P, deg Q) at (x, 1), the second through a Bézout relation between the two forms; the height of a root is bounded by Tau Ceti `Polynomial.rootMultiplicity_mul_logHeight₁_le`. The explicit values q₁, …, q₁₅ of the bounds named above are the source's computations.

*Needs:* 1.2, 1.3, 2.3, 3.1, 3.2; Mathlib `Height.logHeight_eval_le`, `Height.logHeight_eval_ge`; Tau Ceti `Polynomial.criticalValues`, `Polynomial.rootMultiplicity_mul_logHeight₁_le`.

**Checks.**

- deg f ≤ 1: the conclusion is 3.1(a), whatever B.
- f = X(X − 1), H = 1: P gives (1 − 1/(n+1))·h(x) ≤ rad_F(x) + d_F + C(2, 1, d, n), for n ≥ 1 an abc-type inequality with exponent 1 + 1/n; at n = 0 it reads 0 ≤ rad_F(x) + d_F + C.
- The constant passed to S is C′(d, D_pol(e, H, n)), at the index D_pol and not at n.
- The descent for f = X³ − 2: p = f, whose only critical value is p(0) = −2, so a = X·(X + 2) and g⁺ = X(X + 2) has no non-rational root. Then g⁺∘p = (X³ − 2)·X³ = p′·X(X³ − 2)/3, so G = X(X³ − 2)/3 is divisible by f and has degree 4 = 3·(2 − 1) + 1. The case of rational roots for g⁺ takes b = (1, −1) at the roots 0 and −2, A = X, C = X + 2 and E = −2, of degree 0 = 1 + 1 − 2, so the hypothesis is used at y = (x³ − 2)/x³.

(AAC26, P5/PVR/Corollaries6.lean (the one-field statement), P5/PVR/Corollaries12.lean (the reduction from S); the proof of the one-field statement in P5/PVR/DescendedBlowupData.lean (the induction), Corollaries9.lean and CNePolynomial.lean (all roots rational), Corollaries.lean (the descent), Corollaries11.lean (the passage through p), Factorial.lean (the passage to a factor), QualitativeNaturalAbcCondition.lean (the steps in qualitative form), Corollaries4.lean, ExplicitConstantsFormLamIdentity.lean.)

### Examples

For f = X³ − 2 (e = 3, H = 2) the reduction asks for S at the index D_pol(3, 2, n), and gives (2 − 1/(n+1))·h(x) ≤ N_f(x) + d_F + C′(d, D_pol(3, 2, n)) + C_pol(3, 2, n).

### Dependencies

Layers 1–2; Mathlib primitive recursion and heights of polynomial values; Tau Ceti critical values of polynomials and heights of roots.

## Layer 4: A Weierstrass equation over a discrete valuation ring

Throughout this layer, R is a discrete valuation ring whose fraction field K has 6 ≠ 0, v is the normalised valuation, and W is a Weierstrass equation over K with Δ ≠ 0.

### 4.1 The local invariants

- m = v(Δ) of a minimal model, Tau Ceti `WeierstrassCurve.localMinimalDiscriminantValuation`. It is the least v(Δ(W′)) over the models W′ of W.
- e = (v(Δ(W)) − m)/12, an integer.
- On a minimal model W′: α = v(c₄(W′)) and β = v(c₆(W′)), in ℕ ∪ {∞}.
- The tame exponent f is 0, 1 or 2 according as the minimal model W.minimal R has good, multiplicative or additive reduction.
- o = v(1728) and s = v(6).
- When c₄c₆ ≠ 0, γ = min(3α, 2β, m + o).

In Lean, `tameExponent R W` is f, read off Mathlib's predicates of good and multiplicative reduction on `W.minimal R`. It is defined for every discrete valuation ring R with fraction field K and every equation over K; the hypotheses 6 ≠ 0 and Δ ≠ 0 of this layer enter its theorems, not the definition.

Theorems:

- (a) α = v(c₄(W)) − 4e and β = v(c₆(W)) − 6e, so α and β do not depend on the minimal model.
- (b) f = 0 exactly when m = 0, and f = 1 exactly when m > 0 and α = 0. Also f ≤ m.
- (c) If the residue field of R is perfect, f = min(f_alg, 2) for the algorithmic Ogg exponent f_alg of EllipticCurves §4.4.
- (d) m, α, β and f are invariant under changes of variables over K, and a change with scaling u replaces e by e − v(u).
- (e) 0 ≤ o ≤ 6s.

Route. (a) Every model is u-scaled from W, so its discriminant differs by u⁻¹²; on a minimal model v(u) = e. (b) Tau Ceti `WeierstrassCurve.localMinimalDiscriminantValuation_eq_zero_iff`; multiplicative reduction is v(Δ) > 0 with v(c₄) = 0 (Mathlib `WeierstrassCurve.HasMultiplicativeReduction`). For f ≤ m it suffices that m = 1 excludes additive reduction, which needs no perfect residue field. Let a minimal integral model have v(Δ) = 1 and v(c₄) > 0. Then c₄³ − c₆² = 1728Δ gives v(1728) ≥ 1, since otherwise v(c₆²) = 1 would be odd. In residue characteristic 3, c₄ = b₂² − 24b₄ gives v(b₂) > 0, and every term of Δ = −b₂²b₈ − 8b₄³ − 27b₆² + 9b₂b₄b₆ other than 8b₄³ has valuation at least 2, so v(Δ) is 0 or at least 2. In residue characteristic 2, c₄ = b₂² − 24b₄ and b₂ = a₁² + 4a₂ give v(a₁) > 0; then v(a₃) > 0, since otherwise v(Δ) = v(27b₆²) = 0; and then all four terms have valuation at least 4. (c) Tau Ceti `WeierstrassCurve.algorithmicOggExponent_eq_zero_iff`, `WeierstrassCurve.algorithmicOggExponent_eq_one_iff`, `WeierstrassCurve.two_le_algorithmicOggExponent_iff`. (d) Minimal models of C • W are minimal models of W. (e) 27·1728 = 6⁶.

*Needs:* EllipticCurves §4.1; Mathlib `WeierstrassCurve.IsMinimal`, `WeierstrassCurve.minimal`, `WeierstrassCurve.HasGoodReduction`, `WeierstrassCurve.HasMultiplicativeReduction`, `WeierstrassCurve.HasAdditiveReduction`; Tau Ceti `WeierstrassCurve.localMinimalDiscriminantValuation`; for (c) only, EllipticCurves §4.4 and Tau Ceti `WeierstrassCurve.algorithmicOggExponent`.

**Checks.**

- [0, −1, 1, −10, −20] over ℤ_(11): m = 5, α = β = 0 and f = 1. Over ℤ_(2): m = 0, α = 4, β = 3, s = 1, o = 6 and f = 0.
- y² = x³ − x over ℤ_(2): m = 6, α = v₂(48) = 4, β = ∞ and f = 2.
- In residue characteristic ≥ 5, s = o = 0.

(AAC26, P5/MD/WeierstrassCurveHeightOneSpectrum.lean, P5/MD/HWMinDiscOrd.lean, P5/MD/IsModelAtDivAt.lean.)

### 4.2 The ultrametric identities

If c₄c₆ ≠ 0, then x − 1 = c₆²/(1728Δ), v(x) = 3α − m − o and v(x − 1) = 2β − m − o, and the least of 3α, 2β and m + o is attained at least twice.

Route. x − 1 = (c₄³ − 1728Δ)/(1728Δ) = c₆²/(1728Δ). Compute on a minimal model, since x is invariant. Then apply the ultrametric inequality to c₄³ − c₆² − 1728Δ = 0.

*Needs:* 4.1.

**Checks.**

- [0, −1, 1, −10, −20] at 2: 3α = 12, 2β = 6, m + o = 6, so the minimum 6 is attained twice; v₂(x) = 6 and v₂(x − 1) = 0.
- At 3: 3α = 2β = 0 and m + o = 3.
- At 11: 3α = 2β = 0 and m + o = 5; v₁₁(x) = −5.

(AAC26, P5/MD/WeierstrassCurveHeightOneSpectrum.lean (the invariants); P5/MD/JInvHxdef.lean (the valuations of x and x − 1).)

### 4.3 A minimal model is not divisible

Let W′ be a minimal model of W and t ≥ 0 an integer with v(c₄(W′)) ≥ 4t and v(c₆(W′)) ≥ 6t. Then t ≤ s. In particular min(⌊α/4⌋, ⌊β/6⌋) ≤ s, and α < 4 or β < 6 when v(6) = 0.

Route (the source's). Let ϖ be a uniformizer and suppose t > s. The equation y² = x³ − 27(c₄(W′)/ϖ^(4t))x − 54(c₆(W′)/ϖ^(6t)) is obtained from W′ by a change of variables over K with scaling u = ϖ^t/6, so it is a model of W. Its coefficients lie in R because v(c₄(W′)) ≥ 4t and v(c₆(W′)) ≥ 6t, and its discriminant 6¹²·Δ(W′)/ϖ^(12t) has valuation m + 12s − 12t < m, against the minimality of W′. The same argument over a Dedekind domain is Tau Ceti `WeierstrassCurve.IsGlobalMinimal.dvd_six_of_pow_dvd`, whose hypothesis is minimality at the localisations at the height-one primes; for R itself it applies once minimality over R is passed to the localisation of R at its maximal ideal.

*Needs:* 4.1; Mathlib `WeierstrassCurve.IsMinimal`, `WeierstrassCurve.variableChange_Δ`.

**Checks.**

- y² = x³ − x over ℤ_(2): α = 4, β = ∞, t = 1 ≤ s = 1.
- Over ℤ_(5), y² = x³ + 5⁵ is minimal (v₅(Δ) = 10), with α = ∞ and β = v₅(−864·5⁵) = 5, so t = 0.
- Non-example: y² = x³ − 625x over ℤ_(5) has v(c₄) = 4, v(c₆) = ∞ and t = 1 > s = 0. So it is not minimal: indeed it is y² = x³ − x scaled by u = 5.

(AAC26, P5/MD/HWMinDiscOrd.lean.)

### 4.4 The local inequality

Let c₄c₆ ≠ 0, and let b = 1 if x or x − 1 is not a unit of R, b = 0 otherwise. Then γ + b ≤ α + β + f + 4s.

Route (ours; the source closes the case analysis by a decision procedure). Put t = min(⌊α/4⌋, ⌊β/6⌋), so t ≤ s by 4.3.

- f = 2: failure needs min(3α, 2β) ≥ α + β + 2 + 4s, hence α ≥ 8s + 4 and β ≥ 12s + 6, so t ≥ 2s + 1 > s.
- f = 1: α = 0 by 4.1(b), so γ = 0 and γ + b ≤ 1.
- f = 0: m = 0 and γ ≤ o ≤ 6s by 4.1(e). If s ≥ 1, then α + β ≥ 5γ/6 forces γ > 18s for failure, which is impossible. If s = 0, then o = γ = 0, and failure needs α = β = 0 and b = 1; but then v(x) = v(x − 1) = 0 by 4.2, so b = 0.

*Needs:* 4.1–4.3.

**Checks.**

- [0, −1, 1, −10, −20]: at 2, 7 ≤ 11 (γ = 6, b = 1, α = 4, β = 3, s = 1); at 3, 1 ≤ 4; at 11, 1 ≤ 1 with equality (m = 5, f = 1).
- The term 4s is needed: [0, −1, 1, −10, −20] at 3 has γ + b = 1 and α + β + f = 0. So has y² + xy + y = x³ − x² (c₄ = −15, c₆ = −297, Δ = −53) at 2.
- Equality at a multiplicative prime with α = 0 and b = 1, as at 11 above.

(AAC26, P5/MD/IsModelAtDivAt.lean.)

### 4.5 Ultrametric bounds

If c₄c₆ ≠ 0:

- (i) m + o ≤ max(0, −v(x)) + γ;
- (ii) 3α ≤ max(0, v(x)) + γ;
- (iii) 2β ≤ max(0, v(x − 1)) + γ.

Route. By 4.2, γ equals at least two of 3α, 2β and m + o. If γ ≠ m + o, then γ = 3α and v(x) = γ − (m + o) < 0, which gives (i); (ii) and (iii) are the same argument, with v(x) = 3α − γ, respectively v(x − 1) = 2β − γ.

*Needs:* 4.2.

**Checks.**

- [0, −1, 1, −10, −20]: (i) holds with equality at 2 (0 + 6 ≤ 0 + 6) and at 11 (5 ≤ 5).
- At 2, (ii) reads 12 ≤ 6 + 6, with equality.
- At 3, (iii) reads 0 ≤ 0 + 0.

(AAC26, P5/MD/JInvHxdef.lean, P5/MD/WeierstrassCurveHeightOneSpectrum.lean.)

### 4.6 The cases j = 0 and j = 1728

If c₄ = 0 or c₆ = 0, then m ≤ 5f + 12s.

Route. If m = 0 there is nothing to prove. If m > 0, then f = 2. If c₄ = 0, every model has c₄ = 0. If c₆ = 0, then 1728Δ′ = c₄′³ on a minimal model, and α = 0 would give m = 0. For a model with small discriminant:

- If c₄ = 0, W is isomorphic over K to y² = x³ + a₆ with a₆ = −54c₆ ≠ 0. Scaling by a power of a uniformizer gives 0 ≤ v(a₆) ≤ 5 and Δ = −432a₆², of valuation at most 10 + 12s.
- If c₆ = 0, W is isomorphic to y² = x³ + a₄x with 0 ≤ v(a₄) ≤ 3 and Δ = −64a₄³, of valuation at most 9 + 12s.

Both 432 and 64 divide 6¹².

*Needs:* 4.1.

**Checks.**

- y² = x³ + 5⁵ over ℤ_(5): m = 10 = 5·2 + 0, with equality.
- y² = x³ − x over ℤ_(2): m = 6 ≤ 22.
- y² = x³ + 1 over ℤ_(3): m = 3 ≤ 22; over ℤ_(2): m = 4 ≤ 22.

(AAC26, P5/MD/HeightOneSpectrumLog.lean.)

### Examples

The curve [0, −1, 1, −10, −20] (c₄ = 496, c₆ = 20008, Δ = −11⁵) runs through 4.1–4.5 at 2, 3 and 11. The curve y² = x³ + 5⁵ attains 4.6 at 5.

### Dependencies

Mathlib minimal models and reduction types over a discrete valuation ring; EllipticCurves §§4.1, 4.4; Tau Ceti local minimal discriminants and the algorithmic Ogg exponent.

## Layer 5: Weighted sums over a number field

Throughout, W is a Weierstrass equation over F with Δ ≠ 0. The invariants of Layer 4 at v are those over 𝒪_(v), written m_v, f_v, α_v, β_v, γ_v, o_v and s_v.

### 5.1 The global invariants

- δ(W) = (1/d)·log N(𝔇), where 𝔇 is the minimal discriminant ideal (Tau Ceti `WeierstrassCurve.minimalDiscriminantIdeal`), so δ(W) = (1/d)·Σ_v m_v·log N(v).
- The tame conductor is 𝔣(W) = ∏_v v^(f_v), and φ(W) = (1/d)·log N(𝔣(W)).
- When c₄c₆ ≠ 0: ᾱ(W), β̄(W), γ̄(W) = (1/d)·Σ_v (α_v, β_v, γ_v)·log N(v), finite sums.
- n(W) = δ(W) + h_∞(j).

In Lean, `logMinimalDiscriminant W` is δ(W). `tameConductor O W` is 𝔣(W) for an equation over the fraction field of any Dedekind domain O: the product over the height-one primes v of O of v^(f_v), with f_v the tame exponent over the localisation at v, in the shape of Tau Ceti's algorithmic conductor. `logTameConductor W` is φ(W), the case O = 𝒪_F.

Theorems:

- (a) δ, φ and n are invariant under changes of variables over F.
- (b) 𝔣(W) divides the algorithmic conductor (which divides the minimal discriminant ideal by Tau Ceti `WeierstrassCurve.algorithmicConductor_dvd_minimalDiscriminantIdeal`).
- (c) Over ℚ, for W globally minimal over ℤ (Tau Ceti `WeierstrassCurve.IsGlobalMinimal`), δ(W) = log abs(Δ), 𝔣(W) = (T(c₄, Δ)) and φ(W) = log T(c₄, Δ).

Route. (a) 4.1(d), and j is invariant. (b) f_v ≤ f_alg,v by 4.1(c), as the residue fields of 𝒪_F are finite, hence perfect. (c) On a globally minimal W, m_p = ord_p Δ; f_p = 1 at p ∣ Δ with p ∤ c₄ and f_p = 2 at p ∣ Δ with p ∣ c₄, by 4.1(b).

*Needs:* 4.1; for (c), the divisor T of the Conventions (8.1); EllipticCurves Layer 4.5a, and for (b) EllipticCurves §4.4; Tau Ceti `WeierstrassCurve.minimalDiscriminantIdeal`, `WeierstrassCurve.algorithmicConductor`, `WeierstrassCurve.IsGlobalMinimal`.

**Checks.**

- [0, −1, 1, −10, −20] over ℚ: δ = 5·log 11, φ = log 11, j = −122023936/161051 and n(W) = 5·log 11 + log(122023936/161051) = log 122023936.
- y² = x³ − x over ℚ: δ = 6·log 2 and φ = log 4.
- In (b) the tame conductor of y² = x³ − x is 4 and the algorithmic conductor 32.

(AAC26, P5/MD/WeierstrassCurveHeightOneSpectrum.lean; P5/MD/TwoCubic.lean (δ and φ over ℚ).)

### 5.2 The summed local inequality

- (a) If c₄c₆ ≠ 0, then rad_F(x) + γ̄(W) ≤ ᾱ(W) + β̄(W) + φ(W) + 4·log 6.
- (b) If c₄c₆ = 0, then δ(W) ≤ 5φ(W) + 12·log 6.

Route. Weight 4.4 and 4.6 by log N(v)/d and sum. Σ_v b_v·log N(v)/d = rad_F(x) by definition, and Σ_v s_v·log N(v)/d = log 6 by 1.2(a).

*Needs:* 1.2, 1.3, 4.4, 4.6, 5.1.

**Checks.**

- [0, −1, 1, −10, −20]: x = −2⁶·31³/(3³·11⁵) and x − 1 = −41²·61²/(3³·11⁵), so rad_ℚ(x) = log(2·3·11·31·41·61). (a) reads log 5117046 + 6·log 2 ≈ 19.61 ≤ (4·log 2 + log 31) + (3·log 2 + log 41 + log 61) + log 11 + 4·log 6 ≈ 25.68. At 31, 41 and 61 the local inequality is an equality.
- y² = x³ − x: (b) reads 6·log 2 ≤ 10·log 2 + 12·log 6.
- y² = x³ + 5⁵ (Δ = −2⁴·3³·5¹⁰): δ ≈ 22.16 ≤ 5·φ + 12·log 6 ≈ 55.51, with φ = log(4·9·25).

(AAC26, P5/MD/HeightOneSpectrumLog.lean.)

### 5.3 Global ultrametric consequences

Let c₄c₆ ≠ 0 and H = h(x) + γ̄(W). Then:

- δ(W) + log 1728 ≤ h_fin(x) + γ̄(W), hence δ(W) ≤ H;
- 3ᾱ(W) ≤ H and 2β̄(W) ≤ H + log 2;
- h(j) − log 1728 ≤ h(x);
- n(W) ≤ H.

For every W with Δ ≠ 0, h_fin(j) ≤ δ(W), hence h(j) ≤ n(W) and δ(W) ≤ n(W).

Route. Sum 4.5 with weights log N(v)/d. 1.2(a) gives Σ_v o_v·log N(v) = d·log 1728. 1.2(b) bounds the terms in v(x) and v(x − 1) by h(1/x) = h(x) and h(1/(x − 1)) = h(x − 1) ≤ h(x) + log 2. Further, h_∞(j) = h_∞(1728x) ≤ log 1728 + h_∞(x) by 1.1(b), which with the first bound gives n(W) ≤ H. Finally ord_v j = 3α_v − m_v on a minimal model, so max(0, −ord_v j) ≤ m_v. The bound h_fin(j) ≤ δ(W) is ours; the source states δ(W) ≤ H, 3ᾱ ≤ H, 2β̄ ≤ H + log 2 and n(W) ≤ H separately.

*Needs:* 1.1, 1.2, 4.5, 5.1.

**Checks.**

- [0, −1, 1, −10, −20]: h_fin(j) = 5·log 11 = δ and h(j) = n(W) = log 122023936 ≈ 18.62.
- The same curve: x = −1906624/4348377 in lowest terms, so h(x) = log 4348377 ≈ 15.29, and γ̄ = 6·log 2. So H ≈ 19.45 ≥ n(W).
- j = 1728 (y² = x³ − x): h_fin(j) = 0 ≤ δ.

(AAC26, P5/MD/JInvHxdef.lean, P5/MD/TwoCubic.lean.)

### Examples

For [0, −1, 1, −10, −20] over ℚ: δ ≈ 11.99, φ ≈ 2.40 and n(W) = h(j) ≈ 18.62.

### Dependencies

Layers 1 and 4; EllipticCurves §4.4 and Layer 4.5a; Tau Ceti minimal discriminant ideals and the algorithmic conductor.

## Layer 6: Szpiro-type bounds over number fields

### 6.1 The core inequality

Let 0 < ε < 1/5, let W be a Weierstrass equation with Δ ≠ 0 over a number field F, and let B′ ≥ −(1 + ε)·log 2 be such that, if c₄c₆ ≠ 0, h(x) ≤ (1 + ε)·rad_F(x) + B′. Then

((1 − 5ε)/6)·n(W) ≤ (1 + ε)·(φ(W) + 8) + B′,

and the same holds for δ(W) and h(j) in place of n(W).

Route.

- Case c₄c₆ ≠ 0. With H as in 5.3 and γ̄ ≥ 0: H ≤ (1 + ε)(rad_F(x) + γ̄) + B′ ≤ (1 + ε)(ᾱ + β̄ + φ + 4·log 6) + B′ by 5.2(a). By 5.3 this is ≤ (1 + ε)(5H/6 + (log 2)/2 + 4·log 6 + φ) + B′. So ((1 − 5ε)/6)·H ≤ (1 + ε)(φ + 8) + B′, since (log 2)/2 + 4·log 6 < 7.52. Conclude with n(W) ≤ H.
- Case c₄c₆ = 0. j ∈ {0, 1728}, so h_∞(j) ≤ log 1728, and by 5.2(b), ((1 − 5ε)/6)·n(W) ≤ (1 + ε)·φ + (12·log 6 + log 1728)/6 ≤ (1 + ε)·φ + 4.83. This is at most (1 + ε)(φ + 8 − log 2).
- δ(W), h(j) ≤ n(W) by 5.3.

The source proves the bound for max(δ(W), h(j) − log 1728) with 8, and for n(W) with 9. The bound for n(W) with 8, and the passage through h(j) ≤ n(W), are ours.

*Needs:* 5.1–5.3.

**Checks.**

- [0, −1, 1, −10, −20] with ε = 1/100 and B′ = 0, admissible since h(x) ≈ 15.29 ≤ rad_ℚ(x) ≈ 15.45: (0.95/6)·18.62 ≈ 2.95 ≤ 1.01·(log 11 + 8) ≈ 10.50.
- The constant: (log 2)/2 + 4·log 6 = 7.5136 < 8. In the case c₄c₆ = 0, 4.826 ≤ 7.307.
- Non-example: at ε = 1/5 the left side vanishes, and the statement says nothing.

(AAC26, P5/MD/TwoCubic.lean, P5/MD/WeierstrassCurveHeightOneSpectrum.lean.)

### 6.2 Slope 6 + 1/(m+1) under S

Let d ≥ 1, m ∈ ℕ and C ≥ 0 be real, and suppose S(d, 1/(36m + 41), C). Then for every number field F of degree d and every W over F with Δ ≠ 0, each of δ(W), h(j) and n(W) is at most

(6 + 1/(m+1))·(φ(W) + d_F) + 7C + 56.

In particular, if C : ℕ² → ℕ satisfies S(d, 1/(t+1), C(d, t)) for all d ≥ 1 and all t, each is at most (6 + 1/(m+1))·(φ(W) + d_F) + 7·C(d, 36m + 40) + 72, the form of the bounds in the source's statement files.

Route. 6.1 with ε = 1/(36m + 41) and B′ = (1 + ε)·d_F + C ≥ 0. Then 6(1 + ε)/(1 − 5ε) = 6 + 1/(m+1) ≤ 7, and 6/(1 − 5ε) = (36m + 41)/(6m + 6) ≤ 7. So the constant is ≤ 8·7 + 7C. For δ(W) the constant 7C + 56 is the source's: its computation bounds max(δ(W), h(j) − log 1728) by the same right side, and its statement files round the resulting bounds up to the constant 72, using log 1728 < 8. The constant 7C + 56 for h(j) and for n(W) is this roadmap's; it comes from the bound of 6.1 for n(W) with the constant 8, where the source has 9.

In Lean: `szpiro_of_abcBoundOfDegree`, the three bounds for a number field F of degree d and an elliptic W over F, under `AbcBoundOfDegree d (1/(36m + 41)) C` with C ≥ 0.

*Needs:* 2.3, 6.1.

**Checks.**

- m = 0: ε = 1/41 and slope 7.
- [0, −1, 1, −10, −20] over ℚ, m = 0: 18.62 ≤ 7·log 11 + 7C + 56 = 72.79 + 7C for every C ≥ 0.
- The arithmetic: ε = 1/(36m + 41) gives 1 + ε = (36m + 42)/(36m + 41) and 1 − 5ε = (36m + 36)/(36m + 41).

(AAC26, ST/SzpiroConjecture.lean (the bound for δ(W) with the constant 72), ST/SzpiroConjectureSharp.lean (the three bounds with the constant 72, at C = C₂); P5/SA/KeyNumberField.lean, P5/SA/CorollariesCondition.lean; P5/AS/SzpiroIndex.lean.)

### 6.3 Slope 6 + 1/(m+1) under N, and good reduction outside a finite set

- (a) Let A ≥ 0 be real with N(d, 1/(36m + 41), A). Then each of δ(W), h(j) and n(W) is at most (6 + 1/(m+1))·φ(W) + 7(A + 8)(1 + D_F). In particular, if A : ℕ² → ℕ satisfies N(d, 1/(t+1), A(d, t)) for all d and t, each is at most (6 + 1/(m+1))·φ(W) + 7(A(d, 36m + 40) + 12)·(1 + D_F).
- (b) Under N(d, 1/41, A) with A ≥ 0, if W has good reduction at every v outside a finite set Σ of finite primes, then h(j) ≤ (14/d)·Σ_(v ∈ Σ) log N(v) + 7(A + 8)(1 + D_F).

Route (ours). (a) 6.1 with B′ = A(1 + D_F) ≥ 0, and 56 ≤ 56(1 + D_F). (b) f_v ≤ 2, and f_v = 0 where m_v = 0 (4.1(b)), so φ(W) ≤ (2/d)·Σ_(v ∈ Σ) log N(v); then (a) at m = 0. The source states the particular form of (a), and (b) with the constant 7(A(d, 40) + 12)(1 + D_F); the constant 7(A + 8) for a real A is this roadmap's.

*Needs:* 2.3, 4.1, 6.1.

**Checks.**

- F = ℚ, D_F = 0: (a) reads n(W) ≤ (6 + 1/(m+1))·φ + 7A + 56.
- (b) for [0, −1, 1, −10, −20] with Σ = {11}: 18.62 ≤ 14·log 11 + 7A + 56.
- Without "good reduction" (m_v = 0) outside Σ, φ is not bounded by the primes of Σ.

(AAC26, P5/SA/CorollariesCondition.lean; P5/AS/SzpiroIndex.lean.)

### 6.4 The bounds with the named constants, and computability

- (a) With C = C₅ the bound of 6.2 is 7·T_(100(d+1))(d + 36m + 40) + 72. With C = C₂ it is 7·2^2^(((d+3)!)^160·(36m + 42)²) + 72. With A = A₅ the bound of 6.3(a) has the constant 7·(T₂(2500·2^d·(36m + 42)) + 12).
- (b) (d, m) ↦ 7·C₅(d, 36m + 40) + 72 is primitive recursive. If C : ℕ² → ℕ is computable (Mathlib `Computable₂`), so is (d, m) ↦ 7·C(d, 36m + 40) + 72.

Route. Substitution into 6.2 and 6.3(a); 2.1(c) and the closure of `Primrec₂` and `Computable₂` under composition.

*Needs:* 2.1, 6.2, 6.3.

**Checks.**

- C₂(d, 36m + 40) has M₂ = ((d+3)!)^160·(36m + 42)².
- A₅(1, 40) = T₂(2500·2·42) = T₂(210000).
- C₅(1, 40) = T₂₀₀(41).

(AAC26, ST/SzpiroConjecture.lean, ST/SzpiroConjectureSharp.lean; P5/SA/ComputableSzpiroIndex.lean; P5/SzpiroConjecture/ExplicitConstants/IntegerConstant.lean, SzpiroConjectureConstantComputable.lean.)

### Examples

A proof of S(d, 1/(t+1), C₂(d, t)) for all d and t gives, for every elliptic curve over a number field of degree d, h(j) ≤ (6 + 1/(m+1))·(φ + d_F) + 7·2^2^(((d+3)!)^160·(36m + 42)²) + 72.

### Dependencies

Layers 2, 4 and 5.

## Layer 7: The covolume of the period lattice and the Faltings height

### 7.1 A lower bound for the covolume

For an elliptic Weierstrass equation W over ℂ,

covol(periodLattice W) ≥ max(abs(c₄)³, abs(c₆)²)^(−1/6).

Route. By EllipticCurvePeriodsAndModularParametrizations §1.7, covol(periodLattice W) = 2·∫_ℂ abs(4z³ + b₂z² + 2b₄z + b₆)⁻¹ dλ(z), with the integrand integrable. With w = z + b₂/12 the cubic is 4w³ − (c₄/12)w − c₆/216. Put S = max(abs(c₄)³, abs(c₆)²) > 0 and R = S^(1/6). On the disc abs(w) < R the cubic has modulus ≤ 4R³ + R³/12 + R³/216 ≤ 5R³. So the integral over the disc is ≥ πR²/(5R³), and 2π/5 ≥ 1. The source states the lower bound for the area integral, and the equality of the area integral with the area abs(Im(ω₁·conj ω₂)) of a period pair with g₂ = c₄/12 and g₃ = c₆/216. The statement for Tau Ceti's `WeierstrassCurve.periodLattice` is this roadmap's.

In Lean: `covolume_periodLattice_ge`, for Tau Ceti's period lattice and Mathlib's covolume for the Lebesgue measure on ℂ. The identity of §1.7 is about the lattice of EllipticCurvePeriodsAndModularParametrizations §1.1, the lattice of a period pair L with g₂(L) = c₄/12 and g₃(L) = c₆/216; Tau Ceti `WeierstrassCurve.periodLattice_eq_iff_g₂_eq_and_g₃_eq` says that Tau Ceti's period lattice is the lattice of that L, so the two lattices are equal.

*Needs:* EllipticCurvePeriodsAndModularParametrizations §§1.1, 1.7; Tau Ceti `WeierstrassCurve.periodLattice`, `WeierstrassCurve.periodLattice_eq_iff_g₂_eq_and_g₃_eq`; Mathlib `ZLattice.covolume`.

**Checks.**

- y² = x³ − x: covol = ϖ² ≈ 6.8752, where ϖ ≈ 2.62206 is the least real period, against the bound 48^(−1/2) ≈ 0.144.
- [0, −1, 1, −10, −20]: covol ≈ 1.8515 against max(496³, 20008²)^(−1/6) ≈ 0.0368.
- Scaling: W ↦ C • W multiplies covol by abs(u)² and the bound by abs(u)², so both sides scale alike.

(AAC26, P5/MD/TwoCubic.lean (the lower bound for the area integral, and its equality with the area of a period pair); P10/MD/NotLtLeAntisymm.lean, P10/MD/ClosedBallIndicator.lean, P10/MD/HComp.lean.)

### 7.2 The Faltings height and n(W)

For every Weierstrass equation W with Δ ≠ 0 over a number field F, 12·h_Fal(E/F) ≤ n(W) + log 1729.

Route. By EllipticCurvePeriodsAndModularParametrizations §5.2, 12·h_Fal(E/F) = δ(W) − (1/d)·Σ_σ log(abs(σΔ)·covol(Λ_σ(W))⁶). By 7.1, abs(σΔ)·covol⁶ ≥ abs(σΔ)/S_σ. Moreover S_σ/abs(σΔ) = max(abs(σj), abs(σj − 1728)) ≤ 1729·max(1, abs(σj)), since c₆²/Δ = j − 1728. The source states the same bound for its height built from the area integral in place of the covolume. The statement for the Faltings height of ArakelovGeometryAndAbelianHeights §3.1, through the lattice expression of EllipticCurvePeriodsAndModularParametrizations §5.2, is this roadmap's.

*Needs:* 5.1, 7.1; EllipticCurvePeriodsAndModularParametrizations §5.2; ArakelovGeometryAndAbelianHeights §3.1.

**Checks.**

- [0, −1, 1, −10, −20]: h_Fal ≈ −0.3080, so 12·h_Fal ≈ −3.70 ≤ 18.62 + 7.46.
- j = 1728: max(abs(σj), abs(σj − 1728)) = 1728 ≤ 1729·1728.
- Non-minimal equations: the lattice expression is invariant under changes of variables (EllipticCurvePeriodsAndModularParametrizations §5.2), and so is n(W) (5.1(a)).

(AAC26, P5/MD/TwoCubic.lean (the bound for the height built from the area integral); ST/SzpiroConjectureSharp.lean (the period area and the height built from it over ℤ).)

### 7.3 Slope 1/2 + 1/(m+1) for the Faltings height

- (a) If S(d, 1/(3m + 8), C) with C ≥ 0, then h_Fal(E/F) ≤ (1/2 + 1/(m+1))·(φ(W) + d_F) + (4/3)·C + 13. In particular, under S(d, 1/(t+1), C(d, t)) for all d and t, h_Fal(E/F) ≤ (1/2 + 1/(m+1))·(φ(W) + d_F) + 2·C(d, 3m + 7) + 15.
- (b) If N(d, 1/(3m + 8), A) with A ≥ 0, then h_Fal(E/F) ≤ (1/2 + 1/(m+1))·φ(W) + 2(A + 7)(1 + D_F). In particular h_Fal(E/F) ≤ (1/2 + 1/(m+1))·φ(W) + 2·(A(d, 3m + 7) + 12)·(1 + D_F).

Route (ours). 7.2 and 6.1 with ε = 1/(3m + 8): (1 + ε)/(2(1 − 5ε)) = 1/2 + 1/(m+1) ≤ 3/2 and 1/(2(1 − 5ε)) = (3m + 8)/(6m + 6) ≤ 4/3. The constant is then 8·(3/2) + (log 1729)/12 < 12.63. The source states the particular forms of (a) and (b) for its height built from the area integral. The constants (4/3)·C + 13 and 2(A + 7), and the statements for the Faltings height, are this roadmap's.

*Needs:* 6.1, 7.2.

**Checks.**

- m = 0: ε = 1/8 and slope 3/2.
- m → ∞: slope → 1/2.
- The arithmetic at m = 1: ε = 1/11, (12/11)/(2·6/11) = 1 = 1/2 + 1/2.

(AAC26, ST/SzpiroConjectureSharp.lean (the area integral and the height built from it over ℤ); P5/AS/SzpiroIndex.lean; P5/SA/CorollariesCondition.lean.)

### Examples

Under S(d, 1/(t+1), C₂(d, t)), every elliptic curve over a number field of degree d with good reduction outside Σ has h_Fal(E/F) ≤ (3/2)·((2/d)·Σ_(v ∈ Σ) log N(v) + d_F) + 2·C₂(d, 7) + 15 (m = 0).

### Dependencies

Layers 5 and 6; EllipticCurvePeriodsAndModularParametrizations §§1.1, 1.7, 5.2; ArakelovGeometryAndAbelianHeights §3.1.

## Layer 8: Minimal pairs and modified Szpiro over ℚ

### 8.1 The divisor T(x, k)

For integers x and k ≠ 0, T(x, k) = ∏_(p ∣ k) p^(1 + [p ∣ x]). Theorems:

- (a) T(x, k) divides rad(k)² and is divisible by rad(k).
- (b) T(x, kk′) divides T(x, k)·T(x, k′).
- (c) If rad(k) divides rad(k′) and every prime dividing both x and k divides x′, then T(x, k) divides T(x′, k′).
- (d) T(x, 1728) divides 36.

For a globally minimal W over ℤ, T(W) = T(c₄, Δ), the norm of the tame conductor (5.1(c)).

In Lean, `tameDivisor x k` is T(x, k), the product over the prime factors p of abs(k) of p or p² according as p does not or does divide x; at k = 0 the product is empty and the value 1 is used by no statement.

Route. Prime by prime.

*Needs:* Mathlib `UniqueFactorizationMonoid.radical`.

**Checks.**

- T(496, −1728·11⁵) = 4·3·11 = 132.
- T(48, 64) = 4 and T(0, k) = rad(k)².
- T(1, k) = rad(k).

(AAC26, P10/MD/WeierstrassCurveHeightOneSpectrum.lean (the divisor T(W)); P10/SzpiroConjecture/LSeriesBounds/SizeRoot.lean.)

### 8.2 x³ − y² on minimal pairs

A minimal pair is a pair of integers (x, y) with no prime p such that p⁴ ∣ x and p⁶ ∣ y. This is the minimal-pair condition of EllipticCurves Layer 8, which Tau Ceti `WeierstrassCurve.IsMinimalPairNF` imposes on (a₄, a₆) of a short equation.

- (a) For a minimal pair with xy ≠ 0 and x³ ≠ y², and g = gcd(x³, y²), the integer g·rad((x³/g)(y²/g)((x³ − y²)/g)) divides abs(x)·abs(y)·T(x, x³ − y²).
- (b) If Q(ε, K) with 0 < ε < 1/5 and K ≥ 1, every minimal pair with x³ ≠ y² satisfies M^((1−5ε)/6) ≤ K·T(x, x³ − y²)^(1+ε), where M = max(abs(x)³, y², abs(x³ − y²)).

Route (ours for (a); the source's proof is not restated). (a) Prime by prime, with a = ord_p x and b = ord_p y, the claim is min(3a, 2b) + [p divides the reduced product] ≤ a + b + ord_p T.

- If a = b = 0, p divides the reduced product exactly when p divides x³ − y², exactly when ord_p T ≥ 1.
- If exactly one of a and b is positive, the left side is 1.
- If both are positive, ord_p T = 2, and min(3a, 2b) ≥ a + b + 2 would force a ≥ 4 and b ≥ 6.

(b) If x = 0, then ord_p y ≤ 5 for all p and M = y² ≤ T⁵. If y = 0, then ord_p x ≤ 3 and M = abs(x)³ ≤ T⁵. In both cases use 5(1 − 5ε)/6 ≤ 1 + ε. Otherwise apply 2.2(c) to x³ + (−y²) = x³ − y²: by (a), M ≤ K·(abs(x)·abs(y)·T)^(1+ε), and (abs(x)·abs(y))⁶ ≤ M⁵.

*Needs:* 2.2, 8.1; EllipticCurves Layer 8; Tau Ceti `WeierstrassCurve.IsMinimalPairNF`.

**Checks.**

- (x, y) = (496, 20008): g = 2⁶, g·rad(…) = 327490944, and abs(x)·abs(y)·T = 1309963776, four times that.
- (x, y) = (3, 0): T(3, 27) = 9, M = 27 ≤ T⁵.
- Non-example: (80, 704) = (2⁴·5, 2⁶·11) is not a minimal pair. Here x³ − y² = 2¹⁴, g = 2¹², the reduced triple is 125, 121, 4, and g·rad = 450560 does not divide abs(x)·abs(y)·T = 56320·4 = 225280.

(AAC26, P10/MD/WeierstrassCurveHeightOneSpectrum.lean.)

### 8.3 Modified Szpiro over ℚ in terms of T(W)

For 0 < ε < 1/5, K > 0 and N ≥ 1 put B(ε, K, N) = 6·(K·(36N)^(1+ε))^(1/(2(1−5ε))), increasing in N. Let W be globally minimal over ℤ with Δ ≠ 0.

- (a) If Q(ε, K) with 0 < ε < 1/5 and K ≥ 1, then max(abs(c₄)³, c₆², 1728·abs(Δ)) ≤ B(ε, K, N)¹² for every positive integer N divisible by T(W).
- (b) If K : ℕ → ℕ satisfies Q(1/(t+1), K(t)) for every t, then for every m, max(abs(c₄)³, c₆², abs(Δ)) ≤ 6¹²·36⁷·max(K(36m + 40), 1)⁷·T(W)^(6 + 1/(m+1)).

Route. (a) Let u be the largest integer with u⁴ ∣ c₄ and u⁶ ∣ c₆; u ∣ 6 by Tau Ceti `WeierstrassCurve.IsGlobalMinimal.dvd_six_of_pow_dvd`. Put x = c₄/u⁴ and y = c₆/u⁶. The pair is minimal (otherwise pu would qualify), and x³ − y² = 1728Δ/u¹² ≠ 0. By 8.1, T(x, x³ − y²) ≤ T(c₄, 1728Δ) ≤ T(c₄, 1728)·T(c₄, Δ) ≤ 36·T(W). Apply 8.2(b) and multiply by u¹² ≤ 6¹². (b) 2.2(a) gives Q with max(K, 1). Take ε = 1/(36m + 41) in (a): 6(1 + ε)/(1 − 5ε) = 6 + 1/(m+1) ≤ 7 and 6/(1 − 5ε) ≤ 7. The source states (b) with the same constant; the route of (b) is ours.

*Needs:* 2.2, 5.1, 8.1, 8.2; EllipticCurves Layers 4.5a, 4.5b; Tau Ceti `WeierstrassCurve.IsGlobalMinimal`, `WeierstrassCurve.IsGlobalMinimal.dvd_six_of_pow_dvd`.

**Checks.**

- y² = x³ − x (c₄ = 48, c₆ = 0, Δ = 64): u = 2, (x, y) = (3, 0), and u¹²·M = 4096·27 = 110592 = 48³ = 1728·64.
- [0, −1, 1, −10, −20]: u = 1, and the pair (496, 20008) is the one of 8.2.
- (b) with T(W) ≤ N(W) (9.2) gives Tau Ceti `TauCeti.AbcConjecture.algorithmicModifiedSzpiroConjecture` again, with the exponent 6 + 1/(m+1) for any m.

(AAC26, P10/MD/CRelationKey.lean, P10/MD/OnePosFindGreatest.lean, P10/MD/LeOfDvdPosOfDvdOfPos.lean; P10/SzpiroConjecture/LSeriesBounds/SizeRoot.lean; P5/AS/SzpiroIndex.lean, P5/SA/CorollariesCondition.lean (the statement of (b)).)

### Examples

y² = x³ − x has T(W) = 4. Under Q(ε, K), 8.3(a) gives 1728·64 ≤ 6¹²·(K·144^(1+ε))^(6/(1−5ε)).

### Dependencies

Layers 2 and 5; EllipticCurves Layers 4.5a, 4.5b and 8.

## Layer 9: The algorithmic conductor exponent over ℚ

### 9.1 Stopping equations at additive symbols

Let p be a prime number and let R be ℤ_p (Mathlib `PadicInt`) or the localisation ℤ_(p). Let W be a Weierstrass equation over R with Δ ≠ 0 on which Tate's algorithm stops at a symbol s that is not of the form I_n (Tau Ceti `WeierstrassCurve.IsTateTerminal`). Then p ∣ c₄ and

componentCount(s) + 1 ≤ ord_p Δ ≤ componentCount(s) + 1 + ord_p 1728.

Route. The divisibility p ∣ c₄ is Tau Ceti `WeierstrassCurve.IsTateTerminal.dvd_c₄`, and the lower bound is Tau Ceti `WeierstrassCurve.IsTateTerminal.pow_componentCount_add_one_dvd_Δ`. For p ≥ 5, ord_p 1728 = 0 and the upper bound is the equality ord_p Δ = componentCount(s) + 1 of TameSzpiro §1.2, over R itself. It applies because 2 and 3 are units of R and its residue field 𝔽_p is perfect, W is minimal (Tau Ceti `WeierstrassCurve.IsTateTerminal.isMinimal_baseChange`), and s is the reduction symbol of W (Tau Ceti `WeierstrassCurve.reductionSymbol_eq_of_isTateTerminal`), not of the form I_n, so the reduction is additive (Tau Ceti `WeierstrassCurve.forall_reductionSymbol_ne_I_iff`). For p = 2 and p = 3 the route over ℤ_p goes through the Artin conductor exponent f(E) of E over ℚ_p. As for p ≥ 5, W is minimal and s is its reduction symbol. Ogg's formula (NeronModelsAndSemistableAbelianVarieties §5.3e), with the number of components of the special fibre of the minimal regular model equal to the component count of the symbol of Tate's algorithm in every residue characteristic (§5.3b), gives ord_p Δ = f(E) + componentCount(s) − 1. The bounds f(E) ≤ 2 + 6 = 8 over ℚ₂ and f(E) ≤ 2 + 3 = 5 over ℚ₃ (§5.3g) are the upper bound, since ord₂ 1728 = 6 and ord₃ 1728 = 3. This route rests on Saito's conductor–discriminant theorem, through §5.3e. The source proves the same bound over ℤ₂ and ℤ₃ without it, by a case analysis by symbol on the quotients ℤ_p/p^k ≅ ℤ/p^k, with stopping conditions that agree with Tau Ceti's at every symbol other than I_n; that route is not outlined here. Over ℤ_(p), map to ℤ_p: the map detects divisibility by powers of p, so Tau Ceti `WeierstrassCurve.isTateTerminal_map_iff` transports the stopping condition and ord_p Δ is unchanged.

*Needs:* EllipticCurves §4.4; TameSzpiro §1.2; for p = 2 and p = 3, NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e, 5.3g; Tau Ceti `WeierstrassCurve.IsTateTerminal`, `WeierstrassCurve.IsTateTerminal.dvd_c₄`, `WeierstrassCurve.IsTateTerminal.pow_componentCount_add_one_dvd_Δ`, `TauCeti.ReductionSymbol.componentCount`, `WeierstrassCurve.isTateTerminal_map_iff`, `WeierstrassCurve.IsTateTerminal.isMinimal_baseChange`, `WeierstrassCurve.reductionSymbol_eq_of_isTateTerminal`, `WeierstrassCurve.forall_reductionSymbol_ne_I_iff`; Mathlib `PadicInt`.

**Checks.**

- y² = x³ − 2x over ℤ₂: Δ = 2⁹, b₈ = −4, and the algorithm stops at III (two components). So 3 ≤ 9 ≤ 3 + 6, with equality on the right.
- y² = x³ + 5⁵ over ℤ₅: Δ = −432·5¹⁰, and the algorithm stops at II* (5⁵ ∣ a₆, 5⁶ ∤ a₆; nine components), so 10 ≤ 10 ≤ 10.
- Non-example: a bound with ord_p 12 in place of ord_p 1728 fails at y² = x³ − 2x over ℤ₂ (9 > 3 + 2).

(AAC26, ST/SzpiroConjecture.lean (the stopping conditions and component counts); P10/SzpiroConjecture/TamagawaNumbers/NonsingularPoints.lean, HcoverHsing2.lean and the type files they assemble.)

### 9.2 Exponents of a globally minimal equation over ℚ

Let W be globally minimal over ℤ with Δ ≠ 0, and for a prime p let f_p be the algorithmic Ogg exponent of W over ℤ_(p) (Tau Ceti `WeierstrassCurve.algorithmicOggExponent`). By Tau Ceti `WeierstrassCurve.IsGlobalMinimal.dvd_absNorm_algorithmicConductor_iff` and `WeierstrassCurve.IsGlobalMinimal.sq_dvd_absNorm_algorithmicConductor_iff`, read through `WeierstrassCurve.pow_dvd_absNorm_algorithmicConductor_iff` (p^n divides the norm N(W) of the algorithmic conductor exactly when n ≤ f_p), f_p = 0 if p ∤ Δ, f_p = 1 if p ∣ Δ and p ∤ c₄, and f_p ≥ 2 if p divides Δ and c₄. The target is the upper bound:

- f_p ≤ 2 + ord_p 1728 if p divides Δ and c₄.

Hence T(W) ∣ N(W) ∣ 1728·T(W), where N(W) is the norm of the algorithmic conductor (Tau Ceti `WeierstrassCurve.algorithmicConductor`). In particular the tame conductor and the algorithmic conductor have the same exponent at every p ≥ 5.

In Lean: `tameDivisor_dvd_conductor_and_conductor_dvd_mul`, the two divisibilities T(W) ∣ N(W) ∣ 1728·T(W) for an elliptic E over ℚ that is globally minimal over ℤ, with T(W) computed from an integral equation W₀ over ℤ whose base change to ℚ is E. Together with the two cases taken from Tau Ceti, the two divisibilities are equivalent to 2 ≤ f_p ≤ 2 + ord_p 1728 at every prime p dividing Δ and c₄.

Route. Tate's algorithm stops on an equation obtained from W by a change of variables over ℤ_(p) (Tau Ceti `WeierstrassCurve.exists_isTateTerminal_reductionSymbol`); it has the same ord_p Δ and the same divisibility of c₄ by p. On it, f_p = ord_p Δ − componentCount(s) + 1. The upper bound is 9.1; at a prime p ≥ 5 of additive reduction it is the equality f_p = 2 of TameSzpiro §1.2 at R = ℤ_(p). The divisibility T(W) ∣ N(W) is the two cases taken from Tau Ceti, which are also 4.1(b), (c).

*Needs:* 4.1, 8.1, 9.1; EllipticCurves §4.4, Layer 8; TameSzpiro §1.2; Tau Ceti `WeierstrassCurve.algorithmicOggExponent`, `WeierstrassCurve.algorithmicConductor`, `WeierstrassCurve.pow_dvd_absNorm_algorithmicConductor_iff`, `WeierstrassCurve.IsGlobalMinimal.dvd_absNorm_algorithmicConductor_iff`, `WeierstrassCurve.IsGlobalMinimal.sq_dvd_absNorm_algorithmicConductor_iff`, `WeierstrassCurve.exists_isTateTerminal_reductionSymbol`.

**Checks.**

- [0, −1, 1, −10, −20]: N = 11 = T(W).
- y² = x³ − x: T(W) = 4, and N(W) = 32 divides 1728·4 = 6912.
- y² = x³ − 2x: f₂ = 9 − 2 + 1 = 8 = 2 + ord₂ 1728, so N = 256, and the bound is attained.
- The two divisibilities alone do not give the two cases taken from Tau Ceti at 2 and 3: an exponent f₂ = 3 at a prime 2 ∤ Δ would satisfy both, since 2³ divides 1728, and so would f₃ = 2 at a prime 3 of multiplicative reduction.

(AAC26, ST/SzpiroConjecture.lean (the conductor); P10/SzpiroConjecture/TamagawaNumbers/CorollariesCondition2.lean; P10/SzpiroConjecture/ConductorCounting/PrimeConditionConductorCondition.lean, ExistsComputableNcardCondition.lean.)

### Examples

At p ≥ 5 the exponent at additive reduction is exactly 2, so N(W) and T(W) differ only at 2 and 3, by at most 2⁶ and 3³.

### Dependencies

Layers 4 and 8; EllipticCurves §4.4 and Layer 8; TameSzpiro §1.2 at p ≥ 5; NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e, 5.3g at p = 2 and p = 3.

## Layer 10: Conductor, Faltings height and Tamagawa product over ℚ

Throughout, W is globally minimal over ℤ with Δ ≠ 0, and 0 < ε < 1/5, K ≥ 1.

### 10.1 Modified Szpiro with the conductor, and the Faltings height

If Q(ε, K), then:

- (a) max(abs(c₄)³, c₆², 1728·abs(Δ)) ≤ B(ε, K, N(W))¹²;
- (b) h_Fal(E/ℚ) ≤ log B(ε, K, T(W)) ≤ log B(ε, K, N(W)).

With ε = 1/(n+6) and K = K_(n+5) = T₃(12n + 150), that is Q at index n + 5 with the constant of 2.1, B¹² = 6¹²·K^(6(n+6)/(n+1))·(36·N(W))^(6 + 36/(n+1)).

Route. (a) 8.3(a) with N = N(W), divisible by T(W) by 9.2. (b) By EllipticCurvePeriodsAndModularParametrizations §§2.6, 5.1, h_Fal(E/ℚ) = −(1/2)·log covol of the period lattice of a globally minimal equation; by EllipticCurvePeriodsAndModularParametrizations §1.7 this is the source's height −(1/2)·log of the area integral. By 7.1 this is ≤ (1/12)·log max(abs(c₄)³, c₆²); then 8.3(a). The exponent: 6(1 + ε)/(1 − 5ε) = 6 + 36/(n+1) at ε = 1/(n+6). The bound with T(W) does not use Layer 9.

In Lean: `modifiedSzpiro_of_abcBound`, the bound (a) under `AbcBound ε K` with 0 < ε < 1/5 and K ≥ 1, with B(ε, K, N(W))¹² written out as 6¹²·(K·(36·N(W))^(1+ε))^(6/(1−5ε)). The bound (b) is not stated there, for want of the Faltings height at the pins (Conventions).

*Needs:* 2.1, 7.1, 8.3, 9.2; EllipticCurvePeriodsAndModularParametrizations §§1.7, 2.6, 5.1.

**Checks.**

- n = 0: ε = 1/6 and B¹² = 6¹²·K₅^36·(36N)^42.
- [0, −1, 1, −10, −20]: h_Fal ≈ −0.308 ≤ log B for every admissible ε and K, since B ≥ 6.
- y² = x³ − x: (a) reads 110592 ≤ B(ε, K, 32)¹².

(AAC26, P10/SzpiroConjecture/ExplicitConstants/SzpiroOverRationals.lean; ST/SzpiroConjecture.lean, ST/SzpiroConjectureSharp.lean; P10/MD/CastRingHomHsize.lean, P10/MD/TwoCubic.lean.)

### 10.2 Local Tamagawa numbers

Let c_p be the Tamagawa number of W at p, Tau Ceti `WeierstrassCurve.tamagawaNumberAt`, which is the index [E(ℚ_p) : E₀(ℚ_p)] of EllipticCurves §4.2 on a minimal model. Let tam(W) = ∏_p c_p, Tau Ceti `WeierstrassCurve.tamagawaProduct`. Then:

- (a) 1 ≤ c_p ≤ max(1, ord_p Δ) for every p;
- (b) tam(W) ≤ d(abs(Δ)).

Route (complete from Tau Ceti; the source's route is not used). Here ℤ_p is the valuation ring of the completion of ℚ at p that Tau Ceti uses, Mathlib `IsDedekindDomain.HeightOneSpectrum.adicCompletion` at the prime (p), over which `WeierstrassCurve.tamagawaNumberAt` is defined; it is not Mathlib's `PadicInt`, and 9.1 is used only over ℤ_(p). (a) W is minimal over ℤ_p (Tau Ceti `WeierstrassCurve.IsGlobalMinimal.isMinimal_adicCompletion`). Take the stopping equation of 9.2 over ℤ_(p) and map it to ℤ_p (`WeierstrassCurve.isTateTerminal_map_iff`). The Tamagawa number is invariant under the change of variables (`WeierstrassCurve.tamagawaNumber_smul`) and is the index on a minimal equation (`WeierstrassCurve.tamagawaNumber_eq_index`). That index is at most componentCount(s) (`WeierstrassCurve.Affine.index_nonsingularReduction_le_componentCount`). At s = I_n, componentCount = max(1, n) with n = ord_p Δ. At the other symbols, componentCount(s) ≤ ord_p Δ − 1 by 9.1. Positivity is `WeierstrassCurve.tamagawaNumber_pos`. (b) c_p = 1 for p ∤ Δ, and ∏_(p ∣ Δ) max(1, ord_p Δ) ≤ ∏_(p ∣ Δ) (ord_p Δ + 1) = d(abs(Δ)).

*Needs:* 9.1, 9.2; EllipticCurves §4.2, §4.4; Tau Ceti `WeierstrassCurve.tamagawaNumberAt`, `WeierstrassCurve.tamagawaProduct`, `WeierstrassCurve.Affine.index_nonsingularReduction_le_componentCount`.

**Checks.**

- [0, −1, 1, −10, −20]: c₁₁ = 5 = ord₁₁ Δ (split I₅), and tam = 5 ≤ d(11⁵) = 6.
- y² = x³ − x: c₂ = 2 ≤ 6 and tam = 2 ≤ d(64) = 7.
- y² = x³ + 5⁵: type II* at 5, so c₅ = 1 ≤ 10.

(AAC26, ST/SzpiroConjectureSharp.lean (the Tamagawa product); P10/SzpiroConjecture/TamagawaNumbers/NonsingularPoints.lean, HcoverHsing2.lean.)

### 10.3 A divisor bound

For k ≥ 1 and n ≥ 1, d(n) ≤ (2k)^(2^k)·n^(1/k).

Route. AnalyticNumberTheoryPartI §3.1c with exponent 1/k, D = 2k and B = 2^k. For p > 2^k, p^(1/k) > 2 and a + 1 ≤ 2^a ≤ p^(a/k). For p ≤ 2^k: if a ≤ k then a + 1 ≤ 2k; if a > k then 2k·2^(a/k) ≥ 2a ≥ a + 1, since 2^t ≥ t.

*Needs:* AnalyticNumberTheoryPartI §3.1c; Mathlib `Nat.divisors`.

**Checks.**

- k = 1: d(n) ≤ 4n.
- k = 2, n = 720: d(720) = 30 ≤ 256·√720.
- Tau Ceti `Nat.card_divisors_le_two_mul_sqrt` gives d(n) ≤ 2·⌊√n⌋, sharper at k = 2; the bound here serves every k.

(AAC26, P10/SA/EqZeroOrPosDivisorsZero.lean.)

### 10.4 The Tamagawa product under Q

If Q(ε, K), then for every k ≥ 1, tam(W) ≤ (2k)^(2^k)·B(ε, K, T(W))^(12/k) ≤ (2k)^(2^k)·B(ε, K, N(W))^(12/k).

Route. abs(Δ) < 1728·abs(Δ) ≤ B¹² by 8.3(a) and 10.1(a); then 10.2(b) and 10.3.

*Needs:* 8.3, 10.1–10.3.

**Checks.**

- k = 12: tam(W) ≤ 24^4096·B.
- [0, −1, 1, −10, −20]: tam = 5, below the bound for every k, since B ≥ 6.
- The two bounds agree when T(W) = N(W), as for semistable W.

(AAC26, ST/SzpiroConjectureSharp.lean; P10/MD/LeOfDvdPosOfDvdOfPos.lean.)

### Examples

For W semistable, T(W) = N(W) = rad(Δ). 10.4 with k = 1 gives tam(W) ≤ 4·B(ε, K, rad(Δ))¹².

### Dependencies

Layers 2 and 7–9; EllipticCurves §§4.2, 4.4; EllipticCurvePeriodsAndModularParametrizations §§1.7, 2.6, 5.1; AnalyticNumberTheoryPartI §3.1c; Tau Ceti Tamagawa numbers and the index bound.

## Worked examples

The curve [0, −1, 1, −10, −20], the curve 11a1 (c₄ = 496, c₆ = 20008, Δ = −11⁵, j = −122023936/161051):

- Layer 4: at 2, α = 4, β = 3, m = 0, s = 1, o = 6, γ = 6, b = 1; at 3, α = β = 0, o = 3, γ = 0, b = 1; at 11, m = 5, f = 1, γ = 0, b = 1.
- Layer 5: δ = 5·log 11 ≈ 11.99, φ = log 11, n(W) = h(j) = log 122023936 ≈ 18.62, h_fin(j) = δ.
- Layers 8–10: the minimal pair (496, 20008) with g = 2⁶ and T = 132; T(W) = N(W) = 11; c₁₁ = 5; covol ≈ 1.8515 and h_Fal ≈ −0.3080.

The curve y² = x³ − x (32a): u = 2, (x, y) = (3, 0), T(W) = 4 and N(W) = 32. Its covolume is ϖ² ≈ 6.8752 with ϖ the lemniscate constant, and the area integral 2·∫_ℂ abs(4z³ − 4z)⁻¹ dλ has the same value.

The curve y² = x³ − 2x: conductor 256 = 2^(2 + ord₂ 1728).

## Downstream consumers

- ExplicitConsequencesOfAbcPartII, the Part II of this roadmap: sums of k-full numbers, powerful, power and square values of polynomials at consecutive integers, Büchi sequences and asymptotic Fermat over fields of bounded degree. It uses the heights, the radical, the predicates Q, Q±, S, N and P and the constants of 1.1–1.3, 2.1–2.3 and 3.1–3.3, cited by the section numbers above.
- A proof of an abc-type inequality with explicit constants enters through the predicates of Layer 2: a proof of Q(1/(n+1), K_n) for every n, with the towers and constants of 2.1, makes 8.3 and Layer 10 hold with that constant, and a proof of S or N of 2.3 for number fields of a fixed degree gives Layers 3, 6 and 7 with its constants.

## Scope and ownership

This roadmap owns:

- the finite and archimedean parts of the height on a number field, the norm sums of valuations, and the radical rad_F;
- the predicates Q, Q±, S, N and P, the towers and the named constants K, K′, C₁, C₂, C₅, A₅, D_pol and C_pol, and the implications between the predicates;
- the reduction from S to P;
- over a discrete valuation ring whose fraction field has 6 ≠ 0: the tame exponent, the invariants α, β, γ, and the inequalities of 4.2–4.6;
- the tame conductor, the weighted sums δ, φ, ᾱ, β̄, γ̄ and n(W), and their inequalities;
- the Szpiro-type bounds over number fields under S and N, including those for the Faltings height;
- the lower bound for the covolume of the period lattice;
- over ℚ: T(x, k), the inequality for x³ − y² on minimal pairs, the modified Szpiro inequality in terms of T(W) and of the algorithmic conductor, the bound for the algorithmic conductor exponent at p = 2 and p = 3 and its assembly over all primes (9.2), and the bounds for Tamagawa numbers and their product.

Not here:

- The proofs of abc-type inequalities are outside this roadmap: no statement here asserts Q, Q±, S, N or P.
- The uniform-in-degree shape of abc over number fields and its relative shape over an extension L/K are not stated.
- The radical inequality for values of binary forms is outside this roadmap. Its qualitative form over ℚ, the inequality (r − 2 − ε)·h(s, t) ≤ log rad F(s, t) + C for coprime integers s, t and a form F of degree r, is defined in TruncatedCountingAndTheAbcConjecture §2.1, and §2.3 there (Langevin's theorem) proves that abc is equivalent to it holding for every squarefree F. This roadmap neither uses nor restates it. Over ℚ, P(C) of 3.1 at a separable f of degree e is that inequality for the squarefree form F = Y^(e+1)·f(X/Y) of degree e + 1, at x = s/t in lowest terms, with the pole of x counted. Layer 3 adds number fields of degree d, the discriminant term d_F and the explicit constant C′(d, D_pol) + C_pol.
- The qualitative Szpiro, modified Szpiro and abc statements and the implications between them stay in EllipticCurves Layer 8. 8.3 and 10.1 give its implication "abc implies modified Szpiro" with explicit constants; EllipticCurves supplies this roadmap and does not cite it.
- Applications to k-full numbers, polynomial values, Büchi sequences and asymptotic Fermat are outside this roadmap; they are its Part II, ExplicitConsequencesOfAbcPartII.
- Over a general discrete valuation ring of residue characteristic 2 or 3, the bound f ≤ 2 + v(1728) for the algorithmic exponent is not stated here. 9.1 states the bound over ℤ_p and ℤ_(p), which is what Layers 9 and 10 use. When 2 and 3 are units, v(1728) = 0 and the bound is the equality of TameSzpiro §1.2 (below).
- The Artin conductor exponent f(E) of an elliptic curve over a local field and its bounds are NeronModelsAndSemistableAbelianVarieties's: Ogg's formula v(Δ_min) = f(E) + m − 1 with m the component count of the symbol (§§5.3b, 5.3e), the bounds f(E) ≤ 2 + 6v(2) over finite extensions of ℚ₂ and f(E) ≤ 2 + 3v(3) over finite extensions of ℚ₃, and, for E over ℚ, N_E ∣ 2⁸·3⁵·∏ p², the product over the primes p ≥ 5 dividing N_E (§5.3g). Together they give 9.1 at p = 2, 3 and the upper bound of 9.2 for the Artin conductor. This roadmap's statements are about the algorithmic exponent; 9.1 takes from §§5.3b, 5.3e and 5.3g only its upper bound at p = 2 and p = 3, by identifying the algorithmic exponent ord_p Δ − componentCount(s) + 1 with f(E) through Ogg's formula.
- TameSzpiro §§2.2 and 3.1 bound the same height max(abs(c₄)³, c₆², 1728·abs(Δ)) of a globally minimal equation over ℚ from the signed form of abc with K ≥ 1, through the triple (c₆², 1728Δ, c₄³) divided by its common factor, as 8.2(a), 8.2(b) and 8.3(a) do through the minimal pair. The two bounds differ and neither replaces the other. TameSzpiro §3.1 weights each prime p ≥ 5 by its reduction type and is the finer bound there: type I₀* contributes the exponent 6, where p² ∣ T(W) contributes 12(1 + ε)/(1 − 5ε) in 8.3(a). 8.3 is the bound in terms of T(W) alone, at all primes, with the factors 2 and 3 entering through the factor 36 of T(c₄, 1728).
- ArakelovGeometryAndAbelianHeights §5.9 bounds the stable Faltings height of an elliptic curve by h(j)/12 + 3, through its identity for the stable height of a semistable curve and a positive lower bound for U(τ) = max(1, abs(j(τ)))·abs(Δ(τ))·(Im τ)⁶ on the fundamental domain. 7.2 bounds h_Fal(E/F) of every equation W over a number field by (δ(W) + h_∞(j) + log 1729)/12, through the covolume bound 7.1; for the lattice ω(ℤ + τℤ), abs(Δ_W)·covol⁶ = (2π)¹²·abs(Δ(τ))·(Im τ)⁶, so 7.1 gives U ≥ (2π)⁻¹²/1729. When E is semistable over F, δ(W) = h_fin(j) and h_Fal(E/F) is the stable height, and 7.2 gives the inequality of §5.9 with the constant (log 1729)/12 < 0.63 in place of 3. The two statements differ and neither replaces the other: §5.9 has the identity and the bound for U, 7.2 the bound for an equation that need not be semistable, with δ(W) in place of h_fin(j).
- AnalyticNumberTheoryPartI §3.1 bounds d(n) ≤ max(1, (ε·log 2)⁻¹)^B·n^ε for every natural B ≥ e^(1/ε). 10.3 is the variant at ε = 1/k with the constant (2k)^(2^k), obtained from the same local-factor lemma §3.1c; it is the form 10.4 uses. Neither constant is the smaller for every k (at k = 1 they are 3.00 against 4, at k = 2 about 4804 against 256), so neither statement replaces the other.

Stated elsewhere and used here, not restated:

- Mathlib: heights on number fields and the height comparison under a polynomial map, discriminants, Weierstrass equations and their changes of variables, minimal models and reduction types over a discrete valuation ring, radicals, ℤ_p, covolumes of lattices, the Lebesgue integral and the change of variables, primitive recursive and computable functions.
- Tau Ceti: the abc conjecture over ℤ, the absolute height on a number field, local minimal discriminants, minimal discriminant ideals, global minimality and the divisibility of minimal models, Tate's algorithm with its stopping conditions, reduction symbols and component counts, the algorithmic Ogg exponent and the algorithmic conductor, with the exponents of the conductor of a globally minimal equation over ℚ at its primes of good and of multiplicative reduction and their lower bound 2 at the others (used in 9.2), Tamagawa numbers and the index bound, minimal pairs, the qualitative modified Szpiro theorem, the period lattice, critical values of polynomials and the height of a root.
- EllipticCurvePeriodsAndModularParametrizations §1.7: for an elliptic W over ℂ, abs(4z³ + b₂z² + 2b₄z + b₆)⁻¹ is Lebesgue integrable on ℂ and covol(periodLattice W) = 2·∫_ℂ abs(4z³ + b₂z² + 2b₄z + b₆)⁻¹ dλ(z). It is a statement about the period lattice of a complex equation, and is that roadmap's; 7.1 and 10.1 use it. The source states the identity in the form "the area integral equals the area abs(Im(ω₁·conj ω₂)) of a period pair with g₂ = c₄/12 and g₃ = c₆/216" (AAC26, P5/MD/TwoCubic.lean).
- TameSzpiro §1.2: over every discrete valuation ring with perfect residue field in which 2 and 3 are units, the algorithmic exponent at additive reduction is exactly 2. 9.1 and 9.2 take their case p ≥ 5 from it, with R = ℤ_p or ℤ_(p).
- NeronModelsAndSemistableAbelianVarieties §§5.3b, 5.3e, 5.3g: Ogg's formula with the component count of the symbol, and the bounds for the Artin conductor exponent over ℚ₂ and ℚ₃; 9.1 takes its upper bound at p = 2 and p = 3 from them (above).
- EllipticCurves, EllipticCurvePeriodsAndModularParametrizations, ArakelovGeometryAndAbelianHeights, DiophantineApproximationAndTranscendence, TameSzpiro, NeronModelsAndSemistableAbelianVarieties and AnalyticNumberTheoryPartI: the sections listed below.

Neighbouring vocabulary that names other objects:

- The tame conductor of a Galois representation or a Hecke character (the prime-to-p part of its conductor) is another object. Here the tame conductor of an elliptic curve has exponent 0, 1 or 2 by reduction type.
- EllipticCurves Layer 8's naive height of the minimal pair, and Mathlib's naive height of a point, are not n(W).
- The algorithmic Szpiro ratio of EllipticCurves Layer 8 is a quotient of logarithms. It is not used here.
- The truncated counting function N_F(s, t) = log rad F(s, t) of a binary form F (TruncatedCountingAndTheAbcConjecture §2.1) is, over ℚ, the N_f(x) of 3.1 at x = s/t for F = Y^(e+1)·f(X/Y), as the list above says. The N_f of 3.1 is defined over every number field.

## Exact supplier contracts

### From Mathlib

- `Mathlib/NumberTheory/Height/NumberField.lean`: `NumberField.absLogHeight₁`, `NumberField.logHeight₁_eq`, `NumberField.totalWeight_eq_finrank`, `Rat.logHeight₁_eq_log_max`; used in Layer 1.
- `Mathlib/NumberTheory/NumberField/InfinitePlace/Basic.lean`: `NumberField.InfinitePlace`, `NumberField.InfinitePlace.mult`; used in 1.1.
- `Mathlib/Analysis/SpecialFunctions/Log/PosLog.lean`: `Real.posLog`; used in 1.1.
- `Mathlib/RingTheory/DedekindDomain/AdicValuation/Valuation.lean`: `IsDedekindDomain.HeightOneSpectrum.valuation`; used in 1.3.
- `Mathlib/NumberTheory/Height/Basic.lean`: `Height.logHeight₁`, `Height.logHeight₁_mul_le`, `Height.logHeight₁_add_le`, `Height.logHeight₁_inv`, `Height.logHeight₁_pow`; used in 1.1 and 5.3.
- `Mathlib/NumberTheory/Height/MvPolynomial.lean`: `Height.logHeight_eval_le`, `Height.logHeight_eval_ge`; used in 3.3.
- `Mathlib/NumberTheory/NumberField/Discriminant/Defs.lean`: `NumberField.discr`; used in 2.3.
- `Mathlib/RingTheory/Ideal/Norm/AbsNorm.lean`: `Ideal.absNorm`, `Ideal.absNorm_span_singleton`; used in 1.2 and 5.1.
- `Mathlib/AlgebraicGeometry/EllipticCurve/Weierstrass.lean`: `WeierstrassCurve`, `WeierstrassCurve.c₄`, `WeierstrassCurve.c₆`, `WeierstrassCurve.Δ`, `WeierstrassCurve.c_relation`, `WeierstrassCurve.IsElliptic`; used throughout.
- `Mathlib/AlgebraicGeometry/EllipticCurve/VariableChange.lean`: `WeierstrassCurve.variableChange_c₄`, `WeierstrassCurve.variableChange_c₆`, `WeierstrassCurve.variableChange_Δ`; used in 4.1, 4.3 and 5.1.
- `Mathlib/AlgebraicGeometry/EllipticCurve/Reduction.lean`: `WeierstrassCurve.IsIntegral`, `WeierstrassCurve.integralModel`, `WeierstrassCurve.IsMinimal`, `WeierstrassCurve.minimal`, `WeierstrassCurve.HasGoodReduction`, `WeierstrassCurve.HasMultiplicativeReduction`, `WeierstrassCurve.HasAdditiveReduction`; used in Layer 4.
- `Mathlib/RingTheory/Radical/Basic.lean`: `UniqueFactorizationMonoid.radical`; used in Layers 2 and 8.
- `Mathlib/Data/Nat/PrimeFin.lean`: `Nat.primeFactors`; used in 8.1.
- `Mathlib/NumberTheory/Divisors.lean`: `Nat.divisors`; used in 10.2–10.3.
- `Mathlib/NumberTheory/Padics/PadicIntegers.lean`: `PadicInt`; used in 9.1.
- `Mathlib/RingTheory/DedekindDomain/AdicValuation/Completion.lean`: `IsDedekindDomain.HeightOneSpectrum.adicCompletion`; used in 10.2.
- `Mathlib/Algebra/Module/ZLattice/Covolume.lean`: `ZLattice.covolume`; used in Layer 7 and 10.1.
- `Mathlib/Computability/Primrec/Basic.lean`: `Primrec`, `Primrec₂`, `Primrec.nat_iterate`, `Primrec.nat_rec`; used in 2.1, 3.2 and 6.4.
- `Mathlib/Computability/Partrec.lean`: `Computable`, `Computable₂`; used in 6.4.

### From Tau Ceti

- `TauCeti/NumberTheory/AbcConjecture.lean`: `TauCeti.AbcConjecture`, `TauCeti.abcConjecture_iff_nat`; used in 2.2.
- `TauCeti/NumberTheory/Height/NumberField.lean`: `NumberField.absLogHeight₁_eq_div`, `NumberField.absLogHeight₁_map`; used in the Conventions and Layer 1.
- `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/Valuation.lean`: `WeierstrassCurve.localMinimalDiscriminantValuation`, `WeierstrassCurve.localMinimalDiscriminantValuation_eq_zero_iff`; used in 4.1.
- `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/DiscriminantIdeal.lean`: `WeierstrassCurve.minimalDiscriminantIdeal`, `WeierstrassCurve.IsGlobalMinimal.dvd_six_of_pow_dvd`; used in 4.3, 5.1 and 8.3.
- `TauCeti/AlgebraicGeometry/EllipticCurve/GlobalMinimalModel.lean`: `WeierstrassCurve.IsGlobalMinimal`; used in Layers 5, 8–10.
- `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalModel/AdicCompletion.lean`: `WeierstrassCurve.IsGlobalMinimal.isMinimal_adicCompletion`; used in 10.2.
- `TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Terminal.lean`: `WeierstrassCurve.IsTateTerminal`, `WeierstrassCurve.isTateTerminal_map_iff`, `WeierstrassCurve.IsTateTerminal.dvd_c₄`, `WeierstrassCurve.IsTateTerminal.pow_componentCount_add_one_dvd_Δ`; used in Layer 9 and 10.2.
- `TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Invariance.lean`: `WeierstrassCurve.IsTateTerminal.isMinimal_baseChange`; used in 9.1.
- `TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Reduction/Symbol.lean`: `TauCeti.ReductionSymbol`, `TauCeti.ReductionSymbol.componentCount`; used in Layer 9 and 10.2.
- `TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Reduction/Curve.lean`: `WeierstrassCurve.algorithmicOggExponent`, `WeierstrassCurve.reductionSymbol`, `WeierstrassCurve.exists_isTateTerminal_reductionSymbol`, `WeierstrassCurve.reductionSymbol_eq_of_isTateTerminal`, `WeierstrassCurve.forall_reductionSymbol_ne_I_iff`, `WeierstrassCurve.algorithmicOggExponent_eq_zero_iff`, `WeierstrassCurve.algorithmicOggExponent_eq_one_iff`, `WeierstrassCurve.two_le_algorithmicOggExponent_iff`; used in 4.1(c), 9.1 and 9.2. These stand under the hypothesis that the residue field is perfect.
- `TauCeti/AlgebraicGeometry/EllipticCurve/TateAlgorithm/Reduction/Conductor.lean`: `WeierstrassCurve.algorithmicConductor`, `WeierstrassCurve.pow_dvd_absNorm_algorithmicConductor_iff`, `WeierstrassCurve.IsGlobalMinimal.dvd_absNorm_algorithmicConductor_iff`, `WeierstrassCurve.IsGlobalMinimal.sq_dvd_absNorm_algorithmicConductor_iff`, `WeierstrassCurve.algorithmicConductor_dvd_minimalDiscriminantIdeal`; used in 5.1 and 9.2.
- `TauCeti/AlgebraicGeometry/EllipticCurve/Tamagawa/Local.lean`: `WeierstrassCurve.tamagawaNumber`, `WeierstrassCurve.tamagawaNumber_pos`, `WeierstrassCurve.tamagawaNumber_smul`, `WeierstrassCurve.tamagawaNumber_eq_index`; used in 10.2.
- `TauCeti/AlgebraicGeometry/EllipticCurve/Tamagawa/Product.lean`: `WeierstrassCurve.tamagawaNumberAt`, `WeierstrassCurve.tamagawaProduct`; used in 10.2 and 10.4.
- `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Index/Bound.lean`: `WeierstrassCurve.Affine.index_nonsingularReduction_le_componentCount`; used in 10.2.
- `TauCeti/AlgebraicGeometry/EllipticCurve/MinimalPairModel.lean`: `WeierstrassCurve.IsMinimalPairNF`; used in 8.2.
- `TauCeti/AlgebraicGeometry/EllipticCurve/Szpiro.lean`: `TauCeti.AlgorithmicModifiedSzpiroConjecture`, `TauCeti.AbcConjecture.algorithmicModifiedSzpiroConjecture`; used in the Checks of 8.3.
- `TauCeti/NumberTheory/Divisors.lean`: `Nat.card_divisors_le_two_mul_sqrt`; used in the Checks of 10.3.
- `TauCeti/Algebra/Polynomial/CriticalValues.lean`: `Polynomial.criticalValues`; used in 3.3.
- `TauCeti/NumberTheory/Height/Polynomial/RootMultiplicity.lean`: `Polynomial.rootMultiplicity_mul_logHeight₁_le`; used in 3.3.
- `TauCeti/Analysis/SpecialFunctions/Elliptic/Period/Lattice.lean`: `WeierstrassCurve.periodLattice`, `WeierstrassCurve.periodLattice_eq_iff_g₂_eq_and_g₃_eq`; used in Layer 7 and 10.1.

### From TauCetiRoadmap.EllipticCurves

- §4.1, the reduction predicates and the local minimal discriminant; used in Layer 4.
- §4.2, the subgroup E₀ of points of nonsingular reduction; used in 10.2.
- §4.4, Tate's algorithm, its stopping conditions, reduction symbols and component counts, and the algorithmic Ogg exponent; used in 4.1, Layer 9 and 10.2.
- Layer 4.5a, minimal discriminant ideals, obstruction exponents and global minimality; used in Layers 5 and 8.
- Layer 4.5b, global minimal equations over ℤ; used in 8.3.
- Layer 8, the minimal pair, the algorithmic conductor and the qualitative abc and modified Szpiro statements; used in 8.2, 8.3 and 9.2.

### From TauCetiRoadmap.TameSzpiro

- §1.2, over a discrete valuation ring with perfect residue field in which 2 and 3 are units, not assumed complete: on a minimal integral equation with additive reduction, v(Δ) = componentCount(s) + 1 for its reduction symbol s, so the algorithmic exponent is exactly 2; used in 9.1 and 9.2 at p ≥ 5, over ℤ_p and ℤ_(p).

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarieties

- §5.3b, the number of geometric components of the special fibre of the minimal regular model of an elliptic curve over a complete discrete valuation ring with perfect residue field equals the component count of the symbol of Tate's algorithm, in every residue characteristic; used in 9.1 at p = 2 and p = 3.
- §5.3e, Ogg's formula v(Δ_min) = f(E) + m − 1 in every residue characteristic; used in 9.1 at p = 2 and p = 3.
- §5.3g, the bounds f(E) ≤ 2 + 6v(2) over finite extensions of ℚ₂ and f(E) ≤ 2 + 3v(3) over finite extensions of ℚ₃; used in 9.1 at p = 2 and p = 3.

### From TauCetiRoadmap.EllipticCurvePeriodsAndModularParametrizations

- §1.1, the period lattice of a complex elliptic equation, pinned by g₂ = c₄/12 and g₃ = c₆/216; used in 7.1 through Tau Ceti `WeierstrassCurve.periodLattice`, which has the same characterization.
- §1.7, the covolume of the period lattice as twice the integral of abs(4z³ + b₂z² + 2b₄z + b₆)⁻¹ over ℂ, with the integrand integrable, for every elliptic equation over ℂ; used in 7.1 and 10.1.
- §2.6, the Néron lattice over ℚ, equal to the period lattice of a globally minimal equation; used in 10.1.
- §5.1, h_Fal(E/ℚ) = −(1/2)·log covol of the Néron lattice; used in 10.1.
- §5.2, the lattice expression for h_Fal(E/F) for an arbitrary equation; used in 7.2.

### From TauCetiRoadmap.ArakelovGeometryAndAbelianHeights

- §3.1, the Faltings height of an abelian variety over a number field; used in Conventions and 7.2.

### From TauCetiRoadmap.DiophantineApproximationAndTranscendence

- §0.2, the absolute height and its independence of the field; used in Conventions and 1.1.

### From TauCetiRoadmap.AnalyticNumberTheoryPartI

- §3.1c, divisor bounds from local factors; used in 10.3.

## References

- [AAC26] Levent Alpöge (original release) and Andrew V. Sutherland (readable edition), the readable edition of the Alpöge–Anonymous–Claude Lean proofs, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14, 2026, Apache License 2.0. Cited by file, with the abbreviations of the Conventions, at every section.

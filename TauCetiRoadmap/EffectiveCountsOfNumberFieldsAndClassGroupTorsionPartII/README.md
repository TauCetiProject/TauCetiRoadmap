# Roadmap: effective counts of number fields and class-group torsion, part II

**Summary.** This roadmap shows that one Diophantine statement, the short-tangent proposition 𝒮, implies bounds for class-group torsion and for the number of number fields of a given discriminant by arbitrarily small powers of the discriminant. Given 𝒮, for all naturals d, l, a with l, a ≥ 1 and every ε > 0 there is a constant C such that every number field K of degree at most d has #Cl(K)[l] ≤ C·abs(disc K)^ε; and, among the number fields of degree at most d inside a fixed algebraically closed field A of characteristic 0, such as an algebraic closure of ℚ, at most C·D^ε have abs(disc K) = D, at most C·m^ε are unramified outside m, and at most C·X^(1/a+ε) with abs(disc K) ≤ X satisfy Malle's index condition Ind(a) (below), for all D, m ≥ 1 and real X ≥ 1. The last is Malle's upper bound.

𝒮 is stated in the base roadmap, EffectiveCountsOfNumberFieldsAndClassGroupTorsion: under explicit bounds, for a point with coordinates in a number field and some chosen coordinates, either the chosen coordinates are a zero of a nonzero polynomial of small degree and height, or the point has as many short tangent vectors to the small integer relations among its coordinates, with linearly independent log derivatives, as there are chosen coordinates. The base deduces from 𝒮 that rigid rational points, those with no small first-order deformation, are few, and stops there. The statements and most routes come from the Lean development LSABC26, which also proves 𝒮 and has not been refereed; here 𝒮 is a hypothesis, named in every statement that uses it, and no proof of it is planned.

Layer 13 states each bound with an exponent 1/n, n ≥ 1, in place of ε, and an explicit constant: A(d, n), a tower of four exponentials of base 2 with (n+1)^(2^((d+40)²)) on top, or B(d, l, n) = A(d·l + 1, n) for torsion. The headline theorems:

- *Class-group torsion and Malle's upper bound.* Assume 𝒮. For naturals d, l, n with l, n ≥ 1 and every number field K of degree at most d, #Cl(K)[l] ≤ B(d, l, n)·abs(disc K)^(1/n). For a, n ≥ 1 and every real X ≥ 1, at most A(d, n)·X^(1/a+1/n) fields K ⊆ A of degree at most d with abs(disc K) ≤ X satisfy Ind(a): every automorphism of A permutes the embeddings of K into A with index 0 or at least a, the index of a permutation of N points being N minus its number of orbits.
- *Fields unramified outside m.* Assume 𝒮. For all naturals d, n, m with n, m ≥ 1, at most A(d, n)·m^(1/n) fields K ⊆ A of degree at most d are unramified outside m.
- *Torsion from fields unramified outside m.* For every number field K and l ≥ 1, #Cl(K)[l] is at most l^l times the number of fields in A of degree at most l·[K:ℚ] that are unramified outside l·abs(disc K).
- *A generating relative minimum.* Let K be a number field of degree n, φ : K → ℂ an embedding, and k a subfield of K with φ(k) ⊄ ℝ unless φ(K) ⊆ ℝ. Then K = k(α) for a relative minimum α, a nonzero algebraic integer of K below which, at every infinite place at once, only 0 lies, with h(α) ≤ 1 + log abs(disc K)/(2n).

How it sits in Tau Ceti. The base supplies the counted objects (embedded fields, the index on embeddings, the sets U(d, m), the constants), the vocabulary of places, sizes, tangent spaces and the log tangent norm, growth scales, the proposition 𝒮 and the count of rigid points. ArithmeticStatisticsPartI supplies the embedded fields and ArithmeticStatisticsPartIV the torsion counts of class groups. Mathlib supplies dual numbers, the absolute height, differents, inertia and Frobenius elements, and Minkowski's theorem; Tau Ceti supplies root discriminants in towers, the wild bound for the different and the ramification of an l-th root of a unit.

## How to read the build

The count of fields unramified outside m (11.3) is the central result, and the other bounds follow from it without 𝒮 (Layer 12): a field of discriminant ±D is unramified outside D, a field satisfying Ind(a) is unramified outside the largest r with r^a dividing its discriminant (12.1), and the l-torsion classes of K give Kummer extensions of K (12.3). For the count, a field K of degree at most d unramified outside m is one of the at most 2^(2d) subfields of K(i), i = √−1, which has degree at most 2d and is unramified outside 2m (10.2, 10.3); and a field L ∋ i of degree n unramified outside m is ℚ(i, α) for a relative minimum α with h(α) ≤ log m + 14n + 1 (9.1, with the discriminant bound 10.1). To α the roadmap attaches the rational point formed by the product of the primes dividing m and the derivative minors of α, the values of a fixed finite set of integer polynomials at the coefficients of its minimal polynomial over ℚ (7.1, 8.2). Number fields have no nonzero derivations; in their place the arithmetic derivation of α is its first-order motion as a root of its minimal polynomial when these values move along a tangent vector to their small integer relations. Along a small tangent vector it is an algebraic integer below α at every infinite place, so it vanishes, α being a relative minimum, and the tangent vector vanishes with it (7.12, 7.13, 8.3). The point is therefore rigid, and the base's count of rigid points, given 𝒮, bounds the number of these α, and so of the fields, by a constant times m^ε (8.4, 11.1).

The layers below continue the base's numbering, Layers 1–6, in build order.

- Layer 7 defines derivative minors and the arithmetic derivation, builds the calculus of slow sets of dual numbers that controls the velocity of a moving root, and proves that a suitable set of derivative minors exists and bounds the derivation at every place.
- Layer 8 defines relative minima, proves that the arithmetic derivation of an algebraic integer is integral, that the point of derivative minors of a relative minimum is rigid, and, given 𝒮, that few algebraic numbers have rigid such points.
- Layer 9 proves that a relative minimum of small height generates a number field over any subfield that separates an infinite place from its conjugate.
- Layer 10 bounds the root discriminant of an extension unramified outside a finite set, gives the ramification of extensions by an l-th root, and bounds the number of intermediate fields.
- Layer 11 counts, given 𝒮, the fields unramified outside m for every growth scale, writes the constant A(d, n) out, and absorbs the factor l^(l+1) of torsion into the tower.
- Layer 12 deduces from any count of fields unramified outside m the counts by discriminant, under the index condition, and of class-group torsion.
- Layer 13 states the ten counting and torsion statements, given 𝒮.

## Conventions

- **The base.** Every convention of EffectiveCountsOfNumberFieldsAndClassGroupTorsion holds here: A is an algebraically closed field of characteristic 0, an embedded field is an intermediate field ℚ ⊆ K ⊆ A of finite degree (ArithmeticStatisticsPartI §0.7), "a set has at most y elements" means that it is finite with at most y elements, log is the natural logarithm with log 0 = 0, h is the absolute logarithmic height `NumberField.absLogHeight₁`, T_k is the tower of twos `Nat.tower` at k, and powers associate to the right. Places w of a number field F carry the step normalisation of the base: an absolute value |·|_w that extends the usual one of ℚ (at a prime w above p, Tau Ceti's `NumberField.FinitePlace.relativeAbsValue` over ℚ, the root of Mathlib's finite place of exponent e(w | p)·f(w | p)), an order ord_w (at a prime, Tau Ceti's order `Valuation.ord` of Mathlib's valuation at the prime) with ord_w(0) = 0 and ord_w = 0 at an infinite place, and a step step_w, which is (log p)/e(w | p) at a prime above p and 0 at an infinite place.
- **Archimedean index.** For an absolute value v on a field, arch(v) is 0 if v is nonarchimedean (Mathlib `IsNonarchimedean`) and 1 otherwise, and arch_w = arch(|·|_w). A sum of N terms of absolute value at most B then has absolute value at most N^arch(v)·B.
- **Dual numbers.** F[ϑ] is the ring of dual numbers over F, Mathlib's `DualNumber F`, whose square-zero element `ε` is written ϑ here: its elements are s + ϑ·s′ with position pos(s + ϑ·s′) = s (`TrivSqZeroExt.fst`) and velocity vel(s + ϑ·s′) = s′ (`TrivSqZeroExt.snd`). pos is a ring homomorphism and vel(z·z′) = pos(z)·vel(z′) + vel(z)·pos(z′). The letter ε is kept for exponents of counts.
- **Quotients.** Quotients u/z of tuples are taken coordinatewise, with the value 0 where z_f = 0, as in the base.
- **The degree parameter.** For d ∈ ℕ put t = 2d + 4, g_d = t^(4(d+2)) and G_d = 2^(2·g_d); then d < t^6 < g_d < G_d. ℤ[a] is the ring of integer polynomials in the variables a_0, …, a_d, and members of a finite subset 𝒟 ⊆ ℤ[a] are written f.
- **Letters.** α denotes an algebraic number, j ∈ {0, 1} an integer shift, k ⊆ F a pair of number fields and q the place of k below a place w of F, σ a growth scale and s its level, C a real constant in a count, and R(g, {m}, η, H) the set of rigid points of the base with constants {m}. The letter e denotes Euler's number, and e(w | q) a ramification index; no other object is named e.
- **The statement 𝒮.** 𝒮 is the proposition stated in the base roadmap (its §3.1). The theorems of Sections 8.4, 11.1–11.3 and 13.1–13.6 assume it and say so in their statements; every other statement here holds without it.
- **Lettered statements.** Within each layer the principal subjects carry the letters (a), (b), … in order, and each letter stands in the heading of the section that treats it: 7(b) is 7.11, 8(a) is 8.2 and 13(e) is 13.5, the forms (a′)–(e′) being 13.6. Sections without a letter, such as 7.2–7.10 and 8.1, stand next to the lettered ones.
- **Generality.** Layer 7 holds over every pair of number fields k ⊆ F of relative degree at most d, at every place. The counts of Layers 11–13 hold for every algebraically closed field A of characteristic 0, and those of Sections 11.1 and 11.2 for every growth scale; the forms for the scale σ_X of the base are their instances.
- **Sources.** LSABC26 is a Lean development at a fixed commit. It is cited by the path of a file below its folder src/ (Statements.lean at its root) and the name of a declaration in that file. Its definitions are hand-made and it has not been refereed; it is cited for definitions, statements and proof routes, and the statements here are self-contained.
- **Routes.** Every route below is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier sections of this one. This roadmap plans no proof of 𝒮.
- **Formal statements.** `Suggested.lean` states the headline theorems of the Summary, 9.1 (`exists_isRelativeMinimum_adjoin_eq_top_absLogHeight_le`), 11.3 (`finite_and_ncard_fieldsUnramifiedOutside_le`), 12.3 (`card_pow_eq_one_classGroup_le_pow_mul_ncard`), 13.4 (`finite_and_ncard_satisfiesIndexCondition_le`) and 13.5 (`card_pow_eq_one_classGroup_le_fieldCountConstant`), and two further end theorems, the discriminant bound 10.1 (`log_rootDiscr_le_of_isUnramifiedIn_of_not_mem`) and the count 13.2 (`finite_and_ncard_embeddedFields_discr_eq_le`) of fields of a given discriminant, with relative minima as `IsRelativeMinimum` (8.1); the conditional ones take 𝒮 as the hypothesis `ShortTangentStatement`. A roadmap's Lean file imports no other roadmap's, so the file repeats, with the same values, the definitions of the base that these statements need: `ShortTangentStatement` with `placeOrd` (at a prime, Tau Ceti's `Valuation.ord` of the valuation at the prime), `placeStep`, `placeAbs` (at a prime, Tau Ceti's `NumberField.FinitePlace.relativeAbsValue` over ℚ), `HasSizeOver`, `IsRelationOfSize`, `tangentSpaceOfRelations`, `HasRelationOfDegreeHeight`, `logTangentNorm`, `IsShortAt` and `HasShortFamily`; and it writes the counted objects of the base as `embeddedFields` (embedded fields of degree at most d), `fieldsUnramifiedOutside` (the sets U(d, m)), `embeddedDiscr` (the discriminant of an embedded field), `embeddingIndex` (the index ind(K, γ), as [K:ℚ] minus the number of orbits on Hom(K, A)), `SatisfiesIndexCondition` (the condition Ind(a)) and `fieldCountConstant` (the constant A(d, n), with B(d, l, n) = A(d·l + 1, n)). 13.2 follows from 11.3 in a few lines, as a field with abs(disc K) = D is unramified outside D, and is stated for itself, the number of fields sharing one discriminant being a question of its own. The other targets, among them the consequences 13.1 (11.3 read through the primes dividing the discriminant), 13.3 (13.4 at a = 1) and 13.6 (13.1–13.5 at an n with 1/n < ε), the steps of Layers 7 and 8, their API and the Checks, are stated in this README only.

## Layer 7: Derivative minors and the velocity of a root

A number field has no nonzero derivations. This layer replaces the derivative of an algebraic number x by the velocity of x as a root of its minimal polynomial when the coefficients move along a tangent vector to the small relations among a fixed finite set of polynomial expressions in them, the derivative minors. The velocity is measured place by place through slow sets of dual numbers. Throughout, d ∈ ℕ is fixed and t, g_d, G_d are as in the Conventions.

### 7.1 (a) Derivative minors and the arithmetic derivation

A *minor set* for d is a finite set 𝒟 ⊆ ℤ[a] that contains a_0, …, a_d and whose members have size t^6 (sizes as in EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2). Let k ⊆ F be number fields, x ∈ F, and μ = Σ_i μ_i·X^i the minimal polynomial of x over k (Mathlib `minpoly`), with μ_i = 0 above its degree. For a minor set 𝒟 the *derivative minors* of x over k are the numbers z_f = f(μ_0, …, μ_d) ∈ k, f ∈ 𝒟; so z_(a_i) = μ_i, and the coefficients of μ above d are not used when deg μ > d. For u ∈ k^𝒟 the *arithmetic derivation* of x along u is

    δ(x, u) = −(d!)²·(Σ_(i≤d) u_(a_i)·x^i) / μ′(x) ∈ F,

where μ′(x) ≠ 0 because μ is separable (characteristic 0). Prove:

- δ(x, ·) is k-linear, and depends on x only through μ: if ψ : k(x) → F′ is a k-embedding, then δ(ψ(x), u) = ψ(δ(x, u)).
- If x ∈ k, then μ = X − x, z_(a_0) = −x, z_(a_1) = 1 (for d ≥ 1), and δ(x, u) = −(d!)²·(u_(a_0) + u_(a_1)·x + … + u_(a_d)·x^d).
- (*The derivation is the velocity of a moving root.*) Put ν = Σ_(i≤d) u_(a_i)·X^i ∈ k[X] and p = μ + ϑ·(d!)²·ν over k[ϑ]. Then x + ϑ·δ(x, u) is a root of p in F[ϑ], and it is the only root with position x.

(LSABC26: New/Vojta/RootVelocity/Main.lean, Abc.Relative.derivativeMinorBound, Abc.Relative.velocityLoss, Abc.Relative.derivativeMinor, Abc.Relative.rootVelocity, Vojta.arithmeticDerivation.)

Route. Linearity and naturality are read off the formula, an embedding carrying μ′(x) to μ′(ψ(x)) since μ has coefficients in k. For the root: p(x + ϑ·y) = μ(x) + ϑ·(μ′(x)·y + (d!)²·ν(x)) for y ∈ F, which vanishes exactly when y = −(d!)²·ν(x)/μ′(x).

*Needs:* EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2; Mathlib `minpoly`, `minpoly.aeval`, `Polynomial.derivative`, `Polynomial.Separable`, `DualNumber`.

**Checks.**

- The sign and the factor (d!)²: for d = 2, k = ℚ and x = √2, μ = X² − 2 and the vector u with u_(a_0) = 1 and all other coordinates 0 (the constant coefficient moving up), δ(√2, u) = −4/(2√2) = −√2. This is (2!)² times the derivative −1/(2√2) of the root of X² − 2 + y at y = 0; a definition without the minus sign gives √2, and one without the factor (d!)² gives −1/(2√2).
- For x = 3 ∈ ℚ and d = 1: z_(a_0) = −3, z_(a_1) = 1 and δ(3, u) = −(u_(a_0) + 3·u_(a_1)): moving the constant coefficient by u_(a_0) moves the root by −u_(a_0).

### 7.2 Dual numbers, rescaling and slow sets

Let F be a number field, w a place of F, c ∈ F and r a real number. For a ∈ F let [a]_c = a + ϑ·c·ord_w(a)·a ∈ F[ϑ], the rescaling of a with pole c. A set Z ⊆ F[ϑ] is *slow for (w, c, r)* if every a ∈ F with |a·pos(z)|_w ≤ 1 for all z ∈ Z has |vel([a]_c·z)|_w ≤ r for all z ∈ Z. Prove:

- (i) Rescaling is multiplicative: [a·b]_c = [a]_c·[b]_c, [1]_c = 1, [0]_c = 0, and [a]_c = a at an infinite place.
- (ii) Monotonicity and sign. A set slow for (w, c, r) is slow for (w, c, r′) for every r′ ≥ r, and a nonempty slow set has r ≥ 0.
- (iii) Scaling at infinity. If {z} is slow for (w, c, r) and |a·pos(z)|_w ≤ n^(arch_w) for an integer n ≥ 1, then |vel([a]_c·z)|_w ≤ n^(arch_w)·r.
- (iv) One number. Let s ≠ 0 and |c|_w ≤ exp(step_w)·r. Then {s + ϑ·s′} is slow for (w, c, r) if and only if |s′/s − c·ord_w(s)|_w ≤ r. The set {ϑ·s′} is slow for (w, c, r) if and only if s′ = 0 and r ≥ 0.

(LSABC26: New/Vojta/TangentLifting/Defs.lean, Vojta.TangentLift.withLogDeriv, Vojta.TangentLift.IsSlow, Vojta.TangentLift.IsSlow.mono, Vojta.TangentLift.IsSlow.nonneg, Vojta.TangentLift.isSlow_singleton_iff; New/Vojta/TangentLifting/SlowFamilies.lean, Vojta.TangentLift.IsSlow.abs_snd_le_pow_arch_mul.)

Route.

- (i) [a]·[b] = ab + ϑ·c·(ord_w(a) + ord_w(b))·ab, and ord_w(ab) = ord_w(a) + ord_w(b) for a, b ≠ 0 (at a prime, Tau Ceti `Valuation.ord_mul`, the valuation at the prime vanishing only at 0); both sides are 0 when a or b is 0. At an infinite place ord_w = 0.
- (ii) Take a = 0.
- (iii) At a prime arch_w = 0. At an infinite place apply the definition to a/n, for which [a/n]_c = a/n.
- (iv) For "only if" take a = 1/s: vel([1/s]_c·(s + ϑ·s′)) = s′/s − c·ord_w(s). For "if", r ≥ 0, and for a ≠ 0 with |a·s|_w ≤ 1 write vel([a]_c·(s + ϑ·s′)) = as·(s′/s − c·ord_w(s)) + as·c·ord_w(as). The first term has absolute value at most r. The second is 0 at an infinite place or when |as|_w = 1; otherwise w is a prime, |as|_w ≤ exp(−step_w) (the nonzero values of |·|_w form the group exp(step_w·ℤ), EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1) and |ord_w(as)|_w ≤ 1, so it has absolute value at most exp(−step_w)·|c|_w ≤ r; the ultrametric inequality ends the proof. For {ϑ·s′} every a is allowed, and |a·s′|_w ≤ r for all a forces s′ = 0.

*Needs:* EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1; Mathlib `DualNumber`, `TrivSqZeroExt.fst`, `TrivSqZeroExt.snd`, `IsNonarchimedean`; Tau Ceti `Valuation.ord_mul`.

**Checks.**

- Members of a slow set need not be slow. Over ℚ at the prime 2, with c = 0 and r = 1, the set {1, 4 + ϑ} is slow: the member 1 restricts a to |a|_2 ≤ 1, and then |vel(a·(4 + ϑ))|_2 = |a|_2 ≤ 1. Its member {4 + ϑ} is not: a = 1/4 is allowed and gives the velocity 1/4, of 2-adic absolute value 4.
- The rescaling matters. Over ℚ at a prime p, with c = 1 and r = 1/p, the set {p + ϑ·p} is slow by (iv), as p/p − 1·ord_p(p) = 0 and |1|_p = 1 = exp(step_p)·r. Without rescaling, a = 1/p would give vel(a·(p + ϑ·p)) = 1, of absolute value 1 > r; with it, [1/p]_1·(p + ϑ·p) = 1 has velocity 0.
- At the infinite place of ℚ with c = 0, {2 + ϑ} is slow for r exactly when r ≥ 1/2, the largest allowed a being 1/2.

### 7.3 Slow evaluations of polynomial families

Let F, w, c, r be as in 7.2, y ∈ F, and (P_i)_(i∈ι) a finite family of polynomials over F[ϑ]. The family *has a slow evaluation at y for (w, c, r)* if for all a_i ∈ F with |a_i·pos(P_i(y))|_w ≤ 1 (i ∈ ι) there is an F[ϑ]-linear map λ : F[ϑ][X] → F[ϑ] with pos(λ(Q)) = pos(Q(y)) for every Q and |vel(λ(∏_(i∈I) [a_i]_c·P_i))|_w ≤ r for every I ⊆ ι. Prove:

- A subfamily of a family with a slow evaluation at y has one, for the same (w, c, r): take a_i = 0 outside the subfamily.
- Slow evaluations are monotone in r, and the empty family has a slow evaluation at y if and only if r ≥ 0 (λ = evaluation at y).

(LSABC26: New/Vojta/TangentLifting/MovingSpaces.lean, Vojta.TangentLift.HasSlowEvaluation, Vojta.TangentLift.HasSlowEvaluation.mul_le, Vojta.TangentLift.HasSlowEvaluation.comp.)

*Needs:* §7.2; Mathlib `Module.Dual`, `Polynomial.eval`.

**Checks.**

- The map λ may depend on the a_i, and must. Over ℚ at a prime p, with c = 1, y = p and the one polynomial X: evaluation at p gives, for a = 1/p, the velocity vel([1/p]_1·p) = −1. For each allowed a the map λ with λ(1) = 1 and λ(X) = p − ϑ·ord_p(a)·p gives vel([a]_1·λ(X)) = 0. So {X} has a slow evaluation at p for every r ≥ 0, though evaluation at p is not one for r < 1.

### 7.4 Further rules for sizes

Sizes are those of EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2. These rules belong with that section, in the layer of that roadmap on places, sizes and tangent spaces (its Layer 2), and are stated here in a section of their own. Let R be a commutative ring and S ⊆ R. Prove:

- (i) A sum of at most 2^k elements of size g over S has size g + k, and a product of n elements of size g has size n·g; −y has the size of y.
- (ii) The determinant of an n × n matrix whose entries have size g over S has size n·(g + n).
- (iii) If S has n elements, at most 2^((g+2)·(g+1)^n) elements of R have size g over S.
- (iv) A polynomial over R in a variable X that has size g over S ∪ {X} has coefficients of size g over S. For j ∈ {0, 1} and l < d, the l-th derivatives of X − j and of Σ_(i≤d) a_i·X^i have size (2d+1)(2d+2) over {a_0, …, a_d, X}.

(LSABC26: Lib/Elimination/Ball.lean, Size.sum_mem_smallPolyValues_add, Size.prod_mem_smallPolyValues_mul, Size.neg_mem_smallPolyValues, Size.det_mem_smallPolyValues_of_le, Size.ncard_smallPolyValues_le; Lib/Elimination/Polynomial/Ball.lean, Size.polynomial_coeff_mem_smallPolyValues; Lib/Elimination/Root/Derivative.lean, Size.iterate_derivative_mem_smallPolyValues; Lib/Elimination/Polynomial/Combination.lean; Lib/Polynomial/Multivariate/TotalDegree.lean.)

Route.

- (i) Pair the terms repeatedly: a sum of two elements of size g′ has size g′ + 1 (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2), and k steps of pairing take 2^k terms to one. Under products, total degrees are subadditive and the sums of absolute values of coefficients are submultiplicative.
- (ii) The determinant is a sum of n! ≤ 2^(n²) signed products of n entries, each of size n·g by (i).
- (iii) An element of size g over S is the value at S of an integer polynomial in n variables of total degree at most g whose coefficients have absolute values adding up to at most 2^g (renaming variables, §2.2 of the base). Such a polynomial has at most (g+1)^n monomials, each with one of at most 2^(g+1) + 1 ≤ 2^(g+2) coefficients.
- (iv) Collect the coefficient of X^l. The l-th derivative of Σ_i a_i·X^i is Σ_(i≥l) (i!/(i−l)!)·a_i·X^(i−l), of total degree at most d + 1 and with coefficients adding up to at most (d+1)! ≤ 2^((2d+1)(2d+2)); those of X − j are X − j, 1 and 0.

*Needs:* EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2; Mathlib `Matrix.det_apply`, `MvPolynomial.totalDegree`.

**Checks.**

- In R = ℤ[y], over the one-element set S = {y}, the elements of size 0 are −1, 0 and 1, three values within the bound 2^((0+2)·1) = 4 of (iii).
- The rule (i) cannot keep the size: in R = ℤ, over S = ∅, 1 + 1 = 2 has size 1 and not size 0, since 2 > 2^0. In a ring of characteristic 2 or 3, 2 equals 0 or −1 and has size 0.

### 7.5 Slow rows from slow maximal minors

Let F, w, c, r be as in 7.2. Let M be a matrix over F[ϑ] with n rows and a finite set of columns, and for each map κ from {1, …, n} to the columns let Δ_κ be the determinant of the columns κ(1), …, κ(n). If the set of all Δ_κ is slow for (w, c, r) and some pos(Δ_κ) ≠ 0, then for every y ∈ F^n there is v ∈ F[ϑ]^n with pos(v) = y such that the entries of the row v·M form a slow set for (w, c, n^(arch_w)·r). (LSABC26: New/Vojta/TangentLifting/MovingSpaces.lean, Vojta.TangentLift.IsSlow.exists_isSlow_vecMul; Lib/LinearAlgebra/Determinant/BestBasis.lean.)

Route.

- Choose κ with |pos(Δ_κ)|_w largest and put γ = pos(Δ_κ) ≠ 0. For a ∈ F with |a|_w ≤ 1 the scalar a/γ brings every pos(Δ_κ′) to absolute value at most 1, so |vel([a/γ]_c·Δ_κ′)|_w ≤ r for every κ′ (∗).
- Let N be the square matrix of the columns κ(1), …, κ(n), so det N = Δ_κ. Put x = y·pos(N) and v = ([x_1/γ]_c, …, [x_n/γ]_c)·adj(N) (Mathlib `Matrix.adjugate`). Then pos(v) = y·pos(N)·adj(pos(N))/γ = y (Mathlib `Matrix.mul_adjugate`).
- By Cramer's rule (Mathlib `Matrix.cramer_eq_adjugate_mulVec`, `Matrix.cramer_apply`) the entry of v·M at a column J is Σ_l [x_l/γ]_c·Δ_(κ[l→J]), where κ[l→J] takes the value J at l and agrees with κ elsewhere. The position of the entry at the column κ(l) is x_l.
- Let a bring the positions of all entries of v·M to absolute value at most 1. Then |a·x_l|_w ≤ 1 for every l, and by 7.2(i) vel([a]_c·(v·M)_J) = Σ_l vel([a·x_l/γ]_c·Δ_(κ[l→J])), a sum of n terms of absolute value at most r by (∗).

*Needs:* §7.2; Mathlib `Matrix.adjugate`, `Matrix.mul_adjugate`, `Matrix.cramer_eq_adjugate_mulVec`, `Matrix.cramer_apply`.

**Checks.**

- For n = 1 the minors are the entries themselves, and the conclusion says that the entries of v·M, for a suitable v of position y, are slow for (w, c, r): the factor n^(arch_w) is 1.

### 7.6 Slow evaluations from slow determinants

Let F, w, c, r be as in 7.2, p_i ∈ F[ϑ][X] for i in a finite set ι, and N ∈ ℕ with N ≥ Σ_i deg p_i. For ζ ∈ F^ι and η ∈ F let M(ζ, η) be the matrix with the rows 0, …, N whose columns list, for each I ⊆ ι, the coefficients of ∏_(i∈I) [ζ_i]_c·p_i, and for each l ≤ N the vector [η]_c times the l-th unit vector. If for all ζ and η the determinants of the (N+1) × (N+1) minors of M(ζ, η), as in 7.5, form a slow set for (w, c, r), then the p_i have a slow evaluation at every y ∈ F for (w, c, (N+1)^(arch_w)·r). (LSABC26: New/Vojta/TangentLifting/MovingSpaces.lean, Vojta.TangentLift.coeffMatrix and Vojta.TangentLift.exists_dual_isSlow; New/Vojta/TangentLifting/ScalingFactors.lean, Vojta.TangentLift.IsScaledByMonomials.hasSlowEvaluation.)

Route.

- Let |a_i·pos(p_i(y))|_w ≤ 1 for every i. Take l₀ ≤ N with |y^(l₀)|_w largest (y^0 = 1, so y^(l₀) ≠ 0), η = y^(−l₀) and M = M(a, η). The minor of the unit columns has determinant [η]_c^(N+1), of position η^(N+1) ≠ 0.
- 7.5, applied to the vector (y^0, …, y^N), gives y′ ∈ F[ϑ]^(N+1) with pos(y′_l) = y^l such that the entries of y′·M are slow for (w, c, (N+1)^(arch_w)·r).
- For Q = Σ_l q_l·X^l put λ(Q) = Q(y) + Σ_(l≤N) (y′_l − y^l)·q_l. It is F[ϑ]-linear, pos(λ(Q)) = pos(Q(y)), and λ(∏_(i∈I) [a_i]_c·p_i) is the entry of y′·M at the column I, as that product has degree at most N.
- The positions of the entries of y′·M are the ∏_(i∈I) a_i·pos(p_i(y)) and the y^l/y^(l₀), all of absolute value at most 1; so a = 1 is allowed in the definition of a slow set, and [1]_c = 1.

*Needs:* §§7.2, 7.3 and 7.5.

**Checks.**

- For ι empty and N = 0 the matrix has the one row (1, [η]_c), and the conclusion is the slow evaluation of the empty family, which holds exactly when r ≥ 0 (7.3); the hypothesis gives r ≥ 0 by 7.2(ii).

### 7.7 Few sums control many elements

Let R be a commutative ring, S ⊆ R a set of n elements, m and g naturals with 50·(n+1)² ≤ m and g ≤ 4m, and x_p ∈ R (p ∈ J, a finite set with #J ≤ 2^g) of size g over S. Then there are subsets I_1, …, I_m ⊆ J such that, for every ring homomorphism χ from R to a field with an absolute value v and every real ρ, if v(χ(Σ_(p′∈I_i) x_(p′))) ≤ ρ for every i, then v(χ(x_p)) ≤ (2^((m+3)·#J))^(arch(v))·ρ for every p ∈ J. (LSABC26: Lib/Elimination/Arithmetic/FewCombinations.lean, Size.exists_sums_forall_abs_le, Size.exists_choice_forall_abs_le, Size.mul_add_two_pow_lt_two_pow.)

Route.

- (i) If g′ ≤ 8m, then (m·(g′+1) + 2)^(n+1) < 2^m. With k = 4(n+1): m·(g′+1) + 2 ≤ 9m², so k⁴·(m·(g′+1) + 2) ≤ (3k²m)² ≤ m⁴ < (m+1)⁴, as 3k² = 48(n+1)² ≤ m; raising to the power n + 1 gives k^k·(m·(g′+1) + 2)^(n+1) < (m+1)^k, and m + 1 ≤ k·(⌊m/k⌋ + 1) ≤ k·2^⌊m/k⌋ gives (m+1)^k ≤ k^k·2^m.
- (ii) Let u_i⁰, u_i¹ (1 ≤ i ≤ m) have size g′ ≤ 8m over S. Then there is b ∈ {0, 1}^m, independent of χ and v, such that for every χ and v some i has v(χ(u_i^(b_i))) ≤ (2^(m+1))^(arch(v))·v(χ(u_i^(1−b_i))). For A ⊆ {0, 1}^m the sum Σ_(β∈A) ∏_i u_i^(β_i) has size G = m + m·g′ (7.4(i)); there are 2^(2^m) sets A and, by 7.4(iii) and (i), fewer than 2^(2^m) elements of size G over S. So two sets A ≠ B give equal sums; let b ∈ A ∖ B (exchanging A and B if needed). With M(β) = ∏_i χ(u_i^(β_i)), M(b) is a signed sum of fewer than 2^(m+1) of the M(β′), β′ ≠ b. If every i had v(χ(u_i^(b_i))) > (2^(m+1))^(arch(v))·v(χ(u_i^(1−b_i))), then M(b) ≠ 0 and every v(M(β′)) would be smaller than v(M(b)) by more than that factor, at an index where β′ and b differ: a contradiction.
- (iii) Induction on J; for J empty take every I_i empty. Let the I_i serve J and let p ∉ J. The elements u_i⁰ = Σ_(p′∈I_i) x_(p′) and u_i¹ = u_i⁰ + x_p have size 2g ≤ 8m (7.4(i)). Take b from (ii) and put I′_i = I_i if b_i = 1, I′_i = I_i ∪ {p} if b_i = 0; the sum over I′_i is u_i^(1−b_i). If these sums have v(χ(·)) ≤ ρ, then the i of (ii) bounds both u_i⁰ and u_i¹, so v(χ(x_p)) ≤ (2^(m+2))^(arch(v))·ρ and every u_i⁰ has v(χ(u_i⁰)) ≤ (2^(m+3))^(arch(v))·ρ; the induction hypothesis bounds the x_(p′), p′ ∈ J, by (2^((m+3)·(#J+1)))^(arch(v))·ρ.

*Needs:* §7.4; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2; Mathlib `AbsoluteValue`, `IsNonarchimedean`.

**Checks.**

- The bound of (i) needs m large against n: for n = 0, m = 1 and g′ = 8, m·(g′+1) + 2 = 11 exceeds 2^1, and the pigeonhole of (ii) has no room. The route proves (i) for every n; at the threshold m = 50(n+1)² and g′ = 8m an exact computation confirms it, for instance for n ≤ 11, with at least 35 bits to spare (at n = 0, 50·401 + 2 = 20052 < 2^50).

### 7.8 Slow integer families from few slow sums

Let V be a finite set of variables, g a natural with g ≥ 200·(#V+1)², and Δ_κ ∈ ℤ[V] (κ ∈ P, a finite set with #P ≤ 2^g) of size g over V. Then there are g polynomials Q_1, …, Q_g ∈ ℤ[V] of size 2g such that, for every number field F, place w of F, c ∈ F, real r and ring homomorphism ψ : ℤ[V] → F[ϑ]: if every {ψ(Q_i)} is slow for (w, c, r), then {ψ(Δ_κ) : κ ∈ P} is slow for (w, c, exp(2^(3g)·arch_w)·r). (LSABC26: New/Vojta/TangentLifting/SlowFamilies.lean, Vojta.TangentLift.exists_isSlow, Vojta.TangentLift.exists_polynomial_eq_snd_mul.)

Route.

- For Q ∈ ℤ[V] let Q^♯ = X_∗·Q + Σ_(v∈V) X_(v′)·∂Q/∂X_v, in the 2·#V + 1 variables X_v, X_(v′), X_∗ (Mathlib `MvPolynomial.pderiv`). It is additive in Q, and of size 2g + 2 when Q has size g: its degree is at most g + 1 and its coefficients add up to at most (g+1)·2^g.
- For ψ and α̂ ∈ F[ϑ] let χ be the ring homomorphism to F with X_v ↦ pos(ψ(X_v)), X_(v′) ↦ pos(α̂)·vel(ψ(X_v)) and X_∗ ↦ vel(α̂). Then χ(Q^♯) = vel(α̂·ψ(Q)) for every Q, because vel(ψ(Q)) = Σ_v vel(ψ(X_v))·(∂Q/∂X_v)(pos∘ψ), the first-order Taylor formula in dual numbers.
- Apply 7.7 to the Δ_κ^♯, of size 2g + 2 ≤ 4g over the 2·#V + 1 variables, with m = g (50·(2·#V+2)² = 200·(#V+1)² ≤ g); it gives I_1, …, I_g ⊆ P. Put Q_i = Σ_(κ∈I_i) Δ_κ, of size 2g by 7.4(i).
- Let every {ψ(Q_i)} be slow and |a·pos(ψ(Δ_κ))|_w ≤ 1 for every κ. Then |a·pos(ψ(Q_i))|_w ≤ (2^g)^(arch_w), so |vel([a]_c·ψ(Q_i))|_w ≤ (2^g)^(arch_w)·r by 7.2(iii). These velocities are χ(Q_i^♯) for α̂ = [a]_c, so 7.7 gives |vel([a]_c·ψ(Δ_κ))|_w ≤ (2^((g+3)·2^g + g))^(arch_w)·r, and (g+3)·2^g + g ≤ 2^(3g).

*Needs:* §§7.2, 7.4 and 7.7; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2; Mathlib `MvPolynomial.pderiv`, `DualNumber`.

**Checks.**

- The numerical step needs g ≥ 2: (g+3)·2^g + g ≤ 2^(3g) holds for every g ≥ 2 and fails at g = 1 (9 > 8); the hypothesis g ≥ 200·(#V+1)² ≥ 200 keeps away from it.

### 7.9 Slow evaluations of integer polynomial families

Let V be a finite set of variables, P_i (i ∈ ι, #ι = n_ι) polynomials in X over ℤ[V] of degree at most d in X and of size g over V ∪ {X}, and b a natural with 200·(#V+1)² ≤ b and (n_ι·d + 1)·(n_ι·(g+1) + n_ι·d + 1) ≤ b. Then there is a set 𝒫 of at most (n_ι·d + 2)^(n_ι+1)·b integer polynomials of size 2b in V such that, for every number field F, place w of F, c ∈ F, real r and ring homomorphism ψ : ℤ[V] → F[ϑ]: if {ψ(Q)} is slow for (w, c, r) for every Q ∈ 𝒫, then for every y ∈ F the polynomials ψ(P_i), ψ applied to the coefficients, have a slow evaluation at y for (w, c, exp(2^(4b)·arch_w)·r). (LSABC26: New/Vojta/TangentLifting/ScalingFactors.lean, Vojta.TangentLift.exists_hasSlowEvaluation_of_card, Vojta.TangentLift.exists_hasSlowEvaluation_of_exponents; New/Vojta/TangentLifting/SlowFamilies.lean, Vojta.TangentLift.exists_isSlow_scaled_maximalMinor.)

Route.

- Put N = n_ι·d. Let M be the matrix over ℤ[V] with the rows 0, …, N whose columns list the coefficients of ∏_(i∈I) P_i for each I ⊆ ι, and the N + 1 unit vectors. Its entries have size n_ι·g (7.4(i), (iv)), so its maximal minors Δ_κ have size (N+1)·(n_ι·g + N + 1) ≤ b (7.4(ii)).
- The class of a column choice κ records, for each i ∈ ι, the number of rows sent to a column I ∋ i, and the number of rows sent to a unit column: there are at most (N+2)^(n_ι+1) classes and at most (2^(n_ι) + N + 1)^(N+1) ≤ 2^b choices. Let 𝒫 be the union over the classes of the b polynomials that 7.8, with b for g, gives for the Δ_κ of that class.
- For ζ ∈ F^ι and η ∈ F the matrix M(ζ, η) of 7.6 for the p_i = ψ(P_i) is ψ(M) with the column I multiplied by [∏_(i∈I) ζ_i]_c and the unit columns by [η]_c; by 7.2(i) its minor at κ is [τ]_c·ψ(Δ_κ), where τ ∈ F, a product of powers of η and the ζ_i, depends only on the class of κ.
- If a brings the positions of all these minors to absolute value at most 1, then a·τ does so for the ψ(Δ_κ′) of one class, and 7.8 gives |vel([a·τ]_c·ψ(Δ_κ))|_w ≤ exp(2^(3b)·arch_w)·r. So the minors of M(ζ, η) are slow, and 7.6 gives the slow evaluation, as (N+1)^(arch_w)·exp(2^(3b)·arch_w) ≤ exp(2^(4b)·arch_w).

*Needs:* §§7.2, 7.3, 7.4, 7.6 and 7.8; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2.

**Checks.**

- For the family that 7.11 uses (n_ι = 2d, V = {a_0, …, a_d}, g = (2d+1)(2d+2), b = t^5) the hypotheses hold for every d, since 200·(d+2)² = 50·t² ≤ t^5 and (2d²+1)·(8d³ + 14d² + 6d + 1) ≤ (t²/2)·t³; at d = 1 the numbers are 1800 ≤ 7776 and 3·29 = 87 ≤ 7776.

### 7.10 The velocity of a simple root

Let F, w, c, r be as in 7.2, d ≥ 1, g a natural with g ≥ 4·(d+1)², j ∈ F, Q ∈ F[ϑ][X] of degree at most d, and x̂ ∈ F[ϑ] with Q(x̂) = 0 and pos(Q′(x̂)) ≠ 0. If the family formed by X − j and the derivatives Q^(l), 0 ≤ l < d, has a slow evaluation at pos(x̂) for (w, c, r), then {x̂ − j} is slow for (w, c, exp(2^g·arch_w)·r/|d!|_w). (LSABC26: New/Vojta/TangentLifting/OneVariable.lean, Vojta.TangentLift.isSlow_of_newtonStep_le and Vojta.TangentLift.exists_forall_isSlow; Lib/Valuation/Polynomial/TaylorRelation.lean.)

Route. This form, for X − j and one moving polynomial, is this roadmap's; the source compares two polynomials under a condition on their values and derivatives.

- Let y = pos(x̂) and a ∈ F with |a·(y − j)|_w ≤ 1; the goal is a bound for θ = vel([a]_c·(x̂ − j)). Let Q̄ ∈ F[X] be Q modulo ϑ, so Q̄(y) = 0 ≠ Q̄′(y), and expand Q̄ at y (Mathlib `Polynomial.taylor`): Q̄ = Σ_(m≥1) β_m·ξ^m with ξ = X − y and β_1 ≠ 0. Let 1 = s_1 < … < s_(n+1) be the m with β_m ≠ 0, so n < d, and s_0 = 0.
- Take ν ≠ 0 with |a|_w ≤ |ν·β_1|_w, γ_0 = 1, γ_m = ν·β_(s_m) and u_m = γ_m·ξ^(s_m) for 0 ≤ m ≤ n + 1. Put ℓ_0 = a·(X − j), ℓ_1 = ν·Q̄ and ℓ_i = ν·Q̄^(s_(i−1))/(s_(i−1)!·γ_(i−1)) for 2 ≤ i ≤ n + 1, and π(0) = 0, π(i) = i − 1 for i ≥ 1. Then ℓ_i·u_(π(i)) = Σ_m T_(i,m)·u_m for a matrix T of size n + 2 with T_(i,m) = 0 for m < π(i) and T_(i,π(i)) = ℓ_i(y), of absolute value at most 1: its rows are (a·(y − j), a/γ_1, 0, …, 0), (0, 1, …, 1) and, for i ≥ 2, the binomial coefficients T_(i,m) = C(s_m, s_(i−1)).
- For elements Z_0, …, Z_(n+1) of a commutative F-algebra let Φ(Z) be the determinant of T with Z_i subtracted from the entry (i, π(i)); then Φ(Z) = Σ_I τ′_I·∏_(i∈I) Z_i with τ′_I ∈ F. (α) Φ(ℓ_0, …, ℓ_(n+1)) = 0 in F[X], since that matrix kills the vector (u_m) ≠ 0 over the domain F[X]. (β) If pos(Z_i) = ℓ_i(y) for every i and vel(Z_1) = 0, then vel(Φ(Z)) = −f_T·vel(Z_0) with f_T = ∏_(i=1)^(n+1) C(s_i, s_(i−1)): the first column is (−ϑ·vel(Z_0), 0, …, 0) and the complementary minor is triangular modulo ϑ with diagonal T_(i,i). (γ) f_T divides s_(n+1)!, hence d!; put τ_I = −(d!/f_T)·τ′_I. Then |τ_I|_w ≤ (2^(3(d+1)²))^(arch_w), as the order is at most d + 1 and (d+1)!·2^(d(d+1))·d! ≤ 2^(3(d+1)²).
- Let ℓ̂_0 = [a]_c·(X − j) and ℓ̂_i = [ν_i]_c·Q^(s_(i−1)) for i ≥ 1, ν_i the scalar of ℓ_i. They are rescaled members of the family with positions of absolute value at most 1 at y, so the slow evaluation gives λ with |vel(λ(∏_(i∈I) ℓ̂_i))|_w ≤ r for all I. By (α), E = Σ_I τ_I·∏_(i∈I) ℓ̂_i is ϑ times a polynomial G over F, so vel(E(x̂)) = G(y) = vel(λ(E)), of absolute value at most (2^(n+2)·2^(3(d+1)²))^(arch_w)·r ≤ (2^g)^(arch_w)·r. On the other side E(x̂) = Σ_I τ_I·∏_(i∈I) Z_i with Z_i = ℓ̂_i(x̂), Z_1 = [ν]_c·Q(x̂) = 0 and vel(Z_0) = θ, so vel(E(x̂)) = d!·θ by (β). Hence |θ|_w ≤ (2^g)^(arch_w)·r/|d!|_w ≤ exp(2^g·arch_w)·r/|d!|_w.

*Needs:* §§7.2 and 7.3; Mathlib `Polynomial.taylor`, `Polynomial.derivative`, `Matrix.det_apply`, `Nat.choose`.

**Checks.**

- What is bounded is a logarithmic derivative. For d = 1 the family is X − j and Q itself; for Q = X − x̂ with x̂ = x + ϑ·x′, x ≠ j and c = 0, the conclusion at the allowed a = 1/(x − j) reads |x′/(x − j)|_w ≤ exp(2^g·arch_w)·r, a bound for the velocity of x − j relative to its position and not for x′ itself.
- The factor 1/|d!|_w exceeds 1 only at the primes p ≤ d, where |d!|_p < 1: at an infinite place it is 1/d! ≤ 1, and at a prime p > d it is 1.

### 7.11 (b) Admissible sets of derivative minors

A minor set 𝒟 for d (7.1) is *admissible* if #𝒟 ≤ g_d and the following holds. For all number fields k ⊆ F with [F:k] ≤ d, every place w of F with q the place of k below it, every real r and every c ∈ k with |c|_q ≤ exp(step_w)·r, there is c′ ∈ F with |c′|_w ≤ exp(arch_w·G_d)·|c|_q such that, for every x ∈ F with derivative minors z over k, every u in the tangent space 𝒯_(g_d)(z) formed over k (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3) with |u_f/z_f − c·ord_q(z_f)|_q ≤ r for every f ∈ 𝒟, and every j ∈ {0, 1}, the set {(x − j) + ϑ·δ(x, u)} is slow for (w, c′, exp(arch_w·G_d)·r). Unfolded: every a ∈ F with |a·(x − j)|_w ≤ 1 has |a·δ(x, u) + c′·ord_w(a)·a·(x − j)|_w ≤ exp(arch_w·G_d)·r.

Prove that for every d ∈ ℕ there is an admissible minor set for d. (LSABC26: New/Vojta/RootVelocity/Main.lean, Abc.Relative.exists_hasSlowEvaluation_pair, Abc.Relative.genericDerivativeMinors, Abc.Relative.card_genericDerivativeMinors_le, Abc.Relative.polySizeLE_genericDerivativeMinors, Vojta.exists_isSlow_arithmeticDerivation; New/Vojta/RootVelocity/ShortOverSubfield.lean, NumberField.Place.exists_mul_ord_algebraMap_eq.)

Route. The set is the source's; the passage of tangency from k to F is this roadmap's, from the definition.

- *The set.* Let b = t^5. For j ∈ {0, 1} apply 7.9 to V = {a_0, …, a_d} and the 2d polynomials (X − j)^(l) and (Σ_i a_i·X^i)^(l), 0 ≤ l < d, which have degree at most d and size g₀ = (2d+1)(2d+2) (7.4(iv)); the hypotheses of 7.9 hold, as 200·(d+2)² = 50·t² ≤ b and (2d²+1)·(2d·(g₀+1) + 2d² + 1) ≤ (t²/2)·t³ ≤ b. It gives a set 𝒫_j of at most (2d²+2)^(2d+1)·b ≤ t^(4d+7) polynomials of size 2b ≤ t^6. Put 𝒟 = {a_0, …, a_d} ∪ 𝒫_0 ∪ 𝒫_1: a minor set, with #𝒟 ≤ 3·t^(4d+7) ≤ g_d.
- *The pole.* Let k, F, w, q, r, c be given; then d ≥ [F:k] ≥ 1 and r ≥ 0. If w is a prime, e(w | q) ≤ [F:k] ≤ d divides d!; put d_w = d!/e(w | q), and d_w = 0 if w is infinite. Then |d_w|_w ≤ 1 and d_w·ord_w(y) = d!·ord_q(y) for y ∈ k (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1, restriction). Put c′ = d_w·d!·c, so |c′|_w ≤ |d!|_w·|c|_q ≤ exp(arch_w·G_d)·|c|_q.
- *Tangency over F.* Let x, z, u, j be given, μ the minimal polynomial of x over k, r₁ = (d!)^(arch_w)·r and v = (d!)²·u read in F. A relation of size g_d of z over ∅ is an integer polynomial, so it has the same value and the same derivative along u in k and in F: v lies in 𝒯_(g_d)(z) formed over F. Hence v_f = 0 where z_f = 0 (§2.3(ii) of the base), and v_f = Σ_i (∂f/∂a_i)(μ_0, …, μ_d)·v_(a_i) for f ∈ 𝒟, as X_f − f(X_(a_0), …, X_(a_d)) is a relation of z of size t^6 + 1 ≤ g_d.
- *Slow minors.* Each {z_f + ϑ·v_f} is slow for (w, c′, |d!|_w·r₁) by 7.2(iv). Where z_f = 0, v_f = 0 and r₁ ≥ 0. Where z_f ≠ 0, v_f/z_f − c′·ord_w(z_f) = (d!)²·(u_f/z_f − c·ord_q(z_f)) has absolute value at most |d!|_w²·r ≤ |d!|_w·r₁, and |c′|_w ≤ exp(step_w)·|d!|_w·r₁.
- *The moving polynomial.* Let ψ : ℤ[a] → F[ϑ] send a_i to μ_i + ϑ·v_(a_i). By the previous step and the first-order Taylor formula, ψ(f) = z_f + ϑ·v_f for f ∈ 𝒟. The polynomial ψ(Σ_i a_i·X^i) = μ + ϑ·(d!)²·ν, ν = Σ_(i≤d) u_(a_i)·X^i, has the root x̂ = x + ϑ·δ(x, u) (7.1), and pos(Q′(x̂)) = μ′(x) ≠ 0 for Q = ψ(Σ_i a_i·X^i).
- *Conclusion.* By the choice of 𝒫_j, the derivatives of orders below d of X − j and of Q have a slow evaluation at x for (w, c′, L·|d!|_w·r₁), L = exp(2^(4b)·arch_w) (7.9, 7.3). By 7.10 with g = 4b ≥ 4·(d+1)², {x̂ − j} is slow for (w, c′, L²·r₁), and L²·(d!)^(arch_w) ≤ exp(arch_w·(2^(4b+1) + d!)) ≤ exp(arch_w·G_d), as 4b + 1 < g_d and d! ≤ 2^(g_d).

*Needs:* §§7.1–7.4, 7.9 and 7.10; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.1, 2.2 and 2.3; Mathlib `minpoly`, `MvPolynomial.pderiv`, `DualNumber`.

**Checks.**

- The numbers of the construction at d = 1: t = 6, b = 7776, 2b = 15552 ≤ t^6 = 46656, #𝒟 ≤ 3·6^11 = 1088391168 ≤ g_1 = 6^12 = 2176782336, and 4b + 1 = 31105 < g_1. An exact computation confirms every inequality of the construction for d ≤ 8.
- The minors pin the pole. Over k = F = ℚ with d = 1 and x = 3, tangency forces u = 0 (the relations X_(a_1) − 1 and X_(a_0) + 3 have sizes 1 and 2), so δ = 0, d_w = d! = 1 and c′ = c. At w = 3 the hypothesis at f = a_0 reads |c·ord_3(−3)|_3 = |c|_3 ≤ r, and it gives the conclusion: for j = 0 and |3a|_3 ≤ 1, |c·ord_3(a)·a·3|_3 ≤ |c|_3 ≤ r. The pole c = 1/3 with r = 1 satisfies |c|_3 ≤ exp(step_3)·r, and for it the conclusion fails at a = 1/3, where |c·ord_3(a)·a·3|_3 = 3 > r: the hypothesis at f = a_0 is what excludes it.

### 7.12 (c) Bounds for the arithmetic derivation

Let 𝒟 be admissible, k ⊆ F with [F:k] ≤ d, w a place of F with q below it, x ∈ F with derivative minors z over k, j ∈ {0, 1}, u ∈ 𝒯_(g_d)(z) formed over k, and δ = δ(x, u).

- (i) If r ≥ 0 and |u_f/z_f|_q ≤ r for every f ∈ 𝒟, then |δ/(x − j)|_w ≤ exp(arch_w·G_d)·r when x ≠ j, and δ = 0 when x = j.
- (ii) If w is a prime, c ∈ k and r satisfy |c|_q ≤ exp(step_w)·r and |u_f/z_f − c·ord_q(z_f)|_q ≤ r for every f, and |x − j|_w ≤ 1, then |δ|_w ≤ r.

(LSABC26: New/Vojta/RootVelocity/Main.lean, Vojta.abs_arithmeticDerivation_le; New/Corollaries/FieldCount/RelativeMinimum.lean, the proof of FieldCount.isIntegral_arithmeticDerivation.)

Route. (i) Apply 7.11 with c = 0, allowed as r ≥ 0; then |c′|_w ≤ 0, so c′ = 0 and the rescaling is trivial. If x ≠ j take a = 1/(x − j); if x = j every a is allowed, so |a·δ|_w ≤ exp(arch_w·G_d)·r for every a ∈ F, and δ = 0. (ii) Apply 7.11 with a = 1, for which ord_w(1) = 0, and arch_w = 0.

*Needs:* §§7.1 and 7.11; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3.

**Checks.**

- For x = j ∈ {0, 1} over k = ℚ and d ≥ 1 the conclusion δ = 0 can be seen directly: μ = X − j, the coordinates z_(a_0) = −j and z_(a_1) = 1 satisfy relations of size 1, so u_(a_0) = u_(a_1) = 0, the u_(a_i) with i ≥ 2 vanish as z_(a_i) = 0, and δ = −(d!)²·(u_(a_0) + u_(a_1)·j) = 0.

### 7.13 (d) A vanishing derivation has a vanishing tangent vector

Let 𝒟 be a minor set for d, k ⊆ F number fields (no condition on [F:k]), x ∈ F with derivative minors z over k, and u ∈ 𝒯_(g_d)(z) formed over k. If δ(x, u) = 0, then u = 0. (LSABC26: New/Vojta/RootVelocity/Main.lean, Vojta.eq_zero_of_arithmeticDerivation_eq_zero.)

Route. The source's. Let ν = Σ_(i≤d) u_(a_i)·X^i ∈ k[X]; δ = 0 gives ν(x) = 0. For deg μ ≤ i ≤ d the coordinate z_(a_i) is 1 or 0, and X_(a_i) − z_(a_i) is a relation of size 1, so u_(a_i) = 0 (§2.3 of the base). So deg ν < deg μ, μ divides ν (Mathlib `minpoly.dvd`), and ν = 0. Every f ∈ 𝒟 gives the relation X_f − f(X_(a_0), …, X_(a_d)) of size t^6 + 1 ≤ g_d, so u_f = Σ_i (∂f/∂a_i)(μ_0, …, μ_d)·u_(a_i) = 0.

*Needs:* §7.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.2 and 2.3; Mathlib `minpoly.dvd`, `MvPolynomial.pderiv`.

**Checks.**

- Tangency is needed. For d = 2, k = ℚ and x = √2, the vector with u_(a_0) = −2, u_(a_1) = 0, u_(a_2) = 1 has ν = X² − 2, so δ(√2, u) = 0 although u ≠ 0; it is excluded because z_(a_2) = 1 forces u_(a_2) = 0 on 𝒯_(g_2)(z).

### 7.14 (e) Heights of derivative minors

Let 𝒟 be a minor set for d, k ⊆ F number fields with [F:k] ≤ d, x ∈ F with derivative minors z over k, g a natural with g ≥ g_d, and H ≥ 1 real with h(x) ≤ H. Then h(z_f) ≤ g·(2d+1)·H for every f ∈ 𝒟. (LSABC26: New/Vojta/RootVelocity/Main.lean, Abc.Relative.absLogHeight₁_derivativeMinor_le.)

Route. This roadmap's; the source bounds the two heights through its own calculus of heights of projective points, with g·([F:k]·(h(x) + 1) + 1).

- Let n = deg μ ≤ d and let L ⊇ k be a number field in which μ = (X − α_1)⋯(X − α_n) (Mathlib `Polynomial.SplittingField`). Each α_l has the minimal polynomial of x over ℚ, so h(α_l) = h(x) (Tau Ceti `NumberField.absLogHeight₁_eq_of_minpoly_eq`).
- At every absolute value v of L in the family of places of its height, each μ_i is up to sign a sum of at most 2^n products of distinct α_l, so max(1, v(μ_i)) ≤ (2^n)^(arch(v))·∏_l max(1, v(α_l)). As f has total degree at most t^6 ≤ g and coefficients adding up to at most 2^g, v(z_f) ≤ (2^g)^(arch(v))·max(1, max_i v(μ_i))^g (Tau Ceti `AbsoluteValue.apply_aeval_le_of_totalDegree_le`, `IsNonarchimedean.apply_aeval_le_of_totalDegree_le`). Together v(z_f) ≤ (2^(g·(n+1)))^(arch(v))·∏_l max(1, v(α_l))^g.
- The local-to-global bound (Tau Ceti `Height.mulHeight₁_le_pow_mul_prod_mulHeightAff`) gives, for the heights relative to L, logHeight₁(z_f) ≤ [L:ℚ]·g·(n+1)·log 2 + g·Σ_l logHeight₁(α_l), the total weight of L being [L:ℚ] (Mathlib `NumberField.totalWeight_eq_finrank`). Dividing by [L:ℚ] (Tau Ceti `NumberField.absLogHeight₁_eq_div`), h(z_f) ≤ g·(n+1)·log 2 + g·n·h(x) ≤ g·(d + 1 + d·H) ≤ g·(2d+1)·H.

*Needs:* §7.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2; Mathlib `Polynomial.SplittingField`, `NumberField.totalWeight_eq_finrank`; Tau Ceti `NumberField.absLogHeight₁_eq_of_minpoly_eq`, `NumberField.absLogHeight₁_eq_div`, `Height.mulHeightAff_fin_one`, `AbsoluteValue.apply_aeval_le_of_totalDegree_le`, `IsNonarchimedean.apply_aeval_le_of_totalDegree_le`, `Height.mulHeight₁_le_pow_mul_prod_mulHeightAff`.

**Checks.**

- H ≥ 1 is needed. For x = 0 over k = ℚ and d = 1 every z_f is the integer f(0, 1); a minor set containing 2·a_1, of size 1 ≤ t^6, has z_(2a_1) = 2, of height log 2, while h(0) = 0 and the bound with H = 0 would be 0.
- For x = 2 over ℚ and d = 1, z_(a_0) = −2 has height log 2 ≤ g·3·1.

### Examples

- For d = 2, k = ℚ and x = √2, the derivative minors include z_(a_0) = −2, z_(a_1) = 0 and z_(a_2) = 1, and δ(√2, u) = −2·(u_(a_0) + √2·u_(a_1))/√2 for u ∈ 𝒯_(g_2)(z) (u_(a_2) = 0). At the infinite places of ℚ(√2), 7.12(i) bounds abs(δ/√2) by exp(G_2)·r whenever every abs(u_f/z_f) ≤ r. Here the bound holds trivially: X_(a_0) + 2 is a relation of z of size 2 and z_(a_1) = 0, so u_(a_0) = u_(a_1) = 0 (§2.3 of the base) and δ(√2, u) = 0. Over k = ℚ a coordinate u_(a_i) can be nonzero only if μ_i = p/q in lowest terms has abs(p) + abs(q) > 2^(g_d), as q·X_(a_i) − p is a relation of z of degree 1 whose coefficients add up to abs(p) + abs(q): the arithmetic derivation sees only coefficients of very large height.

### Dependencies

7.1 needs EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2; 7.2 needs EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 with Tau Ceti; 7.3 needs §7.2; 7.4 needs EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2; 7.5 needs §7.2; 7.6 needs §§7.2, 7.3 and 7.5; 7.7 needs §7.4 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2; 7.8 needs §§7.2, 7.4 and 7.7 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2; 7.9 needs §§7.2, 7.3, 7.4, 7.6 and 7.8 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2; 7.10 needs §§7.2 and 7.3; 7.11 needs §§7.1–7.4, 7.9 and 7.10 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.1, 2.2 and 2.3; 7.12 needs §§7.1 and 7.11 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3; 7.13 needs §7.1 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.2 and 2.3; 7.14 needs §7.1 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2, Mathlib and Tau Ceti.

## Layer 8: Relative minima and the rigidity of their points of derivative minors

This layer attaches to an algebraic number α and an integer m the rational point formed by m and the derivative minors of α over ℚ. For a relative minimum α of a field unramified outside m the point is rigid in the sense of the base, and given 𝒮 few algebraic numbers have rigid points.

### 8.1 Relative minima

Let K be a number field. An element α ∈ K is a *relative minimum* of K if α is a nonzero algebraic integer and every algebraic integer β ∈ K with w(β) < w(α) at every infinite place w of K is 0; here w(β) = abs(φ(β)) for an embedding φ : K → ℂ defining w (Mathlib `NumberField.InfinitePlace`). Prove:

- (i) Every unit of 𝓞_K is a relative minimum.
- (ii) If α is a relative minimum and ζ ∈ K is a root of unity, then ζ·α is a relative minimum; a field isomorphism carries relative minima to relative minima.
- (iii) The relative minima of ℚ are 1 and −1.

(LSABC26: Lib/NumberField/House/SmallGenerator.lean, NumberField.IsRelativeMinimum.)

Route. (i) A nonzero algebraic integer β has abs(N_(K/ℚ)(β)) = ∏_w w(β)^(mult w) ≥ 1 (Mathlib `NumberField.InfinitePlace.prod_eq_abs_norm`), while w(β) < w(u) at every w would give a product below abs(N(u)) = 1. (ii) w(ζ·β) = w(β) at every w, and an isomorphism maps algebraic integers to algebraic integers and infinite places to infinite places. (iii) In ℚ there is one infinite place, and the nonzero integer of least absolute value is ±1.

Lean: `IsRelativeMinimum`.

*Needs:* Mathlib `NumberField.InfinitePlace`, `NumberField.InfinitePlace.prod_eq_abs_norm`, `NumberField.RingOfIntegers`.

**Checks.**

- In ℚ(√3) the element 1 + √3, of norm −2, is a relative minimum that is not a unit: an algebraic integer β ≠ 0 below it at both places would have abs(N(β)) < (1 + √3)·(√3 − 1) = 2, so β would be a unit ±(2 + √3)^k, and none of these is below (1 + √3, √3 − 1) at both places, which would need (1 + √3)/2 < (2 + √3)^k < 1 + √3.
- 2 ∈ ℚ and 1 + i ∈ ℚ(i) are not relative minima: 1 lies below each at every infinite place.

### 8.2 (a) The point of derivative minors, and the integrality of the derivation

Let 𝒟 be a minor set for d (7.1) and m ∈ ℕ. For an element α of a field of characteristic 0 that is algebraic over ℚ, the *point of derivative minors* P_m(α) ∈ ℚ^({∗} ⊔ 𝒟) has the coordinate m at ∗ and the derivative minors of α over ℚ at the f ∈ 𝒟; it depends only on the minimal polynomial of α over ℚ, and the coordinates at a_0, …, a_d are its coefficients up to degree d.

Let 𝒟 be admissible (7.11), K a number field of degree at most d, m ≥ 1 squarefree with K unramified outside m (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2), α ∈ 𝓞_K, z = P_m(α), and u ∈ ℚ^({∗} ⊔ 𝒟) with u_∗ = 0, (u_f)_(f∈𝒟) ∈ 𝒯_(g_d)((z_f)_(f∈𝒟)) and u/z ∈ Λ_z, the lattice of the log tangent norm at z (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.5). Then δ(α, (u_f)_f), formed over k = ℚ, is an algebraic integer. (LSABC26: New/Corollaries/FieldCount/RelativeMinimum.lean, FieldCount.derivativeMinorPoint, FieldCount.isIntegral_arithmeticDerivation.)

Route. The source's. Let 𝔭 be a prime of K above p. As u/z ∈ Λ_z, some c ∈ ℚ has |c|_p ≤ p and |u_o/z_o − c·ord_p(z_o)|_p ≤ 1 for every coordinate o (§2.5(i) of the base, with ρ = 1). If p ∤ m, then 𝔭 is unramified over p, step_𝔭 = log p and |c|_p ≤ exp(step_𝔭). If p | m, then ord_p(m) = 1 as m is squarefree, and the coordinate ∗ gives |0 − c|_p ≤ 1 ≤ exp(step_𝔭). Then 7.12(ii) at w = 𝔭, with r = 1, j = 0 and |α|_𝔭 ≤ 1, gives |δ|_𝔭 ≤ 1. This holds at every prime, so δ ∈ 𝓞_K (§2.1 of the base).

*Needs:* §§7.1, 7.11 and 7.12; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.1, 2.3 and 2.5.

**Checks.**

- The squarefree hypothesis is what bounds the pole above m: for m = p² the coordinate ∗ gives only |0 − 2c|_p ≤ 1, so |c|_p ≤ 1 at odd p but |c|_2 ≤ 2 at p = 2, while a prime of K ramified above 2 has exp(step_𝔭) = 2^(1/e(𝔭 | 2)) < 2.
- For K = ℚ, d = 1 and α ∈ ℤ, δ(α, (u_f)_f) = −u_(a_0) − α·u_(a_1) with u_(a_1) = 0 by tangency (z_(a_1) = 1), and the lattice condition puts u_(a_0) in ℤ_p at every p, for a different reason on each side of m. At p ∣ m the coordinate ∗ gives |c|_p ≤ 1, as ord_p(m) = 1, so the pole is integral and |u_(a_0)/α|_p ≤ 1. At p ∤ m the coordinate ∗ says nothing and the pole may have |c|_p = p; the coordinate a_0 then gives |u_(a_0)/α|_p ≤ 1 when p ∤ α and ≤ p when p ∣ α, so |u_(a_0)|_p ≤ 1 in both cases. For α = 0, u_(a_0) = 0 by tangency.

### 8.3 (b) Relative minima give rigid points

Let 𝒟, K, m be as in 8.2, α a relative minimum of K, R₀ a natural with R₀ > G_d, and H real with H ≥ log m and H ≥ G_d·(2d+1)·(h(α) + 1). Then P_m(α) lies in the set R(R₀, {m}, (R₀)_l, H) of rigid points of the base (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.7), with the exponent R₀ at every coordinate. (LSABC26: New/Corollaries/FieldCount/RelativeMinimum.lean, FieldCount.derivativeMinorPoint_mem_rigidPoints.)

Route. The source's.

- *Heights.* The coordinate m has h(m) = log m ≤ H (Tau Ceti `NumberField.absLogHeight₁_natCast`), and h(z_f) ≤ G_d·(2d+1)·(h(α) + 1) ≤ H by 7.14 with g = G_d and h(α) + 1 ≥ 1 in place of H.
- *Rigidity.* Let u be a slow log tangent vector for (R₀, {m}, (R₀)_l) at z = P_m(α). As m ∈ {m} is the coordinate ∗, u_∗ = 0 (§2.3(ii) of the base). As 𝒯_(R₀)(z; {m}) ⊆ 𝒯_(R₀)(z) and g_d ≤ R₀, restriction to the coordinates in 𝒟 gives (u_f)_f ∈ 𝒯_(g_d)((z_f)_f) (§2.3(i), (v) of the base); and u/z ∈ Λ_z. By 8.2, δ = δ(α, (u_f)_f) ∈ 𝓞_K.
- At an infinite place w of K, |u_o/z_o| ≤ exp(−R₀) for every coordinate o, so 7.12(i) with r = exp(−R₀) and j = 0 gives w(δ) ≤ exp(G_d − R₀)·w(α) < w(α), as α ≠ 0. As α is a relative minimum, δ = 0, and 7.13 gives (u_f)_f = 0; so u = 0.

*Needs:* §§8.1, 8.2, 7.12, 7.13 and 7.14; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.3 and 2.7; Tau Ceti `NumberField.absLogHeight₁_natCast`.

**Checks.**

- For K = ℚ the relative minima are ±1 (8.1), with minimal polynomials X ∓ 1, and the point P_m(±1) has the coordinates m, ∓1, 1 and the integers f(∓1, 1, 0, …, 0). The theorem then says that this point is rigid for every R₀ > G_d once H ≥ max(log m, G_d·(2d+1)).
- The bound H ≥ log m cannot be dropped: m is a coordinate of every rigid point counted, and h(m) = log m.

### 8.4 (c) Few algebraic numbers have rigid points of derivative minors

Assume 𝒮 (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1). Let 𝒟 be admissible, A a field of characteristic 0, σ a growth scale and s a level with G_d < σ(s), H ≥ 0 real and m ∈ ℕ. Then the set of α ∈ A algebraic over ℚ of degree at most d with P_m(α) ∈ R(σ(s), {m}, (σ(s))_l, H) has at most T₄(σ(s+27))·exp(H/σ(s)) elements. (LSABC26: New/Corollaries/FieldCount/UnramifiedOutside.lean, FieldCount.cardLE_setOf_derivativeMinorPoint_mem_rigidPoints, stated there for A the algebraic closure of ℚ.)

Route. The source's, for every growth scale.

- The point has 1 + #𝒟 ≤ 1 + g_d < σ(s) coordinates (7.11). EffectiveCountsOfNumberFieldsAndClassGroupTorsion §6.3, with g = σ(s), the constants {m} and the exponent σ(s) at every coordinate, whose sum is at most σ(s)² ≤ σ(s+1) (§2.9(i) of the base), bounds the rigid points by T₄(σ(s+26))·exp(H/σ(s))·exp(σ(s+1)).
- A point z determines Σ_(i≤d) z_(a_i)·X^i, which for α in the set is the minimal polynomial of α, of degree at most d; so α is one of its at most d roots in A (Mathlib `Polynomial.card_roots'`).
- So the set has at most d·exp(σ(s+1))·T₄(σ(s+26))·exp(H/σ(s)) ≤ T₄(σ(s+27))·exp(H/σ(s)) elements, by the tower step §2.9(iii) of the base with x = d·2^(2σ(s+1)) ≤ 2^(σ(s+26)), as d < G_d < σ(s).

*Needs:* §§8.2 and 7.11; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.7, 2.9, 3.1 and 6.3; Mathlib `Polynomial.card_roots'`; Tau Ceti `Nat.tower`.

**Checks.**

- The hypothesis "algebraic over ℚ" cannot be dropped for A = ℂ: every transcendental α has minimal polynomial 0 in Mathlib's convention, hence the same point P_m(α), and if that point is rigid the set is uncountable.
- With σ = σ_X the bound reads T₄(σ_X(s+27))·exp(H/σ_X(s)) for every level s with G_d < (X + 2)^(2^(s(s+1))).

### Examples

- For K = ℚ(√3), d = 2 and the relative minimum α = 1 + √3 of minimal polynomial X² − 2X − 2 (8.1), K is unramified outside the squarefree m = 6 (disc K = 12), and 8.3 places P_6(1 + √3), with the coordinates 6, −2, −2, 1 at ∗, a_0, a_1, a_2, among the rigid points R(R₀, {6}, (R₀)_l, H) for every R₀ > G_2 and H ≥ G_2·5·(h(1 + √3) + 1).

### Dependencies

8.1 needs Mathlib; 8.2 needs §§7.1, 7.11 and 7.12 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.1, 2.3 and 2.5; 8.3 needs §§8.1, 8.2, 7.12, 7.13 and 7.14 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.3 and 2.7; 8.4 needs §§8.2 and 7.11 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§2.7, 2.9, 3.1 and 6.3.

## Layer 9: Relative minima of small height that generate a field

### 9.1 A generating relative minimum

Let K be a number field of degree n, w₀ an infinite place of K of multiplicity m₀ ∈ {1, 2}, φ : K → ℂ an embedding that defines w₀, and k ⊆ K a subfield such that φ(k) ⊄ ℝ unless w₀ is real. Then K has a relative minimum α (8.1) with k(α) = K, w(α) ≤ e^(−1) at every infinite place w ≠ w₀, and h(α) ≤ 1 + log abs(disc K)/(2n).

In particular, if K contains an element i with i² = −1, then K = ℚ(i, α) for a relative minimum α with h(α) ≤ 8·(1 + log n) + log abs(disc K)/n + 1. (LSABC26: Lib/NumberField/House/SmallGenerator.lean, NumberField.adjoin_pair_eq_top and NumberField.exists_isRelativeMinimum, which state the case k = ℚ(i) with the second bound.)

Route. This roadmap's, from Mathlib's form of Minkowski's theorem; the source applies its own adelic form (Lib/NumberField/Approximation/Covering.lean).

- *A box.* Put Y(w₀) = exp((n + (1/2)·log abs(disc K))/m₀) and Y(w) = e^(−1) for the other infinite places. Then ∏_w Y(w)^(mult w) = e^(m₀)·abs(disc K)^(1/2) > (2/π)^(r₂)·abs(disc K)^(1/2), r₂ the number of complex places. Mathlib's Minkowski bound for 𝓞_K is 2^(n − r₂)·abs(disc K)^(1/2), and the box {w < Y(w)} has volume 2^(r₁)·π^(r₂)·∏_w Y(w)^(mult w) (Mathlib `NumberField.mixedEmbedding.minkowskiBound`, `NumberField.mixedEmbedding.volume_fundamentalDomain_latticeBasis`, `NumberField.mixedEmbedding.convexBodyLT_volume`); so some nonzero β ∈ 𝓞_K has w(β) < Y(w) at every infinite place (Mathlib `NumberField.mixedEmbedding.exists_ne_zero_mem_ringOfIntegers_lt`).
- *A minimum.* The set B of nonzero algebraic integers β ∈ K with w(β) ≤ Y(w) at every infinite place is nonempty and finite (Mathlib `NumberField.Embeddings.finite_of_norm_le`); let α ∈ B have w₀(α) least. A nonzero algebraic integer below α at every infinite place lies in B with a smaller value at w₀; so α is a relative minimum. As abs(N_(K/ℚ)(α)) = ∏_w w(α)^(mult w) ≥ 1 and w(α) ≤ e^(−1) for w ≠ w₀, w₀(α) ≥ 1.
- *Generation.* Make ℂ a k-algebra through φ restricted to k. A k-embedding ψ : K → ℂ with ψ(α) = φ(α) has abs(ψ(α)) ≥ 1 > e^(−1), so ψ defines w₀ and is φ or its complex conjugate; the conjugate agrees with φ on k only if φ(k) ⊆ ℝ, which the hypothesis excludes unless w₀ is real, when the conjugate is φ. So ψ = φ, and k(α) = K (Mathlib `Field.primitive_element_iff_algHom_eq_of_eval`).
- *Height.* As α is integral, no finite place contributes to its height, and n·h(α) = Σ_w mult(w)·log max(1, w(α)) (Mathlib `NumberField.logHeight₁_eq`, Tau Ceti `NumberField.absLogHeight₁_eq_div`). Only w₀ contributes, so h(α) ≤ (m₀/n)·log Y(w₀) = 1 + log abs(disc K)/(2n).
- *The case i.* For k = ℚ(i), φ(i) = ±i is not real. And 1 + log abs(disc K)/(2n) ≤ 8·(1 + log n) + log abs(disc K)/n + 1.

Lean: `exists_isRelativeMinimum_adjoin_eq_top_absLogHeight_le`, the first paragraph, with k an intermediate field of K over ℚ and w₀ the place of φ.

*Needs:* §8.1; Mathlib `NumberField.mixedEmbedding.minkowskiBound`, `NumberField.mixedEmbedding.volume_fundamentalDomain_latticeBasis`, `NumberField.mixedEmbedding.convexBodyLT_volume`, `NumberField.mixedEmbedding.exists_ne_zero_mem_ringOfIntegers_lt`, `NumberField.Embeddings.finite_of_norm_le`, `NumberField.InfinitePlace.prod_eq_abs_norm`, `Field.primitive_element_iff_algHom_eq_of_eval`, `NumberField.logHeight₁_eq`; Tau Ceti `NumberField.absLogHeight₁_eq_div`.

**Checks.**

- K = ℚ: k = ℚ, w₀ real, Y(w₀) = e, and α = ±1, with h(α) = 0 ≤ 1.
- K = ℚ(√2), k = ℚ, w₀ the place of the embedding √2 ↦ 1.414…: Y(w₀) = e²·√8 ≈ 20.9 and Y(w) = e^(−1) at the other place. An exhaustive search over the integers a + b√2 with abs(a), abs(b) ≤ 40 finds the minimum α = ±(3 + 2√2), with w₀(α) ≈ 5.83 and conjugate ≈ 0.17; ℚ(α) = K and h(α) = (1/2)·log(3 + 2√2) ≈ 0.881 ≤ 1 + log 8/4 ≈ 1.520. The unit 1 + √2 is not in the box, its conjugate 0.414 exceeding e^(−1).
- The hypothesis on k cannot be dropped. For K = ℚ(√−5), k = ℚ and w₀ the complex place, φ(ℚ) ⊆ ℝ. A nonzero algebraic integer a + b√−5 has absolute value √(a² + 5b²) ≥ 1, with equality only at ±1, so the relative minima of K are ±1, and neither generates K over ℚ. With k = K the hypothesis holds, and α = 1 serves, with h(1) = 0.
- The route needs the hypothesis too. For K = ℚ(i), k = ℚ and w₀ the complex place, the least elements of B are the units ±1, ±i (Y(w₀) = e·√2 ≈ 3.84), and the choice α = 1 has ℚ(α) = ℚ ≠ K, although α = i would generate.

### Examples

- For K = ℚ(i) and k = ℚ(i) the statement gives a unit α with ℚ(i, α) = K and h(α) = 0 ≤ 1 + log 4/4.

### Dependencies

9.1 needs §8.1 for the definition of relative minima, and Mathlib and Tau Ceti.

## Layer 10: Discriminants under restricted ramification, extensions by an l-th root, and intermediate fields

Three independent facts about extensions of number fields, each stated for an extension L/K and then read over ℚ in the form the counts use. A number field K is *unramified outside m* in the sense of EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2; for an extension L/K and a set S of nonzero primes of 𝓞_K, L/K is unramified outside S if every prime v ∉ S is unramified in 𝓞_L (Mathlib `Algebra.IsUnramifiedIn`), the convention of ArithmeticGaloisDuality §R02.3.1.

### 10.1 (a) The root discriminant of an extension unramified outside a finite set

Let L/K be an extension of number fields of degree n and S a finite set of nonzero primes of 𝓞_K such that L/K is unramified outside S. Then, with rd Mathlib's root discriminant `NumberField.rootDiscr` and N(v) the absolute norm of v,

    log rd(L) ≤ log rd(K) + (1/[K:ℚ])·Σ_(v∈S) log N(v) + log lcm(1, 2, …, n),

and log lcm(1, 2, …, n) ≤ 6n. For K = ℚ: if L is a number field of degree n unramified outside m ≥ 1, then log abs(disc L)/n ≤ Σ_(p|m) log p + 6n; hence 8·(1 + log n) + log abs(disc L)/n ≤ log m + 14n, and abs(disc L) ≤ (m·3^(6n))^n. (LSABC26: Lib/NumberField/Discriminant/Bounds.lean, NumberField.IsUnramifiedOutside, NumberField.IsUnramifiedOutside.log_rootDiscr_le, NumberField.IsUnramifiedOutside.logDegreeRootDiscr_le, NumberField.IsUnramifiedOutside.natAbs_discr_le.)

Route. This roadmap's; the source bounds the exponent of the different through traces and strong approximation (Lib/NumberField/Discriminant/Different.lean).

- rd(L) = rd(K)·N(𝔇)^(1/[L:ℚ]) for the relative different 𝔇 of 𝓞_L over 𝓞_K (Tau Ceti `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`), and log N(𝔇) = Σ_P v_P(𝔇)·f(P | p)·log p over the primes P of 𝓞_L, p below P.
- At a prime P above v with e_P = e(P | v), v_P(𝔇) ≤ e_P − 1 + v_P(e_P) (Tau Ceti `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_le_ramificationIdx_sub_one_add_multiplicity_span`, the wild bound of the completed roadmap NumberFieldArithmetic). For v ∉ S, e_P = 1 and v_P(𝔇) = 0 (Mathlib `dvd_differentIdeal_iff`).
- Tame part: for v ∈ S, Σ_(P|v) (e_P − 1)·f(P | v) ≤ n − 1 (Mathlib `Ideal.sum_ramification_inertia`), so these terms contribute at most (n − 1)·Σ_(v∈S) log N(v) to log N(𝔇), and at most (1/[K:ℚ])·Σ_(v∈S) log N(v) after division by [L:ℚ] = n·[K:ℚ].
- Wild part: v_P(e_P) = e(P | p)·v_p(e_P) ≤ e(P | p)·v_p(lcm(1, …, n)), as e_P ≤ n; summing e(P | p)·f(P | p)·log p over the P above each p gives [L:ℚ]·log lcm(1, …, n).
- lcm(1, …, n) ≤ 4^n (Tau Ceti `Nat.lcmUpto_le_four_pow`), so log lcm(1, …, n) ≤ n·log 4 ≤ 6n. For K = ℚ, rd(ℚ) = 1, S is the set of primes dividing m, and log rd(L) = log abs(disc L)/n. The rest follows from Σ_(p|m) log p ≤ log m, 1 + log n ≤ n and e < 3.

Lean: `log_rootDiscr_le_of_isUnramifiedIn_of_not_mem`, the inequality for L/K, with lcm(1, …, n) as Mathlib's `Nat.lcmUpto`.

*Needs:* Mathlib `NumberField.rootDiscr`, `Algebra.IsUnramifiedIn`, `dvd_differentIdeal_iff`, `Ideal.sum_ramification_inertia`, `Nat.lcmUpto`; Tau Ceti `Nat.lcmUpto_le_four_pow`, `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal`, `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_le_ramificationIdx_sub_one_add_multiplicity_span`; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2.

**Checks.**

- The hypothesis carries the bound. For m = 1 the form over ℚ reads log abs(disc L)/n ≤ 6n: true for L = ℚ, and false for L = ℚ(√p) with p a prime above e^24, which is ramified at p.
- Relative form at L = ℚ(ζ₈), K = ℚ(i), S = {(1 + i)}: rd(L) = 256^(1/4) = 4, rd(K) = 2, N(1 + i) = 2 and n = 2, so the bound reads log 4 ≤ log 2 + (1/2)·log 2 + log 2. The relative different has norm 16: its exponent at the prime P above 2 is 4 = 8 − 4, the exponent 8 of the different of L over ℚ less the exponent 4 of (1 + i)², below the wild bound e − 1 + v_P(e) = 1 + 4.
- The dyadic fields show the wild term is needed: for L = ℚ(√2) the exponent of the different at 2 is 3 = e − 1 + v_P(e), while e − 1 = 1.

### 10.2 (b) Extensions by an l-th root

Let K be a number field, E ⊇ K a field, l ≥ 1, z ∈ K nonzero, and y ∈ E with y^l = z. Then K(y) is a number field with [K(y):K] ≤ l, and every nonzero prime v of 𝓞_K whose residue characteristic does not divide l and at which l divides ord_v(z) is unramified in K(y).

Over ℚ: let K be a number field unramified outside N ≥ 1, z ∈ K and y ∈ E with y^l = z, such that l divides ord_v(z) at every prime v of 𝓞_K whose residue characteristic does not divide N. Then K(y) has degree at most l·[K:ℚ] and is unramified outside l·N. (LSABC26: Lib/NumberField/Ideal/Kummer.lean, IntermediateField.finrank_adjoin_le_of_pow_eq and NumberField.IsUnramifiedOutside.adjoin_of_pow_eq.)

Route. The case ord_v(z) = 0 is in Tau Ceti: if x lies in a field containing K, x^n = a ∈ K, n ∉ v and v(a) = 1, then v is unramified in K(x) (Tau Ceti `TauCeti.NumberField.isUnramifiedIn_adjoin_simple_of_pow_eq_of_valuation_eq_one`). This section differs from it in allowing any order divisible by l, and in its form over ℚ; the source argues with inertia fields (Lib/NumberField/Galois/Inertia.lean).

- y is a root of X^l − z, so [K(y):K] ≤ l. Write ord_v(z) = l·k and take u ∈ K with ord_v(u) = k. Then x = y/u has x^l = z/u^l, a unit at v, and K(x) = K(y). As the residue characteristic of v does not divide l, l ∉ v, and the declaration above, with n = l and a = z/u^l, makes v unramified in K(y).
- Over ℚ: for z = 0, K(y) = K. Otherwise, for a prime p ∤ l·N and P above p in K(y), with v = P ∩ 𝓞_K, e(v | p) = 1 as p ∤ N, and e(P | v) = 1 by the first part, so e(P | p) = 1 (Mathlib `Ideal.ramificationIdx_tower`); as the residue fields are finite, this is unramifiedness of (p) in K(y) (Mathlib `Algebra.isUnramifiedIn_iff_forall_ramificationIdx_eq_one`).

*Needs:* EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2; Mathlib `Ideal.ramificationIdx_tower`, `Algebra.IsUnramifiedIn`, `Algebra.isUnramifiedIn_iff_forall_ramificationIdx_eq_one`; Tau Ceti `TauCeti.NumberField.isUnramifiedIn_adjoin_simple_of_pow_eq_of_valuation_eq_one`.

**Checks.**

- The residue characteristic must not divide l: K = ℚ, l = 2 and z = −1 have ord_p(−1) = 0 even at every p, yet ℚ(i) is ramified at 2. The over-ℚ form with N = 1 places ℚ(i) in "unramified outside 2", correctly.
- The divisibility of the order is needed: z = 3 and l = 2 have ord_3(3) = 1, and ℚ(√3) is ramified at 3.
- z = 12 = 2²·3 and l = 2: the order is even at every prime but 3, the residue characteristic excludes 2, and ℚ(√12) = ℚ(√3) is unramified at every prime other than 2 and 3 and ramified at both, as the statement allows.

### 10.3 (c) The number of intermediate fields

Let k ⊆ L be fields with L/k finite and separable. Then L has at most 2^([L:k]) intermediate fields over k. In particular an embedded field L ⊆ A has at most 2^([L:ℚ]) subfields. (LSABC26: Lib/NumberField/Ideal/Kummer.lean, IntermediateField.cardLE_Iic, stated there for a finite subextension of a Galois extension.)

Route. The source's. Let Ω be an algebraic closure of L (Mathlib `AlgebraicClosure`); as L/k is algebraic, Ω is an algebraic closure of k (Mathlib `IsAlgClosure.ofAlgebraic`), hence normal over k (Mathlib `IsAlgClosure.normal`). Let N ⊆ Ω be the normal closure of L/k in Ω (Mathlib `IntermediateField.normalClosure`), Galois over k as L/k is separable and Ω/k normal (Mathlib `IsGalois.normalClosure_of_isSeparable`), and H = Gal(N/L). An intermediate field F of L/k corresponds to Gal(N/F) ⊇ H (Mathlib `IsGalois.intermediateFieldEquivSubgroup`), a union of left cosets of H; so F is determined by a set of the [L:k] cosets of H in Gal(N/k).

*Needs:* ArithmeticStatisticsPartI §0.7; Mathlib `AlgebraicClosure`, `IsAlgClosure.ofAlgebraic`, `IsAlgClosure.normal`, `IntermediateField.normalClosure`, `IsGalois.normalClosure_of_isSeparable`, `IsGalois.intermediateFieldEquivSubgroup`.

**Checks.**

- The bound [L:k] is false: ℚ(√2, √3) has degree 4 and five subfields over ℚ (Tau Ceti `TauCeti.Multiquadratic.card_intermediateField_adjoin_range` counts the subfields of ℚ(√d₁, …, √d_r), for radicands no nonempty product of which is a square, as the subspaces of (ℤ/2)^r), within 2^4 = 16.
- Separability is needed: for k = 𝔽_p(s, t) and L = k(s^(1/p), t^(1/p)), of degree p², the fields k(s^(1/p) + c·t^(1/p)), c ∈ k, are infinitely many intermediate fields.
- ℚ(ζ₇) has degree 6 and four subfields, one for each divisor of 6.

### Examples

- K = ℚ(i) and l = 2, z = 2: ord_v(2) = 2 at v = (1 + i), whose residue characteristic is 2; so 10.2 says nothing at v, and indeed K(√2) = ℚ(ζ₈) is ramified above 2. It is unramified at every other prime, as 10.2 asserts.

### Dependencies

10.1 needs EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 for its form over ℚ, with Mathlib and Tau Ceti; 10.2 needs EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 for its form over ℚ, with Mathlib and Tau Ceti; 10.3 needs ArithmeticStatisticsPartI §0.7 for embedded fields, with Mathlib.

## Layer 11: Counting fields unramified outside m

Throughout, A is an algebraically closed field of characteristic 0 and U(d, m) the set of embedded fields K ⊆ A of degree at most d that are unramified outside m (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2). Sections 11.1–11.3 assume 𝒮. The source counts these fields among the subfields of a fixed algebraic closure of ℚ, and proves the counts outright, as it proves its short-tangent theorem; here the fields lie in any algebraically closed field A of characteristic 0, 𝒮 is a hypothesis, and every route is carried out in A.

### 11.1 (a) Fields that contain a square root of −1

Assume 𝒮 (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1). Let i ∈ A with i² = −1, σ a growth scale, d and s naturals with G_d ≤ σ(s), and m ≥ 2. Then at most T₄(σ(s+37))·m^(1/σ(s)) embedded fields K ⊆ A of degree at most d contain i and are unramified outside m. (LSABC26: New/Corollaries/FieldCount/UnramifiedOutside.lean, FieldCount.cardLE_unramifiedOutside_containing, stated there for A the algebraic closure of ℚ.)

Route. The source's.

- Fix an admissible minor set 𝒟 for d (7.11). Let M be the product of the primes dividing m (Mathlib `Nat.primeFactors`), squarefree with the prime divisors of m and M ≤ m; R₀ = σ(s+10) and H = R₀·(log m)/σ(s), so that exp(H/R₀) = m^(1/σ(s)) and G_d < R₀. By 8.4 at the level s + 10, the set S_α of α ∈ A algebraic of degree at most d with P_M(α) ∈ R(R₀, {M}, (R₀)_l, H) has at most T₄(σ(s+37))·m^(1/σ(s)) elements. It suffices that every K counted is ℚ(i, α) for some α ∈ S_α.
- Let n = [K:ℚ] ≤ d < G_d ≤ σ(s). By 9.1 with k = ℚ(i), K = ℚ(i, α) for a relative minimum α of K with h(α) ≤ 8·(1 + log n) + log abs(disc K)/n + 1 ≤ log m + 14n + 1 (10.1). As log m ≥ log 2 > 1/2, h(α) + 1 ≤ 32·σ(s)·log m.
- Then H ≥ log m ≥ log M, and G_d·(2d+1)·(h(α) + 1) ≤ 32·σ(s)²·(2σ(s) + 1)·log m ≤ H, as 32·σ(s)³·(2σ(s) + 1) ≤ σ(s)^11 ≤ σ(s+10) (§2.9(ii) of the base). K is unramified outside M, so 8.3 gives P_M(α) ∈ R(R₀, {M}, (R₀)_l, H). The minimal polynomial of α over ℚ is the same in K and in A, of degree at most n ≤ d; so α ∈ S_α.

*Needs:* §§7.11, 8.3, 8.4, 9.1 and 10.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.9 and 3.1; Mathlib `Nat.primeFactors`; Tau Ceti `Nat.tower`.

**Checks.**

- The numerical steps hold in every growth scale: 32·σ³·(2σ + 1) ≤ σ^11 for every σ ≥ 2 (at σ = 2: 32·8·5 = 1280 ≤ 2048), and log m + 14σ + 2 ≤ 32·σ·log m for σ ≥ 2 and m ≥ 2 (at σ = m = 2: 30.7 ≤ 44.4).
- For m = 1 no field contains i and is unramified outside 1, since U(d, 1) = {ℚ} (§1.2 of the base); the statement asks m ≥ 2 only for log m > 1/2.

### 11.2 (b) All fields of bounded degree

Assume 𝒮. Let σ be a growth scale, d and s naturals with G_(2d) ≤ σ(s), and m ≥ 1. Then U(d, m) has at most T₄(σ(s+38))·m^(1/σ(s)) elements. (LSABC26: New/Corollaries/FieldCount/UnramifiedOutside.lean, FieldCount.cardLE_unramifiedOutside.)

Route. The source's. Take i ∈ A with i² = −1. For K ∈ U(d, m), L = K(i) contains i, has degree at most 2d and is unramified outside 2m (10.2 with y = i, z = −1, l = 2, N = m; ord_v(−1) = 0). By 11.1 at the degree 2d and the modulus 2m ≥ 2 there are at most T₄(σ(s+37))·(2m)^(1/σ(s)) ≤ 2·T₄(σ(s+37))·m^(1/σ(s)) such L, each with at most 2^(2d) subfields (10.3), K among them. And 2^(2d+1)·T₄(σ(s+37)) ≤ T₄(σ(s+38)) by the tower step §2.9(iii) of the base, as 2d + 1 ≤ G_(2d) ≤ σ(s).

*Needs:* §§10.2, 10.3 and 11.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.9 and 3.1; Tau Ceti `Nat.tower`.

**Checks.**

- The passage through K(i) costs only constants: at m = 1 the bound is at least T₄(σ(s+38)) ≥ 1 = #U(d, 1) for d ≥ 1, and the fields ℚ(i), ℚ(√2), ℚ(√−2) of U(2, 2) all lie in the one field ℚ(i, √2) = ℚ(ζ₈) of U(4, 2), which has five subfields.

### 11.3 (c) The constant written out

Assume 𝒮. For every d ∈ ℕ and all naturals n, m ≥ 1, U(d, m) has at most A(d, n)·m^(1/n) elements, where A(d, n) = T₄((n+1)^(2^((d+40)²))) (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2). (LSABC26: New/Corollaries/FieldCount/UnramifiedOutside.lean, FieldCount.cardLE_unramifiedOutside_explicit and FieldCount.exists_cardLE_unramifiedOutside.)

Route. The source's. Put a = (d+1)(d+79), X = (n+1)^(2^a) and σ = σ_X, a growth scale (§2.9(iv) of the base), at the level s = 0.

- G_(2d) ≤ σ_X(0): as 4d + 4 ≤ 2^(⌊d/8⌋+5) (d ≤ 8·⌊d/8⌋ + 7 and j + 1 ≤ 2^j), 2·g_(2d) = 2·(4d+4)^(8d+8) ≤ 2^((⌊d/8⌋+5)·(8d+8) + 1) ≤ 2^((d+40)(d+1) + 1) ≤ 2^a, so G_(2d) ≤ 2^(2^a) ≤ X < X + 2 = σ_X(0) (§2.8(i) of the base).
- 11.2 gives at most T₄(σ_X(38))·m^(1/σ_X(0)) fields. Here σ_X(0) = X + 2 > n, so m^(1/σ_X(0)) ≤ m^(1/n); and σ_X(38) ≤ X^(2^(39²)) = (n+1)^(2^(a + 1521)) = (n+1)^(2^((d+40)²)) (§2.8(iii) of the base), as (d+1)(d+79) + 39² = (d+40)². The tower is monotone (Tau Ceti `Nat.monotone_tower`).

Lean: `finite_and_ncard_fieldsUnramifiedOutside_le`, with U(d, m) as `fieldsUnramifiedOutside` and A(d, n) as `fieldCountConstant`.

*Needs:* §11.2; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.8, 2.9 and 3.1; Tau Ceti `Nat.monotone_tower`.

**Checks.**

- The inequality 2·(4d+4)^(8d+8) ≤ 2^((d+1)(d+79)) holds with exact integers for every d ≤ 60, with at least 62 bits to spare, the least at d = 0 (2·4^8 = 2^17 against 2^79).
- The identity (d+1)(d+79) + 1521 = (d+40)²: at d = 0, 79 + 1521 = 1600 = 40²; at d = 2, 243 + 1521 = 1764 = 42².
- Against the quadratic fields: U(2, m) has exactly 2^r elements for odd m and 2^(r+2) for even m ≥ 2, r the number of odd primes dividing m (ℚ and the quadratic fields of fundamental discriminant D ≠ 1 with every prime of D dividing m, ArithmeticStatisticsPartV §3.3), so 1, 4, 2, 8, 16, 32, 64 for m = 1, 2, 3, 6, 30, 210, 2310, an exact count confirming the formula for every m ≤ 300. These are no evidence for 𝒮; the statement asserts A(2, n)·m^(1/n), far above.

### 11.4 (d) Absorbing a power of l into the constant

For naturals n ≥ 1 and l ≤ d′: l^(l+1)·A(d′, n) ≤ A(d′ + 1, n). Hence l^(l+1)·A(d·l, n) ≤ B(d, l, n) for d ≥ 1, where B(d, l, n) = A(d·l + 1, n) (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2(iii)). (LSABC26: New/Corollaries/FieldCount/UnramifiedOutside.lean, FieldCount.pow_mul_tower_le.)

Route. The source's. Put b = (d′+40)²; l·(l+1) ≤ b as l ≤ d′, so l^(l+1) ≤ 2^(l(l+1)) ≤ 2^b. With y = (n+1)^(2^b) > b, 2^b·T₄(y) ≤ T₄(y + b) (§2.8(v) of the base with k = 3 and t = b), and y + b ≤ y² = (n+1)^(2^(b+1)) ≤ (n+1)^(2^((d′+41)²)). For d ≥ 1, l ≤ d·l = d′.

*Needs:* EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 2.8; Tau Ceti `Nat.tower`, `Nat.monotone_tower`.

**Checks.**

- n ≥ 1 is needed: A(d′, 0) = T₄(1) = 65536 for every d′ (§1.2(iii) of the base), and 2^3·65536 > 65536, so the inequality fails at n = 0, l = d′ = 2.
- l = 0 and l = 1 cost nothing: 0^1 = 0 and 1^2 = 1, and A is increasing in its first argument.

### Examples

- With σ = σ_X, 11.2 reads: if G_(2d) ≤ (X + 2)^(2^(s(s+1))), then #U(d, m) ≤ T₄((X + 2)^(2^((s+38)(s+39))))·m^(1/σ_X(s)). 11.3 is its case s = 0 with X = (n+1)^(2^((d+1)(d+79))).

### Dependencies

11.1 needs §§7.11, 8.3, 8.4, 9.1 and 10.1 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.9 and 3.1; 11.2 needs §§10.2, 10.3 and 11.1 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.9 and 3.1; 11.3 needs §11.2 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2, 2.8, 2.9 and 3.1; 11.4 needs EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 2.8.

## Layer 12: From fields unramified outside m to discriminants, the index condition and class-group torsion

Throughout, A is an algebraically closed field of characteristic 0. Nothing in this layer assumes 𝒮: each deduction holds for every constant of the count it starts from. The source counts the fields of these deductions among the subfields of a fixed algebraic closure of ℚ; here they lie in any algebraically closed field A of characteristic 0.

### 12.1 (a) The index condition bounds the ramified primes

Let K ⊆ A be an embedded field. For every prime p dividing disc K there is γ ∈ Aut(A/ℚ) with ind(K, γ) ≥ 1 and p^(ind(K, γ)) dividing disc K, where ind is the index of the base (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1). Consequently, if a ≥ 1 and K satisfies Ind(a), then K is unramified outside r = `Nat.floorRoot` a abs(disc K), the largest natural r with r^a dividing disc K; and r ≥ 1. (LSABC26: Lib/NumberField/Discriminant/FieldCounts.lean, NumberField.isUnramifiedOutside_floorRoot; Lib/NumberField/Discriminant/Index.lean, NumberField.pow_sum_cycleType_sub_one_dvd_discr.)

Route. This roadmap's; the source argues with valuation rings of the algebraic closure and the trace form modulo a prime.

- Let N ⊆ A be the normal closure of K over ℚ in A (Mathlib `IntermediateField.normalClosure`), a finite Galois extension of ℚ containing every embedding of K into A; it is normal over ℚ, although A need not be, because the minimal polynomial over ℚ of every element of K splits in the algebraically closed A (Mathlib `Algebra.IsAlgebraic.isNormalClosure_normalClosure`, `IsNormalClosure.normal`), w a prime of 𝓞_N above p, and I(w) ⊆ Gal(N/ℚ) its inertia group (Mathlib `Ideal.inertia`).
- (i) Some γ₀ ∈ I(w) moves an embedding of K. Otherwise I(w) fixes τ(K) pointwise for every embedding τ : K → N. Some prime P of 𝓞_K above p is ramified, as p divides disc K (Mathlib `NumberField.not_dvd_discr_iff_isUnramifiedIn`). Choose τ with w ∩ τ(𝓞_K) = τ(P), by transitivity of Gal(N/ℚ) on the primes above p (Mathlib `Algebra.IsInvariant.orbit_eq_primesOver`). The inertia group of w over τ(K) is I(w) ∩ Gal(N/τ(K)) = I(w), of order e(w | τ(P)), while #I(w) = e(w | p) = e(w | τ(P))·e(P | p) (Mathlib `Ideal.card_inertia_eq_ramificationIdxIn`, `Ideal.ramificationIdx_tower`); so e(P | p) = 1, a contradiction.
- (ii) For γ₀ ∈ Gal(N/ℚ) write ind(K, γ₀) for [K:ℚ] minus the number of orbits of γ₀ on the [K:ℚ] embeddings of K into N, the index of the base read in N; by (i) some γ₀ ∈ I(w) has ind(K, γ₀) ≥ 1. For γ₀ ∈ I(w) the map τ ↦ (x ↦ τ(x) mod w), from the embeddings of K into N to the ring maps 𝓞_K → 𝓞_N/w, is constant on the orbits of γ₀, so it takes at most [K:ℚ] − ind(K, γ₀) values. It takes at least Σ_(P|p) f(P | p) values: for P above p choose τ as in (i) and a Frobenius element φ_w ∈ Gal(N/ℚ) fixing w and acting as y ↦ y^p on 𝓞_N/w (Mathlib `IsArithFrobAt.exists_of_isInvariant`); the maps for φ_w^i∘τ, 0 ≤ i < f(P | p), are x ↦ τ(x)^(p^i) mod w, distinct, with kernel P. So ind(K, γ₀) ≤ Σ_P (e(P | p) − 1)·f(P | p).
- P^(e(P | p) − 1) divides the different of 𝓞_K (Mathlib `pow_sub_one_dvd_differentIdeal`), whose absolute norm is abs(disc K) (Mathlib `NumberField.absNorm_differentIdeal`); so p^(ind(K, γ₀)) divides disc K. Extend γ₀ to γ ∈ Aut(A/ℚ) (Tau Ceti `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`); as every embedding of K into A lands in N, γ permutes the embeddings as γ₀ does, and ind(K, γ) = ind(K, γ₀).
- If K satisfies Ind(a) and p divides disc K, the γ above has ind(K, γ) ≥ a, so p^a divides disc K and p divides r (Mathlib `Nat.pow_dvd_iff_dvd_floorRoot`). A prime p ∤ r therefore does not divide disc K, and is unramified (§1.2(i) of the base).

*Needs:* EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2; Mathlib `IntermediateField.normalClosure`, `Algebra.IsAlgebraic.isNormalClosure_normalClosure`, `IsNormalClosure.normal`, `Ideal.inertia`, `Algebra.IsInvariant.orbit_eq_primesOver`, `Ideal.card_inertia_eq_ramificationIdxIn`, `Ideal.ramificationIdx_tower`, `IsArithFrobAt.exists_of_isInvariant`, `pow_sub_one_dvd_differentIdeal`, `NumberField.absNorm_differentIdeal`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `Nat.floorRoot`, `Nat.pow_dvd_iff_dvd_floorRoot`; Tau Ceti `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed`.

**Checks.**

- For the cyclic cubic field of discriminant 49 the nontrivial automorphisms act by 3-cycles of index 2, so K satisfies Ind(2), and `Nat.floorRoot` 2 49 = 7: K is unramified outside 7, as it is.
- For the cubic field of x³ − x − 1, of discriminant −23 squarefree, the claim forces an automorphism of index 1 with 23^1 dividing disc K, a transposition; so K does not satisfy Ind(2), in agreement with its Galois group S₃.
- For ℚ(∛2), of discriminant −108 = −2²·3³: a transposition has index 1, and Ind(1) gives `Nat.floorRoot` 1 108 = 108; the statement says nothing more, as K fails Ind(2).

### 12.2 (b) Counts by discriminant and under the index condition

For d ∈ ℕ and reals C, ε let Cnt(d, C, ε) be the statement: for every m ≥ 1, U(d, m) has at most C·m^ε elements. Assume Cnt(d, C, ε). Then:

- for every m ≥ 1, at most C·m^ε embedded fields of degree at most d have all the primes dividing their discriminant dividing m;
- for every natural D ≥ 1, at most C·D^ε embedded fields of degree at most d have abs(disc K) = D;
- if ε ≥ 0, then for every natural a ≥ 1 and every real X ≥ 1, at most C·X^(1/a + ε) embedded fields of degree at most d with abs(disc K) ≤ X satisfy Ind(a).

(LSABC26: Lib/NumberField/Discriminant/FieldCounts.lean, NumberField.unramifiedOutside, NumberField.card_le_of_prime_dvd_discr, NumberField.card_le_of_natAbs_discr_eq, NumberField.card_le_of_discr_le_of_index, NumberField.card_le_of_discr_le.)

Route. The source's. A field all of whose discriminant primes divide m is unramified outside m, and one with abs(disc K) = D is unramified outside D (§1.2(i) of the base). For the third count: C ≥ 0, from Cnt at m = 1. Each K counted lies in U(d, r_K) with r_K from 12.1, and r_K^a ≤ abs(disc K) ≤ X, so 1 ≤ r_K ≤ X^(1/a). The fields lie in the union of the U(d, r), 1 ≤ r ≤ X^(1/a): at most X^(1/a) sets of at most C·r^ε ≤ C·X^ε elements.

*Needs:* §12.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2; ArithmeticStatisticsPartI §0.7.

**Checks.**

- a = 1: Ind(1) holds for every field (§1.1(iii) of the base), and the third count is C·X^(1+ε), the count of all fields of discriminant at most X.
- D = 1: a number field of degree at least 2 has abs(disc K) > 2 (Mathlib `NumberField.abs_discr_gt_two`), so the second count at D = 1 counts ℚ alone, and 1 ≤ C·1^ε is Cnt at m = 1, where U(d, 1) = {ℚ} for d ≥ 1.

### 12.3 (c) Class-group torsion from fields unramified outside m

For every number field K and l ≥ 1, the torsion count h_l(K) = #{c ∈ Cl(K) : c^l = 1} (ArithmeticStatisticsPartIV §3.1) satisfies

    h_l(K) ≤ l^l·#U([K:ℚ]·l, l·abs(disc K)).

Consequently, if d ≥ [K:ℚ] and Cnt(d·l, C, ε) holds, then h_l(K) ≤ l^l·l^ε·C·abs(disc K)^ε. (LSABC26: Lib/NumberField/Discriminant/FieldCounts.lean, NumberField.card_classGroup_torsion_le and NumberField.card_classGroup_torsion_le_rpow; Lib/NumberField/Ideal/Kummer.lean, NumberField.exists_torsion_classGroup_representatives and IntermediateField.cardLE_setOf_mem_of_pow_eq.)

Route. The source's.

- Embed K in A (Mathlib `IsAlgClosed.lift`); its image is an embedded field with the same degree, discriminant and class group. For c ∈ Cl(K)[l] choose a nonzero integral ideal I_c in c (Mathlib `ClassGroup.mk0_surjective`) and z_c ∈ K with (z_c) = I_c^l (Mathlib `ClassGroup.mk0_eq_one_iff`), so l divides ord_v(z_c) at every prime v; and y_c ∈ A with y_c^l = z_c.
- For c ≠ c′ no u ∈ K has z_c = z_(c′)·u^l: else I_c^l = ((u)·I_(c′))^l, so I_c = (u)·I_(c′) by unique factorisation of fractional ideals (Mathlib `FractionalIdeal.count_pow`), and c = c′.
- K is unramified outside abs(disc K) (§1.2(i) of the base), so by 10.2 the field M_c = K(y_c) ⊆ A has degree at most l·[K:ℚ] and is unramified outside l·abs(disc K): M_c ∈ U([K:ℚ]·l, l·abs(disc K)), a finite set (§1.2(ii) of the base).
- A field M with K ⊆ M ⊆ A and [M:K] ≤ l contains y_c for at most l^l classes c: the map c ↦ (ρ ↦ ρ(y_c)/y_c), from these classes to the maps from the K-embeddings ρ of M into A to the l-th roots of unity of A, is injective. If it agrees at c and c′, every ρ fixes y_c/y_(c′) ∈ M, which then lies in K (Mathlib `IsGalois.fixedField_fixingSubgroup` in the normal closure of M over K in A, which is Galois over K as every minimal polynomial over K splits in A: Mathlib `Algebra.IsAlgebraic.isNormalClosure_normalClosure`, `IsNormalClosure.normal`), and z_c = z_(c′)·(y_c/y_(c′))^l. There are at most [M:K] ≤ l embeddings ρ and at most l roots of unity.
- Every M_c is such a field, as [M_c:K] ≤ l by 10.2, and every class c′ with M_(c′) = M_c has y_(c′) ∈ M_c. So each fibre of c ↦ M_c has at most l^l elements, and h_l(K) ≤ l^l·#{M_c} ≤ l^l·#U([K:ℚ]·l, l·abs(disc K)).
- The corollary: U([K:ℚ]·l, ·) ⊆ U(d·l, ·) (§1.2(ii) of the base), and Cnt at the modulus l·abs(disc K) ≥ 1 gives C·(l·abs(disc K))^ε = C·l^ε·abs(disc K)^ε.

Lean: `card_pow_eq_one_classGroup_le_pow_mul_ncard`, the first inequality, the classes with c^l = 1 being counted in Mathlib's `ClassGroup` of 𝓞_K.

*Needs:* §§10.2 and 12.2; ArithmeticStatisticsPartIV §3.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2; Mathlib `IsAlgClosed.lift`, `ClassGroup.mk0_surjective`, `ClassGroup.mk0_eq_one_iff`, `FractionalIdeal.count_pow`, `IsGalois.fixedField_fixingSubgroup`, `Algebra.IsAlgebraic.isNormalClosure_normalClosure`, `IsNormalClosure.normal`.

**Checks.**

- K = ℚ: h_l(ℚ) = 1 ≤ l^l·#U(l, l), as ℚ ∈ U(l, l).
- K = ℚ(√−5) and l = 2: Cl(K) ≅ ℤ/2, h_2(K) = 2. The nontrivial class contains (2, 1 + √−5), whose square is (2); so z_c = 2 and M_c = ℚ(√−5, √2), of degree 4 and unramified outside 2·20 = 40, as the statement requires. The trivial class gives z = 1 and M = K.
- The degree bound on M is needed in the fibre count. For K = ℚ(√−420) and l = 2, Cl(K) ≅ (ℤ/2)³ (eight reduced forms of discriminant −420, all ambiguous), so the eight z_c pairwise differ by no square of K, and the field generated over K by all eight y_c, of degree at least 8 over K, contains y_c for eight classes, more than l^l = 4. Each M_c has degree at most 2 over K and contains y_(c′) for at most 4 classes c′.
- The map c ↦ M_c need not be injective, which is why a fibre count appears. For l = 3 and a class c of order 3, the choices I_(c²) = I_c² and z_(c²) = z_c² give y_(c²) = y_c², and K(y_c²) = K(y_c) as y_c = z_c/y_c²: two classes, one field.

### Examples

- With Cnt(2, C, ε) the first count of 12.2 at m = 6 bounds the embedded fields of degree at most 2 whose discriminant primes divide 6; there are 8 of them, ℚ and the seven quadratic fields of discriminant −3, −4, −8, −24, 8, 12, 24.

### Dependencies

12.1 needs EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 with Mathlib and Tau Ceti; 12.2 needs §12.1 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1 and 1.2 and ArithmeticStatisticsPartI §0.7; 12.3 needs §§10.2 and 12.2 with ArithmeticStatisticsPartIV §3.1 and EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2.

## Layer 13: The ten counting and torsion statements

Every statement of this layer assumes 𝒮 (EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1) and holds for every algebraically closed field A of characteristic 0; the counts are of embedded fields K ⊆ A, read as in the Conventions: the set of all such fields is finite with at most that many elements. A(d, n) = T₄((n+1)^(2^((d+40)²))) and B(d, l, n) = T₄((n+1)^(2^((d·l+41)²))) are the constants of the base (§1.2 there). The ten statements correspond to the ten propositions of the source's Statements.lean (namespace Statements), proved in its src/Theorems/NumberFields.lean. The source counts their fields among the subfields of a fixed algebraic closure of ℚ, and proves the ten statements outright, as it proves its short-tangent theorem; here the fields lie in any algebraically closed field A of characteristic 0, 𝒮 is a hypothesis, and every route is carried out in A.

### 13.1 (a) Fields whose discriminant primes divide m

Assume 𝒮. For all naturals d, n, m with n, m ≥ 1, at most A(d, n)·m^(1/n) embedded fields of degree at most d have every prime dividing their discriminant dividing m. (LSABC26: Statements.lean, Statements.card_numberFields_unramified_outside_explicit.)

Route. 11.3 gives Cnt(d, A(d, n), 1/n), and the first count of 12.2 applies.

*Needs:* §§11.3 and 12.2; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1.

**Checks.**

- d = 0: no embedded field has degree 0, so the set is empty. d = 1: ℚ alone is counted, for every m, and the statement reads 1 ≤ A(1, n)·m^(1/n).
- In degree at most 2 the count at m = 1, 2, 3, 6, 30, 210, 2310 is 1, 4, 2, 8, 16, 32, 64 (11.3), against A(2, n)·m^(1/n); a fundamental discriminant all of whose primes divide m is fixed by its set of odd prime divisors, its 2-part 1, 4 or 8 and its sign, so the elementary bound 2^(r+2) is already below 2^(2^n+2)·m^(1/n) < A(2, n)·m^(1/n), as fewer than 2^n primes are below 2^n.

### 13.2 (b) Fields of given discriminant

Assume 𝒮. For all naturals d, n, D with n, D ≥ 1, at most A(d, n)·D^(1/n) embedded fields of degree at most d have abs(disc K) = D. (LSABC26: Statements.lean, Statements.card_numberFields_discr_eq_explicit.)

Route. 11.3 and the second count of 12.2.

Lean: `finite_and_ncard_embeddedFields_discr_eq_le`, with disc K as `embeddedDiscr`.

*Needs:* §§11.3 and 12.2; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1.

**Checks.**

- D = 1: only ℚ, as a field of degree at least 2 has abs(disc K) > 2.
- In degree at most 2 at most two fields have a given abs(disc K), the first pair at 8 (ℚ(√2) and ℚ(√−2)): an exact count over abs(D) ≤ 10⁴.

### 13.3 (c) Fields of bounded discriminant

Assume 𝒮. For all naturals d, n with n ≥ 1 and every real X ≥ 1, at most A(d, n)·X^(1+1/n) embedded fields of degree at most d have abs(disc K) ≤ X. (LSABC26: Statements.lean, Statements.card_numberFields_discr_le_explicit.)

Route. 11.3 and the third count of 12.2 with a = 1, every field satisfying Ind(1) (§1.1(iii) of the base).

*Needs:* §§11.3 and 12.2; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1.

**Checks.**

- In degree at most 2 the quadratic fields are the ℚ(√D) for the fundamental discriminants D ≠ 1, one embedded field each (ArithmeticStatisticsPartV §3.3): 6, 61, 607, 6086 of them have abs(D) ≤ 10, 10², 10³, 10⁴, an exact count. The elementary bound 2X (the squarefree k ∉ {0, 1} with abs(k) ≤ X number at most 2X − 1) is far below A(2, n)·X^(1+1/n).

### 13.4 (d) Malle's upper bound with an explicit constant

Assume 𝒮. For all naturals d, a, n with a, n ≥ 1 and every real X ≥ 1, at most A(d, n)·X^(1/a+1/n) embedded fields of degree at most d with abs(disc K) ≤ X satisfy Ind(a). (LSABC26: Statements.lean, Statements.malle_upper_bound_explicit.)

Route. 11.3 and the third count of 12.2.

Lean: `finite_and_ncard_satisfiesIndexCondition_le`, with Ind(a) as `SatisfiesIndexCondition` and ind(K, γ) as `embeddingIndex`.

*Needs:* §§11.3 and 12.2; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1.

**Checks.**

- a = 1 is 13.3.
- In degree at most 2 and a ≥ 2 only ℚ is counted: every quadratic field is moved by an automorphism of index 1 (§1.1 of the base), so it fails Ind(2).

### 13.5 (e) Class-group torsion

Assume 𝒮. For all naturals d, l, n with l, n ≥ 1 and every number field K with [K:ℚ] ≤ d, #Cl(K)[l] ≤ B(d, l, n)·abs(disc K)^(1/n). (LSABC26: Statements.lean, Statements.classGroup_torsion_le_explicit.)

Route. 11.3 at the degree d·l gives Cnt(d·l, A(d·l, n), 1/n); 12.3 gives #Cl(K)[l] ≤ l^l·l^(1/n)·A(d·l, n)·abs(disc K)^(1/n) ≤ l^(l+1)·A(d·l, n)·abs(disc K)^(1/n), as l^(1/n) ≤ l; and 11.4 bounds this by B(d, l, n)·abs(disc K)^(1/n), as d ≥ [K:ℚ] ≥ 1.

Lean: `card_pow_eq_one_classGroup_le_fieldCountConstant`, with B(d, l, n) written A(d·l + 1, n).

*Needs:* §§11.3, 11.4 and 12.3; ArithmeticStatisticsPartIV §3.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1.

**Checks.**

- l = 1: #Cl(K)[1] = 1 ≤ B(d, 1, n)·abs(disc K)^(1/n).
- Imaginary quadratic data: #Cl(K)[2] = 2^(t−1), t the number of primes dividing disc K (Tau Ceti `TauCeti.Multiquadratic.natCard_classGroup_sq_eq_one_eq_two_pow`), with the values 2, 4, 8, 16 first at disc K = −15, −84, −420, −5460; from reduced binary quadratic forms (ImaginaryQuadraticClassNumber §1.3), #Cl(K)[3] is 3 at −23 and 9 at −3299, where Cl(K) ≅ ℤ/3 × ℤ/9 of order 27; the class number is 1 exactly at −3, −4, −7, −8, −11, −19, −43, −67, −163 (ImaginaryQuadraticClassNumber §3.6). The bound asserts B(2, l, n)·abs(disc K)^(1/n), with (n+1)^(2^2025) on top for l = 2 and (n+1)^(2^2209) for l = 3; the class-number bound √(abs D)·(1 + log abs D)/π of ImaginaryQuadraticClassNumber §2.3, stated for D ≠ −3, −4, is smaller at each of these fields where it is stated. These data are no evidence for 𝒮.

### 13.6 (a′)–(e′) The forms with an arbitrary exponent

Assume 𝒮. For every d ∈ ℕ (and every a ≥ 1 in (d′), every l ≥ 1 in (e′)) and every real ε > 0 there is a real C such that:

- (a′) for every m ≥ 1, at most C·m^ε embedded fields of degree at most d have every prime dividing their discriminant dividing m;
- (b′) for every D ≥ 1, at most C·D^ε have abs(disc K) = D;
- (c′) for every real X ≥ 1, at most C·X^(1+ε) have abs(disc K) ≤ X;
- (d′) for every real X ≥ 1, at most C·X^(1/a+ε) with abs(disc K) ≤ X satisfy Ind(a), and C can be taken independent of a;
- (e′) for every number field K with [K:ℚ] ≤ d, #Cl(K)[l] ≤ C·abs(disc K)^ε.

C is chosen after d, ε (and a, l), before m, D, X, K. (LSABC26: Statements.lean, Statements.card_numberFields_unramified_outside, Statements.card_numberFields_discr_eq, Statements.card_numberFields_discr_le, Statements.malle_upper_bound, Statements.classGroup_torsion_le.)

Route. Take n ≥ 1 with 1/n < ε. As m^(1/n) ≤ m^ε for m ≥ 1, Cnt(d, A(d, n), ε) holds by 11.3, and 12.2 gives (a′)–(d′) with C = A(d, n), independent of a; 11.3 at the degree d·l and 12.3 give (e′) with C = l^l·l^ε·A(d·l, n).

*Needs:* §§11.3, 12.2 and 12.3; ArithmeticStatisticsPartIV §3.1; EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1.

**Checks.**

- The order of the quantifiers matters: a C chosen after m would make (a′) a restatement of the finiteness of U(d, m) (Hermite's theorem, through §1.2(ii) of the base), which needs no input.

### Examples

- At d = 2, n = 1 the explicit constant A(2, 1) is T₄(y) with log₂ y = 2^1764; A(0, n) has (n+1)^(2^1600) on top, and B(1, 1, 1) = A(2, 1).

### Dependencies

13.1 and 13.2 need §§11.3 and 12.2 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1; 13.3 and 13.4 need §§11.3 and 12.2 with EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1; 13.5 needs §§11.3, 11.4 and 12.3 with ArithmeticStatisticsPartIV §3.1 and EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.2 and 3.1; 13.6 needs §§11.3, 12.2 and 12.3 with ArithmeticStatisticsPartIV §3.1 and EffectiveCountsOfNumberFieldsAndClassGroupTorsion §§1.1, 1.2 and 3.1.

## Downstream consumers

- EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII, the third part of this family, is planned as the continuation of this roadmap: it compares the ten statements of Layer 13 with the counts of number fields and the bounds for class groups already in the library, and the discriminant bound of 10.1 with the library's other discriminant bounds.
- ArithmeticStatisticsPartV, in its section on Malle predictions, states the weak form of Malle's conjecture over a number field k for a transitive permutation group G. Over k = ℚ, 13.4, given 𝒮, bounds the count in its upper clause with an explicit constant once one further step is added: a field whose normal closure has group G, in its action on the embeddings, satisfies Ind(a) for a the least index of a nontrivial element of G, since every γ acts on Hom(K, A) through an element of G. No roadmap states that step; it is planned for EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII.
- A roadmap that proves 𝒮 turns the conditional statements of Sections 8.4, 11.1–11.3 and 13.1–13.6 into theorems. Layers 7, 9, 10 and 12 do not use 𝒮; the discriminant bound and the ramification of extensions by an l-th root of Layer 10 serve any roadmap on restricted ramification.

## Scope and ownership

This roadmap owns:

- derivative minors, minor sets and admissible minor sets, the arithmetic derivation, and its bounds, vanishing and heights (7.1, 7.11–7.14);
- dual numbers with the rescaling [a]_c, slow sets, slow evaluations of polynomial families, and the lemmas on slow minors, few sums, slow integer families and the velocity of a simple root (7.2, 7.3, 7.5–7.10);
- relative minima, the point of derivative minors, its integrality, rigidity and count (8.1–8.4), and the generating relative minimum of small height (9.1);
- the root-discriminant bound for extensions unramified outside a finite set, the ramification of extensions by an l-th root (10.2, a variant of Tau Ceti's statement for a radicand that is a unit at v, and of the case of S-units that ArithmeticGaloisDuality §R02.3.1 states: it allows an order at v divisible by l and adds the form over ℚ), and the bound 2^([L:k]) for intermediate fields (10.1–10.3);
- the counts of fields unramified outside m for every growth scale and with the constant written out (11.1–11.4), the deductions (12.1–12.3), and the ten statements (13.1–13.6).

The further rules for sizes of 7.4 belong with the sizes of EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2, and are planned here in a section of their own.

It leaves to other roadmaps and to the libraries:

- the counted objects, the vocabulary of places, sizes, tangent spaces to relations, the log tangent norm, rigid points and growth scales, the proposition 𝒮 and the count of rigid points: stated by EffectiveCountsOfNumberFieldsAndClassGroupTorsion (its §§1.1, 1.2, 2.1–2.3, 2.5, 2.7–2.9, 3.1 and 6.3);
- embedded number fields: stated by ArithmeticStatisticsPartI §0.7; the torsion counts h_l(K) = #Cl(K)[l]: stated by ArithmeticStatisticsPartIV §3.1; unramifiedness outside a set of primes and Hermite's finiteness: stated by ArithmeticGaloisDuality §R02.3.1, through the base;
- the exponent bound e − 1 + v_P(e) for the different: the completed roadmap NumberFieldArithmetic, in its milestone on exact tame and wild exponents, realised in Tau Ceti;
- Serre's bound for relative discriminants: stated by ExplicitNumberFields §0.7, which this roadmap neither uses nor restates; the comparison of the bound of 10.1 with it, and with the library's bound through the ramified primes, lies outside this roadmap and is planned for the third part of this family, EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII;
- dual numbers, adjugates and Cramer's rule, Taylor expansion, the absolute height, differents, inertia and Frobenius elements, Minkowski's theorem for 𝓞_K, primitive elements and the Galois correspondence, roots of polynomials, class groups and unique factorisation of fractional ideals: already in Mathlib; lemmas on absolute heights and their local-to-global bounds, root discriminants in towers, the bound 4^n for lcm(1, …, n), the wild bound for the different, the ramification of an l-th root of a unit at v, and the extension of automorphisms to an algebraically closed field: already in Tau Ceti.

It does not plan the proof of 𝒮, nor the development's further statements on derivative minors that no route here uses (a lower bound for their heights, the velocity of a coordinate along a tangent vector, short derivations), nor the reduction of a count for a given Galois group to the index condition.

## Exact supplier contracts

### From Mathlib

- Dual numbers and linear algebra: `DualNumber`, `TrivSqZeroExt.fst`, `TrivSqZeroExt.snd`, `Module.Dual`, `Matrix.adjugate`, `Matrix.mul_adjugate`, `Matrix.cramer_eq_adjugate_mulVec`, `Matrix.cramer_apply`, `Matrix.det_apply`.
- Polynomials: `minpoly`, `minpoly.aeval`, `minpoly.dvd`, `Polynomial.derivative`, `Polynomial.Separable`, `Polynomial.eval`, `Polynomial.taylor`, `Polynomial.SplittingField`, `Polynomial.card_roots'`, `Nat.choose`, `MvPolynomial.pderiv`, `MvPolynomial.totalDegree`.
- Absolute values: `AbsoluteValue`, `IsNonarchimedean`.
- Number fields: `NumberField.InfinitePlace`, `NumberField.InfinitePlace.prod_eq_abs_norm`, `NumberField.RingOfIntegers`, `NumberField.rootDiscr` (abs(disc K)^(1/[K:ℚ])), `NumberField.absNorm_differentIdeal`, `NumberField.not_dvd_discr_iff_isUnramifiedIn`, `NumberField.totalWeight_eq_finrank`, `NumberField.logHeight₁_eq` (the height relative to K as a sum over the places of K).
- Geometry of numbers: `NumberField.mixedEmbedding.minkowskiBound`, `NumberField.mixedEmbedding.volume_fundamentalDomain_latticeBasis`, `NumberField.mixedEmbedding.convexBodyLT_volume`, `NumberField.mixedEmbedding.exists_ne_zero_mem_ringOfIntegers_lt` (a nonzero integer in a box of volume above the Minkowski bound), `NumberField.Embeddings.finite_of_norm_le`.
- Ramification: `Algebra.IsUnramifiedIn`, `Algebra.isUnramifiedIn_iff_forall_ramificationIdx_eq_one`, `dvd_differentIdeal_iff` (a prime divides the different iff it is ramified), `pow_sub_one_dvd_differentIdeal`, `Ideal.sum_ramification_inertia`, `Ideal.ramificationIdx_tower`, `Ideal.inertia`, `Ideal.card_inertia_eq_ramificationIdxIn`, `Algebra.IsInvariant.orbit_eq_primesOver`, `IsArithFrobAt.exists_of_isInvariant`.
- Fields: `Field.primitive_element_iff_algHom_eq_of_eval` (α generates over k iff only one k-embedding takes a given value at α), `AlgebraicClosure`, `IsAlgClosure.ofAlgebraic`, `IsAlgClosure.normal`, `IntermediateField.normalClosure`, `Algebra.IsAlgebraic.isNormalClosure_normalClosure` and `IsNormalClosure.normal` (the normal closure of K/k inside a field where every minimal polynomial of K over k splits is normal over k), `IsGalois.normalClosure_of_isSeparable` (inside a field normal over k), `IsGalois.intermediateFieldEquivSubgroup`, `IsGalois.fixedField_fixingSubgroup`, `IsAlgClosed.lift`.
- Arithmetic: `Nat.lcmUpto` (lcm(1, …, n)), `Nat.floorRoot` (the largest r with r^a dividing a given natural), `Nat.pow_dvd_iff_dvd_floorRoot`, `Nat.primeFactors`, `ClassGroup.mk0_surjective`, `ClassGroup.mk0_eq_one_iff`, `FractionalIdeal.count_pow`.
- In the statements of `Suggested.lean`: `IntermediateField`, `NumberField.discr`, `ClassGroup`, `AlgEquiv.arrowCongr` (the permutation τ ↦ γ∘τ of Hom(K, A)), `MulAction.orbitRel.Quotient` and `Subgroup.zpowers` (its orbits), `NumberField.absLogHeight₁`.

### From Tau Ceti

- Heights, in TauCeti/NumberTheory/Height/NumberField.lean: `NumberField.absLogHeight₁_eq_div` (the absolute height is the height relative to K divided by [K:ℚ]), `NumberField.absLogHeight₁_eq_of_minpoly_eq`, `NumberField.absLogHeight₁_natCast`.
- Local-to-global bounds for heights: `Height.mulHeight₁_le_pow_mul_prod_mulHeightAff` (TauCeti/NumberTheory/Height/LinearForm.lean), `Height.mulHeightAff_fin_one` (TauCeti/NumberTheory/Height/Affine.lean), `AbsoluteValue.apply_aeval_le_of_totalDegree_le` and `IsNonarchimedean.apply_aeval_le_of_totalDegree_le` (TauCeti/RingTheory/MvPolynomial/Abv/Eval.lean).
- Least common multiples: `Nat.lcmUpto_le_four_pow` (TauCeti/NumberTheory/LcmUpto.lean), lcm(1, …, n) ≤ 4^n.
- Discriminants and differents: `TauCeti.NumberField.rootDiscr_eq_mul_rpow_absNorm_differentIdeal` (TauCeti/NumberTheory/NumberField/Discriminant/Tower.lean), `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_le_ramificationIdx_sub_one_add_multiplicity_span` (TauCeti/NumberTheory/NumberField/LocalGlobal/Different/Wild.lean).
- Radical extensions: `TauCeti.NumberField.isUnramifiedIn_adjoin_simple_of_pow_eq_of_valuation_eq_one` (TauCeti/NumberTheory/NumberField/Kummer/Ramification.lean): for x in a field containing the number field K with x^n = a ∈ K, a finite place v of K with n ∉ v and v(a) = 1 is unramified in K(x).
- `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed` (TauCeti/FieldTheory/IsAlgClosed/Automorphism.lean); `Nat.tower` and `Nat.monotone_tower` (TauCeti/Data/Nat/Tower.lean).
- `TauCeti.GlobalNumberFields.Place` (TauCeti/NumberTheory/NumberField/Global/Places/Basic.lean), the places on which the repeated definitions of the base in `Suggested.lean` are built; `NumberField.FinitePlace.relativeAbsValue` (TauCeti/NumberTheory/NumberField/PlacesOver/Relative.lean), the root of a finite place of exponent its local degree e·f over a subfield, which over ℚ is the step-normalised absolute value at a prime: p^(−ord_w(x)/e(w | p)); `Valuation.ord` (TauCeti/RingTheory/Valuation/Discrete/Order.lean), the order −log v(x) of a ℤ-valued discrete valuation v, with the value 0 where v vanishes, which applied to Mathlib's valuation at a prime is the order ord_w of the repeated definitions; `Valuation.ord_mul` (the same file), its additivity ord(f·g) = ord(f) + ord(g) where v(f) and v(g) are nonzero, used in 7.2(i).

### From TauCetiRoadmap.EffectiveCountsOfNumberFieldsAndClassGroupTorsion

- Conventions: embedded fields in A, counts, log, heights, towers, the step normalisation of places.
- §1.1, the index ind(K, γ) of an automorphism of A on the embeddings of K and the condition Ind(a), with Ind(1) for every field.
- §1.2, unramifiedness outside m, characterised for m ≥ 1 by the primes dividing the discriminant; the sets U(d, m), increasing in d and finite for m ≥ 1, with U(d, 1) = {ℚ} for d ≥ 1; the constants A(d, n) and B(d, l, n) = A(d·l + 1, n).
- §2.1, places with |·|_w, ord_w and step_w; integrality as |x|_𝔭 ≤ 1 at every prime; restriction to a subfield, with ord_w = e(w | q)·ord_q on k.
- §2.2, sizes of integer polynomials and of ring elements over a set. §2.3, the tangent spaces 𝒯_g(y; S), with (i) monotonicity, (ii) vanishing at zero or constant coordinates and (v) restriction along maps of coordinates. §2.5, the log tangent norm and its lattice Λ_x, with (i) the description by a simple pole.
- §2.7, the rigid points R(g, C, η, H). §2.8, the sequence σ_X with items (i), (iii) and (v). §2.9, growth scales with (i)–(iv).
- §3.1, the proposition 𝒮, assumed by the conditional statements, which `Suggested.lean` repeats as `ShortTangentStatement` with the definitions of §§2.1–2.6 it rests on, with the same values. §6.3, the count T₄(σ(s+26))·e^(H/σ(s))·e^(Σ_l η_l) of rigid points, given 𝒮.

### From TauCetiRoadmap.ArithmeticStatisticsPartI

- §0.7, *Discriminant-ordered fields*: embedded number fields, the finite-dimensional intermediate fields of a field of characteristic 0.

### From TauCetiRoadmap.ArithmeticStatisticsPartIV

- §3.1, *Field counts and class-group statistics*: h_m(K) = #{c ∈ Cl(K) : c^m = 1} for a number field K and m ≥ 1, the class group being Mathlib's `ClassGroup` of 𝓞_K.

### From TauCetiRoadmap.ArithmeticGaloisDuality

- §R02.3.1: the convention that an extension is unramified outside a set S of primes when Mathlib's `Algebra.IsUnramifiedIn` holds at every prime outside S, with which the notion of Layer 10 for extensions L/K agrees; it is cited for comparison only, as Layer 10 writes that notion directly with Mathlib's predicate and uses nothing of the section. The same section states that an n-th root of an S-unit generates an extension unramified outside S and the places dividing n; 10.2 differs from that statement as it differs from Tau Ceti's declaration on radicals of v-units, allowing an order at v divisible by l, and adds the form over ℚ.

### Used in Checks only

- ArithmeticStatisticsPartV §3.3, the count of quadratic fields by fundamental discriminants; ImaginaryQuadraticClassNumber §1.3, forms and ideal classes, §2.3, the bound for class numbers of imaginary quadratic fields, and §3.6, the imaginary quadratic fields of class number one.
- Tau Ceti `TauCeti.Multiquadratic.natCard_classGroup_sq_eq_one_eq_two_pow` (TauCeti/NumberTheory/Multiquadratic/Quadratic/AmbiguousClassNumber.lean): for K = ℚ(√d) with d < 0 squarefree, exactly 2^(t−1) classes c of K have c² = 1, t the number of primes ramified in K. `TauCeti.Multiquadratic.card_intermediateField_adjoin_range` (TauCeti/NumberTheory/Multiquadratic/Subfield/Lattice.lean): over a field K in which 2 ≠ 0, if root_i² = d_i ∈ K for i in a finite set ι and no nonempty product of the d_i is a square in K, then K(root_i : i ∈ ι) has as many intermediate fields over K as (ℤ/2)^ι has 𝔽₂-subspaces (Check of 10.3).
- Mathlib `NumberField.abs_discr_gt_two` (Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean): a number field of degree at least 2 has abs(disc K) > 2 (Checks of 12.2 and 13.2).

## References

- [LSABC26] Luke Sernau, with Claude (a rewriting, with the proofs credited to Levent Alpöge et al., with Claude), *abc-lean: abc, Riemann, Vojta and related theorems, in Lean 4*, GitHub repository lsernau/abc-lean, commit 6b1a33c1a32933e35fb9584b09ac00f74f4eea16, 2026. https://github.com/lsernau/abc-lean/tree/6b1a33c1a32933e35fb9584b09ac00f74f4eea16. Files cited: Statements.lean; src/Theorems/NumberFields.lean; src/New/Vojta/RootVelocity/Main.lean and ShortOverSubfield.lean; src/New/Vojta/TangentLifting/Defs.lean, MovingSpaces.lean, SlowFamilies.lean, ScalingFactors.lean and OneVariable.lean; src/New/Corollaries/FieldCount/RelativeMinimum.lean and UnramifiedOutside.lean; src/Lib/Elimination/Ball.lean, Arithmetic/FewCombinations.lean, Polynomial/Ball.lean, Polynomial/Combination.lean and Root/Derivative.lean; src/Lib/Polynomial/Multivariate/TotalDegree.lean; src/Lib/LinearAlgebra/Determinant/BestBasis.lean; src/Lib/Valuation/Polynomial/TaylorRelation.lean; src/Lib/NumberField/House/SmallGenerator.lean; src/Lib/NumberField/Approximation/Covering.lean; src/Lib/NumberField/Discriminant/Bounds.lean, Different.lean, FieldCounts.lean and Index.lean; src/Lib/NumberField/Ideal/Kummer.lean; src/Lib/NumberField/Galois/Inertia.lean.

# Roadmap: arithmetic tensor prices

**Summary.** This roadmap prices tensors over valued fields and studies these prices over number fields, with the geometry of numbers and the two-error rank estimates they need. Tensors have their legs placed at the sites of a set X. A flexible price for a nonarchimedean absolute value v is additive under ⊗, moves by log₂ v(c) under scaling by c, and does not increase under restrictions over the valuation ring of v. A local price at a width function W also takes the soft maximum soft_(W(S)) of the values on tensors occupying disjoint coordinate blocks at every site of a finite set S. No statement rests on an existence hypothesis: no geometric price is constructed, and samples are constructed only for the cut prices.

The headline theorems:

- *Geometry of numbers.* For an additive subgroup Γ of an n-dimensional real inner product space, n ≥ 1, and H > 0: if ⟨y, x⟩ lies within 1/8 of ℤ for every y in the dual group Γ* with ‖y‖ ≤ H, then x lies within n²/H of Γ. Over a number field K of degree r, closed balls of radii 2^(ρ_v) at the places v, with 2^(ρ_v) a value of |·|_v at finite v and the ball the ring of integers of K_v at almost all v, have a common point in K if Σ_v n_v·ρ_v ≥ log₂(r·|d_K|^(1/r)).
- *Ranks under two errors.* For integers p ≥ 2, N ≥ 0, b ≥ 0 and q ≥ 1: if I_N = Z + G + E with Z ∈ p^(−b)·M_N(ℤ), G ∈ p^q·M_N(ℤ) and Σ_(i,j) |E_ij| = ε₁ < 1, then rank Z ≥ (qN − ε₁·log_p e)/(q + b). If X ⪯₂ Y for tensors with dyadic entries (powers of X are approximated within both errors by few restrictions of the same powers of Y), the flattening rank of X across every cut is at most that of Y.
- *Forced values and cut prices.* A local price for v at width W gives a matrix at two sites a ≠ b the value soft_g of log₂ of the absolute values of its elementary divisors over the valuation ring, g = W({a, b}). For the trivial absolute value, g·log₂ of the flattening rank across a fixed set of sites (−∞ at zero tensors) is a local price at the cut width, with samples at every finite place and exponent: local prices for an absolute value extending a power of |·|_v that lie below it on integral tensors.
- *Product-formula bounds.* Let H be a local price for the trivial absolute value of a number field K, M a nonzero integral matrix of rank r at two sites, and P_v samples of H at exponents t_v > 0 at the places v of a finite set s of finite places. Then Σ_(v∈s) n_v(P_v(M) − H(M))/t_v + arch(M) ≥ (1/2)·log₂ r, where arch weighs log₂ of Euclidean norms at the infinite places. H has the archimedean obstruction at M and satisfies the height inequality there with the bound (1/2)·log₂ r, two limits on how closely powers of M can be approximated by cheaper tensors, at the infinite and at the finite places (Layer 11).

The roadmap builds on SpectralPointsOfPlacedTensors (placed tensors, prices, the upper price, the crossing tensor), AsymptoticSpectra (flattening ranks), GlobalNumberFields and SubspaceTheorem (places, the product formula, density of K in the finite adeles) and GeometryOfNumbersAndQuadraticArithmetic (covering radii), and on the pinned Tau Ceti dual lattices, heights, soft maximum, Smith normal form over valuation rings and Eckart–Young theorem.

Below, Layers 1–2 treat transference, mesh separation, heights and adelic covering; Layers 3–7 ranks under two errors, the comparison ⪯₂, the crossing rule, tables and block discounts; Layers 8–10 flexible, local and geometric prices with their laws and forced values; Layer 11 the archimedean obstruction and the height inequality; Layer 12 samples and the product formula.

## Conventions

- **Units.** Logarithms are to base 2, and prices, sizes and heights are in bits, as in SpectralPointsOfPlacedTensors (Conventions, "Units"). ACT uses natural logarithms; they multiply every price, size and height by ln 2 and change no statement below.
- **Tensors and placed tensors.** Tensors are Tau Ceti `TauCeti.CoordTensor` over a commutative ring: ⊕ is its `+`, ⊗ is its `*`, and ordinary sums of tensors of one format are written + or Σ. Placed tensors, their grouped tensors T_x, products and powers of placed tensors, labels Δ_S(q), wires E_ab(q), restriction ≤ and ≈ are those of SpectralPointsOfPlacedTensors 1.1–1.4. Every function of placed tensors below depends only on the grouped tensor on a finite set of sites containing the placement, padded with sites of dimension 1. A matrix at two sites a ≠ b is a placed tensor whose legs lie at a and b, read as the matrix between its legs at a and its legs at b (SpectralPointsOfPlacedTensors 1.1). Its rank is the rank of that matrix.
- **Integral restrictions.** For a subring O of a field K, a placed tensor U is an O-restriction of T if, on a finite set S of sites containing both placements, U_y = (⊗_(s∈S) A_s)·T_x with one matrix A_s over O at each site. The restrictions of SpectralPointsOfPlacedTensors 1.2 and 1.4 used below (padding, all-ones covectors, the covector that equates two indices, moving a leg along a wire, ordinary sums as restrictions of direct sums) have matrices with entries 0 and 1, so they are O-restrictions for every O.
- **Diagonal tensors.** For a nonempty finite set S of sites and c = (c₁, …, c_q), D_S(c) = Σ_(j≤q) c_j·⊗_(s∈S) e_j has one leg of dimension q at each site of S. D_S(1, …, 1) is the label Δ_S(q).
- **Number fields.** K is a number field of degree [K : ℚ], O_K its ring of integers, d_K its discriminant and r₁, r₂ its numbers of real and complex places. Places are the elements of Tau Ceti `TauCeti.GlobalNumberFields.Place K`. At a place v above the place p ≤ ∞ of ℚ, |·|_v is the absolute value on K extending the usual one of ℚ_p, and n_v = [K_v : ℚ_p]/[K : ℚ]. So Σ_(v|p) n_v = 1 and n_v ≥ 1/[K : ℚ]. The one adapter to the library is n_v·log₂|x|_v = log₂ `TauCeti.GlobalNumberFields.normAbs` v x (DiophantineApproximationAndTranscendence 2.5); this roadmap defines no other normalisation. A tensor over K is integral if its entries lie in O_K. At an infinite place w, ‖T‖_w is the Euclidean norm of the entries of T under an embedding inducing w, and arch(T) = Σ_(w|∞) n_w·log₂‖T‖_w.
- **Two errors.** P-closeness of complex numbers and tensors and the height of a dyadic rational are defined in 3.1.
- **Values in ℝ ∪ {−∞}.** The prices of Layers 8–12 take values in `WithBot ℝ`, with −∞ + c = −∞, 2^(−∞) = 0 and log₂ 0 = −∞. The soft maximum soft_w is defined in 8.1.
- **Width functions.** A width function on a set X of sites is a function W from the finite subsets of X to ℝ that is ≥ 0 on nonempty sets and 0 on singletons (8.4). SpectralPointsOfPlacedTensors 6.1 calls a number w a width of a set A of sites when labels on A have upper price at most w·log₂ q. That is a different notion, and this roadmap always says "width function" for its own.
- **First intrinsic volume.** For a finite S ⊂ ℝ², V₁(S) is the first intrinsic volume of the convex hull of S (SpectralPointsOfPlacedTensors 8.1, where it is written W(S); here W is reserved for width functions): the length of a segment, half the perimeter of a triangle, and 0 for a point.
- **Junk values.** Prices in the sense of SpectralPointsOfPlacedTensors 4.1 are constrained only on nonzero tensors, as there. The prices of Layer 8 take the value −∞ exactly at zero tensors. Where a price of Layers 8–12 is read as a price or a price system in the sense of SpectralPointsOfPlacedTensors 4.1 or 5.1, which are real-valued and, for price systems, 0 at zero tensors, it is taken with the value 0 at zero tensors instead (9.3(b)).
- **Sources.** Every route is written out here from cited statements and earlier sections. No statement rests on ATG or ACT, which are unrefereed; their numbers locate material. OAI26lib is context only: no declaration is taken from it. 1.1–1.4, 3.1–3.3, 5.1–5.3, 6.1–6.2, 7.1, 7.3, 10.1, 11.1–11.3 and 12.1–12.3 cite no published source: their statements and routes are given here in full. Elsewhere ATG or ACT locates a statement and the route is again given here.
- **Formal statements.** The headline statements are stated against the pinned Mathlib and Tau Ceti in the companion Lean file, in the namespace of this roadmap; each declaration is named at its section. There a tensor on a finite set S of sites is a coordinate tensor whose parties are the points of S, that is, a placed tensor with its legs grouped at their sites (SpectralPointsOfPlacedTensors 1.3). A function of placed tensors, such as a price of Layer 8, is a family of functions on the tensors on the finite sets of sites, unchanged by padding with sites of dimension 1 (`pad`). A tensor is nonzero when some coordinate is nonzero (`IsNonzero`), the flattening rank across a set of parties is `flatRank`, an O-restriction is `IsIntegralRestriction`, a matrix at two sites a ≠ b is `ofMatrix`, ‖·‖_w is `archNorm` and arch is `arch`; powers are `npowRec`. At a finite place v the Lean statements use the degree-normalised `TauCeti.GlobalNumberFields.normAbs`, which is |·|_v^(n_v). So a sample at exponent t (12.1) has exponent e = t/n_v there, and a bound |y|_v ≤ 2^(n·a_v) (11.1) reads `normAbs` v y ≤ 2^(n·β_v) with β_v = n_v·a_v. The radii of the adelic covering (2.5) are read in the normalised absolute value of K_v at finite v and in the usual absolute value of K_v at infinite v. Every headline statement is in the Lean file, with the definitions it needs, and nothing else is: the other targets of this README, among them the forms 1.3–1.5 and 2.1–2.4, the crossing rule of Layer 5, the tables and block discounts of Layers 6–7, the laws of Layer 9, the statements on geometric prices, the cases 11.2(a), 11.2(c) and 11.3, the bullets of 12.2 other than the one on matrices, and 12.3, are not restated there.

## Layer 1: Transference for additive subgroups

### 1.1 Dual groups of additive subgroups

Let E be a finite-dimensional real inner product space and Γ ⊆ E an additive subgroup, neither discrete nor spanning in general. Its dual group Γ* = {y ∈ E : ⟨y, z⟩ ∈ ℤ for all z ∈ Γ} is Tau Ceti `ZLattice.dual` of Γ viewed as a ℤ-submodule. Γ is dense exactly when Γ* = 0. This is Tau Ceti `AddSubgroup.dense_iff_forall_dual_eq_zero` read through the inner product: that theorem says that Γ is dense exactly when every real linear functional with integer values on Γ is zero, and y ↦ ⟨y, ·⟩ identifies Γ* with these functionals. This section adds the facts that the induction of 1.2 uses. No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Arith) treats the topic, as context only.

*Needs:* Tau Ceti `ZLattice.dual`, `ZLattice.mem_dual`, `ZLattice.mem_dual_of_mem_orthogonal_span`, `ZLattice.dual_map_orthogonalProjectionOnto`, `ZLattice.dual_comap_subtype_of_le`, `AddSubgroup.dense_iff_forall_dual_eq_zero`.

Proved here:

- Γ* is closed, and the dual of the closure of Γ is Γ*: the pairing is continuous and ℤ is closed in ℝ.
- If Γ is orthogonal to w, the whole line ℝw lies in Γ* (`ZLattice.mem_dual_of_mem_orthogonal_span`).
- *Projections.* For a subspace V with orthogonal projection π, the dual of π(Γ) taken inside V is Γ* ∩ V (`ZLattice.dual_map_orthogonalProjectionOnto`). If Γ ⊆ V, the dual of Γ inside V is Γ* ∩ V (`ZLattice.dual_comap_subtype_of_le`).
- *Primitive dual vectors.* Let Γ be a lattice, that is discrete and spanning, and w ∈ Γ* nonzero and not an integer multiple k·w′ with k ≥ 2 and w′ ∈ Γ*. Then ⟨w, z₀⟩ = 1 for some z₀ ∈ Γ, and Γ = (Γ ∩ w^⊥) ⊕ ℤz₀. Indeed ⟨w, Γ⟩ is a subgroup dℤ of ℤ with d ≠ 0 because Γ spans E. If d ≥ 2, then w/d ∈ Γ*, which is excluded.

**Checks.**

- *Dense subgroup.* For Γ = ℤ + √2·ℤ ⊆ ℝ, y ∈ Γ* needs y ∈ ℤ and √2·y ∈ ℤ, so Γ* = 0, and Γ is dense.
- *Non-spanning subgroup.* For Γ = ℤ × {0} ⊆ ℝ², Γ* = ℤ × ℝ, which is not discrete.
- *Primitive vector.* For Γ = ℤ(1, 1) + ℤ(1, −1) ⊆ ℝ², Γ* is (1/2)·Γ. The vector w = (1/2, 1/2) is primitive in Γ*, and ⟨w, (1, 1)⟩ = 1.

### 1.2 Transference in a Euclidean space

Let E have dimension n ≥ 1, Γ ⊆ E an additive subgroup, x ∈ E and H > 0. If ⟨y, x⟩ lies within 1/8 of an integer for every y ∈ Γ* with ‖y‖ ≤ H, then some z ∈ Γ has ‖x − z‖ ≤ n²/H. Letting H → ∞: if ⟨y, x⟩ ∈ ℤ for every y ∈ Γ*, then x lies in the closure of Γ, which for Γ* = 0 is the "if" half of Tau Ceti `AddSubgroup.dense_iff_forall_dual_eq_zero`, read through the inner product as in 1.1. No published source for the quantitative statement is cited; GeometryOfNumbersAndQuadraticArithmetic 4.4 has Banaszczyk's sharper bounds for lattices (Ban93, (2.2), p. 632, background), and OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Arith) treats the topic, as context only. Lean: `exists_mem_norm_sub_le_of_forall_dual`, for Γ a ℤ-submodule of E with its dual `ZLattice.dual`.

*Needs:* 1.1; Tau Ceti `ZLattice.covolume_dual`; Mathlib `MeasureTheory.exists_pair_mem_lattice_not_disjoint_vadd` (Blichfeldt), `MeasureTheory.exists_ne_zero_mem_lattice_of_measure_mul_two_pow_lt_measure` (Minkowski), `OrthonormalBasis.measurePreserving_repr`.

Route. Prove by induction on n ≥ 0 the claim C(n): for every h > 0, if ⟨y, x⟩ lies within 1/8 of ℤ for every y ∈ Γ* with ‖y‖² ≤ n·h², then ‖x − z‖²·h² ≤ n³ for some z ∈ Γ. The statement is C(n) with h = H/√n. C(0) holds with z = x = 0. Changing x by an element of Γ changes neither the hypothesis nor the conclusion. Let E have dimension n + 1.

1. *Γ does not span E.* Take a unit vector w orthogonal to Γ. Every tw lies in Γ*, and t·⟨w, x⟩ stays within 1/8 of ℤ for |t| ≤ √(n + 1)·h. Since t ↦ t·⟨w, x⟩ is continuous and vanishes at 0, |⟨w, x⟩| ≤ 1/(8√(n + 1)·h). In w^⊥ the dual of Γ is Γ* ∩ w^⊥ (1.1), and its vectors y pair with the projection x′ of x as with x. So C(n) gives z ∈ Γ with ‖x′ − z‖²h² ≤ n³, and ‖x − z‖²h² ≤ n³ + 1/(64(n + 1)) ≤ (n + 1)³.
2. *Γ contains w ≠ 0 with ‖w‖·h ≤ 2(n + 1).* Project Γ and x orthogonally to w^⊥. By 1.1 the dual of the projected group inside w^⊥ is Γ* ∩ w^⊥, which is why subgroups that are not lattices must be allowed. C(n) gives z ∈ Γ whose projection is within n^(3/2)/h of that of x. Correcting z by the nearest integer multiple of w costs at most ‖w‖/2 ≤ (n + 1)/h, and n³ + (n + 1)² ≤ (n + 1)³ because 0 ≤ 2n² + n.
3. *Otherwise* Γ spans E and has no nonzero vector of norm at most 2ρ, with ρ = (n + 1)/h, so it is a lattice. The open cube of side 2ρ/√(n + 1) in orthonormal coordinates lies in the ball of radius ρ, so by Blichfeldt's lemma the covolume of Γ is at least (2√(n + 1)/h)^(n + 1). By `ZLattice.covolume_dual` the covolume of Γ* is at most (h/(2√(n + 1)))^(n + 1). The ball of radius h contains a cube of volume (2h/√(n + 1))^(n + 1), which is more than 2^(n + 1) times that covolume, so Minkowski's theorem gives a nonzero vector of Γ* of norm at most h. Divide it to a primitive w with ‖w‖ ≤ h, and take z₀ ∈ Γ with ⟨w, z₀⟩ = 1 (1.1).
4. Translate x by a multiple of z₀ so that s = ⟨w, x⟩ has |s| ≤ 1/2. The tests jw with integers 0 ≤ j ≤ J = √(n + 1)·h/‖w‖ show by induction on j that |js| ≤ 1/8: each step moves js by |s| ≤ 1/8 and js stays within 1/8 of ℤ. As J ≥ 1 and ⌊J⌋ ≥ J/2, |s| ≤ 1/(4J) = ‖w‖/(4√(n + 1)·h).
5. Pass to Γ₀ = Γ ∩ w^⊥ in w^⊥ and the orthogonal projection x′ of x, with ‖x − x′‖ = |s|/‖w‖ ≤ 1/(4√(n + 1)·h). Let y ∈ w^⊥ be dual to Γ₀ with ‖y‖² ≤ n·h², and let θ = ⟨y, z₀⟩. Choose t₀ ∈ [0, 1) with θ + t₀ ∈ ℤ. Then y + t₀w and y + (t₀ − 1)w lie in Γ*, have squared norms at most n·h² + ‖w‖² ≤ (n + 1)h², and y is their convex combination with weights 1 − t₀ and t₀. Their pairings with x differ by |s| < 1/4, so both lie within 1/8 of one integer m, and so does ⟨y, x′⟩ = ⟨y, x⟩. Then C(n) gives z ∈ Γ₀ with ‖x′ − z‖²h² ≤ n³, and ‖x − z‖²h² ≤ n³ + 1/(16(n + 1)) ≤ (n + 1)³.

**Checks.**

- In ℝ with Γ = ℤ, x = 1/2 and H = 1/2, the only test is y = 0, and indeed |1/2 − 0| ≤ 1/(1/2) = 2.
- For Γ = ℤⁿ and x = (1/2, …, 1/2), the test e₁ of norm 1 gives 1/2, which is 1/2 from ℤ, more than 1/8. So the hypothesis holds only for H < 1, and then the distance √n/2 from x to Γ is at most n² < n²/H.
- For Γ = ℤ + √2·ℤ, Γ* = 0 and the hypothesis holds for every H, so every x lies within 1/H of Γ for every H, which is density.
- *Non-example.* The threshold must be below 1/2. With 1/2 every test passes, since every real number lies within 1/2 of ℤ. Then Γ = ℤ, x = 1/2 and H = 4 would give a point of ℤ within 1/4 of 1/2.

### 1.3 Sup-norm and ellipsoid forms

- (a) *Sup norms.* Let ι be finite and nonempty, E = ℝ^ι with the standard inner product, Γ ⊆ ℝ^ι a subgroup, x ∈ ℝ^ι and H > 0. If y·x lies within 1/8 of ℤ for every y ∈ Γ* with max_i |y_i| ≤ H, then some z ∈ Γ has max_i |x_i − z_i| ≤ |ι|²/H.
- (b) *Ellipsoids.* Let A : U → F be a linear surjection from a finite-dimensional real inner product space U onto a real vector space F of dimension m ≥ 1, Γ ⊆ F a subgroup, x ∈ F and H > 0. Suppose f(x) lies within 1/8 of ℤ for every linear form f on F that is integral on Γ and has ‖f ∘ A‖ ≤ H. Then x − z = A(u) for some z ∈ Γ and some u ∈ U with ‖u‖ ≤ m²/H.

No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Arith) treats the topic, as context only.

*Needs:* 1.2.

Routes: (a) the Euclidean ball of radius H lies in the sup-norm ball of radius H, so the hypothesis of 1.2 holds, and the sup norm is at most the Euclidean norm. (b) Let V = (ker A)^⊥ ⊆ U, so that A restricts to an isomorphism B : V → F. For v ∈ V the form f = ⟨v, B⁻¹(·)⟩ has f ∘ A = ⟨v, ·⟩ on U, of norm ‖v‖, and f is integral on Γ exactly when v is dual to B⁻¹(Γ). Apply 1.2 in V to B⁻¹(Γ) and B⁻¹(x), and push the result forward by A.

**Checks.**

- *Degenerate.* With U = F Euclidean and A the identity, (b) is 1.2. With |ι| = 1, (a) is 1.2 in dimension one.
- For ι = {1, 2}, Γ = ℤ² and x = (1/2, 0), the test (1, 0) gives 1/2, so the hypothesis of (a) forces H < 1, and then the sup-distance 1/2 is at most 4/H.

### 1.4 The Gaussian form

Let ι be finite and nonempty, κ finite, X a complex ι × κ matrix, y ∈ ℂ^ι, B > 0, ε > 0 and C ≥ 4|ι|². Suppose that the real part of Σ_i p_i·y_i lies within 1/8 of ℤ for every p ∈ ℤ[i]^ι with ε·|p_i| ≤ C for all i and B·|Σ_i p_i·X_ij| ≤ C for all j. Then some z ∈ ℂ^κ with all |z_j| ≤ B has y_i − (Xz)_i within ε of a Gaussian integer for every i. In particular this holds when Σ_i p_i·y_i = 0 for all such p. No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Arith) treats the topic, as context only.

*Needs:* 1.3.

Route: apply 1.3(b) to U = ℂ^ι × ℂ^κ with its real Euclidean structure, F = ℂ^ι as a real space of dimension m = 2|ι|, A(u, u′) = εu + B·Xu′, Γ = ℤ[i]^ι and H = C. Every real linear form on ℂ^ι is Re(Σ_i p_i ·) for one p ∈ ℂ^ι, and it is integral on ℤ[i]^ι exactly when p ∈ ℤ[i]^ι. Then ‖f ∘ A‖² = ε²Σ_i |p_i|² + B²Σ_j |Σ_i p_i X_ij|², so every form with ‖f ∘ A‖ ≤ C passes the tests above. 1.3(b) gives y − g = εu + B·Xu′ with g ∈ ℤ[i]^ι and ‖(u, u′)‖ ≤ 4|ι|²/C ≤ 1. Take z = B·u′.

**Checks.**

- *Degenerate.* With κ empty the conclusion says that every y_i lies within ε of ℤ[i]. For ι = {1}, y = 1/2, ε = 1/4 and C = 4, the test p = 1 is allowed (ε·1 ≤ 4) and gives real part 1/2, so the hypothesis fails. Accordingly 1/2 lies at distance 1/2 > 1/4 from ℤ[i].
- The test p = i reads the imaginary part: Re(i·y) = −Im(y), so the hypothesis controls real and imaginary parts alike.

### 1.5 Mesh separation

Let I be finite and nonempty, S ⊆ T ⊆ ℂ^I complex subspaces, Y ∈ ℝ^I, D and Q positive integers, and H > 0 and B ≥ 0 reals with |I|·H·B < D. An algebraic point of S of size B is a vector x of algebraic integers such that σ(x) ∈ S and |σ(x_i)| ≤ B for every embedding σ of the field generated by its entries into ℂ and every i. Suppose no z ∈ S ∩ ℤ^I and d ∈ T ∩ ℤ^I satisfy |Y_i − z_i/D − Q·d_i| ≤ |I|²/H for all i. Then there are:

- g ∈ ℝ^I with all |g_i| ≤ QH and g·Y ≠ 0;
- f ∈ ℤ^I with f·d = g·d for every d ∈ T ∩ ℤ^I, such that f·x = 0 for every algebraic point x of S of size B.

If T = ℂ^I, then f = g. Locator: a dual form of the trace argument of ATG Section 16 (pp. 75–85), where a tensor power is multiplied by an element of the field and traced down to ℚ (Section 16.3, p. 80). OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Arith) treats the topic, as context only.

*Needs:* 1.3(a); Mathlib `NumberField.integralBasis`, `Module.Basis.traceDual`, `Module.Basis.traceDual_repr_apply`, `Submodule.traceDual`, `Algebra.norm_eq_prod_embeddings`.

Route:

1. The mesh Γ = {z/D + Q·d : z ∈ S ∩ ℤ^I, d ∈ T ∩ ℤ^I} is a subgroup of ℝ^I at sup-distance more than |I|²/H from Y. By 1.3(a) some y ∈ Γ* with all |y_i| ≤ H has y·Y not within 1/8 of ℤ, hence y·Y ≠ 0. Put g = Q·y.
2. Since Q·(T ∩ ℤ^I) ⊆ Γ, g is integer-valued on T ∩ ℤ^I. This group is saturated in ℤ^I, hence a direct summand, and g extends from it to an integral f ∈ ℤ^I. Since (S ∩ ℤ^I)/D ⊆ Γ and S ⊆ T, f·z = g·z ∈ QDℤ for z ∈ S ∩ ℤ^I.
3. Let x have entries in a number field F with integral basis (ω_k) and trace-dual basis (ω_k^∨). The coordinate vectors c_k = Σ_σ σ(ω_k^∨)·σ(x) lie in ℤ^I, because the trace-dual basis lies in the inverse different, and they lie in S. Then x = Σ_k c_k·ω_k, so f·x = Σ_k (f·c_k)·ω_k ∈ QD·O_F. Each conjugate σ(f·x) equals g·σ(x), because f and g agree on the c_k, and it has absolute value at most |I|·QH·B < QD. A nonzero element of QD·O_F has a conjugate of absolute value at least QD, since its norm divided by (QD)^[F:ℚ] is a nonzero integer. So f·x = 0.

**Checks.**

- Take I = {1, 2}, S = ℂ × 0, T = ℂ², Y = (0, 1), Q = 3, H = 8, B = 1 and D = 17, so |I|·H·B = 16 < 17. The mesh is (ℤ/17) × 3ℤ, at sup-distance 1 > |I|²/H = 1/2 from Y. Its dual is 17ℤ × (1/3)ℤ, and y = (0, 1/3) has |y_i| ≤ 8 and y·Y = 1/3, which is 1/3 from ℤ. Then g = f = (0, 1), with f·Y = 1 and |f_i| ≤ 24, and f kills every point of S.
- *Degenerate.* With S = 0 the only algebraic point is 0, and the statement reduces to 1.3(a) for the group Q·(T ∩ ℤ^I).

### Examples

ℤⁿ and the point (1/2, …, 1/2); the dense group ℤ + √2·ℤ; the non-spanning group ℤ × {0}; the index-two lattice ℤ(1, 1) + ℤ(1, −1); the mesh (ℤ/17) × 3ℤ.

### Dependencies

1.1 uses the Tau Ceti dual of ℤ-submodules. 1.2 uses 1.1, `ZLattice.covolume_dual` and Mathlib's Blichfeldt and Minkowski theorems. 1.3 uses 1.2, 1.4 uses 1.3, and 1.5 uses 1.3(a) with Mathlib's integral bases, trace duals and norms.

## Layer 2: Places and heights in the degree normalisation

### 2.1 Local weights, arch and h₂

For x ∈ K^×, Σ_v n_v·log₂|x|_v = 0. For a nonzero algebraic integer x of K and every finite set s of finite places, Σ_(v∈s) n_v·log₂|x|_v ≥ −Σ_(w|∞) n_w·log₂|x|_w, and in particular Σ_(w|∞) n_w·log₂|x|_w ≥ 0. For a nonzero tensor T over K put

h₂(T) = arch(T) + Σ_(v∤∞) n_v·log₂ max_x |T_x|_v.

Then h₂(T) is log₂ of Tau Ceti `TauCeti.absoluteHeight2` of the vector of entries of T, h₂(T) ≥ 0, h₂(cT) = h₂(T) for c ∈ K^×, and arch(T) ≥ 0 when T is integral. Locator: ATG Section 16.2 (p. 78), display (16.4), uses the weights n_v under the name d_v; the forms here are read from GlobalNumberFields Layer 0 and DiophantineApproximationAndTranscendence 2.5.

*Needs:* GlobalNumberFields Layer 0 (`TauCeti.GlobalNumberFields.normAbs`, `TauCeti.GlobalNumberFields.finprod_normAbs_eq_one`); DiophantineApproximationAndTranscendence 2.5 (`TauCeti.absoluteHeight2`, `TauCeti.one_le_absoluteHeight2_of_ne_zero`, `TauCeti.absoluteHeight2_eq`).

Routes: the product formula is `TauCeti.GlobalNumberFields.finprod_normAbs_eq_one` read through the adapter of the Conventions. For an algebraic integer the finite terms are ≤ 0, so dropping or adding finite places moves the sum in one direction. `TauCeti.absoluteHeight2` has the factor ‖T‖_w^(n_w) at each infinite place and max_x |T_x|_v^(n_v) at each finite place, which is the formula for h₂. It is at least 1 (`TauCeti.one_le_absoluteHeight2_of_ne_zero`), and scaling by c multiplies it by the product of the |c|_v^(n_v), which is 1. For integral T, arch(T) ≥ Σ_w n_w·log₂|T_x|_w ≥ 0 for any nonzero entry T_x.

**Checks.**

- In ℚ(i) the place above 2 and the complex place both have weight n_v = 1. |1 + i| is 2^(−1/2) at the first and 2^(1/2) at the second, so the product formula for 1 + i reads −1/2 + 1/2 = 0.
- Over ℚ, T = (1, 1) has arch(T) = log₂ √2 = 1/2 and no finite term, so h₂(T) = 1/2. And T = (2, 2) has arch 3/2 and finite term −1 at 2, so h₂ = 1/2 again.
- *Non-example.* arch(T) ≥ 0 needs T integral: T = (1/2) over ℚ has arch(T) = −1.

### 2.2 Independence of the field

Let L/K be a finite extension, v a place of K, x ∈ K and T a tensor over K. Then Σ_(w|v) n_w·log₂|x|_w, with the weights of L, equals n_v·log₂|x|_v. So the sums Σ_(v|p) n_v·log₂|x|_v over the places above a place p of ℚ, arch(T) and h₂(T) do not change when K is replaced by L. Consequently, if an algebraic number x satisfies |x|_v ≤ 2^(b_v) at every place v of a number field containing it, for reals b_v that vanish at almost all v with Σ_v n_v·b_v < 0, then x = 0. Locator: ATG Section 16.2 (p. 78) lets the field vary and fixes the weights n_v, there called d_v, accordingly; the independence itself is proved here.

*Needs:* 2.1; SubspaceTheorem 0.1 (absolute values above a place, `AbsoluteValue.LiesOver`) and 0.2 (the local extension formula: `TauCeti.GlobalNumberFields.finprod_normalizedAbsValue_inl_algebraMap`, `TauCeti.GlobalNumberFields.finprod_normalizedAbsValue_inr_algebraMap`); Tau Ceti `RingHom.absoluteHeight2_comp`.

Route: |x|_w = |x|_v for w above v, and Σ_(w|v) [L_w : K_v] = [L : K] (SubspaceTheorem 0.2), so Σ_(w|v) n_w = n_v. The norms ‖T‖_w at infinite places above v agree with ‖T‖_v, and `RingHom.absoluteHeight2_comp` gives the invariance of h₂. For the consequence, a nonzero x would have 0 = Σ_v n_v·log₂|x|_v ≤ Σ_v n_v·b_v < 0.

**Checks.**

- x = 5, K = ℚ, L = ℚ(i). Over ℚ the 5-adic term is −log₂ 5. Over ℚ(i) the two places above 5 have weight 1/2 each and |5| = 1/5 at both, so their sum is again −log₂ 5.
- x = 2 over ℚ(i): the single place above 2 has weight 1 and |2| = 1/2 there, giving −1, as over ℚ.

### 2.3 Small scalars

Let R_v be reals indexed by the places of K, zero at almost all v, with 2^(R_v) a value of |·|_v at every finite v. If

Σ_v n_v·R_v ≥ log₂((2/π)^(r₂)·|d_K|^(1/2))/[K : ℚ],

then some a ∈ K^× has |a|_v ≤ 2^(R_v) at every place v. Locator: Cassels1967 §§13–15 (the adelic Minkowski lemma; background). With > in place of ≥ this is the last item of GlobalFields 4.2, applied to the idele whose normalised absolute value at v is 2^(R_v·n_v·[K:ℚ]) and read with D_K = |d_K| for a number field (an earlier item of GlobalFields 4.2); GlobalFields 3.3 has the lemma with an unspecified constant. 2.3 adds the case of equality (step 4) and a route through Mathlib's Minkowski bound for ideals (steps 1–3).

*Needs:* 2.1; Mathlib `NumberField.mixedEmbedding.exists_ne_zero_mem_ideal_lt`, `NumberField.mixedEmbedding.minkowskiBound`, `NumberField.mixedEmbedding.convexBodyLT_volume`, `NumberField.mixedEmbedding.volume_fundamentalDomain_fractionalIdealLatticeBasis`, `NumberField.mixedEmbedding.volume_fundamentalDomain_latticeBasis`, `FractionalIdeal.absNorm`.

Route:

1. The finite conditions say that a lies in the fractional ideal 𝔞 = Π_v 𝔭_v^(k_v), where k_v = −[K_v : ℚ_p]·R_v/log₂ N(𝔭_v) is an integer by the value-group hypothesis. So N(𝔞) = 2^(−[K:ℚ]·Σ_(v∤∞) n_v R_v).
2. The box at infinity, |σ_w(a)| < 2^(R_w), has volume 2^(r₁)·π^(r₂)·2^([K:ℚ]·Σ_(w|∞) n_w R_w) (`convexBodyLT_volume`). The fundamental domain of 𝔞 has volume N(𝔞) times that of O_K (`volume_fundamentalDomain_fractionalIdealLatticeBasis`), which is 2^(−r₂)·|d_K|^(1/2) (`volume_fundamentalDomain_latticeBasis`), and `minkowskiBound` multiplies it by 2^[K:ℚ].
3. Since [K : ℚ] − r₁ − r₂ = r₂, the condition of `exists_ne_zero_mem_ideal_lt` reads (2/π)^(r₂)·|d_K|^(1/2) < 2^([K:ℚ]·Σ_v n_v R_v), the strict form of the hypothesis.
4. For the closed bound, raise every R_w at infinity by 1/m. The solutions a_m lie in the finite set of points of 𝔞 in a fixed bounded box, so one of them occurs for infinitely many m and satisfies the closed bounds.

**Checks.**

- *The closed box is needed.* K = ℚ, R_2 = −3 and R_∞ = 3 meet the threshold 0 with equality. The candidates are the multiples of 8 of absolute value at most 8, so a = ±8, on the boundary.
- *The value group is needed.* K = ℚ, R_2 = −5/2 and R_∞ = 5/2 also sum to 0. But |a|_2 ≤ 2^(−5/2) forces 8 | a, and no nonzero multiple of 8 has |a| ≤ 2^(5/2) ≈ 5.66.

### 2.4 Common denominators

For a finite tuple A of elements of K, the integral ideal 𝔟_A = {c ∈ O_K : cA ⊆ O_K} satisfies

log₂ N(𝔟_A) = [K : ℚ]·Σ_(v∤∞) n_v·log₂ max(1, max_(a∈A) |a|_v),

and the integer N(𝔟_A) lies in 𝔟_A. So a positive integer at most 2^([K:ℚ]·h(A)) clears the denominators of A, where h(A) = Σ_v n_v·log₂ max(1, max_(a∈A) |a|_v) is the absolute logarithmic height of (1 : A). Locator: ATG Section 16.2 (p. 78), the remark after display (16.4).

*Needs:* 2.1; Mathlib `Ideal.absNorm`, `Ideal.absNorm_mem`.

Route: 𝔟_A = Π_𝔭 𝔭^(b_𝔭) with b_𝔭 = max(0, −min_(a∈A) ord_𝔭(a)). At the place v of 𝔭, with ramification index e and residue degree f, |a|_v = p^(−ord_𝔭(a)/e) and [K_v : ℚ_p] = ef. So [K : ℚ]·n_v·log₂ max(1, max_a |a|_v) = f·b_𝔭·log₂ p = log₂ N(𝔭^(b_𝔭)). The norm of an integral ideal lies in it (`Ideal.absNorm_mem`). The archimedean part of h(A) is ≥ 0.

**Checks.**

- Over ℚ, A = (1/2, 1/3) has 𝔟_A = 6ℤ, and log₂ 6 = log₂ 2 + log₂ 3 is the sum of the terms at 2 and 3.
- Over ℚ(i), A = (1/(1 + i)) has 𝔟_A = (1 + i) of norm 2. At the place above 2, n_v = 1 and |1/(1 + i)|_v = 2^(1/2), so the right side is 2·1·(1/2) = 1 = log₂ 2. And 2 = −i(1 + i)² lies in 𝔟_A.

### 2.5 Covering by adelic balls

Let K have degree r. At every place v of K take a closed ball B_v = {y ∈ K_v : |y − c_v|_v ≤ 2^(ρ_v)}, with 2^(ρ_v) a value of |·|_v at finite v and B_v = O_(K_v) at almost all finite v. If Σ_v n_v·ρ_v ≥ log₂(r·|d_K|^(1/r)), some element of K lies in every B_v. Locator: ATG Lemma 16.3 (p. 78; proof pp. 78–79), there through Banaszczyk's covering bound (Ban93, background). The constant r of GeometryOfNumbersAndQuadraticArithmetic 4.4.14 suffices. Weil1974 Chapter IV §2 is background for strong approximation.

In normalised radii the hypothesis reads r^r·|d_K| ≤ Π_(v∤∞) R_v·Π_(w|∞) R_w^(m_w). Here R_v = 2^(ρ_v·n_v·r) is the radius of B_v in the normalised absolute value |·|_v^(n_v·r) of K_v at finite v, R_w = 2^(ρ_w) at infinite w, and m_w = n_w·r is 1 for real and 2 for complex w. Indeed log₂ of the right side is r·Σ_v n_v·ρ_v. Lean: `exists_mem_closedBalls`, on Mathlib's completions `IsDedekindDomain.HeightOneSpectrum.adicCompletion` and `NumberField.InfinitePlace.Completion`, with m_w = `NumberField.InfinitePlace.mult`.

*Needs:* 2.1, 2.3; GlobalNumberFields Layer 6 (`IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap`); GeometryOfNumbersAndQuadraticArithmetic 4.4.2 (`latticeCoveringRadius`) and 4.4.14 (`covering_dual_transference`); Mathlib `differentIdeal`, `FractionalIdeal.dual`, `FractionalIdeal.dual_eq_mul_inv`, `coeIdeal_differentIdeal`.

Route:

1. K is dense in the finite adeles, so some y₀ ∈ K lies in every finite ball. The elements of K in all finite balls form y₀ + 𝔟 for the fractional ideal 𝔟 = {a : |a|_v ≤ 2^(ρ_v) at every finite v}, of norm 2^(−r·Σ_(v∤∞) n_v ρ_v) (as in 2.3).
2. Embed K in ℝ^(r₁) × ℂ^(r₂) with ℂ = ℝ², and scale the coordinate at each infinite place v by 2^(−ρ_v). Let L be the image of 𝔟, a full lattice in a Euclidean space of dimension r.
3. The trace form is Tr(xy) = ⟨φ(x), ψ(y)⟩, where φ is the embedding and ψ conjugates and doubles the complex coordinates. So the dual of L is the image under ψ, scaled by 2^(ρ_v), of the trace dual 𝔟^(−1)·𝔡_K^(−1).
4. For β ≠ 0 in the trace dual, write ‖·‖² as r terms, each complex place contributing two equal terms 2·2^(2ρ_v)·|σ_v β|². The arithmetic–geometric mean inequality and |N(β)| ≥ (N(𝔟)·|d_K|)^(−1) give a norm of at least √r·2^(r₂/r)·2^(Σ_v n_v ρ_v)·|d_K|^(−1/r) ≥ r^(3/2).
5. By GeometryOfNumbersAndQuadraticArithmetic 4.4.14 the covering radius of L is at most r/r^(3/2) ≤ 1. So a point of L lies within Euclidean distance 1 of the scaled translated centre (c_v − σ_v(y₀))_v, and then every infinite coordinate lies in its ball.

**Checks.**

- K = ℚ: r = 1 and d_K = 1, so the threshold is 0. The finite balls leave an arithmetic progression y₀ + mℤ with m = 2^(−Σ_p ρ_p), and the condition reads 2^(ρ_∞) ≥ m: a closed interval of half-length m meets every residue class modulo m.
- *The arithmetic–geometric mean step.* For K = ℚ(i), r = 2, r₂ = 1 and d_K = −4, with all ρ_v = 0 except ρ_∞, step 4 bounds the nonzero dual vectors below by √2·2^(1/2)·2^(ρ_∞)·4^(−1/2) = 2^(ρ_∞). Here the dual of L is 2^(ρ_∞)·ℤ[i], so the bound is exact, and the threshold log₂(2·4^(1/2)) = 2 asks for ρ_∞ ≥ 2.

### Examples

The product formula for 1 + i in ℚ(i); the height of (1, 1); the extremal candidates ±8 in 2.3; the ideal 6ℤ of (1/2, 1/3) and the ideal (1 + i) of 1/(1 + i); arithmetic progressions and intervals over ℚ.

### Dependencies

2.1 uses GlobalNumberFields Layer 0 and DiophantineApproximationAndTranscendence 2.5. 2.2 uses 2.1 and SubspaceTheorem 0.1–0.2. 2.3 uses 2.1 and Mathlib's Minkowski bound for ideals. 2.4 uses 2.1 and Mathlib's ideal norms. 2.5 uses 2.1, 2.3, GlobalNumberFields Layer 6 and GeometryOfNumbersAndQuadraticArithmetic 4.4.

## Layer 3: Integral determinants under two errors

### 3.1 P-closeness and dyadic heights

For an integer P ≥ 0, complex numbers x and y are P-close if x − y = 2^P·g + e with g a Gaussian integer and |e| ≤ 2^(−P). Tensors of one format are P-close if they are so entry by entry. A dyadic rational has height at most h if its denominator and its absolute value are at most 2^h, and a matrix or tensor has height at most h if all its entries do. No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Tensor/Robust) treats the topic, as context only. Lean: `IsPClose` for complex numbers, `IsDyadic` and `IsDyadicOfHeight`.

*Needs:* nothing beyond Mathlib's Gaussian integers `GaussianInt`.

Proved here:

- P-closeness is symmetric, and P-close implies P′-close for 0 ≤ P′ ≤ P.
- If x is P-close to y and x′ to y′ with P ≥ 1, then x + x′ is (P − 1)-close to y + y′.
- For real x and y one may take g ∈ ℤ and e real, by taking real parts.
- Heights add under products, and the height of a sum of two dyadic rationals is at most the larger height plus 1.

**Checks.**

- *Non-example.* For P ≥ 1, 1.5·2^(−P) is not P-close to 0. With g = 0 the error is too big, and with g ≠ 0 it is at least 2^P − 1.5·2^(−P) > 2^(−P).
- *P-close is not near.* 2^P + 2^(−P) is P-close to 0, with g = 1 and e = 2^(−P).

### 3.2 Divisible minors and unit determinants

- (a) *Divisible minors.* Let p ≥ 2, b ≥ 0, q ≥ 1 and R ≥ 0 be integers, Z₀ ∈ p^(−b)·M_s(ℤ) of rank at most R, and G₀ ∈ p^q·M_s(ℤ). Then det(Z₀ + G₀) ∈ p^(q(s−R)−bR)·ℤ.
- (b) *Unit determinants.* A square matrix over ℤ[i] that is congruent to the identity modulo 2 has a nonzero determinant, of absolute value at least 1. If an N × N complex matrix A is Z + E with rank Z ≤ k ≤ N, then |det A| ≤ ‖A‖^k·‖E‖^(N−k) in spectral norms; so ‖A‖^k·‖E‖^(N−k) ≥ 1 when |det A| ≥ 1.
- (c) *Frobenius norm and determinant.* An r × r complex matrix B with r ≥ 1 satisfies ‖B‖_F ≥ √r·|det B|^(1/r).

No published source is cited for these statements, which are standard consequences of the cited library facts. The proof of ATG Theorem 2.1 (p. 6) uses (a), and it bounds a minor above by the root mean square of its singular values, which is (c).

*Needs:* Tau Ceti `Matrix.norm_det_eq_prod_singularValues`, `Matrix.isLeast_rankApproximation_l2`, `Matrix.norm_det_le_prod_norm_toLp`; Mathlib `LinearMap.singularValues`, `Matrix.detRowAlternating` (the determinant as a multilinear function of the rows), `AlternatingMap.map_add_univ` (expansion of f(m + m′) over the subsets of rows taken from m).

Routes: (a) by multilinearity in the rows, det(Z₀ + G₀) is a sum over the sets J of row indices: the determinant of the matrix whose rows in J are those of Z₀ and whose other rows are those of G₀. When J has more than R elements, the rows of Z₀ in J are dependent and the summand is 0. When J has j ≤ R elements, the summand lies in p^(−bj+q(s−j))·ℤ ⊆ p^(q(s−R)−bR)·ℤ. (b) The determinant is congruent to 1 modulo 2 in ℤ[i], hence a nonzero Gaussian integer. |det A| is the product of the singular values (`Matrix.norm_det_eq_prod_singularValues`). The first k are at most ‖A‖, and the others are at most the k-th singular value (indexed from 0), which is the least spectral distance from A to a matrix of rank at most k (`Matrix.isLeast_rankApproximation_l2`), hence at most ‖E‖. (c) Hadamard's inequality for rows (`Matrix.norm_det_le_prod_norm_toLp`) and the arithmetic–geometric mean inequality give |det B| ≤ (‖B‖_F²/r)^(r/2).

**Checks.**

- For p = 2, b = q = 1, Z₀ = ((1, −1/2), (−2, 1)) of rank 1 and G₀ = ((0, 0), (2, 0)): det(Z₀ + G₀) = det((1, −1/2), (0, 1)) = 1 ∈ 2^(1·(2−1)−1·1)·ℤ = ℤ.
- A = ((1, 2), (2, 1)) is congruent to I modulo 2, with det A = −3 and singular values 3 and 1. With k = 1, (b) gives 3 ≤ 3·‖A − Z‖ for every rank-one Z, and indeed ‖A − Z‖ ≥ 1, the second singular value.
- (c) is an equality for B = I_r: both sides are √r.

### 3.3 Rank under a small and a divisible error

Let p ≥ 2, N ≥ 0, b ≥ 0 and q ≥ 1 be integers, and write I_N = Z + G + E with Z ∈ p^(−b)·M_N(ℤ), G ∈ p^q·M_N(ℤ) and E real. Let R be the rank of Z, or of any matrix containing Z as a submatrix.

- (a) If ε₁ = Σ_(i,j) |E_ij| < 1, then R ≥ (qN − ε₁·log_p e)/(q + b).
- (b) If ‖E‖_F² ≤ ε²N with 0 ≤ ε < 1, then R ≥ (1 − ε²)·N·(q − log_p(1 + ε/√(1 − ε²)))/(q + b).

No published source is cited; ATG Theorem 2.1 (p. 6) is the flattening form 3.4 for p = 2. Lean: `le_rank_of_add_add_eq_one`, for (a) with R the rank of Z.

*Needs:* 3.2(a); Tau Ceti `Matrix.abs_det_le_prod_sum_abs`, `Matrix.norm_det_le_prod_norm_toLp`.

Routes: (a) det(I_N − E) = det(Z + G) lies in p^(q(N−R)−bR)·ℤ by 3.2(a). It is nonzero because the operator norm of E is at most ε₁ < 1, so it has absolute value at least p^(q(N−R)−bR). It is at most Π_i (1 + Σ_j |E_ij|) ≤ e^(ε₁) by the ℓ¹ form of Hadamard's inequality (`Matrix.abs_det_le_prod_sum_abs`). Compare the two bounds. (b) On the kernel K₀ of I_N − E, E acts as the identity, so ‖E‖_F² ≥ dim K₀. Hence I_N − E has rank s ≥ (1 − ε²)N and a nonzero s × s minor, which lies in p^(q(s−R)−bR)·ℤ by 3.2(a). By Hadamard's inequality for rows and the arithmetic–geometric mean inequality that minor is at most (1 + ε·√(N/s))^s. Then R(q + b) ≥ s·(q − log_p(1 + ε√(N/s))), and √(N/s) ≤ 1/√(1 − ε²). If the last bracket of (b) is negative, the bound is trivial.

**Checks.**

- For p = 2, N = 2 and q = b = 1: Z = ((1, −1/2), (−2, 1)) of rank 1, G = ((0, 0), (2, 0)) and E = ((0, 1/2), (0, 0)) give Z + G + E = I₂. Here ε₁ = 1/2, and (a) gives R ≥ (2 − 0.7213)/2 ≈ 0.639, so R ≥ 1, which is attained.
- *Degenerate.* With E = 0 and b = 0, Z is an integral matrix congruent to I_N modulo p, so its determinant is ≡ 1 modulo p and R = N. Both (a) and (b) give R ≥ N.

### 3.4 Flattenings of products of labels

Let Y be a product of labels Δ_S(k), of levels k ≥ 1 that may vary from label to label, on a finite party set (SpectralPointsOfPlacedTensors 1.2), written entrywise as Y = Z + G + E with Z ∈ p^(−b)·ℤ, G ∈ p^q·ℤ and ‖E‖_F ≤ ε·‖Y‖_F with 0 ≤ ε < 1, for integers p ≥ 2, b ≥ 0 and q ≥ 1. Across every cut, the flattening rank of Z is at least the bound of 3.3(b), with N the flattening rank of Y across that cut. Locator: ATG Theorem 2.1 (p. 6), for p = 2.

*Needs:* 3.3(b); SpectralPointsOfPlacedTensors 1.2 (flattening ranks of labels); AsymptoticSpectra 3.2 (`flatRank`).

Route: across a cut A, after deleting zero rows and columns and permuting, the flattening matrix of a label Δ_S(k) is I_k if the label meets both sides, an all-ones column if it lies in A, and an all-ones row otherwise. So the flattening of Y is J ⊗ I_N with J an all-ones matrix of size a × a′. Its aa′ identity blocks share ‖E‖_F² ≤ ε²·aa′N, so one block carries at most ε²N. The submatrix of Z on that block has rank at most the flattening rank of Z, and 3.3(b) applies to it.

**Checks.**

- For a single wire E_ab(k) on two parties, Y = I_k, and 3.4 is 3.3(b).
- On parties {1, 2, 3}, Y = E_12(2) ⊗ E_23(2) has flattening ranks 2, 4 and 2 across {1}, {2} and {3} (SpectralPointsOfPlacedTensors 1.2), and across {2} its flattening is I₄.

### 3.5 Sharpness and the role of b

- (a) For m dividing N, the block-diagonal matrix Z with N/m blocks (p^(q(i−j)))_(i,j<m) has rank N/m, lies in p^(−q(m−1))·M_N(ℤ), and I_N − Z is the sum of a matrix in p^q·M_N(ℤ) and a matrix with entries of absolute value at most p^(−q). As q → ∞ the bound of 3.3(a) tends to N/m.
- (b) For every c ≥ 1 and N ≥ 1, the rank-one matrix (p^(c(i−j)))_(i,j<N) has the entry 1 at (i, i), a multiple of p^c at (i, j) for i > j, and an entry of absolute value at most p^(−c) at (i, j) for i < j. So no lower bound on R that ignores b holds.

Locator: ATG, the example after Theorem 6.1 (p. 19), is (b) with p replaced by a power.

*Needs:* 3.3.

Routes: by inspection. In (a), the entries below the diagonal of each block are divisible by p^q and those above are at most p^(−q). Here ε₁ = (N/m)·Σ_(k=1)^(m−1) (m − k)·p^(−qk) → 0, and (qN − ε₁·log_p e)/(qm) → N/m.

**Checks.**

- For p = 2, m = 2, N = 8 and q = 40, ‖E‖_F² = 4·2^(−80), so ε = 2^(−40)/√2 and the bound of 3.3(b) is (1 − ε²)·8·(40 − log₂(1 + ε/√(1 − ε²)))/80, which equals the rank 4 to four decimals.
- In (b), Z lies in p^(−c(N−1))·M_N(ℤ), so b = c(N − 1) and q + b = cN. When ε₁ = Σ_(k=1)^(N−1) (N − k)·p^(−ck) < 1, the bound of 3.3(a) is (cN − ε₁·log_p e)/(cN) ≤ 1, consistent with rank 1. It is below 1 exactly when N ≥ 2, where ε₁ > 0 (≈ 0.639 for p = 2, c = 1 and N = 2, with ε₁ = 1/2); for N = 1 the matrix is (1), ε₁ = 0 and the bound is 1.

### Examples

The worked decomposition of I₂; the identity modulo p; the block matrices (p^(q(i−j))); the rank-one matrix (p^(c(i−j))); flattenings of wires and of products of two wires.

### Dependencies

3.1 uses Mathlib's Gaussian integers. 3.2 uses the Tau Ceti singular-value, Eckart–Young and Hadamard facts and Mathlib's multilinear expansion of determinants. 3.3 uses 3.2 and Hadamard's inequalities, 3.4 uses 3.3 with SpectralPointsOfPlacedTensors 1.2 and AsymptoticSpectra 3.2, and 3.5 uses 3.3.

## Layer 4: The two-error comparison

### 4.1 The comparison ⪯₂

Let J be a finite type with at least two parties, and X, Y tensors on J with dyadic rational entries. Then X ⪯₂ Y if for every ε > 0 and every integer c ≥ 1 there is C such that, for all large n, X^⊗n is (cn)-close (3.1) to a sum of at most 2^(εn) restrictions of Y^⊗n by matrices with dyadic entries of height at most Cn, one matrix per party. Locator: ATG Definition 5.1 (p. 12), there written ⪯_M, with a restriction of 2^(εn) direct copies of Y^⊗n. That is the same thing, since a restriction of a direct sum is a sum of restrictions of its blocks and an ordinary sum of restrictions is a restriction of the direct sum (SpectralPointsOfPlacedTensors 1.4(c)). Lean: `DyadicLE`, with the ordinary sum of restrictions.

*Needs:* 3.1; SpectralPointsOfPlacedTensors 1.4; AsymptoticSpectra 3.1 (`CoordTensor`, `restrictLE`).

Proved here: ⪯₂ is reflexive, and if X is a restriction of Y by dyadic matrices then X ⪯₂ Y: the Kronecker powers of matrices of height h have height at most hn. Transitivity of ⪯₂ is not stated here.

**Checks.**

- *The height bound is needed.* On two parties, I_N with N ≥ 2 is (cn)-close to the rank-one matrix (2^(cn(i−j)))_(i,j<N^n), which is a restriction of ⟨1⟩ by a column and a row. Their heights grow like cn·N^n, not linearly in n, and 4.2 shows that I_N ⪯₂ ⟨1⟩ fails.
- *Degenerate.* X ⪯₂ X with one restriction, the identity, at every n.

### 4.2 Modular prices and flattening ranks

A modular price on J is a price H on J over ℚ (SpectralPointsOfPlacedTensors 4.1) with H(X) ≤ H(Y) whenever X and Y are nonzero tensors on J with entries in {0, 1} and X ⪯₂ Y. For every nonempty proper A ⊂ J and all tensors X, Y on J with dyadic entries and X ⪯₂ Y, the flattening rank of X across A is at most that of Y. Consequently log₂ of the flattening rank across A is a modular price. Locator: ATG Lemma 5.2 (p. 12), last clause; its other clauses, which include transitivity, are not used. Lean: `flatRank_le_of_dyadicLE`, the inequality of flattening ranks.

*Needs:* 3.2(b), 4.1; SpectralPointsOfPlacedTensors 4.1 and its Check that log₂ of a flattening rank is a price; AsymptoticSpectra 3.1 and 3.2 (`flatRank`, monotone under restriction); Mathlib `Matrix.det_kronecker`.

Route:

1. Scale X by a power of 2 to make it integral; X ⪯₂ Y survives with c shifted. Let r and s be the flattening ranks of X and Y across A, and suppose s < r.
2. Choose an invertible r × r submatrix B of the flattening of X, with m = det B and e the 2-adic valuation of m. Fix ε > 0 with 2^ε·s < r and an integer c > max(e, log₂ r).
3. For large n, X^⊗n = P_n + G_n + L_n with P_n a sum of at most 2^(εn) restrictions of Y^⊗n of height at most Cn, G_n ∈ 2^(cn)·ℤ and |L_n| ≤ 2^(−cn) entrywise. On the block B^⊗n of the flattening of X^⊗n, write the parts as Z, G′ and L′. Then rank Z ≤ k = 2^(εn)·s^n, and the entries of Z are at most 2^(C′n) for a C′ independent of n.
4. M = B^⊗n − G′ = Z + L′ is an integral matrix. Its product with (B⁻¹)^⊗n is I − (B⁻¹)^⊗n·G′, and (B⁻¹)^⊗n·G′ has entries in 2^((c−e)n) times the rationals with odd denominator. So the product has determinant ≡ 1 modulo 2 there, det M ≠ 0, and |det M| ≥ 1.
5. By 3.2(b) with N = r^n and the integer k′ = ⌊k⌋ ≥ rank Z: 1 ≤ ‖M‖^k′·‖L′‖^(N−k′) ≤ 2^(C″nk′)·(r·2^(−c))^(n(N−k′)). As r·2^(−c) < 1, k′ ≥ 1, and (c − log₂ r)·(N/k′ − 1) ≤ C″. But N/k′ ≥ N/k = (r/(2^ε·s))^n → ∞, a contradiction.

**Checks.**

- For J = {1, 2}, flattening rank across {1} is matrix rank. So I_N ⪯₂ ⟨1⟩ fails for N ≥ 2, and the rank-one approximations of 4.1 are excluded only by their heights.
- For a nonempty proper A ⊂ J, log₂ of the flattening rank across A is a price with sum constant 1 (SpectralPointsOfPlacedTensors 4.1, Checks), so 4.2 makes it a modular price.

### Examples

Flattening ranks; I_N and ⟨1⟩ on two parties; the rank-one approximations (2^(cn(i−j))).

### Dependencies

4.1 uses 3.1, SpectralPointsOfPlacedTensors 1.4 and AsymptoticSpectra 3.1. 4.2 uses 3.2(b), 4.1, SpectralPointsOfPlacedTensors 4.1, AsymptoticSpectra 3.2 and Mathlib's determinant of Kronecker products.

## Layer 5: The two-error crossing rule

### 5.1 Terms of height C and the rule

Take parties 1, 2, 3, 4 and the crossing tensor X_w of SpectralPointsOfPlacedTensors 9.1, with index set {0, 1}^w at every party and coordinate 1 when x₁ = x₃ and x₂ = x₄. A square term of widths (u, v) is the contraction Σ t₁(x₁, i, b)·t₂(x₂, i, a)·t₃(x₃, j, a)·t₄(x₄, j, b) of four tables, with i, j over u-bit labels and a, b over v-bit labels. Its load is u + v, and it is a square term in the sense of SpectralPointsOfPlacedTensors 9.1. A term of height C at width w is 2^e·τ with τ a square term whose tables are integral and bounded by 2^(Cw) in absolute value, and e an integer with |e| ≤ Cw. The two-error crossing rule is the statement: for all integers A ≥ 0 and D ≥ 1 there is an integer C such that, for all large w, X_w is (Aw)-close to a sum of at most 2^⌊w/D⌋ terms of height C at width w and load at most w. No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Tensor/Robust) treats the topic, as context only.

*Needs:* 3.1; SpectralPointsOfPlacedTensors 9.1.

**Checks.**

- *The case D = 1.* SpectralPointsOfPlacedTensors 9.1 writes X_w exactly as a sum of 2^w square terms of load w with tables of entries 0 and ±1, so the clause D = 1 of the rule holds with C = 1 for every A.
- *Degenerate.* A term of height C with C = 0 has tables with entries in {−1, 0, 1} and e = 0.

### 5.2 Unbounded heights and doubled load

- (a) For integers w, A ≥ 1, X_w is (Aw)-close to one term of widths (w, 0) and height A(4^w − 1). Let m = Aw, R = 4^w − 1 and ρ a bijection from pairs of w-bit labels onto {0, …, R}. Take 2^(−mR)·M(x₁, x₂)·M′(x₃, x₄) with M = (2^(m·ρ(x₁,x₂))) and M′ = (2^(m(R−ρ(x₃,x₄)))). It equals 2^(m(ρ(x₁,x₂)−ρ(x₃,x₄))): 1 on the support of X_w, divisible by 2^m where ρ(x₁, x₂) > ρ(x₃, x₄), and at most 2^(−m) elsewhere. So the content of the rule lies in C being fixed before w.
- (b) X_w is one square term of widths (2⌈w/2⌉, w) with tables of entries 0 and 1, of load 2w for even w. Route the first ⌈w/2⌉ bits of the wire 1–3 through corner 2 and the others through corner 4. Route the first ⌈w/2⌉ bits of the wire 2–4 through corner 1 and the others through corner 3.

No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Tensor/Robust) treats the topic, as context only.

*Needs:* 5.1.

Routes: (a) by inspection, with the tables t₁(x₁, i) = [x₁ = i], t₂(x₂, i) = M(i, x₂) and the analogous tables for M′. (b) The bonds 1–2 and 3–4 carry ⌈w/2⌉ + ⌈w/2⌉ and ⌊w/2⌋ + ⌊w/2⌋ bits, and the bonds 2–3 and 4–1 carry ⌈w/2⌉ + ⌊w/2⌋ = w bits each. Each corner's table is the indicator that its two bonds carry its own bits and pass the other bits on. The bits of the bond 3–4 that no wire uses, two of them when w is odd, are pinned to 0 at corner 3. Each coordinate of X_w then receives exactly one term.

**Checks.**

- For (w, A) = (1, 1): m = 1 and R = 3, so the tables are bounded by 2³ = 8, e = −3, and the height is 3 = A(4^w − 1).
- *Flattening ranks.* For w = 2 the term of (b) has widths (2, 2). Across the cut 12|34 it has flattening rank at most 4^2 = 16, which is the flattening rank of X₂ there.
- *Degenerate.* For w = 1, (b) has widths (2, 1) and load 3, and both bits of the bond 3–4 are pinned.

### 5.3 Exact rational resolutions and load slack

- (c) *Exact rational resolutions.* Suppose that for every D ≥ 1 there is an integer C₀ such that, for all large w, X_w = Σ_l c_l·τ_l exactly with at most 2^⌊w/D⌋ terms. Here τ_l are square terms of load at most w with integral tables bounded by 2^(C₀w), and c_l are rationals whose numerators and denominators are at most 2^(C₀w). Then the two-error crossing rule holds, with C = 3C₀ + A.
- (d) *Load slack.* A square term of load w + s is a sum of 2^(2s) square terms of load w whose tables are sub-tables of its own. Hence, if for all A, D and δ > 0 the rule holds with loads at most (1 + δ)w, it holds as stated.

No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Tensor/Robust) treats the topic, as context only.

*Needs:* 3.1, 5.1.

Routes:

1. (c) Write c_l = 2^(e_l)·m_l/q_l with m_l and q_l odd, so |e_l| ≤ C₀w. Let M = Aw − min(0, min_l e_l) ≤ (A + C₀)w and 0 < q′_l ≤ 2^M an inverse of q_l modulo 2^M (q′_l = 1 when M = 0).
2. Replace c_l·τ_l by 2^(e_l)·(m_l q′_l)·τ_l, absorbing m_l q′_l into the first table, which becomes bounded by 2^((3C₀+A)w).
3. The difference from X_w is a dyadic rational. Its 2-adic valuation is at least M + min(0, min_l e_l) = Aw, because each 1/q_l − q′_l is 2^M times a rational with odd denominator. So it is an integer multiple of 2^(Aw), and the closeness holds with the small error 0.
4. (d) Lowering the widths (u, v) by one unit fixes one bit of each of the two labels of that kind, i or j for u and a or b for v, which gives 4 sub-terms. For the consequence, given A and D, apply the hypothesis with 2D for D and δ = 1/(4D). A term of load at most w + ⌊w/(4D)⌋ splits into at most 2^(2⌊w/(4D)⌋) terms of load at most w and the same height. And ⌊w/(2D)⌋ + 2⌊w/(4D)⌋ ≤ ⌊w/D⌋, since ⌊x⌋ + ⌊y⌋ ≤ ⌊x + y⌋.

**Checks.**

- The construction of (c) leaves an exact resolution with all c_l = 1, such as that of SpectralPointsOfPlacedTensors 9.1, unchanged: e_l = 0, M = Aw and q′_l = 1.
- (d) for s = 1: a square term of widths (1, 0) is the sum of the 4 terms of widths (0, 0) obtained by fixing i and j.

### Examples

The crossing tensors X₁ and X₂; the single term of (a) for (w, A) = (1, 1); the routing of (b) for w = 1 and w = 2.

### Dependencies

5.1 uses 3.1 and SpectralPointsOfPlacedTensors 9.1. 5.2 uses 5.1, and 5.3 uses 3.1 and 5.1.

## Layer 6: Tables with two exponents

### 6.1 Tables and their products

A table on a format of tensors over ℂ consists of finite nonempty sets R of rows and C of columns, tensors z_ij of that format, row exponents a_i ∈ ℝ and column exponents d_j ∈ ℤ. Every entry of z_ij must lie in 2^(d_j)·ℤ[i], and every entry of the row sum Σ_j z_ij must have absolute value at most 2^(−a_i). Its total is Σ_(i,j) z_ij. Tables are closed under products: the tensors z_ij ⊗ z′_(i′j′), with exponents a_i + a′_(i′) and d_j + d′_(j′), form a table with rows R × R′ and columns C × C′ whose total is the product of the totals. Hence the k-th power of a table is a table with rows R^k and columns C^k. If the z_ij are nonzero placed tensors over ℂ with upper prices UP(z_ij) ≤ c + α·a_i + β·d_j (SpectralPointsOfPlacedTensors 6.1), then in the k-th power UP(z_(i₁j₁) ⊗ ⋯ ⊗ z_(i_k j_k)) ≤ k·c + α·Σ_l a_(i_l) + β·Σ_l d_(j_l). No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Tensor/Robust) treats the topic, as context only.

*Needs:* 3.1; SpectralPointsOfPlacedTensors 6.1 and 6.2 (R3).

Routes: entries multiply, with 2^d·ℤ[i]·2^(d′)·ℤ[i] ⊆ 2^(d+d′)·ℤ[i], and the row sum of a product is the product of the row sums. The bound on upper prices is (R3) of SpectralPointsOfPlacedTensors 6.2.

**Checks.**

- *Degenerate.* A one-entry table with z = T, a = 0 and d = 0 is a table exactly when T has entries in ℤ[i] of absolute value at most 1, that is entries in {0, ±1, ±i}.
- The square of the one-row table with columns z₁ = 1 (d = 0) and z₂ = −1/2 (d = −1), row exponent 1, has four entries 1, −1/2, −1/2 and 1/4. Its exponents are a = 2 and d = 0, −1, −1, −2, and its total 1/4 is the square of 1/2.

### 6.2 Trimming

For an integer P ≥ 0 and a real b with |R| ≤ 2^b, the total of a table is P-close to the sum of the z_ij with a_i ≤ P + b and d_j ≤ P. No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Tensor/Robust) treats the topic, as context only.

*Needs:* 3.1, 6.1.

Route: the dropped rows contribute less than |R|·2^(−P−b) ≤ 2^(−P) in absolute value. The dropped columns of the kept rows have d_j ≥ P + 1, so their entries lie in 2^P·ℤ[i].

**Checks.**

- *The term b is needed.* Three rows, each with one entry 2^(−P−1) in one column with d = −P − 1, and row exponents a = P + 1. With b = 0 every row is dropped. But the total 3·2^(−P−1) = 1.5·2^(−P) is not P-close to 0 for P ≥ 1 (3.1). With b = log₂ 3 every row is kept and the sum is exact.
- *Degenerate.* If every a_i ≤ P + b and every d_j ≤ P, nothing is dropped and the statement is exact.

### Examples

One-entry tables; the one-row table of 6.1 and its square; the three-row table of 6.2.

### Dependencies

6.1 uses 3.1 and SpectralPointsOfPlacedTensors 6.1–6.2. 6.2 uses 3.1 and 6.1.

## Layer 7: Block discounts

### 7.1 Block discounts and trivial discounts

Let 𝒱 be a wire system in a pseudometric space (SpectralPointsOfPlacedTensors 6.1), with tensor V over ℂ and cost cost(𝒱). For δ ∈ ℝ, an integer p ≥ 0 and η > 0, a block discount of (𝒱, δ, p, η) consists of:

- a finite nonempty set H;
- a finite nonempty alphabet Λ with |Λ| ≤ 2^(η|H|), fixed once for all k;
- for each λ ∈ Λ, a nonzero placed tensor z_λ over ℂ of the format of V^⊗H, and a real π_λ ≥ UP(z_λ);

such that for every k ≥ 1 some set F_k ⊆ Λ^k of words has Σ_l π_(f_l) ≤ (cost(𝒱) − δ)·k|H| for every f ∈ F_k, and V^⊗(k|H|) is (pk|H|)-close to Σ_(f∈F_k) z_(f₁) ⊗ ⋯ ⊗ z_(f_k). If δ ≤ 0, then H = {1}, the single letter V priced cost(𝒱) and F_k the single constant word form a block discount, for every p and η. No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Tensor/Robust) treats the topic, as context only.

*Needs:* 3.1; SpectralPointsOfPlacedTensors 6.1 and 6.2 (R1, R3).

Route for δ ≤ 0: V is the grouped tensor of 𝒱, an exact supply of cost cost(𝒱), so UP(V) ≤ cost(𝒱). The constant word is exactly V^⊗k, and its price k·cost(𝒱) is at most (cost(𝒱) − δ)·k.

**Checks.**

- *The alphabet is fixed before k.* Take H = {1}, N the product of the alphabet sizes of 𝒱 on two sites and, for each k separately, the k letters Z_l = (2^(pk·N^l·(i−j)))_(i,j<N), l < k. Each has rank one, hence upper price 0 (SpectralPointsOfPlacedTensors 6.2 (R4)). With i = Σ_l i_l·N^l, the word Z_0 ⊗ ⋯ ⊗ Z_(k−1) is the rank-one matrix (2^(pk(i−j)))_(i,j<N^k) of 3.5(b), which is (pk)-close to V^⊗k. If the alphabet could depend on k, with its size unbounded, every wire system on two sites would have discounts for all δ ≤ cost(𝒱), against 7.2.
- *Degenerate.* With δ = 0 the trivial discount is exact and spends the whole cost.

### 7.2 No discount on two sites

Let every wire of 𝒱 join two points a and b with d(a, b) = ℓ > 0, and let N_𝒱 be the product of the alphabet sizes of the wires. Then for every δ > 0, every integer p > log₂ N_𝒱 and every η with 0 < η < δ/ℓ, there is no block discount of (𝒱, δ, p, η). Locator: the block form of the matrix case of ATG Theorem 2.1 (p. 6).

*Needs:* 3.2(b), 7.1; SpectralPointsOfPlacedTensors 6.4 (R10).

Route:

1. cost(𝒱) = ℓ·log₂ N_𝒱. As a matrix between a and b, V^⊗(k|H|) is I_N with N = N_𝒱^(k|H|).
2. By (R10), UP(z_λ) = ℓ·log₂ rank(z_λ), so every letter has rank at most 2^(π_λ/ℓ). Every word then has rank at most N·2^(−δk|H|/ℓ), and the sum Z_k of the at most |Λ|^k words has rank at most r = N·2^(−(δ/ℓ−η)k|H|) < N.
3. With P = pk|H| ≥ 1, closeness gives a Gaussian-integer matrix G with A = I_N − 2^P·G = Z_k + E and |E_xy| ≤ 2^(−P). A is congruent to I modulo 2, and ‖E‖ ≤ N·2^(−P) = (N_𝒱·2^(−p))^(k|H|) < 1.
4. By 3.2(b) with the integer r′ = ⌊r⌋ ≥ rank Z_k, which is ≥ 1 because ‖E‖ < 1 ≤ |det A|, log₂‖A‖ ≥ ((N − r′)/r′)·(p − log₂ N_𝒱)·k|H| ≥ ((N − r)/r)·(p − log₂ N_𝒱)·k|H|, and (N − r)/r = 2^((δ/ℓ−η)k|H|) − 1 grows exponentially in k. But ‖A‖ ≤ (|Λ|·max_λ ‖z_λ‖)^k + 1, which grows at most exponentially in k, so the logarithm grows at most linearly. This fails for large k.

**Checks.**

- For one binary wire at distance ℓ = 1, N_𝒱 = 2, and any p ≥ 2, δ = 1/2 and η = 1/4 are excluded. The trivial discount of 7.1 needs δ ≤ 0.
- *The precision is needed.* For p = 0, 0-closeness allows any Gaussian-integer error. V^⊗k is 0-close to 0, which is the empty sum, so the empty set of words gives a discount for every δ.

### 7.3 The table criterion

Let a table (6.1) on the format of V^⊗H have total V^⊗H, and let its nonzero entries satisfy UP(z_ij) ≤ c + α·a_i + β·d_j with α, β ≥ 0. Suppose |R|·|C| ≤ 2^(η|H|) and c + (α(p + η) + βp)·|H| ≤ (cost(𝒱) − δ)·|H|. Then the nonzero z_ij, priced c + α·a_i + β·d_j, form the alphabet of a block discount of (𝒱, δ, p, η). No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Tensor/Robust) treats the topic, as context only.

*Needs:* 6.1, 6.2, 7.1.

Route: take the k-th power of the table (6.1), whose total is V^⊗(k|H|). Trim it (6.2) at precision P = pk|H| with b = ηk|H|, which is allowed since |R|^k ≤ 2^(ηk|H|). A kept word has Σ_l a_(i_l) ≤ (p + η)k|H| and Σ_l d_(j_l) ≤ pk|H|. Since α, β ≥ 0, its price is at most k·c + α(p + η)k|H| + βpk|H| ≤ (cost(𝒱) − δ)·k|H|. Words with a zero letter vanish and are dropped.

**Checks.**

- *The trivial table.* R = C = {∗} with z = V^⊗H, a = 0, d = 0, c = |H|·cost(𝒱) and α = β = 0 satisfies the criterion exactly when δ ≤ 0, which is 7.1.
- *Degenerate.* With α = β = 0 the exponents play no role, and the criterion asks for a table of letters each cheaper than (cost(𝒱) − δ)·|H|.

### Examples

A single binary wire; the trivial discount; the trivial table; the rank-one approximations of 3.5(b).

### Dependencies

7.1 uses 3.1 and SpectralPointsOfPlacedTensors 6.1 and 6.2. 7.2 uses 3.2(b), 7.1 and (R10) of SpectralPointsOfPlacedTensors 6.4. 7.3 uses 6.1, 6.2 and 7.1.

## Layer 8: Prices over a valued field

### 8.1 Soft maxima

For w ≥ 0 and a finite family c = (c₁, …, c_m) in ℝ ∪ {−∞}, soft_w(c) = w·log₂ Σ_i 2^(c_i/w) if w > 0, and soft₀(c) = max_i c_i. The empty family has value −∞, and for w > 0 an entry −∞ contributes 0 to the sum. On a nonempty family of real numbers and for w > 0, soft_w(c) is the Tau Ceti soft maximum `TauCeti.softMaximum` at the scale β = (ln 2)/w, applied to c as a vector of `EuclideanSpace ℝ (Fin m)`: both are ln(Σ_i e^(β·c_i))/β. Locator: ACT Section A1 (p. 6), with natural logarithms. Lean: `softMax`, for families indexed by {0, …, m − 1}, which reads a negative w as 0; no width function takes a negative value on a nonempty set.

*Needs:* Mathlib `WithBot`, `Real.logb`; Tau Ceti `TauCeti.softMaximum`, `TauCeti.sup'_le_softMaximum`, `TauCeti.softMaximum_le_sup'_add_log_card_div`, `Finset.log_sum_exp_eq_add_log_sum_exp_sub`.

From the library: for w > 0 and a nonempty real family, max_i c_i ≤ soft_w(c) ≤ max_i c_i + w·log₂ m (`TauCeti.sup'_le_softMaximum` and `TauCeti.softMaximum_le_sup'_add_log_card_div`, whose term (ln m)/β is w·log₂ m), and soft_w(c + t) = soft_w(c) + t for real t (`Finset.log_sum_exp_eq_add_log_sum_exp_sub` with the shift β·t).

Proved here:

- The two bounds and the shift law for families with entries −∞ and for w = 0, by dropping the entries −∞ (which lowers m and so keeps the upper bound); and soft_w is monotone in each c_i.
- soft_w(c) is nondecreasing in w, and soft_(λw)(λc) = λ·soft_w(c) for λ > 0.
- *Associativity.* soft_w(soft_w(c), soft_w(c′)) = soft_w(c, c′); entries −∞ may be dropped.
- *Mean bound.* For real c₁, …, c_r, soft_w(c) ≥ w·log₂ r + (c₁ + ⋯ + c_r)/r, by the arithmetic–geometric mean inequality; for w = 0 this is max ≥ mean.

**Checks.**

- soft₁(0, 0) = 1, soft_w(c, c) = c + w, and soft_w(c, −∞) = c.
- *Non-example.* soft₂(2, 0) = 2·log₂ 3 ≈ 3.170, which is also the library's soft maximum at β = (ln 2)/2: ln(e^(ln 2) + 1)/β = 2·ln 3/ln 2. The variant w·log₂ Σ_i 2^(c_i), without dividing by w, gives 2·log₂ 5 ≈ 4.644. It is not homogeneous, and it is not the law of labels in 9.2.

### 8.2 Block families

Let X be a set of sites and S ⊆ X nonempty and finite. Placed tensors T₁, …, T_m of one format form a block family on S if every site carrying a leg lies in S and, at every site of S, the index tuples at that site occurring in the supports of two different members are disjoint. Locator: ACT Section A1 (p. 5), direct sums on S, whose summands occupy disjoint coordinate blocks at each point of S. OAI26lib (folder lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price, file Defs.lean) has block families, as context only. Lean: `IsBlockFamily`, on the grouped indices.

*Needs:* SpectralPointsOfPlacedTensors 1.3.

**Checks.**

- *A site without legs.* If a site of S carries no leg, every member has the empty index tuple there, so at most one member is nonzero.
- The terms c_j·⊗_(s∈S) e_j of a diagonal tensor D_S(c) form a block family on S, and so do the terms d_i·e_i ⊗ e_i of a diagonal matrix at two sites.
- *Non-example.* e₀ ⊗ e₀ and e₀ ⊗ e₁ at sites a and b are not a block family on {a, b}: at a both use the index 0. Their sum e₀ ⊗ (e₀ + e₁) is a simple tensor.

### 8.3 Flexible prices

Let K be a field, v a nonarchimedean absolute value on K with valuation ring O_v = {x : v(x) ≤ 1} (Tau Ceti `AbsoluteValue.valuationSubring`), and X a set of sites. A flexible price for v on X assigns to every placed tensor T over K with sites in X a value F(T) ∈ ℝ ∪ {−∞} such that:

- F(T) = −∞ exactly when T = 0;
- F(T ⊗ U) = F(T) + F(U) for products of placed tensors;
- F(cT) = log₂ v(c) + F(T) for c ∈ K;
- F(U) ≤ F(T) whenever U is an O_v-restriction of T.

The entry size e_v(T) = log₂ max_x v(T_x) is a flexible price for v on every X. Locator: ACT Theorem A.1 (1)–(2) (p. 6), the rules of the geometric functional and of the functionals at a place; OAI26lib (folder lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price, file Defs.lean) has the definition on arbitrary site types, as context only. Lean: `IsFlexiblePrice`, which carries the hypothesis that v is nonarchimedean, with the scaling rule for c ≠ 0 (for c = 0 both sides are −∞) and the invariance under padding of the Conventions.

*Needs:* 8.2; SpectralPointsOfPlacedTensors 1.3; Tau Ceti `AbsoluteValue.valuationSubring`, `AbsoluteValue.valuationSubring_eq_top_iff`; Mathlib `AbsoluteValue`, `AbsoluteValue.trivial`, `IsNonarchimedean`.

Proved here: for the trivial absolute value O_v = K, so a flexible price is monotone under all restrictions and invariant under nonzero scaling. The entry size is a flexible price because the maximum of entries multiplies under ⊗, and an entry of an O_v-restriction is a sum of products of entries of T with elements of O_v, so it is at most max_x v(T_x).

**Checks.**

- *The absolute value must be nonarchimedean.* For the usual absolute value on ℚ, log₂ max |T_x| increases from 0 to 1 when (1, 1) is contracted with the all-ones covector, whose entries have absolute value 1.
- e_v(diag(1, 3)) = 0 for v = |·|₃, and e_v((3, 9)) = log₂(1/3).

### 8.4 Width functions and local prices

A width function on X is a function W on the finite subsets of X with W(S) ≥ 0 for nonempty S and W({a}) = 0 for every a. A local price for v at width W is a flexible price F for v on X with the exact direct-sum law

F(T₁ + ⋯ + T_m) = soft_(W(S))(F(T₁), …, F(T_m))

for every block family T₁, …, T_m on every nonempty finite S ⊆ X. Locator: ACT Section A1 and Theorem A.1 (1)–(2) (pp. 5–6), where the rule is stated with W the mean-width diversity of the plane; OAI26lib (folder lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price, file Defs.lean) has arbitrary widths on arbitrary site types, as context only.

*Needs:* 8.1, 8.2, 8.3; AsymptoticSpectra 3.2 (`flatRank`).

Proved here, the cut prices: for A ⊆ X and g ≥ 0, F_A(T) = g·log₂ of the flattening rank across A of the grouped tensor of T, with F_A(0) = −∞, is a local price for the trivial absolute value at the cut width W_A(S) = g if S meets both A and X ∖ A, and W_A(S) = 0 otherwise. The flattening rank is multiplicative under ⊗, invariant under nonzero scaling and monotone under restriction. A block family on S has disjoint row supports and disjoint column supports in the flattening across A when S meets both sides, so ranks add, and 2^(F_A/g) adds as soft_g requires. When S lies on one side of A the ranks are at most 1 and the law is the maximum. Lean: `IsLocalPrice`, which carries the two conditions on W; `cutWidth`, `cutPrice` and `isLocalPrice_cutPrice`.

**Checks.**

- *Width 0.* The entry size is a local price at width 0: a block family has disjoint supports, so the entries of its sum are entries of single members.
- *Only width 0.* The entry size is a local price at no width W with W(S) > 0 for some S of at least two sites: Δ_S(q) is the sum of the block family ⊗_(s∈S) e_j, j < q, of entry size 0, so the law asks W(S)·log₂ q = 0.
- *Two sites.* On X = {a, b} with W({a, b}) = g, g·log₂ rank is a local price for the trivial absolute value: it is the cut price for A = {a}.
- *Non-example.* A cut price is not a local price for a nontrivial v, since F(cT) = F(T) ≠ log₂ v(c) + F(T) when v(c) ≠ 1.

### 8.5 Geometric prices

A geometric price over a field K is a local price H for the trivial absolute value of K on X = ℝ² at the width function V₁ (Conventions) that is positively homogeneous: H(T; a·x) = a·H(T; x) for every a > 0, where a·x dilates the placement. Locator: ACT Theorem A.1 (1) (p. 6), the geometric tensor functional; OAI26lib (folder lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price, file Defs.lean) has the corresponding homogeneous plane prices, as context only.

*Needs:* 8.4; SpectralPointsOfPlacedTensors 8.1.

**Checks.**

- V₁ is a width function on ℝ²: it is ≥ 0, and a point has V₁ = 0.
- *Homogeneity is consistent with the wire law.* By 9.2 a geometric price gives E_ab(q) the value ‖a − b‖·log₂ q, and dilating by a multiplies this by a.
- *Non-example.* The entry size is not a geometric price: it is local only at width 0, and V₁ of two distinct points is positive.

### 8.6 Archimedean local prices

Let K be a field, |·| an absolute value on K, which may be archimedean, λ > 0 a scale and W a width function on a set X of sites (8.4). For a placed tensor T, ‖T‖₂ = (Σ_x |T_x|²)^(1/2) is the Euclidean norm of the entries of its grouped tensor on a finite set of sites containing the placement; padding does not change it. For a finite set S of sites, c ∈ K and matrices A_s over K, one at each s ∈ S, acting on the grouped legs at s, ‖c·⊗_(s∈S) A_s‖ is the operator norm of c·⊗_(s∈S) A_s for these norms, with log₂ 0 = −∞. An archimedean local price at (|·|, λ, W) assigns to every placed tensor T over K with sites in X a value F(T) ∈ ℝ ∪ {−∞} such that:

- F(T) = −∞ exactly when T = 0;
- F(T ⊗ U) = F(T) + F(U) for products of placed tensors;
- F(cT) = λ·log₂|c| + F(T) for c ∈ K;
- F(U) ≤ F(T) + λ·log₂‖c·⊗_(s∈S) A_s‖ whenever U_y = c·(⊗_(s∈S) A_s)·T_x on a finite set S of sites containing both placements;
- F(T₁ + ⋯ + T_m) = soft_(W(S)+λ/2)(F(T₁), …, F(T_m)) for every block family T₁, …, T_m on every nonempty finite S ⊆ X (8.2);
- moving a leg of dimension q from a site a to a site b raises F by at most W({a, b})·log₂ q.

The scale λ is kept apart from |·| because |·|^λ need not be an absolute value when |·| is archimedean and λ > 1. Even for a nonarchimedean |·| this is not the notion of a local price for |·|^λ (8.4): the Euclidean norms replace the maximum of the entries, and the width of the direct-sum law is raised by λ/2. In the last law the moved leg is not paid for through a wire, as in 9.2(c): contracting with the covector that equates two indices has operator norm at most √q for the Euclidean norms, by the triangle inequality and the Cauchy–Schwarz inequality (the identity matrix attains √q over ℝ or ℂ with the usual absolute value; for q ≥ 1 and a nonarchimedean |·| the norm is 1), and E_ab(q) has value (W({a, b}) + λ/2)·log₂ q here, so that route bounds the move only by (W({a, b}) + λ)·log₂ q. Locator: ACT Theorem A.1 (2) (p. 6), the functionals at an infinite place of a number field, with W the mean-width diversity of the plane and natural logarithms; the form for every absolute value, set of sites and width function is stated here. OAI26lib (folder lean/OAI/NumberTheory/HeckeWeil/T, file Defs.lean) has the laws of prices with an archimedean flag, as context only.

*Needs:* 8.1, 8.2, 8.4; SpectralPointsOfPlacedTensors §§1.1 and 1.3; Mathlib `AbsoluteValue`.

**Checks.**

- *The ℓ² size.* F(T) = λ·log₂‖T‖₂ is an archimedean local price at (|·|, λ, 0) for every absolute value |·| on K, and 0 is a width function. Indeed ‖T ⊗ U‖₂ = ‖T‖₂·‖U‖₂, ‖cT‖₂ = |c|·‖T‖₂, and ‖U‖₂ ≤ ‖c·⊗_s A_s‖·‖T‖₂ when U = c·(⊗_s A_s)·T. The members of a block family have disjoint supports, so ‖Σ_i T_i‖₂² = Σ_i ‖T_i‖₂², which is the direct-sum law at width λ/2. Moving a leg does not change the entries.
- *The width W(S) + λ/2 is forced.* For T = (3, 4) at one site, read as the block family (3, 0), (0, 4), the ℓ² size gives soft_(λ/2)(λ·log₂ 3, λ·log₂ 4) = (λ/2)·log₂(9 + 16) = λ·log₂ 5. At width 0 the law would give λ·log₂ 4. Over ℝ with the usual absolute value, at one site, the permutation of e₁ and e₂ and the matrix (1/√2)·[[1, 1], [1, −1]] have operator norm 1, as have their inverses, so every archimedean local price has F(e₁) = F(e₂) = p and F(e₁ + e₂) = F(√2·e₁) = p + λ/2. The direct-sum law at width W(S) + λ/2 = λ/2 gives the same value, while the law at width W(S) = 0 would give p, so no function would satisfy it.
- *The contraction norm depends on |·|.* On K^(q×q) with q = 2, the covector x ↦ x₀₀ + x₁₁ has operator norm √2 over ℝ with the usual absolute value: the identity matrix has value 2 and Euclidean norm √2. Over 𝔽₂ with the trivial absolute value its operator norm is 1: every value has absolute value at most 1, every x ≠ 0 has ‖x‖₂ ≥ 1, the unit matrix at (0, 0) gives ratio 1, and the identity matrix gives ratio 0.
- *Non-example.* The entry size λ·log₂ max_x |T_x| is a local price for |·|^λ at width 0 when |·| is nonarchimedean (8.4, Checks), but not an archimedean local price: the block family e₁, e₂ at one site has entry size 0 and sum of entry size 0, while the direct-sum law asks soft_(λ/2)(0, 0) = λ/2.

### 8.7 Soft maxima at large width and countable families

- (a) *Large width.* Let q be a probability vector on a finite set I, and for i ∈ I and w > 0 let c_i(w) be real numbers with c_i(w) → c_i as w → ∞. Then w·log₂ Σ_i q_i·2^(c_i(w)/w) → Σ_i q_i·c_i as w → ∞.
- (b) *Countable families.* Let w > 0, and let (c_i)_(i∈I) be a nonempty countable family of real numbers with Σ_i 2^(c_i/w) = v < ∞. Then v > 0, and the supremum of soft_w((c_i)_(i∈F)) over the finite sets F ⊆ I is w·log₂ v. For I = ∅ the only finite subfamily is empty, and the supremum is −∞.

Routes: (a) put y_i = c_i(w)/w, which tends to 0. By convexity of t ↦ 2^t (Mathlib `convexOn_exp` at t·ln 2, with Jensen's inequality `ConvexOn.map_sum_le`), Σ_i q_i·2^(y_i) ≥ 2^(Σ_i q_i·y_i), so the left side is at least Σ_i q_i·c_i(w), which tends to Σ_i q_i·c_i. Since ln z ≤ z − 1 (Mathlib `Real.log_le_sub_one_of_pos`) and Σ_i q_i = 1, the left side is at most (w/ln 2)·Σ_i q_i·(2^(y_i) − 1). By |e^t − 1 − t| ≤ t² for |t| ≤ 1 (Mathlib `Real.abs_exp_sub_one_sub_id_le`) at t = y_i·ln 2, (w/ln 2)·(2^(y_i) − 1) = c_i(w) + O(c_i(w)²/w), which tends to c_i. (b) By 8.1, soft_w of a nonempty finite subfamily is w·log₂ of its partial sum, and the empty subfamily gives −∞. The partial sums of a summable family of positive terms have least upper bound v (Mathlib `isLUB_hasSum`), v ≥ 2^(c_i/w) > 0 for every i ∈ I, and log₂ is increasing and continuous on (0, ∞). No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/HeckeWeil, files T/Volume/Gibbs.lean and Prism/Ghz.lean) has both statements in natural logarithms, as context only.

*Needs:* 8.1; Mathlib `convexOn_exp`, `ConvexOn.map_sum_le`, `Real.log_le_sub_one_of_pos`, `Real.abs_exp_sub_one_sub_id_le`, `isLUB_hasSum`.

**Checks.**

- *Large width.* For q = (1/2, 1/2) and constant c = (0, 2), the left side of (a) is ≈ 1.003466 at w = 100 and ≈ 1.000347 at w = 1000, tending to 1 = Σ_i q_i·c_i. Without the weights q, w·log₂(1 + 2^(2/w)) ≥ w, which tends to ∞.
- *Countable.* For c_i = −i (i ≥ 0) and w = 1, v = 2 and w·log₂ v = 1. The subfamily {0, …, 9} gives log₂(2 − 2^(−9)) ≈ 0.998590.
- *The empty family.* For I = ∅ and w = 1, v = 0 and the supremum is soft₁ of the empty family, −∞. The real expression w·log₂ v is undefined there, and Mathlib's convention log₂ 0 = 0 would give 0; this is why I is nonempty.

### Examples

soft_w on two entries; diagonal tensors and diagonal matrices as block families; the entry size; cut prices, among them g·log₂ rank on two sites.

### Dependencies

8.1 uses Mathlib's `WithBot` and real logarithms, and the Tau Ceti soft maximum with its two bounds and the shift identity. 8.2 uses SpectralPointsOfPlacedTensors 1.3. 8.3 uses 8.2 and the Tau Ceti valuation subring of a nonarchimedean absolute value. 8.4 uses 8.1–8.3 and AsymptoticSpectra 3.2. 8.5 uses 8.4 and SpectralPointsOfPlacedTensors 8.1. 8.6 uses 8.1, 8.2, 8.4, SpectralPointsOfPlacedTensors 1.1 and 1.3, and Mathlib's absolute values. 8.7 uses 8.1, and Mathlib's convexity of the exponential with Jensen's inequality, the bounds ln z ≤ z − 1 and |e^t − 1 − t| ≤ t² for |t| ≤ 1, and least upper bounds of sums.

## Layer 9: Laws of local prices

### 9.1 Simple tensors and the entry bound

Let F be a flexible price for v on X. A simple tensor ⊗_(s∈S) u_s, with one factor u_s on the legs at each site s, has F = Σ_s log₂ max_y v(u_s(y)). In particular F(c) = log₂ v(c) for a scalar c, and a nonzero tensor with all legs at one site has value e_v(T) = log₂ max_x v(T_x). For every T, F(T) ≥ e_v(T). For the trivial absolute value, F(T) ≥ 0 for every nonzero T, and F = 0 on nonzero tensors with all legs at one site. Locator: ACT Theorem A.1 (2) (p. 6), the value at a scalar, and the paragraph after it (p. 7).

*Needs:* 8.3.

Route: F(1) = 0, since F(1) = F(1 ⊗ 1) = 2F(1) is finite. Factor an entry of largest absolute value out of each u_s, leaving u′_s with entries in O_v and an entry of absolute value 1. Then u′_s is an O_v-restriction of the scalar 1 (by the column u′_s), and 1 is an O_v-restriction of u′_s (by the coordinate functional at the unit entry, divided by that entry). Each entry T_x is an O_v-restriction of T by coordinate functionals, which gives the entry bound.

**Checks.**

- For v = |·|₃, (3, 1) ⊗ (1/9) at two sites has value log₂ 1 + log₂ 9 = log₂ 9 ≈ 3.170.
- e₀ ⊗ (e₀ + e₁) at two sites has value 0 at every width, while the block family e₀ ⊗ e₀, e₁ ⊗ e₁ sums to I₂, of value W({a, b}) at width W (9.2).

### 9.2 Sums, labels, wires and moving legs

Let F be a local price for v at width W on X, and S ⊆ X nonempty and finite.

- (a) *Sum bound.* For T₁, …, T_m of one format with legs at sites of S, F(Σ_i T_i) ≤ soft_(W(S))(F(T₁), …, F(T_m)) ≤ max_i F(T_i) + W(S)·log₂ m.
- (b) *Labels and wires.* F(Δ_S(q)) = W(S)·log₂ q, and F(E_ab(q)) = W({a, b})·log₂ q.
- (c) *Moving a leg.* Moving a leg of dimension q from a to b raises F by at most W({a, b})·log₂ q.
- (d) *Consequences for W.* If a local price at width W exists on X, then W is monotone on nonempty finite sets, and d_W(a, b) = W({a, b}) for a ≠ b, with d_W(a, a) = 0, is a pseudometric on X.

Locator: ACT Theorem A.1 (1)–(2) (p. 6), the direct-sum rule, the value of D_S(q) and the bound for moving a leg, and the paragraph after it (p. 7), the value of a wire. OAI26lib (folder lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price) treats the topic, as context only.

*Needs:* 8.1, 8.2, 8.4, 9.1; SpectralPointsOfPlacedTensors 1.2 and 1.4(b).

Routes: (a) add one leg of dimension m at every site of S and form T_i ⊗ (⊗_(s∈S) e_i). These form a block family on S, with values F(T_i) by 9.1. Contracting the new legs with all-ones covectors is an O-restriction for every O, and it maps their sum to Σ_i T_i. The second inequality is 8.1. (b) Δ_S(q) is the sum of the block family ⊗_(s∈S) e_j of value 0. (c) By SpectralPointsOfPlacedTensors 1.4(b), the moved tensor is a restriction of T ⊗ E_ab(q) by the covector that equates two indices, which has entries 0 and 1; then (b). (d) Δ_S(q) ≤ Δ_S′(q) for S ⊆ S′ by all-ones covectors, and E_ac(q) ≤ E_ab(q) ⊗ E_bc(q) by the covector that equates two indices at b (SpectralPointsOfPlacedTensors 1.2), both with entries 0 and 1. Apply (b) with q = 2.

**Checks.**

- *Degenerate.* For S = {a}, Δ_S(q) is the all-ones vector at a, of value 0 = W({a})·log₂ q.
- For the cut price of 8.4 with A = {a} on X = {a, b, c}, d_W is the cut pseudometric: d_W(a, b) = d_W(a, c) = g and d_W(b, c) = 0.

### 9.3 Prices for the trivial absolute value

Let F be a local price for the trivial absolute value of K at width W on X.

- (a) 0 ≤ F(T) ≤ W(S)·log₂ R_S(T) for every nonzero T with legs at sites of S, where R_S(T) is the tensor rank of the grouped tensor of T on S.
- (b) For every finite S ⊆ X with at least two points, let H_S be the function on tensors on S, one leg per site, equal to F on nonzero tensors and to 0 at zero tensors. It is a price on S (SpectralPointsOfPlacedTensors 4.1) with sum constant W(S) and scale W(S). These functions H_S, with the zero function on single points, form a price system on the pseudometric space (X, d_W) of 9.2(d) (SpectralPointsOfPlacedTensors 5.1), whose shared-bit price is W. If W(S) > 0, F = W(S)·log₂ Φ_S on nonzero tensors on S for a spectral point Φ_S on S over K (SpectralPointsOfPlacedTensors 4.2); if W(S) = 0, F vanishes there.
- (c) For a geometric price over K this price system lives on ℝ², its wire pseudometric is the Euclidean distance, and its shared-bit price is V₁.
- (d) If a geometric price over K exists, the crossing tensor has no cheap resolutions over K in the sense of SpectralPointsOfPlacedTensors 9.2.

Locator: ACT, the paragraph before Theorem A.1 (p. 6), the geometric value of a matrix, and Theorem A.1 (1), the rules of the geometric functional. The general form for any width function and the price system of (b) are proved here.

*Needs:* 9.1, 9.2; SpectralPointsOfPlacedTensors 4.1, 4.2, 5.1, 8.1 and 9.2; AsymptoticSpectra 3.1 (`tensorRank`).

Routes: (a) the lower bound is 9.1. A rank decomposition makes T_x a restriction of the unit tensor on S, which is Δ_S(R_S(T)), and every restriction is allowed here. (b) H_S is real-valued, since F is finite on nonzero tensors (8.3), and it is 0 at zero tensors, as SpectralPointsOfPlacedTensors 5.1 requires, where F itself is −∞. Monotonicity and additivity on nonzero tensors are those of a flexible price. The sum constant W(S) = W(S)·log₂ 2 is 9.2(a), and the conditions of a price system, which concern nonzero tensors, are 9.2(b) and the fact that padding does not change F. (c) V₁ of two points is their distance (SpectralPointsOfPlacedTensors 8.1). (d) On the corners 1, 2, 3, 4 of a unit square in cyclic order, V₁ = 2, so (b) gives H = 2·log₂ Φ with d_Φ(i, j) = ‖i − j‖/2. Then d_Φ(1, 3) + d_Φ(2, 4) = √2 > 1 = d_Φ(1, 2) + d_Φ(3, 4) = d_Φ(2, 3) + d_Φ(1, 4), so Φ violates the four-point condition, and SpectralPointsOfPlacedTensors 9.2 excludes cheap resolutions.

**Checks.**

- On two sites at distance g, the cut price g·log₂ rank attains the upper bound of (a), since tensor rank and rank agree for matrices.
- For the cut price on S = {a, b, c} across {a}, W(S) = g, and the label Δ_S(q) has value g·log₂ q. That is g times log₂ of its flattening rank q across {a}.
- *The numbers in (d).* √2 ≈ 1.414 > 1, and V₁ of the unit square is 2, half its perimeter.

### Examples

Simple tensors over ℚ with |·|₃; labels, wires and the cut pseudometric; the unit square in ℝ².

### Dependencies

9.1 uses 8.3. 9.2 uses 8.1, 8.2, 8.4, 9.1 and SpectralPointsOfPlacedTensors 1.2 and 1.4(b). 9.3 uses 9.1, 9.2, SpectralPointsOfPlacedTensors 4.1, 4.2, 5.1, 8.1 and 9.2, and AsymptoticSpectra 3.1.

## Layer 10: Elementary divisors and forced values

### 10.1 Elementary divisors over a valuation ring

Let v be a nonarchimedean absolute value on a field K with valuation ring O_v. Every m × n matrix M over K of rank r is U·D·V with U ∈ GL_m(O_v), V ∈ GL_n(O_v) and D the m × n matrix with diagonal (d₁, …, d_r, 0, …, 0), where v(d₁) ≥ ⋯ ≥ v(d_r) > 0. Moreover:

- for 1 ≤ k ≤ r, v(d₁ ⋯ d_k) is the largest absolute value of a k × k minor of M; in particular v(d₁) is the largest absolute value of an entry of M, and v(d₁ ⋯ d_r) is the largest absolute value of an r × r minor of M;
- if Z is a matrix over K with v(M_xy − Z_xy) ≤ ε for all entries, then at most rank Z of the d_i have v(d_i) > ε.

For a square N × N matrix A with entries in O_v the library has the ordered factorisation and the minors, and they are cited. O_v = `AbsoluteValue.valuationSubring` is a valuation ring, so divisibility in it is total, and Tau Ceti `Matrix.exists_smith_normal_form_of_preValuationRing` gives L·A·Q = diag(s₁, …, s_N) with det L and det Q units of O_v and s_i ∣ s_j for i ≤ j. Over O_v this chain is the ordering v(s₁) ≥ v(s₂) ≥ ⋯, with the zero entries last. Tau Ceti `Matrix.prod_dvd_det_submatrix_of_mul_mul_eq_diagonal` and `Matrix.dvd_prod_of_mul_mul_eq_diagonal` say that s₁ ⋯ s_k divides every k × k minor of A and that every common divisor of these minors divides it. Tau Ceti `Matrix.prefixSum_le_valuation_det_submatrix_of_mul_mul_eq_diagonal` and `Matrix.exists_valuation_det_submatrix_eq_prefixSum_of_mul_mul_eq_diagonal` are the additive-valuation form of these two facts: the least valuation of a k × k minor is the sum of the valuations of s₁, …, s_k. The absolute value v of this section is not an `AddValuation`, so route 3 goes through the divisibilities. Tau Ceti `ValuationSubring.exists_eq_mul_diagonal_mul` writes every square matrix over K as B·diag(d)·B′ with B, B′ ∈ GL_n(O_v), but it does not order the diagonal: for diag(3, 1) over ℚ with |·|₃ it may return d = (3, 1), with v(d₁) < v(d₂). It is not used. Proved here, with no published source cited: the passage to an m × n matrix with entries in K, by scaling with a nonzero element of K and padding to a square; the reading of these divisibilities as absolute values; and the perturbation clause. Lean: `rectDiagonal` is the matrix D.

*Needs:* 8.3; Tau Ceti `Matrix.exists_smith_normal_form_of_preValuationRing`, `Matrix.prod_dvd_det_submatrix_of_mul_mul_eq_diagonal`, `Matrix.dvd_prod_of_mul_mul_eq_diagonal`, `TauCeti.PreValuationRing.exists_forall_dvd`, `AbsoluteValue.valuationSubring`, `AbsoluteValue.mem_maximalIdeal_valuationSubring_iff`, `Matrix.abv_det_le_prod_of_le`.

Routes:

1. *Scaling, padding and ordering.* Assume m ≤ n, transposing otherwise, and M ≠ 0 (for M = 0, r = 0 and D = 0). Choose c ∈ K, c ≠ 0, such that c·M has entries in O_v, for instance the inverse of an entry of largest absolute value, and pad c·M with zero rows to an n × n matrix M̃ over O_v. The library gives L·M̃·Q = diag(s₁, …, s_n) as above. Exactly r of the s_i are nonzero, and they come first, because every multiple of 0 is 0. Put d_i = s_i/c, so v(d₁) ≥ ⋯ ≥ v(d_r) > 0.
2. *Rectangular matrices.* M̃ = L⁻¹·diag(s)·Q⁻¹. The padding rows vanish, so the first r columns of L⁻¹ vanish in those rows. Their top m × r block has columns independent modulo the maximal ideal, so it completes to a matrix U ∈ GL_m(O_v). With V = Q⁻¹ this gives M = U·D·V.
3. *Minors.* Let 1 ≤ k ≤ r. Of the finitely many k × k minors of M̃ one divides all the others (`TauCeti.PreValuationRing.exists_forall_dvd`). By the two library divisibilities it and s₁ ⋯ s_k divide each other, so v(s₁ ⋯ s_k) is the largest absolute value of a k × k minor of M̃. Those minors are c^k times the k × k minors of M, or 0 when they meet a padding row; dividing by v(c)^k gives the first bullet.
4. *Perturbation.* U⁻¹(M − Z)V⁻¹ still has entries with v ≤ ε. If v(d_i) > ε for i ≤ k, divide the first k rows of U⁻¹ZV⁻¹ by d₁, …, d_k. Its leading k × k block becomes the identity minus a matrix with entries of absolute value < 1. Its determinant is ≡ 1 modulo the maximal ideal, so it is nonzero and rank Z ≥ k.

**Checks.**

- *Rectangular.* Over ℚ with v = |·|₃, (3, 6) = (1)·(3, 0)·((1, 2), (0, 1)) with r = 1, d₁ = 3 and v(d₁) = 1/3. The largest 1 × 1 minor has max(|3|₃, |6|₃) = 1/3.
- *Perturbation.* For M = diag(1, 3), Z = diag(1, 0) and ε = 1/2, every entry of M − Z has |·|₃ ≤ 1/3 ≤ 1/2. One divisor has v > 1/2, and rank Z = 1.
- *Non-example.* The perturbation clause needs the strict inequality. For M = diag(1, 3), Z = diag(1, 0) and ε = 1/3, both divisors have v(d_i) ≥ ε, while rank Z = 1; exactly one has v(d_i) > ε.
- *All rows and columns.* Over ℚ with v = |·|₃, M = ((0, 1), (1, 0)) is invertible over O_v, so d₁ = d₂ = 1, and v(d₁) = 1 is the largest entry, attained off the diagonal. Both principal 1 × 1 minors are 0, so reading the first bullet with principal minors only would give v(d₁) = 0.

### 10.2 Forced values

Let F be a local price for v at width W on X.

- (a) For a matrix M at two sites a ≠ b with elementary divisors d₁, …, d_r over O_v and g = W({a, b}), F(M) = soft_g(log₂ v(d₁), …, log₂ v(d_r)). For g > 0 this is g·log₂ Σ_i v(d_i)^(1/g).
- (b) For a diagonal tensor D_S(c) on a nonempty finite S, F(D_S(c)) = soft_(W(S))(log₂ v(c₁), …, log₂ v(c_q)).
- (c) For the trivial absolute value, F(M) = g·log₂ rank M for M ≠ 0, and F(D_S(c)) = W(S)·log₂ q when q ≥ 1 and all c_j are nonzero.

Locator: ACT, the paragraph before Theorem A.1 (p. 6), for the geometric value of a matrix, and the paragraph after it (p. 7) for the value of diag(1, p^m) at a finite place. Lean: `IsLocalPrice.apply_ofMatrix`, for (a), with the factorisation M = U·D·V of 10.1 as hypothesis.

*Needs:* 8.1, 8.2, 8.4, 9.1, 10.1.

Routes: M and D are O_v-restrictions of each other, by U, V and their inverses, so F(M) = F(D). D, with its zero rows and columns deleted by 0/1 restrictions both ways, is the sum of the block family d_i·e_i ⊗ e_i on {a, b} of simple tensors with values log₂ v(d_i) (9.1). D_S(c) is the sum of a block family on S in the same way. For the trivial absolute value every log₂ v(d_i) is 0.

**Checks.**

- For v = |·|₃^0.7 on ℚ and M = diag(1, 3) at two sites with W = 1, F(M) = log₂(1 + 3^(−0.7)) ≈ 0.549.
- *ACT's example.* diag(1, p^m) has value log₂(1 + p^(−mt)) at v = |·|_p^t and W = 1, decreasing in m, while its rank modulo p stays 1.
- *Degenerate.* For W({a, b}) = 0, F(M) = log₂ v(d₁), the largest divisor. For v trivial it is 0 for every nonzero M.

### Examples

(3, 6) over ℚ with |·|₃; diag(1, 3), ((0, 1), (1, 0)) and diag(1, p^m); diagonal tensors.

### Dependencies

10.1 uses the Tau Ceti Smith normal form over valuation rings, its characterisation of invariant factors by minors, and the valuation subring of 8.3. 10.2 uses 8.1, 8.2, 8.4, 9.1 and 10.1.

## Layer 11: The archimedean obstruction and the height inequality

### 11.1 The predicates

Let K be a number field, X a set of sites and H a flexible price for the trivial absolute value of K on X. Tensors are placed in X, and ‖·‖_w and arch are as in the Conventions. For a nonzero integral tensor T and rates α, γ > 0:

- H has the archimedean obstruction at T at rates (α, γ) if it is not the case that, for every n ≥ 0, T^⊗n = E + Z with tensors E and Z over K, ‖E‖_w ≤ 2^(−αn) at every infinite place w, and H(Z) ≤ n(H(T) − γ). So it holds as soon as one power T^⊗n has no such decomposition. H has the archimedean obstruction at T if it has it at all rates.
- H satisfies the height inequality at T if the following holds for every finite set s of finite places, all reals a_v (v ∈ s) and every δ > 0. Suppose that for infinitely many n and every v ∈ s some Z_v over K has H(Z_v) ≤ n(H(T) − δ) and |(T^⊗n − Z_v)_x|_v ≤ 2^(n·a_v) for every entry x. Then Σ_(v∈s) n_v·a_v + arch(T) ≥ 0.

More generally, for a real c, H satisfies the height inequality at T with the bound c if the same hypothesis gives Σ_(v∈s) n_v·a_v + arch(T) ≥ c; the height inequality is the bound 0. H has the archimedean obstruction, or satisfies the height inequality, if it does so at every nonzero integral T. No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Tensor/Dual) treats the topic, as context only. ACT Lemma A.6 (p. 12) states an estimate of the same kind for the functional it claims to construct; it is not used. Lean: `HasArchObstruction` and `HeightInequality`, the latter with the bound c and with β_v = n_v·a_v (Conventions, "Formal statements").

*Needs:* 2.1, 8.3.

**Checks.**

- *Degenerate.* For s empty the height inequality asks arch(T) ≥ 0, which holds for integral T (2.1).
- *Degenerate.* If a_v ≥ 0, Z_v = 0 works for every n, since integral entries have |·|_v ≤ 1. The conclusion is then implied by arch(T) ≥ 0.

### 11.2 One site and two sites

Let H be a local price for the trivial absolute value of K at width W on X.

- (a) For a nonzero integral tensor T with all legs at one site, H has the archimedean obstruction at T and satisfies the height inequality at T.
- (b) For a nonzero integral matrix M of rank r at two sites a ≠ b, H has the archimedean obstruction at M. It satisfies the height inequality at M with the bound (1/2)·log₂ r: Σ_(v∈s) n_v·a_v + arch(M) ≥ (1/2)·log₂ r.
- (c) *For all large n.* For T as in (a) or M as in (b) and all rates α, γ > 0, there is n₀ such that for no n ≥ n₀ is the power T^⊗n, or M^⊗n, of the form E + Z with ‖E‖_w ≤ 2^(−αn) at every infinite place w and H(Z) ≤ n(H(T) − γ), respectively n(H(M) − γ). In (a) one may take n₀ = 1. This is stronger than the archimedean obstruction of 11.1, which asks only that some power have no such decomposition.

Lean: `IsLocalPrice.hasArchObstruction_ofMatrix` and `IsLocalPrice.heightInequality_ofMatrix`, for (b).

*Needs:* 2.1, 3.2(b), 3.2(c), 9.1, 10.2(c), 11.1; Tau Ceti `Matrix.abv_det_le_prod_of_le`; Mathlib `Matrix.det_kronecker`, `Matrix.detRowAlternating`, `AlternatingMap.map_add_univ` (the multilinear expansion of step 4).

Routes:

1. *(a)* H(T) = 0 (9.1), and H(Z) < 0 for a tensor with legs at one site forces Z = 0. For the obstruction, E = T^⊗n with ‖T‖_w^n ≤ 2^(−αn) at every infinite w would give arch(T) ≤ −α < 0. For the height inequality, Z_v = 0 gives a_v ≥ log₂ max_x |T_x|_v. Then Σ_(v∈s) n_v a_v + arch(T) ≥ h₂(T) ≥ 0, because the finite terms are ≤ 0.
2. *Cheaper tensors in (b).* Let g = W({a, b}), so H(M) = g·log₂ r (10.2(c)). If g > 0, H(Z) ≤ n(H(M) − γ) means rank Z ≤ k_n = r^n·2^(−nγ/g). If g = 0, it means Z = 0, so k_n = 0. Fix a nonsingular r × r submatrix B of M with m = det B, a nonzero algebraic integer. Then B^⊗n is a submatrix of M^⊗n with det(B^⊗n) = m^(n·r^(n−1)) (`Matrix.det_kronecker`). Write N = r^n.
3. *Obstruction in (b).* Suppose B^⊗n = E′ + Z′ on that block with rank Z′ ≤ k_n and ‖E′‖_w ≤ c₀·2^(−αn) for a constant c₀ ≥ 1, which allows the constant of 11.3. Let k = ⌊k_n⌋, an integer with rank Z′ ≤ k ≤ N. At every infinite w, 3.2(b) gives n·r^(n−1)·log₂|m|_w ≤ k·n·log₂‖B‖_w + (N − k)·(log₂ c₀ − αn), using ‖σ_w(B)^⊗n‖ ≤ ‖B‖_w^n. Average over w with the weights n_w. The left side becomes ≥ 0 (2.1), so (N − k)·(αn − log₂ c₀) ≤ k·n·arch(B). For k ≥ 1 and αn ≥ log₂ c₀ this gives (N/k_n − 1)·(αn − log₂ c₀) ≤ (N/k − 1)·(αn − log₂ c₀) ≤ n·arch(B), since k ≤ k_n; for k = 0 it gives 0 ≤ log₂ c₀ − αn. Both fail for large n, the first because N/k_n = 2^(nγ/g) when g > 0.
4. *Height inequality in (b).* Let a_v < 0. Expand det(B^⊗n) = det(Z′_v + F_v) multilinearly in the rows, with F_v = B^⊗n − Z′_v of entries at most 2^(n·a_v). Terms with more than k_n rows from Z′_v vanish, and the others are at most 2^(n·a_v·(N − k_n)) by the ultrametric row bound (`Matrix.abv_det_le_prod_of_le`), because the entries of Z′_v are at most 1. So log₂|m|_v ≤ r·a_v·(1 − k_n/N), and along the infinitely many n, a_v ≥ (1/r)·log₂|m|_v; this is trivial when a_v ≥ 0.
5. Summing with 2.1, Σ_(v∈s) n_v a_v ≥ −(1/r)·Σ_(w|∞) n_w·log₂|m|_w. By 3.2(c), ‖M‖_w ≥ ‖B‖_w ≥ √r·|m|_w^(1/r), so arch(M) ≥ (1/2)·log₂ r + (1/r)·Σ_w n_w·log₂|m|_w. Adding the two gives the claim.

**Checks.**

- M = ((5, 2), (2, 1)) has det M = 1 and singular values 3 ± 2√2 ≈ 5.828 and 0.172. So M^⊗n is within (3 − 2√2)^n < 2^(−2n) of a matrix of rank 2^n − 1. That saves log₂(2^n/(2^n − 1)) → 0, not a positive rate γ, so (b) survives.
- I_r attains the height inequality of (b) with s empty: arch(I_r) = log₂ √r = (1/2)·log₂ r.
- *Degenerate.* For W({a, b}) = 0 every cheaper tensor is 0, and the bound of (b) becomes Σ_(v∈s) n_v·log₂ max_x |M_x|_v + arch(M) ≥ (1/2)·log₂ r, which the route gives with k_n = 0.

### 11.3 Diagonal tensors

Let H be a local price for the trivial absolute value of K at width W on X, and S ⊆ X finite with two sites a ≠ b in S such that W(S) = W({a, b}). For a diagonal tensor T = D_S(c) with q ≥ 1 nonzero integral entries c_j, H has the archimedean obstruction at T. It satisfies the height inequality at T with the bound (1/2)·log₂ q. For the width V₁ of ℝ², the condition W(S) = W({a, b}) says exactly that S lies on the segment [a, b].

*Needs:* 2.1, 10.2(c), 11.1, 11.2; SpectralPointsOfPlacedTensors 8.1 (V₁ is monotone, and its value on a triangle).

Routes:

1. H(T) = W(S)·log₂ q = W({a, b})·log₂ q = H(diag(c)), where diag(c) is the diagonal matrix at a and b (10.2(c)), and arch(T) = arch(diag(c)).
2. *Height inequality.* Contract the legs at the sites of S other than a and b with all-ones covectors. This maps T^⊗n to diag(c)^⊗n and does not raise H. Entries of the contracted error are sums of entries, so the ultrametric bounds survive. Apply 11.2(b).
3. *Obstruction.* Contract instead with covectors of signs ±1 and then apply the diagonal matrix of the remaining signs at b, which again gives diag(c)^⊗n. Averaged over all sign choices, the squared norm of the contracted error at each infinite w equals that of the error, because distinct index tuples at the contracted sites give orthogonal sign products. So the average of Σ_w ‖E″‖_w²/‖E‖_w² is the number r₁ + r₂ ≤ [K : ℚ] of infinite places, and some choice has ‖E″‖_w ≤ [K : ℚ]^(1/2)·‖E‖_w at every w. Step 3 of 11.2 with c₀ = [K : ℚ]^(1/2) concludes.
4. *The plane.* If c ∈ S lies off the segment [a, b], then V₁(S) ≥ V₁({a, b, c}) = (‖a − b‖ + ‖b − c‖ + ‖c − a‖)/2 > ‖a − b‖. Points on the segment do not change the hull.

**Checks.**

- *Three sites.* For the cut price across {a} on X = {a, b, c}, W({a, b, c}) = g = W({a, b}), so 11.3 applies to every diagonal tensor on {a, b, c}.
- In ℝ², S = {(0, 0), (1/2, 0), (1, 0)} has V₁(S) = 1 = V₁({(0, 0), (1, 0)}). Adding (1/2, 1/2) raises V₁ to (1 + 2·√(1/2))/2 ≈ 1.207.
- *Degenerate.* For c = (1, …, 1), T = Δ_S(q), arch(T) = (1/2)·log₂ q, and the height inequality is attained with s empty.

### Examples

Tensors at one site; diag(1, 3) and ((5, 2), (2, 1)); identity matrices; diagonal tensors on segments and on three sites with a cut width.

### Dependencies

11.1 uses 2.1 and 8.3. 11.2 uses 2.1, 3.2(b)–(c), 9.1, 10.2(c), 11.1, the Tau Ceti ultrametric determinant bound and Mathlib's determinant of Kronecker products and multilinear expansion of determinants. 11.3 uses 2.1, 10.2(c), 11.1, 11.2 and SpectralPointsOfPlacedTensors 8.1.

## Layer 12: Samples and the product formula

### 12.1 Samples and the raw cost

Let A be a field, K a number field with an embedding ι : K → A, X a set of sites, W a width function on X, and H a local price for the trivial absolute value of A at width W. Let t > 0 and v a finite place of K.

- A sample of H at (ι, t, v) is an absolute value u on A with u(ι(x)) = |x|_v^t for x ∈ K, together with a local price P for u at the same width W on X, such that P(T) ≤ H(T) for every placed tensor T over A with u(T_x) ≤ 1 for all entries. Such a u is nonarchimedean, being bounded on the integers.
- H satisfies the product formula at ι if for every nonzero integral T over K, every finite set s of finite places of K and every t > 0, there are samples P_v of H at (ι, t, v), v ∈ s, with Σ_(v∈s) n_v·(P_v(ιT) − H(ιT)) + t·arch(T) ≥ 0. Every term of the sum is ≤ 0, since ιT is u-integral.
- *The raw cost.* For A = K and ι the identity, R(T) = H(T) + t·log₂ max_x |T_x|_v is a flexible price for |·|_v^t and is at most H on |·|_v^t-integral tensors. If W({a, b}) > 0 for some a ≠ b, R is not a local price at width W, and so it is not a sample.
- *Cut samples.* Let Y ⊆ X and g ≥ 0, let W be the cut width W_Y with value g, and let H be the cut price across Y (8.4): H(T) = g·log₂ of the flattening rank of T across Y. For every absolute value u on A with u(ι(x)) = |x|_v^t, let P_u(T) = soft_g(log₂ u(d₁), …, log₂ u(d_r)), where d₁, …, d_r are the elementary divisors (10.1), over the valuation ring of u, of the flattening of T across Y: the matrix between the legs at sites of Y and the other legs (SpectralPointsOfPlacedTensors 1.1). So P_u(0) = −∞. Then (u, P_u) is a sample of H at (ι, t, v). For A = K and ι the identity, u = |·|_v^t is such an absolute value, so the cut prices have samples at every t > 0 and every finite place v. For g = 0, H is 0 on nonzero tensors and P_u is the entry size for u.

No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/Transcendence/Tensor/Dual) treats the topic, as context only. ACT Theorem A.1 (3) (p. 6) states an averaged form for the functionals it claims to construct; it is not used. Lean: `IsSample`, at the exponent e = t/n_v of `normAbs` (Conventions, "Formal statements"); `exists_isSample_cutPrice` for the cut samples.

*Needs:* 8.1, 8.3, 8.4, 10.1, 10.2; SpectralPointsOfPlacedTensors 1.1 (flattenings); Mathlib `AbsoluteValue`, `IsNonarchimedean`.

Route for the raw cost: H is additive, monotone under all restrictions and invariant under nonzero scaling, and the entry size for |·|_v^t is a flexible price (8.3), so their sum is one. Let g = W({a, b}) > 0 and π ∈ K with 0 < |π|_v < 1. On diag(1, π) at a and b, R takes the value g + 0 = g. A local price for |·|_v^t at width W takes the value soft_g(0, t·log₂|π|_v) = g·log₂(1 + |π|_v^(t/g)) < g (10.2(a)).

Route for cut samples. Let M be the flattening of T across Y, with divisors ordered by u(d₁) ≥ ⋯ ≥ u(d_r) > 0, and put u(d_i) = 0 for i > r. u is nonarchimedean (above), and |·|_v^t is an absolute value because |·|_v is nonarchimedean.

1. *The divisors do not grow.* Write M = U·D·V as in 10.1. If M′ = B·M·C with matrices B and C of any sizes over the valuation ring O_u, then u(d′_i) ≤ u(d_i) for every i. Indeed, for k ≥ 0 let D_k be D with d_(k+1), …, d_r replaced by 0 and Z = U·D_k·V. The entries of M − Z = U·(D − D_k)·V, and hence those of M′ − B·Z·C, have absolute value at most u(d_(k+1)), and B·Z·C has rank at most k. By the perturbation clause of 10.1 at most k divisors of M′ exceed u(d_(k+1)). For B and C identities this compares two decompositions of one matrix, so the values u(d_i) depend only on M and P_u is well defined.
2. *A flexible price for u.* P_u(T) = −∞ exactly when M = 0, that is when T = 0. The flattening of a product of placed tensors is the Kronecker product of the flattenings, up to permutations of rows and columns; the Kronecker product of the two decompositions shows that its divisors are the products d_i·d′_j, and Σ_(i,j) u(d_i·d′_j)^(1/g) = Σ_i u(d_i)^(1/g)·Σ_j u(d′_j)^(1/g) (for g = 0, the largest product is the product of the largest). Scaling by c multiplies every divisor by c. An O_u-restriction replaces M by B·M·C, with B the Kronecker product of its matrices at the sites of Y and C the transpose of that at the other sites, all over O_u; then step 1 and the monotonicity of soft_g in each entry (8.1) apply.
3. *The direct-sum law at W_Y.* Let T₁, …, T_m be a block family on S. If S meets Y and X ∖ Y, the members have disjoint row supports in the flattening, read at a site of S ∩ Y, and disjoint column supports, read at a site of S ∖ Y. So the flattening of the sum is block diagonal after permutations, its divisors are those of the members together, and 2^(P_u/g) adds, which is the law soft_g with g = W_Y(S). If S lies on one side of Y, every flattening is a single column or row, whose one divisor is its largest entry (10.1), so P_u is the entry size for u there; the members have disjoint supports, which gives the maximum, the law soft₀.
4. *Comparison with H.* For u-integral T every u(d_i) ≤ 1, so P_u(T) ≤ max_i log₂ u(d_i) + g·log₂ r ≤ g·log₂ r = H(T) by 8.1, and P_u(0) = −∞ = H(0).

**Checks.**

- For K = ℚ, v = 3, t = 0.7 and W({a, b}) = 1, R(diag(1, 3)) = 1, while every local price for |·|₃^0.7 at width W gives diag(1, 3) the value log₂(1 + 3^(−0.7)) ≈ 0.549.
- *Degenerate.* If W vanishes on all pairs, the raw cost of a matrix is H(M) + t·log₂ max_x |M_x|_v = t·log₂ |d₁|_v, which is the value of every local price at width 0 (10.2(a)).
- *Cut sample.* For K = ℚ, X = {a, b}, Y = {a}, g = 1, t = 1 and u = |·|₃, the matrix diag(1, 3) has divisors with u-values 1 and 1/3, so P_u(diag(1, 3)) = log₂(1 + 1/3) ≈ 0.415, the value 10.2(a) forces, while H(diag(1, 3)) = log₂ 2 = 1.
- *Non-example.* Taking soft_g over the entries of the flattening instead of its divisors gives the rank-one matrix ((1, 1), (1, 1)) the value soft₁(0, 0, 0, 0) = 2 at g = 1, above H = log₂ 1 = 0, so it is not a sample; its one divisor 1 gives P_u = 0.

### 12.2 A lower bound for every choice of samples

In the setting of 12.1, let s be a finite set of finite places of K, t_v > 0 for v ∈ s, and P_v (v ∈ s) any samples of H at (ι, t_v, v). Then Σ_(v∈s) n_v·(P_v(ιT) − H(ιT))/t_v + arch(T) is:

- ≥ 0 for nonzero integral T with all legs at one site;
- ≥ (1/2)·log₂ r for nonzero integral matrices of rank r at two sites a ≠ b;
- ≥ (1/2)·log₂ q for diagonal tensors D_S(c) with q ≥ 1 nonzero integral c_j, on any nonempty finite S.

For one exponent t at every v ∈ s, multiplying by t gives Σ_(v∈s) n_v·(P_v(ιT) − H(ιT)) + t·arch(T) ≥ 0, ≥ (t/2)·log₂ r and ≥ (t/2)·log₂ q. No published source is cited; ACT Theorem A.1 (3) (p. 6) is an averaged analogue for the functionals it claims, not used. Lean: `sum_div_add_arch_ge_of_isSample`, for matrices.

*Needs:* 2.1, 3.2(c), 8.1, 9.1, 10.1, 10.2, 12.1.

Routes:

1. *Matrices.* Let g = W({a, b}). The elementary divisors d_i of M over the valuation ring of |·|_v in K have transforming matrices with entries of absolute value at most 1, whose images under ι are u-integral, as are their inverses. So P_v(ιM) = soft_g(t_v·log₂|d_i|_v) (10.2(a)) and H(ιM) = g·log₂ r (10.2(c)).
2. By the mean bound of 8.1, P_v(ιM) − H(ιM) ≥ (t_v/r)·log₂|d₁ ⋯ d_r|_v ≥ (t_v/r)·log₂|m|_v for every nonzero r × r minor m (10.1).
3. Dividing by t_v, summing over s and using 2.1 gives at least −(1/r)·Σ_(w|∞) n_w·log₂|m|_w. By 3.2(c), arch(M) ≥ (1/2)·log₂ r + (1/r)·Σ_w n_w·log₂|m|_w.
4. *Diagonal tensors.* The same with W(S) for g and m = Π_j c_j. Here P_v(ιT) = soft_(W(S))(t_v·log₂|c_j|_v), H(ιT) = W(S)·log₂ q, and ‖T‖_w² = Σ_j |c_j|_w² ≥ q·|m|_w^(2/q).
5. *One site.* P_v(ιT) = t_v·log₂ max_x |T_x|_v and H(ιT) = 0 (9.1), so the sum is at least h₂(T) ≥ 0.

**Checks.**

- I_r attains the bound: every finite term vanishes, since P_v(ιI_r) = g·log₂ r = H(ιI_r), and arch(I_r) = (1/2)·log₂ r.
- *Exponents varying with v.* For M = diag(1, 15) over ℚ with W({a, b}) = 1, s = {3, 5}, t₃ = 1 and t₅ = 2: P₃ − H = log₂((1 + 1/3)/2) ≈ −0.585 and P₅ − H = log₂((1 + 5^(−2))/2) ≈ −0.943. The sum −0.585/1 − 0.943/2 + log₂ √226 ≈ −1.057 + 3.910 = 2.853 is at least 0.5.
- M = diag(1, 3) over ℚ with t = 1, W({a, b}) = 1 and s = {3}: P − H = log₂((1 + 1/3)/2) = log₂(2/3) ≈ −0.585 and arch(M) = log₂ √10 ≈ 1.661. The sum ≈ 1.076 is at least (1/2)·log₂ 2 = 0.5. The cut price across {a} with its cut sample (12.1) has these values.
- *Cut prices.* For a cut price H across Y ⊆ X with the cut samples of 12.1 at A = K and u = |·|_v^t, the values P_v(T) and H(T) and arch(T) depend only on the flattening M of T across Y, a matrix of some rank r, and P_v(T) = soft_g(t·log₂|d_i|_v). Steps 2 and 3 of the route apply to M and give the bound (t/2)·log₂ r ≥ 0, for one exponent t, at every nonzero integral T, so H satisfies the product formula at the identity of K.
- *One site, several entries.* For S = {a}, D_S(c) is a vector, W(S) = 0, and the bound reads Σ_(v∈s) n_v·t·max_j log₂|c_j|_v + t·arch(c) ≥ (t/2)·log₂ q, an equality for c = (1, …, 1).

### 12.3 Places without a close sample

In the setting of 12.1, let T be a nonzero integral tensor over K, t > 0 and ε > 0. Suppose that for every finite set s of finite places of K there are samples P_v of H at (ι, t, v), v ∈ s, with Σ_(v∈s) n_v·(P_v(ιT) − H(ιT)) + t·arch(T) ≥ 0. Then fewer than [K : ℚ]·t·arch(T)/ε finite places of K, or none, have no sample P of H at (ι, t, v) with P(ιT) ≥ H(ιT) − ε. At every other finite place some sample has H(ιT) − ε ≤ P(ιT) ≤ H(ιT). No published source is cited; OAI26lib (folder lean/OAI/NumberTheory/ABC/Cost) treats the topic, as context only.

*Needs:* 2.1, 12.1.

Route: let s consist of N ≥ 1 places without a close sample. The hypothesis gives samples with 0 ≤ Σ_(v∈s) n_v·(P_v(ιT) − H(ιT)) + t·arch(T) < −ε·N/[K : ℚ] + t·arch(T), because every term is below −ε·n_v and n_v ≥ 1/[K : ℚ]. So every finite set of such places has fewer than [K : ℚ]·t·arch(T)/ε elements.

**Checks.**

- K = ℚ, T = 30, t = ε = 1, and H a cut price of 8.4, with the cut samples of 12.1 at every prime p. Every sample at p gives the scalar 30 the value log₂|30|_p (9.1), and H(30) = 0. The hypothesis holds for the cut samples by the product formula: for every finite s, Σ_(p∈s) log₂|30|_p ≥ log₂|30|_2 + log₂|30|_3 + log₂|30|_5 = −log₂ 30 = −arch(30). The places with log₂|30|_p < −1 are 3 and 5 (−1.585 and −2.322), while p = 2 gives exactly −1 and every sample there is close, and 2 < log₂ 30 ≈ 4.907.
- *Degenerate.* If arch(T) = 0, as for T = 1, no place lacks a close sample.

### Examples

The scalar 30 over ℚ; diag(1, 3) at v = 3, with its cut sample; identity matrices; vectors at one site.

### Dependencies

12.1 uses 8.1, 8.3, 8.4, 10.1, 10.2 and SpectralPointsOfPlacedTensors 1.1. 12.2 uses 2.1, 3.2(c), 8.1, 9.1, 10.1, 10.2 and 12.1. 12.3 uses 2.1 and 12.1.

## Downstream consumers

ArithmeticTensorPricesPartII continues this roadmap: it uses every layer, geometric prices on ℝ² and the predicates of Layer 11 at their natural rates.

ArithmeticTensorProductFormula uses 8.1–8.7 and 9.1–9.2: its 2.5 reads the archimedean local prices of 8.6, and its 7.4 reads 8.7 in nats.

Existing roadmaps could cite results here:

- GeometryOfNumbersAndQuadraticArithmetic 4.4: 1.2 for subgroups that are not lattices, and 2.5;
- DiophantineApproximationAndTranscendence 0.4: 1.2–1.4 as a quantitative Kronecker theorem; its Layer 3: 1.5;
- GlobalFields 3.3 and 4.2: 2.3, the closed form of the bound of 4.2 for number fields, and 2.5, strong approximation with explicit radii;
- AsymptoticSpectra 3.2: 4.2, the two-error monotonicity of flattening ranks;
- SubspaceTheorem 0.4: the matrix cases of 11.2 and 12.2, which are Liouville's inequality for a minor.

None of them supplies anything beyond the sections listed under Exact supplier contracts.

## Scope and ownership

This roadmap owns:

- transference for arbitrary additive subgroups of Euclidean spaces in its quantitative forms (Euclidean, sup-norm, ellipsoid and Gaussian), and mesh separation;
- the forms of the product formula, heights, small scalars with the closed bound, common denominators and adelic covering in the normalisation n_v;
- P-closeness, heights of dyadic rationals, divisible minors and unit determinants, ranks under a small and a divisible error and their sharpness;
- the two-error comparison ⪯₂ and modular prices;
- square terms of height C, the two-error crossing rule and its four lemmas;
- tables with two exponents, block discounts and the table criterion;
- soft maxima, block families, flexible prices, width functions, local prices, cut prices and geometric prices, with their laws and forced values;
- for elementary divisors over a valuation ring, the passage from square matrices over the valuation ring to rectangular matrices over the field, the reading of the characterisation by minors in absolute values, and the perturbation clause;
- the archimedean obstruction, the height inequality, samples and the product formula at an embedding, with their proved cases, the cut samples and the count of places without a close sample.

Not in this roadmap, and treated in ArithmeticTensorPricesPartII: wires extracted from grids of triangle labels; the multiplicity obstruction; transitivity and duality of ⪯₂; the crossing rule against modular prices on four sites; block discounts on more than two points; convexity and translation invariance of geometric prices; implications among the predicates of Layers 11 and 12; residue prices; field change; dual-test prices. Also not treated, and owned by no roadmap: tree decompositions under the crossing rule, point counts of adelic balls, the existence claims of ACT (its Theorem A.1 as a whole and its Lemma A.6) and the conditional theorems of ATG Sections 6–16. No geometric price is constructed here, so every statement about geometric prices holds as stated but may be vacuous. The proved cases of Layer 11 have instances, the cut prices of 8.4, and those of Layer 12 have the cut prices with the cut samples of 12.1.

Roadmaps that use nearby words do not own these objects. GeometryOfNumbersAndQuadraticArithmetic 4.4 owns Banaszczyk's transference for lattices, and 1.2 is the weaker, elementary bound for subgroups that need not be discrete. DiophantineApproximationAndTranscendence 0.4 owns qualitative Kronecker approximation. Tau Ceti owns the dual of ℤ-submodules and the qualitative density criterion. StructuredBlockOperators and ReinforcementLearningConvergence use softmax functions on vectors, an object different from the soft maxima of 8.1. On nonempty real families and for w > 0, the soft maximum of 8.1 is the Tau Ceti log-sum-exp `TauCeti.softMaximum` at the scale (ln 2)/w, and its two bounds and its shift law are already in the library (cited in 8.1); this roadmap owns only the extension to entries −∞ and to w = 0 and the other laws of 8.1. GlobalFields 3.3 states the adelic Minkowski lemma with an unspecified constant and strong approximation for a general global field, and the last item of GlobalFields 4.2 states the lemma for the strict inequality with the constant (2/π)^(r₂)·D_K^(1/2), where D_K = |d_K| for a number field. 2.3 is the closed form of that bound for number fields, and 2.5 is strong approximation for number fields with explicit radii; both are proved from Mathlib, GlobalNumberFields and, for 2.5, GeometryOfNumbersAndQuadraticArithmetic 4.4, without GlobalFields. SpectralPointsOfPlacedTensors 6.1 calls a number a width of a set of sites; the width functions of 8.4 are functions on finite sets.

Stated elsewhere and used here, not restated:

- SpectralPointsOfPlacedTensors: grouping, flattenings and flattening ranks of grouped tensors (1.1), labels and wires (1.2), placed tensors (1.3), the restriction calculus (1.4), prices (4.1), the normalisation lemma (4.2), price systems (5.1), wire systems and the upper price with (R1), (R3), (R4) and (R10) (6.1, 6.2, 6.4), the first intrinsic volume V₁ (8.1), the crossing tensor and square terms (9.1) and the four-point criterion (9.2).
- AsymptoticSpectra: coordinate tensors, restriction and tensor rank (3.1); flattening ranks and their monotonicity (3.2).
- GlobalNumberFields: normalised absolute values and the product formula (Layer 0), and the density of K in the finite adeles (Layer 6).
- SubspaceTheorem: absolute values above a place (0.1) and the local extension formula (0.2).
- DiophantineApproximationAndTranscendence 2.5: the degree-normalised `normAbs` and the absolute Euclidean height `TauCeti.absoluteHeight2`.
- GeometryOfNumbersAndQuadraticArithmetic: the covering radius (4.4.2) and the bound μ(L)·λ₁(L*) ≤ n (4.4.14).
- Tau Ceti: the Smith normal form of a square matrix over a valuation ring with its divisibility chain and the characterisation of its invariant factors by minors, the Eckart–Young theorem, Hadamard's inequalities, dual lattices and their covolumes, and the soft maximum on real vectors with its two bounds and the shift identity.

## Exact supplier contracts

### From Mathlib

- `NumberTheory/NumberField/CanonicalEmbedding/ConvexBody.lean`: `NumberField.mixedEmbedding.exists_ne_zero_mem_ideal_lt` (strict box), `NumberField.mixedEmbedding.minkowskiBound`, `NumberField.mixedEmbedding.convexBodyLT_volume`, `NumberField.mixedEmbedding.volume_fundamentalDomain_fractionalIdealLatticeBasis` (the factor N(𝔞)), used in 2.3.
- `NumberTheory/NumberField/Discriminant/Basic.lean`: `NumberField.mixedEmbedding.volume_fundamentalDomain_latticeBasis`, used in 2.3.
- `MeasureTheory/Group/GeometryOfNumbers.lean`: `MeasureTheory.exists_pair_mem_lattice_not_disjoint_vadd` (Blichfeldt), `MeasureTheory.exists_ne_zero_mem_lattice_of_measure_mul_two_pow_lt_measure` (Minkowski), used in 1.2.
- `MeasureTheory/Measure/Haar/InnerProductSpace.lean`: `OrthonormalBasis.measurePreserving_repr`, used in 1.2.
- `NumberTheory/NumberField/Basic.lean`: `NumberField.integralBasis`; `RingTheory/Trace/Basic.lean`: `Module.Basis.traceDual`, `Module.Basis.traceDual_repr_apply`; `RingTheory/Norm/Transitivity.lean`: `Algebra.norm_eq_prod_embeddings`; used in 1.5.
- `RingTheory/DedekindDomain/Different.lean`: `Submodule.traceDual`, `FractionalIdeal.dual`, `FractionalIdeal.dual_eq_mul_inv`, `differentIdeal`, `coeIdeal_differentIdeal`, used in 1.5 and 2.5.
- `RingTheory/Ideal/Norm/AbsNorm.lean`: `Ideal.absNorm`, `Ideal.absNorm_mem`, used in 2.4.
- `LinearAlgebra/Matrix/Kronecker.lean`: `Matrix.det_kronecker`, used in 4.2 and 11.2.
- `LinearAlgebra/Matrix/Determinant/Basic.lean`: `Matrix.detRowAlternating`; `LinearAlgebra/Alternating/Basic.lean`: `AlternatingMap.map_add_univ`; used in 3.2 and 11.2.
- `RingTheory/DedekindDomain/AdicValuation/Completion.lean`: `IsDedekindDomain.HeightOneSpectrum.adicCompletion`, normed in `NumberTheory/NumberField/Completion/FinitePlace.lean` by the normalised absolute value (`NumberField.FinitePlace.norm_def`); `NumberTheory/NumberField/Completion/InfinitePlace.lean`: `NumberField.InfinitePlace.Completion`; `NumberTheory/NumberField/InfinitePlace/Basic.lean`: `NumberField.InfinitePlace.mult`; `NumberTheory/NumberField/Discriminant/Defs.lean`: `NumberField.discr`; used in the Lean form of 2.5.
- `Analysis/Convex/SpecificFunctions/Basic.lean`: `convexOn_exp`; `Analysis/Convex/Jensen.lean`: `ConvexOn.map_sum_le`; `Analysis/SpecialFunctions/Log/Basic.lean`: `Real.log_le_sub_one_of_pos`; `Analysis/Complex/Exponential.lean`: `Real.abs_exp_sub_one_sub_id_le`; `Topology/Algebra/InfiniteSum/Order.lean`: `isLUB_hasSum`; used in 8.7.
- `AbsoluteValue`, `AbsoluteValue.trivial`, `IsNonarchimedean`, `GaussianInt`, `WithBot`, `Real.logb`, `LinearMap.singularValues`, `npowRec`.

### From Tau Ceti

- `TauCeti/LinearAlgebra/CoordTensor/Basic.lean`: `TauCeti.CoordTensor`, `TauCeti.CoordTensor.restrictLE`, `TauCeti.CoordTensor.tensorRank`, used throughout; `TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean`: `Matrix.kroneckerPi`, the Kronecker product of one matrix per party, in the Lean forms of 4.1 and 8.3.
- `TauCeti/Algebra/Module/ZLattice/Dual.lean`: `ZLattice.dual`, `ZLattice.mem_dual`, `ZLattice.mem_dual_of_mem_orthogonal_span`, `ZLattice.dual_map_orthogonalProjectionOnto`, `ZLattice.dual_comap_subtype_of_le`, used in 1.1–1.2; `TauCeti/Algebra/Module/ZLattice/Covolume.lean`: `ZLattice.covolume_dual`, used in 1.2; `TauCeti/Algebra/Module/ZLattice/DenseSubgroup.lean`: `AddSubgroup.dense_iff_forall_dual_eq_zero`, used in 1.1–1.2.
- `TauCeti/NumberTheory/NumberField/Global/Places/Basic.lean`: `TauCeti.GlobalNumberFields.Place`, `TauCeti.GlobalNumberFields.normalizedAbsValue`, `TauCeti.GlobalNumberFields.normAbs`, `TauCeti.GlobalNumberFields.finprod_normAbs_eq_one`, used in Layers 2, 11 and 12; `TauCeti/NumberTheory/NumberField/Global/Places/Extension.lean`: `TauCeti.GlobalNumberFields.finprod_normalizedAbsValue_inl_algebraMap`, `TauCeti.GlobalNumberFields.finprod_normalizedAbsValue_inr_algebraMap`, used in 2.2.
- `TauCeti/NumberTheory/Height/Arakelov/Absolute.lean`: `TauCeti.absoluteHeight2`, `TauCeti.one_le_absoluteHeight2_of_ne_zero`, `TauCeti.absoluteHeight2_eq`, `RingHom.absoluteHeight2_comp`, used in 2.1–2.2.
- `TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Basic.lean`: `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap`, used in 2.5.
- `TauCeti/LinearAlgebra/Matrix/SmithNormalForm/Basic.lean`: `Matrix.exists_smith_normal_form_of_preValuationRing` (a square matrix over a commutative ring with total divisibility is L·A·Q = diag(s) with det L, det Q units and s_i ∣ s_j for i ≤ j); `TauCeti/LinearAlgebra/Matrix/InvariantFactor.lean`: `Matrix.prod_dvd_det_submatrix_of_mul_mul_eq_diagonal`, `Matrix.dvd_prod_of_mul_mul_eq_diagonal` (for such a form, s₁ ⋯ s_k divides every k × k minor of A and is divisible by every common divisor of them); `TauCeti/RingTheory/Valuation/FinsetDvd.lean`: `TauCeti.PreValuationRing.exists_forall_dvd` (a finite nonempty family has a member dividing all the others); used in 10.1. `TauCeti/LinearAlgebra/Matrix/InvariantFactor.lean` also has `Matrix.prefixSum_le_valuation_det_submatrix_of_mul_mul_eq_diagonal` and `Matrix.exists_valuation_det_submatrix_eq_prefixSum_of_mul_mul_eq_diagonal` (the form for an additive valuation), and `TauCeti/LinearAlgebra/Matrix/SmithNormalForm/ValuationPair.lean` has `ValuationSubring.exists_eq_mul_diagonal_mul` (a diagonal factorisation without ordering); 10.1 compares them and does not use them.
- `TauCeti/Analysis/AbsoluteValue/ValuationSubring.lean`: `AbsoluteValue.valuationSubring`, `AbsoluteValue.valuationSubring_eq_top_iff`, `AbsoluteValue.mem_maximalIdeal_valuationSubring_iff`, used in 8.3 and 10.1.
- `TauCeti/Analysis/Matrix/SingularValues.lean`: `Matrix.norm_det_eq_prod_singularValues`; `TauCeti/Analysis/Matrix/EckartYoung.lean`: `Matrix.isLeast_rankApproximation_l2`; `TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean`: `Matrix.norm_det_le_prod_norm_toLp`; used in 3.2–3.3, 4.2, 7.2 and 11.2.
- `TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean`: `Matrix.abs_det_le_prod_sum_abs`, `Matrix.abv_det_le_prod_of_le` (ultrametric rows), used in 3.3, 10.1 and 11.2.
- `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`: `TauCeti.softMaximum` (log-sum-exp on `EuclideanSpace ℝ ι`, divided by the scale β), `TauCeti.sup'_le_softMaximum` (for β > 0), `TauCeti.softMaximum_le_sup'_add_log_card_div` (for β ≠ 0, nonempty ι); `TauCeti/Analysis/SpecialFunctions/Log/SumExp/Basic.lean`: `Finset.log_sum_exp_eq_add_log_sum_exp_sub` (nonempty index set); used in 8.1.

### From TauCetiRoadmap.SpectralPointsOfPlacedTensors

- 1.1: grouping along maps of party types, and flattenings and flattening ranks of grouped tensors, used in the Conventions, 3.4 and 12.1. Also used in 8.6.
- 1.2: labels Δ_S(q), wires E_ab(q), their flattening ranks, Δ_S(q) ≤ Δ_S′(q) and E_ac(q) ≤ E_ab(q) ⊗ E_bc(q), used in 3.4, 9.2 and 9.3.
- 1.3: placed tensors, grouped tensors, products and powers, used in Layers 7–12.
- 1.4: the restriction calculus, with moving a leg (b) and ordinary sums (c), used in 4.1 and 9.2.
- 4.1: prices on a finite party set, and the Check that log₂ of a flattening rank is a price, used in 4.2 and 9.3.
- 4.2: the normalisation lemma, used in 9.3.
- 5.1: price systems on pseudometric spaces, used in 9.3.
- 6.1: wire systems, supplies and the upper price UP, used in 6.1 and Layer 7.
- 6.2: rules (R1), (R3) and (R4), used in 6.1 and 7.1.
- 6.4: rule (R10), UP = d(a, b)·log₂ rank on two sites, used in 7.2.
- 8.1: V₁ of finite point sets, used in 8.5, 9.3 and 11.3.
- 9.1: the crossing tensor, square terms and the exact resolution, used in Layer 5.
- 9.2: the four-point criterion for cheap resolutions, used in 9.3.

### From TauCetiRoadmap.AsymptoticSpectra

- 3.1: `CoordTensor`, `restrictLE`, `tensorRank`, and monotonicity of flattening ranks under restriction, used in 4.1, 4.2 and 9.3.
- 3.2: `flatRank` and the membership of flattening ranks in the asymptotic spectrum, used in 3.4, 4.2 and 8.4.

### From TauCetiRoadmap.GlobalNumberFields

- Layer 0: normalised absolute values and the product formula (`TauCeti.GlobalNumberFields.normalizedAbsValue`, `TauCeti.GlobalNumberFields.finprod_normAbs_eq_one`), used in 2.1.
- Layer 6: density of K in the finite adeles (`IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap`), used in 2.5.

### From TauCetiRoadmap.SubspaceTheorem

- 0.1: absolute values above a place (`AbsoluteValue.LiesOver`), used in 2.2.
- 0.2: the local extension formula, used in 2.2.

### From TauCetiRoadmap.DiophantineApproximationAndTranscendence

- 2.5: `normAbs` as the degree-normalised absolute value and the absolute Euclidean height `TauCeti.absoluteHeight2`, used in the Conventions and 2.1.

### From TauCetiRoadmap.GeometryOfNumbersAndQuadraticArithmetic

- 4.4.2: `latticeCoveringRadius`, used in 2.5.
- 4.4.14: `covering_dual_transference`, 1/2 ≤ μ(L)·λ₁(L*) ≤ n for a full lattice of rank n ≥ 1, used in 2.5.

## References

- [ATG] OpenAI, *Arithmetic tensor geometry*, December 11, 2026 edition, in the authors' repository openai/math; not peer reviewed. Printed page numbers.
- [ACT] OpenAI, *Adelic comparison for tensors and Hodge filtrations*, December 11, 2026 edition, in the same repository; not peer reviewed. Printed page numbers; natural logarithms.
- [OAI26lib] OpenAI, the formal library of the same repository (folders lean/OAI/NumberTheory/Transcendence/Arith, …/Tensor/Robust, …/Tensor/Dual, …/Tensor/Diagonal, lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price and lean/OAI/NumberTheory/ABC/Cost); machine-written, context only. For 8.6 also its folder lean/OAI/NumberTheory/HeckeWeil.
- [Ban93] W. Banaszczyk, *New bounds in some transference theorems in the geometry of numbers*, Math. Ann. 296 (1993), 625–635; background only.
- [Weil1974] A. Weil, *Basic Number Theory*, third edition, Springer, 1974, Chapter IV, §2; background only.
- [Cassels1967] J. W. S. Cassels, *Global fields*, Chapter II of J. W. S. Cassels and A. Fröhlich (eds.), *Algebraic Number Theory*, Academic Press, 1967, §§13–15; background only.

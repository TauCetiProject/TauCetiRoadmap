# Roadmap: planar prices in positive characteristic

**Summary.** A dual-test price on a set of sites over a field K is a nonnegative function of the tensors over K whose legs are placed at the sites, with the value 0 at zero tensors, additive under tensor products of nonzero objects and monotone under restriction, subject to a transaction law: an object obtained asymptotically from a finite menu containing a nonzero object, through spans tested by dual vectors, costs no more than some item on the menu. Over every field of characteristic 0 the Euclidean plane carries a dual-test price whose wire pseudometric is the Euclidean distance, by a route through number fields that does not reach positive characteristic. This roadmap proves the same in every positive characteristic, by an obstruction in characteristic p, and passes from planar dual-test prices to geometric prices, price systems and spectral points over every field.

The headline theorems:

- *No exact resolution modulo m.* For every integer m ≥ 2 the crossing tensor, the product of the wires 1–3 and 2–4 on four parties, has no exact resolution modulo m: for some D ≥ 1 and infinitely many w, no sum of at most 2^⌊w/D⌋ square terms of load at most w, with integral tables bounded by 2^w, is congruent to its w-th power modulo m. Hence it has no cheap resolutions over any 𝔽_p.
- *Planar prices.* For every prime p and every field K of characteristic p, some dual-test price on ℝ² over K has wire pseudometric ‖a − b‖. With characteristic 0, this holds over every field.
- *From dual-test prices to geometric prices.* Over every field, the shared-bit price of every price system on a convex subset of a real inner product space, with the distance of the space, is the first intrinsic volume V₁; pointwise minimal dual-test prices on ℝ² with Euclidean wires are geometric prices. So over every field there are a geometric price, a price system on the plane with Euclidean wires and shared-bit price V₁, and Euclidean spectral points on finite planar sets, and the crossing has no cheap resolutions.
- *The planar forms.* For each prime p, five planar statements in characteristic p, from a geometric price over 𝔽̄_p and Euclidean spectral points on finite planar sets to planar dual-test prices and no cheap resolutions over 𝔽_p, are equivalent, and they hold.

ArithmeticTensorPricesPartII supplies dual-test prices and their laws, the tensor-free metric theorem, the diagonal argument and the characteristic-0 statements. SpectralPointsOfPlacedTensors supplies price systems, the crossing tensor with its four-point criterion, and the five laws characterising V₁. ArithmeticTensorPrices supplies local and geometric prices, and the reading of a price system as a local price for the trivial absolute value.

Layer 1 compares dual-test prices, price systems and local prices. Layer 2 states the local certificates and the polygons on which the diagonal argument rests, and reads the argument modulo m; Layer 3 shows that no exact resolution modulo m exists. Layer 4 builds a non-tree dual-test price over 𝔽_p and spreads it over the plane. Layer 5 proves convexity, the shared bit and homogeneity, which make minimal planar dual-test prices geometric. Layer 6 states the planar forms, prime by prime and over every field.

## Conventions

- **Fields and characteristic.** K is a field, arbitrary unless a statement says otherwise. p is a prime, 𝔽_p is `ZMod p` and 𝔽̄_p is its algebraic closure (Mathlib `AlgebraicClosure`). m is an integer, m ≥ 2 unless a statement says otherwise. A number field is a field of characteristic 0 of finite degree over ℚ (Mathlib `NumberField`).
- **Inherited notation.** Placed tensors, grouped tensors, restriction ≤, ≈, ⊕, ⊗, ordinary sums, labels Δ_S(q), wires E_ab(q), prices, spectral points, price systems and their shared-bit prices δ, the crossing tensor X_w, the tensors Y₁ = E_12(2) ⊗ E_34(2) and Y₂ = E_23(2) ⊗ E_41(2), square terms of widths (u, v) and their load u + v, cheap resolutions over K and the first intrinsic volume V₁ of a finite point set are those of SpectralPointsOfPlacedTensors (Conventions, 1.1–1.4, 4.1, 5.1, 8.1, 9.1, 9.2). Soft maxima soft_w, block families, flexible and local prices, width functions, geometric prices, the trivial absolute value and the contraction form of a square term by four tables are those of ArithmeticTensorPrices (8.1–8.5, 5.1). Objects, c-short elements, dual tests at precision c and entropy b, words over an alphabet, asymptotic spans, "asymptotically below", live sets, dual-test prices, their wire pseudometric d_p, their widths w_p and their product topology, and the definitions of scales, hosts, soups, nearness, patches, the patch rule, kits, cost gates and compression, are those of ArithmeticTensorPricesPartII (8.4, 8.1).
- **The plane.** ℝ² is `EuclideanSpace ℝ (Fin 2)`. A dual-test price or a price system on ℝ² *has Euclidean wires* when its wire pseudometric is ‖a − b‖ for all a, b ∈ ℝ², the case a = b included; for a dual-test price that case is automatic, as a wire with both legs at one site costs 0.
- **Tree-like.** A function d on the pairs of four sites 1, 2, 3, 4 is tree-like when the largest of d(1, 2) + d(3, 4), d(1, 3) + d(2, 4) and d(1, 4) + d(2, 3) is attained at least twice (the four-point condition of SpectralPointsOfPlacedTensors, Conventions). It is *non-tree at the crossing pairing* when d(1, 3) + d(2, 4) > max(d(1, 2) + d(3, 4), d(1, 4) + d(2, 3)); every violation of the four-point condition on four distinct sites becomes this one after relabelling the sites. Witness: on the corners 1, 2, 3, 4 of a unit square in cyclic order, the Euclidean distance gives 2√2 ≈ 2.828 > 2 = 2, so it is non-tree at the crossing pairing.
- **Units and values at zero.** Logarithms are to base 2 and prices are in bits. Witness: a wire E_ab(4) between sites at distance 3 costs 3·log₂ 4 = 6 under every dual-test price with Euclidean wires. Dual-test prices and price systems take the value 0 at zero tensors; local and geometric prices take the value −∞ exactly there. Where a dual-test price or a price system is read as a local price, it is given the value −∞ at zero tensors, and conversely (ArithmeticTensorPrices, Conventions).
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit 25d68c0; module paths are under lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices (the folder FF below) or lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal (the folder D below). Its prices Price K S are the dual-test prices of ArithmeticTensorPricesPartII §8.4 in bits, with the same notion of short entries (an element is short whenever K is not a number field). Its flavour dyadic is the reading of ArithmeticTensorPricesPartII §8.1, and its flavour residue m is the residue reading at m of 2.1. Its Resolution m is an exact resolution modulo m (3.1). Its predicate NonTree, for a function of pairs on any type, says that some four points violate the four-point condition strictly; on four sites this is non-tree at the crossing pairing after relabelling.
- **Sources and route detail.** Every statement below has its route written here; for 2.2, 2.3 and 2.4 the route is an outline of the library's steps. 2.2 and 2.3 state, once for both readings, the local certificates and the polygon calculus on which the library's proofs of the inputs of ArithmeticTensorPricesPartII §8.1, of 2.4 and of 3.2 rest, and 2.4 reduces the four inputs of the residue reading to 2.2. Each section has a line "Route detail": "in full" means that every step is written out here; otherwise the line names the steps written here and the OAI26lib modules whose theorems carry the others. The library is machine-written and unrefereed. OAI26TCD and OAI26 are unrefereed manuscripts; no statement rests on them, and they are compared with this roadmap at 5.1, 5.2 and 6.1 and in Scope and ownership. The sections with no locator, 1.3, 1.4, 5.3, 5.4, 6.2, 6.3 and 6.4, cite no source for their statements: their statements and routes are given here in full from the sections they cite. The Needs line of a section lists what its statement and its written route use; a section cited only in a Check, or only in a second route (3.3, 6.3), is named where it is used and not on the Needs line.
- **Two routes.** The absence of cheap resolutions over 𝔽_p (3.3) has a second route through the statements of ArithmeticTensorPricesPartII: a geometric price over ℚ with the product formula (ArithmeticTensorPricesPartII §9.2(b)) has a residue geometric price over 𝔽_p (ArithmeticTensorPricesPartII §2.3(b)), and a geometric price over 𝔽_p excludes cheap resolutions (ArithmeticTensorPrices §9.3(d)). 3.3 for every m ≥ 2 follows from that route too, through a prime factor of m and 3.1(a)–(b). So 3.3 and everything in Layers 4–6 that uses it hold through either set of library inputs: those of 2.4, or those of ArithmeticTensorPricesPartII §8.1. Only 2.5, the failure of the patch rule at m, needs the inputs of 2.4. The sections concerned say so.
- **Formal statements.** The headline statements are stated against the pinned Mathlib and Tau Ceti in the companion Lean file, in the namespace of this roadmap; each declaration is named at its section. The encoding is that of ArithmeticTensorPrices and ArithmeticTensorPricesPartII (Conventions, "Formal statements"): a tensor on a finite set S of sites is a coordinate tensor whose parties are the points of S, that is, a placed tensor with its legs grouped at their sites (SpectralPointsOfPlacedTensors §1.3), and a function of placed tensors is a family of functions on the tensors on the finite sets of sites. A roadmap file cannot import another, so the definitions of the suppliers that the statements use are restated in the Lean file under their names there: `IsNonzero`, `label`, `pad`, `IsPrice`, `PriceSystem`, `PriceSystem.sharedBitPrice`, `firstIntrinsicVolume` and `HasCheapResolutions` of SpectralPointsOfPlacedTensors, and `softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice`, `moveSites` and `IsGeometricPrice` of ArithmeticTensorPrices, in the form ArithmeticTensorPricesPartII gives them. `label` is written over any type with 0 and 1, and the crossing tensor and the tensor Y₁^⊗u ⊗ Y₂^⊗v over a commutative ring are `crossingTensor` and `squareTensor`. Spectral points are the members of Tau Ceti's `TauCeti.asymptoticSpectrum` for restriction, powers are `npowRec`, and the parties 1, 2, 3, 4 of Layer 3 are 0, 1, 2, 3 of `Fin 4`. The statements of 3.3, 5.2 and 6.4(b), (c), (d) and (f) are in the Lean file; the form (P′)_p of 6.3 is 6.4(d) at 𝔽̄_p, with a = V₁(S). The dual-test prices of Layers 1, 4 and 5, and with them 4.3, 5.4, the equivalence 6.1 and 6.4(a), are not: their transaction law moves legs along maps of sites, which may send distinct legs to one site. That is the grouping of legs of SpectralPointsOfPlacedTensors §1.1, which neither library has; ArithmeticTensorPricesPartII leaves its 8.4(d) out of its Lean file for the same reason. Joint convexity 5.1 is not stated there either, as its placements may also send distinct legs to one site. Layer 2 and the statement 3.2 are not stated there: their definitions are those of ArithmeticTensorPricesPartII §8.1, which its Lean file does not restate, or are built on them. 3.1 is a comparison on the way to 3.3, 6.2 is the characteristic-p case of 6.4, and 6.4(e) follows from 6.4(d) at the corners of a unit square; none of them is restated.

## Layer 1: Dual-test prices, price systems and local prices

This layer compares the three notions of price that the rest of the roadmap passes between. Outside number fields a dual test is an exact span, and dual-test prices and price systems are the same objects; every dual-test price is a local price for the trivial absolute value.

### 1.1 Dual tests outside number fields

Prove: let K be a field that is not a number field, S a set of sites, A a set of objects over K with legs in S, t a tensor with index set X read as an object in a placement, and c, b reals. Then t is dual-tested by A at precision c and entropy b if and only if some set Q of at most 2^b tensors with index set X, each an object of A in the placement of t, has t in its K-linear span. Consequently an object x is asymptotically spanned by a set U of objects if and only if for every ε > 0 there is a finite set 𝒜 of pairs (ℓ, a), each a a restriction of a product of ℓ elements of U, such that for all large n the tensor x^⊗n is a K-linear combination of at most 2^(εn) words of length n over 𝒜; the precision plays no role. Locator: OAI26lib, FF/NonTree.lean (span), over 𝔽_p.

*Needs:* ArithmeticTensorPricesPartII §8.4; Mathlib `Submodule.exists_dual_map_eq_bot_of_notMem`.

Route: since K is not a number field, every element of K is c-short for every c (ArithmeticTensorPricesPartII §8.4), so the vectors f of a dual test are all vectors on X. If t lies in the span of Q, every f annihilating Q annihilates t. If not, the quotient of K^X by the span of Q is free, so some linear functional vanishes on the span and not at t (Mathlib `Submodule.exists_dual_map_eq_bot_of_notMem`); its values at the basis vectors form a vector f annihilating Q with Σ_x f(x)·t(x) ≠ 0. The statement on asymptotic spans is the first one at precision cn and entropy εn.

Route detail: in full.

**Checks.**

- *The hypothesis on K is needed.* Over ℚ take c = 1, t = (1, 0) and Q = {(1, 5)}. The 1-short elements of ℚ are the integers of absolute value at most 2, and an integral f with abs(f₁), abs(f₂) ≤ 2 and f₁ + 5f₂ = 0 has f₂ = 0, so f = 0. Thus t is dual-tested by Q at precision 1 and entropy 0, but t is not a multiple of (1, 5). Over 𝔽₃ the vector f = (1, 1) annihilates (1, 5), since 1 + 5 = 6 ≡ 0, and pairs to 1 with t, as the statement requires.
- *Degenerate.* With b < 0 the set Q is empty, and t is dual-tested exactly when t = 0, the only element of the span of the empty set.

### 1.2 Dual-test prices give price systems

Prove: let K be a field, X a set of sites and p a dual-test price on X over K.

- (a) The wire pseudometric d_p is a pseudometric on X.
- (b) For every finite S ⊆ X with at least two points, the function H_S on tensors on S, one leg at each point, with H_S(T) = p(T), is a price on S (SpectralPointsOfPlacedTensors §4.1) with sum constant w_p(S), and it takes the value 0 at zero tensors. With the zero function on single points, these functions form a price system on the pseudometric space (X, d_p) over K (SpectralPointsOfPlacedTensors §5.1), whose shared-bit price is w_p. Every object x with legs in S has p(x) = H_S of its grouped tensor.

Locator: OAI26lib, FF/Existence.lean (log, laws), where a dual-test price on a finite set of sites is read as a price with sum constant its width.

*Needs:* ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§1.2–1.4, 4.1 and 5.1.

Route: (a) d_p(a, a) = 0 because a tensor with all legs at one site costs 0, d_p is symmetric because E_ab(2) and E_ba(2) are one object, and the triangle inequality follows from the restriction E_ac(2) ≤ E_ab(2) ⊗ E_bc(2) (SpectralPointsOfPlacedTensors §1.2) and additivity. (b) Monotonicity and additivity on nonzero tensors are laws of p. The sum law of ArithmeticTensorPricesPartII §8.4(a) with #J = 2 gives p(T + U) ≤ max(p(T), p(U)) + w_p(S). An object and its grouped tensor (SpectralPointsOfPlacedTensors §1.3) restrict to each other, since restriction of placed tensors with legs in a common party type is restriction of their grouped tensors (SpectralPointsOfPlacedTensors §1.4(a)), so they have the same price; padding a tensor from S to S′ ⊇ S adds legs of dimension 1, which changes neither the object's class under restriction nor its price. The value on E_ab(2) is d_p(a, b), and the shared-bit price H_S(Δ_S(2)) is w_p(S) by definition.

API, proved here:

- *Pull-backs and multiples.* For a map g : S → S′ of sets of sites, a dual-test price q on S′ and c ≥ 0, the function x ↦ c·q(g_*x), with g_*x the object x with its legs moved by g, is a dual-test price on S whose wire pseudometric is c·d_q(g(a), g(b)). Route: the laws of a dual-test price are homogeneous in it; for the transaction law, if {x} is asymptotically below V on S, then {g_*x} is asymptotically below g_*V on S′, because a map of S′ to a finite nonempty set composed with g is a map of S to it, and the definition of "asymptotically below" quantifies over all such maps (ArithmeticTensorPricesPartII §8.4).

**Checks.**

- *Two sites.* For S = {a, b} at d_p(a, b) = ℓ, every nonzero tensor on S is ≈ a wire E_ab(r) with r its rank, so H_S = ℓ·log₂ rank, the only price system on two points at distance ℓ (SpectralPointsOfPlacedTensors §5.1). The sum constant ℓ = w_p({a, b}) is attained: e₀ ⊗ e₀ and e₁ ⊗ e₁ cost 0 and their sum E_ab(2) costs ℓ.
- *Degenerate.* Pulling back along a constant map g gives a dual-test price that vanishes on every object, since all legs then lie at one site; its wire pseudometric is 0.

### 1.3 Price systems are dual-test prices outside number fields

Prove: let K be a field that is not a number field and H a price system on a pseudometric space (X, d) over K. The function p on objects over K with legs in X, with p(x) the price H(T; y) of a placed tensor (T, y) representing x and p(0) = 0, is a dual-test price on X over K with d_p = d. This construction and that of 1.2 are mutually inverse between dual-test prices on X over K and price systems on X over K for pseudometrics on X.

*Needs:* 1.1, 1.2; ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§1.3, 4.1, 4.4 and 5.1.

Route:

1. *Laws.* The price of a placed tensor does not depend on the finite set of sites used and is constant on ≈-classes of nonzero tensors (SpectralPointsOfPlacedTensors §§4.1 and 5.1), so p is well defined on objects; it is nonnegative, additive on nonzero objects, since a product of placed tensors groups to the Kronecker product of the grouped tensors up to ≈ (SpectralPointsOfPlacedTensors §1.3), and monotone under restriction.
2. *Transaction law.* Let {x} be asymptotically below a finite live set V, with x ≠ 0, the case x = 0 being trivial. Let S₀ be a finite set of sites containing the legs of x and of the members of V, with at least two points if X has; if X has fewer than two points, p is zero. Moving legs along a retraction of X onto S₀ fixes x and V, so the definition of "asymptotically below", read at that retraction with m = 1, the unit object as spectator and z = x, says that x is asymptotically spanned by V. By 1.1, for every ε > 0 and all large n, x^⊗n is a linear combination of at most 2^(εn) nonzero words of length n, each a restriction of a product of n members of V with nonzero factors. The sum law of the price system on S₀ (SpectralPointsOfPlacedTensors §4.4, read through §5.1) gives n·p(x) ≤ n·max_(y∈V) p(y) + δ(S₀)·εn, and a price of scale δ(S₀) = 0 vanishes on nonzero tensors. Divide by n and let ε → 0.
3. *Wires and inverses.* d_p(a, b) = H(E_ab(2)) = d(a, b) for a ≠ b. Starting from a dual-test price, the two steps return its values on grouped tensors, which are its values on objects by 1.2(b). Starting from H, 1.2 returns a price system that agrees with H on nonzero tensors, hence equals H by extensionality (SpectralPointsOfPlacedTensors §5.1).

Route detail: in full.

**Checks.**

- *Where the hypothesis enters.* Step 2 replaces a dual test by an exact span. Over ℚ the first Check of 1.1 shows that a dual test is weaker than a span, so the route does not apply over number fields; whether every price system over a number field is a dual-test price is not claimed.
- *A tree-like example.* For a nonempty proper subset A of four sites, the flattening rank across A is a spectral point (AsymptoticSpectra §3.2), so its finite model at scale 1 is a price system (SpectralPointsOfPlacedTensors §5.2), and over 𝔽_p it is a dual-test price. Its wire pseudometric is the cut pseudometric of A, which is tree-like: for A = {1, 2} the three pairing sums are 0, 2 and 2.

### 1.4 Dual-test prices as local prices

Prove: let K be a field, X a set of sites and p a dual-test price on X over K. The function F equal to p on nonzero objects and to −∞ at zero objects is a local price for the trivial absolute value of K on X at the width function w_p (ArithmeticTensorPrices §8.4), whose pair values are w_p({a, b}) = d_p(a, b).

*Needs:* 1.2; ArithmeticTensorPrices §§8.4 and 9.4.

Route: by 1.2, p restricted to the finite sets of sites is a price system on (X, d_p) with shared-bit price w_p, and every object has the price of its grouped tensor. By ArithmeticTensorPrices §9.4 that price system, given the value −∞ at zero tensors, is a local price for the trivial absolute value at its shared-bit price w_p.

Route detail: in full, given ArithmeticTensorPrices §9.4.

**Checks.**

- *Two sites.* On X = {a, b} with d_p(a, b) = g > 0, F is g·log₂ rank, the cut price of ArithmeticTensorPrices §8.4 for A = {a}. On the block family e₀ ⊗ e₀, e₁ ⊗ e₁ the direct-sum law reads F(E_ab(2)) = g = soft_g(0, 0).
- *Degenerate.* For the pull-back of a dual-test price along a constant map (1.2, API), w_p = 0 on every set of sites and F is 0 on every nonzero object; it is a local price at the zero width function, whose direct-sum law is the maximum.

### Examples

A dual test over ℚ that is not a span; two sites; the cut pseudometric of a flattening rank on four sites; a block family on two points.

### Dependencies

1.1 uses ArithmeticTensorPricesPartII §8.4 and Mathlib's dual of a free quotient. 1.2 uses ArithmeticTensorPricesPartII §8.4 and SpectralPointsOfPlacedTensors §§1.2–1.4, 4.1 and 5.1. 1.3 uses 1.1, 1.2, ArithmeticTensorPricesPartII §8.4 and SpectralPointsOfPlacedTensors §§1.3, 4.1, 4.4 and 5.1. 1.4 uses 1.2 and ArithmeticTensorPrices §§8.4 and 9.4.

## Layer 2: The residue reading of the diagonal argument

ArithmeticTensorPricesPartII §8.1 proves that the two-error crossing rule fails by a diagonal argument with dyadic weights and nearness modulo 2. This layer reads the same definitions with residue weights and nearness modulo m, and proves that the patch rule then fails for every m ≥ 2. It also states, once for both readings, the local certificates on port maps on which the inputs of the argument rest (2.2) and the calculus of polygons that turns a resolution of the crossing into patches (2.3).

### 2.1 The residue reading at m

Define: for an integer m ≥ 2, the residue reading at m of the definitions of ArithmeticTensorPricesPartII §8.1 keeps every clause there except these five, in which a power of 2 that weights a term becomes the indicator of a zero exponent and the modulus 2 becomes m.

- (i) *Hosts.* The value of a host F at an input x is F_m(x) = Σ_c Π_p F(p, x(p), 0, c_p), the sum over the wirings c: only the pin 0 counts, in place of the weights 2^(−i) of the pins i.
- (ii) *Soups.* The value of a soup is S_m(x), the sum over the multisets μ of rows valid at x with Σ_(r∈μ) e(r) = 0 of the product of their weights, in place of the weight 2^(Σ e(r)).
- (iii) *Kits and compression.* The bundle value of kits K_1, …, K_k at bits x_i and an integer j is the sum, over the tuples of configurations whose total cost the gate accepts with j and whose exponent j + c(τ) is 0, of the product of their weights. In the compression property the factor 2^j of the product of slab values becomes 1 if j = 0 and 0 otherwise.
- (iv) *Nearness.* Reals u and u′ are ε-near modulo m when abs(u − u′ − m·z) ≤ ε for some integer z.
- (v) *Patch rule.* In the patch rule, the identity becomes: every exponent e_j is 0, and at every value of the legs the partition function is congruent modulo m to Σ_j (partition function of P_j).

Scales, derivability, fastness, smallness, the bounds on the exponents e_j, slabs and the sizes of compressions are unchanged. The patch rule at m and the compression property at m are the patch rule and the compression property in this reading. Locator: OAI26lib, D/Flavor.lean (Flavor, cash, modulus, Expands), D/Near.lean (Near), D/Soup.lean (Soup.term, Host.val), D/GrammarKnit.lean (bundleValue), D/GrammarSpec.lean (Compression) and D/PatchSpec.lean (PatchRule), each at the flavour residue m.

*Needs:* ArithmeticTensorPricesPartII §8.1.

API, proved here:

- In the residue reading, host values and soup values are integers, and for integers and 0 ≤ ε < 1/2, ε-nearness modulo m is congruence modulo m.
- ε-nearness and δ-nearness modulo m compose to (ε + δ)-nearness modulo m, the integers z adding.

**Checks.**

- *The reading at 2 is not the dyadic reading.* A host whose pin counts at an input are 0 at the pin 0 and 1 at the pin 1 has value 2^(−1)·1 = 1/2 in the reading of ArithmeticTensorPricesPartII §8.1 and value 0 in the residue reading at 2.
- *Nearness on integers.* 7 and 1 are 0-near modulo 3, as 7 − 1 − 3·2 = 0; 7 and 2 are not 1/4-near modulo 3, since 5 − 3z is never in [−1/4, 1/4].
- *Negative ε and ε = 1.* For ε < 0 no two reals are ε-near modulo m, so the API needs 0 ≤ ε. On integers, ε-nearness modulo m is congruence for every 0 ≤ ε < 1, since u − u′ − m·z is an integer and so is 0 when its absolute value is at most ε; it is not at ε = 1: 7 and 2 are 1-near modulo 3, as abs(5 − 3·2) = 1, although 3 does not divide 5.

### 2.2 Local certificates on port maps

Define, for the maps of ArithmeticTensorPricesPartII §8.1 (four darts at each vertex at the ports 0, 1, 2, 3, an involution pairing darts into edges, a dart fixed by it a stub) on a finite set V of vertices:

- *Tests.* For a labelling c of the vertices, the environment of a vertex v is c(v) together with, at each port i, the label c(v′) and the port i′ of the dart (v′, i′) paired with (v, i); for a stub, (v′, i′) = (v, i). A test is a predicate on environments, and c passes it when the environment of every vertex satisfies it.
- *Flows and open lifts.* For a list l of distinct stubs, a flow exposed on l assigns u(d) ∈ ℚ² to every dart, with sum 0 at every vertex and u(d′) = −u(d) whenever the involution maps a dart d outside l to d′. Its total area is the sum over the vertices v of the signed areas of the closed polygons with edge vectors u(v, 0), u(v, 1), u(v, 2), u(v, 3), as in the area identity of ArithmeticTensorPricesPartII §8.1. The map has open lifts along l when every list of #l vectors with sum 0 is the list of values on l of a flow exposed on l whose total area is the signed area of the polygon of the list.
- *Limited and sparse maps.* A map is limited by k ≥ 0 when there are k ℚ-linear forms on the functions from darts to ℚ such that every flow exposed on the empty list whose first coordinate lies in their common kernel has total area 0. A partition of V is connected when each part, with the darts leaving it made stubs, is a connected map. For a finite set s of parts, an arc on s is an ordered pair of distinct parts in s joined by an edge. A map is sparse up to k when every connected partition has at most 200(#s + k) arcs on every finite set s of parts. The crossing number of a partition is the number of darts whose edge joins two distinct parts.
- *Panels.* For b ≥ 1, a panel with b terminals is a connected map with terminals 0, …, b − 1 marked at its vertices, at most one at each vertex and each at exactly one vertex, whose dart at port 0 is a stub, such that the map is a disk with these stubs on the boundary in the order of the terminals: the map of a slab of ArithmeticTensorPricesPartII §8.1.
- *Cuts.* For a map with distinct names of its vertices, integers a ≥ 0 and K ≥ 1, a cut with shrink a and size K assigns a key to every vertex such that the partition by keys is connected, every key is the name of a vertex of its own part, every part has at most K vertices, and a·(crossing number) ≤ #V + K·k for every k up to which the map is sparse.
- *Amounts.* With derivability as in ArithmeticTensorPricesPartII §8.1, fix a width w and costs k_0, k_1, … with k_n ≥ 4096 and k_n^32 ≤ k_(n+1). An amount at grade n is a function x from the situations to ℕ with x ≤ 2^(k_n) whose binary digits are derivable with width w and cost k_n.

Prove:

- (a) *Open lifts.* For every finite connected map and every set S of its stubs there is an ordering of S along which the map has open lifts.
- (b) *Sparse minors.* A finite map limited by k is sparse up to k. A panel is limited by 0, so it is sparse up to 0.
- (c) *Names and sums.* For every M ≥ 0 there are an alphabet of at most (M + 2)^10 labels, a test on environments together with a root bit, and names in {0, …, M − 1} of the labels, such that on a connected map with at most M vertices and exactly one root exactly one labelling passes; on a map with exactly one root a passing labelling exists only if the map is connected with at most M vertices, and then its names are distinct; and no labelling passes on a nonempty map without a root. For all M, B ≥ 0 there are an alphabet of at most (M + B + 2)^10 labels, a test on environments together with a root bit and a weight, and a total in ℕ of each label, such that on a connected map with at most M vertices, exactly one root and weights in {0, …, B} exactly one labelling passes, and on a map with exactly one root every passing labelling has at every vertex the total of all the weights.
- (d) *Panel certificates.* For all M ≥ 0 and b ≥ 1 there are an alphabet of at most (M + b + 2)^1000 labels, a test on environments of pairs (terminal mark or none, label), and names in {0, …, M − 1} of the labels, such that on a panel with b terminals and at most M vertices exactly one labelling passes; on a map with terminal marks in which exactly one vertex carries the terminal 0, a passing labelling exists only if the map is a panel with at most M vertices, and then its names are distinct; and no labelling passes on a nonempty map in which no vertex carries the terminal 0.
- (e) *Bounded-scale separators.* For every a ≥ 0 there are K ≥ 1 and e ≥ 0 such that for every M there are an alphabet of at most (M + 2)^e labels, a test on environments of pairs (name in {0, …, M − 1}, label), and keys in {0, …, M − 1} of the labels, such that on every finite map with distinct names exactly one labelling passes, and the keys of every passing labelling form a cut with shrink a and size K. One may take K = 1025^(32768a)·(8a + 1).
- (f) *Arithmetic of amounts.* Sums of two amounts at grade n, and products of an amount at grade n by a natural number c ≤ 2^(k_0), are amounts at grade n + 1. For amounts x and y at grade n the bits [x < y], [x ≤ y] and [x = y] are derivable with width w and cost k_(n+1). A function to {0, …, K − 1} whose binary presentation has at most k_n digits, all derivable with width w and cost k_n, is an amount at grade n. For K ≤ 2^(k_0) the binary presentation of {0, …, K − 1} is fast with width w and cost k_1.
- (g) *Mesoscopic separators.* At every scale (ArithmeticTensorPricesPartII §8.1) there is a separator as in (e) with names in {0, …, 2^B(10^20) − 1}, shrink B(2·10^900) and size B(10^950), whose labels have a presentation fast with width B(1000) and cost B(10^100), and whose keys, from the bits of a label, and test, from the bits of an environment (names in binary, ports in two bits), are derivable with width B(1000) and cost B(10^100).

Locator: OAI26lib, D/DiskSpec.lean (HasOpenLift, SparseGenus, PanelCert, HasPanelCert), D/SeparatorSpec.lean (Sparse, cross, Cut, SepScheme, HasSeparator, NameScheme, SumScheme, HasNames), D/SeparatorGraded.lean (Numeric) and D/MesoSpec.lean (MesoScheme, HasMeso), on the maps of D/Map.lean and D/Disk.lean (Env, Part, Flow, Disk, OpenLift, Limited, Panel). They are proved by HasOpenLift.assemblyStep and SparseGenus.assemblyStep (D/DiskRouting.lean), HasNames.assemblyStep (D/SeparatorTree.lean), HasPanelCert.assemblyStep (D/DiskPanel.lean), HasSeparator.assemblyStep (D/SeparatorConstruction.lean), Graded.Numeric.assemblyStep (D/SeparatorNumeric.lean) and HasMeso.assemblyStep (D/SeparatorMeso.lean). No statement here involves a reading: they serve the inputs of 2.4 and those of ArithmeticTensorPricesPartII §8.1 alike.

*Needs:* ArithmeticTensorPricesPartII §8.1.

Route outline, the library's steps:

1. (a) Take a spanning tree and merge the cyclic words of the vertices along its edges, each vertex read in port order; edges outside the tree carry 0. The merged word orders S, and the lift is linear in the values on S.
2. (b) Contract each part of a connected partition to one vertex whose cyclic word lists its arcs; limitation by k passes to the contracted map. Colour its vertices independently and uniformly in three colours, red, green and blue; at each red vertex split its list of neighbours into consecutive pairs, and call a pair of a green and a blue neighbour a slot. With one parameter per slot, send the first coordinate of a flow along the red–green arcs of the slots and the second along their red–blue arcs. The total area is then half a sum of squares of the parameters, one at the red vertex of each slot, so the balancing and testing constraints are injective on the parameters, which bounds the slots by twice the number of parts in s plus k. Averaging over the colourings gives at most 200(#s + k) arcs. A panel is limited by 0: a flow exposed on the empty list vanishes at the stubs, so the area identity gives total area 0.
3. (c) Breadth-first distances from the root, with ties broken by port numbers, certify a unique parent tree; names are positions in the tree, and subtree totals certify the sums.
4. (d) The names of (c) rooted at the terminal 0, a certificate of the faces, and two sums of (c) with B = 5 that check the Euler relation certify a panel; every check is at radius one.
5. (e) For a depth b and a parameter Q with 2a ≤ Q and 4Q ≤ 2^b, iterate a merging round with parameter Q 4096·b times, each round certified at radius one; the key is the leader after the last round, and K = 1025^(4096b)·(4Q + 1) bounds the parts. The library takes Q = 2a and b = 8a.
6. (f) Binary addition, scaling and comparison of digit strings, one grade per operation.
7. (g) The construction of (e) with Q = B(10^902) and depth b = 10^905·T, written with the operations of (f) at the grades k_n = B(10^24·32^n).

Route detail: an outline of the library's steps; the steps are theorems of the modules named in the locator.

**Checks.**

- *Areas at one vertex.* A single vertex with the ports 0, 1 paired and the ports 2, 3 paired carries the flows x, −x, y, −y, of total area 0, so it is limited by 0. With 0, 2 paired and 1, 3 paired the flows are x, y, −x, −y, of total area x₁y₂ − x₂y₁, the signed area of the parallelogram on x and y (1 for x = (1, 0) and y = (0, 1), the positively oriented unit square, not 2): the forms x₁ and y₁ show that it is limited by 2, and it is not limited by 1, since on the kernel of one form, which contains a line (x₁, y₁) = t(α, β) with (α, β) ≠ 0, the area t(αy₂ − βx₂) is not identically 0. The library's area (D/Disk.lean) is twice the signed area, 2(x₁y₂ − x₂y₁) here; every statement of 2.2 is homogeneous in the area, so the factor changes nothing.
- *The empty map.* On the empty set of vertices there is exactly one labelling, the empty one, and it passes every test, as no vertex has an environment to fail it. So a test cannot reject the empty map, although it has no root and no vertex carrying the terminal 0; this is why the exclusions of (c) and (d) are stated for nonempty maps. In (e) its unique labelling gives the empty cut, for which a·0 ≤ 0 + K·k.
- *The separator constant.* At a = 0 the constant of (e) is 1025^0·1 = 1: every part is one vertex, its own leader, and 0 ≤ #V + k. At a = 1 it is 9·1025^32768.
- *Mesoscopic constants.* With B(i) = 2^(iT) and T ≥ 1, the conditions 2a ≤ Q, 4Q ≤ 2^b and 1025^(4096b)·(4Q + 1) ≤ K of the construction of (e) hold at a = B(2·10^900), Q = B(10^902), b = 10^905·T and K = B(10^950): 2^(2·10^900·T + 1) ≤ 2^(10^902·T); 2^(10^902·T + 2) ≤ 2^(10^905·T); and, as 1025 < 2^11, the product is below 2^((11·4096·10^905 + 10^902)·T + 3) ≤ 2^(10^950·T).

### 2.3 Polygons and their straightening

Define, for integers N ≥ 0, w ≥ 0 and s ≥ 0:

- *Polygons.* A polygon with N sites, width w and s terminals consists of a finite set Ω of internal states, each with a local part at each of the sites 0, …, N − 1 (none when N = 0), so that two states can be spliced along any set of sites; for each pair of sites a ≤ b a strand of d(a, b) ≥ 0 bits, made of two labels below 2^d(a,b), one read from the local data at a and one from the local data at b; and an integer weight g of a boundary value and a state that satisfies the rectangle identity g(z)g(z′) = g(z″)g(z‴) along every set of sites, where z″ and z‴ are z and z′ spliced along it both ways. A boundary value x assigns to each terminal i < s, placed at the site i, a pair of numbers below 2^w; the local data at a site are the local part of the state and the boundary values of the terminals there. The evaluation of the polygon at x is the sum of g(x, y) over the states y at which every strand reads equal labels at its two ends.
- *Size, load and energy.* The polygon is small with constant C when Ω has at most 2^(Cw) states, |g| ≤ 2^(Cw), and the load at every site, the sum of d(a, b) over the strands with an end there (a loop counted twice), is at most 32w. Its energy is the sum over a ≤ b of d(a, b)·(b − a)·(N − b + a).
- *Fat strands and spots.* A strand from a to b is fat at width k when d(a, b) ≥ k; two fat strands from a to b and from i to j cross when a < i < b < j. A spot at width k consists of sites a < b < c < d, labels ℓ_a, ℓ_b, ℓ_c, ℓ_d of k bits read from the local data at these sites, and a core: strands such that the strands of the polygon are those of the core together with a strand of k bits from a to c reading ℓ_a and ℓ_c and one from b to d reading ℓ_b and ℓ_d. Its kernel κ(x, y) is g(x, y) where the strands of the core read equal labels and 0 elsewhere.
- *Pieces and thinness.* A piece with s legs is a connected map with at most 3s vertices, a rule at each vertex as for the patches of ArithmeticTensorPricesPartII §8.1, s distinct stubs as legs along which the map is a disk with the legs on the boundary in order, and an integer exponent; its value at x is the partition function of its rules at the legs. A function τ of boundary values is thin at depth d when there are boundary values r_1, …, r_(2^d) and integers M(x, i) with τ(x) = Σ_i τ(r_i)·M(x, i) for every x, such that for every choice of g_1, …, g_(2^d) in {−1, 0, 1} and every integer e some piece with exponent e and rules small at width 3d + 2w has value Σ_i g_i·M(x, i) at every boundary value x.

Prove:

- (a) *The initial polygon.* A patch with at most K vertices, rules small at width w and s distinct legs has s ≤ 4K, and there is a polygon with 4K sites, width w and s terminals, small with constant K, whose evaluation at every boundary value x is the partition function of the patch at x. The patch need not be connected or a disk.
- (b) *Energy.* If the load is at most ℓ at every site, the energy is at most N²·ℓ·N²; so a small polygon has energy at most 32·N⁴·w.
- (c) *Thinness.* Let a polygon be small with constant C, with 0 < s ≤ N, N²·k ≤ w and (2C + 100)w + 2 ≤ 2^(35w). If no two strands fat at width k cross, its evaluation is thin at depth 100w.
- (d) *Thin evaluations modulo m.* If the evaluation of a polygon is thin at depth 100w, then for every m ≥ 1 and every d with m ≤ 2^d it is congruent modulo m, at every boundary value, to the sum of the values of at most 2^d pieces with exponent 0 and rules small at width 1000w.
- (e) *Spots and children.* If two strands fat at width k cross, the polygon has a spot at width k, and its evaluation at x is Σ_y κ(x, y)·[ℓ_a = ℓ_c and ℓ_b = ℓ_d]. If moreover k ≤ w and the polygon is small with constant C, then for every square term t of load at most k (four tables, ArithmeticTensorPrices §5.1) with integral tables bounded by 2^(Bk), there is a child: a polygon with the same sites, width and terminals, small with constant C + 4B + 4, whose energy plus k is at most the energy of the polygon, and whose evaluation at x is Σ_y κ(x, y)·t(ℓ_a, ℓ_b, ℓ_c, ℓ_d), with t(ℓ_a, ℓ_b, ℓ_c, ℓ_d) the contraction of the four tables at these labels.
- (f) *Masks.* Masking a rule along the legs at width w gives weight 0 to the states whose pair on some leg is not below 2^w. It keeps a rule small at every width at which it was, it changes nothing when the rule is small at width w, and it turns the partition function at a value x of the legs into the same partition function when every pair of x is below 2^w, and into 0 otherwise.

Locator: OAI26lib, D/PatchInitial.lean (leg_bound, initial), D/PatchPolygon.lean (Polygon, eval, Small, energy, energy_le, Small.thin), D/PatchCut.lean (Noncrossing), D/PatchDecoder.lean (Thin, Decoder.finish), D/PatchUncross.lean (Spot, spot, eval_test, child), D/PatchSpec.lean (Piece), D/PatchFinish.lean (mask, mask_small, mask_id, partition_mask) and FF/Exact.lean (digits, of_thin). No statement here involves a reading except (d), its use modulo m: 3.2 uses (a)–(f), and D/PatchStraighten.lean and D/PatchFinish.lean derive from (a)–(c), (e) and (f), with a binary expansion of thin evaluations in place of (d), the input (b) of ArithmeticTensorPricesPartII §8.1.

*Needs:* ArithmeticTensorPrices §5.1; ArithmeticTensorPricesPartII §8.1.

Route outline, the library's steps:

1. (a) The legs are distinct darts, four at each vertex, so s ≤ 4K. Place the vertices at distinct sites among 0, …, 4K − 1; strands impose the matching of the pairs across every edge and carry the values of the legs to their terminals; the internal state is the family of vertex states, and the weight is the product of the vertex weights.
2. (b) Each strand has d(a, b) ≤ ℓ, as it counts in the load at a, and potential (b − a)(N − b + a) ≤ N², and there are at most N² pairs of sites.
3. (c) If no fat strand crosses the chord from a to b, the strands cut by the interval [a, b) carry at most 32w + 32w + N²k ≤ 65w bits, so as a function of the boundary values on the interval the evaluation is a combination with coefficients in {−1, 0, 1} of 2^(100w) of its slices (a dissociation argument, D/PatchCut.lean). Noncrossing fat strands nest these intervals along a binary tree, and the decoders of its leaves and forks (D/PatchDecoder.lean) give the coefficients M(x, i) and the pieces.
4. (d) Write each τ(r_i) modulo m as a sum of m digits in {0, 1}; for each digit position the table of digits g is a choice in {0, 1} ⊆ {−1, 0, 1}, and thinness gives a piece with exponent 0 and rules small at width 3·100w + 2w ≤ 1000w whose value is Σ_i g_i·M(x, i). The m ≤ 2^d pieces sum to τ modulo m.
5. (e) Two crossing fat strands give sites a < b < c < d; splitting k bits off each leaves the core. A square term t of widths (u, v), u + v ≤ k, is installed by strands of u bits on the sides a–b and c–d and of v bits on the sides b–c and a–d, carrying the indices of its tables, and by the factor of the four table entries in the weight. The potentials satisfy p(a, b) + p(c, d) < p(a, c) + p(b, d) and p(b, c) + p(a, d) < p(a, c) + p(b, d), the differences being 2(c − b)(N − d + a) and 2(b − a)(d − c), so the energy drops by at least u + v + (k − u − v) = k.
6. (f) At a legal value of the legs every state with a nonzero product of weights has legal pairs on the legs; otherwise every state has a factor 0.

Route detail: an outline of the library's steps; the steps are theorems of the modules named in the locator.

**Checks.**

- *The energy drop.* With N = 5 and the sites 0 < 1 < 2 < 3, the potentials (b − a)(5 − b + a) are 6 on the diagonals 0–2 and 1–3, 4 on the sides 0–1, 1–2 and 2–3, and 6 on the side 0–3. The differences 12 − 8 = 4 = 2(c − b)(N − d + a) and 12 − 10 = 2 = 2(b − a)(d − c) agree with step 5 of the route, and a term of widths (1, 1) at k = 3 replaces the contribution 3·12 = 36 of the diagonals by 1·8 + 1·10 = 18, a drop of 18 ≥ 3.
- *Thinness budget.* At N = 4 and k = ⌊w/17⌋ the cut bound is 64w + 16⌊w/17⌋ ≤ 65w, and 3·100w + 2w = 302w ≤ 1000w.
- *Masks.* A rule small at width 3, with numbers below 8, may carry the pair (5, 1) on a leg. Masking at width 2 gives that state weight 0, as 5 ≥ 2², keeps the rule small at width 3, and makes the partition function 0 at every value of the legs with the pair (5, 1) on that leg.
- *The empty patch.* At K = 0 the only patch has no vertices and s = 0 legs, and s ≤ 4K reads 0 ≤ 0. (a) then asks for a polygon with 4K = 0 sites, small with constant 0: at most 2^0 = 1 state and weights of absolute value at most 1. The route gives one internal state, the empty family of vertex states, of weight 1, the empty product, with no strands and energy 0. Its evaluation at the empty boundary value is 1, the partition function of the empty patch. A definition of polygons with N ≥ 1 only would leave this case of (a) without a polygon.

### 2.4 The inputs at m

Prove, as the inputs of 2.5, for every integer m ≥ 2, in the residue reading at m:

- (a_m) *Host diagonal.* At every scale there is a fast host F such that every soup S that is small and fast of type B has an input x with F_m(x) = 1 + S_m(x).
- (c_m) *Patch implies compression.* The patch rule at m implies the compression property at m.
- (d_m) *Phase A.* The compression property at m implies: there is T₀ such that at every scale with T ≥ T₀ every fast host F has a soup A, small and fast of type A, with F_m(x) and A_m(x) 1/4-near modulo m at every input x.
- (e_m) *Phase B.* The compression property at m implies: there is T₀ such that at every scale with T ≥ T₀ every soup A that is small and fast of type A has a soup B, small and fast of type B, with A_m(x) and B_m(x) 1/4-near modulo m at every input x.

Locator: OAI26lib, the declarations Host.stepFlavor, PatchImpliesCompression.stepFlavor, CompressionImpliesPhaseA.stepFlavor and Recut.stepFlavor at the flavour residue m, as applied in FF/NoPatch.lean (no_patch); the statements are D/Host.lean (HostDiagonal), D/GrammarSpec.lean (PatchImpliesCompression), D/Final.lean (PhaseA, CompressionImpliesPhaseA) and D/SoupFast.lean (PhaseB). The definitions of D take the flavour as a parameter, so each input is stated once for both readings, and ArithmeticTensorPricesPartII §8.1 reads its inputs (a), (c), (d) and (e) at the flavour dyadic. The input (b) there, from the crossing rule to the patch rule, has no counterpart here; 3.2 takes its place.

*Needs:* 2.1, 2.2; ArithmeticTensorPricesPartII §8.1.

Route outline, the library's steps: (a_m) is Host.stepFlavor (D/HostSimulate.lean) and uses no statement of 2.2. (c_m) is PatchImpliesCompression.stepFlavor (D/GrammarStep.lean), from 2.2(a), (b), (d) and (e). (d_m) is CompressionImpliesPhaseA.stepFlavor (D/PhaseA.lean), from 2.2(b) and (g). (e_m) is Recut.stepFlavor (D/PhaseBOutput.lean) and uses no statement of 2.2. Within 2.2, (d) rests on (c) and (g) on (f). FF/NoPatch.lean (no_patch) assembles the steps in this way.

Route detail: an outline; (a_m)–(e_m) are reduced here to the statements of 2.2, and the reductions are the library's theorems named above.

### 2.5 The patch rule fails at every m

Prove: for every integer m ≥ 2 the patch rule at m fails. Locator: OAI26lib, FF/NoPatch.lean (no_patch) and D/Final.lean (diagonal_impossible).

*Needs:* 2.1, 2.4; ArithmeticTensorPricesPartII §8.1.

Route:

1. Suppose the patch rule at m holds. By (c_m) the compression property at m holds.
2. *Two phases.* Scales with arbitrarily large T exist (ArithmeticTensorPricesPartII §8.1, step 2 of its route). Take one with T beyond the thresholds of (d_m) and (e_m), and the host F of (a_m) there. By (d_m) some soup A, small and fast of type A, has F_m(x) and A_m(x) 1/4-near modulo m, and by (e_m) some soup B, small and fast of type B, has A_m(x) and B_m(x) 1/4-near modulo m, at every input. By the API of 2.1, F_m(x) and B_m(x) are 1/2-near modulo m at every input.
3. *Diagonal.* By (a_m) some input x has F_m(x) = 1 + B_m(x). Then abs(1 − m·z) ≤ 1/2 for an integer z. But abs(1 − m·z) ≥ 1 for every integer z when m ≥ 2: it is 1 at z = 0 and at least m·abs(z) − 1 ≥ 1 otherwise.

Route detail: the assembly from (a_m)–(e_m) is written here in full.

**Checks.**

- *m ≥ 2 is needed in the last step.* At m = 1 the integer z = 1 gives abs(1 − 1·1) = 0 ≤ 1/2, and the argument proves nothing.
- *Budgets.* 1/4 + 1/4 = 1/2 < 1, so two nearnesses leave room for the final contradiction at every m ≥ 2; at m = 2 and z = 1 the value abs(1 − 2) = 1 exceeds 1/2.

### Examples

Host values with weighted pins; congruences of integer values modulo 3; total areas at one vertex with two loops; the empty map; the separator constants at a = 0 and at the mesoscopic scale; potentials at a spot with N = 5; masks at width 2; the empty patch; the final inequality abs(1 − m·z) ≥ 1.

### Dependencies

2.1 uses ArithmeticTensorPricesPartII §8.1. 2.2 uses ArithmeticTensorPricesPartII §8.1. 2.3 uses ArithmeticTensorPrices §5.1 and ArithmeticTensorPricesPartII §8.1. 2.4 uses 2.1, 2.2 and ArithmeticTensorPricesPartII §8.1. 2.5 uses 2.1, 2.4 and ArithmeticTensorPricesPartII §8.1.

## Layer 3: Exact resolutions of the crossing modulo an integer

### 3.1 Exact resolutions, prime factors and cheap resolutions over 𝔽_p

Define: for an integer m ≥ 1, the crossing has an exact resolution modulo m when for every integer D ≥ 1 and all large w there are at most 2^⌊w/D⌋ square terms of load at most w (contractions of four tables, ArithmeticTensorPrices §5.1) whose tables are integral and bounded by 2^w in absolute value, and whose sum is congruent to X_w modulo m at every coordinate. Lean: `HasExactResolutionMod`, for natural m, with the tensors `crossingTensor` and `squareTensor` over ℤ and the congruence read in `ZMod m`; at m = 0, outside the definition here, `ZMod 0` is ℤ and the condition asks for an equality over ℤ. Prove:

- (a) For m ≥ 1 and every divisor m′ ≥ 1 of m, an exact resolution modulo m is an exact resolution modulo m′.
- (b) For a prime p, the crossing has an exact resolution modulo p if and only if it has cheap resolutions over 𝔽_p (SpectralPointsOfPlacedTensors §9.2; `HasCheapResolutions`).
- (c) The bound 2^w on the tables is no restriction modulo m: for 2^w ≥ m every family of square terms with integral tables is congruent modulo m, term by term, to one with tables in {0, …, m − 1}.

Locator: OAI26lib, FF/Exact.lean (Resolution), which takes the square terms with tables bounded by 2^w and ignores their exponents.

*Needs:* ArithmeticTensorPrices §5.1; SpectralPointsOfPlacedTensors §§9.1 and 9.2.

Route: (a) reduce the congruence modulo m′. (c) A contraction of four tables modulo m depends only on the tables modulo m. (b) A square term over any commutative ring is a restriction of Y₁^⊗u ⊗ Y₂^⊗v by its four tables, and conversely (SpectralPointsOfPlacedTensors §9.1, ArithmeticTensorPrices §5.1). Given an exact resolution modulo p, reduce the tables modulo p: X_w over 𝔽_p becomes a sum of at most 2^⌊w/D⌋ ≤ 2^(w/D) square terms over 𝔽_p of load at most w. Given cheap resolutions over 𝔽_p and D ≥ 1, take them at 2D: for all large w, X_w over 𝔽_p is a sum of at most 2^(w/(2D)) square terms, and 2^(w/(2D)) ≤ 2^⌊w/D⌋ for w ≥ 2D. Lift each table entrywise to {0, …, p − 1}, which is bounded by 2^w once 2^w ≥ p; the integral sum is congruent to X_w modulo p.

Route detail: in full.

**Checks.**

- *The case D = 1.* The exact resolution of SpectralPointsOfPlacedTensors §9.1 writes X_w as a sum of 2^w = 2^⌊w/1⌋ square terms of load w with tables of entries 0 and ±1, so the clause D = 1 holds for every m.
- *Degenerate modulus.* Every congruence modulo 1 holds, so the empty family is an exact resolution modulo 1; the statements of 3.3 need m ≥ 2.
- *Lifting.* Over 𝔽₃ a table entry −1 lifts to 2, which is at most 2^w for w ≥ 1; modulo 6 an exact resolution is one modulo 2 and one modulo 3.
- *The floor.* At w = 7 and D = 2 the bound is 2^⌊7/2⌋ = 8 terms, against 2^(7/2) ≈ 11.31 for the real exponent of cheap resolutions; for w ≥ 2D the cheap count at 2D, 2^(w/(2D)), stays below the floor: at w = 7, D = 2 it is 2^(7/4) ≈ 3.36 ≤ 8.

### 3.2 An exact resolution gives the patch rule

Prove: for an integer m ≥ 2, if the crossing has an exact resolution modulo m, the patch rule at m (2.1) holds, with M = 1. Locator: OAI26lib, FF/Exact.lean (Expanded, of_thin, of_spot, depth_lemma, straighten and the proof of impossible).

*Needs:* 2.1, 2.3, 3.1; ArithmeticTensorPricesPartII §8.1; SpectralPointsOfPlacedTensors §9.1.

Route. Fix K, and put N = 4K, J = N² + 1 and, at a width w, k = ⌊w/J⌋, so that N²·k ≤ w and k ≤ w. A polygon with N sites, width w and s terminals is expanded at d when its evaluation is congruent modulo m, at every boundary value, to the sum of the values of at most 2^d pieces with s legs, exponent 0 and rules small at width 1000w (2.3).

1. *The initial polygon.* A patch with at most K vertices, rules small at width w and s > 0 distinct legs has s ≤ N and a polygon with N sites, small with constant K, whose evaluation is its partition function at the legs (2.3(a)).
2. *Recursion.* Claim, by induction on h ≥ 0: for all C ≥ 0 and D ≥ 1, for all large w, every polygon with N sites, width w and 0 < s ≤ N terminals, small with constant C and of energy below h·k, is expanded at ⌊w/D⌋. At h = 0 there is no such polygon. For h + 1, take w so large that the claim at h holds with C + 8 and 2D, that k is beyond the threshold of the exact resolution modulo m with denominator 2D, that (2C + 100)w + 2 ≤ 2^(35w) and that m ≤ 2^⌊w/D⌋. If no two strands fat at width k cross, 2.3(c) and (d) expand the polygon at ⌊w/D⌋. Otherwise 2.3(e) gives a spot. The exact resolution at width k with denominator 2D gives at most 2^⌊k/(2D)⌋ square terms t_i of load at most k, with integral tables bounded by 2^k, such that Σ_i t_i(ℓ_a, ℓ_b, ℓ_c, ℓ_d) is congruent to [ℓ_a = ℓ_c and ℓ_b = ℓ_d] modulo m, as the crossing X_k is the product of the wires 1–3 and 2–4 (SpectralPointsOfPlacedTensors §9.1). So the evaluation is congruent modulo m to the sum of the evaluations of the children of the t_i (2.3(e) with B = 1). Each child is small with constant C + 8 and has energy below h·k, so it is expanded at ⌊w/(2D)⌋. The children are expanded by the same step with 2D in place of D, so the denominator doubles at each level of the recursion (2D, 4D, 8D, …); at one step the count is at most 2^(⌊k/(2D)⌋ + ⌊w/(2D)⌋) ≤ 2^⌊w/D⌋, as k ≤ w.
3. *Straightening.* By 2.3(b) the polygon of step 1 has energy at most 32·N⁴·w, and w ≤ 2J·k once w ≥ J; so its energy is below (64·J·N⁴ + 1)·k, and the claim at that h, with C = K and D = 1, expands it at w: at most 2^w ≤ 2^(2w) pieces.
4. *Masks.* Mask each piece along its legs at width w (2.3(f)). The masked pieces are connected disk patches with at most 3s vertices and the legs in order on the boundary, with exponent 0 and rules small at width 1000w ≤ 1000(K + 1)w; for L, H > 2 the exponent 0 lies in [−Lw, (H + 1)w] and in the window ((−L + 1)w, Hw). At a value of the legs whose pairs are all below 2^w their sum is the expansion, congruent to the partition function of the patch; at any other value both are 0, the rules of the patch being small at width w (2.3(f)). This is the patch rule at m with M = 1.

Route detail: in full, given 2.3.

**Checks.**

- *Only congruences are used.* Step 2 needs only that every residue modulo m is a sum of at most m digits in {0, 1}, for instance 4 ≡ 1 + 1 + 1 + 1 modulo 5; it never compares real sizes, which is why no error term of the two-error rule appears.
- *The count at one step.* At K = 1 (N = 4, J = 17), w = 1000 and D = 3: k = ⌊1000/17⌋ = 58, and ⌊58/6⌋ + ⌊1000/6⌋ = 9 + 166 = 175 ≤ 333 = ⌊1000/3⌋.
- *The depth.* At K = 1: N = 4, J = 17, and the recursion has depth 64·17·256 + 1 = 278529; at w = 17 the energy bound 32·256·17 = 139264 is below 278529·⌊17/17⌋ = 278529.

### 3.3 No exact resolution modulo any m ≥ 2

Prove: for every integer m ≥ 2 the crossing has no exact resolution modulo m. In particular, for every prime p the crossing has no cheap resolutions over 𝔽_p. Locator: OAI26lib, FF/Exact.lean (impossible, for every m ≥ 2). Lean: `not_hasExactResolutionMod`; the statement over 𝔽_p is `not_hasCheapResolutions` (6.4(f)) at `ZMod p`.

*Needs:* 2.5, 3.1, 3.2.

Route: an exact resolution modulo m would give the patch rule at m by 3.2, against 2.5. The statement over 𝔽_p is 3.1(b) at m = p.

Second route, through the statements of ArithmeticTensorPricesPartII. Let m ≥ 2 have the prime factor p. By 3.1(a) and (b) an exact resolution modulo m gives cheap resolutions over 𝔽_p. ArithmeticTensorPricesPartII §9.2(b) at K = ℚ gives a geometric price over ℚ with the product formula at the identity of ℚ; ArithmeticTensorPricesPartII §2.3(b), along the surjection ℤ → 𝔽_p, gives a geometric price over 𝔽_p; and ArithmeticTensorPrices §9.3(d) excludes cheap resolutions over 𝔽_p.

Route detail: in full, given 2.5, 3.1 and 3.2; the second route is in full given the cited sections.

**Checks.**

- *The failure needs D ≥ 2.* By the first Check of 3.1 the clause D = 1 holds for every m, so the statement is that for some D ≥ 2 the clause fails for infinitely many w.

### Examples

The binor resolution with 2^w terms; resolutions modulo 6 reduced modulo 2 and 3; digits modulo 5.

### Dependencies

3.1 uses ArithmeticTensorPrices §5.1 and SpectralPointsOfPlacedTensors §§9.1 and 9.2. 3.2 uses 2.1, 2.3, 3.1, ArithmeticTensorPricesPartII §8.1 and SpectralPointsOfPlacedTensors §9.1. 3.3 uses 2.5, 3.1 and 3.2; its second route uses 3.1, ArithmeticTensorPricesPartII §§2.3 and 9.2, and ArithmeticTensorPrices §9.3.

## Layer 4: Planar dual-test prices in positive characteristic

### 4.1 Non-tree dual-test prices and cheap resolutions

Prove: let K be a field and 1, 2, 3, 4 four sites.

- (a) If some dual-test price on the four sites over K has a wire pseudometric that is not tree-like, the crossing has no cheap resolutions over K.
- (b) If K is not a number field and the crossing has no cheap resolutions over K, some dual-test price on the four sites over K has a wire pseudometric that is non-tree at the crossing pairing.

Locator: OAI26lib, FF/NonTree.lean (buy, non_tree), for (b) over 𝔽_p.

*Needs:* 1.1, 1.2; ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§4.2, 4.3, 9.1 and 9.2.

Route:

1. (a) By 1.2 the dual-test price p is a price on the four sites with scale w_p of all four sites, which is at least the largest distance (SpectralPointsOfPlacedTensors §4.3) and so positive, as a pseudometric that is not tree-like is not zero. By SpectralPointsOfPlacedTensors §4.2, p = w_p·log₂ F on nonzero tensors for a spectral point F, whose wire pseudometric d_p/w_p is not tree-like. SpectralPointsOfPlacedTensors §9.2, with its relabelling of the parties, excludes cheap resolutions.
2. (b) Suppose no dual-test price on the four sites over K is non-tree at the crossing pairing, so that every one has p(E_13(2) ⊗ E_24(2)) = d_p(1, 3) + d_p(2, 4) ≤ max(p(Y₁), p(Y₂)), by additivity. By separation (ArithmeticTensorPricesPartII §8.4(b)), {E_13(2) ⊗ E_24(2)} is asymptotically below the finite live set {Y₁, Y₂}; read at the identity map with m = 1 and the unit spectator, the crossing is asymptotically spanned by {Y₁, Y₂}.
3. By 1.1, for every ε > 0 and all large n, X_n = (E_13(2) ⊗ E_24(2))^⊗n is a K-linear combination of at most 2^(εn) words of length n. Each word is a restriction of a product of n factors Y₁ or Y₂, so it and its scalar multiples are square terms of load n (SpectralPointsOfPlacedTensors §9.1). Taking ε = 1/D for each D gives cheap resolutions over K, against the hypothesis.

Route detail: in full.

**Checks.**

- *Tree-like prices exist.* The cut pseudometric of the second Check of 1.3 comes from a dual-test price over 𝔽_p and is tree-like, so (b) asserts the existence of a different price, not a property of all of them.
- *The crossing pairing.* For the Euclidean square of the Conventions the crossing pairing gives 2√2 ≈ 2.828 against 2 and 2, the form of the violation that (b) produces.

### 4.2 From four sites to the plane

Prove: let K be a field. If some dual-test price over K on a finite set of sites has a wire pseudometric that violates the four-point condition, some dual-test price on ℝ² over K has Euclidean wires. Conversely, a dual-test price on ℝ² with Euclidean wires, pulled back to the corners of a unit square, is non-tree at the crossing pairing. Locator: OAI26lib, FF/Existence.lean (the instance of Existence, through Geometry and plane) and lean/OAI/NumberTheory/Transcendence/Schanuel/Cube/Geodesic.lean (plane); ArithmeticTensorPricesPartII §8.4(d), step 5 of its route, does the same over ℚ.

*Needs:* 1.2; ArithmeticTensorPricesPartII §§6.1, 6.2 and 8.4; Mathlib `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`.

Route:

1. *A class of pseudometrics.* Let 𝒞_K be the class of the wire pseudometrics of dual-test prices over K on nonempty finite sets of sites. It is closed in each ℝ^(I×I): if d_j → d, the prices lie in the compact set of dual-test prices with wire pseudometric at most the bound sup_j d_j (ArithmeticTensorPricesPartII §8.4(c)), and a limit point has wire pseudometric d, evaluations being continuous. It is stable under pull-backs along maps of finite sets and under positive multiples (1.2, API). It allows insertion of a point at every fraction t of a segment: ArithmeticTensorPricesPartII §8.4(c), with the inclusion of I in I ⊔ {∗} and its two left inverses sending ∗ to a and to b, gives d(a, ∗) ≤ t·d(a, b) and d(∗, b) ≤ (1 − t)·d(a, b), and the triangle inequality makes both equalities. Its members satisfy the two laws of ArithmeticTensorPricesPartII §6.1, by ArithmeticTensorPricesPartII §8.4(a).
2. *Finite planar sets.* By hypothesis some member violates the four-point condition, so ArithmeticTensorPricesPartII §6.2(a) puts every finite subset of ℝ² with the Euclidean distance in 𝒞_K: each finite S ⊂ ℝ² carries a dual-test price over K with Euclidean wires on S.
3. *The plane.* Fix o ∈ ℝ² and put D(x, y) = ‖x − o‖ + ‖x − y‖ + ‖y − o‖. For a finite S ∋ o, pull the price of step 2 back along a map r of ℝ² onto S sending each point to a nearest point of S; this is a dual-test price on ℝ² (1.2, API) with wire pseudometric ‖r(x) − r(y)‖ ≤ D(x, y), Euclidean on S. The sets of dual-test prices on ℝ² over K with wire pseudometric at most D and Euclidean on S are closed, nonempty, contained in a compact set (ArithmeticTensorPricesPartII §8.4(c)), and directed, the set for S ∪ S′ lying in those for S and for S′. Their intersection is nonempty (Mathlib `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`), and a member has Euclidean wires.
4. *Converse.* On the corners of a unit square the Euclidean distance is non-tree at the crossing pairing (Conventions), and pulling back keeps the wire values.

Route detail: in full.

**Checks.**

- *Three sites never suffice.* Every pseudometric on three points is a tripod metric (SpectralPointsOfPlacedTensors §9.3), so a violation of the four-point condition needs four sites, as the hypothesis has.
- *The bound D.* For o = (0, 0), S = {o, (1, 0)}, x = (2, 0) and y = (0, 3), the nearest points are r(x) = (1, 0) and r(y) = o, so ‖r(x) − r(y)‖ = 1, below D(x, y) = 2 + √13 + 3 ≈ 8.606.

### 4.3 Planar dual-test prices in characteristic p

Prove: let p be a prime and K a field of characteristic p. Some dual-test price on ℝ² over K has Euclidean wires. Locator: OAI26lib, FF/Spec.lean (the class Existence), FF/Existence.lean (its instance) and FF/NonTree.lean (non_tree); the library's consumer is lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Rectangles/Shear.lean (shear_hard).

*Needs:* 3.3, 4.1, 4.2; ArithmeticTensorPricesPartII §8.4; Mathlib `ZMod.castHom`.

Route:

1. The crossing has no cheap resolutions over 𝔽_p (3.3), and 𝔽_p is not a number field, so 4.1(b) gives a dual-test price on four sites over 𝔽_p that is non-tree at the crossing pairing.
2. 4.2 over 𝔽_p gives a dual-test price on ℝ² over 𝔽_p with Euclidean wires.
3. Change the field along the embedding 𝔽_p → K (Mathlib `ZMod.castHom`) by ArithmeticTensorPricesPartII §8.4(c). The wires E_ab(2) have entries 0 and 1, so they are the images of the wires over 𝔽_p, and the wire pseudometric is unchanged.

The input of step 1 holds through either route of 3.3, so the statement holds through the inputs of 2.4 or through those of ArithmeticTensorPricesPartII §8.1 (Conventions, "Two routes").

Route detail: in full, given 3.3.

**Checks.**

- *Infinite fields of characteristic p.* The statement covers 𝔽₂(t), which is infinite; the route reaches it from 𝔽₂ by step 3 and never asks whether the field is finite.
- *Why not characteristic 0 by this route.* Step 1 uses 4.1(b), which needs a field that is not a number field, and over ℚ a dual test is weaker than a span (1.1, first Check). The characteristic-0 statement is ArithmeticTensorPricesPartII §8.4(d), by its robust bound.

### Examples

The Euclidean square on four sites; cut pseudometrics; nearest-point maps onto finite planar sets; 𝔽₂(t).

### Dependencies

4.1 uses 1.1, 1.2, ArithmeticTensorPricesPartII §8.4 and SpectralPointsOfPlacedTensors §§4.2, 4.3, 9.1 and 9.2. 4.2 uses 1.2, ArithmeticTensorPricesPartII §§6.1, 6.2 and 8.4 and Mathlib's intersection of directed compact sets. 4.3 uses 3.3, 4.1, 4.2, ArithmeticTensorPricesPartII §8.4 and Mathlib's embedding of 𝔽_p.

## Layer 5: Convexity, the shared bit and geometric prices from dual-test prices

### 5.1 Joint convexity

Prove: let K be a field, H a price system on a pseudometric space (X, d) over K, T a placed tensor with legs I, t ∈ [0, 1], and x, y, z : I → X placements with d(x_i, z_i) = t·d(x_i, y_i) and d(z_i, y_i) = (1 − t)·d(x_i, y_i) for every leg i of dimension at least 2. Then H(T; z) ≤ (1 − t)·H(T; x) + t·H(T; y). In particular, for a dual-test price p on X over K and maps a, b, c of a finite set of sites into X such that every c(i) lies at fraction t between a(i) and b(i) for d_p, p(c_*x) ≤ (1 − t)·p(a_*x) + t·p(b_*x) for every object x. Locator: OAI26, Proposition 3.3 (p. 14), with one endpoint choice for all the legs, and Corollary 3.4 (p. 15), for the spectral spaces of its Section 2.2; compared only, as the statement here is for price systems on any pseudometric space, with the route written here.

*Needs:* 1.2; ArithmeticTensorPrices §9.4; ArithmeticTensorPricesPartII §1.1.

Route: for T = 0 both sides vanish. Otherwise, by ArithmeticTensorPrices §9.4, H with the value −∞ at zero tensors is a local price for the trivial absolute value of K, which is nonarchimedean, at the width function δ, whose values on pairs are δ({a, b}) = d(a, b), the case a = b included since δ({a}) = 0. The hypothesis is that of ArithmeticTensorPricesPartII §1.1 for this width function, which gives the inequality. For a dual-test price apply this to its price system (1.2), with x placed by a, b and c.

Route detail: in full, given ArithmeticTensorPrices §9.4 and ArithmeticTensorPricesPartII §1.1.

**Checks.**

- *A wire in the plane.* With Euclidean wires, ends (0, 0), (2, 0) and (0, 0), (0, 2) and t = 1/2, the middle placement has ends (0, 0) and (1, 1), and the inequality reads √2 ≈ 1.414 ≤ (2 + 2)/2 = 2.
- *Degenerate.* At t = 0 the hypothesis forces d(x_i, z_i) = 0, and both sides are H(T; x), since legs move at no cost between points at distance 0 (SpectralPointsOfPlacedTensors §5.1).

### 5.2 The shared-bit price on convex sets

Prove: let E be a real inner product space and C ⊆ E convex, and let H be a price system over a field K on C with the distance of E. Then its shared-bit price is δ(S) = V₁(S) for every finite nonempty S ⊆ C. In particular, for a dual-test price p on C over K with d_p(a, b) = ‖a − b‖, w_p(S) = V₁(S) for every finite nonempty S ⊆ C. Locator: OAI26, Theorem 5.3 (p. 25), for a Euclidean space ℝ^D embedded isometrically in a spectral space, with its mean width W, which is V₁; compared only, as the statement here is for price systems on convex subsets of any real inner product space, with the route written here. Lean: `PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume`, for a price system on the subtype C.

*Needs:* 1.2, 5.1; SpectralPointsOfPlacedTensors §§1.1, 1.2, 7.2–7.4, 8.1 and 8.3.

Route: by SpectralPointsOfPlacedTensors §8.3, read with its consequence through §§7.2–7.4, it suffices that δ is jointly convex: δ({(1 − t)p_k + t·p′_k}) ≤ (1 − t)·δ({p_k}) + t·δ({p′_k}) for a nonempty finite family of pairs in C × C and t ∈ [0, 1]. Place the label Δ(2) with one leg for each member k of the family at p_k, at p′_k and at (1 − t)p_k + t·p′_k, which lies in C. In a real inner product space the third point is at fraction t between the first two, so 5.1 applies. At a site carrying r legs of the label, the grouped tensor has dimension 2^r and is supported on the indices (j, …, j); the 0/1 maps sending e_(j,…,j) to e_j and the other basis vectors to 0, and e_j to e_(j,…,j), are mutual restrictions with the label of dimension 2 at that site. So the label grouped on its set of sites is ≈ the label on that set (SpectralPointsOfPlacedTensors §§1.1 and 1.2), and the three values are the shared-bit prices of the three sets. For a dual-test price, w_p is the shared-bit price of its price system (1.2).

Route detail: in full.

**Checks.**

- *Values.* The unit square has δ = 2, half its perimeter, and the equilateral triangle of side 1 has δ = 3/2. For a price system on ℝ³ with the Euclidean distance the vertices of a regular tetrahedron of side 1 have δ = 6·(π − arccos(1/3))/(2π) ≈ 1.8245 (SpectralPointsOfPlacedTensors §8.1, Checks).
- *Joint convexity is what excludes trees.* On the vertices of an equilateral triangle of side 1 and its centre, the length of the spanned subtree of the star with legs 1/2, 1/2, 1/2 and 1/√3 − 1/2 satisfies the four other laws of SpectralPointsOfPlacedTensors §8.3 and gives 1 + 1/√3 ≈ 1.577 on all four points, where V₁ = 3/2; by this section it is not the restriction to these four points of the shared-bit price of any price system on the closed triangle with the Euclidean distance.
- *Two legs at one site.* For r = 2 the grouped label at a site has dimension 4 and support on the indices (0, 0) and (1, 1); the maps e_(0,0) ↦ e₀, e_(1,1) ↦ e₁, e_(0,1), e_(1,0) ↦ 0 and back recover the label of dimension 2.

### 5.3 Minimal dual-test prices are homogeneous

Prove: let K be a field, E a real normed space, and P the set of dual-test prices on E over K whose wire pseudometric is d_p(a, b) = ‖a − b‖, with the product topology.

- (a) P is compact, and if it is nonempty it has a pointwise minimal element.
- (b) Every p ∈ P satisfies p((δ_a)_*x) ≤ a·p(x) for every object x and every a ∈ (0, 1], where δ_a is the dilation u ↦ a·u of E.
- (c) Every pointwise minimal element of P is positively homogeneous: p((δ_a)_*x) = a·p(x) for every object x and every a > 0. It is convex in the placement by 5.1.

*Needs:* 1.2, 5.1; ArithmeticTensorPricesPartII §8.4; Mathlib `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`, `zorn_ge₀`.

Route:

1. (a) P is closed in the compact set of dual-test prices with wire pseudometric at most ‖a − b‖ (ArithmeticTensorPricesPartII §8.4(c)), the conditions d_p(a, b) = ‖a − b‖ being closed. Let P be nonempty. Every chain in P has a lower bound in P: the empty chain is bounded by any member of P; for a nonempty chain the sets {q ∈ P : q ≤ c}, c in the chain, are closed in the compact set P, nonempty and directed, so they have a common point (Mathlib `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed`, which asks for a nonempty family). Zorn's lemma for lower bounds (Mathlib `zorn_ge₀`) gives a minimal element.
2. (b) Put a(i) = u_i, b(i) = 0 and c(i) = a·u_i for the sites u_i of x. Then ‖u_i − a·u_i‖ = (1 − a)·‖u_i − 0‖ and ‖a·u_i − 0‖ = a·‖u_i − 0‖, so c(i) lies at fraction 1 − a between a(i) and b(i), and 5.1 gives p((δ_a)_*x) ≤ a·p(x) + (1 − a)·p(x placed at 0). The last price is 0, as all legs then lie at one site (ArithmeticTensorPricesPartII §8.4(a)).
3. (c) For a > 0, the function D_a q(x) = a⁻¹·q((δ_a)_*x) is a dual-test price (1.2, API) with wire pseudometric a⁻¹·‖a·u − a·v‖ = ‖u − v‖, so D_a maps P to P, with inverse D_(1/a). For a minimal p and a ≤ 1, (b) gives D_a p ≤ p, hence D_a p = p. For a > 1 apply this to 1/a.

Route detail: in full.

**Checks.**

- *Homogeneity on a label.* For a member with w_p = V₁ (5.2, in the plane), the label Δ(2) at the corners (0, 0), (1, 0), (0, 1) costs (1 + 1 + √2)/2 ≈ 1.707, and at the corners dilated by a = 1/2 it costs ≈ 0.854 = (1/2)·1.707.
- *Degenerate.* D_1 is the identity, and on a wire D_a q gives a⁻¹·‖a·u − a·v‖ = ‖u − v‖, the value it must have in P.

### 5.4 Geometric prices from planar dual-test prices

Prove: let K be a field and p a dual-test price on ℝ² over K with Euclidean wires, and let F be p on nonzero objects and −∞ at zero objects.

- (a) F is a local price for the trivial absolute value of K on ℝ² at the width function V₁.
- (b) If p is pointwise minimal among the dual-test prices on ℝ² over K with Euclidean wires, F is a geometric price over K (ArithmeticTensorPrices §8.5).

Hence, if some dual-test price on ℝ² over K has Euclidean wires, a geometric price over K exists. ArithmeticTensorPricesPartII §9.0(a) reaches geometric prices over ℂ through profiles instead.

*Needs:* 1.4, 5.2, 5.3; ArithmeticTensorPrices §8.5.

Route: (a) By 1.4, F is a local price at the width w_p, and w_p = V₁ on nonempty finite subsets of ℝ² by 5.2; both vanish on the empty set. (b) By 5.3(c) a minimal p is positively homogeneous under dilations, so F is. A minimal p exists by 5.3(a).

Route detail: in full.

**Checks.**

- *Values.* F(E_ab(q)) = ‖a − b‖·log₂ q, the label Δ(q) at the corners of a unit square has F = 2·log₂ q, and dilating the placement by 3 triples both.
- *Width 0 is excluded.* The entry size is a local price only at width 0 (ArithmeticTensorPrices §8.4, Checks), while V₁ of two distinct points is their distance; so the F of (a) is never the entry size.

### Examples

Wires and labels in the plane under dilations; the unit square, the equilateral triangle and the regular tetrahedron; the star tree on a triangle and its centre.

### Dependencies

5.1 uses 1.2, ArithmeticTensorPrices §9.4 and ArithmeticTensorPricesPartII §1.1. 5.2 uses 1.2, 5.1 and SpectralPointsOfPlacedTensors §§1.1, 1.2, 7.2–7.4, 8.1 and 8.3. 5.3 uses 1.2, 5.1, ArithmeticTensorPricesPartII §8.4 and Mathlib's compactness and Zorn's lemma. 5.4 uses 1.4, 5.2, 5.3 and ArithmeticTensorPrices §8.5.

## Layer 6: The planar forms

### 6.1 The five forms and their equivalence

Define, for a prime p:

- (P)_p: there is a geometric price over 𝔽̄_p (ArithmeticTensorPrices §8.5);
- (P′)_p: for every finite S ⊂ ℝ² with at least two points there are a spectral point F on S over 𝔽̄_p and a real a > 0 with a·log₂ F(E_xy(2)) = ‖x − y‖ for all x ≠ y in S;
- (P_L)_p: for every field K of characteristic p, some dual-test price on ℝ² over K has Euclidean wires;
- (S)_p: for some field K of characteristic p, some price system on ℝ² over K has Euclidean wires;
- (N)_p: the crossing has no cheap resolutions over 𝔽_p.

Prove: for every prime p the five forms are equivalent. The implications use none of the inputs of 2.4 or of ArithmeticTensorPricesPartII §8.1. Locator: OAI26TCD, Definition 2.18 and Theorem 2.20 (p. 15), for the form (P′)_p, where a is the scale of the spectral functional, and OAI26lib, FF/Spec.lean (the class Existence), for (P_L)_p.

*Needs:* 1.2, 4.1, 4.2, 5.4; ArithmeticTensorPrices §§8.5 and 9.3; ArithmeticTensorPricesPartII §8.4; SpectralPointsOfPlacedTensors §§4.2, 4.3, 5.1, 5.2 and 9.2; AsymptoticSpectra §3.1; Mathlib `AlgebraicClosure`, `ZMod.castHom`.

Route: the cycle (P)_p ⇒ (S)_p ⇒ (N)_p ⇒ (P_L)_p ⇒ (P)_p, and (P_L)_p ⇒ (P′)_p ⇒ (N)_p.

1. (P)_p ⇒ (S)_p. ArithmeticTensorPrices §9.3(b)–(c) turns a geometric price over 𝔽̄_p into a price system on ℝ² over 𝔽̄_p with Euclidean wires.
2. (S)_p ⇒ (N)_p. On the corners of a unit square the price system is a finite model δ·log₂ Φ (SpectralPointsOfPlacedTensors §5.2) with δ ≥ √2, the diameter (SpectralPointsOfPlacedTensors §4.3), and Φ has wire pseudometric ‖·‖/δ, non-tree at the crossing pairing. SpectralPointsOfPlacedTensors §9.2 excludes cheap resolutions over K. Cheap resolutions over 𝔽_p would be cheap resolutions over K ⊇ 𝔽_p, as restrictions over 𝔽_p are restrictions over K.
3. (N)_p ⇒ (P_L)_p. This is the route of 4.3 from its step 1: 4.1(b) and 4.2 over 𝔽_p, then the change of field of ArithmeticTensorPricesPartII §8.4(c).
4. (P_L)_p ⇒ (P)_p. 5.4 over 𝔽̄_p.
5. (P_L)_p ⇒ (P′)_p. For a dual-test price on ℝ² over 𝔽̄_p with Euclidean wires and S as stated, 1.2 gives a price on S of scale w_p(S) ≥ diam S > 0, and SpectralPointsOfPlacedTensors §4.2 writes it as w_p(S)·log₂ F for a spectral point F on S (AsymptoticSpectra §3.1); take a = w_p(S).
6. (P′)_p ⇒ (N)_p. At the corners of a unit square, a·log₂ F has the Euclidean wires, so F is non-tree at the crossing pairing; SpectralPointsOfPlacedTensors §9.2 over 𝔽̄_p and the last sentence of step 2 give (N)_p.

Route detail: in full.

**Checks.**

- *Two points.* For S = {x, y} at distance ℓ, matrix rank is the only spectral point (SpectralPointsOfPlacedTensors §5.1, Checks), F(E_xy(2)) = 2, and a = ℓ.
- *The scale in (P′)_p.* With a = V₁(S) = 2 on the unit square, a side gives 2·log₂ F(E(2)) = 1, so F(E(2)) = √2 ≈ 1.414, and a diagonal gives 2^(√2/2) ≈ 1.633 ≤ 2, the rank of the wire. Since 1 ≤ F(E_xy(2)) ≤ 2, every solution has a ≥ diam S.
- *Non-example for (P′)_p.* On three non-collinear points x, y, z, the flattening rank across {x} is a spectral point with wire values 2, 2 and 1 on E_xy(2), E_xz(2) and E_yz(2), so a·log₂ F takes the values a, a and 0, never three positive distances.

### 6.2 Consequences over every field of characteristic p

Prove: let p be a prime for which the forms of 6.1 hold, and K a field of characteristic p. Then:

- (a) there is a geometric price over K;
- (b) some price system on ℝ² over K has Euclidean wires and shared-bit price V₁;
- (c) every finite S ⊂ ℝ² with at least two points carries a spectral point F_S over K with V₁(S)·log₂ F_S(E_xy(2)) = ‖x − y‖ for all x ≠ y in S;
- (d) some spectral point on four parties over K has a wire pseudometric that is non-tree at the crossing pairing;
- (e) the crossing has no cheap resolutions over K.

Clauses (b), (d) and (e) are the counterparts in characteristic p of ArithmeticTensorPricesPartII §9.3(b), (a) and (c); of clause (c), ArithmeticTensorPricesPartII §9.3(b) states only the case of the corners of a unit square.

*Needs:* 5.4, 6.1; ArithmeticTensorPrices §§9.2 and 9.3; SpectralPointsOfPlacedTensors §§5.2, 8.1 and 9.2.

Route: (a) (P_L)_p gives a dual-test price on ℝ² over K with Euclidean wires, and 5.4 a geometric price over K. (b) ArithmeticTensorPrices §9.3(b)–(c). (c) ArithmeticTensorPrices §9.3(b) at the width V₁(S) ≥ diam S > 0 (SpectralPointsOfPlacedTensors §8.1), with the wire values of ArithmeticTensorPrices §9.2(b). (d) On the corners of a unit square, V₁ = 2, so the price is 2·log₂ Φ with wire pseudometric ‖·‖/2 (SpectralPointsOfPlacedTensors §5.2). (e) ArithmeticTensorPrices §9.3(d).

Route detail: in full.

**Checks.**

- *Half the Euclidean distance.* For the Φ of (d), d_Φ(1, 3) + d_Φ(2, 4) = √2 ≈ 1.414 > 1 = d_Φ(1, 2) + d_Φ(3, 4) = d_Φ(2, 3) + d_Φ(1, 4).
- *Shared-bit price.* For the corners 1, 2, 3 of the unit square, the label Δ_(1,2,3)(2) costs V₁ = (1 + 1 + √2)/2 ≈ 1.707, between the largest distance √2 and the sum 2 of the two distances from the corner 2.

### 6.3 The planar forms hold

Prove: for every prime p the five forms of 6.1 hold, and with them the statements of 6.2 over every field of characteristic p. Lean: (P′)_p is `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` (6.4(d)) at 𝔽̄_p, with a = V₁(S), which is positive as V₁(S) ≥ diam S > 0; (P)_p, (S)_p and (N)_p are the statements of 6.4 at 𝔽̄_p and 𝔽_p.

*Needs:* 4.3, 6.1.

Route: 4.3 is (P_L)_p, and 6.1 gives the other forms.

Second route, through the statements of ArithmeticTensorPricesPartII: ArithmeticTensorPricesPartII §9.2(b) at K = ℚ and ArithmeticTensorPricesPartII §2.3(b) along ℤ → 𝔽_p give a geometric price over 𝔽_p, and ArithmeticTensorPrices §9.3(b)–(c) turn it into a price system on ℝ² over 𝔽_p with Euclidean wires, which is (S)_p. This route rests on the inputs of ArithmeticTensorPricesPartII §8.1, the written one on those of 2.4 (Conventions, "Two routes").

Route detail: in full, given 4.3 and 6.1.

**Checks.**

- *The two routes meet at (N)_p.* Both routes pass through the absence of cheap resolutions over 𝔽_p: the written one proves it in 3.3, and the second one obtains it in step 2 of the route of 6.1 from (S)_p.

### 6.4 Every field

Prove: over every field K:

- (a) some dual-test price on ℝ² over K has Euclidean wires;
- (b) there is a geometric price over K;
- (c) some price system on ℝ² over K has Euclidean wires, and the shared-bit price of every such price system is V₁;
- (d) every finite S ⊂ ℝ² with at least two points carries a spectral point F_S over K with V₁(S)·log₂ F_S(E_xy(2)) = ‖x − y‖ for all x ≠ y in S;
- (e) some spectral point on four parties over K has a wire pseudometric that violates the four-point condition;
- (f) the crossing has no cheap resolutions over K.

So neither side of the criterion of SpectralPointsOfPlacedTensors §9.2 holds over any field, and the hypothesis of ArithmeticTensorPrices §9.3(d) holds over every field. Lean: `exists_isGeometricPrice` states (b), `exists_priceSystem_sharedBitPrice_eq` states (c) for one price system, with Euclidean wires and, by the second clause of (c), which is 5.2, shared-bit price V₁, `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` states (d), and `not_hasCheapResolutions` states (f).

*Needs:* 4.3, 5.2, 5.4, 6.2, 6.3; ArithmeticTensorPricesPartII §§8.4 and 9.3; ArithmeticTensorPrices §9.3; SpectralPointsOfPlacedTensors §9.2.

Route: in characteristic p, (a) is 4.3 and (b)–(f) are 6.2 by 6.3. In characteristic 0, (a) is ArithmeticTensorPricesPartII §8.4(d), and (b) follows by 5.4. Then (c)–(f) follow from (b) by ArithmeticTensorPrices §9.3(b)–(d), as in 6.2; in characteristic 0 the first clause of (c), (e) and (f) are also ArithmeticTensorPricesPartII §9.3(b)–(c). The last clause of (c) is 5.2 with C = ℝ². The two consequences are SpectralPointsOfPlacedTensors §9.2 with (f), and (b).

Route detail: in full.

**Checks.**

- *Both characteristics.* Over 𝔽₂ the clauses come from 4.3 and 6.2. Over ℚ they come through 5.4 from ArithmeticTensorPricesPartII §8.4(d). Neither route uses the other.
- *The shared-bit price is forced.* A price system on ℝ² with Euclidean wires and a shared-bit price other than V₁ on the unit square, say the diameter √2, exists over no field: 5.2 gives 2.
- *The empty set and points.* In (c), δ(∅) = 0 = V₁(∅) and δ({a}) = 0 = V₁({a}), so the equality holds on every finite set, not only on sets of at least two points.

### Examples

The unit square under the five forms; two points; three non-collinear points; ℚ and 𝔽₂.

### Dependencies

6.1 uses 1.2, 4.1, 4.2, 5.4, ArithmeticTensorPrices §§8.5 and 9.3, ArithmeticTensorPricesPartII §8.4, SpectralPointsOfPlacedTensors §§4.2, 4.3, 5.1, 5.2 and 9.2, AsymptoticSpectra §3.1 and Mathlib's algebraic closure and embedding of 𝔽_p. 6.2 uses 5.4, 6.1, ArithmeticTensorPrices §§9.2 and 9.3 and SpectralPointsOfPlacedTensors §§5.2, 8.1 and 9.2. 6.3 uses 4.3 and 6.1; its second route uses ArithmeticTensorPricesPartII §§2.3 and 9.2 and ArithmeticTensorPrices §9.3. 6.4 uses 4.3, 5.2, 5.4, 6.2, 6.3, ArithmeticTensorPricesPartII §§8.4 and 9.3, ArithmeticTensorPrices §9.3 and SpectralPointsOfPlacedTensors §9.2.

## Downstream consumers

- 6.3 provides, for every prime p, the planar input (P′)_p of DivisorClassesOnSurfacesOverFiniteFields. With 6.1, 6.2(c) at K = 𝔽̄_p gives that roadmap the passage from a geometric price over 𝔽̄_p to (P′)_p, with a = V₁(S).
- GaussianModelsFromPlanarPrices reads its tensor valuations as ln 2 times price systems; 5.1 and 5.2 give them their joint convexity and their shared bit V₁ on convex sets.
- *Roadmaps that could cite this one.* 4.3 and 6.2 complete in positive characteristic the characteristic-0 statements ArithmeticTensorPricesPartII §§8.4(d) and 9.3(b)–(c). 6.4 decides over every field the criterion of SpectralPointsOfPlacedTensors §9.2. 6.4(b) satisfies over every field the hypothesis of ArithmeticTensorPrices §9.3(d). 6.4(c) gives, over every field, a price system on ℝ² over that field with Euclidean wires, the planar hypothesis that RankTestsAndBlockApproximation, a roadmap on rank tests over function fields, keeps; 1.2 passes from a dual-test price to such a price system.

## Scope and ownership

This roadmap owns:

- dual tests outside number fields, the passage between dual-test prices, price systems and local prices (1.1–1.4), and pull-backs of dual-test prices along maps of sites (1.2, API);
- local certificates on port maps and the calculus of polygons, for both readings of the diagonal argument (2.2, 2.3), and the residue reading at every m ≥ 2, its four inputs and the failure of the patch rule at m (2.1, 2.4, 2.5);
- exact resolutions of the crossing modulo an integer, their reduction to primes and to cheap resolutions over 𝔽_p, the passage from an exact resolution to the patch rule, and their nonexistence (Layer 3);
- non-tree dual-test prices on four sites over fields that are not number fields, the passage from four sites to the plane over every field, and planar dual-test prices in positive characteristic (Layer 4);
- joint convexity of price systems and dual-test prices in the placement, the shared-bit price of price systems on convex subsets of real inner product spaces, minimal homogeneous dual-test prices on real normed spaces, and geometric prices from planar dual-test prices over every field (Layer 5);
- the planar forms in each positive characteristic and the every-field statements (Layer 6).

Stated elsewhere and used here, not restated:

- ArithmeticTensorPricesPartII: joint convexity of local prices (1.1), residue prices along surjections of rings of integers (2.3), the wire laws and the tensor-free metric theorem (6.1, 6.2), the definitions and the dyadic inputs of the diagonal argument (8.1), dual-test prices with their laws, separation, compactness, insertion, change of field and the characteristic-0 plane (8.4), arithmetic geometric prices (9.2) and the characteristic-0 statements (9.3).
- SpectralPointsOfPlacedTensors: grouping, labels, placed tensors and the restriction calculus (1.1–1.4), prices and the normalisation lemma (4.1–4.4), price systems and finite models (5.1, 5.2), the shared-bit laws (7.2–7.4), V₁ and its five laws (8.1, 8.3), the crossing tensor, square terms and the four-point criterion (9.1–9.3).
- ArithmeticTensorPrices: square terms as contractions of tables (5.1), soft maxima, block families, flexible, local and geometric prices (8.1–8.5), the laws and price systems of local prices for the trivial absolute value (9.2, 9.3), and price systems as local prices for the trivial absolute value (9.4), the converse of 9.3(b).
- AsymptoticSpectra: spectral points of tensors (3.1) and flattening ranks (3.2).

Not in this roadmap, and owned by no roadmap:

- whether every price system over a number field is a dual-test price (1.3, Checks);
- spectral flats of dimension at least 3 and Euclidean prices on infinite-dimensional Hilbert spaces, which OAI26 claims by another route (its Theorems 1.1 and 1.2); the route here rests on ArithmeticTensorPricesPartII §6.2(a), which is planar.

2.2 and 2.3 belong with the diagonal argument of ArithmeticTensorPricesPartII §8.1: in OAI26lib its inputs (a)–(e) rest on them, in the dyadic reading, as the inputs of 2.4 and the statement 3.2 do in the residue reading. They are owned here, as the theory of local certificates and polygons common to both readings. The steps that 2.2, 2.3 and 2.4 outline are theorems of OAI26lib, not statements of another roadmap.

6.4 combines this roadmap's characteristic-p statements with characteristic 0, where its input is ArithmeticTensorPricesPartII §8.4(d) and ArithmeticTensorPricesPartII §9.3 states the first clause of 6.4(c), 6.4(e) and 6.4(f); both are cited here and not restated.

Nearby objects. 5.4 obtains geometric prices over every field from minimal dual-test prices directly, through the local-price law and the shared-bit price; ArithmeticTensorPricesPartII §9.0(a) obtains them over ℂ from tight conic profiles of minimal dual-test prices. 5.1 and 5.2, owned here, contain as the case C = E the joint convexity and the shared bit of the tensor valuations of GaussianModelsFromPlanarPrices, which are ln 2 times the price systems of SpectralPointsOfPlacedTensors; their local-price law is ArithmeticTensorPrices §9.4. The four-point condition is the instance at four sites of the condition of SpectralPointsOfPlacedTensors (Conventions); no metric-space form is used.

Comparison with the manuscripts. OAI26TCD (Definition 2.18 and Theorem 2.20, p. 15) states (P′)_p for every finite planar set of positive diameter, with a the scale of the spectral functional, over the algebraic closure of 𝔽_p, citing OAI26. OAI26 (Theorem 1.1, p. 2; Theorem 1.2, p. 3; the spectral spaces of Section 2.2, p. 8) claims Euclidean prices over every field on every real Hilbert space and spectral flats of every dimension over every field; in dimension 2 over a field of characteristic p its spectral flat is a price system on ℝ² with Euclidean wires, the form (S)_p. OAI26 Proposition 3.3 (p. 14) and Corollary 3.4 (p. 15) state joint convexity of placement in a spectral space, and its Theorem 5.3 (p. 25) the price W of a shared label on a Euclidean space embedded isometrically in a spectral space; 5.1 and 5.2 state them for price systems on pseudometric spaces and on convex subsets of real inner product spaces. Here the statements are planar; one dual-test price lies on all of ℝ² over every field of characteristic p; its laws are those of ArithmeticTensorPricesPartII §8.4; and the route goes through exact resolutions of the crossing modulo p, not through the manuscripts' constructions.

## Exact supplier contracts

### From Mathlib

- `Submodule.exists_dual_map_eq_bot_of_notMem` (`Mathlib/LinearAlgebra/Dual/Lemmas.lean`): a vector outside a submodule with projective quotient is separated from it by a linear functional; over a field every quotient is free (1.1).
- `IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed` (`Mathlib/Topology/Compactness/Compact.lean`): a directed family of nonempty compact closed sets has a common point (4.2, 5.3).
- `zorn_ge₀` (`Mathlib/Order/Zorn.lean`, the order dual of `zorn_le₀`): a set in which every chain has a lower bound has a minimal element (5.3).
- `ZMod.castHom` (`Mathlib/Data/ZMod/Basic.lean`): the embedding of 𝔽_p into a field of characteristic p (4.3, 6.1).
- `AlgebraicClosure` (`Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean`), `NumberField` (`Mathlib/NumberTheory/NumberField/Basic.lean`), `CharP`, `EuclideanSpace`, `ZMod`, `AbsoluteValue.trivial`, `IsNonarchimedean`, `Convex`: 𝔽̄_p, number fields, the characteristic, the plane, residues modulo m, the trivial absolute value, nonarchimedean absolute values and convex sets.

### From Tau Ceti

- `TauCeti.CoordTensor` with `TauCeti.CoordTensor.restrictLE` (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`): tensors on a finite set of parties and restriction, over every commutative ring (3.1, 5.2, 6.3, 6.4).
- `TauCeti.asymptoticSpectrum` (`TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean`): spectral points, through AsymptoticSpectra §3.1 (6.1, 6.3, 6.4).
- `TauCeti.intrinsicVolume` (`TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean`): the first intrinsic volume of a convex body, through SpectralPointsOfPlacedTensors §8.1 (5.2, 6.4).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- 1.1 joint convexity of local prices for a nonarchimedean absolute value at a width function, assumed for the trivial absolute value of any field (5.1).
- 2.3(b) residue geometric prices along a surjection of the ring of integers onto a field, assumed at K = ℚ and ℤ → 𝔽_p (second routes of 3.3 and 6.3); 9.2(b) one geometric price over ℚ with the product formula at the identity (the same routes).
- 6.1 Busemann convexity and the crossing inequality of wire pseudometrics; 6.2(a) the tensor-free metric theorem, assumed for a class of pseudometrics on nonempty finite sets with its four properties (4.2).
- 8.1 the definitions of the diagonal argument and its inputs: maps with their darts, stubs, connectedness and area identity, derivability and fast presentations, scales, patches with their rules and partition functions, and slabs; used by 2.2 and 2.3 and read at m in 2.1, 2.4 and 2.5.
- 8.4 dual-test prices over any field: (a) the laws, the sum law, colocation and the wire laws; (b) separation for finite live sets on a finite nonempty set of sites; (c) compactness, insertion along a map with two left inverses, and change of field along an embedding; (d) the plane in characteristic 0 (Layers 1, 4, 5 and 6).
- 9.3 the characteristic-0 statements (6.4).

### From TauCetiRoadmap.SpectralPointsOfPlacedTensors

- 1.1–1.4 grouping along maps of party types, labels and wires, placed tensors and grouped tensors, and the restriction calculus, with ordinary sums as restrictions of direct sums (1.4(c)); 4.1–4.4 prices, their nonnegativity, the normalisation lemma, the laws and the sum law on subsets; 5.1–5.2 price systems, extensionality and finite models; 7.2–7.4 the shared-bit laws; 8.1 and 8.3 V₁ and its characterisation by five laws, with its consequence for price systems; 9.1–9.3 the crossing tensor, square terms and their contraction form, the four-point criterion with its relabelling of parties, and tripod metrics on three points.

### From TauCetiRoadmap.ArithmeticTensorPrices

- 5.1 square terms as contractions of four tables (2.3, 3.1); 8.1 soft maxima; 8.2 block families; 8.3 flexible prices, with the valuation ring K of the trivial absolute value; 8.4 local prices and width functions, and the cut prices; 8.5 geometric prices; 9.2(b) labels and wires of local prices; 9.3(b)–(d) the price system of a local price for the trivial absolute value, its plane form for geometric prices, and the exclusion of cheap resolutions by a geometric price; 9.4 the converse of 9.3(b): a price system on a pseudometric space, given the value −∞ at zero tensors, is a local price for the trivial absolute value at its shared-bit price, whose pair values are the distances (1.4, 5.1).

### From TauCetiRoadmap.AsymptoticSpectra

- 3.1 spectral points of tensors, as members of the asymptotic spectrum of restriction (6.1); 3.2 flattening ranks as spectral points (1.3, Checks).

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0, 2026. Machine-written, unrefereed, Apache-2.0. Module paths and declarations per section.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint, December 19, 2026 edition. Definition 2.18 and Theorem 2.20 (p. 15). Unrefereed; compared only.
- [OAI26] OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, preprint, November 24, 2026 edition. Theorem 1.1 (p. 2), Theorem 1.2 (p. 3), Section 2.2 (p. 8), Proposition 3.3 (p. 14), Corollary 3.4 (p. 15), Theorem 5.3 (p. 25). Unrefereed; compared only.

# Roadmap: spectral points of placed tensors

**Summary.** Strassen's asymptotic spectrum of tensors acquires a geometry once the legs of every tensor are placed at the sites of a pseudometric space. This roadmap develops the part of that geometry that holds for every spectral point over every field K; a spectral point is always one on a finite set of at least two parties. A nonnegative multiple of log₂ of a spectral point is a *price*; its *wire pseudometric* is its value on binary wires, and its *shared-bit price* its value on a bit shared by a set of parties. A *price system* on a pseudometric space is a compatible family of prices on its finite subsets with the given distance as wire pseudometric. The *upper price* of a placed tensor is the asymptotic cost of obtaining it from networks of wires, a wire costing its length times its number of bits.

The headline theorems:

- *Strict comparison.* In a Strassen preorder, if φ(a) < φ(b) at every point φ of the asymptotic spectrum, then aⁿ ≤ k·bⁿ for one natural number k ≥ 1 and every n.
- *Border restriction.* If the coordinate vector of a tensor T lies in the Zariski closure, over an extension field of K, of the restrictions of a tensor S over that field, then F(T) ≤ F(S) at every spectral point F over K. Hence spectral points are monotone under degeneration and bounded by the border rank.
- *Normalisation.* Let H, a real function on the tensors on at least two parties, be monotone under restriction and additive under ⊗ on nonzero tensors, with a sum constant. If H(⟨2⟩) = 0, H vanishes on nonzero tensors; otherwise H = H(⟨2⟩)·log₂ F on nonzero tensors for a spectral point F.
- *Upper price.* A nonzero tensor with its legs at two sites a, b has upper price d(a, b)·log₂ of its rank. For a closed path f₀, …, f_n with n ≥ 1, a label of q values shared by any of the points f_i has upper price at most half the length of the path times log₂ q.
- *Shared-bit laws.* The shared-bit price of a price system is monotone and intersecting submodular, obeys a copying inequality, and is at most half the perimeter on three points.
- *Five laws.* On a convex set C in a real inner product space, a real function on the finite subsets of C that is monotone, intersecting submodular, jointly convex (convex along simultaneous linear motions of the points), equal to the distance on pairs and at most half the perimeter on triples is the first intrinsic volume of the convex hull on every nonempty finite subset. So a jointly convex shared-bit price of a price system on C, with the Euclidean distance, is the first intrinsic volume.
- *Four-point criterion.* The crossing of the binary wires 1–3 and 2–4 on four parties has cheap resolutions over K (its w-th power is an ordinary sum of 2^(o(w)) restrictions of products of at most w pairs of binary wires from the other two pairings) exactly when the wire pseudometric of every spectral point on four parties over K satisfies Gromov's four-point condition.

AsymptoticSpectra supplies Strassen preorders, the duality theorem, the compactness of the spectrum, coordinate tensors and flattening ranks; BilinearComplexityAndBorderRank supplies border rank and the tensor W; IntegralGeometryOfConvexBodies and MeanWidthAndCauchyFormulas supply the intrinsic volumes, support functions and mean width behind the first intrinsic volume of a finite point set.

Layer 1 below sets up grouping of legs, labels, wires, placed tensors and the restriction calculus. Layers 2 and 3 prove strict comparison and border restriction, Layers 4 and 5 treat prices and price systems, and Layer 6 the upper price. Layer 7 proves the shared-bit laws, Layer 8 the characterisation of the first intrinsic volume, and Layer 9 the four-point criterion and the three-site case.

## Conventions

- **Field.** K is a field, arbitrary unless a statement says otherwise. Only the curve lemma 3.1(d) takes its field infinite; 3.4, 6.5 and 7.2 apply it over the infinite extension field `RatFunc K` of Mathlib and come back to K through 3.3. 1.1, 1.2, 1.4, 1.5 and 9.1 hold over every commutative ring, except their statements about flattening ranks, which are over a field. 1.6 needs a field (its last Check).
- **Tensors.** A tensor on a finite type ι of parties is a Tau Ceti `TauCeti.CoordTensor K ι`: a dimension for each party and coordinates indexed by one `Fin` index per party. The direct sum ⊕ is the carrier's `+`, the Kronecker product ⊗ is its `*`, restriction ≤ is `TauCeti.CoordTensor.restrictLE` (one matrix per party), ≈ is mutual restriction, ⟨r⟩ is the unit tensor `Nat.unaryCast r`, and R is the tensor rank `TauCeti.CoordTensor.tensorRank`. k·T is the direct sum of k copies of T, which is ≈ ⟨k⟩ ⊗ T. T^⊗n is the n-fold Kronecker power.
- **Formats and ordinary sums.** Two tensors on ι are of one format when they have the same dimensions. Their ordinary sum, always written + or Σ in prose and never confused with ⊕, adds coordinates. A tensor is nonzero when some coordinate is nonzero (in Lean, `IsNonzero`); this is exactly not being a restriction of the zero tensor, which has dimension 0 at every party.
- **Spectral points.** For a finite type J of at least two parties, a spectral point on J over K is an element of `TauCeti.asymptoticSpectrum` for restriction on tensors on J (AsymptoticSpectra §§1.2 and 3.1): additive under ⊕, multiplicative under ⊗, monotone under ≤ and equal to 1 at ⟨1⟩. Then F(0) = 0, F(⟨r⟩) = r and 1 ≤ F(T) ≤ R(T) for nonzero T (2.2).
- **Junk values.** Prices are real functions on all tensors of a party type and are constrained only on nonzero tensors. Their values at zero tensors are junk, as the ranks of AsymptoticSpectra (Conventions, "Junk values") and BilinearComplexityAndBorderRank (Conventions, "Parties") have junk values. So a statement that a price equals or vanishes is about its values on nonzero tensors (4.2, 4.4). A price system, by contrast, takes the value 0 at every zero tensor (5.1), so two price systems that agree on nonzero tensors are equal, and the equalities and uniqueness statements of Layer 5 hold as equalities of functions.
- **Units.** Logarithms are to base 2 and prices are in bits, as in AsymptoticSpectra §§1.1 (factors 2^f(n)) and 3.3.
- **Grouping order.** Merging several legs into one needs an order of the legs and an encoding of the product of their index sets as one `Fin` type. This roadmap fixes `Fintype.equivFin` on each fibre and Mathlib's `finPiFinEquiv`. Every statement whose truth could depend on that choice is stated up to ≈; relabellings of indices give ≈ by `TauCeti.CoordTensor.antisymmRel_restrictLE_of_coeff_eq`.
- **Sites.** Sites form a pseudometric space X. Points at distance 0 are not identified; the metric quotient is Mathlib's `SeparationQuotient` with `SeparationQuotient.instMetricSpace`. A finite set of sites is a `Finset X`, used as a party type through its subtype.
- **Labels and wires.** Δ_S(q), for q ≥ 1 and a nonempty set S of parties, is the unit tensor ⟨q⟩ on S padded to the whole party type (1.2). For parties a ≠ b, E_ab(q) is Δ_S(q) for S = {a, b}, the wire of level q between a and b; "binary" means q = 2.
- **First intrinsic volume.** For a nonempty finite set S in a real inner product space, W(S) is the first intrinsic volume V₁ of the convex hull of S, computed in a linear isometric copy of a finite-dimensional subspace containing S (8.1). A segment has W equal to its length and a triangle half its perimeter. W is never called mean width: MeanWidthAndCauchyFormulas §3.1 gives that name to the average width, a dimension-dependent multiple of V₁ (IntegralGeometryOfConvexBodies §5.3).
- **Intersecting submodularity.** A real function f on the finite subsets of a type is intersecting submodular if f(A ∪ B) + f(A ∩ B) ≤ f(A) + f(B) whenever A ∩ B is nonempty (7.1). Submodularity for all pairs, the Tau Ceti predicate `TauCeti.IsSubmodular`, fails for shared-bit prices (7.3).
- **Four-point condition.** A pseudometric on four points 1, 2, 3, 4 satisfies Gromov's four-point condition when the largest of d(1,2) + d(3,4), d(1,3) + d(2,4) and d(1,4) + d(2,3) is attained at least twice.
- **Formal statements.** The headline statements are stated against the pinned Mathlib and Tau Ceti in the companion Lean file, in the namespace of this roadmap; each declaration is named at its section. There a tensor on a finite set S of sites is a coordinate tensor whose parties are the points of S, that is, a placed tensor with its legs grouped at their sites (1.3, 6.1), and powers are `npowRec`, the recursive powers of a type with 1 and multiplication. The parties 1, 2, 3, 4 of Layer 9 are 0, 1, 2, 3 of `Fin 4`. The copying inequality 7.2(b) is the one headline statement not in the Lean file: it places several legs at one site, which needs the grouping of 1.1. The bound of 3.4 for general degenerations and the combinatorial degeneration 3.5, consequences of border restriction, and the rules (R1)–(R9), the calculus from which (R10) and 6.5 are proved, are not restated there.
- **Sources.** Every route is written out here from cited statements and earlier sections. No statement rests on the unrefereed preprint OAI26 alone, and its formal library OAI26lib is context only: no declaration is taken from it. 1.6, 6.1–6.5, 9.1, 9.2 and 9.3 cite no published source: their statements and routes are given here in full (OAI26lib has a form of the statement of 1.6, definitions of the kind of 6.1 and a form of the direction "if" of 9.2, and at 9.3 Str91 is background). The route of 3.3 and, in 8.3, the upper bound of step 7 and step 8 are likewise original to this roadmap and proved here in full; step 2 and the lower bound of step 7 move the limit that OAI26 takes for dilations about the origin of a whole Euclidean space (8.3, Locators) to a base point in the relative interior of a hull inside a convex set.

## Layer 1: Grouping, labels and the restriction calculus

### 1.1 Grouping along maps of party types

Let σ : I → J be a map of finite types and T a tensor on I. The grouped tensor σ_*T is the tensor on J whose dimension at j is the product of the dimensions of T at the parties of the fibre σ⁻¹(j), and 1 if the fibre is empty. Its coordinate at an index tuple on J is the coordinate of T at the tuple on I obtained by decoding each index at j into indices at the parties of the fibre, in the fixed order of the fibre (Conventions, "Grouping order"). Padding is the case of an injective σ: the new parties get dimension 1. For finite sets S ⊆ S′ of sites, the padding of a tensor on S to S′ is `pad`, which keeps the dimensions and coordinates at the points of S; no encoding of products is needed for it. OAI26 groups factors and indices at a party without a number (Sections 2.1 and 2.2, pp. 7–9).

*Needs:* AsymptoticSpectra §§3.1 and 3.2; Tau Ceti `TauCeti.CoordTensor`, `TauCeti.CoordTensor.restrictLE`, `TauCeti.CoordTensor.antisymmRel_restrictLE_of_coeff_eq`; Mathlib `Fintype.equivFin`, `finPiFinEquiv`.

API, proved here:

- *Restriction.* If U ≤ T then σ_*U ≤ σ_*T: the matrix at j is the Kronecker product of the matrices at the parties of the fibre, reindexed.
- *Products and sums.* σ_*(T ⊗ U) ≈ σ_*T ⊗ σ_*U. For T, U of one format, σ_*(T + U) = σ_*T + σ_*U exactly. If σ is surjective, σ_*(T ⊕ U) ≈ σ_*T ⊕ σ_*U: the coordinates of σ_*(T ⊕ U) at mixed blocks vanish, so projecting onto the two pure blocks and including them back are restrictions. For every σ, σ_*(T ⊕ U) ≤ σ_*T ⊕ σ_*U, by these inclusions at the parties with a nonempty fibre and the all-ones covector at the others; the reverse restriction can fail at an empty fibre (Checks).
- *Functoriality.* (τ ∘ σ)_*T ≈ τ_*(σ_*T) for τ : J → J′, and the grouping along the identity is ≈ T. σ_* of a nonzero tensor is nonzero.
- *Flattening ranks.* For every S ⊆ J, the flattening rank of σ_*T across S (AsymptoticSpectra §3.2, `flatRank`) equals the flattening rank of T across σ⁻¹(S): the two flattening matrices differ by bijections of rows and of columns.

**Checks.**

- On parties {1, 2, 3}, grouping 2 and 3 into one party sends T to its flattening matrix across {1}, whose matrix rank is the flattening rank of T across {1}.
- *Non-example.* Grouping does not reflect restriction. On {1, 2, 3}, with 2 and 3 grouped, the wires E_13(2) and E_12(2) both group to ⟨2⟩ on two parties, but E_13(2) is not a restriction of E_12(2): restriction does not raise flattening ranks, and across {3} the flattening ranks of E_13(2) and E_12(2) are 2 and 1.
- *Non-example.* Padding does not commute with ⊕. For the inclusion σ of {1, 2} into {1, 2, 3} and T = U = ⟨1⟩ on {1, 2}, σ_*(T ⊕ U) is E_12(2), while σ_*T ⊕ σ_*U is ⟨2⟩ on {1, 2, 3}. Across {3} their flattening ranks are 1 and 2, so ⟨2⟩ is not a restriction of E_12(2); the restriction E_12(2) ≤ ⟨2⟩ holds, by the all-ones covector at 3.

### 1.2 Labels and wires

For a finite type J, a nonempty S ⊆ J and q ≥ 1, the tensor Δ_S(q) has dimension q at the parties of S and 1 elsewhere, and coordinate 1 where all the indices at parties of S are equal, 0 elsewhere. It is the unit tensor ⟨q⟩ on S padded to J. For a ≠ b, the wire E_ab(q) is Δ_S(q) for S = {a, b}. A product of wires is a Kronecker product of wires on one party type. The Lean definition is `label`, written for every finite S ⊆ J and every q; for S = {a} it is the all-ones vector at a, and for S empty it has all dimensions 1 and coordinate 1, so it is ≈ ⟨1⟩. Locator: OAI26 Section 2.2 (p. 7), diagonals and wires.

*Needs:* 1.1; AsymptoticSpectra §§3.1 and 3.3 (`mmTensor`); Mathlib `Nat.unaryCast`, the unit tensor by Tau Ceti `TauCeti.CoordTensor.coeff_unaryCast`.

API, proved here:

- Δ_J(q) ≈ ⟨q⟩, Δ_S(1) ≈ ⟨1⟩, and Δ_S(q) for S = {a} is ≈ ⟨1⟩.
- Δ_S(q) ⊗ Δ_S(q′) ≈ Δ_S(qq′), and Δ_S(q) ≤ Δ_S(q′) for q ≤ q′.
- For nonempty S ⊆ S′, Δ_S(q) ≤ Δ_S′(q): the parties of S′ ∖ S sum their index against the all-ones covector.
- Contracting two legs at one party: E_ac(q) ≤ E_ab(q) ⊗ E_bc(q), by the covector at b that equates its two indices.
- *Flattening ranks.* The flattening rank of Δ_S(q) across A ⊆ J is q if S meets both A and J ∖ A, and 1 otherwise. The flattening rank of a product of wires across A is the product of the levels of the wires with exactly one end in A.
- *The triangle.* On parties 0, 1, 2, the matrix multiplication tensor `mmTensor K n` of AsymptoticSpectra §3.3 is ≈ E_01(n) ⊗ E_12(n) ⊗ E_20(n): its coordinate at ((i, j), (j′, k), (k′, i′)) is 1 exactly when j = j′, k = k′ and i = i′, and the indices are relabelled.

**Checks.**

- On {1, 2, 3}, E_12(2) ⊗ E_23(2) has flattening ranks 2, 4 and 2 across {1}, {2} and {3}.
- *Non-example.* E_ab(2) is not a restriction of E_ac(2) for distinct a, b, c: across {b} their flattening ranks are 2 and 1.
- *Degenerate.* With S = {a}, the label is the all-ones vector at a, and Δ_S(q) ≈ ⟨1⟩ for every q.

### 1.3 Placed tensors and ordinary sums

For a type X of sites, a placed tensor is a finite type I of legs, a tensor T on I and a placement x : I → X. Its grouped tensor T_x is the grouping of T along x, viewed on the finite set x(I) of sites; padded to any finite S ⊇ x(I) it is still written T_x. Placed tensors with the same legs, the same dimensions and the same placement are of one format; their ordinary sum is the sum of the tensors. The product of (T, x) and (U, y) with legs I and I′ is the Kronecker product, on the legs I ⊕ I′, of the paddings of T and U, placed by x and y. The n-th power of (T, x) is (T^⊗n, x). Locator: OAI26 Section 2.2 (p. 8), placements.

*Needs:* 1.1, 1.2.

API, proved here:

- (T ⊗ U)_x ≈ T_x ⊗ U_x for tensors on one leg type, and the product of placed tensors groups to the Kronecker product of the grouped tensors up to ≈.
- (Σ_i T_i)_x = Σ_i (T_i)_x for placed tensors of one format, and U ≤ T on I gives U_x ≤ T_x.
- For f : X → Y, grouping T_x along f gives T_(f ∘ x) up to ≈.
- A tensor on a finite set S of sites of the grouped format of (T, x) is the grouping of exactly one placed tensor of the format of (T, x): grouping is a bijection of coordinates.

**Checks.**

- A nonzero placed tensor with all its legs at one site s groups, on any finite S ∋ s, to a tensor ≈ ⟨1⟩: it is a nonzero vector at s.
- Two legs of dimension q, placed at sites a ≠ b, with coordinate 1 where their indices agree, form a placed tensor whose grouped tensor on {a, b} is E_ab(q).

### 1.4 The restriction calculus

Over every commutative ring, for tensors and placed tensors with legs placed in a common finite party type J:

- (a) Restriction is a preorder compatible with ⊗, ⊕ and grouping. For a placed tensor, summing a leg against a fixed vector, and contracting two legs of equal dimension at one party (summing over equal indices), give restrictions of the grouped tensor.
- (b) *Moving a leg.* Let (T, x) be a placed tensor with legs I, i₀ ∈ I a leg of dimension q with x(i₀) = a, and y the placement equal to x except y(i₀) = b. Then T_y ≤ T_x ⊗ E_ab(q) and T_x ≤ T_y ⊗ E_ab(q).
- (c) *Ordinary sums.* On a nonempty party type, an ordinary sum T₁ + ⋯ + T_m of tensors of one format is a restriction of T₁ ⊕ ⋯ ⊕ T_m.

Locator: OAI26 Sections 2.1–2.2 (pp. 7–9) use (a)–(c) without numbers: restriction, moving an index by a wire before display (2.2), and ordinary sums as restrictions of direct sums. Proved here.

*Needs:* 1.1–1.3; Tau Ceti `TauCeti.CoordTensor.restrictLE_refl`, `TauCeti.CoordTensor.restrictLE.trans`, `TauCeti.CoordTensor.restrictLE.add`, `TauCeti.CoordTensor.restrictLE.mul`.

Routes: (a) composes local maps, and 1.1 handles grouping. (b) contracts the leg i₀ with the end of the wire at a, by the covector at a equating the two indices; the other end of the wire, at b, then carries the index of i₀. (c) maps each block of the direct sum identically onto the common space at every party; the coordinates of a direct sum at mixed index tuples vanish, so the image is the ordinary sum.

**Checks.**

- *Degenerate.* With m = 1, (c) is reflexivity. With T₂ = −T₁ the sum is zero and still a restriction.
- e₀ ⊗ e₀ + e₁ ⊗ e₁ on two parties is ⟨2⟩, a restriction of ⟨1⟩ ⊕ ⟨1⟩ ≈ ⟨2⟩, as (c) says.

### 1.5 Multiplexing

Let J be nonempty and U₁, …, U_m tensors of one format on J, each a restriction of one tensor T on J. Then U₁ + ⋯ + U_m ≤ T ⊗ Δ_J(m). If moreover the restriction matrices of the U_i agree at every party outside a nonempty S ⊆ J, then U₁ + ⋯ + U_m ≤ T ⊗ Δ_S(m). Locator: OAI26 uses it without a number in the proof of Proposition 5.2 (p. 24), where a shared label chooses one of several restrictions at all sites.

*Needs:* 1.2, 1.4.

Route: every party of S reads the shared label i and applies its matrix of the i-th restriction; the parties outside S apply the common matrix. The coefficient of the image is the sum over i of the coefficients of U_i, since the shared label forces one i at all parties of S.

**Checks.**

- *Non-example.* The label is needed: e₀ ⊗ e₀ and e₁ ⊗ e₁ are restrictions of ⟨1⟩ on two parties, and their sum ⟨2⟩ is not a restriction of ⟨1⟩ (tensor rank), but it is a restriction of ⟨1⟩ ⊗ Δ_J(2) ≈ ⟨2⟩.
- With S = J, the second statement is the first.

### 1.6 The slice restriction

Let J be a finite party type, u ∈ J, and J ∖ {u} the disjoint union of B and C. For a tensor T on J, let T^(C→u) be the grouping of T along the map J → J that sends C to u and fixes the other parties, so that the legs at C move to u and the parties of C get dimension 1, and let T^(B→u) be defined likewise. Then T ≤ T^(C→u) ⊗ T^(B→u), by one linear map at u and identities elsewhere. OAI26lib, file SliceRestriction.lean, has a form of it over a field, with the two factors built from bases of the spans of the slices; context only.

*Needs:* 1.1, 1.4.

Route: view T as the family of slices T_k, matrices with rows indexed by the indices at B and columns by those at C, for the indices k at u. The slices of the product are the products of a column of one slice of T with a row of another. They span V_B ⊗ V_C, where V_B is spanned by all columns and V_C by all rows of all slices of T. Every slice T_k lies in V_B ⊗ V_C, and the map at u writes it in this spanning set.

**Checks.**

- For the wire T = E_bc(q) with B = {b} and C = {c}, the statement is E_bc(q) ≤ E_bu(q) ⊗ E_uc(q), the restriction behind the triangle inequality of 4.3.
- *Degenerate.* With C empty, T^(C→u) is the grouping along the identity, ≈ T (1.1), and T^(B→u) is a nonzero vector at u when T is nonzero, so the statement is T ≤ T ⊗ (a vector).
- *Non-example over ℤ.* The statement needs a field. Over ℤ, on parties u, b, c of dimension 1 with B = {b} and C = {c}, the scalar 2 has both regroupings equal to 2, and 2 is not a restriction of their product 4, because 2 is not an integer multiple of 4.

### Examples

Unit tensors ⟨r⟩; labels Δ_S(q) and wires E_ab(q); the triangle of three wires of level n, which is the matrix multiplication tensor; the flattening matrix of a three-party tensor; e₀ ⊗ e₀ + e₁ ⊗ e₁ = ⟨2⟩.

### Dependencies

1.1 uses AsymptoticSpectra §§3.1 and 3.2, the Tau Ceti carrier and Mathlib's `Fintype.equivFin` and `finPiFinEquiv`. 1.2 uses 1.1 and AsymptoticSpectra §3.3. 1.3 uses 1.1 and 1.2. 1.4 uses 1.1–1.3 and the Tau Ceti restriction lemmas. 1.5 uses 1.2 and 1.4. 1.6 uses 1.1 and 1.4.

## Layer 2: Strict comparison

### 2.1 Strict comparison in a Strassen preorder

Let ≤ be a Strassen preorder on R in the sense of the Tau Ceti `TauCeti.IsStrassenPreorder` (AsymptoticSpectra §1.1), with powers `npowRec` and natural numbers `Nat.unaryCast`. Let a, b ∈ R. If φ(a) < φ(b) for every φ in `TauCeti.asymptoticSpectrum`, there is a natural number k ≥ 1 with aⁿ ≤ k·bⁿ for every n, where k·bⁿ is ⟨k⟩·bⁿ. This is classical. Lean: `exists_le_unaryCast_mul_npowRec`, for every type R with 0, 1, + and · and a Strassen preorder on it, in which the semiring identities hold up to ≈.

Locators: Fri21 Corollary 2.18, final assertion (p. 9), for Strassen preordered semirings in the sense of Fri21 Definition 2.4, gives the catalytic form za + w ≤ zb + w with nonzero z, w; Str88 Corollary 2.6 and Theorem 2.4 for the duality form; OAI26 Lemma 2.2 (pp. 9–10) states the power form, with one constant for all powers, for tensors.

*Needs:* AsymptoticSpectra §§1.2 (`asympLE_iff_forall_mem_asymptoticSpectrum`) and 1.3 (`isCompact_asymptoticSpectrum`); Tau Ceti `TauCeti.IsStrassenPreorder`, `TauCeti.asympLE`, `TauCeti.asymptoticSpectrum`, `TauCeti.AsymptoticSpectrum.map_unaryCast`, `TauCeti.AsymptoticSpectrum.map_npowRec`.

Route, which does not use Fri21. First, b is not below 0. Spectral points are nonnegative: if c is not below 0, the Archimedean axiom gives 1 ≤ ⟨r⟩·c with r ≥ 1, so φ(c) ≥ 1/r; if c is below 0, then c·c is below 0·c ≈ 0, so φ(c)² ≤ 0. Hence b below 0 would give φ(a) < φ(b) ≤ φ(0) = 0 ≤ φ(a) at every point of the spectrum, which is nonempty (third Check). Then:

1. *Margin.* The spectrum is compact in the product topology and φ ↦ φ(b) − φ(a) is continuous and positive on it, so φ(b) − φ(a) ≥ η on the spectrum for some η > 0 (any η if the spectrum is empty). The Archimedean axiom gives b ≤ ⟨r⟩·1, so φ(b) ≤ r. Choose ℓ ≥ 1 with ℓη ≥ r; then (ℓ + 1)φ(a) ≤ ℓφ(b) for every φ.
2. *Duality.* By AsymptoticSpectra §1.2, ⟨ℓ + 1⟩·a ≲ ⟨ℓ⟩·b: there is f with f(n)/n → 0 and ⟨(ℓ + 1)ⁿ⟩·aⁿ ≤ ⟨2^f(n)·ℓⁿ⟩·bⁿ for every n, after rearranging up to ≈.
3. *One good power.* Since f(n)/n → 0 and ℓ + 1 > ℓ, some n₀ ≥ 1 has 2^f(n₀)·ℓ^n₀ ≤ (ℓ + 1)^n₀ =: N, so ⟨N⟩·a^n₀ ≤ ⟨N⟩·b^n₀.
4. *Induction.* ⟨N⟩·a^(qn₀) ≤ ⟨N⟩·b^(qn₀) for every q: multiply the case q by a^n₀, commute, and use step 3 with b^(qn₀) as a factor.
5. *Remainders.* The Archimedean axiom gives a ≤ ⟨r₁⟩·b, hence a^s ≤ ⟨r₁^s⟩·b^s by monotonicity of products. For n = qn₀ + s with s < n₀, aⁿ ≤ ⟨N⟩·a^(qn₀)·a^s ≤ ⟨N·r₁^s⟩·bⁿ, using 1 ≤ ⟨N⟩. Take k = N·max(1, r₁)^n₀; n = 0 needs k ≥ 1.

**Checks.**

- On ℕ with its order, a Strassen preorder by `TauCeti.isStrassenPreorder_le`, the spectrum is the identity alone, and a < b gives aⁿ ≤ bⁿ with k = 1.
- Step 1 for a = ⟨2⟩ and b = ⟨3⟩: η = 1 and r = 3 give ℓ = 3, and (ℓ + 1)·2 = 8 ≤ 9 = ℓ·3.
- *Degenerate.* The spectrum is never empty, so the margin of step 1 is a genuine minimum: if it were empty, duality would give 1 ≲ 0, hence ⟨1⟩ ≤ ⟨2^f(1)⟩·0 ≈ ⟨0⟩, against the axiom ordering the natural numbers.

### 2.2 Strict comparison for tensors

Let J be a finite type with at least two parties and X, Y tensors on J over K. If F(X) < F(Y) for every spectral point F on J, there is k ≥ 1 with X^⊗m ≤ k·Y^⊗m for every m ≥ 1; then Y is nonzero, since F(0) = 0 ≤ F(X) at the points of the spectrum, which is nonempty (2.1). Moreover every spectral point satisfies 1 ≤ F(T) ≤ R(T) for nonzero T. That F(0) = 0 and that F is constant on ≈-classes are Tau Ceti `TauCeti.AsymptoticSpectrum.map_zero` (whose hypothesis 0 ⊕ 0 ≈ 0 holds because both are the zero tensor) and `TauCeti.AsymptoticSpectrum.map_eq_of_antisymmRel`, cited and not restated. The duality, the compactness of the spectrum and the two-party case behind these statements are AsymptoticSpectra §§1.2, 1.3 and 3.2 and are cited.

Locators: OAI26 Lemma 2.2 (pp. 9–10); Fri21 Corollary 2.18 (arXiv numbering), in its catalytic form.

*Needs:* 2.1; AsymptoticSpectra §3.1 (`isStrassenPreorder_restrictLE`, `abstractRank_restrictLE`); Tau Ceti `TauCeti.CoordTensor.restrictLE_unaryCast_iff`, `TauCeti.CoordTensor.tensorRank_eq_sInf_restrictLE_unaryCast`, `TauCeti.AsymptoticSpectrum.map_zero`, `TauCeti.AsymptoticSpectrum.map_eq_of_antisymmRel`.

Route: restriction on J is a Strassen preorder (AsymptoticSpectra §3.1), and a tensor is below 0 exactly when all its coordinates vanish (Conventions), so 2.1 applies. A nonzero T has ⟨1⟩ ≤ T (pick a nonzero coordinate) and T ≤ ⟨R(T)⟩, which gives the bounds.

**Checks.**

- *Matrices.* On two parties the only spectral point is the matrix rank (AsymptoticSpectra §3.2), restriction is comparison of ranks, and the conclusion holds with k = 1 because ranks are multiplicative under ⊗.
- *Non-example.* ⟨1⟩ ≤ T fails for the zero tensor, which is why the bound 1 ≤ F(T) needs T nonzero.

### Examples

ℕ with its order; unit tensors; matrices on two parties.

### Dependencies

2.1 uses AsymptoticSpectra §§1.2 and 1.3 and the Tau Ceti Strassen preorders. 2.2 uses 2.1 and AsymptoticSpectra §3.1.

## Layer 3: Powers, Zariski closure and degeneration

### 3.1 Symmetric tensors, the span lemma and the curve lemma

Let Z be a finite set with N elements, n ≥ 1, and Sym^n ⊆ (K^Z)^⊗n = K^(Zⁿ) the tensors invariant under permuting the n factors. For A ⊆ K^Z, the Zariski closure of A is the zero locus `MvPolynomial.zeroLocus` of the ideal `MvPolynomial.vanishingIdeal` of polynomials over K vanishing on A. Proved here:

- (a) dim Sym^n = C(n + N − 1, n) ≤ (n + 1)^N.
- (b) *Span lemma.* If u is in the Zariski closure of A, then u^⊗n lies in the span of the powers a^⊗n, a ∈ A. No hypothesis on K.
- (c) An element of the span of a set of n-th powers is a combination of at most C(n + N − 1, n) of them.
- (d) *Curve lemma.* If K is infinite and c : K → K^Z is polynomial with c(z) ∈ A for every z ≠ 0, then c(0) is in the Zariski closure of A, and c(0)^⊗n is a combination of at most C(n + N − 1, n) powers c(z)^⊗n with z ≠ 0.

Locator: CHNVZ25 Lemma 2.3 (Section 2) is (b) over an arbitrary field, and the proof of its Theorem 2.2 has the count of (c).

*Needs:* Mathlib `MvPolynomial.zeroLocus`, `MvPolynomial.vanishingIdeal`, `Sym.card_sym_eq_choose`, `Polynomial.eq_zero_of_infinite_isRoot`.

Routes: (a) the symmetrised basis vectors are indexed by the multisets of size n in Z, counted by `Sym.card_sym_eq_choose`; the form C(n + N − 1, n) is also right for N = 0. (b) a linear functional λ on K^(Zⁿ) gives the homogeneous polynomial v ↦ λ(v^⊗n) of degree n; if λ vanishes on every a^⊗n, the polynomial vanishes on A, hence at u, so λ(u^⊗n) = 0, and in finite dimension a vector killed by every functional killing a subspace lies in it. (c) all n-th powers lie in Sym^n; choose a basis of the span among the given powers. (d) for a polynomial P vanishing on A, P ∘ c is a polynomial in z with infinitely many roots, hence zero, so P(c(0)) = 0; then (b) and (c).

**Checks.**

- N = 2, n = 2: dim Sym² = 3 = C(3, 2) ≤ 9.
- *Span lemma over ℚ.* For a(t) = (1, t) and u = (1, 0), which is in the Zariski closure of {a(t) : t ≠ 0}, u^⊗2 = e₀₀ = 3·a(1)^⊗2 − 3·a(2)^⊗2 + a(3)^⊗2: the coefficients of e₀₁ + e₁₀ give 3 − 6 + 3 = 0 and those of e₁₁ give 3 − 12 + 9 = 0.
- *Non-example for (d).* Over 𝔽₂ with c(z) = (z, 1), A = {c(1)} = {(1, 1)} is Zariski closed (x₀ − 1 vanishes on it), and c(0) = (0, 1) is not in it.

### 3.2 Closure in a fixed format

Let F be a spectral point on J over K, A a set of tensors of one format on J, and b a real number with F(T) ≤ b for every T ∈ A. Then F(U) ≤ b for every tensor U of that format whose coordinate vector lies in the Zariski closure of the coordinate vectors of A.

Locators: CHNVZ25 Theorem 2.2 and Corollary 2.4, over an arbitrary field, for the admissible functionals of CHNVZ25 Definition 2.1, among which are all spectral points; OAI26 Lemma 2.1 (p. 9).

*Needs:* 1.4, 2.2, 3.1.

Route: the coordinates of U^⊗n are those of the n-th tensor power of the coordinate vector of U. By 3.1(b) and (c), U^⊗n = Σ_i c_i·T_i^⊗n with T_i ∈ A and at most M = C(n + N − 1, n) terms, N the number of coordinates. Each c_i·T_i^⊗n is a restriction of T_i^⊗n, so by 1.4(c) U^⊗n ≤ T₁^⊗n ⊕ ⋯ ⊕ T_M^⊗n and F(U)ⁿ ≤ M·bⁿ. Since M is polynomial in n, n-th roots give F(U) ≤ b.

**Checks.**

- Over ℚ, the tensor e₁e₀e₀ + e₀e₁e₀ + e₀e₀e₁, which is W after exchanging the two indices of the third party, is the value at ε = 0 of the polynomial curve ε ↦ ε⁻¹((e₀ + εe₁)^⊗3 − e₀^⊗3), whose other values have tensor rank at most 2. By 3.1(d) it lies in the Zariski closure of the tensors of format (2, 2, 2) of rank at most 2, which are restrictions of ⟨2⟩, so b = 2 gives F(W) ≤ 2 (also 3.4).
- *Degenerate.* Over a finite field every subset of a coordinate space is Zariski closed (a point is cut out by the polynomials x_i − a_i), so 3.2 says nothing new there; 3.3 passes to an extension field instead.

### 3.3 Border restriction over an extension

Let J have at least two parties, S, T be tensors on J over K and E ⊇ K a field. Suppose the coordinate vector of T lies in the Zariski closure, over E, of the set of restrictions of S by matrices over E of the format of T. Then F(T) ≤ F(S) for every spectral point F on J over K. E need not be infinite. Moreover, for every n ≥ 1, T^⊗n is a K-linear combination of at most Π_p C(n + d_p e_p − 1, n) restrictions over K of S^⊗n, where d_p and e_p are the dimensions of T and S at the party p. OAI26 instead passes to an algebraically closed field through its Lemma 2.3 (pp. 10–11), whose field-extension statement is not used. Lean: `le_of_mem_zeroLocus_restrictions`, for every field E with a K-algebra structure, the Zariski closure being Mathlib's zero locus of the vanishing ideal over E.

*Needs:* 1.4, 2.2, 3.1(a)–(c); Mathlib `linearIndependent_algebraMap_comp_iff`.

Route:

1. By 3.1(b) over E, T^⊗n lies in the E-span of the powers (A·S)^⊗n for restrictions A·S over E.
2. *Profiles.* (A·S)^⊗n = (⊗_p A_p^⊗n)·S^⊗n. At a party p with T of dimension d_p and S of dimension e_p, a profile is a multiset μ of n positions in the d_p × e_p matrix. The entry of A_p^⊗n at a pair of index tuples is the monomial in the entries of A_p given by the multiset of their position pairs, so A_p^⊗n = Σ_μ m_μ(A_p)·P_μ with P_μ the 0/1 matrix of the index tuples of profile μ.
3. Hence (A·S)^⊗n is an E-combination of the tensors Q_μ = (⊗_p P_(μ_p))·S^⊗n, one for each choice of a profile at every party. They are restrictions of S^⊗n over K, and there are Π_p C(n + d_p e_p − 1, n) of them, a polynomial in n.
4. T^⊗n and the Q_μ have coordinates in K. A K-vector in the E-span of K-vectors lies in their K-span, because K-linearly independent K-vectors stay E-linearly independent (`linearIndependent_algebraMap_comp_iff`): otherwise T^⊗n together with a K-basis of the K-span of the Q_μ chosen among them would be K-linearly independent but E-linearly dependent.
5. So T^⊗n is an ordinary sum of polynomially many restrictions of S^⊗n, F(T)ⁿ ≤ (number of profiles)·F(S)ⁿ by 1.4(c), and n-th roots give F(T) ≤ F(S).

**Checks.**

- With E = K and A the restrictions of S of the format of T, 3.3 is 3.2 with b = F(S).
- *Count.* For S = ⟨2⟩ and T of format (2, 2, 2), each party has d_p e_p = 4 positions, and the number of profiles is C(n + 3, n)³, which is 64 for n = 1: one profile per entry position at each party.

### 3.4 Degenerations, border rank and W

For tensors S, T on J over K and h ≥ 0, T is a degeneration of S of degree h if there are matrices A_p over K[X] of the right sizes such that the coordinates of A·S, polynomials in X, vanish in degrees below h and have the coordinates of T in degree h. Restriction is the case h = 0. If T is a degeneration of S, then F(T) ≤ F(S) for every spectral point F on J over K. In particular, for every spectral point F on J, which has at least two parties, F(T) is at most the border rank of T (the bound needs a party: Checks), and F(W) ≤ 2 for every spectral point on three parties. Lean: `le_borderRank`, the bound by the Tau Ceti `TauCeti.CoordTensor.borderRank` on at least two parties. For a flattening rank across a cut, a spectral point by AsymptoticSpectra §3.2, the bound by border rank is BilinearComplexityAndBorderRank §2.2 (`flatRank_le_borderRank`, which also admits the empty and the full set of parties); 3.4 extends it to every spectral point.

Locators: CVZ23 Remark 1.2 (pp. 6–7): degeneration over an arbitrary field through K(ε), its asymptotic equivalence with restriction, and border rank through degeneration; CVZ19 Theorem 1.1.8.

*Needs:* 3.1(d), 3.3; Tau Ceti `TauCeti.CoordTensor.HasBorderDecomposition`, `TauCeti.CoordTensor.borderRank`, `TauCeti.CoordTensor.borderRank_le_iff`; BilinearComplexityAndBorderRank §§2.1 (`IsBorderDecomp`, `isBorderDecomp_spec`) and 2.3 (`tensorRank_wTensor`); Mathlib `RatFunc`.

Route: let E = K(X), the field `RatFunc K`, which is infinite. Fix a party p₀. For z ∈ E with z ≠ 0, the matrices A_p(z) at p ≠ p₀ and z^(−h)·A_p₀(z) at p₀ send S to T + z·R(z), with R polynomial. The curve z ↦ T + z·R(z) is polynomial in z over E and its values at z ≠ 0 are restrictions of S over E, so by 3.1(d) over E its value T at z = 0 lies in the Zariski closure over E of the restrictions of S over E, and 3.3 applies. An approximate decomposition of T of degree h with r terms is a degeneration of ⟨r⟩ of degree h: the r columns of the matrices are the polynomial vectors of the decomposition. With at least one party, F(T) ≤ r whenever such a decomposition exists, and one exists with r = borderRank T (Tau Ceti `TauCeti.CoordTensor.borderRank_le_iff`, the first clause of `isBorderDecomp_spec`), so F(T) ≤ borderRank T. W has border rank 2 (BilinearComplexityAndBorderRank §2.3), also for the Tau Ceti border rank: the `IsBorderDecomp` and `borderRank` of BilinearComplexityAndBorderRank §2.1 have the bodies of `TauCeti.CoordTensor.HasBorderDecomposition` and `TauCeti.CoordTensor.borderRank`, on the coordinate tensors of AsymptoticSpectra §3.1.

**Checks.**

- The flattening rank of W across any one party is 2, so the bound F(W) ≤ 2 is attained by the flattening ranks.
- *Non-example.* The bound by border rank needs a party. With no party, tensors over ℚ are scalars, restriction is equality, the inclusion ℚ → ℝ is additive, multiplicative and monotone, and the scalar 1/2 has border rank 0 as a junk value (BilinearComplexityAndBorderRank, Conventions, "Parties").
- The approximate decomposition of W of degree 1 with two terms (BilinearComplexityAndBorderRank §2.3) is a degeneration of ⟨2⟩ of degree 1.

### 3.5 The combinatorial degeneration of ⟨h, h, h⟩

On parties 0, 1, 2 let ⟨h, h, h⟩ be `mmTensor K h` (AsymptoticSpectra §3.3), with indices (i, j), (j, k), (k, i) in {0, …, h − 1}². For 0 ≤ q ≤ 3(h − 1) let Φ_q be the set of triples (i, j, k) with i + j + k = q. Then the unit tensor ⟨|Φ_q|⟩ is a degeneration of ⟨h, h, h⟩ over every field. Hence F(⟨h, h, h⟩) ≥ |Φ_q| for every spectral point F on three parties. |Φ_(h−1)| = h(h + 1)/2, and the largest |Φ_q| is ⌈3h²/4⌉. This is classical.

Locators: Str87 Lemma 6.5 (pp. 437–438), Theorem 6.6 (p. 438) and Corollary 6.7 (p. 439).

*Needs:* 1.2, 1.4, 3.4; AsymptoticSpectra §3.3 (`mmTensor`).

Route:

1. *Weights.* Give the basis vector (i, j) of party 0 the weight a(i, j) = (i − q)² + 2(i − q)j, the vector (j, k) of party 1 the weight b(j, k) = j² + 2jk, and the vector (k, i) of party 2 the weight c(k, i) = k² + 2k(i − q). Then a + b + c = (i + j + k − q)², which vanishes exactly on Φ_q.
2. *Degeneration.* Scale each basis vector by X^(weight + N), with N large enough to make every exponent nonnegative. The coordinate of ⟨h, h, h⟩ at a triple of its support is multiplied by X^(3N + (i + j + k − q)²), so ⟨h, h, h⟩ restricted to the support Φ_q is a degeneration of degree 3N.
3. *Freeness.* On Φ_q the index of each party determines the triple: (i, j) gives k = q − i − j, (j, k) gives i, and (k, i) gives j. Projecting every party onto the indices that occur in Φ_q turns the restricted tensor into ⟨|Φ_q|⟩.
4. *Counting.* The triples with i + j + k = h − 1 have all entries at most h − 1, so |Φ_(h−1)| = C(h + 1, 2).
5. *Largest.* |Φ_q| is the coefficient of x^q in (1 + x + ⋯ + x^(h−1))³, a symmetric unimodal sequence (a product of symmetric log-concave sequences with no internal zeros). It is largest at q = ⌊3(h − 1)/2⌋, where it equals ⌈3h²/4⌉ (Str87 Theorem 6.6); h = 4 and h = 5 give 12 and 19.

The restriction route through sets without three-term progressions (Behrend) is not used: the degeneration needs no supplier beyond 3.4.

**Checks.**

- h = 2: |Φ_q| = 1, 3, 3, 1 for q = 0, …, 3, with maximum 3 = ⌈3·4/4⌉.
- h = 3: |Φ_q| = 1, 3, 6, 7, 6, 3, 1, with maximum 7 = ⌈27/4⌉, while h(h + 1)/2 = 6.
- The weight identity: (x + y + z)² = x² + y² + z² + 2xy + 2yz + 2zx with x = i − q, y = j, z = k.
- *Non-example.* The whole support of ⟨h, h, h⟩ is not free for h ≥ 2: the index (i, j) of party 0 does not determine k.

### Examples

The parabola-type curve (1, t) in ℚ²; W as a limit of tensors of rank 2; Strassen's diagonals Φ_q in ⟨2, 2, 2⟩ and ⟨3, 3, 3⟩.

### Dependencies

3.1 uses Mathlib's zero loci, vanishing ideals, symmetric powers counted by `Sym.card_sym_eq_choose` and roots of polynomials. 3.2 uses 1.4, 2.2 and 3.1. 3.3 uses 1.4, 2.2, 3.1 and Mathlib's `linearIndependent_algebraMap_comp_iff`. 3.4 uses 3.1(d) and 3.3, the Tau Ceti border decompositions and BilinearComplexityAndBorderRank §§2.1 and 2.3. 3.5 uses 1.2, 1.4, 3.4 and AsymptoticSpectra §3.3.

## Layer 4: Prices on a finite party set

### 4.1 Prices

Let J be a finite type with at least two parties. A price on J over K is a function H from tensors on J to ℝ such that, on nonzero tensors:

- it is monotone: U ≤ T gives H(U) ≤ H(T);
- it is additive under ⊗: H(T ⊗ U) = H(T) + H(U);
- it has a sum constant c ≥ 0: H(T + U) ≤ max(H(T), H(U)) + c whenever T, U and T + U are nonzero and of one format.

For nonempty S ⊆ J, δ_H(S) = H(Δ_S(2)) is the shared-bit price of S, and δ_H(J) is the scale of H. The wire function is d_H(a, b) = δ_H({a, b}) for a ≠ b and d_H(a, a) = 0. For a placed tensor (T, x) with x : I → J, H(T; x) = H(T_x). For a spectral point F and c ≥ 0, c·log₂ F is the price at F of scale c (4.2). The Lean predicate `IsPrice` states the three conditions for tensors on any finite type of parties, the sum constant quantified over all formats; the scale is the value of H at the `label` of all of J at level 2.

Locators: OAI26 Section 2.1 (p. 7), prices as log₂ of spectral points, and Section 2.2 (p. 8), prices of placements.

*Needs:* 1.2, 1.3, 1.4.

API, proved here: H(⟨1⟩) = 0 by additivity, and H(T) ≥ 0 for nonzero T because ⟨1⟩ ≤ T. H is constant on ≈-classes of nonzero tensors.

**Checks.**

- For a nonempty proper A ⊂ J, log₂ of the flattening rank across A is a price with sum constant 1, scale 1 and wire function the cut pseudometric: d(a, b) = 1 when exactly one of a, b lies in A.
- *Non-example.* On parties {1, 2, 3}, the average of log₂ of the flattening ranks across {1} and {2} is monotone and additive but has no sum constant. In the format (N, N, N) with N ≥ 2, T = Σ_i e_i ⊗ e₀ ⊗ e_i and U = Σ_j e₀ ⊗ e_j ⊗ e_j, with i, j < N, have flattening ranks (N, 1) and (1, N), so the average is (log₂ N)/2 on each, while T + U has ranks (N, N) in every characteristic and average log₂ N.
- *Square.* For four parties at the corners of a square and the cuts by its two midlines, the geometric mean of the two flattening ranks is √2 on a horizontal binary wire and on a vertical one, but 3, not 2√2, on their direct sum (OAI26 Section 1.1, pp. 2–3). So it is not additive under ⊕, and by 4.2 its log₂ is not a price.

### 4.2 The normalisation lemma

Let H be a price on J of scale δ and sum constant c. Then H(Δ_J(q)) = δ·log₂ q for every q ≥ 1. If δ = 0, H vanishes on nonzero tensors. If δ > 0, the function F with F(T) = 2^(H(T)/δ) for nonzero T and F(T) = 0 for zero T is a spectral point on J, so H = δ·log₂ F on nonzero tensors. Conversely, for every spectral point F and c ≥ 0, c·log₂ F is a price of scale c with sum constant c. Lean: `IsPrice.normalisation`, the cases δ = 0 and δ > 0 on at least two parties, in the form H = δ·log₂ F on nonzero tensors.

Locators: OAI26 Section 2.2, the paragraph on normalisation on subsets (p. 8), which proves additivity by the same binomial blocks.

*Needs:* 1.2, 1.4, 2.2, 4.1; AsymptoticSpectra §3.1; Tau Ceti `TauCeti.asymptoticSpectrum`.

Route:

1. q ↦ H(⟨q⟩) is monotone and turns products into sums (1.2), so it is H(⟨2⟩)·log₂ q: compare qᵐ with the powers of 2 around it.
2. If δ = 0, then 0 = H(⟨1⟩) ≤ H(T) ≤ H(⟨R(T)⟩) = 0.
3. If δ > 0, F is multiplicative, monotone and 1 at ⟨1⟩, and only additivity under ⊕ needs proof; it is clear when T or U is zero. For nonzero T and U, at each factor of (T ⊕ U)^⊗n a nonzero coordinate lies in the T-block at every party or in the U-block at every party. Sorting the coordinates by the number k of T-factors writes (T ⊕ U)^⊗n as the ordinary sum of n + 1 tensors P_k of one format with disjoint supports, each a restriction of the power (a coordinate projection at one party) and ≈ ⟨C(n, k)⟩ ⊗ T^⊗k ⊗ U^⊗(n−k).
4. *Lower bound.* Monotonicity gives n·H(T ⊕ U) ≥ δ·log₂ C(n, k) + k·H(T) + (n − k)·H(U) for every k, so F(T ⊕ U)ⁿ ≥ (F(T) + F(U))ⁿ/(n + 1).
5. *Upper bound.* Every partial sum of the P_k is nonzero, since their supports are disjoint, so the sum constant applies along a balanced binary tree of depth ⌈log₂(n + 1)⌉: n·H(T ⊕ U) ≤ max_k (δ·log₂ C(n, k) + k·H(T) + (n − k)·H(U)) + c·⌈log₂(n + 1)⌉. So F(T ⊕ U)ⁿ ≤ 2^(c(log₂(n + 1) + 1)/δ)·(F(T) + F(U))ⁿ.
6. Take n-th roots and let n → ∞.
7. *Converse.* F(T + U) ≤ F(T ⊕ U) = F(T) + F(U) ≤ 2·max(F(T), F(U)) by 1.4(c), so log₂ F has sum constant 1.

**Checks.**

- *Degenerate.* The zero function is a price of scale 0 with every sum constant.
- *Non-example.* The square example of 4.1: the average of log₂ of the two midline flattening ranks has scale 1 and is monotone and additive under ⊗, but 2^H is √2 on each binary wire and 3 on their direct sum, so the sum constant cannot be dropped.
- For T = U = ⟨1⟩, (T ⊕ U)^⊗n ≈ ⟨2ⁿ⟩ and P_k ≈ ⟨C(n, k)⟩, and Σ_k C(n, k) = 2ⁿ matches F(⟨2⟩)ⁿ.

### 4.3 Laws of a price

For every price H on J and nonempty S ⊆ J:

- H(Δ_S(q)) = δ_H(S)·log₂ q for q ≥ 1, and δ_H(S) = 0 when S is a single party;
- d_H is a pseudometric on J;
- diam(S) ≤ δ_H(S) ≤ the sum of d_H over the edges of any finite tree whose vertices are parties of J and include S;
- *transport:* for a nonzero tensor T on legs I with dimensions q_i and placements x, y : I → J, |H(T; x) − H(T; y)| ≤ Σ_i d_H(x_i, y_i)·log₂ q_i;
- a nonzero placed tensor with all its legs at one party has price 0.

Locators: OAI26 Section 2.2, the label law and displays (2.1) (tree bound) and (2.2) (transport), pp. 7–8.

*Needs:* 1.2–1.4, 4.1, 4.2.

Routes: Δ_S(q)^⊗m ≈ Δ_S(qᵐ), and the argument of 4.2 step 1 applies to q ↦ H(Δ_S(q)). The triangle inequality is E_ac(2) ≤ E_ab(2) ⊗ E_bc(2) (1.2). Δ_S(2) restricts to E_ab(2) for a, b ∈ S, which gives the diameter bound. Along a tree, the product of the binary wires on its edges restricts to the label shared by all its vertices, by equating the wire labels at every vertex; then 1.2 restricts that label to S. Transport moves one leg at a time by 1.4(b). One-party tensors are ≈ ⟨1⟩ (1.3).

**Checks.**

- For the flattening rank across A, δ(S) is 1 when S meets both A and J ∖ A and 0 otherwise; the tree bound holds because every tree through such an S has an edge across the cut.
- *Equality in the tree bound.* For the same price and S = J, a path through J that crosses the cut once has d_H-length 1 = δ(J).

### 4.4 Subsets and ordinary sums

For S ⊆ J with at least two parties, T ↦ H(T padded to J) is a price on S of scale δ_H(S); by 4.2, on nonzero tensors it is δ_H(S)·log₂ of a spectral point on S when δ_H(S) > 0, and zero otherwise. If T₁, …, T_m are nonzero tensors on J of one format with dimension 1 outside S, δ_H(S) > 0 and the ordinary sum is nonzero, then H(Σ_i T_i) ≤ δ_H(S)·log₂ Σ_i 2^(H(T_i)/δ_H(S)) ≤ max_i H(T_i) + δ_H(S)·log₂ m. Cancellation in the sum is allowed.

Locator: OAI26 Section 2.2, the paragraph on normalisation on subsets and display (2.3), pp. 8–9.

*Needs:* 1.1, 1.4, 4.2.

Routes: padding preserves restriction, ⊗ up to ≈ and ordinary sums exactly (1.1), so the padded function is a price, a notion that does not involve ⊕; its scale is H(Δ_S(2) padded) = δ_H(S). Padding does not preserve ⊕ (1.1, Checks); additivity under ⊕ on S comes from 4.2 applied on S. For the sums, apply 4.2 on S and 1.4(c): the spectral point of S is at most Σ_i F_S(T_i) on Σ_i T_i.

**Checks.**

- On two parties with H = log₂ rank, the sum e₀ ⊗ e₀ + ⋯ + e_(m−1) ⊗ e_(m−1) = ⟨m⟩ of m rank-one tensors attains the first bound: log₂ m = log₂ Σ_i 2⁰.
- *Degenerate.* With m ≥ 2, T₁ = ⋯ = T_m = T and m invertible in K, the ordinary sum is the scalar multiple of T by m, which is ≈ T, and the bound H(T) + δ_H(S)·log₂ m is slack.

### 4.5 Closure and the slice inequality for prices

Let H be a price on J. If A is a set of placed tensors of one format, with legs placed by x in J and H(T; x) ≤ b for the nonzero members, then H(U; x) ≤ b for every nonzero placed tensor U of that format whose coordinates lie in the Zariski closure of those of A. In the situation of 1.6, H(T) ≤ H(T^(C→u)) + H(T^(B→u)) for nonzero T. Locator: OAI26 Lemma 2.1 (p. 9), closure at a fixed placement.

*Needs:* 1.1, 1.6, 3.2, 4.2.

Routes: if the scale is 0 there is nothing to prove; otherwise H = δ·log₂ F, grouping along x is a bijection of coordinates, and 3.2 applies to the grouped tensors. The slice inequality is 1.6 with monotonicity and additivity.

**Checks.**

- For T = E_bc(2), the slice inequality is the triangle inequality d_H(b, c) ≤ d_H(b, u) + d_H(u, c) of 4.3.
- *Degenerate.* With B empty, T^(B→u) ≈ T and T^(C→u) is a one-party tensor of price 0, so the slice inequality reads H(T) ≤ H(T).

### Examples

Flattening ranks across cuts; the average of two flattening ranks; four parties at the corners of a square; unit tensors as sums of rank-one tensors.

### Dependencies

4.1 uses 1.2–1.4. 4.2 uses 1.2, 1.4, 2.2, 4.1 and AsymptoticSpectra §3.1. 4.3 uses 1.2–1.4, 4.1 and 4.2. 4.4 uses 1.1, 1.4 and 4.2. 4.5 uses 1.1, 1.6, 3.2 and 4.2.

## Layer 5: Price systems

### 5.1 Price systems

Let X be a pseudometric space. A price system H on X over K assigns to every finite S ⊆ X with at least two points a price H_S on S over K (4.1) that takes the value 0 at every zero tensor on S, and to every single point the zero function, such that:

- (i) H_S′(T padded to S′) = H_S(T) for nonzero T whenever S ⊆ S′;
- (ii) H_S(E_ab(2)) = d(a, b) for S = {a, b} with a ≠ b.

The price of a placed tensor (T, x) is H(T; x) = H_S(T_x) for any finite S ⊇ x(I) with at least two points, and 0 if X has fewer than two points; by (i) it does not depend on S. The shared-bit price of a finite nonempty S is δ(S) = H_S(Δ_S(2)), with δ = 0 on single points. Formally a price system is a function on pairs of a finite set S and a tensor on the subtype of S, vanishing at zero tensors, vanishing identically when S has at most one point, and satisfying the two conditions. This is the Lean structure `PriceSystem`, with (i) stated through `pad`; its shared-bit price `PriceSystem.sharedBitPrice` is the value at the `label` of all of S at level 2, for every finite S, so that δ(∅) = 0.

Locator: OAI26 Section 2.2, the definition of a spectral space (p. 8), which is the same notion for prices of all placements.

*Needs:* 1.1, 1.3, 4.1–4.4; Mathlib `PseudoMetricSpace`.

API, proved here: the wire function of every H_S is the pseudometric of X on S. The laws of 4.3 and 4.4 hold for H, with trees whose vertices lie anywhere in X: δ(S) ≤ the sum of d over the edges of any finite tree in X whose vertices include S, and |H(T; x) − H(T; y)| ≤ Σ_i d(x_i, y_i)·log₂ q_i. In the sum bound of 4.4 only δ(S) enters, for S containing the legs. Legs move between points at distance 0 at no cost. *Extensionality:* two price systems on X whose prices on each finite S agree at every nonzero tensor are equal, since both vanish at zero tensors.

**Checks.**

- Two points at distance ℓ > 0 carry exactly one price system: H(T) = ℓ·log₂ rank(T) for nonzero T and H(T) = 0 for zero T. By 4.2 the price on the pair is ℓ·log₂ F on nonzero tensors with F a spectral point on two parties, the matrix rank is the only one (AsymptoticSpectra §3.2), and extensionality does the rest.
- *Degenerate.* A one-point space carries only the zero system, and so does a two-point space at distance 0: there the scale is d(a, b) = 0, 4.2 gives zero on nonzero tensors, and the definition gives zero at zero tensors.
- *Non-example: the value at zero tensors.* Without the normalisation, the function on two points at distance 0 that is 0 on nonzero tensors and 7 at every zero tensor is a price satisfying (i) and (ii), but it is not the zero system, and it differs from the pull-back of any system on the one-point metric quotient (5.3(b), (d)), which vanishes identically. The normalisation excludes it.

### 5.2 Finite models

Let J be a finite type with at least two parties, F a spectral point on J and c ≥ 0. Then H_S(T) = c·log₂ F(T padded to J) for nonzero T, and H_S(T) = 0 for zero T, is a price system on J with the pseudometric c·d_F, where d_F is the wire function of log₂ F. Conversely, a price system on a finite space X with δ(X) > 0 is the finite model of the spectral point 2^(H_X/δ(X)) (extended by 0 at zero tensors, 4.2) at scale δ(X), and a price system on a nonempty finite space X with δ(X) = 0 is zero.

Locator: OAI26 Section 2.2 (pp. 8–9).

*Needs:* 1.2, 4.2, 4.4, 5.1.

Routes: the first statement is 4.4 for every S ⊆ J. Conversely, (i) gives H_S = H_X on nonzero padded tensors, 4.2 writes H_X = δ(X)·log₂ F on nonzero tensors, and (ii) gives d = δ(X)·d_F; both systems vanish at zero tensors, so they are equal by extensionality (5.1). If δ(X) = 0, then δ(S) ≤ δ(X) = 0 (1.2), so every H_S vanishes on nonzero tensors (4.2), and at zero tensors by definition.

**Checks.**

- J = {0, 1} and F the matrix rank give the price system of 5.1 on two points at distance c.
- For the flattening rank across A ⊆ J, the finite model at scale 1 has the cut pseudometric of A.

### 5.3 Constructions and price embeddings

Let H be a price system on X.

- (a) *Rescaling.* For t > 0, t·H is a price system on X with the pseudometric t·d.
- (b) *Pull-back.* For a distance-preserving map f : Y → X (Mathlib `Isometry`), (f*H)_S(T) = H_(f(S))(f_*T) is a price system on Y, where f_* groups along f restricted to S and the value is 0 when f(S) is a single point.
- (c) *Restriction* to a subset is the pull-back along the inclusion.
- (d) *Metric quotient.* H descends to a price system H̄ on the metric quotient `SeparationQuotient X` with H = π*H̄ for the quotient map π.
- (e) A price embedding of (Y, H′) into (X, H) is a distance-preserving f with f*H = H′. Identities and composites of price embeddings are price embeddings, and π is one.

Locator: OAI26 Section 2.2 (rescaling, p. 8, and the metric quotient, pp. 8–9).

*Needs:* 1.1, 1.3, 4.2, 4.3, 5.1; Mathlib `Isometry`, `SeparationQuotient`, `SeparationQuotient.instMetricSpace`.

Routes: grouping is a bijection of coordinates, so it sends zero tensors to zero tensors and nonzero ones to nonzero ones (1.1); hence every system built here vanishes at zero tensors, and by extensionality (5.1) each equality in (d) and (e) is checked on nonzero tensors. (b) grouping preserves restriction, ⊗ up to ≈ and ordinary sums (1.1), so each (f*H)_S is a price; (i) follows from (τ ∘ σ)_* ≈ τ_*σ_*, and (ii) from d(f a, f b) = d(a, b), the case f a = f b having distance 0. (d) by transport (5.1), H_S(T_x) depends only on the classes of the sites, so H̄ is well defined on representatives and H_S agrees with (π*H̄)_S on nonzero tensors when π(S) has at least two points; when π(S) is a single point, the tree bound gives δ(S) = 0, so H_S vanishes on nonzero tensors (4.2), as (π*H̄)_S does. (e) (g ∘ f)_* ≈ g_* ∘ f_*.

**Checks.**

- The pull-back along the inclusion of a two-point subset at distance ℓ > 0 is the system ℓ·log₂ rank of 5.1.
- *Degenerate.* The metric quotient of two points at distance 0 is a point, and both systems are zero.

### Examples

Two points; finite models of flattening ranks; rescaled and restricted systems; the metric quotient of a pseudometric space with repeated points.

### Dependencies

5.1 uses 1.1, 1.3, 4.1–4.4 and Mathlib's pseudometric spaces. 5.2 uses 1.2, 4.2, 4.4 and 5.1. 5.3 uses 1.1, 1.3, 4.2, 4.3, 5.1 and Mathlib's isometries and separation quotient.

## Layer 6: Wire systems and the upper price

### 6.1 Wire systems, supplies and the upper price

Let X be a pseudometric space. All tensors below are over K and all placed tensors are nonzero.

- A wire system in X is a finite family of wires w, each with endpoints a_w, b_w ∈ X and an alphabet of q_w ≥ 1 letters. Its tensor is the placed tensor with two legs of dimension q_w for each wire, placed at a_w and b_w, and coordinate 1 where the two legs of every wire carry the same letter. Its cost is Σ_w d(a_w, b_w)·log₂ q_w.
- A placed tensor (T, x) has an exact supply of cost p if, on some finite set S of sites containing x(I) and all endpoints, T_x is a restriction of the grouped tensor of a wire system of cost at most p. Sites of S outside x(I) get dimension 1.
- (T, x) has a short supply of cost p with r bits if T is an ordinary sum of at most 2^r placed tensors of the format of (T, x), each with an exact supply of cost p.
- *Format bound.* Let (T, x) have legs of dimensions q_i. For every s ∈ X, (T, x) has an exact supply of cost Σ_i d(x_i, s)·log₂ q_i. Indeed, by 1.4(b), moving each leg i with x_i ≠ s from s to x_i gives T_x ≤ T_s ⊗ ⊗_i E_(s x_i)(q_i), where T_s, the tensor with every leg at s, is a vector at s and hence a restriction of ⟨1⟩; the product of the wires is the grouped tensor of the wire system with one wire of q_i letters from s to x_i for each such i.
- The upper price UP(T, x) is the infimum of the p ≥ 0 such that for every ε > 0 and all large n, the n-th power (T^⊗n, x) has a short supply of cost (p + ε)n with εn bits. The set is nonempty by the format bound, applied to the powers (T^⊗n, x), whose legs have dimensions q_iⁿ: an exact supply is a short supply with 0 bits.
- A number w ≥ 0 is a width of A ⊆ X if UP(Δ_S(q)) ≤ w·log₂ q for every nonempty finite S ⊆ A and every q ≥ 1, the label being placed with one leg at each point of S.
- *Grouped form.* Supplies and the upper price depend on (T, x) only through the grouped tensor T_x, and they are defined for a tensor T on a finite set S of sites, with UP(T, x) = UP(T_x) for T_x on x(I). For T on S, an exact supply of cost p is a finite S′ ⊇ S and a wire system with endpoints in S′, of cost at most p, such that T padded to S′ is a restriction of the Kronecker product on S′ of the labels Δ_(a_w, b_w)(q_w) of its wires; a short supply of cost p with r bits writes T as an ordinary sum of at most 2^r tensors of its format, each with an exact supply of cost p; and UP(T) is the infimum above, with the powers T^⊗n. The two readings agree. Grouping is a linear bijection of coordinates that turns sums of placed tensors of one format into ordinary sums (1.3). The grouped tensor of a wire system is ≈ the product of the labels of its wires (1.2, 1.3); a wire with a_w = b_w gives a nonzero vector at a_w on both sides, ≈ ⟨1⟩, at cost 0. And (T^⊗n)_x differs from (T_x)^⊗n by a permutation of the indices at every site, which is a restriction in both directions and preserves ordinary sums. Padding T to a larger finite set changes neither its supplies nor its upper price, so UP(T_x) does not depend on the finite set S ⊇ x(I) on which T_x is viewed. The Lean definitions are `HasExactSupply`, `HasShortSupply`, `upperPrice` and `IsWidth`.

OAI26lib, file Tensor/Price.lean, defines wire systems with their cost, exact and short supplies, the asymptotic supply bound of which the upper price is the infimum, and widths, for tensors over ℂ with sites in a type with a distance; context only.

*Needs:* 1.2, 1.3, 1.4.

**Checks.**

- The wire E_ab(q), placed at a and b, has an exact supply of cost d(a, b)·log₂ q: itself.
- A placed tensor of rank one has an exact supply of cost 0 from the empty wire system, whose grouped tensor is ⟨1⟩.

### 6.2 Rules R1 to R5

For nonzero placed tensors over any field:

- (R1) If U_y ≤ T_x on a finite set of sites containing the legs of both, then UP(U, y) ≤ UP(T, x).
- (R2) If f : X → Y satisfies d(f a, f b) ≤ c·d(a, b), then UP_Y(T, f ∘ x) ≤ c·UP_X(T, x).
- (R3) UP of a product is at most the sum of the upper prices, and the n-th power has upper price n·UP(T, x).
- (R4) Tensors of rank one have upper price 0, and summing a leg against a vector does not raise the upper price.
- (R5) UP(E_ab(q)) ≤ d(a, b)·log₂ q. Moving a leg of dimension q from a to b, or contracting a leg at a with a leg of dimension q at b, raises the upper price by at most d(a, b)·log₂ q.

*Needs:* 1.1, 1.3, 1.4, 6.1.

Routes: (R1) restrictions compose; a short supply of T^⊗n restricts summand by summand, and a tensor of the grouped format of U^⊗n is the grouping of one placed tensor of its format (1.3). (R2) push the wire system forward along f and group the sites. (R3) append the wire systems and multiply the sums, with 2^(εn)·2^(εn) summands. For the power, a short supply of (T^⊗m)^⊗n is one of T^⊗(mn); for exponents mn + s with s < m, multiply by an exact supply of T^⊗s from the format bound of 6.1, whose cost is bounded independently of n. (R4) a rank-one tensor is a restriction of ⟨1⟩, and summing against a vector is a restriction. (R5) the wire supplies itself; moving and contracting legs are 1.4(a) and (b) with (R1) and (R3).

**Checks.**

- The binary wire E_ab(2) has upper price at most d(a, b); equality is (R10).
- *Degenerate.* With c = 0, (R2) sends every placed tensor to sites at mutual distance 0, where it has upper price 0.

### 6.3 Rules R6 to R8

- (R6) *Blocks.* If for every ε > 0 some power T^⊗n with n ≥ 1 is an ordinary sum of at most 2^(εn) placed tensors of its format with upper price at most (p + ε)n, then UP(T) ≤ p.
- (R7) *Multiplexing.* If U₁, …, U_m are restrictions of T and all legs lie in a finite S of width w, then UP(U₁ + ⋯ + U_m) ≤ UP(T) + w·log₂ m.
- (R8) *Sums.* Let T₁, …, T_m be of one format with legs in a finite S of width w > 0. If ℓ_i ≥ 0, Σ_i 2^(−ℓ_i) ≤ 1 and UP(T_i) ≤ p − w·ℓ_i for every i, then UP(Σ_i T_i) ≤ p (Kraft form). Equivalently, if Σ_i 2^(p_i/w) ≤ 2^(q/w) and UP(T_i) ≤ p_i, then UP(Σ_i T_i) ≤ q (soft-max form). In particular UP(Σ_i T_i) ≤ max_i UP(T_i) + w·log₂ m.

*Needs:* 1.5, 6.1, 6.2; Mathlib `Finset.sum_pow_eq_sum_piAntidiag`, `Nat.multinomial`.

Routes:

- (R6) Write T^⊗n = Σ_k T_k with at most 2^(εn) summands. Then T^⊗(nN) = (Σ_k T_k)^⊗N is the sum over words in the T_k, and a word with N_k letters T_k is ≈ ⊗_k T_k^⊗N_k. There are finitely many k, so for all large L every T_k^⊗N_k with N_k ≥ L has a short supply of cost (UP(T_k) + ε)N_k with εN_k bits. For N_k < L use the exact supply of the format bound of 6.1, of cost at most L·n·C with C = Σ_i d(x_i, s)·log₂ q_i the cost it gives for T. The words then have short supplies of cost (p + 2ε)nN + 2^(εn)·L·n·C with about εnN + εN bits in all (n ≥ 1 turns εN_k into at most εnN_k), and the overhead does not grow with N. Exponents nN + s with s < n are handled as in (R3).
- (R7) is 1.5 on S with Δ_S(m), bought at its width, with (R1) and (R3).
- (R8) Group the words of (Σ_i T_i)^⊗n by type, the numbers n_i of occurrences of T_i; there are at most (n + 1)^m types. The words of one type are ≈ to one another, so by (R7) their sum costs at most Σ_i n_i·UP(T_i) + w·log₂ of their number. By the multinomial theorem that number times Π_i 2^(−ℓ_i n_i) is at most (Σ_i 2^(−ℓ_i))ⁿ ≤ 1, so log₂ of the number is at most Σ_i n_i ℓ_i. Each type therefore costs at most Σ_i n_i(p − wℓ_i) + w·Σ_i n_i ℓ_i = pn, and (R6) with (n + 1)^m ≤ 2^(εn) concludes. The soft-max form is the Kraft form with ℓ_i = (q − p_i)/w.

**Checks.**

- *Tightness.* On two sites a, b at distance 1, {a, b} has width 1 by (R4) and (R5), and ⟨m⟩ = Σ_i e_i ⊗ e_i is a sum of m rank-one tensors, so (R8) gives UP(⟨m⟩) ≤ log₂ m; (R10) of 6.4 shows that this is exact.
- *Kraft.* m = 2 with ℓ₁ = ℓ₂ = 1 is the bound max_i UP(T_i) + w.
- *Exponent.* (R6) needs n ≥ 1. The power T^⊗0 has dimension 1 at every leg, so it is a tensor of rank one and, by (R4), a single summand of upper price 0 = (p + ε)·0; allowing n = 0 would give UP(T) = 0 for every T, while UP(E_ab(2)) = d(a, b) by (R10). With n ≥ 1, d(a, b) = 1 and p = 0, suppose E_ab(2)^⊗n, of rank 2ⁿ, is a sum of at most 2^(εn) summands of upper price at most εn. By (R10) each summand has rank at most 2^(εn), so subadditivity of rank gives 2ⁿ ≤ 2^(2εn), which fails for ε < 1/2.

### 6.4 Rules R9 and R10

- (R9) *Format bound.* UP(T, x) ≤ Σ_i d(x_i, s)·log₂ q_i for every s ∈ X, where q_i is the dimension of leg i. So every finite A ⊆ X has the width Σ_(a∈A) d(a, s) for any s.
- (R10) *Two sites.* If the legs of T lie at a and b, then UP(T) = d(a, b)·log₂ rank(T), the rank of T as a matrix between its legs at a and its legs at b. Lean: `upperPrice_pair`, for a nonzero tensor on {a, b}, with the Tau Ceti tensor rank `TauCeti.CoordTensor.tensorRank`, which on two parties is the matrix rank.

*Needs:* 1.2, 1.4, 6.1–6.3; AsymptoticSpectra §§3.1 and 3.2 (`flatRank`, `flatRank_mem_asymptoticSpectrum`).

Routes: (R9) is the format bound of 6.1 applied to the powers (T^⊗n, x), an exact supply being a short supply with 0 bits. (R10) T ≤ E_ab(rank T) gives the upper bound. For the lower bound let D = d(a, b) > 0 and let T^⊗n = Σ_k T_k be a short supply of cost P with r bits, T_k a restriction of the tensor of a wire system 𝒲_k, all grouped on one finite set of sites. For 0 < ρ < D the sites at distance at most ρ from a form one side A_ρ of a cut, containing a and not b. The T_k have legs only at a and b, so their flattening rank across A_ρ is their rank R_k between the legs at a and at b, whatever ρ. Restriction does not raise flattening ranks, and the flattening rank of 𝒲_k across A_ρ is the product of the alphabets of its wires that cross A_ρ (1.2). A wire from s to t crosses A_ρ only for ρ in an interval of length at most |d(a, s) − d(a, t)| ≤ d(s, t). Integrating log₂ over ρ ∈ (0, D) gives D·log₂ R_k ≤ cost(𝒲_k) ≤ P. Since rank(T)ⁿ ≤ Σ_k R_k ≤ 2^r·max_k R_k, n·D·log₂ rank(T) ≤ r·D + P, and with P = (p + ε)n and r = εn, letting ε → 0 gives p ≥ D·log₂ rank(T).

**Checks.**

- On two sites at distance 1, the upper price of a placed matrix is log₂ of its rank.
- The binary wire E_ab(2) has upper price exactly d(a, b).
- *Degenerate.* If d(a, b) = 0, both sides of (R10) vanish.

### 6.5 Half-perimeter width of a closed path

Let K be any field, X a pseudometric space, f₀, …, f_n points of X with n ≥ 1, and L = d(f₀, f₁) + ⋯ + d(f_(n−1), f_n) + d(f_n, f₀). Then L/2 is a width of {f₀, …, f_n}. In particular a pair {a, b} has width d(a, b), so UP(E_ab(q)) = d(a, b)·log₂ q by (R10), and three points have width half the perimeter of their triangle. Lean: `isWidth_halfPerimeter`, for a path given as a map from {0, …, n} to X.

*Needs:* 1.2, 3.1(d), 3.3, 6.2–6.4; Mathlib `RatFunc`.

Route:

1. By 1.2 and (R1) it suffices to bound the label held by legs at f₀, …, f_n; legs at a repeated point restrict to one.
2. *Copies and wires.* Take labels (α, β) ∈ {0, …, q − 1}² and give each f_i its own copy (α_i, β_i). For i < n, the wire from f_i to f_(i+1) has (n + 2)q letters and carries α_i + (i + 1)β_i, and f_(i+1) accepts when it equals α_(i+1) + (i + 1)β_(i+1). The closing wire from f_n to f₀ has q letters, carries β_n, and f₀ accepts when β_n = β₀. The local maps send the wire letters at f_i to the copy (α_i, β_i) when f_i accepts.
3. So the indicator A of acceptance, a placed tensor on the copies, has an exact supply of cost c_q = d(f_n, f₀)·log₂ q + (L − d(f_n, f₀))·log₂((n + 2)q).
4. *Weights.* The integer E = Σ_i β_i² + 2β₀α₀ + (n + 1)β₀² − 2β_n(α_n + (n + 1)β_n) is a sum of terms each depending on one copy. On accepted configurations the accepted equations telescope to Σ_i β_i = α_n + (n + 1)β_n − α₀, which turns E into Σ_i (β_i − β₀)² ≥ 0. E = 0 forces all β_i to agree, and then acceptance forces all α_i to agree.
5. *Specialisation.* Work over the infinite field K(t) = `RatFunc K`. Scaling the basis vector of each copy by z to the power of its term of E is an invertible local map for z ≠ 0 in K(t), so c(z) = Σ over accepted configurations of z^E times the basis vector is a restriction of A over K(t) for z ≠ 0. Since E ≥ 0 on accepted configurations, c is polynomial in z with coefficients in K, and c(0) is the label with q² values held at f₀, …, f_n.
6. By 3.1(d) over K(t), c(0) lies in the Zariski closure over K(t) of the restrictions of A over K(t). By 3.3, c(0)^⊗N is then a K-linear combination of at most Π_s C(N + d_s² − 1, N) restrictions over K of A^⊗N, a polynomial in N, where d_s is the dimension of A (and of c(0)) at the site s. A multiple of a restriction is a restriction, so each term has upper price at most N·c_q by (R1) and (R3), and (R6) gives UP(c(0)) ≤ c_q.
7. Applied to q^k in place of q, (R3) gives UP(Δ(q²)) ≤ c_(q^k)/k = L·log₂ q + (L − d(f_n, f₀))·log₂(n + 2)/k for every k, so UP(Δ(q²)) ≤ (L/2)·log₂ q². For Q not a square, Δ(Q)^⊗2 ≈ Δ(Q²) and (R3) give UP(Δ(Q)) ≤ (L/2)·log₂ Q.

**Checks.**

- *Telescoping.* Each accepted equation gives α_(i+1) + (i + 2)β_(i+1) − (α_i + (i + 1)β_i) = β_(i+1); summing over i < n and adding β₀ gives Σ_i β_i = α_n + (n + 1)β_n − α₀. Then Σ_i (β_i − β₀)² = Σ_i β_i² − 2β₀ Σ_i β_i + (n + 1)β₀², which is E because β_n = β₀.
- *Range.* α_i + (i + 1)β_i ≤ (q − 1)(n + 1) < (n + 2)q, so the alphabets suffice.
- n = 1: L = 2d(a, b) and the width d(a, b) agrees with (R10).
- *Finite fields.* For n = 2 and q = 3 the configuration α = (1, 0, 2), β = (0, 1, 0) is accepted, with wire letters 1 and 2 and closing letter 0, and has E = 1; so c(1) = A differs from c(0). Over 𝔽₂ the curve takes the single value A at the only nonzero point, and {A}, like every subset of a coordinate space over 𝔽₂, is Zariski closed (3.2, Checks), so 3.1(d) cannot be applied over K itself; step 6 applies it over K(t).

### Examples

Wires and their products; matrices on two sites; unit tensors as sums of rank-one tensors; a label shared by the three corners of a triangle; closed paths through finitely many points.

### Dependencies

6.1 uses 1.2–1.4. 6.2 uses 1.1, 1.3, 1.4 and 6.1. 6.3 uses 1.5, 6.1, 6.2 and Mathlib's multinomial theorem. 6.4 uses 1.2, 1.4, 6.1–6.3 and AsymptoticSpectra §§3.1 and 3.2. 6.5 uses 1.2, 3.1(d), 3.3, 6.2–6.4 and Mathlib's rational functions.

## Layer 7: Shared-bit prices

### 7.1 Intersecting submodular set functions

Let α be a type and f a real function on `Finset α`. f is intersecting submodular if f(A ∪ B) + f(A ∩ B) ≤ f(A) + f(B) whenever A ∩ B is nonempty; the Lean predicate is `IsIntersectingSubmodular`. Proved here:

- f is intersecting submodular exactly when it has diminishing increments: f(A ∪ {z}) − f(A) ≤ f(I ∪ {z}) − f(I) for nonempty I ⊆ A and z ∉ A.
- Intersecting submodular functions are closed under sums and nonnegative multiples.
- Every f satisfying the Tau Ceti `TauCeti.IsSubmodular` on the lattice `Finset α` is intersecting submodular.

Locator: OAI26 Proposition 5.2 (pp. 23–24) uses the notion.

*Needs:* Tau Ceti `TauCeti.IsSubmodular`.

Routes: for the forward direction take B = I ∪ {z}, so that A ∩ B = I and A ∪ B = A ∪ {z}. Conversely adjoin the points b₁, …, b_k of B ∖ A to A one at a time; the increment of adding b_j to A ∪ {b₁, …, b_(j−1)} is at most that of adding it to (A ∩ B) ∪ {b₁, …, b_(j−1)}, which is nonempty, and these increments telescope to f(B) − f(A ∩ B).

**Checks.**

- *Non-example.* In a finite metric tree, the length f(S) of the subtree spanned by S, with f(∅) = 0, is intersecting submodular but not submodular: for leaves x ≠ y, f({x, y}) + f(∅) = d(x, y) > 0 = f({x}) + f({y}).
- For the same f and A ∩ B nonempty, the spanned subtrees of A and B meet, so their union is the subtree spanned by A ∪ B, and the subtree spanned by A ∩ B lies in their intersection; this gives the inequality.

### 7.2 Monotonicity and the copying inequality

Let H be a price system on a pseudometric space X over any field K, with shared-bit price δ and δ(∅) = 0.

- (a) δ is monotone.
- (b) *Copying inequality.* Let I ⊆ X be finite and nonempty, z ∈ X ∖ I, and T a nonzero placed tensor that has, among its legs, one marked leg of dimension q at each site of I, and whose coordinates vanish unless all the marked legs carry the same index. T may have further legs anywhere, at the sites of I and at z included. Let T′ be T with one more leg of dimension q at z carrying a copy of that index. Then H(T′) ≤ H(T) + (δ(I ∪ {z}) − δ(I))·log₂ q.

By 5.2 the same laws hold for one spectral point on a finite party set with its wire pseudometric. (a) is part of `PriceSystem.sharedBitPrice_laws` (7.4); (b) is not in the Lean file (Conventions, "Formal statements").

Locators: OAI26 Proposition 5.2 (pp. 23–24), where (a) is used without a number and the passage to an algebraically closed field goes through OAI26 Lemma 2.3, which 3.3 replaces here.

*Needs:* 1.2, 1.4, 3.1(d), 3.3, 4.2, 5.1, 5.2; Mathlib `Lagrange.interpolate`, `RatFunc`.

Route of (a): the legs of Δ_S′(2) at S′ ∖ S are summed against the all-ones covector (1.2). Route of (b):

1. If I = {i}, then T′ ≤ T ⊗ E_iz(q), by the map at i that keeps the index when it equals the letter of the wire; so H(T′) ≤ H(T) + d(i, z)·log₂ q, and δ({i, z}) − δ({i}) = d(i, z).
2. Otherwise let I = {1, …, r} with r ≥ 2, let h be the common index of the marked legs, L = 2r(q − 1) + 1, and E = `RatFunc K`, an infinite extension. Work on a finite S containing the sites of T, I and z, where by 4.2 applied to the price H_S (5.1) H is δ(S)·log₂ of a spectral point (or zero). Start from T ⊗ Δ_(I∪{z})(L), and add output indices v_j ∈ {0, …, q − 1} at the sites j ∈ I and g at z.
3. *Coefficient extraction.* The aim is the equation g = h + Σ_(j≥2) v_j − (r − 1)v₁. Attach to the local indices the monomials t^(q − 1 − h + (r − 1)v₁) at site 1, t^(q − 1 − v_j) at each site j ≥ 2 and t^g at z. By the first Check their exponents are nonnegative with sum r(q − 1) + (g − h + (r − 1)v₁ − Σ_(j≥2) v_j) ≤ L − 1, so the product of the monomials is t^(r(q − 1)) exactly on the solutions of the equation. Reading off the coefficient of t^(r(q − 1)) from the values at L distinct points of E is a linear functional (Lagrange interpolation); the shared L-label makes every site evaluate at the same point, one site also multiplying by the weight of that point. This is a restriction over E, giving R_A = T times the indicator of the equation.
4. *First specialisation.* On the support of R_A, (g − h)² = g² − h² − 2·Σ_(j≥2) h·v_j + 2(r − 1)·h·v₁, a sum of terms each depending on one site, since every site of I holds h. Scaling basis vectors by powers of a parameter and letting it tend to 0 (3.1(d) over E) puts R_B = T·[g = h]·[Σ_(j≥2) v_j = (r − 1)v₁] in the Zariski closure over E of the restrictions of R_A.
5. *Second specialisation.* On the support of R_B, Σ_(j≥2) (v_j − v₁)² = Σ_(j≥2) v_j² − (r − 1)v₁², again site-local, and the same argument puts R_C = T·[g = h]·[v₁ = ⋯ = v_r] in the closure of the restrictions of R_B. R_C is T′ ⊗ Δ_I(q) after grouping.
6. R_A, R_B and R_C have coefficients in K, so 3.3, applied three times, gives H(T′) + δ(I)·log₂ q ≤ H(T) + δ(I ∪ {z})·log₂ L.
7. Apply this to the m-th powers, whose label has q^m values and L_m ≤ 2r·q^m, divide by m and let m → ∞.

**Checks.**

- *Exponents.* The three exponents in step 3 are nonnegative and add up to r(q − 1) + g − h + (r − 1)v₁ − Σ_(j≥2) v_j, whose largest value is 2r(q − 1).
- For the finite model of the flattening rank across A, δ(S) is 1 when S meets both A and its complement and 0 otherwise. Take I ⊆ A, z and z′ outside A, i ∈ I and T = E_iz′(q) ⊗ Δ_I(q), whose marked legs are those of the label. The wire crosses the cut and the label does not, so H(T) = log₂ q; T′ adds a leg at z to the label, which then crosses too, so H(T′) = 2·log₂ q, and δ(I ∪ {z}) − δ(I) = 1: (b) holds with equality. With z in A instead, H(T′) = H(T) and the increment is 0.
- *Degenerate.* For q = 1 both sides of (b) are H(T).

### 7.3 Intersecting submodularity

The shared-bit price δ of a price system is intersecting submodular: δ(A ∪ {z}) − δ(A) ≤ δ(I ∪ {z}) − δ(I) for nonempty I ⊆ A and z ∉ A. Locator: OAI26 Proposition 5.2 (pp. 23–24).

*Needs:* 7.1, 7.2.

Route: apply 7.2(b) to T = Δ_A(q), with its legs at the sites of I marked and its legs at A ∖ I as further legs, and T′ = Δ_(A∪{z})(q); divide by log₂ q and use 7.1.

**Checks.**

- *Non-example.* δ is never submodular once some distance is positive: δ({x, y}) + δ(∅) = d(x, y) > 0 = δ({x}) + δ({y}).
- For the finite model of the flattening rank across a cut, δ(S) is 1 when S meets both sides and 0 otherwise. If S ∩ S′ is nonempty and on one side while S ∪ S′ meets both, then S or S′ contains a point on the other side as well as the common point, so the law holds.

### 7.4 The triangle bound

For every price system and points a, b, c, 2δ({a, b, c}) ≤ d(a, b) + d(b, c) + d(c, a). So copying a label held at a and b to z costs at most (d(a, z) + d(z, b) − d(a, b))/2 per bit, and nothing when d(a, z) + d(z, b) = d(a, b). Lean: `PriceSystem.sharedBitPrice_laws`, which states 7.2(a), 7.3 and the triangle bound together, for every price system on a pseudometric space.

Locators: OAI26 Section 5.1, the paragraph after Proposition 5.2 (pp. 24–25); Str87 Corollary 6.7 (p. 439).

*Needs:* 1.2, 3.4, 3.5, 4.3, 5.2, 7.2.

Route: if two of the points coincide the bound is d(a, c) ≤ d(a, c). Otherwise take the finite model on S = {a, b, c} (5.2); if δ(S) = 0 there is nothing to prove. By 1.2, ⟨h, h, h⟩ ≈ E_ab(h) ⊗ E_bc(h) ⊗ E_ca(h) on S, and by 3.5 and 3.4, δ(S)·log₂(h(h + 1)/2) ≤ (d(a, b) + d(b, c) + d(c, a))·log₂ h. Divide by log₂ h and let h → ∞. The copying bound is 7.2(b) with I = {a, b} and δ({a, b}) = d(a, b).

**Checks.**

- *Equality of the bounds.* In a finite metric tree the spanned subtree of three points is a tripod of total length half the perimeter, so there the tree bound of 5.1 and the triangle bound give the same value.
- For the finite model of the flattening rank across A = {a}: d(a, b) = d(a, c) = 1, d(b, c) = 0 and δ({a, b, c}) = 1, so 2 ≤ 2.
- *Degenerate.* If b lies between a and c, that is d(a, b) + d(b, c) = d(a, c), the bound reads δ({a, b, c}) ≤ d(a, c), and 7.2(a) gives δ({a, b, c}) ≥ δ({a, c}) = d(a, c), so equality holds.

### Examples

Spanned subtrees of finite metric trees; finite models of flattening ranks; labels Δ_A(q) and their copies.

### Dependencies

7.1 uses the Tau Ceti predicate `TauCeti.IsSubmodular`. 7.2 uses 1.2, 1.4, 3.1(d), 3.3, 4.2, 5.1, 5.2 and Mathlib's Lagrange interpolation and rational functions. 7.3 uses 7.1 and 7.2. 7.4 uses 1.2, 3.4, 3.5, 4.3, 5.2 and 7.2.

## Layer 8: The first intrinsic volume of finite point sets

### 8.1 W of a finite point set

Let E be a real inner product space and S ⊆ E a nonempty finite set. For a finite-dimensional subspace V ⊇ S and a linear isometry e : V → `EuclideanSpace ℝ (Fin d)`, set W(S) = V₁(conv e(S)), the first intrinsic volume `intrinsicVolume 1` of IntegralGeometryOfConvexBodies §1.2 applied to the convex hull `convexHull`. OAI26 Section 5.2 (p. 25) defines W through a Gaussian formula, which is not used here. The Lean definition `firstIntrinsicVolume` takes V to be the linear span of S, of dimension d, and e the coordinates in Mathlib's `stdOrthonormalBasis` of V, and is the Tau Ceti intrinsic volume `TauCeti.intrinsicVolume 1` of e(conv S), the pinned form of the definition of IntegralGeometryOfConvexBodies §1.2. For d ≥ 1 that is the coefficient of r^(d−1) in the Steiner polynomial `TauCeti.steinerPolynomial`, the interpolant of r ↦ vol_d(conv e(S) + r·B) at r = 0, 1, …, d, divided by the volume κ_(d−1) of the unit ball of dimension d − 1; it is V₁ by the Steiner formula vol_d(M + r·B) = Σ_j κ_(d−j)·V_j(M)·r^(d−j) (IntegralGeometryOfConvexBodies §1.2). For d = 0, that is S = {0}, it is 0. Proved here:

- W(S) does not depend on V, d or e.
- W is monotone and nonnegative, invariant under affine isometric embeddings, positively homogeneous, additive under Minkowski sums, W(S + S′) = W(S) + W(S′), and continuous for the Hausdorff distance of hulls in a fixed finite-dimensional subspace.
- W({a, b}) = ‖a − b‖, and W({a, b, c}) = (‖a − b‖ + ‖b − c‖ + ‖c − a‖)/2 in every dimension, degenerate triangles included.
- In a subspace of dimension d ≥ 1 containing S, W(S) = c_d·∫ h_S dσ, where h_S(u) = max_(s∈S) ⟨s, u⟩ is the support function, σ the uniform probability measure on the unit sphere and c_d = d·κ_d/κ_(d−1).

*Needs:* IntegralGeometryOfConvexBodies §§1.2 (`intrinsicVolume`), 1.3 (`intrinsicVolume_linearIsometry`, `intrinsicVolume_image_affineIsometryEquiv`, `intrinsicVolume_smul`), 1.4 (`intrinsicVolume_of_subset_affineSubspace`, `surfaceArea_eq`), 2.1 (`isHausdorffContinuous_intrinsicVolume`), 5.2 (`intrinsicVolume_nonneg_and_mono`), 5.3 (`intrinsicVolume_one_eq_meanWidth`); MeanWidthAndCauchyFormulas §1.1 (`realSupportFunction_spec`) and §3.1 (`meanWidth_spec`); Tau Ceti `TauCeti.intrinsicVolume` (the Lean definition) with its motion invariance `TauCeti.intrinsicVolume_image_affineIsometryEquiv`, and `Set.meanWidth_eq_two_mul_integral_realSupportFunction`, `Set.meanWidth_add` and `Set.realSupportFunction_add_of_bddAbove` (the mean width is twice the average support function and additive, and support functions add), proved for a mean width and a support function with the bodies of those of MeanWidthAndCauchyFormulas; Mathlib `convexHull`, `EuclideanSpace`, `stdOrthonormalBasis`.

Routes: two choices of (V, e) are compared inside V + V′, where they differ by a linear isometry and an inclusion of Euclidean spaces (IntegralGeometryOfConvexBodies §1.3). Monotonicity is 5.2 there for the hulls. Minkowski additivity and the integral formula come from 5.3 there with MeanWidthAndCauchyFormulas §3.1 (the mean width is twice the average support function and additive) and §1.1 (support functions add). A segment lies in a line, where V₁ is its length (1.4 there); a nondegenerate triangle spans a plane, where 2V₁ is the length of its boundary (`surfaceArea_eq` with d = 2), and a degenerate one is a segment whose length is half the perimeter.

**Checks.**

- The unit square has W = 2, half its perimeter.
- The regular tetrahedron of side 1 has W = 6·(π − arccos(1/3))/(2π) ≈ 1.8245: each of its six edges contributes its length times its exterior angle π − arccos(1/3) over 2π. The same formula gives 3 for the unit cube.
- *Normalisation.* For S = {0, e} with ‖e‖ = 1, the integral formula in dimension 1 gives c₁·(1/2)·1 = 2·(1/2) = 1 = W(S), with κ₁ = 2 and κ₀ = 1.

### 8.2 Triangle support functions are dense

For D ≥ 1, the support functions u ↦ max(⟨a, u⟩, ⟨b, u⟩, ⟨c, u⟩) of the triangles of `EuclideanSpace ℝ (Fin D)`, degenerate ones included, restricted to the unit sphere, span a dense subspace of the continuous functions on the sphere with the uniform norm. This is classical.

Locators: OAI26 Lemma 5.4 (p. 26); Schneider's triangle theorem as recalled in SS07 (pp. 2–3, with the approximation criterion for support functions on p. 2) and SS07 Theorem 2 (pp. 3–4).

*Needs:* Mathlib `geometric_hahn_banach_closed_point`, `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`, `ProbabilityTheory.gaussianReal`; Tau Ceti `StrongDual.exists_unique_vectorMeasure_regular`.

Route:

1. If the span is not dense, Hahn–Banach gives a nonzero continuous functional vanishing on it, and the Tau Ceti Riesz representation writes it as integration against a regular signed measure μ on the sphere.
2. *Hemispheres.* For s > 0, (max(0, ⟨v, u⟩, s⟨w, u⟩) − max(0, ⟨v, u⟩))/s tends to 1{⟨v, u⟩ ≤ 0}·max(0, ⟨w, u⟩) as s → 0, boundedly by ‖w‖. Both maxima are support functions of triangles, the second a degenerate one, so μ annihilates each quotient and, by dominated convergence, the limit. Since max(0, x) + max(0, −x) = |x|, adding the limits for w and for −w gives ∫ |⟨w, u⟩| dν(u) = 0 for every w, where ν is μ restricted to the closed hemisphere {⟨v, ·⟩ ≤ 0}.
3. *Even moments.* Average over w = y + G with G a standard Gaussian vector. For a unit vector u, E|⟨y + G, u⟩| = b(⟨y, u⟩) with b(t) = E|g + t| for a standard normal g. b is even and analytic with b″ = 2φ, φ the normal density, so all its even Taylor coefficients are nonzero. Replacing y by λy and comparing coefficients gives ∫ ⟨y, u⟩^(2k) dν(u) = 0 for all y and k.
4. By polarisation the powers ⟨y, ·⟩^(2k) span the homogeneous polynomials of degree 2k; with ‖u‖² = 1 and Stone–Weierstrass, applied to f and to f(−·), ν annihilates every even continuous function. So ν(−B) = −ν(B), and ν vanishes on the open hemisphere {⟨v, ·⟩ < 0}, whose antipode carries no mass of ν.
5. The open hemispheres {±u_i > 0} cover the sphere, so μ = 0, a contradiction.

**Checks.**

- D = 1: the sphere is {±1} and the support function of {a, b, c} takes the values max(a, b, c) at 1 and −min(a, b, c) at −1, which span ℝ².
- *Non-example.* Segments do not suffice for D ≥ 2: the odd part of max(0, ⟨v, ·⟩) is ⟨v, ·⟩/2, so every uniform limit of combinations of support functions of segments and points has a linear odd part, while u ↦ u₁³ is odd and not linear on the sphere (on the circle, cos³θ = (3cos θ + cos 3θ)/4).
- The limit in step 2: if ⟨v, u⟩ > 0 the quotient is eventually 0; if ⟨v, u⟩ ≤ 0 it equals max(0, ⟨w, u⟩) for every s > 0.

### 8.3 The five laws characterise W

Let E be a real inner product space, C ⊆ E convex, and δ a real function on the finite subsets of C that is monotone and intersecting submodular and satisfies:

- (i) *joint convexity:* δ({(1 − t)p_k + t·p′_k : k}) ≤ (1 − t)·δ({p_k : k}) + t·δ({p′_k : k}) for every nonempty finite family of pairs (p_k, p′_k) in C × C and every t ∈ [0, 1];
- (ii) δ({a, b}) = ‖a − b‖ for a, b ∈ C;
- (iii) δ({a, b, c}) ≤ (‖a − b‖ + ‖b − c‖ + ‖c − a‖)/2 for a, b, c ∈ C.

Then δ(S) = W(S) for every nonempty finite S ⊆ C. Lean: `eq_firstIntrinsicVolume`, for a real function on all finite subsets of E whose hypotheses are required on the finite subsets of C. Consequently, if H is a price system on C with the Euclidean distance whose shared-bit price satisfies (i), its shared-bit price is W (by 7.2–7.4).

Locators: OAI26 Theorem 5.3 (pp. 25–26), whose proof contains steps 1 and 3–6 for a whole Euclidean space and homogeneous prices, and, in its last paragraph (p. 26) with the proof of Lemma 5.1 (p. 23), the limit h ↓ 0 of step 2, its translation invariance and the lower bound of step 7, for dilations about the origin of a whole Euclidean space. OAI26lib, file EuclideanPrice.lean, records the five laws on a subset of a real normed space as a structure; context only.

*Needs:* 7.1, 8.1, 8.2; for the consequence 7.2–7.4.

Route. Fix S. Everything happens in the affine span of S, which is finite-dimensional, so assume E finite-dimensional. δ({a}) = 0 by (ii), and δ ≥ 0 by monotonicity.

1. *Hull invariance and Lipschitz bound.* By (i) with the pairs (s, s), s ∈ S, y ↦ δ(S ∪ {y}) is convex on C. It equals δ(S) on S, so it is at most δ(S) on conv S, and by monotonicity δ(S ∪ Q) = δ(S) for finite Q ⊆ conv S. Intersecting submodularity with {x, x′} and (ii) show that moving one point by ε changes δ by at most ε, and that δ(T) is at most the length of any spanning tree of T.
2. *Blow-up.* Let y be in the relative interior of conv S and V the direction space of its affine span. For finite S′ ⊆ V, h ↦ δ(y + hS′) is convex for small h ≥ 0 (by (i)) and vanishes at 0, so D(S′) = lim_(h↓0) δ(y + hS′)/h exists. D is positively homogeneous and satisfies the five laws on all of V. It is translation invariant: s ↦ D(S′ + sv) is convex on ℝ (by (i)) and bounded above by the spanning-tree bound, hence constant.
3. *Minkowski subadditivity.* (i) for D with t = 1/2 and the family (2x, 2x′), (x, x′) ∈ M × M′, with homogeneity, gives D(M + M′) ≤ D(M) + D(M′). With hull invariance for D and a finite set Q whose hull contains the unit ball, D(M) ≤ D(M′) + ε·D(Q) whenever conv M ⊆ conv M′ + ε·conv Q, so D is Lipschitz for the Hausdorff distance of hulls.
4. *Segments.* D(M + {0, v}) ≤ D(M) + ‖v‖ by step 3. Conversely, M + {0, v, …, Nv} is the union of the translates M + {jv, (j + 1)v}, consecutive ones meeting in M + (j + 1)v; intersecting submodularity and translation invariance give N·D(M + {0, v}) − (N − 1)·D(M) ≥ D(M + {0, …, Nv}) ≥ N‖v‖, by monotonicity and (ii). Let N → ∞.
5. *Triangles.* For a triangle T = {a, b, c}, the hull of T + (−T) is the hull of the sum of the edge sets {0, a − b}, {0, b − c}, {0, c − a}: both support functions at u are the range of ⟨a, u⟩, ⟨b, u⟩, ⟨c, u⟩. So step 1 (for D) and step 4 give D(M + T + (−T)) = D(M) + 2W(T). By step 3 and (iii), D(M + T + (−T)) ≤ D(M + T) + W(T) and D(M + T) ≤ D(M) + W(T). Hence D(M + T) = D(M) + W(T).
6. *Density.* By 8.2 in V, the support function of a finite M is a uniform limit of h_P − h_N with P and N Minkowski sums of triangles. Uniform closeness of support functions is Hausdorff closeness of hulls, so by steps 3 and 5 and the additivity and continuity of W (8.1), D(M) = W(M).
7. *Back to δ.* g(t) = δ(y + t(S − y)) is convex on [0, 1] with g(0) = 0 and right derivative D(S − y) = W(S) at 0, so δ(S) = g(1) ≥ W(S). For the upper bound, g is Lipschitz (step 1), hence continuous at 1, and it suffices that g′₊(t) ≤ W(S) for t ∈ (0, 1). Let s₁, …, s_m be the points of S and s_k^t = y + t(s_k − y), a relative interior point. For small h > 0 and large R with hR ≤ t, adjoin to y + t(S − y) the finite sets Q_k = s_k^t + hR(S − s_k), which lie in its hull (free by step 1), and then the points s_k^(t+h) one at a time. By diminishing increments each step costs at most δ(Q_k ∪ {s_k^(t+h)}) − δ(Q_k). The blow-up at s_k^t (steps 2–6 there) evaluates this as h·(W(R(S − s_k) ∪ {s_k − y}) − W(R(S − s_k))) + o(h), the o(h) being for one fixed configuration. So g′₊(t) ≤ Σ_k (W(R(S − s_k) ∪ {s_k − y}) − W(R(S − s_k))) for every R.
8. *R → ∞.* By 8.1 the k-th term is c·∫ max(0, ⟨s_k − y, u⟩ − R·h_(S−s_k)(u)) dσ(u), and h_(S−s_k) ≥ 0. As R → ∞ the integrand tends, boundedly, to ⟨s_k − y, u⟩ on the normal cone N_k of conv S at s_k, where h_(S−s_k) vanishes and ⟨s_k − y, u⟩ = h_(S−y)(u) ≥ 0, and to 0 elsewhere. The cones N_k cover the sphere and overlap in a null set, so the sum tends to c·∫ h_(S−y) dσ = W(S).

**Checks.**

- *W satisfies the five laws* on every convex C: monotonicity and (ii)–(iii) by 8.1; intersecting submodularity because h_(A∪B) = max(h_A, h_B) and h_(A∩B) ≤ min(h_A, h_B) pointwise when A ∩ B is nonempty; joint convexity because the support function of the family {(1 − t)p_k + t·p′_k} is at most (1 − t)h_P + t·h_P′.
- *Non-example: the diameter* satisfies monotonicity, (i), (ii) and (iii) but not intersecting submodularity: for p = (0, 0), q = (1, 0), x = (1/2, √3/2), y = (1/2, −√3/2), A = {p, q, x} and B = {p, q, y}, diam(A ∪ B) + diam(A ∩ B) = √3 + 1 > 2 = diam A + diam B.
- *Without (i), on a finite configuration.* On the vertices a, b, c of an equilateral triangle of side 1 and its centre p, the length of the spanned subtree of the star tree with legs 1/2, 1/2, 1/2 at a, b, c and 1/√3 − 1/2 at p reproduces all six distances, is monotone and intersecting submodular and meets (iii) with equality, but equals 3/2 + 1/√3 − 1/2 = 1 + 1/√3 ≈ 1.577 on {a, b, c, p}, where W = 3/2. So on a finite configuration the four other laws do not give the hull invariance of step 1; no extension of this function to the closed triangle keeping those laws is claimed.
- *Tetrahedron.* Intersecting submodularity and (iii) alone give only δ ≤ 3/2 + 3/2 − 1 = 2 on the vertices of a regular tetrahedron of side 1, where W ≈ 1.8245: the upper bound of step 7 genuinely uses (i).

### Examples

Segments, triangles, the unit square, the regular tetrahedron and the cube; support functions of degenerate triangles; the diameter; spanned subtrees of a star.

### Dependencies

8.1 uses IntegralGeometryOfConvexBodies §§1.2–1.4, 2.1, 5.2 and 5.3, MeanWidthAndCauchyFormulas §§1.1 and 3.1, the Tau Ceti intrinsic volumes, mean width and support functions, and Mathlib's convex hulls and Euclidean spaces. 8.2 uses Mathlib's Hahn–Banach and Stone–Weierstrass theorems and Gaussian measures, and the Tau Ceti Riesz representation of the dual of C(X). 8.3 uses 7.1, 8.1 and 8.2, and 7.2–7.4 for its consequence.

## Layer 9: Four sites and three sites

### 9.1 The crossing tensor and its exact resolution

Take parties 1, 2, 3, 4; the Lean statements number them 0, 1, 2, 3 in `Fin 4`, party i here being i − 1 there. For w ≥ 1 the crossing tensor X_w is the product of the wires 1–3 and 2–4 of level 2^w: index set {0, 1}^w at every party, coordinate 1 when x₁ = x₃ and x₂ = x₄, and 0 otherwise; X_w ≈ X₁^⊗w. Let Y₁ = E_12(2) ⊗ E_34(2) and Y₂ = E_23(2) ⊗ E_41(2). A square term of widths (u, v) over K is a tensor of the format of X_w that is a restriction of Y₁^⊗u ⊗ Y₂^⊗v; equivalently, a contraction of four tables t₁(x₁, i, b), t₂(x₂, i, a), t₃(x₃, j, a), t₄(x₄, j, b) with i, j ranging over u-bit and a, b over v-bit labels. Its load is u + v. Over every commutative ring, X_w is a sum of 2^w square terms with u + v = w whose tables have entries 0 and ±1.

*Needs:* 1.2, 1.4.

Route: for one bit, the binor identity [x₁ = x₃][x₂ = x₄] = [x₁ = x₄][x₂ = x₃] + ε(x₁, x₂)·ε(x₃, x₄) holds, with ε the 2 × 2 matrix with ε(0, 1) = 1, ε(1, 0) = −1 and zero diagonal. The first term is Y₂, of widths (0, 1); the second is a restriction of Y₁ through the factorisation of ε by matrices with entries 0 and ±1, of widths (1, 0). The w-th tensor power expands into 2^w products, each ≈ a restriction of Y₁^⊗u ⊗ Y₂^⊗v with u + v = w.

**Checks.**

- *The binor identity, coordinate by coordinate.* Both sides are 1 at (0, 0, 0, 0) and (1, 1, 1, 1); at (0, 1, 0, 1) the left side is 1, the first term 0 and ε(0, 1)ε(0, 1) = 1; at (0, 1, 1, 0) the left side is 0, the first term 1 and ε(0, 1)ε(1, 0) = −1; at (1, 0, 1, 0) and (1, 0, 0, 1) symmetrically; at the ten other coordinates all three terms vanish.
- *Flattening ranks.* Across 12|34, 14|23 and 13|24, X_w has flattening ranks 4^w, 4^w and 1, and a square term of widths (u, v) has flattening rank at most 4^v and 4^u across the first two. So rank counting asks only for some term with u near 0 and some with v near 0.

### 9.2 The four-point criterion

The crossing has cheap resolutions over K if for every natural number D ≥ 1 and all large w, X_w is a sum of at most 2^(w/D) square terms over K of load at most w. This holds if and only if every spectral point F on four parties over K satisfies d_F(1, 3) + d_F(2, 4) ≤ max(d_F(1, 2) + d_F(3, 4), d_F(2, 3) + d_F(1, 4)), where d_F is the wire pseudometric of log₂ F. Since relabelling the parties maps spectral points to spectral points, this says that the wire pseudometric of every spectral point on four parties over K satisfies the four-point condition. Lean: `HasCheapResolutions` is the definition, written with the power X₁^⊗w, which has the format of X_w and is ≈ X_w, and `hasCheapResolutions_iff` is the criterion. OAI26lib, file Tensor/Tropical/Crossing.lean, derives in its own setting, from the four-point condition for every modular price on four sites, a resolution of the crossing into the two other pairings: a form of the direction "if"; context only.

*Needs:* 1.1, 1.2, 1.4, 2.2, 4.3, 9.1.

Route:

1. *Only if.* A square term of load at most w is a restriction of Y₁^⊗u ⊗ Y₂^⊗v, so N terms give F(X_w) ≤ N·max(F(Y₁), F(Y₂))^w by 1.4(c). Since log₂ F(X₁) = d_F(1, 3) + d_F(2, 4), and likewise for Y₁ and Y₂, N ≤ 2^(w/D) gives the inequality up to 1/D; let D → ∞.
2. *If.* Fix k and let Z_k be the direct sum over u + v = k of Y₁^⊗u ⊗ Y₂^⊗v. At every spectral point F(X_k) ≤ F(Z_k) < F(Z_k ⊕ Z_k), so 2.2 gives K₀ with X_k^⊗m ≤ K₀·(Z_k ⊕ Z_k)^⊗m for every m ≥ 1.
3. (Z_k ⊕ Z_k)^⊗m is ≈ a direct sum of (2(k + 1))^m blocks Y₁^⊗u ⊗ Y₂^⊗v with u + v = km, and a restriction from a direct sum is a sum of restrictions of its blocks, because mixed index tuples vanish. So X_(km) is a sum of K₀·(2(k + 1))^m square terms of load km.
4. For w = km + s with s < k, multiply by the 2^s square terms of X_s from 9.1. Given D, choose k with log₂(2(k + 1))/k < 1/D; then K₀·2^k·(2(k + 1))^(w/k) ≤ 2^(w/D) for all large w.
5. *Relabelling.* For a permutation π of the parties, F ∘ π_* is a spectral point, since π_* commutes with ⊕ up to ≈ for a bijection π (1.1), and d_(F∘π_*)(i, j) = d_F(π i, π j), so the inequality for every F and the one pairing gives it for all three pairings, which is the four-point condition.

**Checks.**

- *Flattening ranks.* For F the flattening rank across A, d_F is the cut pseudometric of A, and it satisfies the four-point condition: for A = {1, 3} the left side is 0, for A = {1, 2} the sums d(1, 3) + d(2, 4), d(1, 2) + d(3, 4) and d(2, 3) + d(1, 4) are 2, 0 and 2, and for A = {1} all three sums are 1.
- *A Euclidean obstruction.* For the corners 1, 2, 3, 4 of a unit square in cyclic order, d(1, 3) + d(2, 4) = 2√2 > 2 = d(1, 2) + d(3, 4) = d(2, 3) + d(1, 4). So a spectral point whose wire pseudometric is the Euclidean square would rule out cheap resolutions.
- *Degenerate.* The exact resolution of 9.1 has 2^w terms, which is at most 2^(w/D) only for D = 1: it gives the case D = 1 of the definition and nothing more.

### 9.3 Three sites

Every pseudometric d on three points a, b, c is a tripod metric, and this is Mathlib's, cited and not restated: for {x, y, z} = {a, b, c}, the Gromov product g_x = (d(x, y) + d(x, z) − d(y, z))/2, which is `Metric.gromovProduct x y z` with base point x, is nonnegative (`Metric.gromovProduct_nonneg`), d(x, y) = g_x + g_y for x ≠ y (`Metric.gromovProduct_add_gromovProduct₁₂`), and so g_a + g_b + g_c is the half perimeter s.

For a spectral point F on three parties over any field, the half perimeter s of d_F is at least 1. There is θ in the probability simplex on the three parties with F(E_xy(q)) = q^(θ_x+θ_y) for all x ≠ y and q ≥ 1 if and only if s = 1, and then θ_x = g_x for every x, the Gromov products of d_F.

Strassen's support functionals, defined in Str91 Sections 2–4, take these values on wires: Str91 Section 6 (pp. 161–162) computes them on ⟨2, 1, 1⟩, ⟨1, 2, 1⟩ and ⟨1, 1, 2⟩. They are background only and are not used.

*Needs:* 4.2, 4.3, 5.2, 7.4; Mathlib `Metric.gromovProduct`, `Metric.gromovProduct_nonneg`, `Metric.gromovProduct_add_gromovProduct₁₂`.

Route: log₂ F is a price of scale 1 (4.2), so F(E_xy(q)) = q^(d_F(x, y)) (4.3), and 7.4 for the finite model gives 2 ≤ 2s. Matching θ_x + θ_y = d_F(x, y) for all pairs forces θ = g, and θ is in the simplex exactly when s = 1.

**Checks.**

- For F the flattening rank across {a}: d_F(a, b) = d_F(a, c) = 1 and d_F(b, c) = 0, so s = 1 and θ = (1, 0, 0).
- *Non-example for four points.* The corners of a unit square are not a tree metric: the four-point condition fails (9.2).
- ⟨n, n, n⟩ is ≈ the product of three wires of level n around the triangle (1.2), so every θ as above gives the value n² on it, which is its flattening rank.

### Examples

The crossing tensor X₁ and its two square terms; cut pseudometrics on four points; the corners of a square; tripod metrics; flattening ranks on three parties.

### Dependencies

9.1 uses 1.2 and 1.4. 9.2 uses 1.1, 1.2, 1.4, 2.2, 4.3 and 9.1. 9.3 uses 4.2, 4.3, 5.2, 7.4 and Mathlib's Gromov products.

## Downstream consumers

ArithmeticTensorPrices and ArithmeticTensorPricesPartII, roadmaps on prices over valued and number fields, build on this one. ArithmeticTensorPrices uses grouping, labels and wires, placed tensors and the restriction calculus (1.1–1.4), prices and the normalisation lemma (4.1, 4.2), price systems (5.1), the upper price (6.1) with the rules (R1), (R3) and (R4) of 6.2 and (R10) of 6.4, W (8.1), the crossing tensor and its square terms (9.1) and the four-point criterion (9.2). ArithmeticTensorPricesPartII uses every layer.

Several results here extend the subjects of roadmaps on main, which do not depend on this one: 2.1 is the strict form of the duality theorem of AsymptoticSpectra, and 3.5 bounds every spectral point at its matrix multiplication tensor; 3.4 extends the flattening bound of BilinearComplexityAndBorderRank to every spectral point; 8.3 characterises the first intrinsic volume of IntegralGeometryOfConvexBodies by laws of a kind other than Hadwiger's; 7.1 and 7.3 give natural intersecting submodular functions that are not submodular, next to the submodular functions of MatroidOptimization. None of these roadmaps supplies anything beyond the sections listed under Exact supplier contracts below.

## Scope and ownership

This roadmap owns:

- grouping of tensors along maps of finite party types, padding, labels Δ_S(q), wires E_ab(q) and placed tensors;
- the restriction calculus (moving legs, ordinary sums, multiplexing, the slice restriction);
- strict comparison for every Strassen preorder and for tensors;
- the span lemma and the curve lemma for symmetric powers, closure in a fixed format, border restriction over an extension field, degenerations of arbitrary tensors and their bound at spectral points, and the combinatorial degeneration of ⟨h, h, h⟩;
- prices on finite party sets, the normalisation lemma, their laws, subset normalisation, ordinary sums, closure and the slice inequality for prices;
- price systems on pseudometric spaces, finite models, rescaling, pull-backs, restrictions, metric quotients and price embeddings;
- wire systems, exact and short supplies, the upper price, widths, the rules (R1)–(R10) and the half-perimeter width of closed paths;
- intersecting submodular set functions on the finite subsets of a type;
- the shared-bit laws: monotonicity, the copying inequality, intersecting submodularity and the triangle bound;
- W of finite point sets in real inner product spaces, the density of triangle support functions and the five-law characterisation;
- the crossing tensor, square terms, the exact resolution, the four-point criterion, and the three-site statement 9.3 on spectral points.

Not in this roadmap, and owned by no roadmap: limits of price systems and invariance under field extension (Str88 Theorem 3.10, p. 126; OAI26 Lemma 2.3 is the price form); insertion of a party on a segment, convexity of prices along segments and the shifted crossing decomposition; geodesic and CAT(0) extensions, the curvature of price spaces and the tensor-free metric theorem; duality between prices and the upper price, and closedness of upper-price sublevels; three-site prices over fields other than ℂ; price systems on the line; and the equivalences relating four-point defects and crossings to price systems on Euclidean spaces. An extension stating them is a Part II of this roadmap. The three-site price systems over ℂ built from quantum functionals would need, in addition, quantum functionals, which no roadmap owns: CVZ23 Corollary 3.31 proves that they are spectral points, through moment polytopes far above the present libraries. Also not treated: Strassen's support functionals, quantum functionals, moment polytopes, the laser method, the asymptotic subrank of tensors beyond the triangle bound, and the existence theorems of OAI26 (its Theorems 1.1 and 1.2 and its Parts II–III), on which nothing here depends. Prices over valued and number fields are outside this roadmap too; they are the subject of ArithmeticTensorPrices and ArithmeticTensorPricesPartII (Downstream consumers above).

Two classical statements are not treated because nothing here uses them: that Sym^n is spanned by the powers v^⊗n over an infinite field, and the restriction of ⟨n, n, n⟩ to a unit tensor through sets without three-term progressions (Behrend's route), for which 3.5 uses Strassen's degeneration instead.

Roadmaps that use nearby words do not own these objects. ContinuumRandomTrees §1.3 defines the four-point condition for metric spaces and proves that geodesic spaces satisfying it are real trees; CATZeroSpaces remarks on it, InjectiveMetricSpacesAndTightSpans uses a variant of it with a constant, HyperbolicGroups §1.1 states it with a constant δ for pseudometric spaces, and L1MetricsAndTheCutCone names it as not treated. 9.2 needs only its instance at the four parties, stated in the Conventions as an inequality between three numbers, so none of them is a supplier, and this roadmap defines no four-point predicate of its own. MatroidOptimization owns submodular set functions through the Tau Ceti `TauCeti.IsSubmodular`; 7.1 adds the intersecting variant on arbitrary types and compares the two.

Stated elsewhere and used here, not restated:

- Mathlib: the tripod decomposition of a pseudometric on three points through Gromov products (9.3).
- Tau Ceti: that every spectral point vanishes at 0 and is constant on ≈-classes (2.2).
- AsymptoticSpectra: Strassen preorders and the asymptotic preorder (1.1), the duality theorem (1.2), compactness of the spectrum and abstract rank (1.3), coordinate tensors, restriction and the Strassen preorder of restriction (3.1), flattening ranks as spectral points and matrix rank as the only spectral point on two parties (3.2), and the matrix multiplication tensor (3.3).
- BilinearComplexityAndBorderRank: approximate decompositions and border rank (2.1) and the tensor W (2.3).
- IntegralGeometryOfConvexBodies: intrinsic volumes (1.2), their invariance and independence of the dimension (1.3), lower-dimensional bodies (1.4), continuity (2.1), monotonicity (5.2) and V₁ as a multiple of the mean width (5.3).
- MeanWidthAndCauchyFormulas: support functions (§1.1) and the mean width (§3.1).

## Exact supplier contracts

### From Mathlib

- `Topology/MetricSpace/GromovProduct.lean`: `Metric.gromovProduct` (base point first), `Metric.gromovProduct_nonneg`, `Metric.gromovProduct_add_gromovProduct₁₂`.
- `Topology/MetricSpace/Basic.lean`: `SeparationQuotient.instMetricSpace`; `PseudoMetricSpace`, `SeparationQuotient`, `Isometry`.
- `RingTheory/Nullstellensatz.lean`: `MvPolynomial.zeroLocus`, `MvPolynomial.vanishingIdeal`.
- `Algebra/Polynomial/Roots.lean`: `Polynomial.eq_zero_of_infinite_isRoot`; `RatFunc`; `LinearAlgebra/Lagrange.lean`: `Lagrange.interpolate`.
- `Data/Sym/Card.lean`: `Sym.card_sym_eq_choose`; `Data/Nat/Choose/Multinomial.lean`: `Nat.multinomial`, `Finset.sum_pow_eq_sum_piAntidiag`.
- `Algebra/BigOperators/Fin.lean`: `finPiFinEquiv`; `Fintype.equivFin`; `Matrix.rank`.
- `LinearAlgebra/LinearIndependent/BaseChange.lean`: `linearIndependent_algebraMap_comp_iff` (vectors of a finite coordinate space over a domain R are linearly independent over R exactly when their images are over a domain S into which R maps injectively), used in 3.3 for a field extension E of K.
- `Analysis/LocallyConvex/Separation.lean`: `geometric_hahn_banach_closed_point`; `Topology/ContinuousMap/StoneWeierstrass.lean`: `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`; `Probability/Distributions/Gaussian/Real.lean`: `ProbabilityTheory.gaussianReal`.
- `Data/Nat/Cast/Defs.lean`: `Nat.unaryCast`, which the Tau Ceti carrier uses for unit tensors; `npowRec` (Lean core, `Init/Data/Zero.lean`, available through Mathlib), the powers of a type with 1 and multiplication.
- `Analysis/SpecialFunctions/Log/Base.lean`: `Real.logb`, the logarithm to base 2 of the Lean statements.
- `Analysis/Convex/Hull.lean`: `convexHull`; `Analysis/InnerProductSpace/PiL2.lean`: `EuclideanSpace`, `stdOrthonormalBasis`; `Submodule.span`, `Module.finrank`.
- `MeasureTheory/Measure/Haar/OfBasis.lean`: `measureSpaceOfInnerProductSpace`, the volume of a finite-dimensional real inner product space, through which `TauCeti.intrinsicVolume` measures the parallel sets in the Lean definition of W (8.1).

### From Tau Ceti

- `TauCeti/LinearAlgebra/CoordTensor/Basic.lean`: `TauCeti.CoordTensor` (dimensions `dim`, coordinates `coeff`; `+` is the direct sum and `*` the Kronecker product), `TauCeti.CoordTensor.restrictLE`, `TauCeti.CoordTensor.restrictLE_refl`, `TauCeti.CoordTensor.restrictLE.trans`, `TauCeti.CoordTensor.restrictLE.add`, `TauCeti.CoordTensor.restrictLE.mul`, `TauCeti.CoordTensor.antisymmRel_restrictLE_of_coeff_eq`, `TauCeti.CoordTensor.coeff_unaryCast`, `TauCeti.CoordTensor.restrictLE_unaryCast_iff`, `TauCeti.CoordTensor.tensorRank`, `TauCeti.CoordTensor.tensorRank_eq_sInf_restrictLE_unaryCast`.
- `TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean`: `Matrix.kroneckerPi`, the Kronecker product of a family of matrices, through which restriction acts on coordinate vectors (3.3).
- `TauCeti/LinearAlgebra/CoordTensor/BorderRank.lean`: `TauCeti.CoordTensor.HasBorderDecomposition`, `TauCeti.CoordTensor.borderRank`, `TauCeti.CoordTensor.borderRank_le_tensorRank`, `TauCeti.CoordTensor.borderRank_le_iff` (with at least one party, the border rank is at most r exactly when an approximate decomposition with r terms exists), used in 3.4.
- `TauCeti/Algebra/Order/AsymptoticSpectrum/StrassenPreorder.lean`: `TauCeti.IsStrassenPreorder`, `TauCeti.isStrassenPreorder_le`; `Spectrum.lean`: `TauCeti.asymptoticSpectrum`, `TauCeti.AsymptoticSpectrum.map_zero`, `TauCeti.AsymptoticSpectrum.map_eq_of_antisymmRel`, `TauCeti.AsymptoticSpectrum.map_unaryCast`, `TauCeti.AsymptoticSpectrum.map_npowRec`; `AsymptoticPreorder.lean`: `TauCeti.asympLE`.
- `TauCeti/Order/Lattice/Submodular.lean`: `TauCeti.IsSubmodular`.
- `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean`: `TauCeti.steinerPolynomial`, `TauCeti.intrinsicVolume` (in a real inner product space of finite dimension d, for j ≤ d the coefficient of r^(d−j) of the interpolant of r ↦ vol(M + r·B) at r = 0, 1, …, d, divided by the volume of the unit ball of dimension d − j, and 0 for j > d), the body of the Lean definition of W (8.1); `TauCeti.intrinsicVolume_image_affineIsometryEquiv` (invariance under affine isometries of the space, for every set), used in 8.1.
- `TauCeti/Analysis/Convex/MeanWidth.lean`: `Set.meanWidth_eq_two_mul_integral_realSupportFunction` (for a bounded set, the mean width is twice the average of the support function over the unit sphere), `Set.meanWidth_add` (additivity under Minkowski sums of nonempty bounded sets); `TauCeti/Analysis/Convex/SupportFunction.lean`: `Set.realSupportFunction_add_of_bddAbove` (additivity of the support function under Minkowski sums of nonempty sets bounded in the given direction); used in 8.1.
- `TauCeti/MeasureTheory/Integral/RieszMarkovKakutani/Dual.lean`: `StrongDual.exists_unique_vectorMeasure_regular` (every continuous linear functional on C(X, 𝕜), X compact Hausdorff, is integration against a unique regular scalar measure).

### From TauCetiRoadmap.AsymptoticSpectra

- 1.1: `IsStrassenPreorder` and `asympLE` (Tau Ceti carriers), used in 2.1.
- 1.2: `asymptoticSpectrum`, `asympLE_iff_forall_mem_asymptoticSpectrum`, used in 2.1.
- 1.3: `isCompact_asymptoticSpectrum`, used in 2.1; `abstractRank`, used in 2.2 through `abstractRank_restrictLE` (3.1).
- 3.1: `CoordTensor`, `restrictLE`, `tensorRank`, `isStrassenPreorder_restrictLE`, `abstractRank_restrictLE`, and the monotonicity of flattening ranks under restriction (proved in its route), used in Layers 1, 2, 4 and 6.
- 3.2: flattening ranks `flatRank`, `flatRank_mem_asymptoticSpectrum`, `asymptoticSpectrum_restrictLE_fin_two`, used in 1.1, 4.1, 5.1, 6.4 and the Checks.
- 3.3: `mmTensor`, used in 1.2 and 3.5.

### From TauCetiRoadmap.BilinearComplexityAndBorderRank

- 2.1: `IsBorderDecomp`, `borderRank`, `isBorderDecomp_spec`, on the Tau Ceti carrier, used in 3.4; Conventions, "Parties", for the junk value without parties.
- 2.2: `flatRank_le_borderRank` (with a nonempty set of parties, every flattening rank is at most the border rank), named in 3.4 as the case of flattening ranks of its bound; nothing rests on it.
- 2.3: `wTensor`, `tensorRank_wTensor` (tensor rank 3, border rank 2), used in 3.4; the first Check of 3.2 names W, which it writes out in coordinates.

### From TauCetiRoadmap.IntegralGeometryOfConvexBodies

- 1.2: `intrinsicVolume`, used in 8.1.
- 1.3: `intrinsicVolume_linearIsometry`, `intrinsicVolume_image_affineIsometryEquiv`, `intrinsicVolume_smul`, used in 8.1.
- 1.4: `intrinsicVolume_of_subset_affineSubspace`, `surfaceArea_eq`, used in 8.1 for segments and triangles.
- 2.1: `isHausdorffContinuous_intrinsicVolume`, used in 8.1 and 8.3.
- 5.2: `intrinsicVolume_nonneg_and_mono`, used in 8.1.
- 5.3: `intrinsicVolume_one_eq_meanWidth`, used in 8.1 and 8.3.

### From TauCetiRoadmap.MeanWidthAndCauchyFormulas

- §1.1: `realSupportFunction`, `realSupportFunction_spec` (additivity under Minkowski sums, Lipschitz bound), used in 8.1 and 8.3.
- §3.1: `meanWidth`, `meanWidth_spec` (twice the average support function, additive, monotone, motion invariant), used in 8.1 and 8.3.

## References

- [OAI26] OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, preprint dated November 24, 2026, in the authors' repository openai/math; not peer reviewed. Printed page numbers.
- [OAI26lib] OpenAI, the formal library accompanying [OAI26] in the same repository (folders lean/OAI/LinearAlgebra/SpectralBooks and lean/OAI/NumberTheory/Transcendence/Tensor); machine-written, context only.
- [Str87] V. Strassen, *Relative bilinear complexity and matrix multiplication*, J. reine angew. Math. 375/376 (1987), 406–443.
- [Str88] V. Strassen, *The asymptotic spectrum of tensors*, J. reine angew. Math. 384 (1988), 102–152.
- [Str91] V. Strassen, *Degeneration and complexity of bilinear maps: some asymptotic spectra*, J. reine angew. Math. 413 (1991), 127–180.
- [Fri21] T. Fritz, *A generalization of Strassen's Positivstellensatz*, Comm. Algebra 49 (2021), 482–499; arXiv:1810.08667v6, whose numbering is used.
- [CHNVZ25] M. Christandl, K. Hoeberechts, H. Nieuwboer, P. Vrana, J. Zuiddam, *Asymptotic tensor rank is characterized by polynomials*, Proceedings of the 57th Annual ACM Symposium on Theory of Computing (2025), 750–755; arXiv:2411.15789v2, whose numbering is used.
- [CVZ23] M. Christandl, P. Vrana, J. Zuiddam, *Universal points in the asymptotic spectrum of tensors*, J. Amer. Math. Soc. 36 (2023), 31–79; arXiv:1709.07851v3, whose numbering is used.
- [CVZ19] M. Christandl, P. Vrana, J. Zuiddam, *Asymptotic tensor rank of graph tensors: beyond matrix multiplication*, Comput. Complexity 28 (2019), 57–111; arXiv:1609.07476v2, whose numbering is used.
- [SS07] R. Schneider, F. E. Schuster, *Rotation invariant Minkowski classes of convex bodies*, Mathematika 54 (2007), 1–13; arXiv:1207.7286v1, whose numbering is used.

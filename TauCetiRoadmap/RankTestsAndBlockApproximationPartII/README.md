# Roadmap: rank tests and block approximation, Part II — codes, frames and the extraction of tuples

**Summary.** The end goal is two theorems in positive characteristic that DivisorClassesOnSurfacesOverFiniteFields states given named inputs: over a finite field, the classes of line bundles span the Frobenius-fixed part of the ℓ-adic H²(1) of every smooth projective scheme of dimension at most 2, for ℓ prime to the characteristic; and over a global function field, every abelian variety has a finite Tate–Shafarevich group and satisfies the Birch–Swinnerton-Dyer formula for the rank and the leading coefficient. The extraction theorem proved here reaches them through the compression of jets of TwistedBundlesAndHermitianPencilsPartIV, which TwistedBundlesAndHermitianPencilsPartV uses to derive the exclusion statement from which TwistedBundlesAndHermitianPencils deduces the first theorem. The theorem is the linear algebra of the recovery of frames from branch sections in the unrefereed, machine-written manuscript on which those inputs rest; nothing here asserts the inputs.

Fix a field k and an integer d ≥ 2. A *corner* is a vector space J over k with two endomorphisms x and t; when they commute and x^m = 0 and t^B = 0, it is a module over A_(m,B) = k[x, t]/(x^m, t^B). A *code* is a space of sections with linear evaluations into 2d corners. A setup fixes naturals c, h, L, N and b with h ≥ 1, L ≥ d(h + 6), N ≥ 1 and b ≥ (2ch + 2)(1 + dhL)N, and puts P = b², m = hP and B = LP. A code is *good of rank r* when its corners are free of rank r over A_(m,B), its space of sections is not too large, and its sections interpolate any prescribed values modulo every allowed staircase of cutoffs. This roadmap proves that, over a field with at least 2d elements, a good code determines, up to an error 1/N, a tuple of endomorphisms in the sense of RankTestsAndBlockApproximation, with one endomorphism for each letter of [d] × [h] × [L].

The headline theorems:

- *Free corners.* Let x and t commute on a finite-dimensional J, with x^m = 0, t^B = 0 and mB > 0, let J have dimension rmB and J/(xJ + tJ) dimension at most r. Then J is free of rank r over A_(m,B). For every κ : [m] → ℕ, the quotient of J by the staircase Σ_i x^i t^κ(i) J has dimension r·Σ_i min(B, min_(i′≤i) κ(i′)).
- *Goodness*, over every field. A code of the right size that interpolates layer by layer is good. Goodness passes to extensions whose corners obey the laws and to finite products, with the ranks added, and to iterated extensions of n copies, with the rank multiplied by n.
- *Extraction.* Let k have at least 2d elements, for instance be infinite. Then there is a map E from codes to tuples with five properties:
  - a code good of rank r gives a tuple of dimension rP²;
  - a code good of rank r frames the tuple it gives;
  - two codes good of rank r that agree give (1/N)-near tuples;
  - E of a finite product of good codes is (1/N)-near the product of the values of E;
  - if E of an iterated extension of copies of a good code A is approximable over a repertoire with error e, then E(A) is approximable over it with error e + 1/N.
- *Common complements.* If a field has more elements than there are maps, finitely many surjective linear maps from one space onto spaces of one finite dimension are all bijective on some subspace.

RankTestsAndBlockApproximation supplies the language of the extraction theorem: tuples, their short exact sequences, nearness and approximability over a repertoire. Tau Ceti's standard-monomial bases give the basis of A_(m,B) by the monomials x^i t^j with i < m and j < B, on which the corners rest. The corners also use the length test for freeness of DeformationAndDerivedPatchingAlgebra and the monomial ideals of truncated polynomial rings, with their annihilators, of ZeroDimensionalIdeals. Mathlib supplies the avoidance of finitely many proper subspaces. TwistedBundlesAndHermitianPencilsPartIV builds codes from sheaves at marked points and applies the extraction theorem to compress jets.

## How to read the build

Layer 1 below proves two general facts of linear algebra that later layers use in special cases: common complements of finitely many subspaces, and transport along equal kernels. Layer 2 treats corners, their staircases and tails, and coarse corners. A corner of the right size is free by the length test for freeness, and its staircase quotients are those of the monomial ideals of truncated polynomial rings. The formal library reaches both in two variables by counting dimensions, in the coordinates that freeness gives, and these direct routes are written out too. Layer 3 defines setups, codes, framing, agreement and extractors. Layer 4 proves the goodness half of the theory. Layer 5 cuts strips out of a good code and chooses frames. These give a tuple, which is shown to depend on the choices only up to (1/N)-nearness, and to be compatible with extensions and direct sums. Layer 6 descends approximability along iterated extensions, proves the extraction theorem, and derives its consequences. The size of the field is used in one place only, the existence of frames (5.3).

## Conventions

- **Fields and spaces.** k is a field, arbitrary unless a statement says otherwise. Spaces are k-vector spaces and maps are k-linear. dim is Mathlib's `Module.finrank`, and every space whose dimension is used is finite-dimensional. #k is the cardinality of k, possibly infinite, so #k ≥ 2d holds for every infinite field. The length of a module M over a ring A is length_A(M) (Mathlib `Module.length`, with values in ℕ ∪ {∞}).
- **Numbers.** [n] = {0, …, n − 1}. a ∸ b is truncated subtraction, 0 when a ≤ b. [σ = τ] is 1 when σ = τ and 0 otherwise.
- **Tuples.** Tuples on an alphabet, their maps, isomorphisms (≅) and short exact sequences, products Π and ×, copies t^I, repertoires and their size, δ-nearness, and approximability over a repertoire with error e are those of RankTestsAndBlockApproximation §§1.1–1.3. They are used with the facts stated there:
  - isomorphic tuples are 0-near;
  - nearness composes, with the errors added;
  - nearness is symmetric and passes to products of termwise near families;
  - approximability passes to isomorphic tuples, to larger errors and to copies.

  The zero tuple 0 has the zero space.
- **Sites and letters.** d ≥ 2 throughout. The 2d sites are Y_i and W_i for i < d. For a setup (3.1) the letters are Λ = [d] × [h] × [L], written (i, a, b).
- **Universes.** Spaces of corners, of sections and of tuples, and index types, live in the lowest universe, as in RankTestsAndBlockApproximation.
- **Reading the library.**
  - OAI26lib is the formal library of the repository openai/math at commit 25d68c0. Module paths are under lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests.
  - Its names map to this roadmap as follows:
    - Catalog is a repertoire and App is approximability.
    - Corner.square is the quotient map sq_n of 2.1 and Corner.stair is the staircase.
    - Setup.l is L.
    - Code.Frames is framing (3.4), Code.Frame is a frame (5.3) and Extractor is an extractor (3.5).
    - Its class Extraction bundles 4.1, 4.2, 4.4, 4.3 and the existence of an extractor over infinite fields.
  - The following have no counterpart in the library, and their statements and routes are given in full, here or in DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5:
    - the general statement 1.1 (the library has its case of an infinite field and a finite-dimensional space);
    - the general statement 1.2 (the library has its case of X and Y finite-dimensional of the same dimension);
    - the length test for freeness (DeformationAndDerivedPatchingAlgebra §7.11) and the monomial ideals of truncated polynomial rings (ZeroDimensionalIdeals §2.5); the library proves consequences of them for A_(m,B) by a count of dimensions (Full.head, Full.info);
    - the staircases and tails of 2.4 for every κ and every n;
    - frames and extractors over finite fields with at least 2d elements;
    - the isomorphism t^I ≅ t of 6.1 for I a point.
  - Transport along equal kernels (1.2), for X and Y finite-dimensional of the same dimension, is the library's statement Extraction/Near.lean, gauge, with the same hypotheses.
  - The library is machine-written and unrefereed. It proves each statement at its Locator in the library's form, apart from the forms listed above as having no counterpart there. Every route below is written out from Mathlib, Tau Ceti, RankTestsAndBlockApproximation, DeformationAndDerivedPatchingAlgebra §7.11, ZeroDimensionalIdeals §2.5 and earlier sections, and no statement rests on the library.
- **Formal statements.**
  - The companion Lean file states, against the pinned Mathlib and in the namespace of this roadmap, the headlines 1.1, 2.3(a), 2.4, 4.1, 4.2, 4.3, 4.4, 6.4, 6.5(a) and the second claim of 6.5(c); each declaration is named at its section. 6.5(b) follows directly from the definitions of an extractor and of approximability, by the product rule and then the near rule, and the first claim of 6.5(c) is 6.5(b) for a constant family; neither is stated there.
  - It also states the definitions these use: corners with their monomials, tails, quotient maps, staircases, laws, size, morphisms and synthesis maps, the hull of 2.4, setups, sites and allowed families, codes with their laws, size, layering and goodness, morphisms, extensions, iterated extensions and products of codes, framing, agreement and extractors.
  - Tuples (`Tuple`, with `Tuple.pi`, `Tuple.prod`, `Tuple.copies`, `Tuple.Near` and `Tuple.ShortExact`), repertoires (`Repertoire`) and approximability (`Approx`) are restated there under their names in RankTestsAndBlockApproximation, since a roadmap file imports no other.
  - In the Lean file the freeness of 2.3(a) is the bijectivity of the synthesis maps, which are the maps that a basis of J/𝔪J gives, read in the box basis of A_(m,B).
  - Strip spaces, frames and the tuple of a frame (Layer 5), and the descent of tuples (6.1–6.3), are the route of 6.4 and are not stated there.

## Layer 1: Common complements and transport along equal kernels

This layer proves two general statements of linear algebra, for spaces of any dimension. Later layers use them in special cases: common complements for frames (5.3), and transport along equal kernels for the comparison of frames (5.6).

### 1.1 Common complements of finitely many subspaces

Prove `exists_submodule_forall_bijective`: let K be a field, X a K-vector space, I a finite set, and f_i : X → Z_i (i ∈ I) surjective linear maps onto spaces of one finite dimension n. If #I < #K, as holds whenever K is infinite, then some subspace U ⊆ X is mapped bijectively onto Z_i by every f_i. Equivalently, taking the f_i to be quotient maps: if #I < #K, subspaces W_i (i ∈ I) of X of one finite codimension n have a common complement, whatever the dimension of X. Indeed f_i is bijective on U exactly when U is a complement of ker f_i.

Route:
- For I empty take U = 0.
- Otherwise construct, by induction on j ≤ n, a subspace U_j of dimension j with dim f_i(U_j) = j for every i.
- Suppose U_j is built, with j < n. Each f_i⁻¹(f_i(U_j)) is a proper subspace of X, because f_i is onto and f_i(U_j) ≠ Z_i. As #I < #K, X is not the union of these subspaces (Mathlib `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`), so some y lies in none of them. Then U_(j+1) = U_j + Ky has dimension j + 1. So has each f_i(U_(j+1)) = f_i(U_j) + K·f_i(y).
- At j = n, each f_i restricted to U_n is onto a space of its own dimension, hence bijective (Mathlib `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`).

For two maps and X finite-dimensional, no hypothesis on K is needed. In the form of subspaces this case is Tau Ceti `Submodule.exists_isCompl_isCompl_of_finrank_eq`, over any division ring. In the form of maps, for two surjective maps onto one space W, it is Tau Ceti `LinearMap.exists_injective_comp_of_surjective`, also over any division ring: some linear map L : W → X makes both composites with L injective, and its range is a common complement of the two kernels. The family form belongs with these two-map forms in the linear algebra of Tau Ceti.

Locator: OAI26lib, Extraction/Frame.lean, simultaneous. This is the case K infinite, X finite-dimensional and I nonempty, through Mathlib `Submodule.exists_forall_notMem_of_forall_ne_top`; the form with #I < #K is not in the library.

*Needs:* Mathlib `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`, `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`.

**Checks.**

- *The hypothesis on K cannot be dropped.* Over 𝔽₂, the three lines of 𝔽₂² have no common complement. A complement would be a line meeting each of the three lines only in 0, but every line of 𝔽₂² is one of them. Here #I = 3 > 2 = #K.
- *The bound is not sharp.* Two lines of 𝔽₂² have the third line as a common complement, although #I = 2 = #K. In general #I ≤ #K suffices, since I is finite: a vector space over K is not the union of n proper subspaces when n is finite and n ≤ #K. Indeed, a finite cover by proper subspaces contains one in which no member is redundant. Take u in its first member and in no other member, and v outside the first. The #K vectors v + cu (c ∈ K) avoid the first member, and each other member holds at most one of them, so this cover has at least #K + 1 members, more than n. Finiteness cannot be dropped: for K infinite, the plane K² is the union of its lines through 0, and there are #K of them. The strict bound of 1.1 is that of the Mathlib avoidance lemma used in the route.
- *Degenerate.* For n = 0, or I empty, U = 0 works.
- *X need not be finite-dimensional.* Let K be infinite and X = K^(ℕ), the finitely supported sequences, with W_1 = {x : x_0 = 0} and W_2 = {x : x_1 = 0}, both of codimension 1. The line U = K·(e_0 + e_1) lies in neither, so it is a complement of each, as the statement for the quotient maps X → X/W_i gives. A form restricted to finite-dimensional X says nothing here.

### 1.2 Transport along equal kernels

Prove: let Z be any space, and α : Z → X and β : Z → Y linear maps with ker α = ker β, where X and Y are isomorphic and α(Z) is finite-dimensional. Then β = u ∘ α for some linear isomorphism u : X → Y. In particular, this holds when X and Y are finite-dimensional of the same dimension.

Route:
- α and β induce isomorphisms Z/ker α ≅ α(Z) and Z/ker β ≅ β(Z) (Mathlib `LinearMap.quotKerEquivRange`). Together they give an isomorphism φ : α(Z) → β(Z) with φ ∘ α = β.
- Choose an isomorphism e : Y → X. When X and Y are finite-dimensional of the same dimension, Mathlib `LinearEquiv.ofFinrankEq` gives one.
- The isomorphism e ∘ φ between the subspaces α(Z) and e(β(Z)) of X extends to an automorphism g of X (Mathlib `Submodule.exists_linearEquiv_restrict_eq`, which asks only α(Z) to be finite-dimensional). Take u = e⁻¹ ∘ g.

Locator: OAI26lib, Extraction/Near.lean, gauge. This is the case X and Y finite-dimensional of the same dimension; the form with isomorphic X and Y and α(Z) finite-dimensional is not in the library.

*Needs:* Mathlib `LinearMap.quotKerEquivRange`, `LinearEquiv.ofFinrankEq`, `Submodule.exists_linearEquiv_restrict_eq`.

**Checks.**

- *Isomorphic targets cannot be dropped.* Take Z = X = k, Y = k², α the identity and β the inclusion of the first axis. Both kernels are 0, but no isomorphism k → k² exists.
- *α(Z) finite-dimensional cannot be dropped.* Take Z = X = Y = k^(ℕ), the finitely supported sequences, α the identity and β the shift e_n ↦ e_(n+1). Both kernels are 0 and X = Y, but β = u ∘ α forces u = β, which misses e_0 and so is not an isomorphism.
- *u is not unique.* For α = β = 0, every isomorphism X → Y works.

### Examples

Three lines of 𝔽₂², and two of them; two hyperplanes of the infinite-dimensional space K^(ℕ); maps with equal kernels into spaces of different dimensions; the identity and the shift of k^(ℕ).

### Dependencies

1.1 uses Mathlib's avoidance of finitely many proper subspaces. 1.2 uses Mathlib's isomorphism theorem and the extension of isomorphisms between subspaces. The two sections are independent of each other.

## Layer 2: Corners

A corner carries two endomorphisms and, under its laws, a module structure over a truncated polynomial ring in two variables. This layer proves that a corner of the right size is free, computes the quotients by staircases and tails with a test by opposite monomials, and treats coarse corners.

### 2.1 Corners, laws and size

Define:
- A *corner* is a vector space J with two endomorphisms x and t.
- Its *monomials* are the x^i t^j, for i, j ∈ ℕ, and 𝔪J = xJ + tJ.
- For n ∈ ℕ, the *tail* is tail_n(J) = x^n J + t^n J, and sq_n : J → J/tail_n(J) is the quotient map. So tail_1(J) = 𝔪J.
- For m ∈ ℕ and κ : [m] → ℕ, the *staircase* of κ is stair_κ(J) = Σ_(i<m) x^i t^κ(i) J.
- The corner *obeys the laws (m, B)* if xt = tx, x^m = 0 and t^B = 0.
- It *has size (m, B, r)* if J is finite-dimensional, dim J = r·m·B and dim J/𝔪J ≤ r.
- A *morphism* J → J′ of corners is a linear map that commutes with x and with t.
- For P ∈ ℕ, the *coarse corner* of J is (J, x^P, t^P).
- For a corner obeying the laws (m, B), the *opposite monomial* of a position p = (i, j) ∈ [m] × [B] is x^(m−1−i) t^(B−1−j).
- For a linear map f : V → J, the *synthesis map* syn_f : V^([m]×[B]) → J sends z to Σ_(i<m, j<B) x^i t^j f(z_ij).

Lean: `Corner`, with `Corner.mon`, `Corner.tail`, `Corner.square`, `Corner.stair`, `Corner.Laws`, `Corner.Size`, `Corner.Hom` and `Corner.synth`.

Prove:

- *Module structure.* A corner obeying the laws (m, B) is a module over A_(m,B) = k[x, t]/(x^m, t^B), the quotient of the polynomial ring k[X, T] by the ideal (X^m, T^B), with x and t acting as given. Polynomials act through the k-subalgebra of End_k(J) generated by x and t, which is commutative (Mathlib `MvPolynomial.aeval`, `Algebra.isMulCommutative_adjoin`, `Module.compHom`). X^m and T^B act by 0, so the action factors through the quotient (Mathlib `Ideal.Quotient.liftₐ`). The morphisms of corners obeying the laws are the A_(m,B)-linear maps.
- *The ring A_(m,B).* The classes of the box monomials x^i t^j with i < m and j < B form a k-basis of A_(m,B), so dim A_(m,B) = mB. For m, B ≥ 1, A_(m,B) is local with maximal ideal (x, t) and residue field k, and (x, t)^(m+B−1) = 0. For m, B ≥ 1 this is the ring A_e, with e = (m, B), of ZeroDimensionalIdeals §2.5, whose first statements give the basis and the locality in any number of variables. In two variables they are derived directly here:
  - *Basis.* Over a field, the ideal I = (X^m, T^B) is a Gröbner basis of itself for any monomial order, so the classes of its standard monomials form a basis of A_(m,B) (GroebnerGeometry §1.2, realised by Tau Ceti `MonomialOrder.isGroebnerBasis_self` and `MonomialOrder.IsGroebnerBasis.basisQuotient`). A polynomial lies in I exactly when every exponent (i, j) of its support has i ≥ m or j ≥ B (Mathlib `MvPolynomial.mem_ideal_span_monomial_image`). The leading exponent of a nonzero polynomial lies in its support (Mathlib `MonomialOrder.degree_mem_support`), and X^m and T^B lie in I. So the standard monomials of I (Tau Ceti `MonomialOrder.standardMonomials`) are the exponents of the box.
  - *Locality.* The ideal (x, t) is spanned by the box monomials other than 1, so every element is c + n with c ∈ k and n ∈ (x, t). As x^i t^j = 0 whenever i + j ≥ m + B − 1, (x, t)^(m+B−1) = 0 and n is nilpotent. So c + n is a unit when c ≠ 0, and is not one when c = 0, since A_(m,B) ≠ 0 (Mathlib `IsNilpotent.isUnit_add_left_of_commute`, `IsNilpotent.not_isUnit`). The non-units thus form the ideal (x, t), and A_(m,B) is local (Mathlib `IsLocalRing.of_nonunits_add`).
- *Monomial ideals.* For m, B ≥ 1, 𝔪J is the maximal ideal of A_(m,B) times J, and tail_n(J) is (x^n, t^n)·J. If m = 0 or B = 0, the laws force J = 0.
- *Monomial identities.* Under the laws, x^i t^j = 0 when i ≥ m or j ≥ B, and x^(i+a) t^(j+b) = x^i t^j ∘ x^a t^b.
- *Tails and staircases.* tail_0(J) = J and tail_1(J) = 𝔪J, and tail_(n+1)(J) ⊆ tail_n(J). The staircase is antitone in κ: if κ ≤ κ′ pointwise, then stair_κ′(J) ⊆ stair_κ(J). For m ≥ 1, the constant family κ = 0 gives J.
- *Morphisms.* A morphism maps each x^i t^j J, each staircase and each tail of J into the corresponding subspace of J′, and onto it when the morphism is onto. It induces linear maps J/tail_n(J) → J′/tail_n(J′). Morphisms compose, and the identity is a morphism.
- *Coarse corners.* If J obeys the laws (aP, bP), its coarse corner obeys the laws (a, b). Its monomials are the x^(iP) t^(jP), and its tail_1 is tail_P(J).

Locator: OAI26lib, Codes.lean (Corner, Corner.mon, Corner.tail, Corner.square, Corner.stair, Corner.Laws, Corner.Size, Corner.Hom) and Extraction/Corner.lean (Laws.vanish, Laws.add, synth, flipMon, coarse, Laws.coarse, coarse_mon, Hom.mon_map, Hom.mon_map_eq, Hom.stair, Hom.stair_map_eq, Hom.tail_map_eq, Hom.sq).

*Needs:* GroebnerGeometry §1.2; Tau Ceti `MonomialOrder.isGroebnerBasis_self`, `MonomialOrder.IsGroebnerBasis.basisQuotient`, `MonomialOrder.standardMonomials`; Mathlib `MvPolynomial.aeval`, `Algebra.isMulCommutative_adjoin`, `Module.compHom`, `Ideal.Quotient.liftₐ`, `MvPolynomial.mem_ideal_span_monomial_image`, `MonomialOrder.degree_mem_support`, `IsNilpotent.isUnit_add_left_of_commute`, `IsNilpotent.not_isUnit`, `IsLocalRing.of_nonunits_add`.

**Checks.**

- A_(2,2) with x and t acting by multiplication obeys the laws (2, 2) and has size (2, 2, 1). Its dimension is 4 = 1·2·2, and J/𝔪J is the line of constants.
- *The box is strict.* A_(2,3) has dimension 6, with basis 1, t, t², x, xt, xt². The exponent (1, 2) lies in the box and (2, 0) does not, so xt² ≠ 0 while x² = 0. Counting the exponents up to (m, B) instead would give 12.
- *m, B ≥ 1 is needed for locality.* For m = 0, X^0 = 1 lies in the ideal, so A_(0,B) = 0 and the box is empty. The zero ring is not local.
- *The bound on J/𝔪J is a real condition.* k⁴ with x = t = 0 obeys the laws (2, 2) and has dimension 1·2·2. But J/𝔪J = k⁴ has dimension 4 > 1, so it does not have size (2, 2, 1).
- In A_(2,2), the staircase of κ = (1, 0) is tJ + xJ = 𝔪J. The staircase of κ = (0, 1) is J + xtJ = J.

### 2.2 Generation

Prove: let J obey the laws (m, B), and let f : V → J be linear with sq_1 ∘ f : V → J/𝔪J onto. Then syn_f is onto.

Route:
- Show that every x^i t^j v lies in the image of syn_f, by descending induction on i + j. If i + j ≥ m + B − 1, then i ≥ m or j ≥ B and x^i t^j = 0.
- Otherwise write v = f(y) + x v′ + t v″. The term x^i t^j f(y) is syn_f of the family with y at (i, j) when i < m and j < B, and is 0 otherwise. The terms x^(i+1) t^j v′ and x^i t^(j+1) v″ lie in the image by induction. The case i = j = 0 is v itself.

The same conclusion is Nakayama's lemma across the nilpotent ideal (x, t) of A_(m,B), in the form of DeformationAndDerivedPatchingAlgebra §7.5, where lifted residue generators span across a nilpotent ideal with no finiteness hypothesis: the f(y) generate J as an A_(m,B)-module. The ideal (x, t) is maximal for m, B ≥ 1; for m = 0 or B = 0 the ring is zero and J = 0, as 2.1 says.

Locator: OAI26lib, Extraction/Corner.lean, Laws.generate.

*Needs:* 2.1.

**Checks.**

- For J = A_(2,2), V = k and f(1) = 1, syn_f sends the family with 1 at (i, j) to x^i t^j. It is a bijection k⁴ → A_(2,2).
- *The surjectivity onto J/𝔪J is needed.* For f(1) = x, sq_1 ∘ f = 0 is not onto, and the image of syn_f is the ideal (x), spanned by x and xt.
- *Degenerate.* For m = 0 the laws force J = 0, and the source of syn_f is the zero space.

### 2.3 Free corners and the opposite-monomial test

Prove:

- (a) Let J obey the laws (m, B) and have size (m, B, r), with mB > 0. Then dim J/𝔪J = r, and syn_f is bijective for every linear section f : J/𝔪J → J of sq_1. So J is a free A_(m,B)-module of rank r, and every family of r elements whose classes form a basis of J/𝔪J is a basis. Lean: `Corner.Size.synth_bijective` states the first two sentences.
- (b) Let J obey the laws (m, B), with syn_f bijective. If z ∈ V^([m]×[B]) and the opposite monomial of a position p kills syn_f(z), then z_p = 0.

Route:
- (a), by the length test for freeness. A section exists (Mathlib `LinearMap.exists_rightInverse_of_surjective`). A_(m,B) is local with residue field k and has dimension mB (2.1). By the algebra form of the length test for freeness, DeformationAndDerivedPatchingAlgebra §7.11, the lengths over A_(m,B) of finite-dimensional modules are their dimensions over k, and length(A_(m,B)) = mB. The local form of the length test then gives rmB = dim J ≤ mB·dim J/𝔪J ≤ rmB. So dim J/𝔪J = r, as mB > 0, and the bound is an equality: J is free of rank r, and every family lifting a basis of J/𝔪J is a basis. For a section f, the images under f of a basis of J/𝔪J are such a family, and syn_f is the map A_(m,B) ⊗ (J/𝔪J) → J that this basis gives, read in the box basis of A_(m,B). So syn_f is bijective.
- (a), by a count of dimensions, the formal library's argument. For a section f, syn_f is onto by 2.2, from a space of dimension mB·dim J/𝔪J ≤ rmB onto J, of dimension rmB (Mathlib `LinearMap.finrank_le_finrank_of_surjective`). So both dimensions are rmB, dim J/𝔪J = r as mB > 0, and syn_f is bijective (Mathlib `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`).
- (a), freeness, in the same count. Let g_1, …, g_r have classes v_1, …, v_r forming a basis of J/𝔪J, and let f be the section with f(v_l) = g_l. Writing a family in the basis (v_l), and A_(m,B) in its box basis (2.1), identifies V^([m]×[B]) with A_(m,B)^r. Under this identification syn_f is (a_1, …, a_r) ↦ Σ_l a_l g_l. This map is therefore bijective, and (g_l) is a basis of the A_(m,B)-module J. Lifting any basis of J/𝔪J gives such a family, so J is free of rank r.
- (b) For p = (i, j), the opposite monomial applied to syn_f(z) is Σ x^(m−1−i+i′) t^(B−1−j+j′) f(z_(i′j′)). The terms with i′ > i or j′ > j vanish. The others make up syn_f of the family w that has z_(i′j′) at the position (m − 1 − i + i′, B − 1 − j + j′). These positions are distinct, and the position (m − 1, B − 1) occurs only for (i′, j′) = (i, j). If the result vanishes, then w = 0 by injectivity, so z_p = 0.

Locator: OAI26lib, Extraction/Corner.lean (Full, Full.head, flipMon, Laws.zero_coeff).

*Needs:* 2.1, 2.2; DeformationAndDerivedPatchingAlgebra §7.11; Mathlib `LinearMap.exists_rightInverse_of_surjective`, `LinearMap.finrank_le_finrank_of_surjective`, `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`.

**Checks.**

- *mB > 0 cannot be dropped.* For m = 0 the zero corner has size (0, B, r) for every r, but for r ≥ 1 its J/𝔪J = 0 has dimension 0, not r.
- For mB > 0, the product of r copies of A_(m,B) has size (m, B, r), and the classes of the r unit vectors form a basis of J/𝔪J.
- *The opposite monomial, not the monomial.* In A_(2,2) with f(1) = 1, the family z with z_11 = 1 and every other entry 0 has syn_f(z) = xt. The monomial xt of the position (1, 1) kills xt, yet z_11 ≠ 0. The opposite monomial of (1, 1) is 1, which does not kill xt.

### 2.4 Staircases and tails

Prove, for J obeying the laws (m, B) and of size (m, B, r), with mB > 0:

- (a) For κ : [m] → ℕ, its *hull* is κ̂(i) = min(B, min_(i′ ≤ i) κ(i′)) (Lean: `hull`). It is antitone, with values at most B. Then stair_κ(J) = stair_κ̂(J) and dim J/stair_κ(J) = r·Σ_(i<m) κ̂(i). An element v lies in stair_κ(J) exactly when the opposite monomials of the positions (i, j) with j < κ̂(i) all kill v. Lean: `Corner.Size.stair_spec` states the dimension and the test.
- (b) For every n ∈ ℕ, dim J/tail_n(J) = r·min(n, m)·min(n, B). An element v lies in tail_n(J) exactly when the opposite monomials of the positions (i, j) with i < min(n, m) and j < min(n, B) all kill v. Lean: `Corner.Size.tail_spec`.

In particular, for κ antitone with values at most B, κ̂ = κ: then dim J/stair_κ(J) = r·Σ_i κ(i), and v ∈ stair_κ(J) exactly when x^(m−1−i) t^(B−1−j) v = 0 for all i < m and j < κ(i). For n ≤ m and n ≤ B, dim J/tail_n(J) = r·n², and v ∈ tail_n(J) exactly when x^(m−1−i) t^(B−1−j) v = 0 for all i, j < n.

Route, by the monomial ideals of A_(m,B):
- stair_κ(J) = I_κ·J and tail_n(J) = I′_n·J, for the monomial ideals I_κ = (x^i t^κ(i) : i < m) and I′_n = (x^n, t^n) of A_(m,B).
- A box monomial x^i t^j lies in I_κ exactly when κ(i′) ≤ j for some i′ ≤ i, that is, when j ≥ κ̂(i), as j < B. It lies in I′_n exactly when i ≥ n or j ≥ n. So the box exponents outside I_κ are the positions (i, j) with j < κ̂(i), and those outside I′_n are the (i, j) with i < min(n, m) and j < min(n, B). The opposite monomial of a position (i, j) is the monomial x^(e−1−a), for e = (m, B) and a = (i, j), of ZeroDimensionalIdeals §2.5.
- By 2.3(a), J is free of rank r over A_(m,B). The statement of ZeroDimensionalIdeals §2.5 on free modules, with e = (m, B), then gives the dimensions and the tests.
- The two staircases agree, as I_κ = I_κ̂. A generator x^i t^κ̂(i) with κ̂(i) = B is 0, as t^B = 0, and otherwise κ̂(i) = κ(i′) for some i′ ≤ i, so it is a multiple of x^(i′) t^κ(i′). A generator x^i t^κ(i) with κ(i) ≥ B is 0, and otherwise it is a multiple of x^i t^κ̂(i), as κ̂(i) ≤ κ(i).

Route, in the coordinates of a synthesis map, the formal library's argument from 2.3 alone:
- Fix a linear section f of sq_1, and put V = J/𝔪J, of dimension r. By 2.3(a), syn_f : V^([m]×[B]) → J is bijective. Let Ω_κ be the set of positions (i, j) with j < κ̂(i). It has Σ_(i<m) κ̂(i) elements.
- *stair_κ(J) is the image under syn_f of the families that vanish on Ω_κ.* Let z vanish on Ω_κ. If z_ij ≠ 0, then κ̂(i) ≤ j < B, so κ̂(i) = κ(i′) for some i′ ≤ i, and x^i t^j f(z_ij) lies in x^(i′) t^κ(i′) J. Conversely, let i < m and w = syn_f(z′). By the laws, x^i t^κ(i) w is syn_f of the family with z′_(i′j′) at the position (i + i′, κ(i) + j′) whenever that position lies in [m] × [B], and 0 elsewhere. These positions are distinct and lie outside Ω_κ, as κ̂(i + i′) ≤ κ(i) ≤ κ(i) + j′.
- So v ↦ syn_f⁻¹(v) restricted to Ω_κ is a map J → V^(Ω_κ), onto, with kernel stair_κ(J). Hence dim J/stair_κ(J) = r·Σ_i κ̂(i). The hull of κ̂ is κ̂, so Ω_κ̂ = Ω_κ and stair_κ̂(J) = stair_κ(J).
- *The test.* If the opposite monomials of the positions of Ω_κ kill v = syn_f(z), then z vanishes on Ω_κ by 2.3(b). Conversely, let z vanish on Ω_κ, and let p = (i, j) ∈ Ω_κ. The opposite monomial of p kills x^(i′) t^(j′) f(z_(i′j′)) unless i′ ≤ i and j′ ≤ j. In that case j′ ≤ j < κ̂(i) ≤ κ̂(i′), so (i′, j′) ∈ Ω_κ and z_(i′j′) = 0.
- (b) is (a) for κ_n : [m] → ℕ with κ_n(i) = n for i < n and κ_n(i) = 0 for i ≥ n. Indeed tail_n(J) = stair_(κ_n)(J). For n = 0 both are J. For n ≥ 1, t^n J is the term i = 0, and x^n J is the term i = n, or is 0 when n ≥ m; every other term lies in t^n J or in x^n J. The hull of κ_n is min(n, B) for i < min(n, m) and 0 after, so Ω_(κ_n) = [min(n, m)] × [min(n, B)].
- In the language of A_(m,B), stair_κ(J) = I_κ·J and tail_n(J) = I′_n·J, for the monomial ideals I_κ = (x^i t^κ(i) : i < m) and I′_n = (x^n, t^n). For J = A_(m,B) and f(1) = 1, the above says that the box monomials outside I_κ are those at the positions of Ω_κ, and those outside I′_n are those at the positions of Ω_(κ_n).

Locator: OAI26lib, Extraction/Corner.lean (Full.info; Full.stair for κ antitone with values at most B; Full.tail for n ≤ m and n ≤ B). The general κ and n are not in the library.

*Needs:* 2.1, 2.3; ZeroDimensionalIdeals §2.5.

**Checks.**

- *The hull is needed.* For m = B = 2, r = 1, J = A_(2,2) and κ = (0, 1), the hull is (0, 0). So stair_κ(J) = J and the quotient is 0, whereas r·Σ κ(i) = 1.
- For κ = (1, 0) in A_(2,2), the staircase is 𝔪J and the quotient has dimension 1 = r·(1 + 0). The test is the single opposite monomial xt of the position (0, 0), which kills exactly the elements with no constant term.
- *Extremes.* κ = 0 gives stair_κ(J) = J and dimension 0. If every κ(i) ≥ B, the staircase is 0 and the quotient has dimension rmB. tail_0(J) = J, with the empty test. tail_1(J) = 𝔪J, with a quotient of dimension r.
- *Tails beyond the window.* For n = m + 1 ≤ B, tail_n(J) = t^n J has codimension r·m·n = r·min(n, m)·min(n, B), not r·n².

### 2.5 Coarse corners

Prove: let J and V be finite-dimensional, J obeying the laws (aP, bP), and f : V → J linear with sq_P ∘ f : V → J/tail_P(J) onto. Suppose dim J = ab·dim V. Then the map V^([a]×[b]) → J, z ↦ Σ_(i<a, j<b) x^(iP) t^(jP) f(z_ij), is bijective.

Route:
- *By the length test for freeness.* If a, b or P is 0, the laws force J = 0 (2.1), and both sides are 0. Otherwise the coarse corner obeys the laws (a, b), its tail_1 is tail_P(J) (2.1), and J is a module over the local ring A_(a,b) acting through x^P and t^P. By 2.2 for the coarse corner, the images under f of a basis of V generate J over A_(a,b). There are dim V of them, and by the algebra form of the length test for freeness, DeformationAndDerivedPatchingAlgebra §7.11, length(J) = dim J = ab·dim V = dim V·length(A_(a,b)). So by the length test they form a basis of J over A_(a,b), and the map, which is the synthesis map of this basis read in the box basis of A_(a,b), is bijective.
- *By a count of dimensions, the formal library's argument.* The coarse corner obeys the laws (a, b), and its tail_1 is tail_P(J) (2.1). By 2.2 for the coarse corner the map is onto. Its source and target have the same finite dimension ab·dim V, so it is bijective.

Locator: OAI26lib, Extraction/Corner.lean, Laws.coarse_bij.

*Needs:* 2.1, 2.2; DeformationAndDerivedPatchingAlgebra §7.11; Mathlib `LinearMap.injective_iff_surjective_of_finrank_eq_finrank`.

**Checks.**

- Take J = A_(4,4), P = 2, a = b = 2, V = span{1, x, t, xt} and f the inclusion. Then sq_2 ∘ f is bijective onto A_(4,4)/(x², t²), and the map is bijective: as i, i′, j, j′ run over {0, 1}, the monomials x^(2i+i′) t^(2j+j′) run once through the box [4] × [4]. The dimensions are 16 = 2·2·4.
- *Degenerate.* If a = 0, b = 0 or P = 0, the laws force J = 0; for P = 0 this is because x^0 is the identity. Then dim J = ab·dim V forces both sides to be 0.

### Examples

The truncated rings A_(2,2), A_(2,3) and A_(4,4) with multiplication by x and t, and the zero ring A_(0,B); k⁴ with zero endomorphisms; the staircases of (1, 0) and (0, 1); a tail beyond the window; the zero corner.

### Dependencies

2.1 uses GroebnerGeometry §1.2, Mathlib's polynomial evaluation in a commutative subalgebra, its membership test for ideals generated by monomials and its criteria for units and local rings, and Tau Ceti's standard-monomial bases. 2.2 uses 2.1. 2.3 uses 2.1 and 2.2, with DeformationAndDerivedPatchingAlgebra §7.11 (the length test for freeness). 2.4 uses 2.1 and 2.3, with ZeroDimensionalIdeals §2.5 (monomial ideals of truncated polynomial rings). 2.5 uses 2.1 and 2.2, with DeformationAndDerivedPatchingAlgebra §7.11.

## Layer 3: Setups and codes

This layer fixes the numerology of a setup and defines codes, their laws, size, layering and goodness, the morphisms and constructions between them, framing, agreement and extractors.

### 3.1 Setups and allowed families

Define:
- Fix d ≥ 2. A *setup* q is a tuple of naturals (c, h, L, N, b) with h ≥ 1, L ≥ d(h + 6), N ≥ 1 and b ≥ (2ch + 2)(1 + dhL)N.
- Put P = b², m = hP, B = LP and s = (h + 6)P.
- The letters are Λ = [d] × [h] × [L], and the 2d sites are Y_i and W_i for i < d.
- A family κ = (κ_σ) of maps κ_σ : [m] → ℕ, one for each site, is *allowed* if every κ_σ is antitone and Σ_σ κ_σ(j) ≤ d(s − j) − c for every j < m.

Lean: `Setup`, with `Setup.P`, `Setup.m`, `Setup.B`, `Setup.s` and `Setup.Letter`; `Site`, `Y` and `W`; `Setup.Allowed`.

Prove:
- 2 ≤ b ≤ P ≤ m and c ≤ P.
- s = m + 6P, ds ≤ B and P ≤ B.
- For j < m, d(s − j) > 12P ≥ c, so the bound of an allowed family is an ordinary difference of naturals.
- Every value κ_σ(j) of an allowed family is at most d(s − j) − c ≤ ds ≤ B.

Route: b ≥ (2ch + 2)N ≥ 2 and P = b² ≥ b. Then m = hP ≥ P, and c < 2ch + 2 ≤ b ≤ P. Also ds = d(h + 6)P ≤ LP = B, and s − j > s − m = 6P.

Locator: OAI26lib, Codes.lean (Setup, Setup.P, Setup.m, Setup.B, Setup.s, Setup.Λ, Site, Y, W, Setup.Allowed) and Extraction/Taper.lean (b_pos, b_le, Ppos, Pm, s_eq, ds, PB, Allowed.le).

*Needs:* 2.4.

The statements of this section need only arithmetic; 2.4 is used in its last Check.

**Checks.**

- *The smallest setup.* For d = 2, c = 0, h = 1, L = 14 and N = 1, the least b is 2·29 = 58. Then P = 3364, m = 3364, B = 47096 and s = 23548, and ds = 47096 = B: the bound ds ≤ B is attained.
- *An allowed family.* The family equal to 1 at Y_0 and to 0 at every other site is allowed. It is antitone, and its sum 1 is at most d(s − j) − c for every j < m.
- *Antitone families are their own hulls.* For an allowed κ, each κ_σ is antitone with values at most B, so its hull in the sense of 2.4 is κ_σ itself, and the staircase quotient has dimension r·Σ_j κ_σ(j).

### 3.2 Codes, layering and goodness

Define:
- A *code* A over k consists of a corner J_σ = (J_σ, x_σ, t_σ) at each site σ, a space S_A of *sections*, and linear *evaluations* ev_σ : S_A → J_σ. Fix a setup q.
- The code *obeys the laws of q* if every corner obeys the laws (m, B).
- It *has size (q, r)* if it obeys the laws of q, every corner has size (m, B, r), S_A is finite-dimensional and dim S_A ≤ r·Σ_(j<m) (d(s − j) + c).
- It is *layered for q* if the following holds for every j < m, every κ : sites → ℕ with Σ_σ κ_σ ≤ d(s − j) − c, and every v ∈ Π_σ J_σ: some u ∈ S_A has ev_σ(u) − x^j v_σ ∈ x^(j+1) J_σ + x^j t^(κ_σ) J_σ at every site.
- It is *good of rank r for q* if it has size (q, r) and the following holds for every allowed κ and every v ∈ Π_σ J_σ: some u ∈ S_A has ev_σ(u) − v_σ ∈ stair_(κ_σ)(J_σ) at every site.

Lean: `Code`, with `Code.Laws`, `Code.Size`, `Code.Layered` and `Code.Good`.

Prove: the corners of a code good of rank r are free of rank r over A_(m,B), since mB > 0 (2.3, 3.1). For allowed κ, goodness says exactly that the evaluation S_A → Π_σ J_σ/stair_(κ_σ)(J_σ) is onto.

Locator: OAI26lib, Codes.lean (Code, Code.J, Code.Laws, Code.Size, Code.Layer, Code.Good) and Extraction/Strips.lean (Good.full).

*Needs:* 2.1, 2.3, 3.1.

**Checks.**

- *The zero code*, with zero corners and zero sections, is good of rank 0 for every setup.
- *Size does not give goodness.* Take the corner A_(m,B) at every site and S_A = 0. This code has size (q, 1), since dim S_A = 0. It is not good of rank 1: for the allowed family equal to 1 at Y_0 and 0 elsewhere (3.1), the staircase at Y_0 is tJ_(Y_0). The value 1 at Y_0, with 0 elsewhere, is not interpolated by the only section 0.
- *Goodness fixes the rank.* A code good of rank r has corners of dimension rmB, so a code with a nonzero corner is good of at most one rank.
- *Size includes the laws.* Put J = k^(mB) at every site, with x and t both the identity, and S_A = 0. Each corner has dimension 1·m·B and J/𝔪J = 0, and every staircase is J (its term for i = 0 is J), so the section 0 interpolates every value. The laws fail, since x^m is the identity and m ≥ 1, so this code does not have size (q, 1) and is not good. Without the laws in the size it would pass as good of rank 1, against the freeness proved above: a free A_(m,B)-module of rank 1 has J/𝔪J of dimension 1, not 0.

### 3.3 Morphisms, extensions, iterated extensions and products

Define:
- A *morphism* φ : A → D of codes consists of a linear map φ_S : S_A → S_D and corner morphisms φ_σ : J^A_σ → J^D_σ with φ_σ ∘ ev^A_σ = ev^D_σ ∘ φ_S at every site. It is an *isomorphism* if φ_S and every φ_σ are bijective, and *site-injective* if every φ_σ is injective.
- D is an *extension of E by A* if there are morphisms A → D → E that are short exact on sections and at every corner: the first map injective, the second surjective, and the kernel of the second equal to the image of the first.
- Iter(A, n, D), read "D is an iterated extension of n copies of A for q", is the least relation with two rules:
  - Iter(A, 1, D) holds whenever some morphism A → D is an isomorphism;
  - Iter(A, n′ + n″, D) holds whenever Iter(A, n′, L) and Iter(A, n″, R) hold, D is an extension of R by L, and D obeys the laws of q.
- The *product* Π_(i∈I) A_i of a family of codes, I any type, has corners Π_i J^(A_i)_σ with x and t acting componentwise, sections Π_i S_(A_i), and evaluations componentwise. A^I is the product of copies of A.

Lean: `Code.Hom`, with `Code.Hom.IsIso` and `Code.Hom.SiteInjective`; `Code.ShortExact` (A → D → E short exact, D an extension of E by A); `Code.Iter`; `Code.pi` and `Code.copies`.

Prove:
- The identity is a morphism, morphisms compose, and the inverse of an isomorphism is a morphism.
- Morphisms into a product are the families of morphisms into the factors. The projections, and the inclusions (for I with decidable equality), are morphisms.
- If Iter(A, n, D), then n ≥ 1.

Locator: OAI26lib, Codes.lean (Code.Hom, Hom.SiteInjective, Hom.Iso, Code.Short, Code.Ext, Code.Iter, Code.pi, Code.copies), CodeHom.lean, and Extraction/Sum.lean (Code.single).

*Needs:* 2.1, 3.2.

**Checks.**

- *Exactness does not give the laws.* At one corner, J = k[x, t]/(x^(2m), t^B) contains x^m J and has the quotient J/x^m J. Both are isomorphic to A_(m,B), and the sequence x^m J → J → J/x^m J is short exact and compatible with x and t. Yet x^m ≠ 0 on J. This is why Iter asks D to obey the laws of q.
- *Empty products.* The product over an empty index type is the zero code.

### 3.4 Framing and agreement

Define, for a setup q and a code A:

- (a) A *frames* a tuple τ on Λ if there are linear maps H, V : V_τ → S_A satisfying three conditions:
  - for every i < d, sq_P ∘ ev_(W_i) ∘ H is a bijection V_τ → J_(W_i)/tail_P, and sq_P ∘ ev_(Y_i) ∘ V is a bijection V_τ → J_(Y_i)/tail_P;
  - ev_(Y_i)(H v) = Σ_(a<h, b<L) x^(aP) t^(bP) ev_(Y_i)(V(op_τ(i, a, b) v)) for every i and v;
  - op_τ(i, a, b) = 0 whenever a + b < h.
- (b) For r ∈ ℕ, A *agrees with* D *at rank r* if there are a space S′ and linear maps f : S′ → S_A and g : S′ → S_D with the following properties:
  - dim S_A ≤ dim f(S′) + r;
  - at every site σ and for every family (u_ab)_(a<m, b<B) in S′, Σ_(a,b) x^a t^b ev^A_σ(f u_ab) = 0 exactly when Σ_(a,b) x^a t^b ev^D_σ(g u_ab) = 0.

Lean: `Code.Frames` and `Code.Agrees`.

Prove: a site-injective morphism φ : A → D gives that A agrees with D at every rank. Take S′ = S_A, f the identity and g = φ_S; this works because each φ_σ commutes with monomials and is injective. Every code agrees with itself at every rank.

Locator: OAI26lib, Codes.lean (Code.Frames, Code.Agrees, Corner.Hom.mon, Code.Hom.agrees).

*Needs:* RankTestsAndBlockApproximation §1.1; 2.1, 2.4, 3.1, 3.2, 3.3.

Of these, 2.4 and 3.2 are used only in the first Check.

**Checks.**

- *Framing fixes the dimension.* If A frames τ, then dim V_τ = dim J_(W_0)/tail_P. For a code good of rank r this is rP² (2.4), so a code good of rank r frames the zero tuple only when r = 0.
- *Low letters vanish.* For h = 1 the last condition of (a) says op_τ(i, 0, 0) = 0 for every i.
- *Agreement with no common sections.* With S′ = 0 the relations hold trivially. So A agrees with every D at every rank r ≥ dim S_A, and agreement says something only for r < dim S_A.

### 3.5 Extractors

Define: for k and q, an *extractor* is a map E from codes over k to tuples on Λ over k with the following five properties, for all codes, naturals and finite index types.
- (dim) If A is good of rank r, then dim E(A) = rP².
- (frames) If A is good of rank r, then A frames E(A).
- (agree) If A and D are good of rank r and A agrees with D at rank r, then E(A) is (1/N)-near E(D).
- (product) For a finite type I and codes A_i good of ranks r_i, Π_i E(A_i) is (1/N)-near E(Π_i A_i).
- (descent) Suppose A is good of rank r, Iter(A, n, D) holds, C is a repertoire on Λ and e is a real. If E(D) is approximable over C with error e, then E(A) is approximable over C with error e + 1/N.

Lean: `Extractor`.

Locator: OAI26lib, Codes.lean (Extractor).

*Needs:* RankTestsAndBlockApproximation §§1.1–1.3; 3.2, 3.3, 3.4.

**Checks.**

- *The empty product.* For I empty, (product) compares the zero tuple with E of the zero code. The zero code is good of rank 0, so E of it has dimension 0 by (dim), and two tuples of dimension 0 are 0-near.
- *One copy.* For n = 1, Iter(A, 1, D) says that some morphism A → D is an isomorphism. Then (descent) passes approximability from E(D) to E(A) at a cost 1/N. When D is known to be good of rank r as well, (agree) gives the same through nearness, since an isomorphism is site-injective (3.4).

### Examples

The smallest setup; the family equal to 1 at Y_0 and 0 elsewhere; the zero code; the code with free corners and no sections; the corner k[x, t]/(x^(2m), t^B) as an extension of two copies of A_(m,B); site-injective morphisms.

### Dependencies

3.1 uses only arithmetic, and its last Check uses 2.4. 3.2 uses 2.1, 2.3 and 3.1. 3.3 uses 2.1 and 3.2. 3.4 uses 2.1, 3.1 and 3.3, and RankTestsAndBlockApproximation §1.1. Its first Check also uses 2.4 and 3.2. 3.5 uses 3.2, 3.3 and 3.4, and RankTestsAndBlockApproximation §§1.1–1.3.

## Layer 4: Goodness

Goodness follows from interpolation one layer at a time, and it passes to extensions, direct sums and iterated extensions. Every statement holds over every field.

### 4.1 Goodness from layers

Prove `Code.Size.good_of_layered`: a code of size (q, r) that is layered for q is good of rank r.

Route:
- Fix an allowed κ. Prove, by descending induction on j = m, m − 1, …, 0, the following: for every w ∈ Π_σ J_σ, some u ∈ S has ev_σ(u) − x^j w_σ ∈ stair_(κ_σ)(J_σ) at every site.
- For j = m take u = 0, since x^m = 0.
- For j < m, use the layering at j with the cutoffs κ_σ(j). Their sum is at most d(s − j) − c, since κ is allowed. This gives u with ev_σ(u) − x^j w_σ = x^(j+1) y_σ + z_σ, where z_σ ∈ x^j t^(κ_σ(j)) J_σ ⊆ stair_(κ_σ)(J_σ). The case j + 1 for the family (y_σ) gives u′, and u − u′ works.
- The case j = 0 is goodness.

Locator: OAI26lib, Extraction/Proof.lean, Code.of_layer.

*Needs:* 2.1, 3.1, 3.2.

**Checks.**

- *Rank 0.* A code of size (q, 0) has zero corners and zero sections. It is layered, and it is good of rank 0.

### 4.2 Extensions

Let f : A → D and g : D → E′ be morphisms of codes that are short exact on sections and at every corner. Suppose A is good of rank r, E′ is good of rank t, and D obeys the laws of q.

Prove:
- (a) At every site and for every n, J^A_σ/tail_n → J^D_σ/tail_n → J^(E′)_σ/tail_n is right exact: the second map is onto, and its kernel is the image of the first.
- (b) Let κ be allowed, v ∈ Π_σ J^D_σ, and u′ ∈ S_(E′) with ev_σ(u′) − g_σ(v_σ) ∈ stair_(κ_σ) at every site. Then some u ∈ S_D has g(u) = u′ and ev_σ(u) − v_σ ∈ stair_(κ_σ) at every site.
- (c) D is good of rank r + t. Lean: `Code.ShortExact.good`.

Of the hypotheses, (a) uses only the exactness at the corner σ, and (b) only the exactness and the goodness of A.

Route:
- (a) is a diagram chase, using that g_σ maps tail_n onto tail_n (2.1).
- (b) Lift u′ to u₀ ∈ S_D. As g_σ maps stair_(κ_σ) onto stair_(κ_σ), exactness gives a_σ ∈ J^A_σ with ev_σ(u₀) − v_σ − f_σ(a_σ) ∈ stair_(κ_σ). Goodness of A gives z ∈ S_A with ev_σ(z) − a_σ ∈ stair_(κ_σ). Then u = u₀ − f(z) works, since f_σ maps staircases into staircases.
- (c) The dimensions add, dim J^D_σ = (r + t)mB. By (a) with n = 1 and 2.3(a), dim J^D_σ/𝔪J^D_σ ≤ r + t. S_D is finite-dimensional, and dim S_D = dim S_A + dim S_(E′) is within the bound for r + t (Mathlib `LinearMap.finrank_range_add_finrank_ker`). To interpolate v, interpolate (g_σ v_σ) in E′ and apply (b).

Locator: OAI26lib, Extraction/Extension.lean (RightExact, Short.lift_mod, ExactRows.right, ExactRows.correct, ExactRows.good, Code.Ext.good).

*Needs:* 2.1, 2.3, 3.2, 3.3; Mathlib `LinearMap.finrank_range_add_finrank_ker`.

**Checks.**

- *The laws of D cannot be dropped.* The corner k[x, t]/(x^(2m), t^B) of 3.3 sits in a short exact sequence between two copies of A_(m,B). Its dimension is 2mB and its quotient by 𝔪J is a line, but it does not obey the laws (m, B). So a code with such a corner is not good of rank 2.
- *A zero subobject.* With A the zero code (r = 0), the statement says: a code D that obeys the laws of q, and that maps bijectively on sections and at every corner onto a code good of rank t, is good of rank t.

### 4.3 Direct sums and finite products

Define: morphisms f_i : A_i → D, for i in a finite type I, form a *direct sum* if the sums ⊕_i S_(A_i) → S_D and ⊕_i J^(A_i)_σ → J^D_σ are bijective at every site.

Prove:
- If the f_i form a direct sum, then D obeys the laws of q if every A_i does, and D is good of rank Σ_i r_i if every A_i is good of rank r_i.
- The inclusions A_i → Π_j A_j form a direct sum, and so does a single isomorphism, with one summand.
- Hence, for a finite type I and codes A_i good of ranks r_i, Π_i A_i is good of rank Σ_i r_i (Lean: `Code.Good.pi`). In particular A^I is good of rank #I·r when A is good of rank r, and the zero code (I empty) is good of rank 0.

Route:
- The laws hold on the images of the summands, which span, and dimensions add.
- J^D_σ/𝔪J^D_σ is a quotient of ⊕_i J^(A_i)_σ/𝔪J^(A_i)_σ, which has dimension Σ_i r_i by 2.3(a).
- To interpolate v, write v_σ = Σ_i f_iσ(w_iσ), interpolate (w_iσ)_σ in each A_i by u_i, and take Σ_i f_i(u_i). This works because morphisms map staircases into staircases.

Locator: OAI26lib, Extraction/Sum.lean (Direct, Direct.laws, Direct.good, Hom.Iso.direct, Code.single, direct_pi) and Codes.lean (Code.Good.copies).

*Needs:* 2.1, 2.3, 3.2, 3.3.

**Checks.**

- *Empty family.* For I empty, the product is the zero code, good of rank 0 = Σ over the empty family.
- *Two copies.* A × A has corners of dimension 2rmB, as rank 2r requires.

### 4.4 Iterated extensions

Prove `Code.Iter.good`: if A is good of rank r and Iter(A, n, D), then D is good of rank n·r. In particular, a code isomorphic to a code good of rank r is good of rank r.

Route: induction over Iter. Under the first rule, the isomorphism is a direct sum with one summand (4.3). The second rule is 4.2.

Locator: OAI26lib, Extraction/Proof.lean (Code.Iter.good) and Codes.lean (Code.Good.iso).

*Needs:* 3.3, 4.2, 4.3.

**Checks.**

- *Two copies again.* The inclusion of the first factor and the projection onto the second make A × A an extension of A by A, obeying the laws. So Iter(A, 2, A × A), and A × A is good of rank 2r, in agreement with 4.3.

### Examples

The zero code; products of copies; the extension A → A × A → A; a code mapped bijectively onto a good code.

### Dependencies

4.1 uses 2.1, 3.1 and 3.2. 4.2 uses 2.1, 2.3, 3.2 and 3.3. 4.3 uses 2.1, 2.3, 3.2 and 3.3. 4.4 uses 3.3, 4.2 and 4.3.

## Layer 5: Strips and frames

Fix a setup q. On each of two sides, a code good of rank r is cut into strips of sections: sections whose values vanish modulo staircases chosen so that their sum fits the budget of an allowed family. Queries read the strips at the sites modulo tails. A frame chooses, on each side, a subspace of strips on which the queries at the sites of weight 0 are bijective. The frame then produces a tuple on Λ. That tuple depends on the frame only up to (1/N)-nearness, and it is compatible with extensions and direct sums.

### 5.1 Sides, weights and strips

Define:
- The *root* is ρ = W_0.
- There are two *sides*, H and V. Their *payers* are Y_0 for side H and W_1 for side V.
- On side H the *weight* of a site is 1 at every Y_i and 0 at every W_i. On side V it is d at W_1 and 0 elsewhere.
- For j < m and a < b put taper(j) = b ∸ (j ∸ P) and credit(a) = 5dP − 2dab − c.
- strip_(s,a)(σ, j) = ab + weight_s(σ)·(m + P − j) + [σ = payer_s]·(credit(a) − taper(j)).
- For a site σ₀, the family bump_(s,a,σ₀) adds taper(j) to strip_(s,a) at σ₀.

Prove:
- The weights of each side sum to d, and the payer has positive weight. ρ has weight 0 on both sides; so do the W_i on side H and the Y_i on side V.
- credit(a) ≥ P ≥ taper(j), so credit(a) − taper(j) is an ordinary difference. Moreover Σ_σ strip_(s,a)(σ, j) + taper(j) + c = d(s − j).
- strip_(s,a) is allowed, and so is bump_(s,a,σ₀) for every σ₀.
- Σ_(j<m) taper(j) ≤ Pb + P.
- strip_(s,a)(σ, j) = ab wherever weight_s(σ) = 0, and strip_(H,a)(Y_i, j) ≥ m + P − j.

Route:
- *The credit.* Since ab < b² = P and c ≤ P, credit(a) ≥ 3dP − P ≥ P ≥ b ≥ taper(j).
- *The sum.* The strips sum to 2d·ab + d(m + P − j) + credit(a) − taper(j) = d(s − j) − c − taper(j).
- *Antitone.* At the payer the weight term drops by at least 1 per step of j, while −taper(j) rises by at most 1. taper is antitone, so the bumped families are antitone too, and their sums are d(s − j) − c.
- *The taper.* taper(j) is b for j ≤ P and 0 for j ≥ P + b, so its sum is at most (P + 1)b + b(b − 1)/2 ≤ Pb + P.

Locator: OAI26lib, Extraction/Taper.lean (root, Side, payer, weight, query_root, query_H, query_V, payer_pos, sum_weight, taper, credit, strip, strip_query, strip_H, strip_cost, allowed, bump, bump_allowed, sum_taper).

*Needs:* 3.1.

**Checks.**

- *The budget at the smallest setup* (3.1: d = 2, c = 0, h = 1, L = 14, N = 1, b = 58, so P = m = 3364 and s = 23548). For side H, a = 0 and j = 0: taper(0) = 58 and credit(0) = 33640. The strip is 6728 + 33640 − 58 = 40310 at Y_0, 6728 at Y_1, and 0 at W_0 and W_1. Its sum is 47038, and 47038 + 58 + 0 = 47096 = d·s.
- For side V, a = 1 and j = 0: credit(1) = 33640 − 232 = 33408. The strip is 58 at Y_0, Y_1 and W_0, and 58 + 2·6728 + 33408 − 58 = 46864 at W_1. Its sum is 174 + 46864 = 47038, and again 47038 + 58 = 47096.
- *The taper at the smallest setup.* There m = P, so taper(j) = b for every j < m, and Σ_j taper(j) = Pb ≤ Pb + P.

### 5.2 Blank spaces, strip spaces and queries

Define:
- For allowed κ, the *blank space* is Bl(κ) = {u ∈ S_A : ev_σ(u) ∈ stair_(κ_σ)(J_σ) at every site}.
- The *strip space* of side s is the external direct sum St_s = ⊕_(a<b) Bl(strip_(s,a)), and tot : St_s → S_A is the sum of the components.
- The *query* at σ is Q_(s,σ) = sq_P ∘ ev_σ ∘ tot : St_s → J_σ/tail_P.
- The *memory* of A is M_A = J_ρ/tail_P.

Prove, for A good of rank r:

- (a) For allowed κ, r·Σ_(j<m) Σ_σ κ_σ(j) + dim Bl(κ) = dim S_A. Every J_σ/tail_P has dimension rP²; in particular dim M_A = rP².
- (b) dim St_s ≤ rP² + br(P + 2cm).
- (c) Q_(s,σ) is onto whenever σ has weight 0 on side s.
- (d) Let i < d, a < h and b′ < L with a + b′ < h. Then x^((h−1−a)P) t^((L−1−b′)P) kills ev_(Y_i)(tot w) for every w ∈ St_H.
- (e) A morphism φ : A → D maps Bl_A(κ) into Bl_D(κ). It induces maps St^A_s → St^D_s that commute with tot, and that commute with the queries through the maps J^A_σ/tail_P → J^D_σ/tail_P induced by φ_σ.

Route:
- (a) By goodness, S_A → Π_σ J_σ/stair_(κ_σ) is onto. Its target has dimension r·Σ_σ Σ_j κ_σ(j) by 2.4, as each κ_σ is antitone with values at most B (3.1). Then use rank–nullity. The memory is 2.4(b) with n = P ≤ m, B.
- (b) Take κ = strip_(s,a). By (a), 5.1 and the size of A, dim Bl ≤ r·Σ_j (d(s − j) + c) − r·Σ_j (d(s − j) − c − taper(j)) ≤ r(Pb + P + 2cm). There are b components, and b·rPb = rP².
- (c) Let R ⊆ J_σ be the inverse image under sq_P of the image of Q_(s,σ); it contains tail_P. Show t^(ab) J_σ ⊆ R by descending induction on a = b, …, 0.
  - For a = b, t^P J_σ ⊆ tail_P.
  - For a < b, the staircase of strip_(s,a)(σ, ·) is t^(ab) J_σ, since that strip is constantly ab. Take v in it. Apply goodness with the family bumped at σ, to the vector that is v at σ and 0 elsewhere. This gives u with ev_τ(u) in the staircase of strip_(s,a)(τ, ·) at every τ ≠ σ, and ev_σ(u) − v in the bumped staircase at σ, which lies in the staircase of strip_(s,a)(σ, ·). So u ∈ Bl(strip_(s,a)). Placed in the component a, u is an element of St_s, so ev_σ(u) ∈ R. The bumped staircase at σ lies in R: its terms with j ≥ P lie in x^P J_σ ⊆ tail_P, and those with j < P, where taper(j) = b, lie in t^((a+1)b) J_σ ⊆ R. Hence v ∈ R.
  - At a = 0, R = J_σ.
- (d) Each component of w lies in some Bl(strip_(H,a″)). Take a term x^j t^(strip(Y_i, j)) J of its staircase. Its product with the monomial vanishes for one of two reasons. Either (h − 1 − a)P + j ≥ m. Or j < (a + 1)P, and then (L − 1 − b′)P + strip(Y_i, j) > (L + h − 1 − a − b′)P ≥ B.
- (e) Morphisms map staircases into staircases (2.1), and they commute with evaluations.

Locator: OAI26lib, Extraction/Strips.lean (Good.sq_dim, interp, blank, Strips, total, query, blank_iff, Good.blank, Good.strip_dim, Good.grow, Good.query, Good.coarse_zero, Hom.blank, Hom.strips, Hom.total, Hom.query).

*Needs:* 2.1, 2.4, 3.1, 3.2, 3.3, 5.1; Mathlib `LinearMap.finrank_range_add_finrank_ker`.

**Checks.**

- *Smallest setup, rank 1.* St_s has dimension at most 3364² + 58·3364 = 11316496 + 195112 = 11511608, while M_A has dimension 11316496.
- *The root is read on both sides.* ρ = W_0 has weight 0 on H and on V, so both Q_(H,ρ) and Q_(V,ρ) are onto M_A by (c). A frame (5.3) uses both to identify chosen subspaces of strips with M_A.

### 5.3 Frames

Define: a *frame* of a code A consists of two things:
- a witness that A is good of some rank r;
- for each side s, a subspace U_s ⊆ St_s on which Q_(s,σ) is bijective for every site σ of weight 0 on side s.

Prove: if #k ≥ 2d, in particular if k is infinite, every code that is good of some rank has a frame.

Route: on side s, apply 1.1 with X = St_s, with I the set of sites of weight 0 on s, and with the queries Q_(s,σ). These are onto by 5.2(c), with targets of dimension rP² by 5.2(a). On side H, I consists of the d sites W_i; on side V, of the 2d − 1 sites other than W_1. The hypothesis of 1.1 is #I < #k, which holds on both sides when #k ≥ 2d.

Locator: OAI26lib, Extraction/Frame.lean (Frame, Good.frame), with k infinite. The form with #k ≥ 2d is not in the library.

*Needs:* 1.1, 5.1, 5.2.

**Checks.**

- *Counting the sites of weight 0.* For d = 2, side H has the two sites W_0 and W_1, and side V the three sites Y_0, Y_1 and W_0. So frames exist over 𝔽₄ and every larger field, and the statement says nothing over 𝔽₂ or 𝔽₃.
- *Rank 0.* For the zero code, U_s = 0 is a frame over every field.

### 5.4 The tuple of a frame

Fix a frame F of a code A good of rank r.

Define:
- Q_(s,ρ) restricted to U_s is an isomorphism onto M_A, since ρ has weight 0 on both sides. Let sec_s = tot ∘ (Q_(s,ρ) on U_s)⁻¹ : M_A → S_A.
- For i < d, let Φ_i : M_A^([h]×[L]) → J_(Y_i) send z to Σ_(a<h, b<L) x^(aP) t^(bP) ev_(Y_i)(sec_V(z_ab)).
- The *tuple of F* has space M_A. Its operator op(i, a, b) sends v to the (a, b) entry of Φ_i⁻¹(ev_(Y_i)(sec_H v)).

Prove:
- (a) For σ of weight 0 on side s, sq_P ∘ ev_σ ∘ sec_s is a bijection M_A → J_σ/tail_P.
- (b) Every Φ_i is bijective.
- (c) The tuple of F has dimension rP², and A frames it (3.4(a)) with H = sec_H and V = sec_V.

Route:
- (a) is the frame's bijectivity, composed with an isomorphism.
- (b) Apply 2.5 with (a, b) = (h, L) and f = ev_(Y_i) ∘ sec_V. Y_i has weight 0 on side V, so sq_P ∘ f is bijective by (a). And dim J_(Y_i) = r·hP·LP = hL·dim M_A.
- (c) The bijections at the W_i and Y_i are (a), and the expansion is the definition of op. For a + b′ < h, op(i, a, b′) = 0 by 2.3(b) for the coarse corner of J_(Y_i), which obeys the laws (h, L). Its opposite monomial of (a, b′) is x^((h−1−a)P) t^((L−1−b′)P), and that kills ev_(Y_i)(sec_H v) by 5.2(d), because sec_H v is tot of an element of St_H.

Locator: OAI26lib, Extraction/Frame.lean (Frame.root, Frame.launch, Frame.norm, Frame.uniq, Frame.sections, Frame.atY, Frame.sections_bij, Frame.synth_bij, Frame.coeff, Frame.tuple, Frame.synth_eq, Frame.solve, Frame.frames).

*Needs:* RankTestsAndBlockApproximation §1.1; 2.3, 2.5, 3.4, 5.2, 5.3.

**Checks.**

- *Dimension.* At the smallest setup, a frame of a code good of rank 1 gives a tuple of dimension 3364² = 11316496, on 2·1·14 = 28 letters.
- *Low letters.* For h = 1, the operators of the letters (i, 0, 0) are 0, as framing requires.

### 5.5 Comparison and functoriality

Prove, over every field:

- (a) Let F and G be frames of codes A and D, let p : M_A → M_D be any map (not necessarily linear), let u_σ : J^A_σ → J^D_σ be linear maps, and let W_H and W_V be subsets of M_A. Suppose that u_σ(x^a t^b ev_σ(sec^F_s v)) = x^a t^b ev_σ(sec^G_s(p v)) for every site σ, all a, b and every v ∈ W_s. If v ∈ W_H and op^F(λ)v ∈ W_V for every letter λ, then p(op^F(λ)v) = op^G(λ)(p v) for every λ.
- (b) Suppose a morphism φ : A → D maps every U^F_s into U^G_s, through the maps of strip spaces of 5.2(e). Then the map M_A → M_D induced by φ_ρ intertwines the tuples of F and G: it is a map of tuples.

Route:
- (a) Apply u_(Y_i) to the expansion of ev_(Y_i)(sec^F_H v) through the family op^F(i, ·, ·)v. By the hypotheses on W_V and on W_H (the latter with a = b = 0), Φ^G_i of the family (p(op^F(i, a, b)v))_(a,b) equals ev_(Y_i)(sec^G_H(p v)). That is Φ^G_i of the family (op^G(i, a, b)(p v))_(a,b). Φ^G_i is injective.
- (b) Apply (a) with u_σ = φ_σ, p the map of memories and W_s = M_A. It remains to see that φ_S(sec^F_s v) = sec^G_s(φ_ρ v). φ carries the strip element of v into U^G_s, with the same root query (5.2(e)), and the element of U^G_s with a given root query is unique.

Locator: OAI26lib, Extraction/Frame.lean (Frame.compare, Hom.Preserves, Hom.Preserves.op).

*Needs:* RankTestsAndBlockApproximation §1.1; 5.2, 5.3, 5.4.

**Boundary cases.** These record what (a) and (b) say in trivial cases. Every candidate family of operators passes them, so they do not test the comparison.

- *Identity.* For D = A and G = F, with identity u_σ and p and W_s = M_A, (a) is the identity op^F(λ) = op^F(λ). In (b), the identity morphism gives the identity map of tuples.
- *Small subsets.* For W_H = W_V = {0} and p(0) = 0, the hypotheses of (a) hold at v = 0, and the conclusion is 0 = 0.

### 5.6 Agreement gives near tuples

Prove, over every field: if A and D are good of rank r, A agrees with D at rank r, and F and G are frames of A and D, then the tuple of F is (1/N)-near the tuple of G. In particular, two frames of one good code give (1/N)-near tuples.

Route:
- *Linking the corners.* Take S′, f and g from the agreement. At each site, the maps (u_ab) ↦ Σ x^a t^b ev^A_σ(f u_ab) and (u_ab) ↦ Σ x^a t^b ev^D_σ(g u_ab) have equal kernels by agreement, and their targets both have dimension rmB. So 1.2 gives an isomorphism u_σ with u_σ(x^a t^b ev^A_σ(f z)) = x^a t^b ev^D_σ(g z) for z ∈ S′ and all a, b; outside the box both sides vanish. Let T = f(S′), of codimension at most r in S_A. Let γ = g ∘ (a right inverse of S′ → T) ∘ (a projection of S_A onto T) (Mathlib `LinearMap.exists_rightInverse_of_surjective`, `LinearMap.exists_leftInverse_of_injective`). Then u_σ(x^a t^b ev_σ(v)) = x^a t^b ev_σ(γ v) for v ∈ T.
- *The memory.* Apply 1.2 on T to sq_P ∘ ev_ρ and to sq_P ∘ ev_ρ ∘ γ. Their kernels are equal by the test of 2.4(b), transported by u_ρ. This gives an isomorphism p : M_A → M_D with p(sq_P ev_ρ v) = sq_P ev_ρ(γ v) for v ∈ T.
- *Blank spaces.* For allowed κ, γ maps T ∩ Bl_A(κ) into Bl_D(κ), by the test of 2.4(a), transported.
- *The error.* For each side s let Err_s = (S_A/T)^([b]) × St^D_s/U^G_s. Let t_s : M_A → Err_s send v to two things: the classes mod T of the b components c_a(v) of the strip element of v in U^F_s, and the class mod U^G_s of (π_a(γ c_a(v)))_a, where π_a is a projection of S_D onto Bl_D(strip_(s,a)).
  - If t_s(v) = 0, then sec^F_s v ∈ T and γ(sec^F_s v) = sec^G_s(p v). Indeed, the c_a(v) lie in T, so γ c_a(v) ∈ Bl_D(strip_(s,a)) and π_a fixes it. The strip element (γ c_a(v))_a lies in U^G_s and has root query p(v), so it is the strip element of p(v) in U^G_s.
  - dim Err_s ≤ br + br(P + 2cm), by 5.2(b) and dim U^G_s = rP².
- *Nearness.* Let pay = (t_H, (t_V ∘ op^F(λ))_(λ∈Λ)) : M_A → Err_H × Err_V^Λ. Its target has dimension at most (1 + dhL)·brP·(2ch + 2), as m = hP, and N times this is at most brP·b = rP² by the bound on b in 3.1. On ker(pay), 5.5(a), applied with the u_σ and with W_s = ker(t_s), gives p ∘ op^F(λ) = op^G(λ) ∘ p for every λ. Moreover dim M_A ≤ dim ker(pay) + (1/N)·dim M_A. So p and ker(pay) witness (1/N)-nearness.
- For two frames of one code, take S′ = S_A and f = g the identity.

Locator: OAI26lib, Extraction/Near.lean (gauge, retract, Link, Agrees.link, Link.memory, Link.blank, Link.Error, Link.cost_bound, Link.test, Link.Bill, Link.bill_bound, Link.near, Frame.near_of_agrees, Frame.near).

*Needs:* RankTestsAndBlockApproximation §1.2; 1.2, 2.4, 3.1, 3.4, 5.1, 5.2, 5.3, 5.4, 5.5; Mathlib `LinearMap.exists_rightInverse_of_surjective`, `LinearMap.exists_leftInverse_of_injective`, `LinearMap.finrank_range_add_finrank_ker`.

**Checks.**

- *The bound on b is attained at the smallest setup.* With r = 1, the target of pay has dimension at most (1 + dhL)·brP·(2ch + 2) = 29·58·3364·2 = 11316496. N times this is exactly rP² = 3364² = 11316496. With a smaller b the count would fail, which is why a setup asks b ≥ (2ch + 2)(1 + dhL)N.

**Boundary case.** For N = 1 the conclusion is 1-nearness, which holds for any two tuples of equal dimension (RankTestsAndBlockApproximation §1.2, with the subspace 0). Every pair of frames passes it, so it does not test the comparison; the statement has content only for N ≥ 2.

### 5.7 Frames of extensions and of direct sums

Prove, over every field:

- (a) Let f : A → D and g : D → E′ be short exact on sections and at every corner, with D obeying the laws of q, and let F and G be frames of A and E′. Then D has a frame K such that, on both sides, f maps U^F_s into U^K_s and g maps U^K_s into U^G_s. The induced maps of memories make the tuples of F, K and G a short exact sequence of tuples.
- (b) Let f_i : A_i → D, for I a finite type, form a direct sum (4.3), and let F_i be frames of the A_i. Then D has a frame G with Π_i (tuple of F_i) ≅ tuple of G.

Route:
- (a) A and E′ are good, of ranks r and t say, so D is good of rank r + t by 4.2. The sequence J^A_σ/tail_P → J^D_σ/tail_P → J^(E′)_σ/tail_P is short exact: it is right exact by 4.2(a), and its dimensions are rP², (r + t)P² and tP² by 2.4.
- On strip spaces g is onto, componentwise by 4.2(b) with v = 0. Choose a right inverse l_s, and let U^K_s be the image of U^F_s × U^G_s under (y, y′) ↦ f(y) + l_s(y′).
- A query at a site of weight 0 is injective on U^F_s × U^G_s. Applying g, G's frame forces y′ = 0; then injectivity on squares and F's frame force y = 0. The dimensions match, so the query is bijective on U^K_s.
- Both inclusions hold by construction. 5.5(b) gives memory maps that intertwine the tuples, and these are injective, onto and exact at ρ.
- (b) D is good of rank Σ_i r_i by 4.3. The map ⊕_i J^(A_i)_σ/tail_P → J^D_σ/tail_P is onto, between spaces of equal dimension. Let U^G_s be the image of Π_i U^(F_i)_s under the sum of the maps of strip spaces of the f_i. The weight-zero queries are bijective on it, each f_i maps U^(F_i)_s into U^G_s, and 5.5(b) gives the isomorphism.

Locator: OAI26lib, Extraction/Extension.lean (ExactRows.strips, ExactRows.sq, ExactRows.frame, Code.Ext.frame), Extraction/Sum.lean (Direct.square, Direct.frame), and Extraction/Frame.lean (raw).

*Needs:* RankTestsAndBlockApproximation §1.1; 2.4, 4.2, 4.3, 5.2, 5.3, 5.4, 5.5; Mathlib `LinearMap.exists_rightInverse_of_surjective`.

**Checks.**

- *One summand.* For a single isomorphism A → D, (b) gives a frame of D whose tuple is isomorphic to the product over a point of the tuple of F, and so to the tuple of F, since a product over a point is isomorphic to its one factor: frames transport along isomorphisms of codes.
- *Dimensions.* In (a) the memories have dimensions rP², (r + t)P² and tP², and these add as a short exact sequence requires.

### Examples

The strips of the smallest setup on both sides; the zero code and its zero frame; a frame transported along an isomorphism; the extension A → A × A → A.

### Dependencies

5.1 uses 3.1. 5.2 uses 2.1, 2.4, 3.1, 3.2, 3.3 and 5.1. 5.3 uses 1.1, 5.1 and 5.2. 5.4 uses 2.3, 2.5, 3.4, 5.2 and 5.3, and RankTestsAndBlockApproximation §1.1. 5.5 uses 5.2, 5.3 and 5.4, and RankTestsAndBlockApproximation §1.1. 5.6 uses 1.2, 2.4, 3.1, 3.4, 5.1, 5.2, 5.3, 5.4 and 5.5, and RankTestsAndBlockApproximation §1.2. 5.7 uses 2.4, 4.2, 4.3, 5.2, 5.3, 5.4 and 5.5, and RankTestsAndBlockApproximation §1.1.

## Layer 6: Extraction

Approximability descends along short exact sequences and iterated extensions once spectators are allowed. With this, the tuples of frames assemble into an extractor.

### 6.1 Isomorphisms of products of tuples

Prove, for tuples t, u, v and x on an alphabet and finite sets I and J:

- t × 0 ≅ t, t × u ≅ u × t, (t × u) × v ≅ t × (u × v), t^(I ⊔ J) ≅ t^I × t^J, and t^I ≅ t when I is a point;
- if t → u → v is short exact through f and g, then t → u × x → v × x is short exact through w ↦ (f(w), 0) and (y, z) ↦ (g(y), z);
- if t ≅ u and u is δ-near v, then t is δ-near v.

They are used together with RankTestsAndBlockApproximation §1.1, by which products of termwise isomorphic families are isomorphic; for families of two, t ≅ u gives t × v ≅ u × v. The three items belong with that section and are stated here because 6.2 and 6.3 use them.

Route: the linear isomorphisms of Mathlib `LinearEquiv.prodUnique`, `LinearEquiv.prodComm`, `LinearEquiv.prodAssoc`, `LinearEquiv.sumArrowLequivProdArrow` and `LinearEquiv.funUnique` (evaluation at the point) intertwine the operators, which act coordinatewise. The short exact sequence is checked coordinatewise. The last item holds because isomorphic tuples are 0-near and nearness composes with the errors added (RankTestsAndBlockApproximation §1.2).

Locator: OAI26lib, Extraction/Proof.lean (Tuple.Iso.times, Tuple.Near.pre, Tuple.trivial, trivial_iso, prod_comm, assoc, copies_sum, SES.times). The isomorphism t^I ≅ t for I a point is not in the library.

*Needs:* RankTestsAndBlockApproximation §§1.1 and 1.2; Mathlib `LinearEquiv.prodUnique`, `LinearEquiv.prodComm`, `LinearEquiv.prodAssoc`, `LinearEquiv.sumArrowLequivProdArrow`, `LinearEquiv.funUnique`.

**Checks.**

- *Dimensions.* dim t^(I ⊔ J) = (#I + #J)·dim t = dim(t^I × t^J).
- *Zero kernel term.* For t = 0, the sequence 0 → u → v is short exact exactly when g is an isomorphism, and then (y, z) ↦ (g(y), z) is an isomorphism, as the second item requires.

### 6.2 Descent of tuples

Define: a tuple u *descends to* a tuple v if there is a finite nonempty set I with the following property. For every repertoire C, every real e and every tuple x, if u × x is approximable over C with error e, then so is v^I × x.

Prove:
- (a) If u descends to v and u is approximable over C with error e, then so is v.
- (b) If t and v descend to w and t → u → v is short exact, then u descends to w.
- (c) Isomorphic tuples descend to each other.

Route:
- (a) Take x = 0. Use u ≅ u × 0 and v^I × 0 ≅ v^I (6.1), then descent from copies, with I nonempty, and passage to isomorphic tuples (RankTestsAndBlockApproximation §1.3).
- (b) Suppose u × x is approximable with error e.
  - The short exact sequence t → u × x → v × x (6.1) and the splitting rule of RankTestsAndBlockApproximation §1.3 make t × (v × x) approximable.
  - Descent of t, with spectator v × x, gives w^I × (v × x); reorder it to v × (w^I × x) (6.1, with the compatibility of ≅ with products of RankTestsAndBlockApproximation §1.1).
  - Descent of v gives w^J × (w^I × x); reorder it to w^(J ⊔ I) × x in the same way.
- (c) Let u ≅ v and take I a point. Then v^I × x ≅ v × x ≅ u × x (6.1, and RankTestsAndBlockApproximation §1.1 for the products with x), and approximability passes to isomorphic tuples.

Locator: OAI26lib, Extraction/Proof.lean (Tuple.Desc, Desc.app, swap, Desc.ses).

*Needs:* RankTestsAndBlockApproximation §§1.1 and 1.3; 6.1.

**Checks.**

- *Reflexive.* Every tuple descends to itself, with I a point.
- *Nonempty I is needed.* If I could be empty, the zero tuple would descend to every v, since v^∅ is the zero tuple. Then (a) would make every v approximable over the repertoire whose only template is the zero tuple. But over that repertoire every approximable tuple has dimension 0, because each of the five rules of RankTestsAndBlockApproximation §1.3 keeps dimension 0.

### 6.3 Descent of frames

Prove, over every field: if Iter(A, n, D) and F is a frame of A, then D has a frame whose tuple descends to the tuple of F.

Route: induction over Iter.
- Under the first rule, 5.7(b) with one summand gives a frame of D whose tuple is isomorphic to the product over a point of the tuple of F, hence to the tuple of F (6.1); then use 6.2(c).
- Under the second rule, the induction gives frames of L and R whose tuples descend to that of F. Since D obeys the laws, 5.7(a) glues them to a frame K of D, with a short exact sequence of tuples, and 6.2(b) applies.

Locator: OAI26lib, Extraction/Proof.lean, Code.Iter.desc.

*Needs:* 3.3, 5.3, 5.4, 5.7, 6.1, 6.2.

**Checks.**

- *One copy.* For n = 1 the frame of D has a tuple isomorphic to that of F, and the descent uses I a point.

### 6.4 The extraction theorem

Prove `exists_extractor`: if #k ≥ 2d, an extractor for k and q exists. In particular, if k is infinite, an extractor for k and q exists. One extractor sends A to the tuple of a chosen frame of A when A has a frame, and to the zero tuple otherwise.

Route: every good code has a frame (5.3). The five properties follow.
- (dim) and (frames) are 5.4(c).
- (agree) is 5.6.
- (product) The inclusions into Π_i A_i form a direct sum (4.3), so 5.7(b) gives a frame of the product whose tuple is isomorphic to Π_i E(A_i). E(Π_i A_i) is the tuple of another frame of the same code, which is good by 4.3. Conclude by 5.6 for two frames of one code, and 6.1 (an isomorphism followed by nearness).
- (descent) E(A) is the tuple of a frame F. D is good (4.4), and E(D) is the tuple of a frame of D. 6.3 gives a frame G of D whose tuple descends to that of F. E(D) is (1/N)-near the tuple of G (5.6), so the near rule of RankTestsAndBlockApproximation §1.3 makes the tuple of G approximable with error e + 1/N, and 6.2(a) gives the same for E(A).

Locator: OAI26lib, Extraction/Proof.lean (Code.extract, Good.extract_spec, Code.extractor, and the instance of Extraction), with k infinite. The form with #k ≥ 2d is not in the library.

*Needs:* RankTestsAndBlockApproximation §§1.2 and 1.3; 3.5, 4.3, 4.4, 5.3, 5.4, 5.6, 5.7, 6.1, 6.2, 6.3.

**Checks.**

- *Fields.* For d = 2 the theorem applies over 𝔽₄, 𝔽₅ and every larger field, and over every infinite field. It claims nothing over 𝔽₂ and 𝔽₃.
- *Codes that are not good.* (dim) through (descent) say nothing about codes that are not good, so an extractor may send them anywhere; the zero tuple is one choice.

### 6.5 Consequences for any extractor

Prove, for any extractor E for k and q, over any field:

- (a) If A and D are good of rank r and φ : A → D is a site-injective morphism, then E(A) is (1/N)-near E(D). Lean: `Extractor.near_of_siteInjective`.
- (b) Let I be finite, with every A_i good. If every E(A_i) is approximable over C with error e, then E(Π_i A_i) is approximable over C with error e + 1/N.
- (c) Let A be good and I finite. If E(A) is approximable over C with error e, then E(A^I) is approximable with error e + 1/N. If I is nonempty and E(A^I) is approximable over C with error e, then E(A) is approximable with error e + 1/N. Lean: `Extractor.approx_of_copies` states the second claim.

Route:
- (a) follows from 3.4 and (agree).
- (b) follows from the product and near rules of RankTestsAndBlockApproximation §1.3 and (product).
- (c) The first claim is (b) for the constant family. For the second, E(A^I) is (1/N)-near E(A)^I, by the symmetry of nearness (RankTestsAndBlockApproximation §1.2) applied to (product). Then apply the near rule, and descent from copies (RankTestsAndBlockApproximation §1.3).

Locator: OAI26lib, Codes.lean (Tuple.Near.symm, Extractor.hom, Extractor.app_pi, Extractor.app_copies, Extractor.app_of_copies).

*Needs:* RankTestsAndBlockApproximation §§1.2 and 1.3; 3.3, 3.4, 3.5.

**Checks.**

- *Nonempty I is needed in (c).* For I empty, A^I is the zero code and E(A^I) has dimension 0. It is approximable over every repertoire with every error (RankTestsAndBlockApproximation §1.3, the empty product), which says nothing about E(A).

**Boundary case.** With φ the identity, (a) says that E(A) is (1/N)-near itself, which also follows from isomorphic tuples being 0-near. Every extractor passes it, so it does not test E.

### Examples

Products with the zero tuple; descent along A → A × A → A; the extractor over 𝔽₄ for d = 2; copies of a good code.

### Dependencies

6.1 uses Mathlib's linear isomorphisms of products, and RankTestsAndBlockApproximation §§1.1 and 1.2. 6.2 uses 6.1, and RankTestsAndBlockApproximation §§1.1 and 1.3. 6.3 uses 3.3, 5.3, 5.4, 5.7, 6.1 and 6.2. 6.4 uses 3.5, 4.3, 4.4, 5.3, 5.4, 5.6, 5.7, 6.1, 6.2 and 6.3, and RankTestsAndBlockApproximation §§1.2 and 1.3. 6.5 uses 3.3, 3.4 and 3.5, and RankTestsAndBlockApproximation §§1.2 and 1.3.

## Downstream consumers

- *TwistedBundlesAndHermitianPencilsPartIV* builds codes from sheaves of modules at marked points and derives from them the compression of jets, the formal library's use of the extraction theorem (the folder JetCompression of OAI26lib). It uses 2.1, 3.1–3.5, 4.1–4.4, 6.4 and 6.5; it applies 6.4 over an algebraically closed field of prime characteristic, which is infinite.
- *TwistedBundlesAndHermitianPencilsPartV* uses 4.1–4.4 and 6.4 among the inputs of its exclusion statement.
- *RankGapsOnThickCrossesPartII* takes compressed families as a hypothesis (its §§15.2 and 15.3). The frames of its §15.2 are frames of twisted bundles on a thickened curve, a different object from the framing of a tuple by a code (3.4). It reaches this roadmap through TwistedBundlesAndHermitianPencilsPartIV, which produces such families.
- *DivisorClassesOnSurfacesOverFiniteFields* states the manuscript's frames and letters on a cross (its §8.2), and treats the manuscript's joint statement J7 (its §8.4) as a named input. This roadmap is the linear algebra of the manuscript's Section 11, which enters the manuscript's proof of that joint statement; that roadmap needs none of its sections.

## Scope and ownership

This roadmap owns:
- *The two general statements of Layer 1.*
  - The common complement of finitely many subspaces (1.1), which extends Tau Ceti's two-subspace form `Submodule.exists_isCompl_isCompl_of_finrank_eq` and its form for two maps `LinearMap.exists_injective_comp_of_surjective`.
  - Transport along equal kernels (1.2). Over a field, Tau Ceti's `TauCeti.exists_linearEquiv_comp_eq_of_injective` is its case of injective maps from a finite-dimensional space into one space of any dimension; the Tau Ceti statement also holds over a division ring. 1.2 allows any Z, kernels, and two isomorphic targets.
- *Corners and codes.* Corners, their staircases, tails and coarse corners (Layer 2); setups, codes, framing, agreement and extractors (Layer 3); goodness (Layer 4).
- *Frames and extraction.* Strips and frames (Layer 5), and the extraction theorem with its consequences (Layer 6).
- *Isomorphisms of products of tuples* (6.1). These belong with RankTestsAndBlockApproximation §1.1, which states the compatibility of ≅ with products that 6.1 uses with them.

Two general statements of commutative algebra that Layer 2 above uses for corners are stated in the roadmaps of their subjects:
- the length test for freeness over rings of finite length, with its local and algebra forms, is DeformationAndDerivedPatchingAlgebra §7.11, in its Layer 7 beside the freeness criteria over local rings of its §7.5;
- the monomial ideals of truncated polynomial rings, their quotients and their annihilators, is ZeroDimensionalIdeals §2.5, in its Layer 2, where the truncated polynomial ring is the local ring of the zero-dimensional ideal (X_1^(e_1), …, X_n^(e_n)) at its only point and the annihilators are common kernels of multiplication maps.

Layer 2 also writes out the formal library's direct routes in two variables: freeness by a count of dimensions (2.3, 2.5), and staircase and tail quotients in the coordinates of a synthesis map (2.4). The basis of box monomials of A_(m,B) and its locality, the case e = (m, B) of ZeroDimensionalIdeals §2.5, are derived in 2.1 from the standard-monomial bases of GroebnerGeometry §1.2, realised in Tau Ceti, and from Mathlib.

It leaves:
- *Part I.* Tuples, their maps, isomorphisms, short exact sequences and products, repertoires, nearness and approximability are stated by RankTestsAndBlockApproximation (§§1.1–1.3). Its later layers (programs, prices, testers and detectors) are neither used nor cited.
- *The libraries.* The avoidance of finitely many proper subspaces, the extension of isomorphisms between subspaces, polynomial evaluation in a commutative subalgebra, the membership test for ideals generated by monomials, and the criteria for units and local rings used in 2.1 are already in Mathlib. The common complement of two subspaces and the standard-monomial basis of a quotient by an ideal with a Gröbner basis are already in Tau Ceti. They are listed under the supplier contracts below.
- *Jets.* The codes of sheaves of modules at marked points and the compression of jets, the library's application of the theorem, are TwistedBundlesAndHermitianPencilsPartIV's; they are not stated here.
- *The manuscript's own form.* The manuscript's Section 11 (pp. 52–56) states several results on none of which anything here depends: the diagrams of branch sections (Definition 11.1, p. 53), Lemma 11.2 (p. 53), the choice of frames (Proposition 11.3, p. 54), the tuple extracted from a diagram and the reduction of tuples by Zariski closure (Definitions 11.4–11.5, p. 55), and Lemma 11.6 (p. 55). DivisorClassesOnSurfacesOverFiniteFields states the manuscript's frames on a cross (its §8.2).

Roadmaps with nearby words own neither these objects, nor the statements of Layer 1, nor the general statements of DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5 used in Layer 2:
- BabaiInvariantGroups treats complements of subgroups of a finite group.
- LieGroupoidsPoisson proves the common complement of two equal-dimensional real subspaces inside a route.
- JetSchemesAndArcSpaces treats truncated polynomial rings in one variable over any commutative ring, for jets; it has no monomial ideals in several variables and no annihilators.

*Comparison with the manuscript.* The extraction theorem is the linear-algebra form of the manuscript's Section 11. The two differ as follows; the manuscript is cited by printed numbers and pages.

| Point | Manuscript | This roadmap |
|---|---|---|
| Frames | Lifts through a map W₁ ⊕ W₂ → V/X′Y′V ⊕ M whose kernel has dimension O((d/P)N), giving isomorphisms R ⊗ M → V (Proposition 11.3, p. 54) | 2d sites, staircase interpolation, frames chosen in strip spaces, exact bounds (5.1–5.4) |
| Tuple | Read off from e₂⁻¹e₁ in the monomials (X′)^i (Y′)^j, i, j < d (Definition 11.4, p. 55) | Letters indexed by [d] × [h] × [L], read at the sites Y_i, zero below total degree h (3.4, 5.4) |
| Comparison of tuples | Zariski closure of simultaneous conjugates, with errors that are zero on a common subspace of codimension O(Nd³/P) (Definition 11.5, p. 55) | Approximability over a repertoire with error 1/N; degeneration enters through the splitting rule of approximability |
| Agreement | Maps between diagrams with small cokernel and defects (Lemma 11.6(i), p. 55) | Common sections with identical monomial relations and one-sided codimension r, concluding (1/N)-nearness (5.6) |
| Jets | Copies of the tuple of a fibre reduce to the tuple of the jet (Lemma 11.6(ii), p. 55) | Descent from an iterated extension of n copies (6.2, 6.3) |
| Sums | The remark after Definition 11.5 | The property (product) of an extractor |
| Fields | An algebraic closure of a finite field | Goodness over every field; extraction over every field with at least 2d elements |

*Fields.* Layers 1–4 hold over every field, except that 1.1 asks #I < #K. Layer 5 after 5.3, and 6.1–6.3, hold over every field once frames are given. Only 5.3 and 6.4 use #k ≥ 2d, and nothing is claimed over a field with fewer than 2d elements.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Algebra/Module/Submodule/Union.lean`:
  - `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`: a vector space over K is not the union of finitely many proper subspaces, fewer than #K in number; used in 1.1;
  - `Submodule.exists_forall_notMem_of_forall_ne_top`: its form for infinite K, which the library uses; a locator only.
- `Mathlib/LinearAlgebra/FiniteDimensional/Basic.lean`: `Submodule.exists_linearEquiv_restrict_eq`, which extends an isomorphism between two finite-dimensional subspaces of a space of any dimension to an automorphism of that space; used in 1.2.
- `Mathlib/LinearAlgebra/Isomorphisms.lean`: `LinearMap.quotKerEquivRange`; used in 1.2.
- `Mathlib/LinearAlgebra/Dimension/Free.lean`: `LinearEquiv.ofFinrankEq`; used in 1.2.
- `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`: `LinearMap.injective_iff_surjective_of_finrank_eq_finrank` and `LinearMap.finrank_range_add_finrank_ker` (rank–nullity); used in 1.1, 2.3, 2.5, 4.2, 5.2 and 5.6.
- `Mathlib/Algebra/Module/Projective.lean`: `LinearMap.exists_rightInverse_of_surjective`, applied over a field, where every module is projective; used in 2.3, 5.6 and 5.7.
- `Mathlib/LinearAlgebra/Basis/VectorSpace.lean`: `LinearMap.exists_leftInverse_of_injective`; used in 5.6.
- Polynomial evaluation in a commutative subalgebra: `MvPolynomial.aeval`, `Algebra.isMulCommutative_adjoin` (`Mathlib/Algebra/Algebra/Subalgebra/Lattice.lean`; the subalgebra generated by pairwise commuting elements is commutative) and `Module.compHom`; used in 2.1.
- `Mathlib/LinearAlgebra/Prod.lean` and `Mathlib/LinearAlgebra/Pi.lean`: `LinearEquiv.prodUnique`, `LinearEquiv.prodComm`, `LinearEquiv.prodAssoc`, `LinearEquiv.sumArrowLequivProdArrow` and `LinearEquiv.funUnique`, the last the evaluation (ι → M) ≅ M at the point of a one-point type ι; used in 6.1.
- `Mathlib/LinearAlgebra/Dimension/StrongRankCondition.lean`: `LinearMap.finrank_le_finrank_of_surjective`, a linear map onto a space has a source of at least its dimension; used in 2.3.
- `Mathlib/RingTheory/Ideal/Quotient/Operations.lean`: `Ideal.Quotient.liftₐ`, which factors an algebra map through the quotient by an ideal it kills; used in 2.1.
- `Mathlib/RingTheory/MvPolynomial/Ideal.lean`: `MvPolynomial.mem_ideal_span_monomial_image`. A polynomial lies in the ideal generated by the monomials of a set of exponents exactly when every exponent of its support lies above one of them; used in 2.1.
- `Mathlib/RingTheory/MvPolynomial/MonomialOrder.lean`: `MonomialOrder.degree_mem_support`, the leading exponent of a nonzero polynomial lies in its support; used in 2.1.
- `Mathlib/RingTheory/Nilpotent/Basic.lean`: `IsNilpotent.isUnit_add_left_of_commute`, a unit plus a commuting nilpotent is a unit, and `IsNilpotent.not_isUnit`, a nilpotent element of a nonzero ring is not a unit; used in 2.1.
- `Mathlib/RingTheory/LocalRing/Basic.lean`: `IsLocalRing.of_nonunits_add`, a nonzero ring whose non-units are closed under addition is local; used in 2.1.
- `Mathlib/RingTheory/Length.lean`: `Module.length`, with values in ℕ ∪ {∞}; named in the Conventions.

### From Tau Ceti

- `TauCeti/LinearAlgebra/Submodule/CommonComplement.lean`: `Submodule.exists_isCompl_isCompl_of_finrank_eq` and `LinearMap.exists_injective_comp_of_surjective`. Over any division ring, two subspaces of equal dimension of a finite-dimensional space have a common complement; in the form of maps, two surjective linear maps f, g : X → W out of a finite-dimensional space are both injective along one linear map L : W → X, whose range is a common complement of their kernels. They are the case of two maps of 1.1, the second with one target, cited after its route.
- `TauCeti/LinearAlgebra/FiniteDimensional/Extension.lean`: `TauCeti.exists_linearEquiv_comp_eq_of_injective`. Over any division ring, two injective linear maps from a finite-dimensional space into one space, of any dimension, differ by an automorphism of the target. Over a field it is the case of 1.2 named under Scope and ownership.
- `TauCeti/RingTheory/MvPolynomial/Groebner/Basic.lean`: `MonomialOrder.isGroebnerBasis_self`, every ideal is a Gröbner basis of itself; used in 2.1.
- `TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean`: `MonomialOrder.standardMonomials`, the exponents above the leading exponent of no nonzero member of an ideal, and `MonomialOrder.IsGroebnerBasis.basisQuotient`, the basis of the quotient by that ideal formed by the classes of its standard monomials, given a Gröbner basis whose nonzero members have unit leading coefficients; used in 2.1.

### From TauCetiRoadmap.RankTestsAndBlockApproximation

- §1.1: tuples on an alphabet, maps, isomorphisms and short exact sequences of tuples, products Π and ×, copies t^I, and repertoires with their size. Isomorphism is assumed to be an equivalence relation that is compatible with products.
- §1.2: δ-nearness. The facts used are these: isomorphic tuples are 0-near; nearness composes with the errors added; termwise near families have near products; nearness is symmetric; and for δ ≥ 1 any two tuples of equal dimension are δ-near.
- §1.3: approximability over a repertoire with error e, the least relation closed under five rules: templates with error 0; finite products; passage from copies t^I, I nonempty, to t; nearness, adding its error; and splitting a short exact sequence into the product of its ends. Approximability passes to isomorphic tuples, to larger errors and to copies, and the zero tuple is approximable with every error.

### From TauCetiRoadmap.DeformationAndDerivedPatchingAlgebra

- §7.11, the length test for freeness, used in 2.3(a) for the local k-algebra A_(m,B) and in 2.5 for the local ring A_(a,b) acting on a coarse corner. What is used:
  - over a commutative ring A of finite length, an A-module M generated by n elements has length_A(M) ≤ n·length_A(A), with equality exactly when the generators form a basis;
  - *local form*: over a local ring (A, 𝔪) of finite length, a finitely generated M has length_A(M) ≤ dim_(A/𝔪)(M/𝔪M)·length_A(A), with equality exactly when M is free, and then every family lifting a basis of M/𝔪M is a basis;
  - *algebra form*: if moreover A is an algebra over a field k with k → A/𝔪 bijective, the length over A of an A-module is its dimension over k, read in ℕ ∪ {∞}; in particular the length of a finite-dimensional A-module is its dimension, and length_A(A) = dim_k A.
- §7.5, Nakayama's lemma across a nilpotent ideal with no finiteness hypothesis; named in the remark after the route of 2.2, which does not use it.

### From TauCetiRoadmap.ZeroDimensionalIdeals

- §2.5, the monomial ideals of truncated polynomial rings, used in 2.4 with e = (m, B); 2.1 derives its first statements directly for e = (m, B). What is used: for a field K and A_e = K[X_1, …, X_n]/(X_1^(e_1), …, X_n^(e_n)) with every e_i ≥ 1, the box monomials form a K-basis and A_e is local with residue field K; for an ideal 𝔞 generated by monomials, with N(𝔞) the box exponents a with x^a ∉ 𝔞, the annihilator of 𝔞 is spanned by the x^(e−1−a) with a ∈ N(𝔞), 𝔞 is the set of elements killed by all of them, and for a free A_e-module F of finite rank ρ, 𝔞F is the set of elements of F killed by them and dim_K F/𝔞F = ρ·#N(𝔞).

### From TauCetiRoadmap.GroebnerGeometry

- §1.2, normal forms and the standard-monomial basis, which that roadmap records as realised in Tau Ceti by the declarations listed above; used in 2.1.

## References

- [OAI26lib] OpenAI, *Formal library accompanying the OpenAI Math Release preprints*, repository openai/math, folder lean/OAI, commit 25d68c0 (2026). Apache-2.0. Modules under lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests: Codes.lean, CodeHom.lean, and Extraction/Corner.lean, Taper.lean, Strips.lean, Frame.lean, Near.lean, Extension.lean, Sum.lean and Proof.lean. Cited by file and declaration name.
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math Release preprint, December 19, 2026 edition. Section 11, pp. 52–56; Definition 11.1 and Lemma 11.2, p. 53; Proposition 11.3, p. 54; Definitions 11.4–11.5 and Lemma 11.6, p. 55. Used only in the comparison of Scope and ownership.

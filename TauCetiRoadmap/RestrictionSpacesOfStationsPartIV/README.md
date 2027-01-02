# Roadmap: restriction spaces of stations, part IV

**Summary.** The programme this roadmap serves ends in three results that the source collection's formal assemblies reach from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and the Tate–Shafarevich group of an abelian variety over a number field is finite (TateShafarevichFiniteness). It serves them through the headline of its family, that every fair boat has hoisted plates satisfying nine pages of laws, which RestrictionSpacesOfStationsPartVI proves after RestrictionSpacesOfStationsPartV has read the hot operations of a station as intervals between the lattices built here; it proves none of the three results.

It is the fourth of six parts restating the formal library behind the local data of two machine-written manuscripts. Its objects live over a number field K with an embedding v : K → ℂ_p and a prism at (v, J) in the sense of PressureLawsAndTaggedPacketsPartIII: a local domain R with maximal ideal (p, u) and residue count q > 1, a mesh μ > 0, and branch elements β(j, σ) of T = R ⊗ O_K, one for each shift j ≤ J and σ ∈ Gal(K/ℚ), whose product over σ is X_j = p·a − u^(e_j)·b with a, b units. A *lattice* is a T-submodule of F = T[1/(pu)], and the length of Y over X is μ·log[Y : X ∩ Y]/log q. The algebra underneath, relative indices of submodules and quotients of a commutative ring by two elements, is stated for every module and every commutative ring.

Its headline theorems:
- *Relaxed lattices.* Let A be a commutative ring and s ∈ A, and for x ∈ A let lat(x) = A + x·A[1/s]. If s, x and y are nonzerodivisors of A, x and y are nonzerodivisors of A/(s), and x, y generate the unit ideal of A[1/s], then lat(xy) has index #A/(x, y) in lat(x) ∩ lat(y) (0 when infinite); for A = T and s = pu these are the relaxed lattices below.
- *The exact gap of separation.* For every prism, shift j and m ∈ ℕ, the lattice sep(j, m) of the elements congruent to an element of T modulo each β(j, σ)^m separately contains lat(X_j^m) with finite index, p^(2m·cl)·sep(j, m) ⊆ lat(X_j^m) for cl = ⌈v_p(disc K)/[K : ℚ]⌉, and the length of sep(j, m) over lat(X_j^m) is m²·p^(−j)·v_p(disc K)·log p/2.
- *Interpolation at nodes.* Given finitely many distinct nodes (j_t, σ_t), values y_t ∈ K with |v(σ_t y_t)| ≤ 1 that agree whenever the two branch elements overlap, and m_t ∈ ℕ, some r ∈ T is congruent in F to y_t modulo β(j_t, σ_t)^(m_t) for every t.
- *Prisms live over Galois fields.* A number field carrying a prism is Galois over ℚ.

PressureLawsAndTaggedPacketsPartIII supplies the prisms, Frobenius elements and the statement PrismAPI with its proof, of which only the clause on local fractions enters; the lattice modes, tensor units and universal orders that belong with RestrictionSpacesOfStationsPartII are stated in Layer 0, in the generality of that roadmap; Mathlib supplies relative indices, regular sequences, localisation and the Chinese remainder theorem, and Tau Ceti the counts of quotients at a nonzerodivisor and the exact sequences behind them.

Below, Layer 0 states lattice modes, tensor units and universal orders; Layer 1 relative indices, lengths, counts of two-element quotients, the localised ring and congruences; Layer 2 canonical, cut and relaxed lattices, forks and crates; Layer 3 branch powers, interpolation, separation with its exact gap, and the ratio lattice; Layer 4 matrix maps, cabins and realisations; Layer 5 two shifts and the lift of units.

## Conventions

- **Sources and status.**
  - OAI26lib is the collection's formal library at commit 25d68c0. Its locators are paths, with RL = lean/OAI/NumberTheory/RankCircuits/Rectangle/Local and RR = lean/OAI/NumberTheory/RankCircuits/Rectangle, followed by declaration names in plain type; they are the library's names, not Lean names of this roadmap. M1 = OAI26BSD (ranks) and M2 = OAI26TSF (Tate–Shafarevich groups) are the two manuscripts, cited by printed number and page. All three are machine-written and unrefereed: they are locators and comparisons, never inputs of a route.
  - Every section carries a status. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections and earlier sections, every numerical inequality written out. *T2*: the statement is exact and the route names the library's steps in order. "Proved in the collection's Lean development" means that the library has a declaration with a closed term for the statement; nothing is built here. Every section of this roadmap is T1.
  - PrismAPI is the statement of PressureLawsAndTaggedPacketsPartIII §3.7, kept under that name; a clause "under PrismAPI" assumes it. PressureLawsAndTaggedPacketsPartIII §3.8 proves PrismAPI, so each such clause has a primed form without the assumption.
- **Numbering.** The other parts of the family cite the sections of this roadmap as §1–§22; here the minor id is that number:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–5 | 1.1–1.5 | relative indices, lengths and gaps; two-element ideals and counts; counts at a prism; the localised ring; reduction modulo an element |
  | §§6–9 | 2.6–2.9 | canonical and cut lattices; forks; relaxed lattices; crates |
  | §§10–14 | 3.10–3.14 | branch powers and stitching; interpolation at nodes; the separated lattice; the conductor and the gap of separation; the ratio lattice |
  | §§15–17 | 4.15–4.17 | lanes and matrix maps; cabins and power lattices; letters |
  | §§18–21 | 5.18–5.21 | two shifts; one realisation at two shifts; cables and lifted units; trims and the boost |
  | §22 | Provenance | the manuscripts compared |

  A citation "§n" or "§n(x)" of this roadmap in the other parts of the family means the section with minor id n here and its clause (x). The clause letters are those of the family's citations; the clauses 1.3(g) and 2.8(e) and the primed clauses (1.3(e′), 3.11(b′), …) lie outside that numbering, and so does section 0.23, whose minor id is the first after the family's §22.
- **The prism.** K is a number field in the lowest universe, n_K = [K : ℚ], and Gal(K/ℚ) is the group of ℚ-automorphisms of K (for K not Galois, its automorphism group). p is a prime, v : K → ℂ_p a ring map (ℂ_p is Mathlib's `PadicComplex`, with |p| = 1/p) and J ∈ ℤ. The shifts are the integers j ≤ J, and the nodes are the pairs i = (j, σ) with shift(i) = j and colour(i) = σ ∈ Gal(K/ℚ). A prism P at (v, J) is that of PressureLawsAndTaggedPacketsPartIII §3.7: a local domain R with maximal ideal m_R, u ∈ R, a real μ, a ring map map from R to A_inf, naturals e_j and elements Ξ_j ∈ R for the shifts, elements β(i) of T = R ⊗_ℤ O_K and naturals c(i, k) for the nodes, with ζ_j = ghost_j ∘ map : R → ℂ_p, eval_(j,σ)(x ⊗ a) = ζ_j(x)·v(σa) and q = #(R/m_R). This roadmap uses these of its conditions:
  - *base:* q > 1; p and u are prime elements of R, neither divides the other, and m_R = (p, u);
  - *mesh:* μ > 0, and e_j > 0 with e_j·μ = p^(−j)·log p for every shift j;
  - *lifting:* v(x) ∈ ζ_j(R) for every x ∈ K with |v(x)| ≤ 1 and every shift j;
  - *Eisenstein elements:* Ξ_j = p·a − u^(e_j)·b with a, b units of R, and Π_σ β(j, σ) = Ξ_j ⊗ 1;
  - *branches:* β(i) is a nonzerodivisor of T; β(i) | x if and only if eval_i(x) = 0; β(i) divides neither u ⊗ 1 nor p; every x with |eval_i(x)| = 1 is invertible modulo β(i); #T/(β(i), u ⊗ 1) = q;
  - *overlaps:* for i ≠ k some unit a of R has β(i) | β(k) − (u ⊗ 1)^(c(i,k))·(a ⊗ 1); c is symmetric with c(i, i) = 0; (Σ_τ c((j, σ), (j, τ)))·μ = p^(−j)·diffLog(K, p); and Σ_τ c((j, σ), (j′, τ)) = e_(max(j, j′)) for shifts j ≠ j′;
  - *colours of overlapping branches:* if c(i, k) > 0 and shift(k) = shift(i) + m with m ∈ ℕ, then |v(colour(k)x) − v(colour(i)x)^(p^m)| < 1 for every x ∈ K with |v(colour(i)x)| ≤ 1; and if c(i, k) > 0, then |v(colour(k)x)| = |v(colour(i)x)| for every x ∈ K;
  - and its consequences there: each β(i) is a prime element of T, and every integer prime to p is a unit of R.

  The map to A_inf enters only through the ζ_j, and the remaining conditions of a prism (the Teichmüller condition on map(u), the Frobenius coupling at unramified p, the discriminant bound) are not used. T is free over R of rank n_K on 1 ⊗ (an integral basis of O_K) (Mathlib `Algebra.TensorProduct.basis`, `NumberField.RingOfIntegers.basis`).
- **Notation in T.** π = p ⊗ 1, U = u ⊗ 1 and X_j = Ξ_j ⊗ 1 = Π_σ β(j, σ). An element x ∈ K is *integral at the node* (j, σ) if |v(σx)| ≤ 1. σ ∈ Gal(K/ℚ) is *inertial at v* if |v(σx) − v(x)| < 1 whenever |v(x)| ≤ 1, and a map b on Gal(K/ℚ) is *inertia-coherent* if b(gσ) = b(σ) for every g inertial at v and every σ. Frobenius elements at v, Frob_v and diffLog(K, p) = v_p(disc K)·log p/n_K are those of the Conventions of PressureLawsAndTaggedPacketsPartIII, and a Frobenius at v exists when K is Galois by PressureLawsAndTaggedPacketsPartIII §3.6(a).
- **Indices, lengths and junk values.** For submodules X, Y of a module, ind(X, Y) = [Y : X ∩ Y] is Mathlib's relative index of the underlying additive subgroups, 0 when infinite, and log 0 = 0 (Mathlib's `Real.log`), so an infinite index has length 0. Lengths take two real parameters μ > 0 and q > 1; for a prism they are its mesh and its residue count. Natural-number subtraction is truncated (m_X − n = 0 when n ≥ m_X in 5.18(c)), and a count N(x, y) is a natural number, 0 when the quotient is infinite.
- **Index types and the map ι.** ι : T → F is the localisation map of 1.4, and ι^Λ its coordinatewise map T^Λ → F^Λ. Index types are written Λ (lanes X^Λ, matrices on Λ, messages in K^(Λ×Λ)).
- **Steps, with a witness.** A unit u of F acts on a lattice L with step t when u·L and L are commensurable and gap(u·L, L) = t: a positive step means that u·L is the smaller one. Witness, for K = ℚ (one colour, T = R, X_j = Ξ_j): U·lat(Ξ_j) = cut(Ξ_j, u) lies in lat(Ξ_j) with index N(Ξ_j, u) = #R/(p·a, u) = q, so U acts on lat(Ξ_j) with step +μ (2.6(c)); p acts with step e_j·μ = p^(−j)·log p, the index being #R/(u^(e_j)·b, p) = q^(e_j); and U^(−1) acts with step −μ. The opposite reading gap(L, u·L) would give −μ for U.
- **Words with other meanings.** A *lattice* here is any T-submodule of F, with no finiteness; it is not a lattice in the sense of Mathlib's `IsZLattice`. The *ghost lattice* g_X of a cabin (4.16) is unrelated to the ghost maps ghost_j, which enter only through ζ_j. The *node quotient* lat(c_X)/slit(X, Y) of 5.18 is the "node" of the manuscripts; a node i = (j, σ) is a pair as above. The *trim matrix* D_k of 5.21 is this part's; cables (5.20) and letters (4.17) are defined here, the same words naming other objects in other families; a *cabin* (4.16) is a shift with an order, not a cabin of ActivationOfProjectedProductsPartIV (ActivationOfProjectedProductsPartIV §4.16, used in ActivationOfProjectedProductsPartV) or of PressureLawsAndTaggedPacketsPartV (PressureLawsAndTaggedPacketsPartV §3.7); and a *prism* is that of PressureLawsAndTaggedPacketsPartIII, not a prism in the sense of PrismaticCohomologyPartIII §7.12. A count is written N(x, y); lattices are written L, M.

## Layer 0: lattice modes, tensor units and universal orders

This layer states three definitions that need no prism: the pairs that index the power lattices of 4.16; the maps Gal(K/ℚ) → K generated by p-integral constants and their inverse twists, with the units among them that 5.20 and 5.21 lift; and the divisibility of matrix products against units congruent to 1 that 5.21 assumes.

### 0.23 Lattice modes, tensor lifts, tensor units and universal orders

This section belongs in RestrictionSpacesOfStationsPartII, beside its lattice modes and beside its tensor units and universal orders, and is stated here in the generality of that roadmap; the internal lattice modes of that roadmap do not occur here.

Let K be a number field and p a prime, with Gal(K/ℚ) as in the Conventions. An *embedding* is a ring map w : K → ℂ_p (Mathlib `PadicComplex`). The maps Gal(K/ℚ) → K form a commutative ring under pointwise operations, and T_p(K) is the set of the maps σ ↦ a and σ ↦ σ^(−1)(a) for the a ∈ K with |w(a)| ≤ 1 at every embedding w.

- A *lattice mode* is a pair a = (shape(a), shift(a)) with shape(a) ∈ {0, 1, 2} and shift(a) ∈ ℤ; the shapes 0, 1 and 2 stand for the canonical, the separated and the ratio option of a cabin (4.16).
- A map f : Gal(K/ℚ) → K is a *tensor lift at p* if it lies in every subring of the ring of maps Gal(K/ℚ) → K that contains T_p(K), and a *tensor unit at p* if it is a tensor lift and |w(f(σ))| = 1 for every σ ∈ Gal(K/ℚ) and every embedding w.
- Let Λ be a finite type, α a type, A and B integer matrices on Λ, ℓ : Λ → α, k : Λ → ℤ and h ∈ ℕ. A and B have a *universal order of exponent h for (ℓ, k)* if, for every commutative ring S in the lowest universe, every ideal I of S and every family (ξ_a)_(a∈α) of units of S with ξ_a − 1 ∈ I for every a, every entry of A·diag(ξ_(ℓ(s))^(k_s))_(s∈Λ)·B lies in I^h, the integer matrices being read in S (Mathlib `Matrix.diagonal`, `Int.castRingHom`). The universe does not change the notion: only the finitely many a in the image of ℓ enter, and the Laurent polynomial ring S₀ = ℤ[ξ_a^(±1)] over them, with I₀ generated by the ξ_a − 1, lies in the lowest universe and maps to every other (S, I, ξ) by a ring map carrying I₀^h into I^h; so the condition at (S₀, I₀) gives it everywhere. The ring F of 1.4, where 5.21 applies it, lies in the lowest universe.

**Statement.**

(a) The tensor lifts at p are the subring of the ring of maps Gal(K/ℚ) → K generated by T_p(K) (Mathlib `Subring.closure`). So they contain 1, the maps σ ↦ a and σ ↦ σ^(−1)(a) for every a ∈ K with |w(a)| ≤ 1 at every embedding w, and every finite product of tensor lifts; they are closed under sums, differences and products; and they lie in every subring that contains T_p(K).

(b) If f is a tensor unit at p, then |w(τ(f(σ)))| = 1 for all σ, τ ∈ Gal(K/ℚ) and every embedding w.

(c) Every pair A, B has a universal order of exponent 0 for every (ℓ, k), and a universal order of exponent h for (ℓ, k) is one of every exponent h′ ≤ h.

Route (T1).
- (a) By Mathlib `Subring.mem_closure`, f lies in every subring containing T_p(K) exactly when f lies in the subring generated by T_p(K); then `Subring.one_mem`, `Subring.mul_mem`, `Subring.prod_mem` and the closure of a subring under sums and negatives.
- (b) w∘τ is an embedding.
- (c) I^0 = S (Mathlib `Ideal.one_eq_top`), and I^h ⊆ I^(h′) for h′ ≤ h (Mathlib `Ideal.pow_le_pow_right`).

*Needs:* Mathlib `PadicComplex`, `Subring.closure`, `Subring.mem_closure`, `Subring.one_mem`, `Subring.mul_mem`, `Subring.prod_mem`, `Matrix.diagonal`, `Int.castRingHom`, `Ideal.one_eq_top`, `Ideal.pow_le_pow_right`.

Locators: OAI26lib RR/Mode.lean (Gauge), RR/TensorLift.lean (TensorLift, TensorLift.one, TensorLift.mul, TensorLift.prod), RR/Gauges.lean (UniversalOrder, TensorUnit).

*Status:* T1. The three definitions are the library's, and the clauses of (a) on 1 and on products are proved in the collection's Lean development; the rest of (a), and (b) and (c), are routes written here.

**Checks.**

- *The rationals.* For K = ℚ the group Gal(ℚ/ℚ) is trivial, a map is an element of ℚ, and T_p(ℚ) is the ring ℤ_(p) of the rationals whose denominator is prime to p; so the tensor lifts at p form ℤ_(p) and the tensor units at p its units: 2 is a tensor unit at 3 and not at 2, and 1/3 is not a tensor lift at 3.
- *Generated, not merely integral.* For K = ℚ(i), Gal(K/ℚ) = {1, c} with c complex conjugation, a map is the pair (f(1), f(c)), and the elements of K integral at every embedding into ℂ_p form O = ℤ_(p)[i]; T_p(K) consists of the pairs (a, a) and (a, c(a)) for a ∈ O. At p = 5, (i, i)·(i, −i) = (−1, 1), so (1, 0) = (1/2, 1/2)·((1, 1) − (−1, 1)) is a tensor lift, 1/2 lying in ℤ_(5). At p = 2, every tensor lift is (g(i), g(−i)) for a polynomial g with coefficients in O, these pairs forming a subring that contains T_p(K) (for a = α + βi with α, β ∈ ℤ_(2), take g = α + βx); its two values differ by an element of 2·O, as i^n − (−i)^n is 0 or 2·i^n. So (1, 0) is not a tensor lift at 2, although both of its values lie in O: "every map with p-integral values" is not the definition.
- *First and second differences.* Let Λ = {1, 2, 3}, ℓ constant, B the matrix whose first column is (1, 1, 1) and whose other entries are 0, and A a matrix whose rows other than the first are 0. For the first row (1, −2, 1) and k = (2, 1, 0), the only entry of A·diag(ξ², ξ, 1)·B that can be nonzero is ξ² − 2ξ + 1 = (ξ − 1)², which lies in I²: a universal order of exponent 2. It is not one of exponent 3: in S = ℤ/27 with I = 3S and the unit ξ = 4, (ξ − 1)² = 9 is not in I³ = 0. For the first row (1, −1, 0) and k = (1, 0, 0) the entry is ξ − 1, of exponent 1 and not 2 (S = ℤ/9, I = 3S, ξ = 4: 3 is not in I² = 0).

### Examples

The tensor lifts at p of ℚ, which form ℤ_(p); the pair (1, 0) for ℚ(i), a tensor lift at 5 and not at 2; first and second differences, with universal orders of exponent 1 and 2.

### Dependencies

0.23 needs only Mathlib.

## Layer 1: relative indices, counts and the localised ring

This layer states the calculus of relative indices, lengths and gaps of submodules, the counts of quotients of a commutative ring by two elements, their values at a prism, the localisation F = T[1/(πU)] with the action of its units on lattices, and congruences modulo an element of T.

### 1.1 Relative indices, lengths and gaps

Let A be a ring and M an A-module (A is commutative in every use below). For submodules X, Y of M: the *relative index* is ind(X, Y) = [Y : X ∩ Y]; X and Y are *commensurable* if ind(X, Y) ≠ 0 ≠ ind(Y, X); for reals μ > 0 and q > 1 the *length* is len(X, Y) = μ·log ind(X, Y)/log q, and the *gap* is gap(X, Y) = len(X, Y) − len(Y, X); for a type Λ, the *lanes* X^Λ ⊆ M^Λ is the submodule of the families with every coordinate in X (Mathlib `Submodule.pi` over the whole index set). For a prism, len and gap are taken with its mesh μ and its residue count q.

**Statement.**

(a) Cited from Mathlib, on the underlying additive subgroups: ind(X, Y)·ind(Y, Z) = ind(X, Z) for X ≤ Y ≤ Z (`AddSubgroup.relIndex_mul_relIndex`); ind(X, Y) = 1 if and only if Y ≤ X (`AddSubgroup.relIndex_eq_one`); ind(f(X), f(Y)) = ind(X, Y) for an injective linear map f (`AddSubgroup.relIndex_map_map_of_injective`); ind(X ∩ Y, Y) = ind(X, Y) = ind(X, X + Y) (`AddSubgroup.inf_relIndex_right`, `AddSubgroup.relIndex_sup_left`); if ind(X, Y) ≠ 0, X ≤ V and V′ ≤ Y, then 0 ≠ ind(V, V′) ≤ ind(X, Y) (`AddSubgroup.relIndex_le_of_le_left`, `AddSubgroup.relIndex_le_of_le_right`, `AddSubgroup.relIndex_ne_zero_trans`). Stated here: ind(X^Λ, Y^Λ) = ind(X, Y)^(#Λ) for Λ finite; and the *transfer*: if f : M → N is linear, X, Y ≤ M and X′, Y′ ≤ N, and if for y ∈ Y one has y ∈ X exactly when f(y) ∈ X′, f(Y) ⊆ Y′, and every y′ ∈ Y′ is f(y) modulo X′ for some y ∈ Y, then ind(X, Y) = ind(X′, Y′).

(b) Commensurability is an equivalence relation (Mathlib `AddSubgroup.Commensurable.equivalence`; the relation is Mathlib's `AddSubgroup.Commensurable` of the underlying additive subgroups). Stated here: it is kept by injective linear maps and by lanes (Λ finite); X ≤ Y with ind(X, Y) ≠ 0 are commensurable; and if X and Y are commensurable, X ≤ V ≤ Y and X ≤ V′ ≤ Y, then V and V′ are commensurable.

(c) len ≥ 0; len(X, Y) = 0 if Y ≤ X; ind(X, Y) = q^n gives len(X, Y) = n·μ; len(X, Y) + len(Y, Z) = len(X, Z) for X ≤ Y ≤ Z with ind(X, Z) ≠ 0; len(V, V′) ≤ len(X, Y) under the hypotheses of the last clause of (a); and len(X^Λ, Y^Λ) = #Λ·len(X, Y) for Λ finite.

(d) gap(X, Y) = len(X, Y) if X ≤ Y; gap is antisymmetric and kept by injective linear maps; and gap(X, Y) + gap(Y, Z) = gap(X, Z) if X, Y are commensurable and Y, Z are commensurable.

Route (T1).
- (a) Mathlib's clauses as cited. Lanes: X^Λ ∩ Y^Λ = (X ∩ Y)^Λ, and inside the product group Y^Λ the subgroup (X ∩ Y)^Λ has index the product of the #Λ indices [Y : X ∩ Y] (Mathlib `AddSubgroup.index_pi`, read in the product of the copies of Y). Transfer: by the first hypothesis ind(X, Y) = ind(f^(−1)(X′), Y), which is ind(X′, f(Y)) by Mathlib `AddSubgroup.relIndex_comap`, and ind(X′, f(Y)) = ind(X′, X′ + f(Y)) = ind(X′, X′ + Y′) = ind(X′, Y′), since X′ + f(Y) = X′ + Y′ by the last two hypotheses.
- (b) From (a): injective maps and lanes keep non-vanishing indices; X ≤ Y gives ind(Y, X) = 1; the intermediate clause is the last clause of (a), with ind(X, Y) ≠ 0 bounding ind(V, V′) and ind(V′, V).
- (c) From (a) and log(ab) = log a + log b for a, b ≥ 1, with μ/log q > 0.
- (d) With W = X + Y + Z: X and X + Y are commensurable (X ≤ X + Y with ind(X, X + Y) = ind(X, Y) ≠ 0), so are X + Y and Z (through Y), hence X + Y and W; so W is commensurable with X, Y and Z. By (c) on X ≤ X + Y ≤ W and Y ≤ X + Y ≤ W, gap(X, Y) = len(X, W) − len(Y, W), and the three such differences add.

Known: the calculus of relative indices and commensurability with its equivalence are Mathlib's, applied as written; lengths and gaps are the collection's normalisation, which PressureLawsAndTaggedPacketsPartIV also uses inside the route of its rebates.

*Needs:* Mathlib `AddSubgroup.relIndex`, `AddSubgroup.relIndex_mul_relIndex`, `AddSubgroup.relIndex_eq_one`, `AddSubgroup.relIndex_map_map_of_injective`, `AddSubgroup.relIndex_comap`, `AddSubgroup.inf_relIndex_right`, `AddSubgroup.relIndex_sup_left`, `AddSubgroup.relIndex_le_of_le_left`, `AddSubgroup.relIndex_le_of_le_right`, `AddSubgroup.relIndex_ne_zero_trans`, `AddSubgroup.index_pi`, `AddSubgroup.Commensurable`, `Submodule.pi`, `Real.log`.

Locators: OAI26lib RL/Rix.lean (rix, rix_comap, rix_map, rix_via, rix_lanes, rix_ne_zero, rix_le), RL/Gap.lean (Linked, Linked.trans, linked_of_le, Linked.sub, Linked.map, len, len_add, len_le, len_lanes, gap, gap_map, gap_add), RR/Probe/Crate.lean (Linked.lanes).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *Gaps add only between commensurable submodules.* In ℤ with μ/log q = 1: ind(2ℤ, 3ℤ) = 2 and ind(3ℤ, 2ℤ) = 3, so gap(2ℤ, 3ℤ) = log(2/3); with gap(3ℤ, 5ℤ) = log(3/5), the sum is log(2/5) = gap(2ℤ, 5ℤ). For 0, ℤ, 2ℤ, which are not commensurable (ind(0, ℤ) = 0 is infinite): gap(0, ℤ) = 0 and gap(ℤ, 2ℤ) = −log 2 ≈ −0.693147, but gap(0, 2ℤ) = 0, so (d) fails without its hypothesis.
- *Lanes over the empty type.* For Λ empty, X^Λ = Y^Λ is the zero submodule of the zero module, so X^Λ ⊆ Y^Λ for all X, Y: the clause of 4.15(a) comparing lanes needs Λ nonempty, while ind(X^Λ, Y^Λ) = 1 = ind(X, Y)^0 needs nothing.

### 1.2 Two-element ideals, bi-regular pairs, counts and coats

Let A be a commutative ring and x, y, z ∈ A. (x, y) is the ideal generated by x and y (Mathlib `Ideal.span`); the *count* is N(x, y) = #A/(x, y) (Mathlib `Nat.card`, so 0 when the quotient is infinite); x, y form a *bi-regular pair* (`IsBiregularPair`) if both are nonzerodivisors and x | yz implies x | z; and z *coats* (x, y) with defect m if z^k ∈ (x^n, y) whenever n + m ≤ k + 1.

**Statement.**

(a) Bi-regularity is symmetric. For a bi-regular pair, x | z and y | z give xy | z, and yz ∈ (x, ya) if and only if z ∈ (x, a). A prime nonzerodivisor x and a nonzerodivisor y with x ∤ y are bi-regular; (x, 1) is bi-regular for x a nonzerodivisor; if (x, y) and (x, z) are bi-regular, so is (x, yz); if (x, y) is, so is (x^n, y^m); and for x a nonzerodivisor and a finite family (y_t), (x, Π y_t) is bi-regular when every (x, y_t) is, the empty product included.

(b) N is symmetric, N(x, 1) = 1, and for (x, y) bi-regular and any z, N(x, yz) = N(x, y)·N(x, z); hence N(x, y^n) = N(x, y)^n, N(x^n, y^m) = N(x, y)^(nm), and N(x, Π y_t) = Π N(x, y_t) when every (x, y_t) is bi-regular.

(c) If z ∈ (x, y) and n + m ≤ k + 1, then z^k ∈ (x^n, y^m); if z ∈ (x, a_t) for every t in a finite set s, then z coats (x, Π_(t∈s) a_t^(m_t)) with defect Σ_(t∈s) m_t. If a ∈ (x, y) and b ∈ (x, z), then ab ∈ (x, yz), and likewise for finite products. If x | yu − zv with u, v units, then (x, y) = (x, z). If y ∈ (x, z) and N(x, y) = N(x, z) ≠ 0, then (x, y) = (x, z).

Route (T1).
- (a) Elementary. Symmetry: if y | xz, say xz = yw, then x | yw gives w = xb, and xz = xyb gives z = yb as x is a nonzerodivisor. The cancellation: yz = xb + yac gives x | y(z − ac), so x | z − ac.
- (b) Multiplication by y carries A onto (x, y) modulo (x, yz), and z′ ∈ (x, z) exactly when yz′ ∈ (x, yz), by (a); the transfer of 1.1(a) gives ind((x, yz), (x, y)) = N(x, z), and the tower (x, yz) ≤ (x, y) ≤ A gives the product. Equivalently, in B = A/(x) the class ȳ of y is a nonzerodivisor (Tau Ceti `Ideal.Quotient.isLeftRegular_mk_iff`), so #B/(ȳ·z̄) = #B/(ȳ)·#B/(z̄) by Tau Ceti `Ideal.natCard_quotient_span_singleton_mul`, and B/(ȳ·z̄), B/(ȳ), B/(z̄) are A/(x, yz), A/(x, y), A/(x, z) by Mathlib `DoubleQuot.quotQuotEquivQuotSup`. This is the exact sequence of the Known paragraph below, read on cardinalities, with the value 0 for an infinite term.
- (c) Coats by induction on the factors: if z coats (x, y) with defect m and z = ux + va, then for n + 1 + m + 1 ≤ k + 2, z^(k+1) = ux·z^k + va·z^k lies in (x^(n+1), ay), since z^k ∈ (x^n, ay) by induction on n and z^k ∈ (x^(n+1), y). The first clause is the case of one factor. The units clause: x | yu − zv puts y·u in (x, z) and z·v in (x, y). The last clause: (x, y) ⊆ (x, z), and 1.1(a) gives ind((x, y), (x, z)) = 1 from the tower (x, y) ≤ (x, z) ≤ A.

Known, cited. For a nonzerodivisor x, the pair x, y is bi-regular exactly when x, y is a weakly regular sequence on A in Mathlib's sense (`RingTheory.Sequence.IsWeaklyRegular`) and y is a nonzerodivisor; by (a) the order does not matter. For a commutative ring B, a nonzerodivisor a of B and an ideal I of B, the sequence 0 → B/I → B/aI → B/(a) → 0, the first map multiplication by a, is exact (Mathlib `Ideal.mulQuot_injective`, `Ideal.exact_mulQuot_quotOfMul`, `Ideal.quotOfMul_surjective`; for lengths, `Ring.ord_mul`). With B = A/(x), a the class of y and I generated by the class of z, it reads 0 → A/(x, z) → A/(x, yz) → A/(x, y) → 0 whenever x | yw implies x | w, the only clause of bi-regularity that (b) uses. Lengths add along it, possibly infinite ones: this is Tau Ceti `TauCeti.length_quotient_span_pair_mul_eq_add_of_mem_nonZeroDivisors`, in the file of lengths of quotients by two equations that GroebnerEliminationAndBezout §6.4 names. Cardinalities multiply along it, with the value 0 for an infinite one: for a nonzerodivisor a of B and any ideal I, #B/(a·I) = #B/(a)·#B/I is Tau Ceti `Ideal.natCard_quotient_span_singleton_mul_ideal`, and (b) is its case B = A/(x), a = ȳ, I = (z̄), read in A. Counts in place of lengths, and the bi-regular pair as the hypothesis, are the collection's normalisation.

*Needs:* §1.1; Mathlib `Ideal.span`, `Nat.card`, `DoubleQuot.quotQuotEquivQuotSup`, `Ideal.mulQuot_injective`, `Ideal.exact_mulQuot_quotOfMul`, `Ideal.quotOfMul_surjective`; Tau Ceti `Ideal.natCard_quotient_span_singleton_mul`, `Ideal.natCard_quotient_span_singleton_mul_ideal`, `Ideal.Quotient.isLeftRegular_mk_iff`.

Locators: OAI26lib RL/Box.lean (box, Bi, Bi.symm, Bi.dvd, Bi.box_cancel, bi_prime, bi_one, Bi.mul, Bi.pow, Bi.powers, bi_prod, mult, mult_comm, mult_one, Bi.mult_mul, Bi.mult_pow, Bi.mult_powers, mult_prod), RL/Coat.lean (Coat, Coat.insert, coat_prod, box_pow, box_mul, box_prod, box_eq), RL/Split.lean (box_ext).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *Counts in ℤ[t].* 2 is prime in ℤ[t], so (2, f) is bi-regular for every f with nonzero reduction f̄ modulo 2, and N(2, f) = 2^(deg f̄). Then N(2, t·(t² + t + 1)) = 8 = N(2, t)·N(2, t² + t + 1), and N(4, t³) = #(ℤ/4)[t]/(t³) = 64 = N(2, t)^(2·3).
- *Bi-regularity is needed in (b).* In ℤ, 2 | 2·1 and 2 ∤ 1, so (2, 2) is not bi-regular, and N(2, 2·2) = #ℤ/2 = 2 while N(2, 2)·N(2, 2) = 4.
- *The exponent bound of (c) is sharp.* In ℤ[x, y] with z = x + y ∈ (x, y) and n, m ≥ 1, z^k = Σ_i C(k, i)·x^i·y^(k−i) lies in (x^n, y^m) exactly when every i ≤ k has i ≥ n or k − i ≥ m, that is when n + m ≤ k + 1: so (x + y)² ∈ (x², y) but x + y ∉ (x², y).
- *Equal counts must be nonzero.* In ℤ[t] with x = 0, y = t² and z = t: y ∈ (x, z) and N(0, t²) = N(0, t) = 0 (both quotients are infinite), but (t²) ≠ (t).
- *The library notion.* For nonzerodivisors x, y, Mathlib's weakly regular sequence [x, y] asks that x act injectively on A and y on A/xA, and the second is exactly the implication x | yz ⇒ x | z: so the pair (2, t) of ℤ[t] is bi-regular in both orders, and (2, 2) of ℤ, whose second element is 0 on ℤ/2, is not.

### 1.3 Counts at a prism

Let P be a prism at (v, J).

**Statement.**

(a) In R, (p, u) is bi-regular with N(p, u) = q. In T, the pairs (π, U), (β(i), π), (β(i), U), (X_j, π) and (X_j, U) are bi-regular, and so are (β(i), β(k)) for i ≠ k, (β(i), X_k) if shift(i) ≠ k, and (X_j, X_k) if j ≠ k; and X_j = Π_σ β(j, σ) = π·a − U^(e_j)·b with a, b units of T.

(b) If x | X_j, then (x, π) = (x, U^(e_j)); and (β(i), β(k)) = (β(i), U^(c(i, k))) for i ≠ k. Hence X_j ∈ (π, U^(e_j)), π ∈ (X_j, U^(e_j)) and U^(e_j) ∈ (X_j, π).

(c) N(β(i), U) = q, N(β(i), π) = q^(e_shift(i)), N(β(i), β(k)) = q^(c(i, k)) for i ≠ k, and N(β(i), X_k) = q^(e_max(shift(i), k)) if shift(i) ≠ k.

(d) If k = j + n with n ∈ ℕ, then e_j = p^n·e_k; so j ≤ k gives e_k ≤ e_j.

(e) If K is Galois: N(X_j, U) = q^(n_K) and N(X_j, π) = q^(n_K·e_j); and for j < k, N(X_j, X_k) = q^(n_K·e_k), (X_j, X_k) = (X_j, U^(e_k)), and (X_k^N, X_j) = (X_k^N, π) whenever e_k·N ≤ e_j.

(e′) For every prism at (v, J), the conclusions of (e) hold.

(f) If e_j·m + b ≤ e_j·a, then π^a ∈ (X_j^m, U^b); if e_j·(m + a) ≤ b, then U^b ∈ (X_j^m, π^a).

(g) For every number field K and every prism at (v, J), #Gal(K/ℚ) = n_K; hence K is Galois over ℚ.

Route (T1).
- (a) p and u are prime and neither divides the other (PressureLawsAndTaggedPacketsPartIII §3.7), and (p, u) = m_R, so N(p, u) = q. T is free over R on 1 ⊗ (an integral basis), and (r ⊗ 1)·x has coordinates r·x_t, so regularity and the cancellation of r ⊗ 1 are read coordinatewise. β(i) is prime and divides neither π nor U, nor β(k) for k ≠ i (eval_i(β(k)) ≠ 0, a consequence there); then 1.2(a). X_j = Ξ_j ⊗ 1 with the units a ⊗ 1, b ⊗ 1.
- (b) The units clause of 1.2(c), from X_j = π·a − U^(e_j)·b and from β(i) | β(k) − U^(c(i,k))·unit.
- (c) #T/(β(i), U) = q is a condition of the prism; then (b) and 1.2(b); N(β(i), X_k) = Π_σ q^(c(i, (k, σ))), and the sum of the overlaps over another shift is e_(max(shift(i), k)).
- (d) e_j·μ = p^(−j)·log p and e_k·μ = p^(−k)·log p, with μ > 0.
- (e) N(U, Π_σ β(j, σ)) = Π_σ N(U, β(j, σ)) = q^(#Gal(K/ℚ)) by 1.2(b), and #Gal(K/ℚ) = n_K for K Galois; (b) for π; N(X_j, X_k) = Π_σ N(β(j, σ), X_k) with max(j, k) = k. Then X_k ∈ (π, U^(e_k)) ⊆ (X_j, U^(e_k)), as e_k ≤ e_j by (d), and both counts are q^(n_K·e_k) ≠ 0, so the last clause of 1.2(c) applies; similarly U^(e_k·N) ∈ (X_k^N, π) by 1.2(c) (exponents N and 1, power N), so X_j ∈ (π, U^(e_j)) ⊆ (X_k^N, π), both counts being q^(n_K·e_k·N).
- (f) As e_j > 0, e_j·m ≤ e_j·a gives m ≤ a and b ≤ e_j·(a − m); 1.2(c) with π ∈ (X_j, U^(e_j)), exponents m and a − m and power a gives π^a ∈ (X_j^m, U^(e_j·(a−m))) ⊆ (X_j^m, U^b). Dually, 1.2(c) with U^(e_j) ∈ (X_j, π), exponents m and a and power m + a.
- (g) Count (U, X_j) in two ways. By (a) and 1.2(b), N(U, X_j) = Π_σ N(U, β(j, σ)) = q^(#Gal(K/ℚ)). Also (U, X_j) = (U, π·a) = (U, π), a being a unit and e_j > 0, and T/(π, U) ≅ (R/m_R)^(n_K) as T is free of rank n_K over R, so N(U, X_j) = q^(n_K). As q > 1, #Gal(K/ℚ) = n_K, and K is Galois over ℚ by Mathlib `IsGalois.of_card_aut_eq_finrank`.
- (e′) (e) and (g).

*Needs:* §1.2; PressureLawsAndTaggedPacketsPartIII §3.7; Mathlib `Algebra.TensorProduct.basis`, `NumberField.RingOfIntegers.basis`, `IsGalois.of_card_aut_eq_finrank`.

Locators: OAI26lib RL/Axes.lean (baseBi, baseMult, axes, beta_pi, beta_U, beta_beta, X_eq, box_switch, box_beta, mult_beta_U, mult_beta_pi, mult_beta_beta, X_pi, X_U, beta_X, X_X, mult_X_U, mult_X_pi), RL/Split.lean (X_in, pi_in, U_in, e_scale, e_anti, mult_beta_X, mult_X_X, box_lo, box_hi), RL/Squeeze.lean (pi_box, U_box); for (g), the prism's fields in RankCircuits/Prism.lean (WPrism.prod_beta, WPrism.beta_card, WPrism.q_gt), which carry no Galois hypothesis.

*Status:* (a)–(f) T1; proved in the collection's Lean development. (g) and (e′) T1, routes written here; the library states (e) under the Galois hypothesis and has no declaration for (g).

**Checks.**

- *The base conditions in a model, and e_max.* R = ℤ_p[[u]] satisfies the base conditions with q = p. With Ξ_j = p − u^(e_j): N(Ξ_j, u) = #R/(p, u) = p and N(Ξ_j, p) = #R/(u^(e_j), p) = p^(e_j); and for e_j > e_k, (Ξ_j, Ξ_k) = (Ξ_k, u^(e_k)·(1 − u^(e_j−e_k))) = (p, u^(e_k)), of count p^(e_k). At p = 3 with e_0 = 162 and e_1 = 54 (so e_0 = 3·e_1, as (d) asks), the count is 3^54: the exponent is e_(max(0,1)) = e_1, and the variant e_(min(j,k)) would give 3^162. For K = ℚ, where β(j) = Ξ_j, this is (c) with c(j, k) = e_(max(j,k)).
- *A field with no prism.* K = ℚ(∛2) has #Gal(K/ℚ) = 1 and n_K = 3; a prism over it would give q^1 = q^3 in the route of (g), impossible as q > 1. So no prism exists over K, in accordance with (g).
- *The rationals.* For K = ℚ, n_K = 1: N(X_j, U) = q and N(X_j, π) = q^(e_j), the values of the witness in the Conventions.

### 1.4 The localised ring and its lattices

Let P be a prism at (v, J). F = T[1/(πU)] is Mathlib's localisation away from πU (`Localization.Away`, characterised by `IsLocalization.Away`), with ι : T → F. A *lattice* is a T-submodule of F. For a ∈ F, a·L = {ax : x ∈ L}; p and U also denote the units ι(π) and ι(U) of F. A unit u of F *acts on L with step t* if u·L and L are commensurable and gap(u·L, L) = t.

**Statement.**

(a) πU is a nonzerodivisor of T, ι is injective, and π, U and every nonzero integer are units of F; there is a unique ring map κ : K → F with κ(a) = ι(1 ⊗ a) for a ∈ O_K.

(b) For a unit u, L ↦ u·L preserves order, meets, sums and suprema and keeps ind, len and gap; a·(L + M) = a·L + a·M; ι(t)·L ⊆ L for t ∈ T, so p^n·L ⊆ L and U^n·L ⊆ L for n ∈ ℕ.

(c) If u acts on L with step t and L, M are commensurable, then u acts on M with step t; 1 acts with step 0; if u and w act on L with steps t and s, then uw, u^(−1) and u^n (n ∈ ℤ) act on L with steps t + s, −t and n·t.

Route (T1).
- (a) πU is a nonzerodivisor by 1.3(a), so ι is injective; π and U divide πU. An integer n ≠ 0 is p^k·m with p ∤ m, m is a unit of R (PressureLawsAndTaggedPacketsPartIII §3.7, consequences) and p = ι(π) a unit of F. K is the localisation of O_K at the nonzero integers, whose images are units, so κ exists (Mathlib `IsLocalization.lift`) and is unique.
- (b) u· is an injective T-linear map of F with inverse u^(−1)·; then 1.1(a) and 1.1(d).
- (c) 1.1(d): gap(u·M, M) = gap(u·M, u·L) + gap(u·L, L) + gap(L, M) and gap(u·M, u·L) = gap(M, L); gap(uw·L, L) = gap(u·(w·L), u·L) + gap(u·L, L); the inverse by moving by u^(−1); powers by induction.

*Needs:* §§1.1 and 1.3; PressureLawsAndTaggedPacketsPartIII §3.7; Mathlib `Localization.Away`, `IsLocalization.Away`, `IsLocalization.lift`.

Locators: OAI26lib RL/Fraction.lean (localization, pivot_reg, inject, pi_unit, U_unit, nat_unit_F, int_unit_F, κ, κ_of), RL/Move.lean (Lattice, scale, move, scale_le, mem_mul_ι, shift_inf, scale_sup, scale_iSup, rix_shift, Linked.shift, len_shift, gap_shift, StepCost, of_link, one, mul, inv, pow, zpow).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *Why F and not T.* For K = ℚ, κ(1/ℓ) for a prime ℓ ≠ p is ι of the inverse of ℓ in R, so it lies in ι(T); but κ(1/p) = p^(−1) does not, as π ∈ m_R·T is not a unit of T (T/m_R·T ≅ (R/m_R)^(n_K) ≠ 0). So no ring map K → T extends a ↦ 1 ⊗ a, and κ needs the localisation.
- *Steps are additive and signed.* With the witness of the Conventions (K = ℚ), U acts on lat(Ξ_j) with step μ, so U² acts with step 2μ and U^(−1) with step −μ, as (c) says; p·U^(−e_j) acts with step e_j·μ − e_j·μ = 0.

### 1.5 Reduction modulo an element; clean elements

Let P be a prism at (v, J). For x ∈ T and a, b ∈ F, a ≡ b mod x means ι(x) | a − b in F. x is *clean* if (πU, x) is bi-regular. I(x) = ι(x)·F, a lattice.

**Statement.**

(a) Congruence modulo x is a ring congruence; x | y and a ≡ b mod y give a ≡ b mod x.

(b) 1, every β(i) and every X_j are clean, and so are products and powers of clean elements.

(c) For x clean and y, z ∈ T: ι(y) ≡ ι(z) mod x if and only if x | y − z.

(d) a ∈ I(x) if and only if a ≡ 0 mod x; x | y gives I(y) ⊆ I(x); u·I(x) = I(x) for units u of F; and a ∈ L + I(x) if and only if a ≡ b mod x for some b ∈ L.

(e) Let L ⊇ I(x). Then u·L ⊇ I(x) for every unit u; a ≡ b mod x and b ∈ L give a ∈ L; a ≡ b mod x and b·M ⊆ L give a·M ⊆ L for every lattice M; and if a ∈ (x, b) in T and u = ι(b) is a unit of F, then ι(a)·L ⊆ u·L.

Route (T1).
- (a), (d) Elementary, I(x) being an ideal of F.
- (b) 1.2(a) and 1.3(a): (πU, β(i)) and (πU, X_j) are bi-regular as products of bi-regular pairs.
- (c) If ι(y − z) = ι(x)·ι(t)/(πU)^n, then (πU)^n·(y − z) = x·t in T, and (x, (πU)^n) is bi-regular by 1.2(a), so x | y − z.
- (e) a = xs + bt gives ι(a) ≡ u·ι(t) mod x, and u·ι(t)·L ⊆ u·L ⊇ I(x).

*Needs:* §§1.2, 1.3 and 1.4.

Locators: OAI26lib RL/Principal.lean (atX, atX_zero, atX_eq, atX_mono, Clean, clean_one, Clean.mul, Clean.pow, clean_prod, clean_beta, clean_X, atX_ι_zero, atX_ι), RL/On.lean (I, On, mem_I, I_mono, I_mul, I_shift, mem_pad, On.shift, On.of_zero, On.of_eq, On.scale_le, On.scale_box).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *π is not clean, and (c) fails for it.* πU | π·U while πU ∤ U, so (πU, π) is not bi-regular. Indeed ι(π) is a unit of F, so ι(1) ≡ ι(0) mod π although π ∤ 1 in T: the cleanness hypothesis of (c) cannot be dropped.

### Examples

The relative indices of 2ℤ, 3ℤ and 5ℤ; counts N(2, f) = 2^(deg f̄) in ℤ[t]; the model ring ℤ_p[[u]] with Ξ_j = p − u^(e_j); the rationals, where T = R, the only colour is the identity and X_j = β(j) = Ξ_j.

### Dependencies

1.1 needs only Mathlib. 1.2 needs 1.1. 1.3 needs 1.2 and PressureLawsAndTaggedPacketsPartIII §3.7. 1.4 needs 1.1, 1.3 and PressureLawsAndTaggedPacketsPartIII §3.7. 1.5 needs 1.2, 1.3 and 1.4.

## Layer 2: canonical, cut and relaxed lattices

This layer defines the canonical lattice lat(x) = ι(T) + I(x) and the cut lattices, computes their indices by counts, proves the Chinese remainder theorem in F for clean elements generating the unit ideal, and measures relaxed lattices, whose index it also states over every commutative ring localised away from an element, and crates.

### 2.6 Canonical lattices and cuts

Let P be a prism at (v, J). O = ι(T); for x, y ∈ T, the *canonical lattice* is lat(x) = O + I(x) and the *cut lattice* is cut(x, y) = ι(y)·O + I(x).

**Statement.**

(a) a ∈ lat(x) if and only if a ≡ ι(t) mod x for some t ∈ T; lat(1) = F; lat(x) is closed under products; x | y gives lat(y) + I(x) = lat(x); and if L ⊇ I(x) and a ∈ lat(x), then a·L ⊆ L.

(b) a ∈ cut(x, y) if and only if a ≡ ι(yt) mod x for some t ∈ T; ι(y)·lat(x) ⊆ cut(x, y) ⊆ lat(x); cut(x, y) = u·lat(x) if u = ι(y) is a unit; L ⊇ I(x) and ι(y) ∈ L give cut(x, y) ⊆ L; and y ∈ (x, z) gives cut(x, y) ⊆ cut(x, z).

(c) For x clean: ι(z) ∈ cut(x, y) if and only if z ∈ (x, y); ind(cut(x, y), lat(x)) = N(x, y); and if u = ι(y) is a unit and N(x, y) = q^n, then u acts on lat(x) with step n·μ.

Route (T1).
- (a), (b) From 1.5.
- (c) The first clause by 1.5(c). The transfer of 1.1(a) along ι with X = (x, y), Y = T, X′ = cut(x, y) and Y′ = lat(x), every a ∈ lat(x) being some ι(t) modulo I(x) ⊆ cut(x, y), gives the index. Then u·lat(x) = cut(x, y) ⊆ lat(x) with index q^n ≠ 0, and 1.1(c) gives the step.

*Needs:* §§1.1, 1.2, 1.4 and 1.5.

Locators: OAI26lib RL/Canon.lean (O, lat, cut, mem_lat, lat_one, lat_pad, lat_mul, On.scale_lat, mem_cut, cut_lat, cut_shift, scale_lat_cut, cut_le, cut_order, ι_cut, rix_cut, step_of_mult).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *Two extreme cuts.* cut(x, 1) = O + I(x) = lat(x), and cut(x, x) = I(x) since ι(x)·O ⊆ I(x). For x clean, (c) then reads ind(I(x), lat(x)) = N(x, x) = #T/(x), which is lat(x)/I(x) ≅ T/(x) by 1.5(c). For K = ℚ and x = Ξ_j this index is 0 as soon as R/(Ξ_j) is infinite, as it is for ℤ_p[[u]]/(p − u^(e_j)), the ring of integers of ℚ_p(p^(1/e_j)): the junk value 0 of an infinite index, not a failure of (c).
- *The step of U.* For K = ℚ and x = Ξ_j, N(Ξ_j, u) = q, so U acts on lat(Ξ_j) with step μ, the witness of the Conventions.

### 2.7 Forks: the Chinese remainder theorem in F

Let P be a prism at (v, J). x, y ∈ T *fork* if both are clean and ι(x), ι(y) are coprime in F. The *focus* f(x, y) ∈ F is a chosen element with f ≡ 1 mod x and f ≡ 0 mod y (any element if there is none).

**Statement.**

(a) Forking is symmetric; if x, y fork and x, z fork, then x, yz fork; x^m, y^n fork when x, y do; and a clean x that forks every f_t (t ∈ s, s finite) forks Π_(t∈s) f_t.

(b) If x, y fork: f(x, y) ≡ 1 mod x and f(x, y) ≡ 0 mod y; for a, b ∈ F some c ∈ F has c ≡ a mod x and c ≡ b mod y; and a ≡ b mod x and a ≡ b mod y give a ≡ b mod xy.

(c) β(i), β(k) fork for nodes i ≠ k; X_j, X_k fork for shifts j ≠ k.

Route (T1). The Chinese remainder theorem for two comaximal principal ideals of F (Mathlib `Ideal.quotientInfRingEquivPiQuotient`, `IsCoprime.mul_dvd`): if ι(x)·s + ι(y)·t = 1, then f = ι(y)·t qualifies, and c = f·(a − b) + b for the given a, b. (a) Products and powers of coprime elements are coprime, with 1.5(b). (c) U^(c(i,k)) ∈ (β(i), β(k)) by 1.3(b), with U a unit of F; X_j and X_k are products of such factors (1.3(a)).

Known: the Chinese remainder theorem is Mathlib's, applied to two principal ideals of F.

*Needs:* §§1.3, 1.4 and 1.5; Mathlib `IsCoprime.mul_dvd`, `Ideal.quotientInfRingEquivPiQuotient`.

Locators: OAI26lib RL/CRT.lean (Fork, Fork.clean, Fork.mul, Fork.powers, Fork.combine, focusOn, Fork.focus, Fork.glue, fork_prod, fork_beta, fork_X).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *No branch element forks itself.* β(i) is clean and not a unit of F (by 1.5(c), ι(1) ≡ 0 mod β(i) would give β(i) | 1), so ι(β(i)) is not coprime to itself: β(i), β(i) do not fork, while β(i), 1 do, with f(β(i), 1) = 1 as a valid focus.

### 2.8 Relaxed lattices

Let P be a prism at (v, J). For x, y ∈ T, double(x, y) = lat(x) ∩ lat(y), which contains lat(xy).

**Statement.** Let x, y fork.

(a) For a ∈ lat(x), f(x, y)·a ∈ double(x, y); for every a ∈ F, f(x, y)·a ∈ lat(xy) if and only if a ∈ cut(x, y); and every a ∈ double(x, y) is f(x, y)·z modulo lat(xy) for some z ∈ lat(x).

(b) ind(lat(xy), double(x, y)) = N(x, y).

(c) f(x, y)·a + f(y, x)·b ∈ lat(xy) if and only if some z ∈ lat(xy) has z ≡ a mod x and z ≡ b mod y.

(d) If lat(y) ⊆ L, then ind(lat(xy), lat(x) ∩ L) = N(x, y)·ind(lat(y), L).

(e) The general form of (b). Let A be a commutative ring and s ∈ A, let ι_s : A → A[1/s] be Mathlib's localisation away from s, and for x ∈ A let the *canonical lattice* of x at s be the A-submodule ι_s(A) + ι_s(x)·A[1/s] of A[1/s] (`canonicalLattice`); for A = T and s = πU it is lat(x). If (s, x) and (s, y) are bi-regular pairs (1.2) and ι_s(x), ι_s(y) are coprime in A[1/s], then the canonical lattice of xy at s has index N(x, y) = #A/(x, y) in the intersection of the canonical lattices of x and y at s, both sides being 0 when infinite (`relIndex_canonicalLattice_mul`). Clause (b) is its case A = T, s = πU, for x, y forking.

Route (T1).
- (a) If f·a ≡ ι(t) mod xy, reduction modulo y gives y | t (1.5(c)), t = yt′, and reduction modulo x gives a ≡ ι(yt′); conversely 2.7(b). Given a ∈ double(x, y), a ≡ ι(t) mod y; take z = a − ι(t).
- (b) The transfer of 1.1(a) along multiplication by f(x, y), from lat(x) to double(x, y) modulo lat(xy), and 2.6(c).
- (c) 2.7(b) and 1.5(e).
- (d) The identity transfers ind(double(x, y), lat(x) ∩ L) to ind(lat(y), L): for z ∈ L glue w ≡ 0 mod x and w ≡ z mod y (2.7(b)); then w ∈ lat(x) ∩ L, as L ⊇ I(y), and z − w ∈ lat(y). Then the tower lat(xy) ⊆ double(x, y) ⊆ lat(x) ∩ L and (b).
- (e) The routes of 1.5(c), 2.6(c), 2.7(b) and of (a), (b) use of πU only that x and y are clean, and run with s in place of πU; in the form of the Known paragraph below: write lat_s and I_s(z) = ι_s(z)·A[1/s]. As (s, x) is bi-regular, so is (x, s^n) for every n (1.2(a)), so ι_s(t) ∈ I_s(x) exactly when x | t, and lat_s(x)/I_s(x) ≅ A/(x); likewise for y and for xy, whose pair with s is bi-regular by 1.2(a). The Chinese remainder theorem in A[1/s] (Mathlib `Ideal.quotientInfRingEquivPiQuotient`) gives I_s(x) ∩ I_s(y) = I_s(xy) and identifies the intersection of lat_s(x) and lat_s(y), modulo I_s(xy), with A/(x) × A/(y); the subgroup lat_s(xy)/I_s(xy) ≅ A/(xy) is the image of A, which is injective as (x) ∩ (y) = (xy) in A (a multiple yt of y lying in (x) has ι_s(x) | ι_s(y)·ι_s(t), so ι_s(x) | ι_s(t) by coprimality, that is ι_s(t) ∈ I_s(x); hence x | t and yt ∈ (xy)). Its cokernel is A/(x, y) by the exactness of the Mayer–Vietoris sequence of (x) and (y) (Tau Ceti `Submodule.shortExact_quotientInfSupShortComplex`).

Known, cited. For submodules S, S′ of a module M over any ring, 0 → M/(S ∩ S′) → M/S × M/S′ → M/(S + S′) → 0, with a ↦ (a, a) and (a, b) ↦ a − b, is exact (Tau Ceti `Submodule.shortExact_quotientInfSupShortComplex`; for ideals the first map is Mathlib's `Ideal.quotientInfToPiQuotient`, injective). Modulo I(xy), (b) is its case M = T, S = (x), S′ = (y): (x) ∩ (y) = (xy), since for a multiple yt of y lying in (x), ι(x) | ι(y)·ι(t) gives ι(x) | ι(t) by coprimality and then x | t by 1.5(c); F/I(xy) = F/I(x) × F/I(y) (2.7), lat(x)/I(x) = T/(x) and lat(xy)/I(xy) = T/(xy) (1.5(c)), and the image of T/(xy) in T/(x) × T/(y) has index #T/(x, y).

*Needs:* §§1.1, 1.2, 1.4, 1.5, 2.6 and 2.7; Mathlib `Localization.Away`, `Ideal.quotientInfRingEquivPiQuotient`; Tau Ceti `Submodule.shortExact_quotientInfSupShortComplex`.

Locators: OAI26lib RL/Double.lean (double, lat_double, on_double, goes, lands, onto, rix_double, joint, rix_relax).

*Status:* (a)–(d) T1; proved in the collection's Lean development. (e) T1, route written here; the library states (b) for a prism and s = πU.

**Checks.**

- *The degenerate fork.* For x clean and y = 1: x, 1 fork, double(x, 1) = lat(x) ∩ F = lat(x) = lat(x·1), and (b) reads 1 = N(x, 1).
- *Two shifts over the rationals.* For K = ℚ, x = Ξ_j and y = Ξ_k with j < k, (b) gives the index N(Ξ_j, Ξ_k) = q^(e_k), the count of 1.3(e) with n_K = 1 and of the model of 1.3.
- *The general form, and coprimality.* In A = ℤ[t] with s = t, x = 2 and y = 2 + t, the pairs (t, 2) and (t, 2 + t) are bi-regular (modulo t both are 2, a nonzerodivisor of ℤ), and y − x = t is a unit of ℤ[t, 1/t], so ι_s(x) and ι_s(y) are coprime. Modulo I_s(x) and I_s(y) the canonical lattices are 𝔽₂[t] inside 𝔽₂[t, 1/t] and ℤ inside ℤ[1/2] (t ↦ −2), and (e) gives the index #ℤ[t]/(2, t) = 2. Without coprimality (e) fails: in A = ℤ with s = 1 and x = y = 2 the pair (1, 2) is bi-regular and every canonical lattice is ℤ, so the index is 1, while #ℤ/(2, 2) = 2.

### 2.9 Crates

Let P be a prism at (v, J). For k, d ∈ ℕ the *crate* is C(k, d) = p^k·O + U^d·O.

**Statement.**

(a) C(k, d) ⊆ O, and ι(x) ∈ C(k, d) if and only if x ∈ (π^k, U^d).

(b) ind(C(k, d), O) = q^(k·d·n_K); C(k, d) and O are commensurable, and len(C(k, d), O) = k·d·n_K·μ.

(c) C(k, d + e) ∩ U^d·O = U^d·C(k, e).

(d) For a type Λ and a T-submodule X of F^Λ, its *trace* is the preimage of X under ι^Λ : T^Λ → F^Λ. ι^Λ has range O^Λ, ind(trace X, T^Λ) = ind(X, O^Λ), and the trace of C(k, d)^Λ is (π^k, U^d)^Λ.

Route (T1).
- (a) ι is an injective ring map.
- (b) By (a), ind(C(k, d), O) = #T/(π^k, U^d). Coordinates in 1 ⊗ (an integral basis) identify T/(π^k, U^d) with (R/(p^k, u^d))^(n_K), and #R/(p^k, u^d) = N(p, u)^(k·d) = q^(k·d) by 1.2(b) and 1.3(a); then 1.1.
- (c) For x = U^d·ι(y): U^d·y ∈ (π^k, U^(d+e)) if and only if y ∈ (π^k, U^e), by 1.2(a), (π^k, U^d) being bi-regular.
- (d) The transfer of 1.1(a).

*Needs:* §§1.1, 1.2, 1.3, 1.4 and 2.6.

Locators: OAI26lib RR/Probe/Crate.lean (crate, crate_O, crate_ι, push, trace, push_range, rix_trace, trace_crate, rix_crate, crate_link, length_crate), with RR/Probe/Flat.lean (flat, flat_plinth) and RL/Annex.lean (Pane) for the coordinates; RL/Cross.lean (crate_cross).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *Degenerate and smallest crates.* C(0, d) = O + U^d·O = O, of index 1 = q^0, and likewise C(k, 0) = O. For K = ℚ, C(1, 1) = p·O + U·O has index #R/(p, u) = q and length μ.

### Examples

The cuts cut(x, 1) = lat(x) and cut(x, x) = I(x); the relaxed lattice of Ξ_j and Ξ_k over the rationals, of index q^(e_k); the crate C(1, 1) over the rationals, of length μ.

### Dependencies

2.6 needs 1.1, 1.2, 1.4 and 1.5. 2.7 needs 1.3, 1.4, 1.5 and Mathlib's Chinese remainder theorem. 2.8 needs 1.1, 1.2, 1.4, 1.5, 2.6 and 2.7, and its clause (e) Mathlib's Chinese remainder theorem and Tau Ceti's exact Mayer–Vietoris sequence of two submodules. 2.9 needs 1.1, 1.2, 1.3, 1.4 and 2.6.

## Layer 3: branch powers, interpolation, separation and the ratio lattice

This layer splits X_j^m into its branch powers, interpolates values of K at finitely many nodes by one element of T, defines the separated lattice with its representatives and portraits, bounds and computes its gap from the canonical lattice through the overlaps of the prism, and enlarges it to the ratio lattice.

### 3.10 Branch powers and stitching

Let P be a prism at (v, J), j a shift and m ∈ ℕ. For σ ∈ Gal(K/ℚ): the *branch power* B_σ = β(j, σ)^m, its complement O_σ = Π_(τ≠σ) B_τ, the *branch projector* e_σ = f(B_σ, O_σ) (2.7), and the *stitching map* st : F^(Gal(K/ℚ)) → F, st(a) = Σ_σ e_σ·a_σ, an F-linear map.

**Statement.** Π_σ B_σ = B_σ·O_σ = X_j^m; each B_σ is clean and forks O_σ and every Π_(τ∈s) B_τ with σ ∉ s. If a ≡ b mod B_σ for every σ, then a ≡ b mod X_j^m. And st(a) ≡ a_σ mod B_σ for every σ.

Route (T1). 1.3(a), 1.5(b) and 2.7; induction over s with 2.7(b). e_τ ≡ 0 mod O_τ, hence modulo B_σ for τ ≠ σ, and e_σ ≡ 1 mod B_σ.

*Needs:* §§1.3, 1.4, 1.5 and 2.7.

Locators: OAI26lib RL/Colors.lean (B, prod_B, B_dvd, clean_B, fork_B, combine_B, other, projector, fork_other, mul_other, stitch, stitch_eq, stitch_at).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *One colour, and order 0.* For K = ℚ, B = X_j^m, O_σ = 1 (the empty product), e_σ ≡ 1 mod X_j^m and st(a) = e_σ·a ≡ a. For m = 0 every B_σ is 1 and every congruence modulo B_σ holds.

### 3.11 Interpolation at nodes

Let P be a prism at (v, J).

**Statement.**

(a) For nodes i ≠ k with c(i, k) = 0, β(i) and β(k) are coprime in T; if t ∈ T has |eval_i(t)| = 1, then β(i) and t are coprime in T.

(b) Under PrismAPI: if x ∈ K is integral at the node i, some a, b ∈ T have β(i), a coprime and ι(a)·κ(x) = ι(b).

(b′) The conclusion of (b) holds for every prism, without the hypothesis PrismAPI.

(c) Under PrismAPI: let s be a finite set, g an injective map from s to the nodes, y_t ∈ K integral at g(t) for t ∈ s, coherent (c(g(t), g(t′)) > 0 implies y_t = y_t′), and m_t ∈ ℕ. Then some r ∈ T has ι(r) ≡ κ(y_t) mod β(g(t))^(m_t) for every t ∈ s.

(c′) The conclusion of (c) holds for every prism, without the hypothesis PrismAPI.

Route (T1).
- (a) (β(i), β(k)) = (β(i), U^0) = T by 1.3(b); the prism gives β(i) | t·y − 1 for some y (PressureLawsAndTaggedPacketsPartIII §3.7).
- (b) Local fractions (PrismAPI) at v∘σ, σ the colour of i: a′x = b′ with a′, b′ ∈ O_K and |v(σa′)| = 1; then a = 1 ⊗ a′, b = 1 ⊗ b′, and eval_i(a) = v(σa′) has absolute value 1, so (a) applies.
- (c) Induction on s, with r = 0 for s empty. Adding t: take r for s, a, b for y_t by (b), f_t′ = β(g(t′))^(m_t′), and d = Π f_t′ over the t′ ∈ s with y_t′ ≠ y_t. Each such g(t′) ≠ g(t) has c(g(t), g(t′)) = 0 by coherence, so f_t is coprime to d·a by (a): u·f_t + w·d·a = 1. Put r′ = r + w·d·(b − a·r). Modulo f_t: ι(r′) ≡ ι(r) + ι(w·d·a)·(κ(y_t) − ι(r)) ≡ κ(y_t). Modulo f_t′ for t′ ∈ s: either y_t′ = y_t and the correction is ≡ ι(w·d·a)·(κ(y_t) − κ(y_t′)) = 0, or f_t′ | d.
- (b′), (c′) PrismAPI holds (PressureLawsAndTaggedPacketsPartIII §3.8, whose clause on local fractions rests on the integral weak approximation of PressureLawsAndTaggedPacketsPartIII §3.6(c)); then (b), (c).

*Needs:* §§1.3, 1.4 and 1.5; PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8.

Locators: OAI26lib RL/Interpolate.lean (cop_beta, cop_beta_unit, IntegralNode, node_den, interpolate).

*Status:* (a) T1; (b), (c) T1 under PrismAPI; proved in the collection's Lean development ((b), (c) under the instance argument PrismAPI). (b′), (c′) T1 from (b), (c) and PressureLawsAndTaggedPacketsPartIII §3.8.

**Checks.**

- *Coherence is needed.* For K = ℚ and shifts j ≠ k, c(j, k) = e_(max(j,k)) > 0, and (Ξ_j, Ξ_k) = (Ξ_j, U^(e_(max(j,k)))) lies in the maximal ideal (p, u) of T = R: Ξ_j and Ξ_k are not coprime, so (a) needs c(i, k) = 0, and the values at two overlapping nodes must agree in (c). The values 0 at the node of shift j and 1 at that of shift k, with exponents 1, have no interpolant: by 1.5(c) it would give Ξ_j | r and Ξ_k | r − 1, so 1 ∈ (Ξ_j, Ξ_k) ⊆ (p, u). Not every incoherent pair of values fails: the values 0 and p, which differ too, are interpolated with exponents 1 by r = g·Ξ_j for any g, h ∈ R with p = g·Ξ_j + h·Ξ_k, which exist as p ∈ (Ξ_j, U^(e_j)) ⊆ (Ξ_j, U^(e_(max(j,k)))) = (Ξ_j, Ξ_k) (1.3(b), and e_(max(j,k)) ≤ e_j by 1.3(d)).

### 3.12 The separated lattice and representatives

Let P be a prism at (v, J), j a shift, m ∈ ℕ and B_σ as in 3.10. The *separated lattice* is sep(j, m) = ⋂_σ lat(B_σ). a ∈ F *represents* y : Gal(K/ℚ) → K at (j, m) if a ≡ κ(y(σ)) mod B_σ for every σ; the *portrait* of y is st(κ∘y).

**Statement.**

(a) a ∈ sep(j, m) if and only if a ≡ st(ι∘r) mod X_j^m for some r : Gal(K/ℚ) → T; lat(X_j^m) ⊆ sep(j, m); st maps the families with a_σ ∈ lat(B_σ) into sep(j, m); a ∈ sep(j, m) gives a·sep(j, m) ⊆ sep(j, m); and m ≤ n gives sep(j, n) + I(X_j^m) = sep(j, m).

(b) The portrait of y represents y.

(c) Under PrismAPI: x integral at the node i gives κ(x) ∈ lat(β(i)^m); if a represents y and every y(σ) is integral at (j, σ), then a ∈ sep(j, m); if moreover y is coherent at j (c((j, σ), (j, τ)) > 0 implies y(σ) = y(τ)), then a ∈ lat(X_j^m).

(c′) The conclusions of (c) hold for every prism, without the hypothesis PrismAPI.

Route (T1).
- (a) 2.6 and 3.10. For the padding: a ≡ ι(r_σ) mod β(j, σ)^m for every σ gives st_n(ι∘r) ∈ sep(j, n), congruent to ι(r_σ) modulo β(j, σ)^n, hence modulo β(j, σ)^m, so a ≡ st_n(ι∘r) mod X_j^m, st_n being the stitching map at exponent n.
- (b) 3.10.
- (c) 3.11(c) at one node, resp. at the nodes (j, σ) for all σ with the values y(σ) and exponent m; then 3.10 and 1.5(e).
- (c′) 3.11(c′) in place of 3.11(c).

*Needs:* §§1.4, 1.5, 2.6, 3.10 and 3.11.

Locators: OAI26lib RL/Sep.lean (sep, mem_sep, lat_sep, on_sep, stitch_sep, sep_iff, sep_scale, sep_pad, Represents, portray, represents_portray, κ_lat_beta, Represents.mem_sep, Represents.mem_lat).

*Status:* (a), (b) T1; (c) T1 under PrismAPI; proved in the collection's Lean development ((c) under PrismAPI). (c′) T1 from (c) and 3.11(c′).

**Checks.**

- *One colour.* For K = ℚ, sep(j, m) = lat(X_j^m), so the gap of 3.13 vanishes, as diffLog(ℚ, p) = 0 there gives. For m = 0, sep(j, 0) = lat(1) = F.

### 3.13 The conductor and the gap of separation

Let P be a prism at (v, J), j a shift and m ∈ ℕ. cl(K, p) = ⌈diffLog(K, p)/log p⌉, a natural number (Mathlib `Nat.ceil`); the *contact* of a set s of colours at j is contact(s) = Σ_(σ,τ∈s) c((j, σ), (j, τ)); O_σ(m) is O_σ of 3.10 at exponent m.

**Statement.**

(a) Σ_τ c((j, σ), (j, τ)) ≤ e_j·cl(K, p).

(b) π^cl ∈ (β(j, σ), O_σ(1)) and π^(2m·cl) ∈ (β(j, σ)^m, O_σ(m)).

(c) p^(2m·cl)·sep(j, m) ⊆ lat(X_j^m).

(d) ind(lat(X_j^m), sep(j, m))² = q^(m²·contact(Gal(K/ℚ))); so lat(X_j^m) and sep(j, m) are commensurable.

(e) If K is Galois: contact(Gal(K/ℚ))·μ = n_K·p^(−j)·diffLog(K, p), and gap(lat(X_j^m), sep(j, m)) = m²·n_K·p^(−j)·diffLog(K, p)/2.

(e′) For every prism at (v, J), the conclusions of (e) hold.

Route (T1).
- (a) Times μ > 0, the left side is p^(−j)·diffLog(K, p) (the sum of the overlaps of one shift, PressureLawsAndTaggedPacketsPartIII §3.7) and the right side p^(−j)·log p·cl; and diffLog(K, p) ≤ cl·log p as log p > 0.
- (b) U^(Σ_τ c) = Π_(τ≠σ) U^(c((j,σ),(j,τ))) (c(i, i) = 0) lies in (β(j, σ), O_σ(1)) by 1.3(b) and the product clause of 1.2(c). π ∈ (β(j, σ), U^(e_j)) (1.3(b)), and 1.2(c) with exponents 1 and cl and power cl (1 + cl ≤ cl + 1) gives π^cl ∈ (β(j, σ), U^(e_j·cl)) ⊆ (β(j, σ), O_σ(1)) by (a). Then 1.2(c) with exponents m and m and power 2m, and O_σ(m) = O_σ(1)^m.
- (c) For a ∈ sep(j, m), a ≡ st(ι∘r) mod X_j^m (3.12(a)); it suffices that π^(2m·cl)·e_σ·ι(r_σ) ∈ lat(X_j^m) for each σ, that is, by 2.8(a) (x = B_σ, y = O_σ) and 2.6(c), that π^(2m·cl)·r_σ ∈ (B_σ, O_σ): this is (b).
- (d) Induction over s ⊆ Gal(K/ℚ) for ind(lat(Π_(σ∈s) B_σ), ⋂_(σ∈s) lat(B_σ))² = q^(m²·contact(s)). Adding σ ∉ s multiplies the index by N(B_σ, Π_(τ∈s) B_τ) = q^(m²·Σ_(τ∈s) c((j,σ),(j,τ))) (2.8(d), 1.2(b), 1.3(c)), and contact(s ∪ {σ}) = contact(s) + 2·Σ_(τ∈s) c((j, σ), (j, τ)), c being symmetric with c(i, i) = 0.
- (e) Sum the overlap condition over the n_K colours; then len = m²·contact·μ/2 by (d), and gap = len by 1.1(d).
- (e′) (e) and 1.3(g).

Known, compared. The route of PressureLawsAndTaggedPacketsPartIII §3.8 obtains the overlap sum from the discriminant. Its classical counterpart, not used here, is the different exponent of a monogenic extension of local fields as the valuation of the derivative of the minimal polynomial at the generator, the sum of the valuations of the differences from the other conjugates: the different is owned by the completed roadmap LocalFieldsRamification (its contract *Different and discriminant*), and the monogenic formula is Tau Ceti `TauCeti.natCast_differentExponent_eq_addVal_aeval_derivative_minpoly`.

*Needs:* §§1.1, 1.2, 1.3, 1.4, 2.6, 2.8, 3.10 and 3.12; PressureLawsAndTaggedPacketsPartIII §3.7; Mathlib `Nat.ceil`.

Locators: OAI26lib RL/Conduct.lean (clearance, conduct_c, conduct_single, conduct_many, conduct), RL/SepGap.lean (contact, contact_insert, mult_rest, sep_sq, linked_sep, contact_mass, gap_sep).

*Status:* (a)–(e) T1; proved in the collection's Lean development. (e′) T1 from (e) and 1.3(g).

**Checks.**

- *ℚ(i) at 2.* disc = −4 and n_K = 2, so diffLog = log 2 ≈ 0.693147 and cl = 1. The overlap condition gives c((j, 1), (j, conj)) = e_j, so (a) holds with equality, contact = 2e_j, and (e) gives the gap m²·2^(−j)·log 2: at j = 0 the values 0.693147, 2.772589 and 6.238325 for m = 1, 2, 3; by (d) the index is q^(m²·e_j), of length m²·e_j·μ, the same values.
- *Ceiling, not floor.* For ℚ(√−3) at 3, diffLog = (log 3)/2 ≈ 0.549306, so Σ_τ c = e_j/2 and cl = ⌈1/2⌉ = 1, and (a) reads e_j/2 ≤ e_j. With the floor, ⌊1/2⌋ = 0, (a) would read e_j/2 ≤ 0, false as e_j > 0.
- *Unramified primes.* If p ∤ disc K, diffLog(K, p) = 0, so cl = 0, every c((j, σ), (j, τ)) = 0, contact = 0, the index of (d) is 1 and sep(j, m) = lat(X_j^m), consistent with (c) at cl = 0.

### 3.14 Exchange of p against U; the ratio lattice

Let P be a prism at (v, J), j a shift and m ∈ ℕ. ρ_j = p·U^(−e_j), a unit of F, and the *ratio lattice* is ratio(j, m) = Σ_(k∈ℤ) ρ_j^k·sep(j, m).

**Statement.**

(a) If L ⊇ I(X_j^m) and a, b ∈ ℤ satisfy e_j·m ≤ e_j·a + b, then (p^a·U^b)·L ⊆ L.

(b) sep(j, m) ⊆ ratio(j, m); ρ_j^k·ratio(j, m) ⊆ ratio(j, m) for k ∈ ℤ; p^m·ratio(j, m) ⊆ sep(j, m); a ∈ sep(j, m) gives a·ratio(j, m) ⊆ ratio(j, m); m ≤ n gives ratio(j, n) + I(X_j^m) = ratio(j, m); and 0 ≤ e_j·a + b gives (p^a·U^b)·ratio(j, m) ⊆ ratio(j, m).

Route (T1).
- (a) For a, b ≥ 0, 1.4(b). For a ≥ 0 > b: e_j·m + (−b) ≤ e_j·a, so π^a ∈ (X_j^m, U^(−b)) by 1.3(f), and 1.5(e) gives p^a·L ⊆ U^(−b)·L. For a < 0: b ≥ e_j·(m − a) ≥ 0, so U^b ∈ (X_j^m, π^(−a)) by 1.3(f), and U^b·L ⊆ p^(−a)·L.
- (b) p^m·ρ_j^i = p^(m+i)·U^(−e_j·i) with e_j·m ≤ e_j·(m + i) − e_j·i, and (a) for sep(j, m) (3.12(a)); the padding of 3.12(a) moved by ρ_j^k (1.5(d)); and p^a·U^b = ρ_j^a·U^(e_j·a+b).

*Needs:* §§1.3, 1.4, 1.5 and 3.12.

Locators: OAI26lib RL/Squeeze.lean (pp_uu), RL/Ratio.lean (rat, ratio, ratio_base, sep_ratio, on_ratio, ratio_rat, ratio_clear, ratio_scale, ratio_pad, ratio_pp_uu).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *Exchanges at the boundary of (a).* a = m + 1 and b = −e_j satisfy e_j·m ≤ e_j·(m + 1) − e_j, so ρ_j·p^m·L ⊆ L; a = −1 needs b ≥ e_j·(m + 1), so p^(−1)·U^(e_j·(m+1))·L ⊆ L. For m = 0, L ⊇ I(1) = F, so L = F and both are trivially true; ratio(j, 0) = F.

### Examples

The branch projectors over the rationals (one colour, e_σ ≡ 1); the gap of separation of ℚ(i) at 2, m²·2^(−j)·log 2; the vanishing gap at unramified primes; the ratio lattice at m = 0, which is F.

### Dependencies

3.10 needs 1.3, 1.4, 1.5 and 2.7. 3.11 needs 1.3, 1.4, 1.5 and PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8; its primed clauses are the ones that need PressureLawsAndTaggedPacketsPartIII §3.8. 3.12 needs 1.4, 1.5, 2.6, 3.10 and 3.11. 3.13 needs 1.1, 1.2, 1.3, 1.4, 2.6, 2.8, 3.10, 3.12 and PressureLawsAndTaggedPacketsPartIII §3.7. 3.14 needs 1.3, 1.4, 1.5 and 3.12.

## Layer 4: matrix maps on lanes, cabins and letters

This layer lets matrices over F act on lanes of lattices, bundles a shift and an order into a cabin with its three lattice options and its power lattices, and defines the matrix maps that realise a family of matrices over K, one for each colour.

### 4.15 Lanes, matrix maps and masts

Let P be a prism at (v, J) and Λ a finite type. For a matrix A over F on Λ, A· : F^Λ → F^Λ is x ↦ Ax (Mathlib `Matrix.mulVec`), a T-linear map; for a matrix A over K, κ(A) is the entrywise image; for a prime ℓ and e ∈ ℤ, the *mast* M(ℓ, e) = κ(ℓ^e) is a unit of F.

**Statement.**

(a) For every index type Λ, finite or not: X^Λ ⊆ Y^Λ if and only if X ⊆ Y, when Λ is nonempty; X^Λ + Y^Λ = (X + Y)^Λ; X^Λ ∩ Y^Λ = (X ∩ Y)^Λ; u·(X^Λ) = (u·X)^Λ for a unit u; and the preimage of X^Λ under u· is (u^(−1)·X)^Λ.

(b) A· maps X^Λ into Y^Λ if and only if A_(rs)·X ⊆ Y for all r, s ∈ Λ. A ↦ A· is additive, multiplicative, F-linear and unital; κ(AB) = κ(A)·κ(B) and κ(1) = 1.

(c) κ(ℓ^e·1) = M(ℓ, e)·1; M(ℓ, e + e′) = M(ℓ, e)·M(ℓ, e′); if u is a unit of F equal to ℓ, then M(ℓ, e) = u^e; M(p, e) = p^e; and for ℓ ≠ p, M(ℓ, e)·L = L for every lattice L.

Route (T1). Coordinatewise; (b) on single coordinates, a family with one nonzero coordinate testing each entry; (c) e ↦ M(ℓ, e) is a homomorphism from ℤ, and ℓ ≠ p is ι of a unit of T (PressureLawsAndTaggedPacketsPartIII §3.7, consequences).

*Needs:* §§1.1 and 1.4; PressureLawsAndTaggedPacketsPartIII §3.7; Mathlib `Matrix.mulVec`.

Locators: OAI26lib RL/Rack.lean (lanes_le, lanes_sup, lanes_inf, lanes_shift, lanes_unshift, penNib, penNib_le), RL/Stylus.lean (penNib_mul, penNib_add, penNib_sub, penNib_smul, penNib_one, float, float_mul, float_one, mast, float_pow, mast_add, mast_as, mast_p, mast_off).

*Status:* T1; proved in the collection's Lean development.

**Checks.**

- *The prime p is not absorbed.* M(p, 1)·O = p·O, which is not O, as π is not a unit of T: the last clause of (c) needs ℓ ≠ p. For ℓ ≠ p, M(ℓ, 1)·O = O.
- *The empty index type.* For Λ empty the first clause of (a) fails (X^Λ ⊆ Y^Λ always), as the Check of 1.1 computes.

### 4.16 Cabins, lattice options and power lattices

Let P be a prism at (v, J). A *cabin* X = (j, m) is a shift j and an order m ∈ ℕ. Its *code* is c_X = X_j^m, its branch powers B_X(σ) = β(j, σ)^m, its *ghost lattice* g_X = I(c_X), and its lattice options r_X(0) = lat(c_X) (canonical), r_X(1) = sep(j, m) (separated) and r_X(2) = ratio(j, m) (ratio). A *lattice mode* a = (shape(a), shift(a)), with shape(a) ∈ {0, 1, 2} and shift(a) ∈ ℤ, is that of 0.23; the *power lattice* of X at a is P_X(a) = p^(shift(a))·r_X(shape(a)). X *divides* Y if m_X = 0, or j_X = j_Y and m_X ≤ m_Y.

**Statement.**

(a) r_X(0) ⊆ r_X(1) ⊆ r_X(2); every r_X(i) and every P_X(a) contains g_X; u·g_X = g_X for units u; P_X(i, 0) = r_X(i) and P_X(i, s + e) = p^e·P_X(i, s); and x ∈ r_X(1) and i ≥ 1 give x·r_X(i) ⊆ r_X(i).

(b) If m_X = 0: c_X = 1, g_X = F, and every lattice containing g_X is F.

(c) If X divides Y: c_X | c_Y, B_X(σ) | B_Y(σ), g_Y ⊆ g_X, r_Y(i) + g_X = r_X(i) and P_Y(a) + g_X = P_X(a).

(d) c_X is clean. If K is Galois: U acts on lat(c_X) with step m·n_K·μ, p acts on lat(c_X) with step m·n_K·p^(−j)·log p, and lat(c_X) is commensurable with every r_X(i) and every P_X(a).

(d′) For every prism at (v, J), the conclusions of (d) hold.

Route (T1).
- (a), (c) 2.6, 3.12 and 3.14 (the paddings, moved by p^(shift(a)), 1.5(d)); for m_X = 0 in (c), g_X = F.
- (b) X_j^0 = 1 and I(1) = F.
- (d) 1.5(b) for cleanness. 2.6(c) with N(X_j^m, U) = q^(m·n_K) and N(X_j^m, π) = q^(m·n_K·e_j) (1.2(b), 1.3(e)), and e_j·μ = p^(−j)·log p. lat(c_X) and sep(j, m) are commensurable by 3.13(d); p^m acts on sep(j, m) by 1.4(c), so p^m·sep(j, m) and sep(j, m) are commensurable, and p^m·sep(j, m) ⊆ p^m·ratio(j, m) ⊆ sep(j, m) (3.14(b)) makes p^m·sep(j, m) and p^m·ratio(j, m) commensurable (1.1(b)), hence sep(j, m) and ratio(j, m); P_X(a) and r_X(i) by the step of p^(shift(a)).
- (d′) (d) and 1.3(g).

*Needs:* §§0.23, 1.1, 1.2, 1.3, 1.4, 1.5, 2.6, 3.12, 3.13 and 3.14.

Locators: OAI26lib RR/Dock/Cabin.lean (Cabin, code, beta, ghost, lat, sep, ratio, rack, berth, rack_mono, on, on_berth, ghost_shift, berth_twist, scale_sep, ghost_off, top_off, Part, Part.code, Part.beta, Part.ghost, Part.rack, Part.berth), RR/Dock/Fees.lean (clean, fee_U, fee_P, link_rack, link).

*Status:* (a)–(d) T1; proved in the collection's Lean development. (d′) T1 from (d) and 1.3(g).

**Checks.**

- *Order zero.* For m_X = 0 every option and every power lattice is F (b), and both steps of (d) are 0, matching gap(F, F) = 0.
- *Steps over the rationals, and ρ_j.* For K = ℚ and m = 1, U acts on lat(Ξ_j) with step μ and p with step p^(−j)·log p = e_j·μ, the witness of the Conventions; so ρ_j = p·U^(−e_j) acts on lat(c_X) with step m·n_K·e_j·μ − e_j·m·n_K·μ = 0 (1.4(c)), the balance that makes the translates ρ_j^k·sep(j, m) of 3.14 commensurable with one another.

### 4.17 Letters

Let P be a prism at (v, J), X a cabin and Λ a finite type. A *branch message* is a map M : Gal(K/ℚ) → K^(Λ×Λ). A T-linear map r : F^Λ → F^Λ *realises* M at X if r = A· with every entry A_(rs) representing σ ↦ M(σ)_(rs) at (j_X, m_X) (3.12). The *portrait map* of M is A· with A_(rs) the portrait of σ ↦ M(σ)_(rs).

**Statement.**

(a) The portrait map of M realises M; 0 realises 0; κ(A)· realises the constant message A.

(b) If r and s realise M and N, then r + s, r − s and r∘s realise M + N, M − N and MN (colour by colour).

(c) A realisation at Y is one at X if X divides Y.

(d) If r and s realise the same M, then (r − s)(F^Λ) ⊆ g_X^Λ.

(e) Under PrismAPI: if r realises M at X, every M(σ)_(rs) is integral at (j_X, σ), and shape(a) ≥ 1 or M is inertia-coherent (M(gσ) = M(σ) for g inertial at v), then r maps P_X(a)^Λ into itself.

(e′) The conclusion of (e) holds for every prism, without the hypothesis PrismAPI.

Route (T1).
- (a)–(c) 1.5(a), 3.10, 3.12 and 4.15(b).
- (d) A_(rs) − A′_(rs) ≡ 0 modulo every B_X(σ), hence modulo c_X (3.10).
- (e) By 4.15(b) it suffices that A_(rs)·P_X(a) ⊆ P_X(a). If shape(a) ≥ 1: A_(rs) ∈ sep(j_X, m_X) (3.12(c)) and 4.16(a). If M is inertia-coherent: c((j, σ), (j, τ)) > 0 gives, by the colour condition of the prism with m = 0 (PressureLawsAndTaggedPacketsPartIII §3.7), |v(τx) − v(σx)| < 1 whenever |v(σx)| ≤ 1, so τσ^(−1) is inertial and M(τ) = M(σ); then A_(rs) ∈ lat(c_X) (3.12(c)) and 2.6(a), as P_X(a) ⊇ g_X.
- (e′) 3.12(c′) in place of 3.12(c).

*Needs:* §§1.1, 1.4, 1.5, 2.6, 3.10, 3.12, 4.15 and 4.16; PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8.

Locators: OAI26lib RR/Dock/Letter.lean (Letter, poem, letter_poem, letter_zero, letter_float, add, sub, mul, mono, agree, stable).

*Status:* (a)–(d) T1; (e) T1 under PrismAPI; proved in the collection's Lean development ((e) under PrismAPI). (e′) T1 from (e) and 3.12(c′).

**Checks.**

- *Order zero.* For m_X = 0 every congruence modulo B_X(σ) = 1 holds, so every matrix map realises every message, and (d) is consistent: g_X^Λ = F^Λ.
- *Products are colourwise.* For one colour (K = ℚ), messages are single matrices, and (b) says that a realisation of M composed with one of N realises MN: with A ≡ κ(M) and B ≡ κ(N) entrywise modulo X_j^m, AB ≡ κ(MN), congruence being a ring congruence (1.5(a)).

### Examples

Masts M(ℓ, e) for ℓ ≠ p, which fix every lattice; the cabins of order 0, whose options are all F; the steps of U, p and ρ_j over the rationals; the constant messages, realised by κ(A)·.

### Dependencies

4.15 needs 1.1, 1.4 and PressureLawsAndTaggedPacketsPartIII §3.7. 4.16 needs 0.23, 1.1, 1.2, 1.3, 1.4, 1.5, 2.6, 3.12, 3.13 and 3.14. 4.17 needs 1.1, 1.4, 1.5, 2.6, 3.10, 3.12, 4.15, 4.16 and PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8.

## Layer 5: two shifts and the lift of units

This layer compares the canonical lattices of two cabins through their joint lattice and their node cuts, realises two messages at two shifts by one map, and lifts the values of tensor units at p to units of T, whose trims carry the boost of a universal order.

### 5.18 Two shifts: joint canonical lattices and node cuts

Let P be a prism at (v, J) and X, Y cabins. The *joint lattice* is lock(X, Y) = lat(c_X·c_Y); the *node cut* is slit(X, Y) = cut(c_X, c_Y), so that the *node quotient* lat(c_X)/slit(X, Y) is T/(c_X, c_Y) by 2.6(c), c_X being clean; the *polar* is f(c_X, c_Y). X and Y *split* if c_X and c_Y fork. Below e = e_(j_Y) and d, g ∈ ℕ.

**Statement.**

(a) lock(X, Y) = lock(Y, X); m_X = 0 gives lat(c_X) = slit(X, Y) = F; m_X = m_Y = 0 gives lock(X, Y) = F, and X, Y split; j_X < j_Y gives that X, Y split.

(b) If j_X < j_Y and d + e·(m_X + m_Y) ≤ e·g, then p^g·lock(X, Y) ⊆ U^d·lock(X, Y).

(c) Let K be Galois and j_X < j_Y.
- If e·(m_X + m_Y) ≤ d: U^d·lat(c_X) ⊆ slit(X, Y) and U^d·lat(c_Y) ⊆ slit(Y, X).
- If d + e·m_X ≤ e·m_Y: c_Y ∈ (c_X, U^d) and slit(X, Y) ⊆ U^d·lat(c_X).
- If Z is a cabin with j_Z = j_X, m_Z ≤ m_X and d + e·(m_X − m_Z) ≤ e·m_Y: slit(X, Y) ∩ g_Z ⊆ U^d·lat(c_X).
- ind(lock(X, Y), lat(c_X) ∩ lat(c_Y)) = ind(p^(m_X)·lat(c_Y), lat(c_Y)).
- If e·f ≤ e_(j_X) and m_Y ≤ f·n (f, n ∈ ℕ): p^(m_X+n)·lat(c_Y) ⊆ slit(Y, X) ⊆ p^(m_X−n)·lat(c_Y), with m_X − n = 0 if n ≥ m_X.

(c′) For every prism at (v, J), the conclusions of (c) hold.

Route (T1). *Room:* for e > 0 and d + e·m ≤ e·n, k = n − m satisfies d ≤ e·k and m + k ≤ n.
- (a) 2.6, 2.7(c) and 4.16(b).
- (b) π ∈ (U^e, X_(j_Y)) and, as e ≤ e_(j_X) (1.3(d)), π ∈ (U^e, X_(j_X)) (1.3(b)). With k from room (m = m_X + m_Y, n = g), the coat clause of 1.2(c) (defect m_X + m_Y, k + m_X + m_Y ≤ g + 1) gives π^g ∈ (U^(e·k), c_X·c_Y) ⊆ (c_X·c_Y, U^d), and 2.6(b).
- (c), first clause: U^e ∈ (X_(j_X), X_(j_Y)) (1.3(e)), so U^(e·(m_X+m_Y)) ∈ (c_X, c_Y) by 1.2(c) (exponents m_X and m_Y, power m_X + m_Y), hence U^d ∈ (c_X, c_Y); then 2.6(b), on both sides as (c_X, c_Y) = (c_Y, c_X).
- Second clause: X_(j_Y) ∈ (X_(j_X), U^e); with k from room (m = m_X, n = m_Y), 1.2(c) (m_X + k ≤ m_Y + 1) gives c_Y ∈ (c_X, U^(e·k)) ⊆ (c_X, U^d); then 2.6(b).
- Third clause: with the cabin D = (j_X, m_X − m_Z), c_X = c_Z·c_D and c_Y ∈ (c_D, U^d) by the second clause, so c_Z·c_Y ∈ (c_X, U^d). An a ∈ slit(X, Y) ∩ g_Z has a ≡ ι(c_Y·t) mod c_X, so ι(c_Z) | ι(c_Y·t); as Z, Y split, c_Z | t (1.5(c)), and a ∈ cut(c_X, c_Z·c_Y) ⊆ U^d·lat(c_X).
- The index: both sides are q^(n_K·e·m_X·m_Y) (2.8(b), 2.6(c), 1.2(b), 1.3(e)).
- Last clause: π ∈ (X_(j_Y)^f, X_(j_X)) (1.3(e)), and 1.2(c) (exponents n and m_X, power m_X + n) gives π^(m_X+n) ∈ (c_Y, c_X); if n < m_X, X_(j_X) ∈ (X_(j_Y)^f, π) and 1.2(c) (exponents n and m_X − n, power m_X) give c_X ∈ (c_Y, π^(m_X−n)); then 2.6(b).
- (c′) (c) and 1.3(g).

*Needs:* §§1.1, 1.2, 1.3, 1.4, 1.5, 2.6, 2.7, 2.8 and 4.16.

Locators: OAI26lib RR/Lens/Side.lean (lock, slit, polar, SplitJoint, lock_swap, lock_off, slit_off, split_off, split_of, lock_vol, slits_u, room_left, box_below, slit_lo, slit_layer), RR/Lens/Lock.lean (lock_coat, slit_upper, slit_lower).

*Status:* (a)–(c) T1; proved in the collection's Lean development. (c′) T1 from (c) and 1.3(g).

**Checks.**

- *Room.* e = 2, d = 3, m = 1, n = 3: d + e·m = 5 ≤ 6 = e·n, and k = 2 has d = 3 ≤ 4 = e·k and m + k = 3 ≤ n.
- *The index over the rationals.* For K = ℚ, X = (j, 1) and Y = (k, 1) with j < k: lock(X, Y) = lat(Ξ_j·Ξ_k) has index N(Ξ_j, Ξ_k) = q^(e_k) in lat(Ξ_j) ∩ lat(Ξ_k) (2.8(b)), and p·lat(Ξ_k) has index N(Ξ_k, p) = q^(e_k) in lat(Ξ_k): both sides of the fourth clause of (c) are q^(e_k).

### 5.19 One realisation at two shifts

Let K be Galois, P a prism at (v, J) and Λ a finite type.

**Statement.**

(a) |v(Frob_v^k x) − v(x)^(p^k)| < 1 for k ∈ ℕ and x ∈ K with |v(x)| ≤ 1.

(b) If shift(i′) = shift(i) + k, c(i, i′) > 0, b is an inertia-coherent map on Gal(K/ℚ) and a(σ) = b(Frob_v^k·σ) for all σ, then a(colour(i)) = b(colour(i′)).

(c) Under PrismAPI: let k ∈ ℕ, and let X, Y be cabins with m_X = m_Y = 0, or with j_X ≠ j_Y and j_Y = j_X + k; let a, b : Gal(K/ℚ) → K^(Λ×Λ) be inertia-coherent, with |v(σ(a(σ)_(rs)))| ≤ 1, |v(σ(b(σ)_(rs)))| ≤ 1 and a(σ) = b(Frob_v^k·σ) for all σ and all indices r, s. Then some T-linear φ : F^Λ → F^Λ realises a at X and b at Y and maps O^Λ into itself.

(c′) The conclusion of (c) holds without the hypothesis PrismAPI.

By 1.3(g) every number field carrying a prism is Galois over ℚ: the hypothesis that K is Galois is a restriction only for (a), which mentions no prism, and it holds by 1.3(g) wherever (b) and (c) apply.

Route (T1).
- (a) Frob_v is a Frobenius at v (PressureLawsAndTaggedPacketsPartIII §3.6(a), K Galois); it maps O_v = {x ∈ K : |v(x)| ≤ 1} into itself (the defining congruence and the ultrametric inequality), and Frob_v(y) ≡ y^p modulo m_v = {|v| < 1} for y ∈ O_v. By induction, with y = Frob_v^k(x) ∈ O_v: Frob_v^(k+1)(x) ≡ (Frob_v^k x)^p ≡ (x^(p^k))^p = x^(p^(k+1)), a congruence modulo m_v between elements of O_v being kept by p-th powers.
- (b) g = Frob_v^k·colour(i)·colour(i′)^(−1) is inertial: for |v(x)| ≤ 1 and y = colour(i′)^(−1)(x), the prism gives |v(colour(i)y)| = |v(x)| and |v(x) − v(colour(i)y)^(p^k)| < 1 (PressureLawsAndTaggedPacketsPartIII §3.7), (a) gives |v(Frob_v^k(colour(i)y)) − v(colour(i)y)^(p^k)| < 1, and the ultrametric inequality gives |v(gx) − v(x)| < 1. Then a(colour(i)) = b(g·colour(i′)) = b(colour(i′)).
- (c) Entrywise 3.11(c) at the nodes (j_X, σ) and (j_Y, σ) (distinct as j_X ≠ j_Y), with values a(σ)_(rs) and b(σ)_(rs) and exponents m_X and m_Y; coherence by (b), with k = 0 within a shift and c symmetric; 0 if m_X = m_Y = 0; φ = (ι(t_(rs)))·, t_(rs) ∈ T the interpolant of the entry (r, s).
- (c′) 3.11(c′) in place of 3.11(c).

Known: (a) is the iterate of the defining congruence of a Frobenius element, written out here; Tau Ceti `IsArithFrobAt.mk_pow_smul` is the same induction for an arithmetic Frobenius element acting on a residue ring S/Q, and (a) is its reading on O_v for Frob_v.

*Needs:* §§1.1, 1.3, 1.4, 2.6, 3.11, 4.15, 4.16 and 4.17; PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7 and 3.8.

Locators: OAI26lib RR/Lens/Common.lean (frob_power, collide_val, common), with RankCircuits/Place/Inertia.lean (pad_frob_iter, padAV_smul_pow) for the induction of (a), run in O_K modulo the prime of v and then passed to O_v.

*Status:* (a), (b) T1; (c) T1 under PrismAPI; proved in the collection's Lean development ((c) under PrismAPI). (c′) T1 from (c) and 3.11(c′).

**Checks.**

- *ℚ(i) at an inert and at a split prime.* At p = 3, Frob_v is complex conjugation and v(conj(i)) = −v(i) = v(i)³, so (a) holds with equality at k = 1. At p = 5, which splits, Frob_v = 1 and v(i)^(5^k) = v(i) as 5^k ≡ 1 mod 4.

### 5.20 Cables and lifted units

Let P be a prism at (v, J) and j a shift. The *cable* at j is the set of f : Gal(K/ℚ) → K for which some r ∈ T has eval_(j,σ)(r) = v(σ(f(σ))) for every σ. The *lifted unit* of f is a chosen unit w of T with eval_(j,σ)(w) = v(σ(f(σ))) for every σ (any unit if there is none).

**Statement.**

(a) For a node i, r ∈ T and x ∈ K: eval_i(r) = v(colour(i)x) if and only if ι(r) ≡ κ(x) mod β(i).

(b) If |eval_(j,σ)(r)| = 1 for every σ, then r is a unit of T.

(c) The cable is a subring of the ring of maps Gal(K/ℚ) → K.

(d) Under PrismAPI, every tensor lift at p (0.23) lies in the cable.

(d′) Every tensor lift at p lies in the cable, without the hypothesis PrismAPI.

(e) Under PrismAPI, for a tensor unit f at p (0.23), ι(w) ≡ κ(f(σ)) mod β(j, σ) for every σ, w being the lifted unit of f.

(e′) The conclusion of (e) holds without the hypothesis PrismAPI.

Route (T1).
- (a) With x = a/b, a, b ∈ O_K, both sides say β(i) | r·(1 ⊗ b) − 1 ⊗ a: on the left after multiplying by v(colour(i)b) ≠ 0, as β(i) | t if and only if eval_i(t) = 0 (PressureLawsAndTaggedPacketsPartIII §3.7); on the right after multiplying by κ(b), with 1.5(c).
- (b) Otherwise r lies in a maximal ideal 𝔐 of T; 𝔐 ∩ R = (p, u), T being finite over R, so Ξ_j = p·a − u^(e_j)·b ∈ 𝔐 and X_j ∈ 𝔐, while X_j = Π_σ β(j, σ) is coprime to r by 3.11(a).
- (c) eval_(j,σ) is a ring map.
- (d) By the definition of tensor lifts, the cable must contain, for every a ∈ K integral at every embedding K → ℂ_p, the constant a (3.11(c) at the nodes (j, σ) with value a and exponent 1, then (a)) and σ ↦ σ^(−1)(a) (r_0 ⊗ 1 with ζ_j(r_0) = v(a), the lifting condition of PressureLawsAndTaggedPacketsPartIII §3.7).
- (e) (d) gives r; |v(τ(f(τ)))| = 1 for every τ, so r is a unit by (b); then (a).
- (d′), (e′) 3.11(c′) in place of 3.11(c).

*Needs:* §§0.23, 1.4, 1.5 and 3.11; PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8.

Locators: OAI26lib RR/Compass/Signal.lean (eval_iff, unit_of_code, cable, cable_lift, liftUnit, lift_at).

*Status:* (a)–(c) T1; (d), (e) T1 under PrismAPI; proved in the collection's Lean development ((d), (e) under PrismAPI). (d′), (e′) T1 from (d), (e) and 3.11(c′).

**Checks.**

- *Non-units.* eval_(j,σ)(π) = ζ_j(p) = p, of absolute value 1/p; and ζ_j(Ξ_j) = 0, as β(j, σ) divides Ξ_j ⊗ 1, so |ζ_j(u)|^(e_j) = |p| (the values of ζ_j at the units a, b of R have absolute value 1, all values of ζ_j having absolute value at most 1), that is |eval_(j,σ)(U)| = p^(−1/e_j) = e^(−p^j·μ) < 1. The hypothesis of (b) fails for π and U, which are not units of T; for r = 1 it holds.

### 5.21 Trims and the boost

Let P be a prism at (v, J), X a cabin, Λ a finite type, f : α → (Gal(K/ℚ) → K), ℓ : Λ → α and k : Λ → ℤ, and let w_a be the lifted unit of f(a) at j_X. The *trim matrix* is D_k = diag(ι(w_(ℓ(s)))^(−k_s)); the *whirl* is W(σ) = diag(f(ℓ(s))(σ)^(k_s)), a matrix over K; and the *spring* of order n ∈ ℕ is I(X_(j_X)^(min(m_X, max(n, 1)))).

**Statement.**

(a) D_k·∘D_(−k)· = id, and D_k· maps L^Λ into itself for every lattice L.

(b) If every f(a) is a tensor unit at p: |v′(σ(W(σ)_(st)))| ≤ 1 for every v′ : K → ℂ_p; and under PrismAPI, for each σ some units ξ_a of F have ξ_a ≡ 1 mod β(j_X, σ) and D_k·κ(W(σ)) = diag(ξ_(ℓ(s))^(k_s)).

(b′) The second conclusion of (b) holds without the hypothesis PrismAPI.

(c) Let integer matrices A, B on Λ have a universal order of exponent h for (ℓ, k) (0.23). If ρ ∈ F divides every ξ_a − 1 (ξ_a units of F), then ρ^h divides every entry of A·diag(ξ_(ℓ(s))^(k_s))·B. Under PrismAPI, with tensor units as in (b): if the entries of a matrix V over F represent σ ↦ W(σ)_(st) at X, then ι(X_(j_X))^(min(h, m_X)) divides every entry of A·D_k·V·B; and if r realises W at X, then A·∘D_k·∘r∘B· maps the spring of order n, in lanes, into the spring of order n + h, for every n ∈ ℕ.

(c′) The conclusions of (c) under PrismAPI hold without that hypothesis.

Route (T1).
- (a) The diagonal entries lie in ι(T), with products 1; 4.15(b).
- (b) |v′(σ(f(σ)))| = 1 at v′∘σ, a tensor unit having absolute value 1 at every embedding; ξ_a = ι(w_a)^(−1)·κ(f(a)(σ)) and 5.20(e).
- (c) The universal order at the ring F, the ideal ρ·F and the units ξ_a. Second: by 3.10 work modulo β(j_X, σ)^(min(h, m_X)) for each σ, where V ≡ κ(W(σ)) and D_k·κ(W(σ)) = diag(ξ^k), and apply the first with ρ = ι(β(j_X, σ)). Third: r = V·, and by 4.15(b) it suffices that min(m, max(n + h, 1)) ≤ min(h, m) + min(m, max(n, 1)) with m = m_X: for n ≥ 1, min(m, n + h) ≤ min(m, h) + min(m, n); for n = 0, min(m, max(h, 1)) ≤ min(h, m) + min(m, 1).
- (b′), (c′) 5.20(e′) in place of 5.20(e).

*Needs:* §§0.23, 1.1, 1.4, 1.5, 3.10, 3.12, 4.15, 4.16, 4.17 and 5.20.

Locators: OAI26lib RR/Compass/Outer.lean (outer, whirl, trimNib, trim_cancel, trim_preserves, whirl_ok, outer_ratio), RR/Compass/Boost.lean (order_here, boost, spring, boost_ghost).

*Status:* (a) and the first clause of (b) T1; the second clause of (b) and (c) T1 under PrismAPI, the first clause of (c) T1; proved in the collection's Lean development ((b)–(c) under PrismAPI). (b′), (c′) T1 from (b), (c) and 5.20(e′).

**Checks.**

- *The exponent inequality.* For m, h, n ≤ 14 it holds in every case; for instance m = 2, h = 3, n = 0 gives min(2, 3) = 2 ≤ min(3, 2) + min(2, 1) = 3, and m = 3, h = 2, n = 1 gives min(3, 3) = 3 ≤ 2 + 1.
- *Exponent 0 and order 0.* Every pair A, B has a universal order of exponent 0, I^0 being the whole ring, and (c) then says that A·∘D_k·∘r∘B· maps each spring into itself, the inequality reading min(m, max(n, 1)) ≤ 0 + min(m, max(n, 1)); for m_X = 0 every spring is I(1) = F.

### Examples

The joint lattice and the node cut of two cabins of order 1 over the rationals; Frobenius elements of ℚ(i) at 3 and 5; the non-units π and U of T; the exponents of springs.

### Dependencies

5.18 needs 1.1, 1.2, 1.3, 1.4, 1.5, 2.6, 2.7, 2.8 and 4.16. 5.19 needs 1.1, 1.3, 1.4, 2.6, 3.11, 4.15, 4.16, 4.17 and PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7 and 3.8. 5.20 needs 0.23, 1.4, 1.5, 3.11 and PressureLawsAndTaggedPacketsPartIII §§3.7 and 3.8. 5.21 needs 0.23, 1.1, 1.4, 1.5, 3.10, 3.12, 4.15, 4.16, 4.17 and 5.20.

## Provenance

The manuscripts compare as follows with the formal library this roadmap restates. M2 §16.3 (p. 446) verifies the numerical assertions of its §16.1 (p. 436) in the Witt ring of the tilt of ℂ_p; the library works on the prisms of PressureLawsAndTaggedPacketsPartIII. None of the passages named in item 10 is a numbered statement.

1. *Length.* M2 Definition 16.14 (p. 447) is a valuation length of finitely presented modules over rectangle rings, well defined by Schreier refinement; the library measures μ·log_q of indices in T and F (1.1), for a prism whose ring maps to A_inf, which enters this part only through ζ_j and eval_i. The library compares the two lengths nowhere.
2. *Products of local equations.* M2 16.3.2 (p. 447) filters by single factors using regularity, uses the exact sequence 0 → A/(IJ) → A/I ⊕ A/J → A/(I + J) → 0 for I = (x^i) and J = (x′^k) with I ∩ J = IJ (the sequence of the Known paragraph of 2.8), and gives the node length i·k·m. The library's counterparts are 1.2(b), 2.8(b) and the common value q^(n_K·e·m_X·m_Y) of the two indices of 5.18(c), a length m_X·m_Y·n_K·p^(−j_Y)·log p: for each basis coordinate this is the manuscript's i·k·m with i = m_X, k = m_Y and its m equal to p^(−j_Y)·log p, the smaller of the two scales p^(−j)·log p.
3. *Conductor.* M2 16.3.3 (p. 449) raises a Teichmüller factor of valuation R_p, coming from the different of a monogenic extension, to the power 2nt, with depth at most 2tR_p/a; the library raises π^cl to the power 2m from the overlaps of the prism (3.13(b)–(c)) and computes the gap of separation exactly (3.13(e)).
4. *Lattice options.* M2 Definition 16.9 (p. 441) splits branches along any Galois subfield, nested, with the ratio option on each; the library has the canonical and the fully separated lattice and the ratio option over the separated one only (3.12, 3.14, 4.16).
5. *Ratio option.* M2 16.3.4 (p. 450) adjoins the powers (p/T)^i for i below nt; the library takes all integer powers of p·U^(−e_j), cleared by p^m (3.14).
6. *Power lattices.* The p-power multiples of lattices in M2 Definition 16.9 are the power lattices P_X(a) of 4.16.
7. *Moduli.* The code X_j^m of a cabin is the library's form of the station modulus (p − Θ^g)^(nt) with g = p^(−j)·log p (M2 16.3.1, p. 446, for the factor; M1 Definitions 3.32, p. 52, and 3.81, p. 104), as X_j = π·a − U^(e_j)·b with e_j·μ = p^(−j)·log p. The ideals (π^k, U^d) of the crates of 2.9 are its form of the rectangles A/(p^d, Θ^H) of M2 16.3.1. The node of M2 Definition 16.6 (p. 439) and M1 Definition 3.33 (p. 52), the quotient by both moduli, is the node quotient lat(c_X)/slit(X, Y) of 5.18.
8. *Interpolation and letters.* M2 Definition 16.11(4) (p. 442) and M1 §3.4.1 (p. 50), in the paragraph after Definition 3.33 (p. 52), take simultaneous residues at the branch factors for full separation, whose form in the library is 3.11–3.12. M2 Definitions 16.9 and 16.11(4) state that branch matrices act integrally with full separation at the ramified primes, and Definition 16.9 also when the matrix takes one value on each block of the selected splitting, where 4.17(e) asks for shape ≥ 1 or inertia-coherence.
9. *Two shifts.* M2 Definition 16.8 (p. 440) names the components at an unramified prime by branches that depend on the shift: at shift j, a component whose embedding τ has Frob_p^j∘τ = ι_v∘σ belongs to σ, so passing to another shift composes this naming with a power of Frobenius; 5.19(c) takes the relabelling a(σ) = b(Frob_v^k·σ) as a hypothesis on two inertia-coherent messages, at every prime, and realises both by one map.
10. *Lifts of units (5.20–5.21).* M2 §§16.1 and 16.3 and M1 §3.4.1 have no counterpart. The manuscripts' account is M1 §3.4.4 (p. 58), which proves the dyadic index bound that M1 Definition 3.35 (p. 54, in §3.4.2, p. 53) asks of a permutation acting on the rows of a branch. Its paragraph "Characters on the full module" (p. 59) builds for each character a unit reducing, modulo the generator of each branch, to the value of the character there, applies its powers to the rows of the corresponding component, which after summing over the characters and clearing a power of 2 maps each of the two lattices compared into itself, and expands the quotients of the character values by the unit in powers of their difference from 1, an element of the branch ideal. These are the lifted units of 5.20(e), the trims of 5.21(a), the units ξ_a ≡ 1 of 5.21(b) and the divisibility of 5.21(c); where the manuscript uses the binomial expansion with its ramp condition, the library assumes a universal order. The manuscript works at the dyadic places, for the characters of a finite group and after inverting 2; the library at every p, for tensor units, with lifted units in T.

The library's files, under RL and RR, are named in the Locators of each section, and the import closure of the library's files for the rebates of PressureLawsAndTaggedPacketsPartIV contains RL/Rix.lean, RL/Gap.lean, RL/Box.lean, RL/Coat.lean, RL/Axes.lean and RL/Annex.lean.

## Downstream consumers

A citation "§n" or "§n(x)" of this roadmap in the other parts of the family refers to the section with minor id n (Conventions).
- *RestrictionSpacesOfStationsPartII* is to use the lattice modes, tensor lifts, tensor units at p and universal orders (0.23), with the subring that the tensor lifts form (0.23(a)), in its modes, its gauge law and its integrality of tensor lifts.
- *RestrictionSpacesOfStationsPartV* is to read the hot operations of a station as intervals between these lattices: it uses the laws of indices, lengths and gaps (1.1, 1.1(d)), the localised ring and congruences (1.4(a)–(c), 1.5, 1.5(c)–(d)), the canonical, cut and relaxed lattices with forks (2.6–2.8, 2.7(b)–(c), 2.8(a)), crates (2.9(a)–(c)), the conductor bound, the gap of separation and the ratio lattice (3.13(c), 3.13(e), 3.14(a)–(b)), matrix maps and masts (4.15(b)–(c)), cabins, power lattices and steps (4.16(a), (c), (d)), letters (4.17), the bounds of two shifts (5.18(a)–(c)) and the trim matrix, whirls and the boost (5.21).
- *RestrictionSpacesOfStationsPartVI* is to use the focus of a forking pair (2.7), one realisation at two shifts (5.19(c)) and, through RestrictionSpacesOfStationsPartV, the trim matrix (5.21).
- *InterpolationAtRetainedPlaces* (its Part I) is to use the transfer of relative indices (1.1), the localised ring (1.4, 1.4(a)), congruences, canonical lattices and forks (1.5, 2.6, 2.7), crates (2.9), stitching (3.10), the separated lattice (3.12, 3.12(a)), matrix maps (4.15), cabins (4.16) and letters (4.17).
- Roadmaps that need relative indices of submodules, lengths normalised by a mesh, or counts of quotients of a commutative ring by two elements may cite 1.1 and 1.2, which are stated for every module and every commutative ring.

## Scope and ownership

This roadmap owns:
- lattice modes, tensor lifts and tensor units at p of maps Gal(K/ℚ) → K, and universal orders of pairs of integer matrices (0.23), which belong in RestrictionSpacesOfStationsPartII and are stated here in its generality;
- the transfer and lanes clauses of relative indices, commensurability under injective maps and lanes, lengths and gaps of submodules with their calculus (1.1);
- bi-regular pairs, counts of two-element quotients with their multiplicativity along a bi-regular pair, coats and the equality of two-element ideals from counts (1.2);
- bi-regular pairs and counts at a prism, and the fact that a prism forces K Galois (1.3);
- the localisation F = T[1/(πU)], lattices, the action of units with steps (1.4), congruences modulo an element and clean elements (1.5);
- canonical and cut lattices (2.6), forks and foci (2.7), relaxed lattices, with the index of the relaxed lattice of two elements over every commutative ring localised away from an element (2.8), and crates with traces (2.9);
- branch powers, projectors and stitching (3.10), interpolation at nodes (3.11), separated lattices, representatives and portraits (3.12), the conductor bound and the gap of separation (3.13), the ratio lattice (3.14);
- matrix maps on lanes and masts (4.15), cabins with lattice options, power lattices and division (4.16), realisations of branch messages (4.17);
- joint lattices, node cuts and the bounds of two shifts (5.18), iterated Frobenius congruences, relabelling along overlaps and one realisation at two shifts (5.19), cables and lifted units (5.20), trim matrices, whirls, springs and the boost (5.21).

It cites and does not restate:
- prisms at (v, J) with their conditions and consequences, the statement PrismAPI with its clauses fine and local fractions (PressureLawsAndTaggedPacketsPartIII §3.7), PrismAPI itself (PressureLawsAndTaggedPacketsPartIII §3.8), and Frobenius elements at an embedding, Frob_v and diffLog (the Conventions of PressureLawsAndTaggedPacketsPartIII, with PressureLawsAndTaggedPacketsPartIII §3.6(a)).

Already in the library: the calculus of relative indices and commensurability as an equivalence relation (Mathlib `AddSubgroup.relIndex` and its lemmas cited in 1.1, `AddSubgroup.Commensurable`), the index of a product of subgroups (Mathlib `AddSubgroup.index_pi`), weakly regular sequences (Mathlib `RingTheory.Sequence.IsWeaklyRegular`), the exact sequence of a quotient by a product (Mathlib `Ideal.mulQuot_injective`, `Ideal.exact_mulQuot_quotOfMul`, `Ideal.quotOfMul_surjective`) with its length form (Tau Ceti `TauCeti.length_quotient_span_pair_mul_eq_add_of_mem_nonZeroDivisors`) and its cardinality form, #B/(a·I) = #B/(a)·#B/I for a nonzerodivisor a, which 1.2(b) reads in B = A/(x) (Tau Ceti `Ideal.natCard_quotient_span_singleton_mul_ideal`, `Ideal.natCard_quotient_span_singleton_mul`), the Mayer–Vietoris sequence of two submodules (Tau Ceti `Submodule.shortExact_quotientInfSupShortComplex`), the Chinese remainder theorem (Mathlib `Ideal.quotientInfRingEquivPiQuotient`, `IsCoprime.mul_dvd`), localisation away from an element (Mathlib `IsLocalization.Away`), the Galois criterion by the number of automorphisms (Mathlib `IsGalois.of_card_aut_eq_finrank`), and powers of an arithmetic Frobenius element on a residue ring (Tau Ceti `IsArithFrobAt.mk_pow_smul`).

Boundaries:
- The rebates of PressureLawsAndTaggedPacketsPartIV measure their widenings with the normalisation of 1.1 inside their own route; neither roadmap takes a section from the other.
- The fair boats, hoisted plates and the nine pages are those of RestrictionSpacesOfStationsPartVI and RestrictionSpacesOfStationsPartII; the fairness hypothesis is a hypothesis of the family's headline, and its two volume clauses are where the lengths of this part and of RestrictionSpacesOfStationsPartV become dimensions of hot objects. This roadmap states none of them.
- The lattice options are the canonical one, the fully separated one and the ratio option over the separated one. The manuscripts also split branches along Galois subfields (Provenance, item 4); those partial options are not treated here.
- The different of a monogenic extension (the completed roadmap LocalFieldsRamification and Tau Ceti) is compared in 3.13 and enters no route.

## Exact supplier contracts

### From Mathlib

- `Subring.closure` with `Subring.mem_closure` (an element lies in the subring generated by a set exactly when it lies in every subring containing the set), `Subring.one_mem`, `Subring.mul_mem`, `Subring.prod_mem`, `Matrix.diagonal`, `Int.castRingHom`, `Ideal.one_eq_top`, `Ideal.pow_le_pow_right` (I^n ≤ I^m for m ≤ n) (0.23).
- `AddSubgroup.relIndex` (ind, 0 when infinite), with `AddSubgroup.relIndex_mul_relIndex` (towers), `AddSubgroup.relIndex_eq_one` (index 1 exactly for containment), `AddSubgroup.relIndex_map_map_of_injective`, `AddSubgroup.relIndex_comap` (ind(f^(−1)X′, Y) = ind(X′, f(Y))), `AddSubgroup.inf_relIndex_right`, `AddSubgroup.relIndex_sup_left` (normality being automatic in an additive group), `AddSubgroup.relIndex_le_of_le_left`, `AddSubgroup.relIndex_le_of_le_right`, `AddSubgroup.relIndex_ne_zero_trans`; `AddSubgroup.index_pi` (the index of a product of subgroups is the product of the indices, for a finite index type); `AddSubgroup.Commensurable` (finite relative index both ways) with `AddSubgroup.Commensurable.equivalence`; its map lemmas exist at the pin only for multiplicative subgroups, so 1.1(b) states them (1.1).
- `Submodule.pi`, `Real.log` (with log 0 = 0), `Nat.card` (0 for an infinite type), `Nat.ceil` (1.1, 1.2, 3.13).
- `Ideal.span`, `RingTheory.Sequence.IsWeaklyRegular`, `DoubleQuot.quotQuotEquivQuotSup` ((A/I)/J̄ ≅ A/(I + J)), `Ideal.mulQuot_injective`, `Ideal.exact_mulQuot_quotOfMul`, `Ideal.quotOfMul_surjective` (for a nonzerodivisor a, 0 → B/I → B/aI → B/(a) → 0 is exact), `Ring.ord_mul` (1.2).
- `Algebra.TensorProduct.basis`, `NumberField.RingOfIntegers.basis` (T is free over R of rank n_K), `IsGalois.of_card_aut_eq_finrank` (a finite extension with as many automorphisms as its degree is Galois) (1.3).
- `Localization.Away`, `IsLocalization.Away`, `IsLocalization.lift` (1.4, 2.8(e)).
- `IsCoprime.mul_dvd`, `Ideal.quotientInfRingEquivPiQuotient`, `Ideal.quotientInfToPiQuotient` (2.7, 2.8).
- `Matrix.mulVec`, `PadicComplex` (4.15, 0.23, Conventions).

### From Tau Ceti

- `TauCeti.length_quotient_span_pair_mul_eq_add_of_mem_nonZeroDivisors` (`TauCeti/RingTheory/Intersection/Basic.lean`): if h is a nonzerodivisor modulo f, the length of R/(f, gh) is the sum of those of R/(f, g) and R/(f, h), lengths possibly infinite (1.2, compared).
- `Ideal.natCard_quotient_span_singleton_mul_ideal` and `Ideal.natCard_quotient_span_singleton_mul` (`TauCeti/RingTheory/Ideal/Quotient/Regular.lean`): for a nonzerodivisor a and an ideal I of a commutative ring, #R/(a·I) = #R/(a)·#R/I, and #R/(ab) = #R/(a)·#R/(b), cardinalities being 0 when infinite; with `Ideal.Quotient.isLeftRegular_mk_iff` (same file): the class of x is a nonzerodivisor of R/I exactly when xa ∈ I implies a ∈ I (1.2).
- `Submodule.shortExact_quotientInfSupShortComplex` (`TauCeti/Algebra/Category/ModuleCat/Quotient.lean`): the Mayer–Vietoris short complex of two submodules is short exact (2.8(e); compared in 2.8).
- `IsArithFrobAt.mk_pow_smul` (`TauCeti/RingTheory/Frobenius.lean`): the n-th power of an arithmetic Frobenius element acts on S/Q as the (q^n)-th power map, q the residue count below (5.19, compared).
- `TauCeti.natCast_differentExponent_eq_addVal_aeval_derivative_minpoly` (`TauCeti/NumberTheory/LocalField/Different/Monogenic.lean`): the different exponent of a monogenic extension of local fields is the valuation of f′(x) (3.13, compared).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

- Conventions: Frobenius elements at v (σ with |v(σx) − v(x)^p| < 1 whenever |v(x)| ≤ 1), Frob_v a chosen one, and diffLog(K, p) = v_p(disc K)·log p/n_K; Gal(K/ℚ) the automorphism group of K.
- §3.6(a): for K Galois a Frobenius at v exists (5.19).
- §3.7: prisms at (v, J) with the data and the conditions listed in the Conventions above, and their consequences (each β(i) prime, eval_i(β(k)) ≠ 0 for i ≠ k, integers prime to p units of R); the statement PrismAPI, the conjunction of *fine* and *local fractions* (for every number field K, every v : K → ℂ_p and every x ∈ K with |v(x)| ≤ 1, some a, b ∈ O_K have |v(a)| = 1 and ax = b) (1.3–1.4, 3.11, 3.13, 4.15, 4.17, 5.19, 5.20).
- §3.8: PrismAPI holds; only its clause on local fractions is used, in the primed clauses (3.11).

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (repository openai/math, folder preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: §16.1 (p. 436); Definition 16.6 (p. 439); Definition 16.8 (p. 440); Definition 16.9 (p. 441); Definition 16.11, item (4) (p. 442); §16.3 and 16.3.1 (p. 446); Definition 16.14 and 16.3.2 (p. 447); 16.3.3 (p. 449); 16.3.4 (p. 450).
- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*, OpenAI Math Release preprint, December 19, 2026 edition (same repository, folder preprints/On-the-Birch-and-Swinnerton-Dyer-Conjecture-for-elliptic-curves-over-Q-December-19-2026, paper.pdf). Machine-written, not peer reviewed. Cited by printed numbers: §3.4.1 (p. 50); Definitions 3.32 and 3.33 and the paragraph on full separation after Definition 3.33 (p. 52); §3.4.2 (p. 53); Definition 3.35 (p. 54); §3.4.4 (p. 58) and its paragraph "Characters on the full module" (p. 59); Definition 3.81 (p. 104).
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0 (Lean 4 with Mathlib; machine-written, not refereed). Consulted as text for definitions and routes; the sections name the files and declarations under RankCircuits/Rectangle, and RankCircuits/Prism.lean and RankCircuits/Place/Inertia.lean.

# Roadmap: Incidence algebras and binomial posets

**Summary.** The incidence algebra of a locally finite partially ordered set `P` over a ring `R`
consists of the functions on the intervals `[s, t]` of `P`, multiplied by convolution
`(f g)(s, t) = Σ_(s ≤ u ≤ t) f(s, u) g(u, t)`. Mathlib has the algebra, the zeta function `ζ` and
the Möbius function `μ = ζ⁻¹`. This roadmap builds the theory that turns the algebra into a
counting device: how its elements restrict to intervals and move along isomorphisms of intervals,
which of them are invertible, how powers and inverses of simple elements count chains, how chains
assemble into order complexes and zeta polynomials, how the Möbius algebra of a lattice computes
`μ`, and how in binomial posets the algebra becomes an algebra of formal power series.

The headline theorems are these.

- *Units and chains.* An incidence function over a ring is invertible exactly when its values on
  one-element intervals are units, and the value of its inverse at `(s, t)` depends only on its
  values inside `[s, t]`. The `k`-th power of `ζ − 1` counts the chains `s = t₀ < ⋯ < t_k = t`,
  and `(2 − ζ)⁻¹(s, t)` counts all chains from `s` to `t`.
- *Order complexes and the zeta polynomial.* For `s < t`, `μ(s, t)` is the reduced Euler
  characteristic of the order complex of the open interval `(s, t)`. A finite poset `P` has a
  polynomial `Z(P, x)` whose value at every `n ≥ 2` is the number of multichains
  `t₁ ≤ ⋯ ≤ t_(n−1)` of `P`; it has degree the length of `P`, `Z(P, 2) = #P` and
  `Z(P, 1) = 1 + μ(0̂, 1̂)` computed after adjoining a least and a greatest element; for bounded
  `P`, `Z(P, n) = ζⁿ(0̂, 1̂)` for every integer `n`.
- *The Möbius algebra and the crosscut theorem.* For a finite meet-semilattice `L` with a top
  element and a commutative ring `K`, the semigroup algebra of `(L, ∧)` is isomorphic to `K^L`.
  Consequently, in a finite lattice, if `X` omits `1̂` and every element other than `1̂` lies
  below some element of `X`, then `μ(0̂, 1̂) = Σ_k (−1)^k N_k` with `N_k` the number of `k`-subsets
  of `X` whose meet is `0̂`. For the set partitions of an `n`-element set,
  `Σ_π μ(0̂, π) x^(#blocks π) = x (x − 1) ⋯ (x − n + 1)`.
- *Binomial posets.* If every interval of length `n` of a locally finite graded poset with a least
  element and an infinite chain has the same number `B(n)` of maximal chains, then such an
  interval has `B(n) / (B(k) B(n − k))` elements of rank `k` above its bottom, the functions whose
  value on `[s, t]` depends only on its length form a subalgebra, and over a commutative
  `ℚ`-algebra `K` the map `f ↦ Σ_n f(n) xⁿ / B(n)` is an isomorphism of that subalgebra onto
  `K⟦x⟧`. The natural numbers, the finite subsets of an infinite set and the finite-dimensional
  subspaces of an infinite-dimensional vector space over `F_q` give ordinary, exponential and
  Eulerian generating functions. As an application, the polynomials
  `f_(n,k)(q) = Σ q^(inv w)` over the permutations of `n` letters whose descents are exactly the
  multiples of `k` satisfy
  `Σ_(n ≥ 1) (−1)^⌊(n−1)/k⌋ f_(n,k)(q) xⁿ/[n]_q! = (Σ_(n ≥ 1) xⁿ/[n]_q!)(Σ_(n ≥ 0) x^(kn)/[kn]_q!)⁻¹`.

The roadmap rests on Mathlib's incidence algebra, on Tau Ceti's order complexes, Gaussian
binomial coefficients and the invariance of `μ` under order isomorphisms, on the chain counts and
the zeta polynomial of a pair of elements of EulerianPosetsAndCdIndex, on the Möbius values of
MobiusFunctionsOfLattices, and on the gradings and the lattice of set partitions of
GradedPosetsAndGeometricLattices. It feeds FiniteGroupInvariants (the crosscut theorem for
subgroup lattices) and ExponentialStructuresAndPartitionLattice (the criterion for a unit of the
incidence algebra). TuttePolynomialAndArrangements borders it and does not depend on it.

Layer 1 treats the incidence algebra itself: restriction and transport, units, powers of `ζ − 1`
and chains, and the Möbius functions of chains and boolean algebras. Layer 2 treats order complexes
and Stanley's zeta polynomial. Layer 3 builds the Möbius algebra, the crosscut theorem, the Möbius
calculus on set partitions and characteristic polynomials. Layer 4 builds binomial posets, their
examples, the reduced incidence algebra, chain enumeration, and rank-selected Möbius functions
with the permutation counts they give. Layer 4 uses Layer 1 throughout: reduced functions
are closed under inverses by §1.2, chains are counted by §1.3, and the zeta polynomial of an
interval is the pair polynomial of §1.3.

## Conventions

- **Incidence algebras.** `IncidenceAlgebra R P` is Mathlib's, for a partial order `P` with a
  `LocallyFiniteOrder` instance and decidable equality; `ζ` is `IncidenceAlgebra.zeta`, `μ` is
  `IncidenceAlgebra.mu`, with values in `ℤ` unless a ring is named, and `η = ζ − 1`. `[s, t]` is
  `Set.Icc s t` with its induced order and `LocallyFiniteOrder` instance, and `(s, t)` is
  `Set.Ioo s t`. A subset `S ⊆ P` is *convex* when it is `Set.OrdConnected`. Mathlib proves that
  any two `LocallyFiniteOrder` instances on a type are equal, so no statement depends on the
  choice.
- **Chains.** `c_k(s, t)` is the number of chains `s = t₀ < t₁ < ⋯ < t_k = t`, counted as finite
  sets, exactly as `numChains` of EulerianPosetsAndCdIndex §1.1. That section counts chains in a
  finite poset; in a locally finite poset `c_k(s, t)` is that count in the finite poset `[s, t]`
  when `s ≤ t`, and `0` otherwise. No second count of chains is introduced. Likewise `Z(s, t; x)`
  is the zeta polynomial of the pair `s, t` of EulerianPosetsAndCdIndex §1.1, computed in
  `[s, t]`.
- **Endpoint conventions for zeta polynomials.** Two polynomials carry the name, and they count
  multichains with different endpoints. For an interval `[s, t]`, `Z(s, t; m)` counts the
  `m`-step multichains `s = t₀ ≤ t₁ ≤ ⋯ ≤ t_m = t`, whose two ends are fixed. For a finite poset
  `P`, Stanley's `Z(P, n)` (§2.2) counts the multichains `t₁ ≤ ⋯ ≤ t_(n−1)` of `P`, with no fixed
  end. For bounded `P` the two agree at `(⊥, ⊤)` (§2.2); for unbounded `P`, `Z(P, x)` is not the
  pair polynomial of `P̂ = WithBot (WithTop P)` at `(0̂, 1̂)`.
- **Gradings.** As in GradedPosetsAndGeometricLattices §1.1: a grading is a `GradeMinOrder ℕ P`
  instance, `ρ = grade ℕ`, and for `s ≤ t` the length of `[s, t]` is `ℓ(s, t) = ρ(t) − ρ(s)`, which
  is `Order.krullDim (Set.Icc s t)`. An *`n`-interval* is an interval of length `n`.
- **Lattices.** A finite meet-semilattice with a top element is a lattice
  (GradedPosetsAndGeometricLattices §2.1); statements about the Möbius algebra assume only the
  meet-semilattice structure, those about crosscuts a lattice.
- **Set partitions.** `Π_n` is the lattice `Finpartition s` of GradedPosetsAndGeometricLattices
  §1.2 for an `n`-element `s`, or equivalently `Setoid α` for an `n`-element type `α`, along the
  order isomorphism of that section; `#π` is the number of blocks.
- **Polynomials and q-analogues.** The binomial polynomial `(x choose k)` is Mathlib's
  `Ring.choose X k` in `ℚ[X]`; the falling factorial `x (x − 1) ⋯ (x − n + 1)` is
  `descPochhammer ℤ n`. `[n]_q! = [1]_q ⋯ [n]_q` is Tau Ceti's `TauCeti.qFactorial` and the
  Gaussian binomial coefficient `[n k]_q` is `TauCeti.gaussianBinomial`. Descent sets and inversions
  of permutations are those of WordAndPermutationStatistics §§1.1–1.2 (zero-indexed descents;
  Stanley's descent set `D(w) ⊆ [n − 1]` is their image under `j ↦ j + 1`).

## Layer 1: the incidence algebra

### 1.1 Restriction to convex subsets and transport along isomorphisms

Let `R` be a semiring and `P`, `Q` locally finite posets.

- **Restriction** (`restrict`, `restrict_mul`, `restrict_one`, `restrict_zeta`, `restrict_mu`).
  For `S ⊆ P`, restriction `f ↦ ((x, y) ↦ f(x, y))` maps `IncidenceAlgebra R P` to
  `IncidenceAlgebra R S`. It is additive and sends `1` to `1` and `ζ` to `ζ` for every `S`; for
  convex `S` it is multiplicative, hence a ring homomorphism (an `R`-algebra homomorphism for
  commutative `R`), and over a ring it sends `μ` to `μ`. In particular this holds for every
  interval `[s, t]`.
- **Transport** (`transport`, `transport_mul`, `transport_zeta`). An order isomorphism
  `e : P ≃o Q` induces a ring isomorphism `f ↦ ((x, y) ↦ f(e⁻¹ x, e⁻¹ y))` from
  `IncidenceAlgebra R P` onto `IncidenceAlgebra R Q`, sending `ζ` to `ζ` and, over a ring, `μ` to
  `μ`; the last is Tau Ceti's `OrderIso.mu_map`.
- **Locality of inverses** (`inv_apply_eq_of_eqOn_Icc`, `inv_apply_eq_of_orderIso_Icc`). Over a
  ring, let `f'` and `g'` be two-sided inverses of `f` and `g`. If `f(x, y) = g(x, y)` whenever
  `s ≤ x ≤ y ≤ u`, then `f'(s, u) = g'(s, u)`. If `e : [s, u] ≃o [s', u']` is an order isomorphism
  of intervals of `P` and `Q`, `s ≤ u`, and `f(x, y) = g(e x, e y)` on `[s, u]`, then
  `f'(s, u) = g'(s', u')`, and likewise `f^k(s, u) = g^k(s', u')` for every `k`. The case `f = ζ_P`,
  `g = ζ_Q` is the invariance of `μ` under isomorphisms of intervals, MobiusFunctionsOfLattices
  §1.1, which is cited and not restated.

*Route.* For convex `S` and `x ≤ y` in `S`, every `u` with `x ≤ u ≤ y` lies in `S`, so the sums
defining `(f g)(x, y)` in `P` and in `S` have the same terms. So the restrictions of `f'` and `g'`
to `[s, u]` are two-sided inverses of one function there, hence equal. Transport is restriction
composed with the relabelling of intervals.

*Source:* EC1 Prop. 3.6.2 (the last sentence, p. 300); Rota 1964, §3, Prop. 4 (p. 345);
Ardila, §4.5.3; Axiom `EnumerativeCombinatorics/IncidenceAlgebra/Basic.lean`.

*Needs:* MobiusFunctionsOfLattices §1.1; Mathlib `IncidenceAlgebra`, `IncidenceAlgebra.mul_apply`,
`Set.OrdConnected`; Tau Ceti `OrderIso.mu_map`.

**Checks.**

- Convexity is needed: in the chain `0 < 1 < 2` with `S = {0, 2}`, `ζ²(0, 2) = 3` in `P` and `2`
  in `S`.
- Two-sided inverses are needed for locality: on a one-point poset the algebra is `R`, and for
  `R = End_ℤ(ℤ[X])` the map `a(p) = (p − p(0))/X` has the two right inverses `p ↦ X p` and
  `p ↦ X p + p(0)`.
- The two intervals `[∅, {1, 2}]` and `[{3}, {1, 2, 3}]` of `Finset (Fin 4)` are isomorphic, and
  `(ζ − 1)²` takes the value `2` on both.

### 1.2 Units of the incidence algebra

Let `P` be locally finite.

- **Rings** (`isUnit_iff_forall_isUnit_apply_self`). Over a ring `R`, `f` is a unit exactly when
  `f(t, t)` is a unit of `R` for every `t`.
- **Division rings** (`tfae_isUnit`). Over a division ring, the existence of a left inverse, of a
  right inverse, of a two-sided inverse, and `f(t, t) ≠ 0` for all `t`, are equivalent
  (EC1 Prop. 3.6.2); a one-sided inverse is the two-sided one.
- **The recursion** (`mul_eq_one_iff`). Over a ring, `f g = 1` exactly when `f(s, s) g(s, s) = 1`
  for every `s` and `f(s, s) g(s, u) = −Σ_(s < t ≤ u) f(s, t) g(t, u)` for every `s < u`
  (EC1 (3.12)–(3.13)).

*Route.* The recursion determines a right inverse value by value, by induction on `#[s, u]`; the
mirror recursion gives a left inverse, and a left and a right inverse agree.

*Source:* EC1 Prop. 3.6.2, (3.12)–(3.13) (pp. 299–300); Rota 1964, §3, Prop. 1 (p. 344, for `ζ`);
Ardila, §4.5.3 ("The unit and inverses"); Aigner, *Combinatorial Theory*; Axiom
`EnumerativeCombinatorics/IncidenceAlgebra/Basic.lean`.

*Needs:* §1.1; Mathlib `IncidenceAlgebra`, `IncidenceAlgebra.mul_apply`, `List.TFAE`.

**Checks.**

- On the two-element chain, `f` with `f(0, 0) = 2`, `f(0, 1) = 1`, `f(1, 1) = 3` is not a unit over
  `ℤ`; over `ℚ` its inverse has values `1/2`, `−1/6`, `1/3`.
- Over `ℤ`, `f` with `f(t, t) = −1` for all `t` is a unit: over a ring the criterion is units on
  the diagonal, not nonzero values.

### 1.3 Powers of `ζ − 1` and the counting of chains

Let `P` be locally finite and `R` a ring.

- **Chains** (`zeta_sub_one_pow_apply`). `η^k(s, t) = c_k(s, t)` for all `k`, `s`, `t`.
- **Vanishing** (`zeta_sub_one_pow_apply_eq_zero`). `η^k(s, t) = 0` when `k > ℓ(s, t)`, the
  length `Order.krullDim [s, t]`; in particular `η^k = 0` for `k ≥ #P` when `P` is finite.
- **All chains** (`two_sub_zeta_mul_eq_one`). `2 − ζ` is a unit and
  `(2 − ζ)⁻¹(s, t) = Σ_k c_k(s, t)`, the number of chains from `s` to `t`.
- **Chains with prescribed steps** (`indicator`, `indicator_pow_apply`,
  `one_sub_indicator_mul_eq_one`). For a relation `r` on `P` with `r x y → x < y`, let `κ_r` be its
  indicator (`κ_r(x, y) = 1` when `r x y`, else `0`). Over a semiring, `κ_r^k(s, t)` is the number
  of `x : Fin (k + 1) → P` with `x 0 = s`, `x k = t` and `r (x i) (x (i + 1))` for every `i`; over a
  ring, `1 − κ_r` is a unit and `(1 − κ_r)⁻¹(s, t)` is the number of such sequences of every
  length. For `r = (· < ·)` this is the previous item. For `r = (· ⋖ ·)` in a finite bounded poset
  graded of rank `n`, `κ^n(⊥, ⊤)` is the number of maximal chains, which is `c_n(⊥, ⊤)`
  (GradedPosetsAndGeometricLattices §1.1).
- **Multichains in locally finite posets.** `ζ^m(s, t)` is the number of `m`-step multichains from
  `s` to `t`, and `Z(s, t; m) = ζ^m(s, t)`, `Z(s, t; −m) = μ^m(s, t)` for every natural `m`: the
  statements of EulerianPosetsAndCdIndex §1.1 in the finite poset `[s, t]`, carried to `P` by the
  restriction of §1.1.

*Route.* Removing the last step of a sequence gives `κ_r^(k+1)(s, t) = Σ_(s ≤ u < t)
κ_r^k(s, u) κ_r(u, t)`, the recursion of the sequence count. A sequence of `k` steps inside `[s, t]`
is a chain of `k + 1` elements, so `κ_r^k(s, t) = 0` for `k ≥ #[s, t]`; then
`(1 − κ_r)(1 + κ_r + ⋯ + κ_r^N) = 1 − κ_r^(N+1)` vanishes off the diagonal on `[s, t]` for
`N ≥ #[s, t]`, and the inverse value at `(s, t)` is read off by the locality of §1.1.

*Source:* EC1 §3.6, pp. 300–301; Ardila, §4.5.3 ("The zeta function and counting chains");
Kung–Rota–Yan; Axiom
`EnumerativeCombinatorics/IncidenceAlgebra/Basic.lean`.

*Needs:* §§1.1–1.2; EulerianPosetsAndCdIndex §1.1; GradedPosetsAndGeometricLattices §1.1; Mathlib
`IncidenceAlgebra`, `Order.krullDim`, `CovBy`.

**Checks.**

- `B_2`: `(2 − ζ)⁻¹(∅, {1, 2}) = c_1 + c_2 = 1 + 2 = 3`, and `η³ = 0`.
- The chain `0 < 1 < 2`: `(2 − ζ)⁻¹(0, 2) = 2`.
- `ℕ` with `r x y` meaning `x + 2 ≤ y`: `(1 − κ_r)⁻¹(0, n) = 1, 0, 1, 1, 2, 3` for `n = 0, …, 5`, the
  compositions of `n` into parts at least `2`.

### 1.4 Möbius functions of chains and boolean algebras

- **Linear orders** (`mu_linearOrder`). In a locally finite linear order, `μ(s, t)` is `1` if
  `s = t`, `−1` if `s ⋖ t`, and `0` otherwise; in particular on `ℕ` and `ℤ` (EC1 Example 3.8.1).
- **Finite subsets** (`mu_finset`). On `Finset α` for any type `α`, `μ(A, B) = (−1)^#(B \ A)` for
  `A ⊆ B` and `0` otherwise (EC1 Example 3.8.3).
- **Boolean intervals** (`mu_eq_neg_one_pow_of_orderIso`). If `[s, t] ≃o Finset (Fin k)`, then
  `μ(s, t) = (−1)^k` (EC1 (3.18)).
- **Spanning sets.** For a finite field `F` with `q` elements, the number of subsets of `F^n` whose
  span is `F^n` is `Σ_(k ≤ n) [n k]_q (−1)^(n−k) q^((n−k) choose 2) (2^(q^k) − 1)` (EC1
  Example 3.10.3), with the convention that `∅` spans no subspace while `{0}` spans `0`: Möbius
  inversion in `Submodule F (Fin n → F)` of the count `2^(q^k) − 1` of nonempty subsets of a
  `k`-dimensional subspace.

*Route.* For finite subsets, `[A, B]` is isomorphic to the subsets of `B \ A`, a product of
two-element chains (MobiusFunctionsOfLattices §§1.1–1.2). For spanning sets, the subsets spanning
exactly `W` are counted by Möbius inversion (SymbolicMethodAndCombinatorialClasses §1.4) with the
values `μ(W, F^n)` of MobiusFunctionsOfLattices §3.1 and the subspace count of
MatricesOverFiniteFields §1.1.

*Source:* EC1 Examples 3.8.1, 3.8.3, 3.10.3 (pp. 305–306, 318); Rota 1964, §3, Corollary to
Prop. 5 (pp. 345–346); Ardila, Theorem 4.5.1, items 1–2; Wachs, Exercise 1.2.3; Axiom
`EnumerativeCombinatorics/IncidenceAlgebra/MoebiusComputation.lean`.

*Needs:* §1.1; MobiusFunctionsOfLattices §§1.1, 1.2, 3.1; SymbolicMethodAndCombinatorialClasses
§1.4; MatricesOverFiniteFields §1.1; Tau Ceti `TauCeti.gaussianBinomial`; Mathlib
`IncidenceAlgebra.mu_apply`.

**Checks.**

- On `ℕ`: `μ(2, 3) = −1`, `μ(2, 4) = 0`. On `Finset (Fin 3)`: `μ(∅, univ) = −1`; on `Finset ℕ`,
  `μ({1}, {2}) = 0`.
- Spanning subsets of `F_2^1`: `{1}`, `{0, 1}`, and the formula gives `−1 + 3 = 2`. Of `F_2^2`: the
  formula gives `2 − 9 + 15 = 8`, the subsets of the three nonzero vectors with at least two
  elements, with or without `0`. Of `F^0`: the formula gives `2 − 1 = 1`, the set `{0}`; if `∅` were
  counted as spanning `0`, there would be two.

### Dependencies

§§1.1–1.2 use Mathlib and MobiusFunctionsOfLattices §1.1; §§1.3–1.4 use the suppliers named in
their *Needs:* lines.

## Layer 2: order complexes and the zeta polynomial

### 2.1 Order complexes and Philip Hall's theorem

The order complex `Δ(P)` of a poset is Tau Ceti's `TauCeti.AbstractSimplicialComplex.orderComplex P`,
whose faces are the nonempty finite chains.

- **Reduced Euler characteristic** (`reducedEulerChar`). For an abstract simplicial complex with
  finitely many faces, `χ̃(K) = −1 + Σ_(F ∈ K) (−1)^(#F − 1)`; the `−1` accounts for the empty face,
  which Mathlib's complexes omit. For a finite `P`, `Δ(P)` has finitely many faces and
  `1 + χ̃(Δ(P)) = Σ_C (−1)^(#C − 1)` over the nonempty chains `C` of `P`.
- **Philip Hall, simplicial form** (`mu_withBot_withTop_eq_reducedEulerChar`,
  `mu_eq_reducedEulerChar_Ioo`). For finite `P`, `μ(0̂, 1̂)` in `WithBot (WithTop P)` is `χ̃(Δ(P))`,
  which is Mathlib's `IncidenceAlgebra.eulerChar ℤ (WithBot (WithTop P))`; for `s < t` in a locally
  finite `P`, `μ(s, t) = χ̃(Δ((s, t)))`.
- **Duality.** `Δ(Pᵒᵈ)` has the faces of `Δ(P)`, so `χ̃` and the Möbius values above are unchanged
  by reversing the order (compare Mathlib's `IncidenceAlgebra.mu_toDual`).

*Route.* The chains of `P̂` from `0̂` to `1̂` of length `k + 1` are the `k`-element chains of `P` with
`0̂`, `1̂` added; Philip Hall's theorem (EulerianPosetsAndCdIndex §1.1 at `m = 1`) gives
`μ(0̂, 1̂) = Σ_k (−1)^k c_k(0̂, 1̂)`, which is `χ̃(Δ(P))`. For `(s, t)`, `[s, t]` is `\widehat{(s, t)}`
up to isomorphism, and §1.1 transports `μ`.

*Source:* EC1 Props. 3.8.5–3.8.6 (pp. 307–308); Rota 1964, §3, Prop. 6 (pp. 345–346); Wachs,
Prop. 1.2.6; Ardila, Prop. 4.5.8 and Thm. 4.5.9; Axiom
`EnumerativeCombinatorics/IncidenceAlgebra/OrderComplex.lean`.

*Needs:* §1.1; EulerianPosetsAndCdIndex §1.1; Tau Ceti
`TauCeti.AbstractSimplicialComplex.orderComplex`, `TauCeti.AbstractSimplicialComplex.mem_orderComplex_iff`;
Mathlib `AbstractSimplicialComplex`, `IncidenceAlgebra.eulerChar`, `IncidenceAlgebra.mu_toDual`,
`WithBot`, `WithTop`, `finsum`.

**Checks.**

- `P = ∅`: `Δ(P)` has no faces, `χ̃ = −1 = μ(0̂, 1̂)` of the two-element chain. Without the `−1` one
  would get `0`.
- `P` a two-element antichain: `χ̃ = −1 + 2 = 1 = μ(0̂, 1̂)` of `B_2`; `P` a two-element chain:
  `−1 + 2 − 1 = 0`.
- `(∅, {1, 2, 3})` in `Finset (Fin 3)`: six vertices, six edges (a hexagon), `χ̃ = −1 + 6 − 6 = −1 =
  μ(∅, {1, 2, 3})`.

### 2.2 Stanley's zeta polynomial

For a finite poset `P` with `p` elements let `b_(k+2)` be the number of chains of `P` with `k + 1`
elements (equivalently `c_(k+2)(0̂, 1̂)` in `P̂`, `chainCount`), and define Stanley's zeta polynomial
`Z(P, x) = Σ_(k < p) b_(k+2) ((x − 2) choose k)` in `ℚ[x]` (`stanleyZeta`). Prove:

- (3.51) (`stanleyZeta_eval_nat`): for every natural `n ≥ 2`, `Z(P, n)` is the number of
  multichains `t₁ ≤ ⋯ ≤ t_(n−1)` of `P`, that is, of monotone maps `Fin (n − 1) → P`;
- the forward differences satisfy `(Δ^i Z(P, ·))(2) = b_(i+2)` for every `i` (Mathlib `fwdDiff`
  with step `1`);
- `Z(P, x) = 0` exactly when `P` is empty (`stanleyZeta_eq_zero_iff`); for nonempty `P`, `Z(P, x)`
  has degree `ℓ(P)` (`Order.krullDim P`; `stanleyZeta_degree`) and leading coefficient `b_(ℓ+2) / ℓ!`;
- `Z(P, 2) = p` (`stanleyZeta_eval_two`);
- `Z(P, 1) = 1 + μ_(P̂)(0̂, 1̂) = 1 + χ̃(Δ(P))` (`stanleyZeta_eval_one`);
- for bounded `P` (`stanleyZeta_eq_zetaPoly`, `stanleyZeta_eval_int`): `Z(P, x) = Z(⊥, ⊤; x)`, the
  pair polynomial of EulerianPosetsAndCdIndex §1.1; consequently, with `ζ` a unit of the incidence
  algebra over `ℚ` with inverse `μ`, `Z(P, n) = ζⁿ(⊥, ⊤)` for every integer `n`, `Z(P, −1) = μ(⊥, ⊤)`,
  `Z(P, 1) = 1`, and `Z(P, 0) = 0` when `⊥ ≠ ⊤`;
- `Z(B_d, x) = x^d` for `B_d = Finset (Fin d)` (`stanleyZeta_finset`, EC1 Example 3.12.2);
- if `P` is simplicial in the sense of EulerianPosetsAndCdIndex §2.6, with `W_i` the number of `t`
  such that `[⊥, t]` is a boolean algebra of rank `i`, then `Z(P, x) = Σ_i W_i (x − 1)^i`
  (EC1 Prop. 3.16.2).

*Route.* For `n ≥ 2`, a multichain of `n − 1` elements is a chain `C` of `P` with multiplicities;
with `#C = k + 1` there are `(n − 2 choose k)` of them. At `x = 1`, `((x − 2) choose k)` is
`(−1)^k`, and §2.1 gives the Möbius and simplicial forms. For bounded `P`, both polynomials take the
value `ζⁿ(⊥, ⊤)` at every natural `n ≥ 2` (EulerianPosetsAndCdIndex §1.1), and
`Polynomial.eq_of_infinite_eval_eq` identifies them; the negative values come from
`Z(⊥, ⊤; −m) = μ^m(⊥, ⊤)` there. The simplicial form compares the count `Σ_i W_i m^i` of
EulerianPosetsAndCdIndex §2.6 at every natural `m` with `Z(P, m + 1)`.

*Source:* EC1 §3.12, Prop. 3.12.1 and Example 3.12.2 (pp. 333–334), Prop. 3.16.2 (p. 353); Ardila,
§4.3, (17)–(18), Example 4.3.1, and §4.5.3, (21); Stanley 1974, §3; Axiom
`EnumerativeCombinatorics/IncidenceAlgebra/ZetaPolynomial.lean`.

*Needs:* §2.1; EulerianPosetsAndCdIndex §§1.1, 2.6; Mathlib `Ring.choose`, `fwdDiff`, `WithBot`,
`WithTop`, `IncidenceAlgebra.mu_mul_zeta`, `IncidenceAlgebra.zeta_mul_mu`,
`Polynomial.eq_of_infinite_eval_eq`, `Order.krullDim`.

**Checks.**

- `P` a point: `Z(P, x) = 1`. The pair polynomial `Z(0̂, 1̂; x) = x + (x choose 2)` of `P̂` (a
  three-element chain) is the plausible wrong object: its value at `2` is `3 ≠ #P = 1`.
- `P` a two-element antichain: `Z(P, x) = 2`, and `Z(P, 1) = 2 = 1 + μ_(P̂)(0̂, 1̂)`, while the number
  of monotone maps `Fin 0 → P` is `1`: (3.51) fails at `n = 1`.
- `P` empty: `Z(P, x) = 0`.
- `Z(B_3, x) = x³`. The chain `a < b < c` has `b_2 = 3`, `b_3 = 3`, `b_4 = 1`, so
  `Z = 3 + 3(x − 2) + ((x − 2) choose 2)`, with `Z(2) = 3`, `Z(3) = 6` (multichains of two
  elements), degree `2 = ℓ`, and `Z(1) = 1 = 1 + μ_(P̂)(0̂, 1̂)` (`P̂` is a chain of five elements).
- The digon complex (`0̂`, two atoms, two elements above both atoms) is simplicial with
  `W = (1, 2, 2)`: `Z = 2x² − 2x + 1` and `Z(2) = 5 = #P`.

### Dependencies

Layer 1 (§1.1); EulerianPosetsAndCdIndex §§1.1, 2.6; Tau Ceti order complexes.

## Layer 3: the Möbius algebra, crosscuts, partitions and characteristic polynomials

### 3.1 The Möbius algebra

Let `L` be a finite meet-semilattice with a top element and `K` a commutative ring.

- **Definition** (`MeetMonoid`, `MoebiusAlgebra`). The type synonym `MeetMonoid L`, a commutative
  monoid under `⊓` with unit `⊤`, and `MoebiusAlgebra K L = MonoidAlgebra K (MeetMonoid L)`, the
  semigroup algebra of `(L, ∧)` (EC1 Def. 3.9.1).
- **Idempotents** (`moebiusDelta`, `single_eq_sum_moebiusDelta`). `δ_t = Σ_(s ≤ t) μ(s, t) s`;
  `s = Σ_(t ≤ s) δ_t` (EC1 (3.29)).
- **Structure** (`exists_algEquiv_moebiusAlgebra`). There is a `K`-algebra isomorphism
  `MoebiusAlgebra K L ≃ₐ[K] (L → K)` sending `s` to the indicator of `{t | t ≤ s}`; it sends `δ_t`
  to `Pi.single t 1`. Hence the `δ_t` are orthogonal idempotents forming a basis, with sum `⊤`
  (EC1 Thm. 3.9.2).

*Route.* The linear map `s ↦ 1_(t ≤ s)` is multiplicative because `t ≤ s ⊓ s'` exactly when
`t ≤ s` and `t ≤ s'`, and it is bijective because the matrix `ζ` is unitriangular; Möbius
inversion (`IncidenceAlgebra.moebius_inversion_bot` on the finite `L`) gives the image of `δ_t`.

*Source:* EC1 Def. 3.9.1, Thm. 3.9.2, (3.29) (p. 314); Greene 1973; Axiom
`EnumerativeCombinatorics/IncidenceAlgebra/MoebiusAlgebra.lean`.

*Needs:* Mathlib `MonoidAlgebra`, `IncidenceAlgebra.mu`, `IncidenceAlgebra.moebius_inversion_bot`,
`Fintype.toLocallyFiniteOrder`.

**Checks.**

- The two-element chain: `δ_0̂ = 0̂`, `δ_1̂ = 1̂ − 0̂`, and `(1̂ − 0̂)² = 1̂ − 0̂` since `0̂ · 1̂ = 0̂`.
- With `⊔` as product instead, `(1̂ − 0̂)² = 1̂ − 2·1̂ + 0̂ = 0̂ − 1̂`: the definition uses the meet.

### 3.2 The crosscut theorem

Let `L` be a finite bounded lattice.

- **Crosscut theorem** (`mu_bot_top_eq_sum_crosscut`). If `X ⊆ L` with `⊤ ∉ X` and every `s ≠ ⊤`
  below some element of `X`, then `μ(⊥, ⊤) = Σ_(Y ⊆ X, ⋀Y = ⊥) (−1)^#Y`, the meet of `∅` being `⊤`
  (EC1 Cor. 3.9.4).
- **Coatoms** (`crosscut_iff_coatoms_subset`). For `⊤ ∉ X`, the covering condition holds exactly
  when `X` contains every coatom.
- **Dual form** (`mu_bot_top_eq_sum_crosscut_dual`). If `⊥ ∉ X` and every `s ≠ ⊥` lies above some
  element of `X`, then `μ(⊥, ⊤) = Σ_(Y ⊆ X, ⋁Y = ⊤) (−1)^#Y`.
- **Intervals** (`mu_eq_sum_coatoms_Icc`). In a locally finite lattice, for `s ≤ t`, `μ(s, t)` is
  the sum of `(−1)^#Y` over the sets `Y` of coatoms of `[s, t]` whose meet with `t` is `s`. This is
  the form P. Hall's vanishing theorem for subgroup lattices uses.
- **Vanishing** (`mu_bot_top_eq_zero_of_inf_coatoms_ne_bot`). If the meet of the coatoms is not
  `⊥`, then `μ(⊥, ⊤) = 0` (EC1 Cor. 3.9.5, first sentence). The dual sentence, for atoms and in
  every interval, is MobiusFunctionsOfLattices §5.1.

*Route.* In the Möbius algebra of §3.1, `∏_(t ∈ X) (⊤ − t)` maps to the indicator of the elements
lying below no element of `X`, which is `{⊤}`, so it is `δ_⊤`; compare coefficients of `⊥`. The
dual form is the crosscut theorem in `Lᵒᵈ` with `IncidenceAlgebra.mu_toDual`; the interval form is
the crosscut theorem in the finite lattice `[s, t]` (Mathlib's `Set.Icc.lattice`), transported by
§1.1.

*Source:* EC1 Cors. 3.9.4–3.9.5 (pp. 315–316); Rota 1964, §5, Prop. 1 and the Corollary (P. Hall)
after Prop. 2 (pp. 349–350), and §6, Thm. 3 (pp. 351–352); Ardila, Thm. 4.5.6 (the dual form for
the atoms); Axiom `EnumerativeCombinatorics/IncidenceAlgebra/MoebiusAlgebra.lean`.

*Needs:* §§1.1, 3.1; Mathlib `Finset.inf`, `Finset.sup`, `IsCoatom`, `Set.Icc.lattice`,
`IncidenceAlgebra.mu_toDual`.

**Checks.**

- `M₃` with `X` its three coatoms: `N_2 = 3`, `N_3 = 1`, `μ(0̂, 1̂) = 3 − 1 = 2`.
- `X = coatoms ∪ {⊤}` violates `⊤ ∉ X`, and the signed sum is `0 ≠ 2`.
- The three-element chain: the only coatom is `x ≠ ⊥`, so `μ(⊥, ⊤) = 0`.
- `B_3` with its three atoms in the dual form: only `Y` = all three atoms has join `⊤`, and
  `μ = (−1)³ = −1`.

### 3.3 Möbius functions on set partitions

- **Transfer.** For `σ ≤ π` in `Finpartition s`,
  `μ(σ, π) = ∏_(B ∈ π.parts) (−1)^(k_B − 1) (k_B − 1)!` with `k_B` the number of parts of `σ`
  contained in `B`: MobiusFunctionsOfLattices §4.1, stated there on `Setoid α`, carried along the
  order isomorphism of GradedPosetsAndGeometricLattices §1.2 by §1.1.
- **The falling factorial** (`sum_mu_mul_X_pow_card`). For a finite type `α` with `n` elements,
  `Σ_(π : Setoid α) μ(⊥, π) X^#π = descPochhammer ℤ n` (EC1 (3.38)), and the same on
  `Finpartition s` with `#s = n`.
- **Whitney numbers.** For `n ≥ 1`, `Σ_(ρ(π) = k) μ(⊥, π) = s(n, n − k)`, the signed Stirling
  number of StirlingLahAndBellNumbers §1.1, with `ρ(π) = n − #π`.

*Route.* (EC1 Example 3.10.4.) For each `σ` and natural `x`, counting the maps from the blocks of
`σ` to `Fin x` by their kernel gives `x^#σ = Σ_(π ≥ σ) x (x − 1) ⋯ (x − #π + 1)`; as polynomials,
then Möbius inversion upward (SymbolicMethodAndCombinatorialClasses §1.4, dual form) at `σ = ⊥`.
The Whitney numbers are the coefficients, by StirlingLahAndBellNumbers §1.2.

*Source:* EC1 Example 3.10.4, (3.37)–(3.38) (pp. 318–319); Rota 1964, §7, Example 1 and Prop. 3
(p. 359); Ardila, Thm. 4.5.1, item 5; Axiom
`EnumerativeCombinatorics/IncidenceAlgebra/MoebiusComputation.lean`.

*Needs:* §1.1; GradedPosetsAndGeometricLattices §1.2; MobiusFunctionsOfLattices §4.1;
SymbolicMethodAndCombinatorialClasses §1.4; StirlingLahAndBellNumbers §§1.1–1.2; Mathlib
`descPochhammer`, `Setoid`, `Fintype.toLocallyFiniteOrder`; Tau Ceti `OrderIso.mu_map`.

**Checks.**

- `n = 3`: `X³ − 3X² + 2X = X (X − 1) (X − 2)`; Whitney numbers `1, −3, 2`.
- The sign matters: `Σ_π |μ(⊥, π)| X^#π` is the rising factorial `X (X + 1) (X + 2)` for `n = 3`.
- `n = 0`: one partition, `μ = 1`, `X^0 = 1 = descPochhammer ℤ 0`.

### 3.4 Characteristic polynomials of graded posets

For a finite bounded poset `P` with a grading and `n = ρ(⊤)`, define
`χ_P = Σ_t μ(⊥, t) X^(n − ρ(t))` in `ℤ[X]` (`charPoly`, EC1 (3.39)); the exponents never truncate
since `ρ(t) ≤ n`. For `0 ≤ k ≤ n`, the coefficient of `X^(n−k)` is the Whitney number of the first kind
`w_k = Σ_(ρ(t) = k) μ(⊥, t)`.

- **API.** `χ` is invariant under order isomorphisms (the grading is unique by
  GradedPosetsAndGeometricLattices §1.1, and §1.1 transports `μ`); `χ_(P × Q) = χ_P χ_Q` for the
  product grading of GradedPosetsAndGeometricLattices §1.5 (Mathlib `mu_prod_mu`); and
  `χ_P(1) = 0` when `⊥ ≠ ⊤` (`eval_one_charPoly`).
- **Values** (`charPoly_finset`, `charPoly_submodule`, `X_mul_charPoly_setoid`).
  `χ_(Finset (Fin n)) = (X − 1)^n`; for a finite field with `q` elements,
  `χ_(Submodule F (Fin n → F)) = ∏_(i < n) (X − q^i)`; for `n ≥ 1`, `X · χ_(Π_n) = descPochhammer ℤ n`,
  so `χ_(Π_n) = (X − 1)(X − 2) ⋯ (X − n + 1)`.

*Route.* For subspaces, MobiusFunctionsOfLattices §3.1 gives `μ(0, W) = (−1)^k q^(k choose 2)` for
`dim W = k`, MatricesOverFiniteFields §1.1 counts the `W`, and Tau Ceti's Cauchy `q`-binomial
theorem `TauCeti.prod_one_add_pow_mul_eq_sum_gaussianBinomial`, homogenized, gives the product.
For `Π_n`, §3.3. For the boolean algebra, §1.4 and the binomial theorem.

*Source:* EC1 §3.10, (3.39) and the remarks after Example 3.10.4 (pp. 319–320); Rota 1964, §7
(the characteristic polynomial of a geometric lattice); Ardila, §6 (characteristic polynomials of
arrangements); Axiom `EnumerativeCombinatorics/IncidenceAlgebra/MoebiusAlgebra.lean`
(`posetCharPoly`).

*Needs:* §§1.1, 1.4, 3.3; GradedPosetsAndGeometricLattices §§1.1, 1.2, 1.4, 1.5;
MobiusFunctionsOfLattices §§1.2, 3.1; MatricesOverFiniteFields §1.1; Tau Ceti
`TauCeti.prod_one_add_pow_mul_eq_sum_gaussianBinomial`; Mathlib `IncidenceAlgebra.mu_prod_mu`.

**Checks.**

- `Π_3`: `X² − 3X + 2`; `Submodule (ZMod 2) (Fin 2 → ZMod 2)`: `X² − 3X + 2 = (X − 1)(X − 2)`; the
  three-element chain: `X² − X`.
- The exponent `n − ρ(t)`, not `ρ(t)`: the latter gives `1 − 3X + 2X²` for `Π_3`.
- `B_3`: `X³ − 3X² + 3X − 1 = (X − 1)³`, and `χ(1) = 0`.

### Dependencies

§§3.1–3.2 use Layer 1 and Mathlib; §§3.3–3.4 use GradedPosetsAndGeometricLattices §§1.1–1.5,
MobiusFunctionsOfLattices §§1.2, 3.1, 4.1 and the suppliers named in their *Needs:* lines.

## Layer 4: binomial posets

Throughout this layer `P` has an `OrderBot`, a `LocallyFiniteOrder` and a `GradeMinOrder ℕ`
instance.

### 4.1 Binomial posets

`P` is a *binomial poset with factorial function* `B : ℕ → ℕ` (`IsBinomialPoset`) when it contains
an infinite chain, `Nonempty (ℕ ↪o P)`, and `Nat.card (Flag [s, t]) = B(ℓ(s, t))` for all `s ≤ t`.
Prove:

- *the classical definition.* For a locally finite poset with a least element, the conditions of
  EC1 Def. 3.18.2 (an infinite chain; every interval `[s, t]` is graded, all its maximal chains
  having `ℓ(s, t) + 1` elements; any two `n`-intervals have the same number of maximal chains) hold
  exactly when there is a `GradeMinOrder ℕ` structure making `P` binomial with the same `B`; by the
  uniqueness of GradedPosetsAndGeometricLattices §1.1 that grading is `Order.height`, so the notion
  does not depend on the instance;
- *flags of intervals.* For `s ≤ u ≤ t` in any poset, restriction and concatenation are inverse
  bijections between the maximal chains of `[s, t]` through `u` and the pairs of maximal chains of
  `[s, u]` and `[u, t]`;
- `n`-intervals exist for every `n`; `B(0) = B(1) = 1` (`factorial_zero_one`); `B(n) ≥ 1`; `B` is
  monotone;
- (3.89) (`card_grade_mul`): for an `n`-interval `[s, t]` and `k ≤ n`, the number of `u ∈ [s, t]`
  with `ℓ(s, u) = k`, times `B(k) B(n − k)`, is `B(n)`; hence the `B`-binomial coefficients
  `C_B(n, k) = B(n) / (B(k) B(n − k))` are natural numbers, and an `n`-interval has `C_B(n, k)`
  elements of rank `k` above its bottom;
- `B(n) = A(n) A(n − 1) ⋯ A(1)` with `A(i) = C_B(i, 1)` the number of atoms of an `i`-interval
  (`factorial_eq_prod_atoms`);
- `B(k)^n ∣ B(kn)` for all `k, n`.

*Route.* Count the pairs (maximal chain of `[s, t]`, its element of rank `k`) in two ways, with the
bijection of flags of intervals.

*Source:* EC1 Def. 3.18.2, (3.89) and the remark after it (pp. 365–367); Doubilet–Rota–Stanley
1972; Ehrenborg–Readdy 2007, §1,
(1.1) and §2; Stanley 1976; Axiom
`EnumerativeCombinatorics/IncidenceAlgebra/BinomialPoset.lean`.

*Needs:* GradedPosetsAndGeometricLattices §1.1; Mathlib `Flag`, `GradeMinOrder`,
`LocallyFiniteOrder`, `OrderEmbedding`, `Order.height`.

**Checks.**

- `ℕ × ℕ` with the product order is not binomial: `[(0,0), (1,1)]` and `[(0,0), (2,0)]` both have
  length `2`, with `2` and `1` maximal chains.
- `0̂` below disjoint chains `0̂ < (n, 1) < ⋯ < (n, n)`, one for each `n ≥ 1`, has elements of every
  grade and every interval a chain, but no infinite chain: it is not binomial, so "elements of
  every grade" cannot replace the infinite chain.
- `𝔹` (§4.2), `n = 2`, `k = 1`: `2 · 1 · 1 = 2 = B(2)`; `A(i) = i` and `B(n) = n · (n − 1) ⋯ 1`.

### 4.2 Examples

Prove that the following are binomial posets:

- (a) `ℕ`, with `B(n) = 1` (`isBinomialPoset_nat`);
- (b) `𝔹 = Finset α` for an infinite type `α`, graded by cardinality (Mathlib
  `Finset.instGradeMinOrder_nat`), with `B(n) = n!` (`isBinomialPoset_finset`);
- (c) `𝔹(q)`, the subtype of finite-dimensional subspaces of `ℕ →₀ F` for a finite field `F` with
  `q` elements, graded by `Module.finrank` (the instance is built with the construction from covers
  of GradedPosetsAndGeometricLattices §1.1), every `n`-interval `[W, U]` being order-isomorphic to
  `Submodule F (U ⧸ W)` (Tau Ceti `Submodule.iccOrderIsoQuotientOfMapEq`) and hence to
  `Submodule F (Fin n → F)`, with `B(n) = [n]_q!` (MatricesOverFiniteFields §1.2);
- (d) the *Segre product* of binomial posets `P₁` and `P₂`, the subtype of `P₁ × P₂` of the pairs
  with equal grades, graded by the common grade, with `B = B₁ B₂`; in particular `𝔹 ∗ 𝔹`, the pairs
  `(S, T)` of finite sets with `#S = #T`, has `B(n) = (n!)²`;
- (e) the *Veronese subposet* `P^(k) = {t : k ∣ ρ(t)}`, `k ≥ 1`, graded by `ρ / k`, with
  `B_k(n) = B(kn) / B(k)^n`; in `P^(k)`, `ℓ_P(s, t) = k ℓ_(P^(k))(s, t)`.

*Source:* EC1 Example 3.18.3 (a)–(d), (f) (pp. 366–367); Doubilet–Rota–Stanley 1972;
Ehrenborg–Readdy 2007, §2 (the Boolean and butterfly examples); Axiom
`EnumerativeCombinatorics/IncidenceAlgebra/BinomialPoset.lean` ((c) and (e)).

*Needs:* §4.1; GradedPosetsAndGeometricLattices §§1.1, 1.4; MatricesOverFiniteFields §§1.1–1.2;
Tau Ceti `Submodule.iccOrderIsoQuotientOfMapEq`; Mathlib `Finset.instGradeMinOrder_nat`,
`Finset.instLocallyFiniteOrder`, `Finsupp`, `Submodule`, `Module.finrank`.

**Checks.**

- `𝔹 × 𝔹` with the product order is binomial with `B(n) = n!`, not `(n!)²`: `(S, T) ↦ S ⊕ T` is an
  order isomorphism onto `Finset (α ⊕ α)`, example (b); the 2-interval `[(∅, ∅), ({a}, {b})]` has
  `2` maximal chains, while every 2-interval of `𝔹 ∗ 𝔹` has `4`. The equal-grade condition of the
  Segre product is what is needed for `B₁ B₂`; `ℕ × ℕ` (§4.1) is not binomial at all, while
  `ℕ ∗ ℕ ≃o ℕ`.
- The butterfly poset (`0̂` and two incomparable elements of every rank `i ≥ 1`, each below both
  elements of rank `i + 1`) is binomial with `B(0) = 1` and `B(n) = 2^(n−1)` for `n ≥ 1`.
- Veronese of `𝔹`, `k = 2`: `B_2(1) = 2!/2 = 1`, `B_2(2) = 4!/4 = 6`.
- `𝔹(2)`, `n = 2`, `k = 1` in (3.89): three lines, `3 · 1 · 1 = 3 = [2]_2!`.

### 4.3 The reduced incidence algebra

For a commutative semiring `K`, an incidence function `f` is *reduced* (`IsReducedFun`) when
`f(s, t) = f(s′, t′)` whenever `ℓ(s, t) = ℓ(s′, t′)`; for binomial `P` write `f(n)` for its value
on `n`-intervals. Prove for binomial `P`:

- (3.90) (`mul_apply_eq_sum`): for reduced `f`, `g` over a commutative semiring,
  `(f g)(n) = Σ_(k ≤ n) C_B(n, k) f(k) g(n − k)`;
- Thm. 3.18.4(a) (`exists_subalgebra`): over every commutative semiring the reduced functions form a
  subalgebra `R(P, K)` of the incidence algebra, containing `ζ`;
- Thm. 3.18.4(b) (`phi`, `phi_mul`, `bijOn_phi`): over a commutative `ℚ`-algebra `K`, the explicit
  map `φ(f) = Σ_n f(n) xⁿ / B(n)` is a `K`-algebra isomorphism `R(P, K) ≃ₐ[K] K⟦x⟧`: convolution
  becomes multiplication of power series;
- Prop. 3.18.5 (`isReducedFun_of_mul_eq_one`): over a commutative ring, the inverse of an
  invertible reduced function is reduced; in particular `μ` is reduced (`isReducedFun_mu`);
- Example 3.18.7: `Σ_(k ≤ n) C_B(n, k) μ(k) = [n = 0]` in `ℤ`, and over a `ℚ`-algebra
  `Σ_n μ(n) xⁿ / B(n) = (Σ_n xⁿ / B(n))⁻¹`.

*Route.* (3.90) groups the terms of `(f g)(s, t)` by `ℓ(s, u)` and uses (3.89). For
Prop. 3.18.5 the inverse is given by the recursion of §1.2, whose right side depends only on
lengths by (3.90).

*Source:* EC1 §3.18, (3.90), Thm. 3.18.4, Prop. 3.18.5, Example 3.18.7 (pp. 367–369);
Doubilet–Rota–Stanley 1972; Ehrenborg–Readdy 2007, (1.1) and Definition 2.1 with the paragraph after
it (the count (3.89)), and (2.1), the case `μ(k) = (−1)^k` of Example 3.18.7;
Aigner, *A Course in Enumeration*; Axiom
`EnumerativeCombinatorics/IncidenceAlgebra/BinomialPoset.lean`.

*Needs:* §§1.2, 4.1; Mathlib `IncidenceAlgebra`, `IncidenceAlgebra.zeta`, `IncidenceAlgebra.mu`,
`IncidenceAlgebra.algebraRight`, `Subalgebra`, `PowerSeries`.

**Checks.**

- `𝔹`: `μ(n) = (−1)ⁿ`, from `e^(−x)`; `ℕ`: `μ = 1, −1, 0, 0, …`, from `1 − x`.
- The butterfly poset: `Σ_n xⁿ / B(n) = (1 + x/2)/(1 − x/2)`, whose inverse gives `μ(n) = (−1)ⁿ`.
- In `ℕ × ℕ` (not binomial) the reduced functions are not closed under multiplication: `ζ²` has
  value `4` on `[(0,0), (1,1)]` and `3` on `[(0,0), (2,0)]`.

### 4.4 Chain enumeration

Let `P` be binomial and `F(x) = Σ_n xⁿ / B(n)` over `ℚ`. For an `n`-interval `[s, t]` let
`Z_n(λ) = Z(s, t; λ)`, `c_k(n) = c_k(s, t)`, `c(n) = Σ_k c_k(n)`, and `d(n)` the number of chains
from `s` to `t` all of whose steps have length at least `2`. Prove:

- Example 3.18.6: `Σ_n #[s, t] xⁿ / B(n) = F²`;
- Example 3.18.9: `Σ_n c_k(n) xⁿ / B(n) = (F − 1)^k`; for `𝔹`, `c_k(n) = k! S(n, k)` with Mathlib
  `Nat.stirlingSecond`;
- Example 3.18.8: `Σ_n Z_n(λ) xⁿ / B(n) = F^λ` for every integer `λ` (a power of the unit `F`), and
  `Σ_n Z_n(λ) xⁿ / B(n) = Σ_k (λ choose k) (F − 1)^k` for every rational `λ`;
- Example 3.18.10 (`phi_totalChains`): `Σ_n c(n) xⁿ / B(n) = (2 − F)⁻¹`;
- Example 3.18.11, (3.92): `Σ_n d(n) xⁿ / B(n) = (1 − Σ_(n ≥ 2) xⁿ / B(n))⁻¹`.

*Route.* `c_k(n)` is the value of `η^k` (§1.3), `Z_n(λ)` of `ζ^λ` (§1.3), `c(n)` of `(2 − ζ)⁻¹` and
`d(n)` of `(1 − κ_r)⁻¹` for the relation `ℓ(x, y) ≥ 2` (§1.3); all are reduced (§4.3), and `φ`
turns them into the stated series.

*Source:* EC1 Examples 3.18.6, 3.18.8–3.18.11 (pp. 368–370); Stanley 1976; Ehrenborg–Readdy 2007,
(1.1).

*Needs:* §§1.3, 4.3; Mathlib `Nat.stirlingSecond`, `PowerSeries`, `Ring.choose`.

**Checks.**

- `ℕ`: `#[s, t] = n + 1`; `c(n) = 2^(n−1)` for `n ≥ 1` (compositions); `d(n) = 1, 0, 1, 1, 2, 3`
  (Fibonacci `F_(n−1)`).
- `𝔹`: `#[s, t] = 2ⁿ`; `c(n) = 1, 1, 3, 13, 75` (ordered set partitions, `1/(2 − e^x)`);
  `d(n) = 1, 0, 1, 1, 7` (ordered set partitions without singleton blocks, `1/(2 + x − e^x)`).
- `𝔹`, `λ = −1`: `Z_n(−1) = μ(n) = (−1)ⁿ` and `F^(−1) = e^(−x)`.

### 4.5 Rank-selected Möbius functions and permutation enumeration

For `S ⊆ ℕ` with `0 ∉ S` and `s ≤ t` let `[s, t]_S = {u ∈ [s, t] : u = s, u = t, or ℓ(s, u) ∈ S}`
with the induced order, and `μ_S(s, t)` its Möbius function at `(s, t)`. Prove, for binomial `P` and
a commutative `ℚ`-algebra `K`:

- `μ_S(s, t)` depends only on `ℓ(s, t)`; write `μ_S(n)`;
- Lemma 3.19.1, (3.94):
  `−Σ_(n ≥ 1) μ_S(n) xⁿ / B(n) = (Σ_(n ≥ 1) xⁿ / B(n)) (1 + Σ_(n ∈ S) μ_S(n) xⁿ / B(n))`;
- for `k ≥ 1`, the Möbius function of the Veronese poset `P^(k)` is `μ_(kℙ)` computed in `P`, with
  `kℙ = {k, 2k, …}`; Lemma 3.19.2, (3.95):
  `1 + Σ_(n ∈ kℙ) μ_(kℙ)(n) xⁿ / B(n) = (Σ_n x^(kn) / B(kn))⁻¹`; Corollary 3.19.3:
  `−Σ_(n ≥ 1) μ_(kℙ)(n) xⁿ / B(n) = (Σ_(n ≥ 1) xⁿ / B(n)) (Σ_n x^(kn) / B(kn))⁻¹`;
- in `𝔹` and in `𝔹(q)`, for `n = ℓ(s, t) ≥ 1` and `T = S ∩ [n − 1]`,
  `(−1)^(#T + 1) μ_S(s, t) = Σ q^(inv w)` over the permutations of `Fin n` with Stanley descent set
  `T` (with `q = 1` for `𝔹`);
- Proposition 3.19.4 with `q` an indeterminate (`periodicDescentPoly`,
  `sum_gaussianBinomial_periodicDescentPoly`): let `f_(n,k)(q) = Σ q^(inv w)` in `ℤ[q]` over the
  permutations of `Fin n` whose Stanley descent set is `{i ∈ [n − 1] : k ∣ i}`; for `k, n ≥ 1`,
  `Σ_(j ≥ 0, kj < n) (−1)^⌊(n − kj − 1)/k⌋ [n kj]_q f_(n−kj,k)(q) = 1` in `ℤ[q]`; equivalently, in
  `(RatFunc ℚ)⟦x⟧`,
  `Σ_(n ≥ 1) (−1)^⌊(n−1)/k⌋ f_(n,k)(q) xⁿ / [n]_q! = (Σ_(n ≥ 1) xⁿ / [n]_q!) (Σ_n x^(kn) / [kn]_q!)⁻¹`;
  and its specialization `q = 1`, with `n!` and `(n choose kj)`.

*Route.* The recursion `μ_S(s, t) = −Σ_(u ∈ [s, t]_S, u ≠ t) μ_S(s, u)` has length-dependent terms
by (3.89) and becomes (3.94) under `φ` (§4.3). For `𝔹` and `𝔹(q)`, `[s, t]_S` is
`(B_n)_T` with a new `0̂` and a new `1̂`, respectively the rank selection of
`Submodule F (Fin n → F)`, by the interval isomorphisms of §4.2, and LabelledPosetsAndRankSelection
§§3.1–3.3 compute its Möbius function. For each prime power `q`, Corollary 3.19.3 in `𝔹(q)` over
`GaloisField p e` gives the `ℤ[q]` identity evaluated at `q`; both sides are polynomials, equal at
infinitely many `q`.

*Source:* EC1 §3.19, Lemmas 3.19.1–3.19.2, Cor. 3.19.3, Prop. 3.19.4 (pp. 371–372); Stanley 1976;
Wachs, §3.4 (the rank-selected Möbius invariants of the Boolean and
subspace lattices); Axiom `EnumerativeCombinatorics/IncidenceAlgebra/RankSelectedMoebius.lean`.

*Needs:* §§1.1, 4.2–4.3; LabelledPosetsAndRankSelection §§3.1–3.3; WordAndPermutationStatistics
§§1.1–1.2; Tau Ceti `TauCeti.gaussianBinomial`, `TauCeti.qFactorial`, `Finset.inversions`; Mathlib
`IncidenceAlgebra.mu`, `RatFunc`, `PowerSeries`, `Polynomial.eq_of_infinite_eval_eq`,
`GaloisField`, `GaloisField.card`.

**Checks.**

- `0 ∉ S` is needed in (3.94): in `ℕ` with `S = {0}` one would have `μ_S(0) = 1`, `μ_S(n) = −1` for
  `n ≥ 1`, the left side `x/(1 − x)` and the right side `2x/(1 − x)`.
- `k = 1`: `f_(m,1) = q^(m choose 2)` and the identity is
  `Σ_(i=1)^n (−1)^(i−1) q^(i choose 2) [n i]_q = 1`, Gauss's alternating sum.
- `k = 2`, `n = 3`: `f_(1,2) = f_(2,2) = 1`, `f_(3,2) = q + q²` (`1 3 2`, `2 3 1` in one-line
  notation); `−(q + q²) + [3 2]_q · 1 = 1`.
- `q = 1`, `k = 2`: `f_(n,2)(1) = 1, 1, 2, 5` (alternating permutations), and the series is
  `tanh x + 1 − sech x = x + x²/2 − 2x³/6 − 5x⁴/24 + ⋯`.

### Dependencies

Layer 1 (§§1.1–1.3); §4.5 uses LabelledPosetsAndRankSelection Layer 3 and the suppliers named in
its *Needs:* line.

## Downstream consumers

FiniteGroupInvariants §5.1 uses the interval form of the crosscut theorem of §3.2 for subgroup
lattices. ExponentialStructuresAndPartitionLattice §2.1 uses the unit criterion of §1.2 for the
multiplicative functions on partition lattices. TuttePolynomialAndArrangements does not use this
roadmap: it finds the characteristic polynomial of the braid arrangement by counting points, and the
result agrees with the partition identity of §3.3.

## Scope and ownership

Owned here: restriction and transport of incidence functions, units, powers of `ζ − 1` and of
relation indicators, the Möbius functions of linear orders and of finite subsets, spanning sets
(Layer 1); the reduced Euler characteristic of order complexes with Philip Hall's theorem in
simplicial form, and Stanley's zeta polynomial of an arbitrary finite poset (Layer 2); the Möbius
algebra, the crosscut theorem, the identity (3.38) and Whitney numbers on `Finpartition`, and
characteristic polynomials of graded posets (Layer 3); binomial posets, their examples, the
reduced incidence algebra, chain enumeration and rank-selected Möbius functions with Prop. 3.19.4
(Layer 4).

Already in the libraries and not targets: Mathlib's incidence algebra with `ζ`, `μ`, its
recurrences, duality, products of two posets and Möbius inversion for finite posets; Tau Ceti's
invariance of `μ` under order isomorphisms (`OrderIso.mu_map`), Weisner's theorem, order
complexes, Gaussian binomial coefficients with the Cauchy `q`-binomial theorem, and `q`-factorials.

Left to named roadmaps: chain and multichain counts, the pair zeta polynomial, Philip Hall's chain
formula, Eulerian and simplicial posets and flag vectors (EulerianPosetsAndCdIndex Layers 1–2);
invariance of `μ` under isomorphisms of intervals, finite products, the coatom recurrence, Rota's
sign theorem, `μ` of subspace, partition and distributive lattices and the vanishing when `t` is
not a join of atoms (MobiusFunctionsOfLattices Layers 1–5); gradings, the lattice of set
partitions, rank-generating functions, geometric lattices and Rota's strict sign theorem for them
(GradedPosetsAndGeometricLattices); Möbius inversion with finite principal ideals and its converse
(SymbolicMethodAndCombinatorialClasses §1.4); rank-selected subposets of finite graded posets,
their flag vectors and (3.54), and the order polynomials of `(P, γ)`-partitions
(LabelledPosetsAndRankSelection); labelled posets and `(P, γ)`-partitions (SymmetricFunctions §5.2);
the periodic descent classes at `q = 1` for `k ∣ n` (WordAndPermutationStatistics §2.5); subspace
and flag counts over `F_q` (MatricesOverFiniteFields §§1.1–1.2); exponential structures and
multiplicative functions on the partition lattice (ExponentialStructuresAndPartitionLattice);
hyperplane arrangements (TuttePolynomialAndArrangements); differential posets (DifferentialPosets).

Outside this roadmap: the graph poset of EC1 Example 3.18.3(e); homotopy and homology of order
complexes and crosscut complexes, shellability and Cohen–Macaulay posets.

## Exact supplier contracts

### From Mathlib

- `IncidenceAlgebra`, `IncidenceAlgebra.zeta`, `IncidenceAlgebra.mu`, `IncidenceAlgebra.mul_apply`,
  `IncidenceAlgebra.mu_apply`, `IncidenceAlgebra.mu_mul_zeta`, `IncidenceAlgebra.zeta_mul_mu`,
  `IncidenceAlgebra.mu_toDual`, `IncidenceAlgebra.mu_prod_mu`, `IncidenceAlgebra.eulerChar`,
  `IncidenceAlgebra.moebius_inversion_bot`, `IncidenceAlgebra.algebraRight`
  (`Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean`): Layers 1–4.
- `Set.OrdConnected`, `Set.Icc.lattice`, `Flag`, `GradeMinOrder`, `Order.height`,
  `Order.krullDim`, `OrderEmbedding`, `Finset.instGradeMinOrder_nat`
  (`Mathlib/Data/Finset/Grade.lean`), `IsCoatom`, `Finset.inf`, `Finset.sup`: Layers 1, 3, 4.
- `AbstractSimplicialComplex` (`Mathlib/AlgebraicTopology/SimplicialComplex/Basic.lean`), `finsum`,
  `WithBot`, `WithTop`: §2.1. `Ring.choose`, `fwdDiff`, `Polynomial.eq_of_infinite_eval_eq`: §2.2.
- `MonoidAlgebra`, `Fintype.toLocallyFiniteOrder`: §§3.1–3.2. `Setoid`, `descPochhammer`: §§3.3–3.4.
- `PowerSeries`, `Subalgebra`, `Nat.stirlingSecond`, `RatFunc`, `GaloisField`, `GaloisField.card`,
  `Submodule`, `Module.finrank`, `Finsupp`: Layer 4.

### From Tau Ceti

- `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean`: `OrderIso.mu_map`
  (`μ(e a, e b) = μ(a, b)` for an order isomorphism `e`): §§1.1, 3.3.
- `TauCeti/AlgebraicTopology/SimplicialComplex/OrderComplex.lean`:
  `TauCeti.AbstractSimplicialComplex.orderComplex`, `mem_orderComplex_iff`: §2.1.
- `TauCeti/RingTheory/Polynomial/GaussianBinomial/Basic.lean`: `TauCeti.gaussianBinomial`,
  `TauCeti.prod_one_add_pow_mul_eq_sum_gaussianBinomial`: §§1.4, 3.4, 4.5.
  `TauCeti/Algebra/Ring/QPochhammer/Basic.lean`: `TauCeti.qFactorial`: §4.5.
- `TauCeti/Algebra/Module/Submodule/Quotient/Basic.lean`: `Submodule.iccOrderIsoQuotientOfMapEq`: §4.2.
- `TauCeti/Data/Finset/Inversions.lean`: `Finset.inversions`: §4.5.

### From TauCetiRoadmap.EulerianPosetsAndCdIndex

- §1.1: `numChains` (`c_k(a, b)`), `numMultichains`, the pair zeta polynomial `zetaPoly` with
  `Z(a, b; m) = ζ^m(a, b)` and `Z(a, b; −m) = μ^m(a, b)`, and Philip Hall's theorem, for a finite
  poset: §§1.3, 2.1, 2.2. §2.6: simplicial posets and the multichain count `Σ_i W_i m^i`: §2.2.

### From TauCetiRoadmap.MobiusFunctionsOfLattices

- §1.1 (isomorphic intervals): §§1.1, 1.4. §1.2 (finite products): §§1.4, 3.4. §3.1 (subspace
  lattices): §§1.4, 3.4. §4.1 (partition lattices on `Setoid`): §3.3.

### From TauCetiRoadmap.GradedPosetsAndGeometricLattices

- §1.1: gradings, their uniqueness, the construction from covers and maximal chains of intervals:
  §§1.3, 3.4, 4.1, 4.2. §1.2: the lattice `Finpartition s`, its order isomorphism with `Setoid` and
  its grading: §§3.3, 3.4. §1.4: the grading of `Submodule F V` by dimension: §§3.4, 4.2. §1.5:
  product gradings: §3.4. §2.1: finite meet-semilattices with a top element are lattices (cited in
  the Conventions only).

### From TauCetiRoadmap.SymbolicMethodAndCombinatorialClasses

- §1.4: Möbius inversion with finite principal ideals and its dual form: §§1.4, 3.3.

### From TauCetiRoadmap.StirlingLahAndBellNumbers

- §1.1 signed Stirling numbers `s(n, k)`; §1.2 the coefficients of `descPochhammer` are `s(n, k)`:
  §3.3.

### From TauCetiRoadmap.MatricesOverFiniteFields

- §1.1: the count of subspaces of given dimension in an interval of subspaces: §§1.4, 3.4, 4.2.
  §1.2: the counts `[n]_q!` of complete flags and of partial flags of a given type: §4.2.

### From TauCetiRoadmap.LabelledPosetsAndRankSelection

- §3.1: rank-selected subposets `P_S` and (3.54), `β(S) = −(−1)^#S μ(0̂, 1̂)` in `P̂_S`;
  §3.2: `β(S) = β_n(S)` for the Boolean lattice; §3.3: `β(S) = Σ_(D(w) = S) Q^(inv w)` for the
  subspace lattice over a field with `Q` elements: §4.5.

### From TauCetiRoadmap.WordAndPermutationStatistics

- §1.1: descent sets of words and permutations; §1.2: inversions: §4.5.

## Provenance

The table maps sections to the files of the Axiom formalization where a proof of the corresponding
statements of [EC1] can be read. It is a reading aid only; Axiom's definitions are not
prescriptive, and several differ from the conventions above (Axiom counts chains as strictly
monotone maps, defines its own order complex and reduced Euler characteristic, works with bespoke
predicates for graded posets and reduced functions, and has no restriction homomorphism).

| Section | Axiom files (under `EnumerativeCombinatorics/`) |
|---|---|
| 1.1–1.3 | `IncidenceAlgebra/Basic.lean` |
| 1.4, 3.3 | `IncidenceAlgebra/MoebiusComputation.lean` |
| 2.1 | `IncidenceAlgebra/OrderComplex.lean` |
| 2.2 | `IncidenceAlgebra/ZetaPolynomial.lean`; `Poset/Eulerian/EulerianPoset.lean` (Prop. 3.16.2) |
| 3.1, 3.2, 3.4 | `IncidenceAlgebra/MoebiusAlgebra.lean` |
| 4.1–4.3 | `IncidenceAlgebra/BinomialPoset.lean` |
| 4.5 | `IncidenceAlgebra/RankSelectedMoebius.lean` |

Other prior formalizations of parts of Layer 3: the repository `google-deepmind/formal-papers`
(commit `73c76b4ba`, Apache-2.0) proves the crosscut theorem in `PaperLib/Combinatorics/Enumerative/CrossCut.lean`;
it is not a dependency of Tau Ceti, so §3.2 remains a target.

## References

- [EC1] R. P. Stanley, *Enumerative Combinatorics, Volume 1*, second edition, Cambridge University
  Press, 2012; page numbers refer to the author's version of 15 July 2011
  (https://math.mit.edu/~rstan/ec/), whose theorem and equation numbers agree with the printed
  second edition. Used: Prop. 3.6.2, (3.12)–(3.13), pp. 299–301; Examples 3.8.1, 3.8.3,
  Props. 3.8.5–3.8.6, (3.18); Def. 3.9.1, Thm. 3.9.2, Cors. 3.9.4–3.9.5, (3.29); Examples 3.10.3,
  3.10.4, (3.37)–(3.39); Prop. 3.12.1, Example 3.12.2; Prop. 3.16.2; Def. 3.18.2–Example 3.18.11,
  (3.89)–(3.92); Lemmas 3.19.1–3.19.2, Cor. 3.19.3, Prop. 3.19.4, (3.94)–(3.95).
- [Rota 1964] G.-C. Rota, *On the foundations of combinatorial theory I. Theory of Möbius
  functions*, Z. Wahrscheinlichkeitstheorie verw. Gebiete 2 (1964), 340–368: §3, Props. 1, 4, 5, 6
  and the Corollary on boolean algebras (pp. 344–346); §5, Prop. 1 and the Corollary (P. Hall)
  (pp. 349–350); §6, Thm. 3, the cross-cut theorem (pp. 351–352); §7, Prop. 3 and the
  characteristic polynomial (pp. 356–359).
- [DRS 1972] P. Doubilet, G.-C. Rota and R. P. Stanley, *On the foundations of combinatorial
  theory VI. The idea of generating function*, Proc. Sixth Berkeley Symp. Math. Statist. Probab.,
  vol. 2, Univ. of California Press, 1972, 267–318 (binomial posets and reduced incidence
  algebras).
- [Stanley 1974] R. P. Stanley, *Combinatorial reciprocity theorems*, Advances in Math. 14 (1974),
  194–253 (the zeta polynomial).
- [Stanley 1976] R. P. Stanley, *Binomial posets, Möbius inversion, and permutation enumeration*,
  J. Combin. Theory Ser. A 20 (1976), 336–356.
- [Ehrenborg–Readdy 2007] R. Ehrenborg and M. A. Readdy, *Classification of the factorial
  functions of Eulerian binomial and Sheffer posets*, J. Combin. Theory Ser. A 114 (2007), 339–359;
  arXiv:math/0503303: (1.1), Definition 2.1, (2.1), §2 (binomial posets, the
  butterfly poset).
- [Ardila] F. Ardila, *Algebraic and geometric methods in enumerative combinatorics*, in
  M. Bóna (ed.), *Handbook of Enumerative Combinatorics*, CRC Press, 2015, 3–172;
  arXiv:1409.2562, whose numbering is used: §4.3, (17)–(18), Example 4.3.1; Theorem 4.5.1;
  §4.5.3, (21); Thm. 4.5.6 (crosscut theorem); Prop. 4.5.8, Thm. 4.5.9; §6.
- [Wachs] M. L. Wachs, *Poset topology: tools and applications*, in *Geometric Combinatorics*,
  IAS/Park City Math. Ser. 13, Amer. Math. Soc., 2007, 497–615; arXiv:math/0602226:
  Prop. 1.2.1, Exercise 1.2.3, Prop. 1.2.6 (Philip Hall's theorem), §3.4.
- [Kung–Rota–Yan] J. P. S. Kung, G.-C. Rota and C. H. Yan, *Combinatorics: The Rota Way*, Cambridge
  University Press, 2009.
- [Aigner] M. Aigner, *Combinatorial Theory*, Grundlehren der mathematischen Wissenschaften 234,
  Springer, 1979 (incidence functions).
- M. Aigner, *A Course in Enumeration*, Graduate Texts in Mathematics 238, Springer, 2007.
- [Greene 1973] C. Greene, *On the Möbius algebra of a partially ordered set*, Advances in Math. 10
  (1973), 177–187.
- R. P. Stanley's EC formalized in Lean 4 by Axiom Math,
  https://github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0; blueprint at
  https://enumerativecombinatorics.axiommath.ai/blueprint.html.

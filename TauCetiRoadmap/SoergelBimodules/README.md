# Roadmap: Soergel bimodules, the diagrammatic Hecke category and triply graded link homology

**Summary.** Fix a Coxeter system `(W, S)` with Coxeter matrix `M` on an index set `B`, and a
commutative ring `k`. A *realization* of `(W, S)` over `k` is a free `k`-module `X` of finite rank
(the role of `𝔥*`) with *roots* `α_s ∈ X` and *coroots* `α_s^∨ ∈ X* = Hom_k(X, k)`, such that
`α_s^∨(α_s) = 2` and the reflections `s(x) = x − α_s^∨(x) α_s` satisfy the relations of `W`.
*Abe's condition* on a realization asks moreover that the two-colored quantum binomials
`[m_st choose j]`, `0 < j < m_st`, vanish for each finite `m_st` (Conventions 3). The
polynomial ring `R = Sym_k(X)`, graded with `X` in degree `2`, carries the action of `W`; for
`s ∈ S` the invariants `R^s` and the *Bott–Samelson bimodule* `B_s = R ⊗_{R^s} R(1)` generate, under
tensor product over `R`, direct sums, shifts and direct summands, the monoidal category `SBim` of
*Soergel bimodules*. The roadmap builds this theory at the generality of the realizations, its
diagrammatic presentation, the braid group action by Rouquier complexes, and Khovanov's triply
graded link homology. Its headline theorems are these.

- *Soergel's categorification theorem* (Soergel). For a reflection faithful realization over an
  infinite field of characteristic `≠ 2`, the indecomposable Soergel bimodules up to shift are
  classified by `W`: for each `w` there is a unique indecomposable `B_w` occurring in the
  Bott–Samelson bimodule of a reduced expression of `w` and in none of a shorter expression. The
  character map `ch` is an isomorphism of `ℤ[v, v⁻¹]`-algebras from the split Grothendieck ring of
  `SBim` to the Hecke algebra `H` of `(W, S)`, with `ch(B_s) = b_s`, and the graded rank of
  `Hom^•(B, B′)` over `R` is `\overline{(ch B, \overline{ch B′})}`, for the standard form
  `( , )` and the bar involution of `H`.
- *The diagrammatic Hecke category* (Elias–Khovanov, Elias–Williamson, Hazi). For a realization
  over an integral domain satisfying Demazure surjectivity and Abe's condition, for `W` with no
  parabolic subgroup of type `H₃`, the `k`-linear monoidal category `𝒟` presented by
  Elias–Williamson's generators and relations has morphism spaces free over `R`, with the double
  leaves as a basis; the same holds after any base change of `k`. Over a complete local ring its
  Karoubi envelope is Krull–Schmidt, its indecomposables are indexed by `W` up to shift, and its
  diagrammatic character is an isomorphism onto `H`. For a reflection faithful realization over an
  infinite field of characteristic `≠ 2` it is monoidally equivalent to `SBim`.
- *Rouquier complexes* (Rouquier, Libedinsky–Williamson, Jensen). The complexes
  `F_s = (B_s → R(1))` and `F_s⁻¹ = (R(−1) → B_s)` are mutually inverse in the bounded homotopy
  category `K^b(SBim)`. In Rouquier's setting (a faithful geometric realization of `W`, with `S`
  finite, over a field in which `2m_st` is a unit for every finite `m_st`) and in type `A` (the
  `gl_n` realization over every commutative ring, the `sl_n` realization over fields of
  characteristic `≠ 2`) they satisfy the braid relations and give a monoidal functor from the
  Artin–Tits braid group of `(W, S)` to the invertible objects of `K^b(SBim)`. For such a
  realization that is reflection faithful over an infinite field of characteristic `≠ 2`, the Hom
  spaces between the complexes of positive and negative lifts of elements obey Rouquier's formula;
  for finite `W` and its geometric realization over `ℝ` the action is faithful.
- *Hodge theory and positivity* (Elias–Williamson). For Elias–Williamson's real realization,
  `ch(B_x) = b_x` for every `x` (Soergel's conjecture), and by base change of intersection forms
  the same holds for the Cartan realization of a finite Weyl group over every field of
  characteristic `0`; so the Kazhdan–Lusztig polynomials and the
  structure constants of the Kazhdan–Lusztig basis have nonnegative coefficients for every Coxeter
  system; the reductions `B_x ⊗_R ℝ` satisfy the hard Lefschetz theorem and the Hodge–Riemann
  bilinear relations; Rouquier complexes are linear, and the inverse Kazhdan–Lusztig polynomials are
  positive. In positive characteristic the characters of the indecomposables define the
  `p`-canonical basis of Jensen–Williamson.
- *Triply graded link homology* (Khovanov, Krasner, Hogancamp). For the `gl_n` realization `R_n =
  k[x₁, …, x_n]` (over `ℤ` in the sources, and over any commutative ring `k` by base change), the
  Hochschild cohomology of the Rouquier complex of a braid `β ∈ B_n` has cohomology `HHH(β)`, a
  triply graded `k`-module which after the normalization of §6.5 depends only on the closure of
  `β`; its graded Euler characteristic is `(−q)^w U^n` times the Ocneanu trace of the image of `β`
  in the Hecke algebra (`w` the writhe, `U` the unknot value), and after normalization it is the
  HOMFLYPT polynomial in Hogancamp's normalization.

The neighbouring roadmaps are KazhdanLusztigCombinatorics (the Kazhdan–Lusztig polynomials and the
bar involution of a Coxeter system, consumed in Layer 1), TwoKacMoodyAlgebras (presented linear
2-categories, Karoubi envelopes and split Grothendieck groups, consumed in its one-object case in
Layer 2), TemperleyLieb (one-colored Jones–Wenzl projectors, extended to two colors in §0.5),
HochschildHomologyAndHKR (Hochschild homology of polynomial algebras through the Koszul resolution,
consumed in Layer 6) and TypeAHeckeAlgebras (the Ocneanu trace and the braid-closure invariant,
which Layer 6 categorifies). EquivariantGlNLinkHomology builds `gl(N)` link homology from foams and
is the target of the comparison listed under Scope.

The layers: Layer 0 fixes realizations, their conditions, the Demazure operators and the
two-colored Temperley–Lieb algebras; Layer 1 the Hecke algebra in the normalization used here, the
Kazhdan–Lusztig basis, Bott–Samelson and Soergel bimodules and Soergel's theorems; Layer 2 the
diagrammatic Hecke category, double leaves, the categorification and the equivalence with
bimodules; Layer 3 the monoidal homotopy category, Rouquier complexes and the braid group action;
Layer 4 Hodge theory, Soergel's conjecture and positivity; Layer 5 the `p`-canonical basis and
faithfulness in finite type; Layer 6 Hochschild cohomology of Soergel bimodules, triply graded
homology, its invariance and its Euler characteristic.

## Conventions

1. **Coxeter data.** `M : CoxeterMatrix B` is a Mathlib Coxeter matrix and `cs : CoxeterSystem M W`
   a Coxeter system; `S` is the image of `cs.simple`, written `s, t, u`; `m_st = M s t`, with
   `m_st = 0` meaning `∞` as in Mathlib. Length, descents and reduced words are Mathlib's
   (`CoxeterSystem.length`, `CoxeterSystem.IsReduced`, `CoxeterSystem.IsRightDescent`); Bruhat order
   is Tau Ceti's `CoxeterSystem.BruhatLE`. An *expression* is a list `x̲ = (s₁, …, s_m)` of elements
   of `B`, with product `x = s₁⋯s_m ∈ W`. `B` is arbitrary; no statement needs `S` finite unless it
   says so.
2. **Realizations.** `k` is a commutative ring and `X` a free `k`-module of finite rank. A
   *realization* of `(W, S)` over `k` consists of `X`, roots `α_s ∈ X` and coroots
   `α_s^∨ ∈ Module.Dual k X` with `α_s^∨(α_s) = 2`, such that the reflections
   `s(x) = x − α_s^∨(x) α_s` satisfy `M.IsLiftable` in `Module.End k X` (Mathlib
   `CoxeterMatrix.IsLiftable`), so that they define a representation of `W` on `X` (Mathlib
   `CoxeterSystem.lift`). This is Hazi's Definition 5.1 (i)–(ii) and Elias–Williamson's
   Definition 3.1 (1)–(2) with `X = 𝔥*`: Elias–Williamson put the coroots in `𝔥` and the roots in
   `𝔥*`; for `X` free of finite rank the two descriptions are equivalent by `𝔥 = X*`. The *Cartan
   matrix* is `a_st = α_s^∨(α_t)`. Base change along `k → k′` sends a realization to
   `k′ ⊗_k X` with the base-changed roots and coroots.
3. **Two-colored quantum numbers.** For distinct `s, t` set `[1]_s = [1]_t = 1`, `[2]_s = a_st`,
   `[2]_t = a_ts` and `[n+1]_s = [2]_s [n]_t − [n−1]_s`, `[n+1]_t = [2]_t [n]_s − [n−1]_t`
   (Hazi (5), the defining recursion of §2; Elias–Williamson, Soergel calculus, Definition 3.5,
   with `x = a_st`), with `[0]_s = [0]_t = 0`. Elias, *The two-color Soergel calculus*,
   Appendix A, uses the opposite sign `[2]_s = −a_st`; negating `[2]_s` and `[2]_t` multiplies
   `[n]_s` and `[n]_t` by `(−1)^{n−1}`, so the vanishing and invertibility of quantum numbers and
   binomials do not depend on the sign, but the value of `[n]` for even `n` does (§§0.3–0.4). The
   two-colored binomials `[n choose k]_s` are the specializations of the universal ones in
   `ℤ[x_s, x_t]`, where they are polynomials (Hazi §1). The *Abe condition* for a realization is:
   for all distinct `s, t` with `m_st` finite, `[m_st choose k]_s = [m_st choose k]_t = 0` in `k`
   for `1 ≤ k ≤ m_st − 1` (Hazi Definition 5.1 (iii); Abe, *A homomorphism between Bott–Samelson
   bimodules*, Assumption 1.1). It replaces Elias–Williamson's technical condition (Soergel
   calculus (3.3)), which Hazi shows is not the right one. A realization satisfying it is an *Abe
   realization*.
4. **Polynomials and gradings.** `R = SymmetricAlgebra k X`, `ℤ`-graded with `X` in degree `2` and
   odd degrees zero: the regrading of Tau Ceti's `TauCeti.SymmetricAlgebra.gradedAlgebra` (degree
   `n` placed in degree `2n`), as a `TauCeti.InternalGrading k R ℤ` built with
   `TauCeti.InternalGrading.ofDecomposition`. Graded modules and bimodules are Tau Ceti's
   `TauCeti.GradedModuleCat` and `TauCeti.GradedBimoduleCat k Ξ` for this grading `Ξ`. The shift
   `(1)` is Elias–Williamson's, `M(1)_p = M_{p+1}`, so that `1 ⊗ 1 ∈ B_s` has degree `−1`; in Tau
   Ceti's shift `M{n}_p = M_{p−n}` this is `M(1) = M{−1}`. Tensor products of bimodules are over
   `R` (`TauCeti.GradedModuleCat.bimoduleTensor`, with Tau Ceti's
   `TauCeti.GradedModuleCat.bimoduleMonoidalCategory`). For a graded free module `P` of finite
   rank in each degree, `grk P = Σ_i rk(P_i) v^{−i}`; with this sign `grk R(1) = v · grk R`.
5. **The Hecke algebra.** `𝒜 = ℤ[v, v⁻¹]` is Mathlib's `LaurentPolynomial ℤ`. The Hecke algebra is
   Tau Ceti's `CoxeterMatrix.HeckeAlgebra M (v⁻¹ − v)` over `𝒜`, so `H_s = T s` satisfies
   `H_s² = (v⁻¹ − v)H_s + 1`, that is `(H_s + v)(H_s − v⁻¹) = 0`; `H_x = Tw (v⁻¹ − v) cs x`. This is
   the normalization of Soergel's *Kazhdan–Lusztig polynomials and indecomposable bimodules*
   (Elias–Williamson, Hodge theory §3.2; Soergel calculus §2), with `b_s = H_s + v`. The bar
   involution is the ring involution with `v̄ = v⁻¹` and `H̄_x = (H_{x⁻¹})⁻¹`. The Kazhdan–Lusztig
   basis element `b_x` is the unique self-dual element in `H_x + Σ_{y} v ℤ[v] H_y`, and
   `b_x = Σ_y h_{y,x} H_y` with `h_{y,x} = v^{ℓ(x)−ℓ(y)} P_{y,x}(v^{−2})`, `P` the
   Kazhdan–Lusztig polynomials of KazhdanLusztigCombinatorics §1.3 (Elias–Williamson, Hodge theory
   Remark 3.2). KazhdanLusztigCombinatorics works at `c = v − v⁻¹`; the ring automorphism
   `v ↦ v⁻¹` of `𝒜` carries its normalized generators to the `H_s` here (§1.1).
6. **Complexes.** Complexes are cochain complexes (Mathlib `CochainComplex C ℤ`), and `K^b(C)` is
   the homotopy category of bounded complexes, the full subcategory of Mathlib's
   `HomotopyCategory C (ComplexShape.up ℤ)` on complexes with finitely many nonzero terms. `[1]` is
   the homological shift of Mathlib. The tensor product of complexes of bimodules is
   `HomologicalComplex.mapBifunctor` with the bimodule tensor, as in Tau Ceti's
   `TauCeti.KhovanovSeidelRelations`. The Rouquier complex `F_s` has `B_s` in cohomological degree
   `0` and `R(1)` in degree `1`, the differential being multiplication; `F_s⁻¹` has `R(−1)` in
   degree
   `−1` and `B_s` in degree `0`, the differential being `1 ↦ z_s`, the canonical element of §1.2.
   Under `ch` (extended to complexes as the alternating sum of the characters of the terms)
   `F_s ↦ b_s − v = H_s` and `F_s⁻¹ ↦ b_s − v⁻¹ = H_s⁻¹`. Rouquier's own convention puts the
   bimodule `A` in degree `1` and uses the opposite shift; Elias–Khovanov's (Remark after the
   definition of Rouquier complexes in their §2.3) is opposite to Rouquier's. Every statement cited
   from a source is translated to the convention here.
7. **Braids and links.** The Artin–Tits group of `M` is Tau Ceti's `TauCeti.ArtinGroup M` with
   generators `TauCeti.ArtinGroup.gen`; `TauCeti.BraidGroup n` is the type `A_{n−1}` case with
   generators `TauCeti.BraidGroup.sigma i` (numbered from `0` in Lean and from `1` in prose). Braid
   closures and Markov equivalence are Tau Ceti's `TauCeti.MarkovBraid` and `TauCeti.MarkovEquiv`.
   The *writhe* `w(β)` is the exponent sum (`TauCeti.ArtinGroup.exponentSum`).
8. **Triply graded modules.** A triply graded `k`-module has gradings `(i, j, h)`: `i` the internal
   (quantum) degree, `j` the Hochschild degree and `h` the cohomological degree. Its Poincaré series
   is `Σ rk_{i,j,h} q^i a^j t^h` and its Euler characteristic is the value at `t = −1`, in the ring
   `ℤ[a]((q))` of Laurent series in `q` over `ℤ[a]` (Mathlib `LaurentSeries`), or over `ℤ[a, a⁻¹]`
   where `a` is inverted. Under the character map, `v ↦ q⁻¹`, so that `grk R(1) ↦ q⁻¹ grk R`. With
   this, `(T − q)(T + q⁻¹) = 0` for the image of `H_s` in the type `A` case, which is the convention
   of the TypeAHeckeAlgebras roadmap (Conventions 1 there).
9. **Names.** `Suggested.lean` states the targets statable at the pins in the namespace
   `TauCetiRoadmap.SoergelBimodules`. A backticked name presented as this roadmap's own is declared
   there; targets without a declaration are named in prose.

## Layer 0: realizations and Demazure operators (SB0)

### 0.1 Realizations and base change

Define the structure of a realization (Conventions 2) over a commutative ring `k` on a free
`k`-module `X` of finite rank, with its reflections `s ∈ Module.End k X` and the representation
`W →* (X ≃ₗ[k] X)` obtained from `M.IsLiftable` by Mathlib's `CoxeterSystem.lift`; the dual action
on `X*` is the contragredient, `s(f) = f − f(α_s) α_s^∨`. Prove:

- `s` is an involution fixing `ker α_s^∨` pointwise and sending `α_s` to `−α_s`;
  `s(x) − x ∈ k ∙ α_s`; the representation is compatible with base change along any `k → k′`.
- *Rank two.* For distinct `s, t` with `m = m_st` finite, the restriction to the span of the roots
  and coroots is controlled by the two-colored quantum numbers: `(st)^n(α_s)` and `(ts)^n(α_t)` are
  expressed through `[2n+1]_s, [2n]_t, …` by the formulas of Elias, *The two-color Soergel
  calculus*, §3 (used in Elias–Williamson, Soergel calculus §3.1), proved by induction from the
  recursion of Conventions 3.
- *Symmetric* realizations (`a_st = a_ts` for all `s, t`) and *faithful* ones (the representation
  of `W` is injective) as predicates; base change preserves the first and not in general the
  second (Elias–Williamson, Soergel calculus, discussion after Definition 3.1).

*Needs:* Mathlib `CoxeterMatrix.IsLiftable`, `CoxeterSystem.lift`, `Module.Dual`, `Module.Free`,
`Module.Finite`, `TensorProduct`.

**Checks.**

- `A₁` over `ℤ`: `X = ℤ`, `α_s = 2`, `α_s^∨ = id`; then `s = −1`, and this is a realization.
  With `α_s = 1`, `α_s^∨ = 2·id` it is also a realization, with the same reflection.
- For `m_st = 3` and `a_st = a_ts = −1`: `[2]_s = [2]_t = −1`, `[3]_s = (−1)(−1) − 1 = 0`. The
  computation `st(α_s) = α_t` holds, as for the root system `A₂`.

### 0.2 Examples

Construct the following realizations and prove that each is one (Elias–Williamson, Soergel
calculus, Example 3.2):

- *The geometric representation* over `ℝ`, for finite `B`: `X = B →₀ ℝ` with `α_s` the basis
  vectors and `α_s^∨(α_t) = −2 cos(π/m_st)` (`= −2` for `m_st = ∞`). This is Tau Ceti's
  `CoxeterSystem.geometricRepresentation` with `CoxeterMatrix.geometricForm` (the coroot is
  `2 · geometricForm(α_s, −)`); prove the identification. It is symmetric and faithful.
- *Soergel's realization* over `ℝ`, reflection faithful for every Coxeter system with finite `S`
  (Soergel, Proposition 2.1, which constructs it from the geometric representation and its dual).
- *Realizations from generalized Cartan matrices.* For a generalized Cartan matrix `A` (KacMoody
  §0.1) whose Coxeter matrix is `M`, a rational realization of `A` (KacMoody §0.2) and lattices
  `P ⊂ H_Q*`, `Y ⊂ H_Q` in perfect pairing containing the roots and the coroots (KacMoody §0.3),
  `X = P` with the roots `α_s ∈ P` and the coroots `h_s ∈ Y = X*` is a realization over `ℤ` with
  `a_st = A_st`, and by base change over every `k`; the Weyl group of KacMoody §2.1 acts through
  it. Its base change to a field of characteristic `p` is the input of the `p`-canonical basis
  (Layer 5).
- *The `gl_n` realization* over any `k`: `X = k^n` with basis `x₁, …, x_n`, roots
  `α_i = x_i − x_{i+1}` and coroots `α_i^∨ = e_i^* − e_{i+1}^*` for the Coxeter system of type
  `A_{n−1}` (`CoxeterMatrix.A (n − 1)`); `R = k[x₁, …, x_n]`, the ring of Layer 6. It is not
  faithful on the span of the roots when `n = 2` and `k = 𝔽₂` (there `s(α₁) = −α₁ = α₁`), but it
  is a realization over every `k`.
- *Dihedral realizations with parameters*: for `m` finite and any `k` containing elements
  `[2]_s, [2]_t` satisfying the Abe condition, the rank-two realization on `X = k α_s ⊕ k α_t` with
  `α_s^∨(α_t) = [2]_s`, `α_t^∨(α_s) = [2]_t`.

*Needs:* §0.1; Tau Ceti `CoxeterSystem.geometricRepresentation`, `CoxeterMatrix.geometricForm`,
`CoxeterMatrix.isLiftable_geometricReflection`; KacMoody §§0.1–0.3, 2.1; Mathlib
`Real.cos`, `CoxeterMatrix.A`.

**Checks.**

- For `m_st = 4` in the geometric representation: `a_st = a_ts = −√2`, `[3]_s = 2 − 1 = 1`,
  `[4]_s = [2]_s[3]_t − [2]_s = 0`; the Abe condition asks moreover that `[4 choose 2]_s = 0`,
  which holds since `[4]_s = 0` and `[4 choose 2]_s = [4]_s[3]_s/([2]_s[1]_s)` as polynomials.
- The `gl_2` realization over `ℤ`: `α₁ = x₁ − x₂`, `α₁^∨(x₁) = 1`, `α₁^∨(x₂) = −1`, so
  `s(x₁) = x₂`: the reflection is the transposition of the variables.

### 0.3 Conditions on realizations

Define the following predicates and prove the stated relations.

- *Demazure surjectivity* (Elias–Williamson, Soergel calculus, Assumption 3.7): for every `s`, the
  map `X* → k`, `f ↦ f(α_s)`, and the map `α_s^∨ : X → k` are surjective. Prove that it holds when
  `2` is a unit in `k` (since `α_s^∨(α_s) = 2`), that it holds for the `gl_n` realization over
  every `k` (`e_i^*(α_i) = 1` and `α_i^∨(x_i) = 1`), and that it holds over every `k` for the
  realization of lattices `P`, `Y` of §0.2 for which each `s` has some `y ∈ Y` with `α_s(y) = 1`
  and some `λ ∈ P` with `λ(h_s) = 1`. It is preserved by base change. It fails for both lattices
  of `A₁` over `ℤ` and over `𝔽₂` (Checks), so it is a hypothesis on a realization from a
  generalized Cartan matrix, not a consequence.
- *Reflection faithful* (Soergel, Definition 1.5; Elias–Williamson, Soergel calculus,
  Definition 3.8), for a realization over a field: the representation is faithful and the elements
  of `W` acting on `X` as reflections (fixed space of codimension one) are exactly the conjugates
  of simple reflections, Mathlib's `CoxeterSystem.IsReflection`. *Reflection vector faithful*
  (Soergel, Definition 1.7) is the weaker condition that the reflections of `W` act as
  reflections and are told apart by their `(−1)`-eigenspaces, the reflection vectors. The geometric
  representation of the infinite dihedral group is reflection vector faithful and not reflection
  faithful (Soergel, Example 1.8): prove it.
- *Abe condition* (Conventions 3). Prove that for `m_st = 2` it says `a_st = a_ts = 0`, and that
  over an integral domain it is equivalent, for `m_st > 2`, to the vanishing of the `m_st`-th
  cyclotomic-type minimal polynomial `Ψ_{m_st}` of `4cos²(π/m_st)` at `a_st a_ts` (Hazi (15) in
  §5, which follows from Hazi Theorem 3.8 on the ideal generated by the binomials).
- *Balanced* (Elias–Williamson, Soergel calculus, Definition 3.6; Elias, *The two-color Soergel
  calculus*, Definition A.4): in the sign convention of Conventions 3, *even-balanced* means
  `[m_st − 1]_s = [m_st − 1]_t = 1` for every even finite `m_st`, and *odd-balanced* means
  `[m_st − 1]_s = [m_st − 1]_t = −1` for every odd finite `m_st`; *balanced* is both. Elias's
  Definition A.4 writes both cases as `[m_st − 1] = 1` in quantum numbers with `[2]_s = −a_st`
  (`−x = a_st` there), and the sign change of Conventions 3 turns the odd case into `−1`;
  Elias–Williamson's Definition 3.6 has the same meaning, since they call the Cartan matrices of
  Weyl groups balanced, although their §3.1 sets `x = a_st`. Cartan matrices of Weyl groups are
  balanced; the `A₂` Cartan matrix viewed as a realization of `I₂(6)` is not, since `[5]_s = −1`
  there (Elias–Williamson, discussion after Definition 3.6). Layer 2 does not assume balance.

*Needs:* §§0.1–0.2; Mathlib `CoxeterSystem.IsReflection`, `Function.Surjective`.

**Checks.**

- `A₁` with `α_s = 2`, `α_s^∨ = id` over `ℤ`: `α_s^∨` is surjective but `f ↦ f(α_s) = 2f(1)` is
  not, so Demazure surjectivity fails; over `ℤ[1/2]` it holds. This is the realization of the
  lattices `P = ℤω`, `Y = ℤh` of `A₁` (KacMoody §0.3, `α = 2ω`, `ω(h) = 1`), and it fails over
  `𝔽₂` as well, where `α_s = 0`. For the lattices `P = ℤα`, `Y = ℤ(h/2)` the map `f ↦ f(α_s)` is
  surjective (`(h/2)(α) = 1`) and `α_s^∨ = h` is not (`λ(h) ∈ 2ℤ` for `λ ∈ P`); over `𝔽₂` this is
  the realization of the second Check of §0.4.
- The `gl_3` realization has `a_st = a_ts = −1` and `m_st = 3`, so `[2]_s = [2]_t = −1` and it is
  odd-balanced; the rank-two realization of the same group with `a_st = a_ts = 1` has
  `[2]_s = [2]_t = 1` and is not. A definition asking `[m_st − 1] = 1` in the convention of
  Conventions 3 would exchange the two, against the braid relation of §0.4's Checks.
- The geometric representation of `I₂(m)` over `ℝ` satisfies the Abe condition for every `m`;
  over `ℚ(√2)` the realization with `a_st = a_ts = −√2` is an Abe realization of `I₂(4)` but, by
  the computation of §0.2, an `I₂(8)` realization with the same Cartan matrix is not, since
  `[8 choose 4]_s ≠ 0` there.

### 0.4 The polynomial ring, Demazure operators and Frobenius extensions

For a realization satisfying Demazure surjectivity:

- **Regularity.** `α_s` is a nonzerodivisor in `R`. Route: choose `f ∈ X*` with `f(α_s) = 1`
  (Demazure surjectivity); then `X = k α_s ⊕ ker f` with `ker f` projective, so
  `R ≅ (Sym_k ker f)[α_s]` is a polynomial ring in `α_s`, in which the variable is a
  nonzerodivisor. Prove this as `isLeftRegular_root_of_demazureSurjective` (Suggested.lean); Tau
  Ceti's `SymmetricAlgebra.isLeftRegular_ι` is the case of a domain.
- **Demazure operators.** `∂_s` is `SymmetricAlgebra.dividedDifference` for the reflection `s` of
  `X` and `ℓ = α_s` (the hypothesis `x − s(x) ∈ k ∙ α_s` is §0.1), so that
  `α_s ∂_s(f) = f − s(f)`. Tau Ceti supplies the twisted Leibniz rule
  (`SymmetricAlgebra.dividedDifference_mul`), `∂_s² = 0`
  (`SymmetricAlgebra.dividedDifference_sq_zero`),
  `R^s`-linearity (`SymmetricAlgebra.dividedDifference_mul_of_map_eq`) and homogeneity
  (`SymmetricAlgebra.dividedDifference_mem_homogeneousSubmodule`), which in the grading of
  Conventions 4 is degree `−2`. Define the Demazure operator from it. Prove
  `∂_s(s f) = −∂_s(f)`.
- **Invariants.** `R^s = ker ∂_s` is the fixed subalgebra of `s`. For `δ_s ∈ X` with
  `α_s^∨(δ_s) = 1` (Demazure surjectivity), `∂_s(δ_s) = 1`, `s(δ_s) = δ_s − α_s`, and every
  `f ∈ R` is uniquely `g δ_s + h` with `g, h ∈ R^s`, namely `g = ∂_s(f)` and
  `h = f − ∂_s(f) δ_s` (Elias–Williamson, Soergel calculus, Claim 3.9). So `R` is a graded free
  `R^s`-module with basis `{1, δ_s}`. When `2` is a unit, `δ_s = α_s/2` is the choice making the
  basis self-dual (Elias–Williamson, Soergel calculus, Remark 3.10).
- **Frobenius extension.** The pairing `(f, g) ↦ ∂_s(fg)` is a nondegenerate `R^s`-bilinear form
  `R × R → R^s` of degree `−2`, with dual bases `{1, δ_s}` and `{α_s − δ_s, 1}`: `∂_s(α_s − δ_s) =
  1`,
  `∂_s(δ_s(α_s − δ_s)) = 0` because `δ_s(α_s − δ_s) = −δ_s · s(δ_s)` is `s`-invariant, `∂_s(1) = 0`
  and `∂_s(δ_s) = 1`. Hence `R ≅ Hom_{R^s}(R, R^s)` as graded `(R, R^s)`-bimodules up to the shift
  by
  `2`, and `R ⊗_{R^s} R` is free of rank two as a left and as a right `R`-module.
- **Braid relations of Demazure operators.** For a realization satisfying the Abe condition and
  Demazure surjectivity, and `m = m_st` finite: if `m` is even, the alternating products of `∂_s`
  and `∂_t` of length `m` agree; if `m` is odd, `∂_s∂_t⋯∂_s = −[m − 1]_s · ∂_t∂_s⋯∂_t` with `m`
  factors on each side, where `−[m − 1]_s` is a unit with inverse `−[m − 1]_t` (since
  `[m − 1]_s[m − 1]_t = 1 + [m]_s[m − 2]_t` and `[m]_s = 0`), so they agree when the realization
  is odd-balanced (Elias, *The two-color Soergel calculus*, Claim 3.25 and Remark 3.26 for the
  balanced case, Claim A.7 in general, where the scalar is `λ⁻¹ = [m − 1]_x` with `x = −a_st` and
  the proof is a sketch; Elias–Williamson, Soergel calculus,
  Remark 3.12). Prove it in full, by writing both sides as sums of `w(f)/π` over
  products `π` of `m` roots, using the root formulas of §0.1. For a balanced realization `∂_w` is
  then defined for `w ∈ W`, with `∂_x ∂_y = ∂_{xy}` when lengths add and `0` otherwise.

*Needs:* §§0.1–0.3; Tau Ceti `SymmetricAlgebra.dividedDifference`,
`SymmetricAlgebra.dividedDifference_mul`, `SymmetricAlgebra.dividedDifference_sq_zero`,
`SymmetricAlgebra.dividedDifference_mul_of_map_eq`,
`SymmetricAlgebra.dividedDifference_mem_homogeneousSubmodule`, `SymmetricAlgebra.isLeftRegular_ι`;
KLRAlgebras §0.1 (the `gl_n` case, on `MvPolynomial (Fin n) k`; prove that the identification
`Sym_k(k^n) ≅ MvPolynomial (Fin n) k` carries `∂_i` here to the operator there); Mathlib
`IsLeftRegular`, `Polynomial.X`, `SymmetricAlgebra`, `MvPolynomial`.

**Checks.**

- `gl_2` over `ℤ`: `∂₁(x₁) = 1`, `∂₁(x₁²) = x₁ + x₂`, `∂₁(x₁x₂) = 0`; `δ₁ = x₁` and
  `x₁² = (x₁ + x₂)x₁ − x₁x₂` is the decomposition `g δ + h` with `g = x₁ + x₂`, `h = −x₁x₂`.
- `A₁` over `𝔽₂` with `X = 𝔽₂ x`, `α_s = x` and `α_s^∨(x) = 2 = 0`: it is a realization with
  `s = id`, `α_s` is regular, `∂_s = 0` and `R^s = R`, so no `δ_s` with `∂_s(δ_s) = 1` exists and
  `R` is not free of rank two over `R^s`. Demazure surjectivity fails, as `α_s^∨ = 0`.
- `gl_3` over `ℤ` (`a_st = a_ts = −1`, `m = 3`, so `−[2]_s = 1`): `∂₁(x₁²x₂) = x₁x₂`,
  `∂₂(x₁x₂) = x₁`, `∂₁(x₁) = 1`, and `∂₂(x₁²x₂) = x₁²`, `∂₁(x₁²) = x₁ + x₂`, `∂₂(x₁ + x₂) = 1`;
  so `∂₁∂₂∂₁` and `∂₂∂₁∂₂` both send `x₁²x₂` to `1`, in agreement with KLRAlgebras §0.1, whereas
  the scalar `[2]_s = −1` would give `−1`. For the realization with `a_st = a_ts = 1` the scalar
  `−[2]_s` is `−1`, and the two operators differ by a sign.

### 0.5 Two-colored Temperley–Lieb algebras and Jones–Wenzl projectors

For a commutative ring `k` with elements `[2]_s, [2]_t` and `n ≥ 0`, the *two-colored
Temperley–Lieb algebra* `2TL_k(ₛn)` is the `k`-algebra with generators `e₁, …, e_{n−1}` and
relations `e_i² = −[2]_s e_i` for `i` odd, `e_i² = −[2]_t e_i` for `i` even, `e_i e_j = e_j e_i`
for `|i − j| > 1` and `e_i e_{i±1} e_i = e_i`; `2TL_k(ₜn)` swaps the parities (Hazi §1, relations
(1)–(4); Elias, *The two-color Soergel calculus*, §4). Define it as `TwoColoredTemperleyLieb`
(Suggested.lean), a quotient of Mathlib's `FreeAlgebra` by `RingQuot`, as Tau Ceti does for the
one-colored algebra.

- **Basis.** The monomials in reduced form are a `k`-basis, as for the one-colored algebra (Hazi
  §1, "by a standard argument"); prove it through the diagram description: two-colored
  Temperley–Lieb diagrams are Temperley–Lieb diagrams with the regions colored alternately, the
  leftmost region colored `s`, modulo isotopy, where a `t`-colored disk inside an `s`-colored region
  evaluates to `−[2]_s` and an `s`-colored disk inside a `t`-colored region to `−[2]_t` (Hazi §1).
- **Specialization.** For `[2]_s = [2]_t = x`, `2TL_k(ₛn)` is Tau Ceti's
  `TauCeti.TemperleyLieb k (−x) n`, by an algebra isomorphism sending `e_i` to `e_i`.
- **Two-colored Jones–Wenzl projectors.** A *two-colored Jones–Wenzl projector* is a nonzero
  idempotent of `2TL_k(ₛn)` killed by every `e_i` (on the left, equivalently on the right) whose
  coefficient on `1` is `1`; it is unique if it exists (Hazi §1). *Existence* (Hazi Theorem A):
  `JW_k(ₛn)` exists if and only if `[n choose j]_s` is a unit of `k` for every `0 ≤ j ≤ n`.
  *Rotatability* (Hazi §1): if both `JW_k(ₛn)` and `JW_k(ₜn)` exist, `JW_k(ₛn)` is rotatable when
  its rotations by one strand are scalar multiples of `JW_k(ₜn)`. *Existence and rotatability*
  (Hazi Theorem B): both projectors exist and are rotatable if and only if
  `[n+1 choose j]_s = [n+1 choose j]_t = 0` for `1 ≤ j ≤ n`. In particular, for an Abe realization
  and `m = m_st` finite, `JW_k(ₛ(m−1))` and `JW_k(ₜ(m−1))` exist and are rotatable, with
  `[2]_s = a_st`, `[2]_t = a_ts`; this is what the relations of §2.1 need.
- At `[2]_s = [2]_t`, the one-colored projector is Tau Ceti's `TauCeti.TemperleyLieb.jonesWenzl`,
  and Theorem A recovers `TauCeti.TemperleyLieb.existsUnique_jonesWenzl` under its hypotheses
  (Hazi's condition is weaker than invertibility of `[1], …, [n]`, as his example shows).

*Needs:* §0.1 (two-colored quantum numbers); TemperleyLieb Layer 2 (diagrams) and Layer 6
(one-colored projectors); Tau Ceti `TauCeti.TemperleyLieb`, `TauCeti.TemperleyLieb.jonesWenzl`,
`TauCeti.TemperleyLieb.existsUnique_jonesWenzl`; Mathlib `FreeAlgebra`, `RingQuot`.

**Checks.**

- `n = 2`: `JW(ₛ2) = 1 + [2]_s⁻¹ e₁`, which exists if and only if `[2]_s` is a unit, matching
  Theorem A since `[2 choose 1]_s = [2]_s`. Indeed `e₁(1 + [2]_s⁻¹ e₁) = e₁ − e₁ = 0`.
- `n = 2` and Theorem B: both projectors exist and rotate if and only if `[3 choose 1]_s = [3]_s`
  and `[3 choose 2]_s = [3]_s` vanish, with the same for `t`, i.e. `[2]_s[2]_t = 1`. Then
  `[2]_s` is a unit; this is the Abe condition for `m_st = 3`.

## Layer 1: the Hecke algebra and Soergel bimodules (SB1)

### 1.1 The Hecke algebra and the Kazhdan–Lusztig basis

Work in Tau Ceti's `CoxeterMatrix.HeckeAlgebra M (v⁻¹ − v)` over `𝒜 = LaurentPolynomial ℤ`
(Conventions 5), with standard basis `H_x` (`CoxeterMatrix.HeckeAlgebra.basisTw`). Prove:

- the quadratic relation `(H_s − v⁻¹)(H_s + v) = 0`, which is Tau Ceti's
  `CoxeterMatrix.HeckeAlgebra.T_sub_algebraMap_mul_T_add_algebraMap_eq_zero` at the unit `v⁻¹`
  (whose parameter `v⁻¹ − (v⁻¹)⁻¹` is `v⁻¹ − v`), and `H_s⁻¹ = H_s + v − v⁻¹`;
- the **bar involution**: the unique ring involution of `H` that is `v ↦ v⁻¹` on `𝒜` and sends
  `H_s` to `H_s⁻¹`; then `H̄_x = (H_{x⁻¹})⁻¹`. Build it with `CoxeterMatrix.HeckeAlgebra.lift`
  composed with the semilinear base change along `v ↦ v⁻¹`. The two properties determine it;
  `IsBarInvolution` (Suggested.lean) is this characterization, with the parameter `v⁻¹ − v`
  written `heckeParam`;
- the **comparison with KazhdanLusztigCombinatorics**: the ring automorphism `ι : v ↦ v⁻¹` of `𝒜`
  induces a `ι`-semilinear ring isomorphism from `CoxeterMatrix.HeckeAlgebra M (v − v⁻¹)` (the
  normalization of KazhdanLusztigCombinatorics §1.2, through Tau Ceti's
  `CoxeterMatrix.HeckeAlgebra.regularRep` onto the algebra generated by
  `CoxeterSystem.heckeLeftMul`)
  to `H`, with `T s ↦ H_s`; it intertwines the two bar involutions;
- the **comparison with SpringerResolutionAndCharacteristicCycles** for a finite Weyl group: the
  `ι`-semilinear ring isomorphism from the equal-parameter Hecke algebra of
  SpringerResolutionAndCharacteristicCycles §11.3 (generators with `(T_s − v)(T_s + v⁻¹) = 0`)
  to `H`, `T_s ↦ H_s`, carries its Kazhdan–Lusztig basis element
  `C′_x = Σ_{y ≤ x} v^{ℓ(y)−ℓ(x)} P_{y,x}(v²) T_y` (`T_y` the product of its generators along a
  reduced expression; KazhdanLusztigCombinatorics §1.3) to `b_x` below; for example
  `C′_s = T_s + v⁻¹ ↦ H_s + v = b_s`;
- the **Kazhdan–Lusztig basis** (Elias–Williamson, Soergel calculus, Theorem 2.3): for each `x`
  there is a unique `b_x ∈ H` with `b̄_x = b_x` and `b_x ∈ H_x + Σ_{y ≠ x} v ℤ[v] H_y`; it is
  `b_x = Σ_{y ≤ x} v^{ℓ(x)−ℓ(y)} P_{y,x}(v^{−2}) H_y` with `P` the polynomials of
  KazhdanLusztigCombinatorics §1.3, and `{b_x}` is an `𝒜`-basis. Define the basis by this
  formula, for finite or infinite `W` (the sum is over the finite Bruhat interval below `x`,
  KazhdanLusztigCombinatorics §1.1), and prove that it is self-dual and the unique such element.
  `IsKazhdanLusztigElement` (Suggested.lean) is the characterization;
- `b_s = H_s + v` and `b_s² = (v + v⁻¹) b_s`;
- the *standard trace* `ε(H_x) = δ_{x,e}` and the *standard form* `(h, h′) = ε(a(h) h′)`, where `a`
  is the `𝒜`-linear anti-involution with `a(H_x) = H_{x⁻¹}` (Tau Ceti's
  `CoxeterMatrix.HeckeAlgebra.reverse`, by `CoxeterMatrix.HeckeAlgebra.reverse_Tw`). Prove that it
  is `𝒜`-bilinear, `(H_x, H_y) = δ_{x,y}`, `(h b_s, h′) = (h, h′ b_s)` and
  `(b_s h, h′) = (h, b_s h′)`, and that `(b_x, b_y) ∈ v ℤ[v]` for `x ≠ y` and
  `(b_x, b_x) ∈ 1 + v ℤ[v]` (Elias–Williamson, Hodge theory §3.2);
- the *defect formula* for Bott–Samelson elements: for an expression `x̲ = (s₁, …, s_m)`,
  `b_{x̲} = b_{s₁}⋯b_{s_m} = Σ_e v^{d(e)} H_{x̲^e}` over 01-sequences `e` with the defect `d(e)`
  (Elias–Williamson, Soergel calculus, Lemma 2.10).

*Needs:* Tau Ceti `CoxeterMatrix.HeckeAlgebra`, `CoxeterMatrix.HeckeAlgebra.T`,
`CoxeterMatrix.HeckeAlgebra.Tw`, `CoxeterMatrix.HeckeAlgebra.basisTw`,
`CoxeterMatrix.HeckeAlgebra.lift`, `CoxeterMatrix.HeckeAlgebra.regularRep`,
`CoxeterMatrix.HeckeAlgebra.reverse`; KazhdanLusztigCombinatorics §§1.1–1.3 (Bruhat intervals, the
bar involution at `c = v − v⁻¹`, the polynomials `P` and their characterization);
SpringerResolutionAndCharacteristicCycles §11.3 (finite Weyl groups, for the comparison only);
Mathlib `LaurentPolynomial`.

**Checks.**

- `b_s = H_s + v` is self-dual: `H̄_s + v⁻¹ = H_s + v − v⁻¹ + v⁻¹`.
- `b_s b_t = H_{st} + vH_s + vH_t + v²` for `s ≠ t`, which is `b_{st}`; in `S₃` (`m_st = 3`),
  `b_s b_t b_s = b_{sts} + b_s`, so `b_{sts} = H_{sts} + v(H_{st} + H_{ts}) + v²(H_s + H_t) + v³`,
  matching `P_{y, w₀} = 1` for all `y`.

### 1.2 Bott–Samelson and Soergel bimodules

Fix a realization satisfying Demazure surjectivity. All bimodules are graded `R`-bimodules on
which `k` acts centrally, objects of `TauCeti.GradedBimoduleCat k Ξ` (Conventions 4).

- `B_s = R ⊗_{R^s} R(1)`, and the *Bott–Samelson bimodule* of an expression
  `B_{x̲} = B_{s₁} ⊗_R ⋯ ⊗_R B_{s_m} = R ⊗_{R^{s₁}} R ⊗_{R^{s₂}} ⋯ ⊗_{R^{s_m}} R(m)`, with
  `B_∅ = R`. `BSBim` is the full monoidal subcategory of graded bimodules on the shifts of
  Bott–Samelson bimodules, and `SBim` the full subcategory of graded bimodules on direct summands of
  finite direct sums of shifts of Bott–Samelson bimodules (Elias–Williamson, Soergel calculus §3.4;
  Hodge theory §1.1). Both are monoidal under `⊗_R` (Tau Ceti's
  `TauCeti.GradedModuleCat.bimoduleMonoidalCategory` restricted), and `SBim` is the Karoubi
  envelope of the additive envelope of `BSBim` (prove the comparison functor is an equivalence,
  using that graded bimodule categories are idempotent complete).
- **The canonical element.** `z_s = δ_s ⊗ 1 + 1 ⊗ (α_s − δ_s) ∈ R ⊗_{R^s} R` is independent of
  the choice of `δ_s` and commutes with `R`, so `1 ↦ z_s` is a bimodule map `R(−1) → B_s`; together
  with multiplication `B_s → R(1)` these are the differentials of the Rouquier complexes (§3.2).
  When `2` is a unit, `2 z_s = α_s ⊗ 1 + 1 ⊗ α_s`.
- **The one-color decomposition.** `B_s ⊗_R B_s ≅ B_s(1) ⊕ B_s(−1)`, by explicit maps built from
  the Frobenius structure of §0.4 (the multiplication, the element `z_s`, and the trace `∂_s`
  applied in the middle factor), over every `k` with Demazure surjectivity
  (Elias–Williamson, Soergel calculus §3.4 and the one-color relations of §5).
- **Freeness.** Every Bott–Samelson bimodule is graded free of finite rank as a left and as a right
  `R`-module, with rank `2^m` before shifts.
- For `w ∈ W`, the *standard bimodule* `R_w` is `R` with right action twisted by `w`:
  `r · m · r′ = r m w(r′)` (Soergel §5; Elias–Williamson, Soergel calculus §3.4). For a reflection
  faithful realization over a field, `Hom(R_x, R_y) = 0` for `x ≠ y` and `End(R_x) = R`.

*Needs:* §0.4; Tau Ceti `TauCeti.GradedBimoduleCat`, `TauCeti.GradedModuleCat.bimoduleTensor`,
`TauCeti.GradedModuleCat.bimoduleMonoidalCategory`,
`TauCeti.GradedModuleCat.bimoduleTensorShiftIso`,
`TauCeti.InternalGrading.ofDecomposition`, `TauCeti.SymmetricAlgebra.gradedAlgebra`; Mathlib
`CategoryTheory.Idempotents.Karoubi`, `CategoryTheory.Mat_`, `ObjectProperty.FullSubcategory`.

**Checks.**

- `gl_2` over `ℤ`: `B_s = ℤ[x₁, x₂] ⊗_{ℤ[e₁, e₂]} ℤ[x₁, x₂](1)` has left `R`-basis `1 ⊗ 1` (degree
  `−1`) and `1 ⊗ x₁` (degree `1`), so `grk B_s = v + v⁻¹` over `R`.
- `B_s ⊗ B_s` has left rank `4`, and `B_s(1) ⊕ B_s(−1)` has graded left rank
  `v(v + v⁻¹) + v⁻¹(v + v⁻¹) = v² + 2 + v⁻²`, the graded rank of `B_s ⊗_R B_s`.

### 1.3 Standard filtrations and the character

For a reflection faithful realization over an infinite field `k` of characteristic `≠ 2`
(Soergel's hypotheses, Soergel §§1, 5):

- **Support filtration.** A Soergel bimodule `B` is a module over `R ⊗_k R`, i.e. a coherent sheaf
  on `X* × X*`, supported on the union of the graphs `Gr(x)` of `x ∈ W`. For `A ⊂ W` let `Γ_A B` be
  the sections supported on `∪_{x ∈ A} Gr(x)`. For Bruhat-closed downward sets the subquotients
  `Γ_{≤x}B / Γ_{<x}B` are direct sums of shifts of `R_x` (Soergel, Proposition 5.7 and
  Proposition 5.9; Elias–Williamson, Soergel calculus §3.4).
- **Character.** With `Δ_x = R_x(−ℓ(x))` and `∇_x = R_x(ℓ(x))`, a bimodule has a
  `Δ`-filtration (`∇`-filtration) if it is supported on finitely many graphs and
  `Γ_{≥x}B / Γ_{>x}B ≅ Δ_x^{⊕ h^Δ_x(B)}` (`Γ_{≤x}B / Γ_{<x}B ≅ ∇_x^{⊕ h^∇_x(B)}`) with
  `h_x ∈ ℤ_{≥0}[v^{±1}]`; then `ch_Δ(B) = Σ_x h^Δ_x(B) H_x` and `ch_∇(B) = Σ_x h̄^∇_x(B) H_x`
  (Elias–Williamson, Hodge theory §3.3). Soergel bimodules have both filtrations (Soergel,
  Propositions 5.7 and 5.9) and `ch_Δ B = \overline{ch_∇ B}` (Soergel, Bemerkung 6.16); set
  `ch(B) = ch_Δ(B)`. Prove `ch(B ⊗_R B′) = ch(B) ch(B′)`, `ch(B(1)) = v ch(B)`, `ch(B_s) = b_s`
  and `ch(B_{x̲}) = b_{x̲}`, and that `ch` is additive on direct sums, so it induces an
  `𝒜`-linear map from the split Grothendieck group (Soergel, Theorem 5.3, where it is the inverse
  of the categorification map; Elias–Williamson, Hodge theory §3.3).

*Needs:* §§1.1–1.2; Mathlib `Module.support`, `Submodule`, `IsLocalization` (supports through
localization at the graphs); Tau Ceti `CoxeterSystem.BruhatLE`.

**Check.** For `B_s` (any realization in §1.3's setting) the element `δ_s ⊗ 1 − 1 ⊗ δ_s` of
degree `1` satisfies `r(δ_s ⊗ 1 − 1 ⊗ δ_s) = (δ_s ⊗ 1 − 1 ⊗ δ_s)s(r)` for `r = δ_s` (expand with
`δ_s s(δ_s) ∈ R^s` and `2δ_s − α_s ∈ R^s`) and for `r ∈ R^s`, so it is supported on `Gr(s)` and
generates `Γ_{≥s}B_s ≅ R_s(−1) = Δ_s`; the quotient is `R(1) = Δ_e^{⊕ v}` through multiplication.
So `ch(B_s) = H_s + v = b_s`.

### 1.4 Soergel's theorems

Under the hypotheses of §1.3 (a reflection faithful realization over an infinite field of
characteristic `≠ 2`):

- **Hom formula** (Soergel, Theorem 5.15; Elias–Williamson, Hodge theory Theorem 3.6). If `B` has a
  `Δ`-filtration and `B′ ∈ SBim`, or `B ∈ SBim` and `B′` has a `∇`-filtration, then
  `Hom^•(B, B′) = ⊕_i Hom(B, B′(i))` is a graded free right `R`-module with
  `grk Hom^•(B, B′) = \overline{(ch_Δ B, ch_∇ B′)}`. In particular, for `B, B′ ∈ SBim`,
  `grk Hom^•(B, B′) = \overline{(ch B, \overline{ch B′})}`.
- **Classification** (Soergel, Satz 6.14 (i), (ii); Elias–Williamson, Soergel calculus, Theorem
  3.14). For every `w ∈ W` there is, up to isomorphism, a unique indecomposable `B_w ∈ SBim` that
  is a direct summand of `B_{w̲}` for every reduced expression `w̲` of `w` and of no Bott–Samelson
  bimodule of a shorter expression; it is characterized as the indecomposable summand of `B_{w̲}`
  in whose `Δ`-filtration a shift of `R_w` occurs. Every indecomposable Soergel bimodule is
  isomorphic to a unique `B_w(i)`. Each `B_w` is self-dual: `𝔻B_w ≅ B_w` as graded bimodules
  (Soergel, Satz 6.14 (iii)). Here `𝔻B = Hom^•_{-R}(B, R)` is the graded module of homomorphisms
  of right `R`-modules, with `(r f)(b) = f(r b)` and `(f r)(b) = f(b r)`, so that each action stays
  on its side and `𝔻(B(1)) = (𝔻B)(−1)` (Soergel's `D`, defined in the proof of his
  Proposition 5.9). It is not the rigid dual of `SBim`: exchanging the two actions on `𝔻B` gives
  the right dual `Bᘁ` (Mathlib `CategoryTheory.HasRightDual`, with evaluation `f ⊗ b ↦ f(b)`).
- **Categorification** (Soergel, Theorem 1.10 and Theorem 5.3; Elias–Williamson, Soergel calculus,
  Theorem 3.15; Hodge theory Theorem 3.5). There is a unique `𝒜`-algebra isomorphism
  `ε : H → [SBim]` with `ε(b_s) = [B_s]`, where `[SBim]` is the split Grothendieck ring
  (Tau Ceti's `TauCeti.SplitK0`, an `𝒜`-algebra through `[B(1)] = v[B]`), and `ch ∘ ε = id`.
  Moreover `ch(B_w) = b_w + Σ_{y < w} h_y b_y` with self-dual `h_y ∈ 𝒜` (Soergel, Bemerkung 6.16,
  by induction on the Bruhat order from the self-dual Bott–Samelson bimodules). Nothing is claimed
  here about the signs of the coefficients of the `h_y`, on which Soergel's argument gives no
  information; `h_y = 0` for the realizations of §§4.2 and 4.5, and the nonnegativity of these
  coefficients for the realizations of Layer 5 is §5.1.
- **Soergel's conjecture** is the statement `ch(B_w) = b_w` (Soergel, Vermutung 1.13;
  Elias–Williamson, Soergel calculus, Conjecture 3.16); it is proved in Layer 4 for
  Elias–Williamson's real realization. In characteristic `p` it fails in general (Elias–Williamson,
  Soergel calculus, Remark 3.17), and the classes `ch(B_w)` are the `p`-canonical basis of
  Layer 5.

*Needs:* §§1.1–1.3; TwoKacMoodyAlgebras §0.5 (split Grothendieck groups of graded additive
categories, one-object case); Tau Ceti `TauCeti.SplitK0`, `TauCeti.LaurentK0`,
`TauCeti.exists_equiv_iso_of_iso_biproduct` (Krull–Schmidt, applied degreewise as in
TwoKacMoodyAlgebras §0.4).

**Checks.**

- For `W = ⟨s⟩` of order `2`: `SBim` has indecomposables `R(i)` and `B_s(i)`, and
  `[B_s][B_s] = (v + v⁻¹)[B_s]` matches `b_s² = (v + v⁻¹)b_s`.
- Hom formula for `B = B′ = B_s`: `grk Hom^•(B_s, B_s) = \overline{(b_s, \overline{b_s})}`; with
  `\overline{b_s} = b_s`, `(b_s, b_s) = (H_s, H_s) + v² (H_e, H_e) = 1 + v²`, so
  `grk = 1 + v⁻²`: `End^•(B_s)` is free over `R` on the identity (degree `0`) and an endomorphism of
  degree `2`, as it is (Elias–Khovanov, Proposition 2.11 in type `A`).
- `𝔻` is not the rigid dual. `𝔻R_x ≅ R_x` (Soergel, proof of Proposition 5.9), whereas
  `R_x ⊗_R R_y ≅ R_{xy}` by `m ⊗ n ↦ m x(n)`, so `R_x` is invertible with rigid dual `R_{x⁻¹}`,
  and the two differ when `x ≠ x⁻¹` (§1.2). For `s ≠ t` with `m_st ≠ 2`, `𝔻` fixes
  `B_s ⊗_R B_t` (it fixes `R` and commutes with `B_s ⊗_R −`, Soergel, proof of Proposition 5.9),
  while exchanging the actions turns it into `B_t ⊗_R B_s`, whose character `b_t b_s` is not
  `b_s b_t` (§1.3).

## Layer 2: the diagrammatic Hecke category (SB2)

Throughout this layer the realization satisfies Demazure surjectivity and the Abe condition, `k`
is an integral domain unless the base-change clause says otherwise, and `W` has no parabolic
subgroup of type `H₃` (no `s, t, u` with `m_st = 5`, `m_tu = 3`, `m_su = 2` up to permutation).

### 2.1 Generators and relations

Define the `ℤ`-graded strict `k`-linear monoidal category `𝒟` (Elias–Williamson, Soergel
calculus, Definition 5.2) as the one-object case of a graded presented linear 2-category
(TwoKacMoodyAlgebras §§0.2–0.3): objects are expressions `x̲` (tensor product concatenation);
generating morphisms are

- for `f ∈ R` homogeneous, the *box* `f : ∅ → ∅` of degree `deg f`;
- for each `s`, the *dots* `s → ∅` and `∅ → s` of degree `1`, and the *trivalent vertices*
  `s → ss` and `ss → s` of degree `−1`;
- for each `s ≠ t` with `m_st` finite, the `2m_st`-valent vertex from the alternating expression
  `sts⋯` of length `m_st` to `tst⋯`, of degree `0`;

with the relations of Elias–Williamson, Soergel calculus §5.2: the polynomial relations
(boxes multiply as in `R`, and the barbell is `α_s`), the one-color relations (Frobenius
associativity and unit, the needle relation, and the polynomial forcing relation
`f · id_s = id_s · s(f) + ∂_s(f) · (broken line)`), the two-color relations (cyclicity of the
`2m_st`-valent vertex, the two-color associativity, and the *Jones–Wenzl relation* expressing a dot
on the `2m_st`-valent vertex through the two-colored Jones–Wenzl projector `JW(ₛ(m_st − 1))` of
§0.5, whose existence and rotatability are Hazi Theorem B), and the three-color *Zamolodchikov
relations* for finite rank-three parabolics of types `A₁ × I₂(m)`, `A₃`, `B₃`. The relation for
`H₃` is not known in closed form (Elias–Williamson, Soergel calculus, Remark 5.3; Hazi Remark 5.3),
which is why `H₃` parabolics are excluded.

- **Well-definedness** (Hazi Corollary C). Without `H₃` parabolics, the relations are consistent
  in the sense of Elias–Williamson exactly for Abe realizations. State the presentation for any
  realization satisfying the Abe condition and record Corollary C as the reason for the hypothesis.
- **Base change.** For `k → k′`, `𝒟_{k′}` is the base change of `𝒟_k`: the morphism spaces of a
  presented linear category are quotients of free modules by the relations, and `k′ ⊗_k −` is right
  exact, so `Hom_{𝒟_{k′}} = k′ ⊗_k Hom_{𝒟_k}`. Prove it from the universal property of
  TwoKacMoodyAlgebras §0.3.
- **Grading.** All relations are homogeneous, so `𝒟` is graded; its degree-zero category with
  formal shifts is the one used for Grothendieck groups (TwoKacMoodyAlgebras §0.4).

*Needs:* §§0.3–0.5; TwoKacMoodyAlgebras §§0.2–0.4 (one-object case); Tau Ceti
`TauCeti.TemperleyLieb.jonesWenzl`.

**Checks.**

- The composite `s → ss → s` of the split and the merge is `0` (a consequence of the needle
  relation); under the functor `ℱ` of §2.2 it is `f ⊗ g ↦ f ∂_s(1) ⊗ g = 0`. The barbell
  `∅ → s → ∅` equals the box `α_s`, of degree `2`.
- Degrees: the `2m_st`-valent vertex has degree `0`, so `End(sts⋯)` in degree `0` contains the
  idempotent onto `B_{w₀}` in the dihedral case, consistent with Soergel's classification.

### 2.2 The functor to Bott–Samelson bimodules

Let `Q` be the fraction field of `R` (a domain, since `k` is one), on which `W` acts.

- **The localization functor** (Elias–Williamson, *Localized calculus for the Hecke category*,
  Theorem 1.6). Let `Ω_Q W` be the monoidal category with an object `[x]` for each `x ∈ W`,
  `[x] ⊗ [y] = [xy]`, `End([x]) = Q`, no morphisms between distinct objects, and
  `f ⊗ g = f · x(g)` for `f ∈ End([x])`, `g ∈ End([y])`. Construct the monoidal functor `Λ` from `𝒟`
  to the additive envelope of `Ω_Q W` with `Λ(s) = [e] ⊕ [s]`, so that `Λ(x̲)` is the sum of the
  `[x̲^e]` over the 01-sequences `e`, and with the images of the generators given in Localized
  calculus §2 (the `2m_st`-valent vertex in §2.5 and Lemma 2.11 there for a balanced realization,
  and in §7.3 there for an odd-unbalanced one, where the two products of `m_st` roots that the
  balanced formulas identify differ by a unit), and prove that the images satisfy every relation
  of §2.1.
- **The functor `ℱ`.** Define the `k`-linear graded monoidal functor `ℱ : 𝒟 → BSBim` sending `x̲`
  to `B_{x̲}`, the box `f` to multiplication by `f`, the dots to the multiplication `B_s → R(1)` and
  to `1 ↦ z_s`, the trivalent vertices to `1 ⊗ g ⊗ 1 ↦ ∂_s(g)` type maps and
  `f ⊗ g ↦ f ⊗ 1 ⊗ g`, and the `2m_st`-valent vertex to the degree-zero bimodule map
  `B_{sts⋯} → B_{tst⋯}` sending `1 ⊗ 1 ⊗ ⋯ ⊗ 1` to `1 ⊗ 1 ⊗ ⋯ ⊗ 1` whose base change to `Q` is
  `Λ` of the vertex. That this map of localizations preserves the Bott–Samelson bimodules, over an
  integral domain with Demazure surjectivity and the Abe condition, is Abe, *A homomorphism between
  Bott–Samelson bimodules*, Theorem 3.9 (Theorem 1.2 in its introduction), stated for
  `S = {s, t}`: apply it to the restriction of the realization to `s` and `t`. Prove that `ℱ` is
  well defined, i.e. that the images satisfy every relation of §2.1, for any realization satisfying
  the hypotheses of the layer, as in Abe's Lemma 3.14: under the decomposition of `B_{x̲} ⊗_R Q`
  into the standard bimodules `Q_{x̲^e}` (Abe §3.4), `ℱ` followed by base change to `Q` is `Λ`
  followed by `[x] ↦ Q_x`, and base change to `Q` is faithful on Bott–Samelson bimodules, which
  are free right `R`-modules (§1.2). Abe states the lemma for finite `S`; each relation involves at
  most three colors, so the parabolic subgroups they generate suffice.

Elias, *The two-color Soergel calculus*, builds an image of the vertex from the Frobenius extension
`R^{s,t} ⊂ R` with trace `∂_s∂_t⋯` (`m_st` factors), which his Proposition 3.27 provides under
Demazure surjectivity, local non-degeneracy and lesser invertibility; Demazure surjectivity alone
does not provide it (Checks). Elias–Williamson, Soergel calculus, Definition 5.12 and Claim 5.13,
take that image under Demazure surjectivity alone; Localized calculus §5 and §5.3 correct this.

*Needs:* §§1.2, 2.1; TwoKacMoodyAlgebras §0.3 (universal property); Mathlib `FractionRing`,
`CategoryTheory.Mat_`.

**Checks.**

- The barbell maps to multiplication by `α_s` on `R`: the composite `R(−1) → B_s → R(1)`,
  `1 ↦ z_s ↦ δ_s + α_s − δ_s = α_s`.
- The Cartan realization of `A₂` on the root lattice (§0.2 with `P = ℤα_s ⊕ ℤα_t` and `Y` the
  coweight lattice), base-changed to `𝔽₃`, satisfies the hypotheses of the layer: `𝔽₃` is a
  domain, Demazure surjectivity holds by the criterion of §0.3 (`α_s` is `1` on the fundamental
  coweight of `s`, and `(−α_t)(h_s) = 1`), and the Abe condition is `[3]_s = a_st a_ts − 1 = 0`.
  Over `ℤ`, `∂_s∂_t∂_s` takes the values `−6, 3, 3, −6` on `α_t³, α_sα_t², α_s²α_t, α_s³` (compute
  in `ℤ[x₁, x₂, x₃]` with `α_s = x₁ − x₂`, `α_t = x₂ − x₃`). Over `𝔽₃` it therefore vanishes on `R`
  in degree `6`, its image misses `1 ∈ R^{s,t}`, and it is not a Frobenius trace (local
  non-degeneracy fails: `4 − a_st a_ts = 3 = 0`). Elias's construction does not apply here, while
  Abe's map exists.

### 2.3 Double leaves

For expressions `x̲, y̲`, choose for each `w ∈ W` a reduced expression and, for each subexpression
`e` of `x̲` expressing `w`, a *light leaf* `LL_{x̲,e} : x̲ → w̲` built inductively from dots,
trivalent vertices and rex moves (braid moves realized by `2m_st`-valent vertices), and let the
*double leaves* be the composites `\overline{LL_{y̲,f}} ∘ LL_{x̲,e}` over pairs `e, f` expressing
the same `w` (Elias–Williamson, Soergel calculus §6, after Libedinsky's light leaves).

- **Basis theorem** (Elias–Williamson, Soergel calculus, Theorem 6.11 and Corollary 6.13;
  Elias–Williamson, Localized calculus, §5.2). The double leaves form a basis of `Hom_𝒟(x̲, y̲)` as
  a free graded right (equivalently left) `R`-module, for any choices made. Route: they span by the
  diagrammatic argument of Soergel calculus §7, which uses Demazure surjectivity; they are linearly
  independent because their images under the localization functor `Λ` of §2.2 are upper
  triangular with invertible diagonal entries, products of roots (Soergel calculus, Propositions
  6.6 and 6.9). Soergel calculus argues this in the localized category of its §5.4, whose
  justification at this generality is incomplete (Localized calculus, §1 and §5); `Λ` replaces it.
  By the base-change clause of §2.1, the same holds over every `k′` receiving a map from such a `k`.
- **Graded rank.** Consequently, in the grading of Conventions 4 and with the form of §1.1,
  `grk Hom_𝒟(x̲, y̲) = \overline{(b_{x̲}, \overline{b_{y̲}})}`, the expression of the Hom formula
  of §1.4. Elias–Williamson state it with their standard pairing `ε(b ω(a))` of Soergel calculus
  §2 and their graded rank convention; prove the translation, using that both sides are
  determined by the self-biadjointness of `b_s` and their values on pairs `(1, b_{x̲})`
  (Elias–Williamson, Soergel calculus, Remark 2.13).
- **Cellularity** (Elias–Williamson, Soergel calculus, Proposition 6.22). `𝒟` is an
  object-adapted cellular category with cellular basis the double leaves and anti-involution the
  vertical flip `ι`.
- **Faithfulness of `ℱ`.** For reflection faithful realizations over an infinite field of
  characteristic `≠ 2`, `ℱ` is faithful, and full onto `BSBim` (Elias–Williamson, Soergel calculus,
  proof of Theorem 6.28 and Remark 6.29, using the Hom formula of §1.4).

*Needs:* §§2.1–2.2, §1.1 (the defect formula), §§1.3–1.4 (for faithfulness); TemperleyLieb §5.1
(cellular algebras, extended to
object-adapted cellular categories here).

**Check.** `Hom(s, s)`: subexpressions of `(s)` expressing `s` (one, `e = 1`) and expressing `e`
(one, `e = 0`), giving the identity (degree `0`) and the dot-dot composite (degree `2`): rank
`1 + v⁻²` in the grading of §1.4, matching `End^•(B_s)` there.

### 2.4 The Karoubi envelope and the categorification

Let `Kar(𝒟)` be the Karoubi envelope of the additive envelope of the category of formal shifts of
`𝒟` with degree-zero morphisms (TwoKacMoodyAlgebras §0.4, one-object case), monoidal by Tau Ceti's
`CategoryTheory.Mat_.instMonoidalCategory` and
`CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`.

- **Krull–Schmidt over complete local rings** (Elias–Williamson, Soergel calculus, Lemma 6.24). If
  `k` is a complete local ring (with the base-change clause of §2.1 supplying the double leaves
  basis), `Kar(𝒟)` is Krull–Schmidt: every object is a finite direct sum of objects with local
  endomorphism rings, uniquely up to isomorphism and permutation. Route: degree-zero endomorphism
  algebras of objects of `𝒟` are finite `k`-modules (§2.3, since `R` is concentrated in
  nonnegative degrees and `R_0 = k`), hence semiperfect over a complete local ring, and idempotents
  lift. TwoKacMoodyAlgebras §0.4 has the field case; prove this generalization beside it.
- **Indecomposables** (Elias–Williamson, Soergel calculus, Theorem 6.25). Over a complete local
  ring, for each `w ∈ W` there is a unique indecomposable summand `B_w` of `B_{w̲}` (any reduced
  expression) that is not a summand of any `B_{y̲}(i)` with `y̲` a reduced expression of some
  `y < w` in the Bruhat order; `{B_w(i)}` is a complete
  irredundant set of indecomposables, and `B_w` is independent of the reduced expression up to
  isomorphism.
- **Diagrammatic character** (Elias–Williamson, Soergel calculus, §6.5 and Definition 6.23). Let
  `k` be a local ring, and let `𝒟^{≥w}` be the quotient of `𝒟` by the ideal of morphisms factoring
  through objects `B_{y̲}` with `y` not `≥ w` in the Bruhat order. For an object `B` of `Kar(𝒟)`,
  `Hom_{Kar(𝒟^{≥w})}(B, B_{w̲})` is a summand of a free graded `R`-module of finite rank, hence
  graded free by graded Nakayama, and `ch(B) = Σ_w ḡ_w(B) · H_w ∈ H`, where `ḡ_w(B)` is
  `grk Hom_{Kar(𝒟^{≥w})}(B, B_{w̲})` (Conventions 4) with `v` replaced by `v⁻¹`: a morphism of
  degree `i` out of `B` contributes `v^i`. Prove that `ch` is a homomorphism of `𝒜`-modules with
  `ch(B(1)) = v · ch(B)`, and that `ch(B_{x̲}) = b_{s_1} ⋯ b_{s_n}` for `x̲ = (s_1, …, s_n)`, so
  that `ch(B_{x̲} ⊗ B_{y̲}) = ch(B_{x̲}) · ch(B_{y̲})`. Checks: `ch(R(1)) = v`, since
  `Hom(R(1), R)` is free on a generator of degree `1`; and `ch(B_s) = H_s + v = b_s`, the identity
  of `B_s` contributing `H_s` and the dot `B_s → R`, of degree `1` (§3.4), contributing `v` at
  `w = e`.
- **Categorification** (Elias–Williamson, Soergel calculus, Corollaries 6.26 and 6.27). Over a
  complete local ring, `b_s ↦ [B_s]` defines an `𝒜`-algebra homomorphism `H → [Kar(𝒟)]`, and
  `ch : [Kar(𝒟)] → H` is an isomorphism of `𝒜`-algebras inverse to it.
- **Local intersection forms** (Jensen–Williamson, Definition 3.3 and Lemma 3.4, for a field `k`).
  For an expression `w̲` and `x ∈ W`, the local intersection form of `w̲` at `x` is the pairing
  `(f, g) ↦ g ∘ f` between the light leaves `x → w̲` and `w̲ → x` modulo morphisms factoring through
  `y < x` and modulo positive-degree polynomials, with values in `End(x) = k`; the multiplicity of
  `B_x(i)` in `B_{w̲}` is the graded rank of this form. Its Gram matrix is the base change of the
  one over any subring over which the realization is defined (§2.1).

*Needs:* §§2.1–2.3; TwoKacMoodyAlgebras §§0.4–0.5; Tau Ceti
`CategoryTheory.Mat_.instMonoidalCategory`,
`CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`,
`TauCeti.SplitK0`, `TauCeti.exists_equiv_iso_of_iso_biproduct`; Mathlib `IsAdicComplete`,
`IsLocalRing`, `CategoryTheory.Idempotents.Karoubi`.

**Checks.**

- For `W = ⟨s⟩` over any complete local `k`: `Kar(𝒟)` has indecomposables `B_∅(i)` and `B_s(i)`,
  since `B_s B_s ≅ B_s(1) ⊕ B_s(−1)` by the one-color relations, matching `b_s² = (v + v⁻¹)b_s`.
- For `m_st = 3` over `ℤ_p`, `B_{sts}` is the image of the idempotent in `End(sts)` built from the
  `6`-valent vertex, and `B_s B_t B_s ≅ B_{sts} ⊕ B_s`, matching §1.1's Check.

### 2.5 The equivalence with Soergel bimodules

- **Equivalence** (Elias–Williamson, Soergel calculus, Theorem 6.28). For a reflection faithful
  realization over an infinite field of characteristic `≠ 2` satisfying the hypotheses of this
  layer, `ℱ : Kar(𝒟) → SBim` is an equivalence of graded monoidal categories. Elias–Williamson
  state it for a "Soergel realization", meaning one to which Soergel's theorems apply; with the
  hypotheses of §1.3 these are Soergel's. Route: `ℱ` is essentially surjective on `BSBim`, and the
  graded ranks of Hom spaces agree on both sides (§2.3 and §1.4), so the surjection induced on Hom
  spaces is an isomorphism; idempotent completion gives the equivalence. Fullness follows
  Elias–Williamson's Remark 6.29: by adjunction it suffices that the images of the light leaves
  `x̲ → ∅` of §2.3 span `Hom^•(B_{x̲}, R)`; they are linearly independent over `R` by the
  localization argument of Elias–Williamson's Corollary 6.8, carried out for bimodules localized
  at the graphs of §1.3, and their degrees are those of a basis of the graded free module
  `Hom^•(B_{x̲}, R)` given by the Hom formula of §1.4, so they span it.
- **Type `A`** (Elias–Khovanov, Theorem 1, the main theorem). For the `gl_n` realization over an
  infinite field of characteristic `≠ 2`, Elias–Khovanov's diagrammatic category, with generators
  the boxes, dots, trivalent and `4`- and `6`-valent vertices, is equivalent to the Bott–Samelson
  category, and
  its morphism spaces are free over `R` (Elias–Khovanov, Proposition 2.11). Prove that it is the
  specialization of `𝒟` to the `gl_n` realization, and derive Theorem 1 there from the
  equivalence above.
- **Abe's category** (Hazi Corollary D). Over a Noetherian domain with Demazure surjectivity, when
  `𝒟` is well defined it is equivalent to Abe's bimodule category. Record this as outside the
  roadmap (Scope): Abe's category is not constructed here.

*Needs:* §§1.4, 2.3–2.4.

**Check.** For the `gl_2` realization over `ℚ`, `Hom^•(B_s, B_s)` has graded rank `1 + v⁻²` on both
sides: in `𝒟` from the two double leaves of §2.3's Check, and in `SBim` from §1.4's Check.

## Layer 3: Rouquier complexes and braid group actions (SB3)

### 3.1 The monoidal homotopy category

For an additive monoidal category `𝒞` whose tensor product is additive in each variable (Mathlib
`CategoryTheory.MonoidalPreadditive`), build the monoidal structure on bounded complexes and on
`K^b(𝒞)`:

- the tensor product of bounded complexes is the total complex of the termwise tensor product
  (Mathlib's `HomologicalComplex.monoidalCategory` on `CochainComplex 𝒞 ℤ`, which needs the finite
  coproducts guaranteed by boundedness); bounded complexes form a monoidal full subcategory;
- tensoring with a fixed complex preserves homotopies (Tau Ceti's
  `Homotopy.ofHom_whiskerLeft_comp_ofHomotopy` gives the naturality of tensored homotopies) and
  homotopy equivalences, so the tensor product descends to the localization
  `K^b(𝒞)`, which is monoidal with the quotient functor monoidal;
- an additive monoidal functor `Φ : 𝒞 → 𝒞′` induces a monoidal functor `K^b(𝒞) → K^b(𝒞′)`.

Apply this to `𝒞 = SBim` and `𝒞 = Kar(𝒟)`, and identify the result for `SBim` with Tau Ceti's
tensor product of complexes of graded bimodules `HomologicalComplex.mapBifunctor` with
`TauCeti.GradedModuleCat.bimoduleTensor` (the form used by `TauCeti.KhovanovSeidelRelations`).
Gaussian elimination, the tool for every homotopy equivalence below, is EquivariantGlNLinkHomology
§1.5's.

*Needs:* Mathlib `HomologicalComplex.monoidalCategory`, `HomotopyCategory`, `HomotopyEquiv`,
`CategoryTheory.MonoidalPreadditive`, `HomologicalComplex.mapBifunctor`; Tau Ceti
`Homotopy.ofHom_whiskerLeft_comp_ofHomotopy`, `TauCeti.KhovanovSeidelRelations`;
EquivariantGlNLinkHomology §1.5 (Gaussian elimination).

**Check.** The unit of `K^b(SBim)` is `R` in degree `0`; tensoring with `R[1]` is the shift `[1]`,
and the Koszul sign makes `R[1] ⊗ R[1] ≅ R[2]` with the identity on terms and no sign on the
differential, since both complexes have zero differential.

### 3.2 Rouquier complexes

For a realization satisfying Demazure surjectivity, in `K^b(SBim)` (and in `K^b(Kar(𝒟))` under the
hypotheses of Layer 2):

- `F_s = (0 → B_s → R(1) → 0)` with `B_s` in degree `0` and multiplication as differential, and
  `F_s⁻¹ = (0 → R(−1) → B_s → 0)` with `B_s` in degree `0` and `1 ↦ z_s` as differential
  (Conventions 6; Rouquier §3.2 with his conventions translated; Elias–Khovanov §2.3,
  Rouquier complexes, with theirs). Both are complexes of graded bimodules in the
  carrier of `TauCeti.KhovanovSeidelRelations`.
- **Inverses** (Rouquier, Lemma 3.3, in his setting). `F_s ⊗ F_s⁻¹ ≃ R ≃ F_s⁻¹ ⊗ F_s` in
  `K^b(SBim)`. Route, valid for every realization satisfying Demazure surjectivity: the tensor
  product has terms `B_s(−1)`, `B_s B_s ≅ B_s(1) ⊕ B_s(−1)`, `R`, and `B_s(1)`; two applications of
  Gaussian elimination along the isomorphisms `B_s(−1) → B_s(−1)` and `B_s(1) → B_s(1)` given by
  the one-color decomposition of §1.2 leave `R` in degree `0`. Write out the components.
- **Characters.** `ch(F_s) = b_s − v = H_s` and `ch(F_s⁻¹) = b_s − v⁻¹ = H_s⁻¹`, for the Euler
  characteristic `ch` of complexes (alternating sum over cohomological degree).

*Needs:* §§1.2, 3.1.

**Checks.**

- `ch(F_s) ch(F_s⁻¹) = H_s H_s⁻¹ = 1 = ch(R)`, consistent with the inverse relation.
- The composite `R(−1) → B_s → R(1)` (`F_s⁻¹` followed by `F_s` differentials) is multiplication by
  `α_s`, by the Check of §2.2.

### 3.3 Braid relations and the action of the Artin–Tits group

- **Braid relations, Rouquier's setting** (Rouquier, Proposition 3.2). For `W` with finite `S`, the
  geometric realization over a field `k` (Rouquier's "reflection representation"), assumed faithful,
  and `2m_st` a unit in `k` whenever `m_st` is finite: for `s ≠ t` with `m_st` finite, the
  alternating products of `F_s` and `F_t` of length `m_st` are isomorphic in `K^b(SBim)`.
- **Braid relations in type `A`.** For the type `A_{n−1}` realizations write `F_i = F_{s_i}`. The
  relations `F_iF_j ≃ F_jF_i` for `|i − j| ≥ 2` and `F_iF_{i+1}F_i ≃ F_{i+1}F_iF_{i+1}` hold in the
  following sourced settings.
  - Over a field of characteristic `≠ 2`, for the geometric representation of `S_n` (the `sl_n`
    realization), in the diagrammatic category of Elias–Khovanov and hence, by their functor, in
    Bott–Samelson bimodules: Elias–Krasner, Theorem 1 (functoriality over braid cobordisms, which
    contains the Reidemeister II and III equivalences). Elias–Krasner §5.1 records that these
    equivalences have integer coefficients and exist in every additive monoidal category with
    objects `B_i` and morphisms satisfying the Elias–Khovanov relations.
  - Over `ℤ`: Krasner, §4 (Reidemeister II and III by Gaussian elimination in the diagrammatic
    calculus over `ℤ`), resting on the `ℤ`-linear Elias–Khovanov calculus that Elias–Krasner §5.2
    describes without complete proofs; Hogancamp (§2.5, Definition 2.19, citing Elias–Khovanov)
    uses the resulting
    braid invariance for the `gl_n` realization `ℤ[x₁, …, x_n]`.
  - Over a field in which `6` is invertible, for the `gl_n` realization: Rouquier's proof of
    Proposition 3.2 first reduces, for each pair `s ≠ t`, to the summand complementary to
    `V^{⟨s,t⟩}` by tensoring with the polynomial ring of `V^{⟨s,t⟩}`. For the `gl_n` realization
    and a pair `s_i, s_j` the span of `α_i, α_j` is such a complement when `2` (for
    `|i − j| ≥ 2`) or `3` (for `j = i + 1`) is invertible, and it is the reflection representation
    of the rank-two parabolic, so the reduction applies verbatim.

  **Base change from `ℤ`** (an argument written out here, not taken from a source). Granting the
  relations for the `gl_n` realization over `ℤ`, they hold over every commutative ring `k`. For
  `R_ℤ = ℤ[x₁, …, x_n]` one has `R_ℤ = R_ℤ^{s_i} ⊕ x_i R_ℤ^{s_i}` (Demazure surjectivity over `ℤ`,
  `∂_i(x_i) = 1`), so `k ⊗_ℤ R_ℤ^{s_i} = R_k^{s_i}` and `k ⊗_ℤ (B_{x̲})_ℤ ≅ (B_{x̲})_k` compatibly
  with tensor products, with the maps `μ` and `1 ↦ z_s`, and with the generating morphisms of §1.2.
  Hence `k ⊗_ℤ −` is an additive monoidal functor from Bott–Samelson bimodules over `ℤ` to those
  over `k` sending `F_i^{±1}` to `F_i^{±1}`; applied termwise it sends chain homotopies to chain
  homotopies, so it sends homotopy equivalences over `ℤ` to homotopy equivalences over `k`. Layer 6
  uses the relations over `k` in this form; its statements are sourced over `ℤ` and `ℚ` and
  transported to `k` by this argument and its analogue in §6.3.

  In each of these settings the Rouquier complexes satisfy Tau Ceti's
  `TauCeti.KhovanovSeidelRelations` for the path graph on `n − 1` vertices, with `C i = F_i` and
  `C′ i = F_i⁻¹`. No statement is made for other realizations (Scope).
- **The action** (Rouquier, Proposition 3.4 and Theorem 3.5). In either setting, `gen s ↦ [F_s]`
  extends to a group homomorphism from `TauCeti.ArtinGroup M` to the group of isomorphism classes
  of invertible objects of `K^b(SBim)` (through `TauCeti.ArtinGroup.lift`), and to a monoidal
  functor from the discrete monoidal category of the Artin–Tits group, by Rouquier's
  rigidification (Rouquier, Theorem 3.5 and Theorem 3.7, the 2-braid group). For a braid
  `β = gen(s₁)^{ε₁}⋯gen(s_r)^{ε_r}` write `F(β) = F_{s₁}^{ε₁} ⊗ ⋯ ⊗ F_{s_r}^{ε_r}`, well defined up
  to isomorphism.
- **Decategorification.** `ch(F(β))` is the image of `β` under the homomorphism
  `ArtinGroup M → Hˣ`, `gen s ↦ H_s` (Tau Ceti's `CoxeterMatrix.HeckeAlgebra.unitT`).

*Needs:* §§3.1–3.2, §2.1 (base change); Tau Ceti `TauCeti.ArtinGroup`, `TauCeti.ArtinGroup.gen`,
`TauCeti.ArtinGroup.lift`, `CoxeterMatrix.HeckeAlgebra.unitT`, `TauCeti.KhovanovSeidelRelations`.

**Checks.**

- `m_st = 2`, `a_st = a_ts = 0`: `B_sB_t ≅ B_tB_s` (both are `R ⊗_{R^{s,t}} R(2)` when `s` and `t`
  commute and the roots are independent), so `F_sF_t ≅ F_tF_s` termwise.
- `ch` of both sides of the braid relation `F_sF_tF_s ≃ F_tF_sF_t` is `H_{sts}`, as the braid
  relation of `H` requires.

### 3.4 Rouquier complexes of elements and Rouquier's formula

- For `w ∈ W` let `σ_w ∈ ArtinGroup M` be the canonical positive lift (the product of the
  generators along any reduced expression; well defined by Tau Ceti's `TauCeti.matsumoto`), and
  `F_w = F(σ_w)`, `F_w⁻¹ = F(σ_w⁻¹)`. Then `ch(F_w) = H_w` and `ch(F_w⁻¹) = (H_w)⁻¹`.
- **Rouquier's formula** (Libedinsky–Williamson, Theorem 1.1, proved in their paper for a
  reflection faithful representation over a field of characteristic `≠ 2`, §2.2 there). For a
  reflection faithful realization over an infinite field of characteristic `≠ 2` (the setting of
  §1.4) whose Rouquier complexes satisfy the braid relations of §3.3, so that `F_x` is well
  defined up to isomorphism (for instance the geometric realization of a finite `W` over `ℝ`, in
  Rouquier's setting of §3.3, and the `gl_n` realization), and `x, y ∈ W`,
  `Hom_{K^b}(F_x, F_{y⁻¹}⁻¹[i]) ≅ R` if `x = y` and `i = 0`, and `0` otherwise (graded morphisms
  of all degrees, in their conventions; translate to Conventions 6). The proof rests on Soergel's
  theorems (§1.4). The geometric realization of an infinite `W`, which is not reflection faithful
  in general, is reached in Libedinsky–Williamson's Remark 3 through Libedinsky's extension of
  Soergel's theory, which is outside the roadmap (Scope).

*Needs:* §§1.4, 3.3; Tau Ceti `TauCeti.matsumoto`, `CoxeterMatrix.HeckeAlgebra.Tw_wordProd`.

**Check.** `x = s`, `y = e`, `i = 0`: a chain map `F_s → R` is a bimodule map `f : B_s → R(j)`
(any `j`), and `Hom^•(B_s, R)` is free over `R` on the multiplication map `μ`
(§1.4's Hom formula: `\overline{(b_s, 1)} = v⁻¹`, one generator of degree `1`). A homotopy
`h : R(1) → R(j)` changes `f` by `h ∘ μ`, so every `f = rμ` is null-homotopic and
`Hom(F_s, R) = 0`, as the formula requires.

## Layer 4: Hodge theory and positivity (SB4)

Throughout this layer `𝔥_EW` is Elias–Williamson's realization (Hodge theory §3.1): a real vector
space `𝔥` of minimal dimension with linearly independent coroots `α_s^∨ ∈ 𝔥` and roots
`α_s ∈ 𝔥*` such that `α_s(α_t^∨) = −2 cos(π/m_st)`; in the notation of Conventions 2, `X = 𝔥*`. It
is reflection faithful (Soergel, Proposition 2.1), so §1.4 applies over `ℝ`. Fix `ρ ∈ 𝔥*` with
`ρ(α_s^∨) > 0` for all `s`. Construct `𝔥_EW` for every Coxeter system with finite `S`.

### 4.1 Invariant forms and Lefschetz operators

- For `B ∈ SBim`, `B̄ = B ⊗_R ℝ` (quotient by the positive-degree part acting on the right),
  graded, with `dim B̄^{−i} = dim B̄^i` for self-dual `B` (Elias–Williamson, Hodge theory §1.1).
- An *invariant form* on `B` is a graded `R`-valued form, bilinear for the right action and with
  `⟨rb, b′⟩ = ⟨b, rb′⟩` (Hodge theory §1.1); giving a nondegenerate one is giving an isomorphism
  `B ≅ 𝔻B` with the dual of §1.4. If `End(B_x) = ℝ` (which follows from `ch(B_x) = b_x` and the Hom
  formula), `B_x` has an invariant form unique up to scalar and every nonzero one is nondegenerate
  (Hodge theory, Lemma 3.7). The *intersection form* is the one with
  `⟨c̄, ρ^{ℓ(x)} c̄⟩ > 0` for a generator `c` of `B_x^{−ℓ(x)} ≅ ℝ`.
- The *Lefschetz operator* of `ρ` on `B̄` is left multiplication by `ρ`, of degree `2`.
- *Hard Lefschetz* `HL(B)`: `ρ^i : B̄^{−i} → B̄^i` is an isomorphism for all `i ≥ 0`.
  *Hodge–Riemann* `HR(B)`: the Lefschetz form `(α, β) ↦ ⟨α, ρ^i β⟩` on `B̄^{−i}` is
  `(−1)^{(−ℓ(x)+i)/2}`-definite on the primitive part `ker ρ^{i+1}`, with the convention that a
  space is `(−1)^{m/2}`-definite for odd `m` only if it is zero (Hodge theory §1.1).

*Needs:* §1.4; Mathlib `LinearMap.BilinForm`, `QuadraticMap.PosDef`.

**Check.** `x = s`: `B̄_s = B_s ⊗_R ℝ` has basis `1 ⊗ 1` in degree `−1` and `δ_s ⊗ 1` in degree
`1`, and `ρ · (1 ⊗ 1) = ρ ⊗ 1 = ρ(α_s^∨)(δ_s ⊗ 1) + (ρ − ρ(α_s^∨)δ_s) ⊗ 1`, where the second term
is `s`-invariant of positive degree and dies in `B̄_s`. So `ρ : B̄_s^{−1} → B̄_s^1` is
multiplication by `ρ(α_s^∨) > 0`: hard Lefschetz holds, and it fails for `ρ` with `ρ(α_s^∨) = 0`.

### 4.2 Hard Lefschetz, Hodge–Riemann and Soergel's conjecture

For `𝔥_EW` and every `x ∈ W`:

- **Soergel's conjecture** (Elias–Williamson, Hodge theory, Theorem 1.1). `ch(B_x) = b_x`.
- **Hard Lefschetz** (Hodge theory, Theorem 1.3). `HL(B_x)` holds for `ρ`.
- **Hodge–Riemann** (Hodge theory, Theorem 1.4). `HR(B_x)` holds for `ρ` and the intersection form.

The three are proved together by induction on the Bruhat order (Hodge theory §§3–6, with the
induction summarized in §1.2.5 there): for `xs > x`, Soergel's conjecture for `B_{xs}` follows from
the Hodge–Riemann relations for `B_x B_s` together with Soergel's conjecture for every `y < xs`,
through the local intersection forms (Hodge theory §1.2.2 and Corollary 4.3), and hard
Lefschetz is proved through the Rouquier complexes of Layer 3 and the perverse filtration of
`K^b(SBim)` (Hodge theory §6, Lemma 6.4 and Lemma 6.5), with the limit argument passing from
`B_xB_s` to deformations `B_x ⊗ (B_s with ζρ)` (Hodge theory §6, Theorems 6.19–6.21 in the
arXiv numbering). The formalization follows this structure: one inductive theorem asserting
`S(x)`, `HL(x)` and `HR(x)` for all `x` of length `≤ n`, proved from the lemmas of Hodge theory
§§3–6 in order. Prove also that the statements are independent of the choice of `ρ` in the open
dominant cone up to the continuity argument used there.

*Needs:* §§1.4, 3.2–3.3, 4.1; Mathlib `QuadraticMap.PosDef`, `Matrix.PosDef`, `LinearMap.BilinForm`.

**Checks.**

- `x = s`: `ch(B_s) = b_s` (§1.3), and hard Lefschetz holds by §4.1's Check. The Hodge–Riemann
  sign on `B̄_s^{−1}` is `(−1)^{(−1+1)/2} = +1`: the form `⟨c̄, ρ c̄⟩` is positive by normalization.
- For finite `W`, `B_{w₀} = R ⊗_{R^W} R(ℓ(w₀))`, and `B̄_{w₀}` is the coinvariant algebra shifted to
  be symmetric about `0`; for `W` the Weyl group of a compact Lie group, hard Lefschetz for it is
  hard Lefschetz for the flag variety (Hodge theory §1.1).

### 4.3 Kazhdan–Lusztig positivity

- **Positivity of Kazhdan–Lusztig polynomials** (Hodge theory, Corollary 1.2 (1)). For every
  Coxeter system with finite `S`, `h_{y,x} ∈ ℤ_{≥0}[v]`, equivalently every coefficient of every
  Kazhdan–Lusztig polynomial `P_{y,x}` of KazhdanLusztigCombinatorics §1.3 is nonnegative. Route:
  `ch(B_x)` has coefficients the graded ranks of the subquotients of the `Δ`-filtration, which are
  in `ℤ_{≥0}[v^{±1}]`; Soergel's conjecture identifies it with `b_x`.
- **Positivity of structure constants** (Hodge theory, Corollary 1.2 (2)).
  `b_x b_y = Σ_z μ^z_{x,y} b_z` with `μ^z_{x,y} ∈ ℤ_{≥0}[v^{±1}]`, from the decomposition of
  `B_x ⊗ B_y` into indecomposables.
- Both statements are independent of the realization, being statements about `H`; the infinite `S`
  case reduces to finite `S` since each statement involves finitely many generators (a parabolic
  subgroup generated by the support of `x` and `y`, whose Kazhdan–Lusztig basis is the restriction).
  For every Coxeter system they are `IsKazhdanLusztigElement.coeff_nonneg` and
  `exists_structureConstants_nonneg` (Suggested.lean).

*Needs:* §4.2, §1.1; KazhdanLusztigCombinatorics §1.3.

**Checks.**

- `S₃`: all `P_{y,w₀} = 1`, nonnegative.
- `b_s b_s = (v + v⁻¹)b_s`: structure constant `v + v⁻¹ ∈ ℤ_{≥0}[v^{±1}]`.

### 4.4 Linearity of Rouquier complexes and inverse Kazhdan–Lusztig positivity

For `𝔥_EW`, with `F_x` the minimal complex homotopy equivalent to the Rouquier complex of `x`
(Layer 3; minimal complexes exist in `K^b` of a Krull–Schmidt category by Gaussian elimination):

- **Rouquier complexes are `Δ`-split** (Hodge theory, Proposition 6.8), and
  `H^i(F_x ⊗_R ℝ) = ℝ(−ℓ(x))` for `i = 0` and `0` otherwise (Hodge theory, Lemma 6.4).
- **Linearity** (Hodge theory, Theorem 6.9). The degree-`0` term of `F_x` is `B_x`, and for `i ≥ 1`
  the degree-`i` term is `⊕_{z < x} B_z(i)^{⊕ m_{z,i}}` with `m_{z,i} ∈ ℤ_{≥0}`.
- **Inverse Kazhdan–Lusztig positivity** (Hodge theory, Remark 6.10). Writing
  `H_x = Σ_z g_{z,x} b_z`, `g_{x,x} = 1` and `g_{z,x} = Σ_i (−1)^i m_{z,i} v^i`; `m_{z,i} = 0`
  unless
  `i ≡ ℓ(x) − ℓ(z) (mod 2)`, so `(−1)^{ℓ(x)−ℓ(z)} g_{z,x} ∈ ℤ_{≥0}[v]`. Prove the comparison of
  `g_{z,x}` with the inverse Kazhdan–Lusztig polynomials `Q` of KazhdanLusztigCombinatorics §1.4,
  and deduce that their coefficients are nonnegative. Like §4.3, the statement on `g_{z,x}`
  concerns `H` alone and extends to infinite `S` by the same reduction; it is
  `exists_inverseKazhdanLusztig_nonneg` (Suggested.lean).

*Needs:* §§3.4, 4.2; KazhdanLusztigCombinatorics §1.4; EquivariantGlNLinkHomology §1.5 (Gaussian
elimination).

**Check.** `x = s`: `F_s = (B_s → R(1))` is minimal and linear (`B_e(1)` in degree `1`, `e < s`),
and `H_s = b_s − v`, so `g_{e,s} = −v = (−1)^1 m_{e,1} v` with `m_{e,1} = 1`.

### 4.5 Soergel's conjecture over fields of characteristic zero

Let `V₀` be a realization over a field `k₀` of characteristic `0` satisfying the hypotheses of
Layer 2, together with an embedding `k₀ ⊆ ℝ` such that the `W`-representation `V₀ ⊗_{k₀} ℝ` is
isomorphic to the one underlying `𝔥_EW` by an isomorphism carrying each root to a positive multiple
of the corresponding root. Let `K ⊇ k₀` be any field extension such that `V₀ ⊗ K` is reflection
faithful.

- **Theorem.** In `SBim` for `V₀ ⊗ K`, `ch(B_x) = b_x` for every `x ∈ W`.
- **Route.** (1) Rescaling the roots by positive reals and the coroots by the inverse scalars does
  not change the reflections, hence not the action of `W` on `R` nor `R^s`, `B_s` and `SBim`; so
  `SBim` for `V₀ ⊗ ℝ` is `SBim` for `𝔥_EW`, and §4.2 gives `ch(B_x) = b_x` over `ℝ`. (2) By the
  base-change clause of §2.1, `𝒟` over `ℝ` and over `K` are base changes of `𝒟` over `k₀`, and the
  local intersection forms over `ℝ` and `K` are base changes of those over `k₀`; their graded ranks,
  ranks of matrices over `k₀`, are unchanged by field extension. By the local intersection forms of
  §2.4,
  the multiplicities of the indecomposables in Bott–Samelson objects of `Kar(𝒟)` are those ranks,
  so the characters of the indecomposables over `K`, over `k₀` and over `ℝ` coincide. (3) The
  equivalence of §2.5 over `K` (reflection faithful, infinite, characteristic `0`) identifies them
  with `ch(B_x)` in `SBim`.
- **Finite Weyl groups.** For a root datum of finite type, the realization of §0.2 from its Cartan
  matrix over `k₀ = ℚ` satisfies these hypotheses: `2` is a unit (Demazure surjectivity), the Abe
  condition holds since `a_st a_ts = 4cos²(π/m_st)` (§0.3), finite Weyl groups have no `H₃`
  parabolic, the simple roots and coroots are linearly independent with `X` of minimal dimension,
  and a positive diagonal rescaling symmetrizes the Cartan matrix to `(−2cos(π/m_st))`. It is
  reflection faithful over `ℝ` (it is `𝔥_EW` up to the rescaling, and `𝔥_EW` is reflection
  faithful by Soergel, Proposition 2.1), hence over every field of characteristic `0`, since the
  fixed space of an element of `W` is the kernel of a rational matrix, whose dimension does not
  depend on the field. Hence Soergel's conjecture holds for the Cartan realization of every
  finite Weyl group over every field of characteristic `0`, together with the Hom formula and the
  classification of §1.4. This is the form consumed by category `O`
  (Scope).

*Needs:* §§1.4, 2.1, 2.4, 2.5, 4.2; KacMoody §0.1 (Cartan matrices of finite type); Mathlib
`Matrix.rank`,
`Module.finrank`.

**Check.** Type `B₂`: the Cartan matrix has `a_st = −1`, `a_ts = −2` (`m_st = 4`), and replacing
`α_s` by `α_s/√2` and `α_s^∨` by `√2 α_s^∨` gives `a′_st = √2 a_st = −√2` and
`a′_ts = a_ts/√2 = −√2 = −2cos(π/4)`: the geometric representation of `I₂(4)`, with the same
reflections.

## Layer 5: the `p`-canonical basis and faithfulness (SB5)

### 5.1 The `p`-canonical basis

Let `Ψ` be a based root datum with Weyl group `W` (finite), as Mathlib's `RootDatum` with a
`RootPairing.Base`, and `X^∨` its cocharacter lattice; for a commutative ring `k`, `^kV = X^∨ ⊗_ℤ
k` with the simple roots and coroots is a realization over `k`
(Jensen–Williamson §2, from the appendix of Elias's two-color paper). For `k` a field of
characteristic `p ≥ 0` satisfying the hypotheses of Layer 2 (or a complete local ring `𝒪` with
residue field `k`), let `^kB_w` be the indecomposable objects of `Kar(𝒟)` (§2.4).

- **Definition** (Jensen–Williamson, Definition 3.2). `^p b_w = ch(^kB_w)`, which depends only on
  `p` and the root datum (Jensen–Williamson §3, through the local intersection forms of §2.4).
- The intersection-form description of §2.4 computes `^p b_w` from Gram matrices over `𝔽_p`.
- **Modular reduction** (Jensen–Williamson, Lemma 4.1). For a complete local ring `𝒪` with residue
  field `k`, `B_w ⊗_𝒪 k ≅ ^kB_w`.
- **Properties** (Jensen–Williamson, Proposition 4.2). `^p b_x` is self-dual;
  `^p b_x = H_x + Σ_{y<x} ^p h_{y,x} H_y` with `^p h_{y,x} ∈ ℤ_{≥0}[v^{±1}]`;
  `^p b_x = b_x + Σ_{y<x} ^p m_{y,x} b_y` with self-dual `^p m_{y,x} ∈ ℤ_{≥0}[v^{±1}]`;
  `^p m_{y,x} = ^p m_{y⁻¹,x⁻¹}`; `^p m_{y,x} = 0` unless the left and right descent sets of `x` are
  contained in those of `y`; the structure constants of `{^p b_x}` are self-dual with nonnegative
  coefficients; and `^p b_x = b_x` for all but finitely many `p`.
- **Multiplication by `b_s`** (Jensen–Williamson, Lemma 4.3). For `s` a left descent of `x`,
  `^p b_s ^p b_x = (v + v⁻¹)^p b_x`.

*Needs:* §§2.4, 4.3, 4.5 (characteristic-zero characters, for the positivity of `^p m_{y,x}`),
§0.2 (realizations from Cartan data); Mathlib `RootDatum`,
`RootPairing.Base`.

**Check.** `^p b_s = b_s` for every `p` and `s`, since `B_s` is indecomposable over every field
(`End^0(B_s) = k`).

### 5.2 Faithfulness of the braid group action in finite type

- **Faithfulness** (Jensen, Theorem 5.18 and Corollary 5.19 in the arXiv numbering). For `W`
  finite and the geometric realization over `ℝ`
  (which is `𝔥_EW`), the action of `TauCeti.ArtinGroup M` on `K^b` of the category of Soergel
  bimodules attached to the left cell of a simple reflection (Jensen §3, the categorified left
  cell module) is faithful; hence distinct braids have
  non-isomorphic Rouquier complexes, and the map from the Artin–Tits group to the Picard group of
  `K^b(SBim)` is injective. The proof uses Soergel's conjecture (§4.2) and the Garside normal form
  (Jensen, Theorem 1.9) through the injectivity criterion of Jensen, Lemma 1.12.
- In type `A` this is the theorem of Khovanov–Seidel (cited by Rouquier, Remark 3.9); Rouquier's
  Conjecture 3.8 asks for it in general.

*Needs:* §§3.3, 4.2; Tau Ceti `TauCeti.ArtinGroup`, `TauCeti.ArtinGroup.toCoxeterGroup`.

**Check.** `W = ⟨s⟩`: the Artin–Tits group is `ℤ`, and `F_s^{⊗n}` has `ch = H_s^n`, which are
pairwise distinct in `H` since `H_s` has infinite order (`H_s^2 = (v⁻¹ − v)H_s + 1`), so already
the decategorified action is faithful.

## Layer 6: triply graded link homology (SB6)

Throughout this layer `k` is a commutative ring, `R_n = k[x₁, …, x_n]` is the polynomial ring of
the `gl_n` realization (§0.2), graded with `deg x_i = 2`, `SBim_n` its Soergel bimodules (§1.2,
which needs only Demazure surjectivity, true here), and `F(β) ∈ K^b(SBim_n)` the Rouquier complex
of a braid `β ∈ TauCeti.BraidGroup n` (§3.3, type `A`). The sources for this layer work over `ℤ`
(Krasner, Hogancamp) or over `ℚ` (Khovanov); every statement is first proved over `ℤ` and then
transported to `k` by the base change argument of §6.3. This layer follows Hogancamp's
conventions (Hogancamp §1.6, *Notation*, and §3.1), translated as follows.

- *Rouquier complexes.* Hogancamp's normalization (Hogancamp, Definition 2.19) is
  `F^H(σ_i) = F_i(−1)[1] = (B_i(−1) → R)` with `R` in cohomological degree `0`, and
  `F^H(σ_i⁻¹) = F_i⁻¹(1)[−1] = (R → B_i(1))` with `R` in degree `0`, the shifts `(±1)` being those
  of Conventions 4 (Hogancamp's upward shift `(1)` is the shift `(−1)` here, and his `B_i` is the
  `B_i` here). For a braid of writhe `w`, `F^H(β) = F(β)(−w)[w]`. Under `ch` and `v ↦ q⁻¹`
  (Conventions 8), `F^H(σ_i) ↦ −qT_i` and `F^H(σ_i⁻¹) ↦ −q⁻¹T_i⁻¹`.
- *Gradings.* For a graded `R_n`-bimodule `M`, `HH^{i,j}(M) = Ext^j_{R_n^e}(R_n, M)_i`, the part of
  internal degree `i` (Hogancamp, Definition 3.1, where it is written `Hom(R(i, j), M)` in his
  shift convention). A triply graded module has Poincaré series `Σ rk q^i a^j t^h`, with `i`
  internal, `j` Hochschild and `h` cohomological (Conventions 8).

### 6.1 Hochschild cohomology of graded bimodules over a polynomial ring

- **Koszul complex.** For a graded `R_n`-bimodule `M`, `HH^{•,•}(M)` is the cohomology of
  `Hom_{R_n^e}(K_n, M) = M ⊗ Λ(θ₁*, …, θ_n*)`, where `K_n` is the Koszul bimodule resolution of
  `R_n` on the regular sequence `x_i ⊗ 1 − 1 ⊗ x_i` (HochschildHomologyAndHKR §8.2, a resolution
  by finitely generated free `R_n^e`-modules over every `k`) and `θ_i*` has internal degree `−2` and
  Hochschild degree `1`; the identification with `Ext` is HochschildHomologyAndHKR §4.4. The
  internal grading is that of `K_n`: give the basis vector `e_i` of `K_1` internal degree `2`, the
  degree of `x_i ⊗ 1 − 1 ⊗ x_i`, and the basis wedge `e_I` of `K_j` degree `2j`. Prove that the
  differentials of `K_n` then have degree `0`, and that, `K_j` being free of finite rank,
  `Hom_{R_n^e}(K_j, M)` is the direct sum over `i` of its maps homogeneous of degree `i`, which the
  differential preserves. Prove that `HH` is an additive functor from graded bimodules to bigraded
  `k`-modules, compatible with the internal shift.
- **Base change.** `K_n` over `k` is `k ⊗_ℤ` of `K_n` over `ℤ`; hence for a graded
  `R_{n,ℤ}`-bimodule `M`, `Hom_{R_{n,k}^e}(K_{n,k}, k ⊗_ℤ M) = k ⊗_ℤ Hom_{R_{n,ℤ}^e}(K_{n,ℤ}, M)`
  as complexes, naturally in `M`.
- **Trace property.** For graded bimodules `M, N` that are free of finite rank in each degree as
  left and as right modules, `HH(M ⊗_{R_n} N) ≅ HH(N ⊗_{R_n} M)` naturally. Route: dualize to
  Hochschild homology by the next bullet and use `Tor^{R_n^e}(M ⊗_{R_n} N, R_n)`
  (HochschildHomologyAndHKR §4.5) and the cyclic symmetry of `R_n ⊗_{R_n^e} (M ⊗_{R_n} N)` on a
  free resolution.
- **Homology and cohomology.** `Hom_{R_n^e}(Λ^j, M) ≅ Λ^{n−j} ⊗_{R_n^e} M` through the perfect
  pairing `Λ^j ⊗ Λ^{n−j} → Λ^n` of the exterior algebra on `θ₁, …, θ_n` (with `θ_i` of internal
  degree `2`), compatibly with the Koszul differentials up to sign; so
  `HH^j(M)_i ≅ HH_{n−j}(M)_{i+2n}`. This compares the present conventions with Khovanov's, which
  use Hochschild homology.
- **Computations** (Hogancamp, Proposition 3.10 (a), (b), with Corollary 3.7; (a)–(d) number the
  four displayed isomorphisms of Proposition 3.10 in order). `HH(R_n)` is
  `R_n ⊗ Λ(θ₁*, …, θ_n*)` with zero differential, with Poincaré series `U^n`, where
  `U = (1 + q⁻²a)/(1 − q²)`. For `n = 2`, `HH(B_s)` has Poincaré series
  `U · (q + q⁻³a)/(1 − q²) = q⁻⁵(a + q²)(a + q⁴)/(1 − q²)²`.

*Needs:* HochschildHomologyAndHKR §§1.2, 4.4, 4.5, 8.2, 8.4; Tau Ceti `TauCeti.GradedBimoduleCat`;
Mathlib `MvPolynomial`, `ExteriorAlgebra`.

**Checks.**

- `n = 1`, `M = R_1 = k[x]`: `HH^0 = k[x]` in internal degrees `0, 2, 4, …` and
  `HH^1 = k[x]θ*` in internal degrees `−2, 0, 2, …`, so the series is
  `1/(1 − q²) + q⁻²a/(1 − q²) = U`.
- The Hochschild homology of `B_s` (`n = 2`) has series `q⁻¹(1 + aq²)(1 + aq⁴)/(1 − q²)²`
  (Koszul complex `B_s ⊗ Λ(θ₁, θ₂)`); the duality `j ↦ 2 − j`, `i ↦ i − 4` turns it into
  `q⁻⁴a² · q⁻¹(1 + a⁻¹q²)(1 + a⁻¹q⁴)/(1 − q²)² = q⁻⁵(a + q²)(a + q⁴)/(1 − q²)²`, agreeing with
  Hogancamp's value.

### 6.2 Triply graded homology of braids

For `β ∈ TauCeti.BraidGroup n`, apply `HH` termwise to `F^H(β)` to obtain a bounded complex of
bigraded `k`-modules `HH(F^H(β))`; its cohomology `HHH(β)` is a triply graded `k`-module
(Hogancamp, Definition 3.3, over `ℤ`; Khovanov, the definition before Theorem 1, over `ℚ`, in
Hochschild homology and for the reduced realization). Since `F^H(β)` is defined up to homotopy
equivalence (§3.3) and `HH` is additive, `HHH(β)` is well defined up to isomorphism (Khovanov,
Proposition 1). The reduced version `HHH̄(β)`, over `ℚ`, uses the `sl_n` realization: `X̄ ⊂ ℚ^n`
the span of the roots `x_i − x_{i+1}` of the `gl_n` realization (§0.2), with the restricted
coroots (its Cartan matrix is that of type `A_{n−1}`), and `R̄_n = Sym(X̄)`. Since
`ℚ^n = X̄ ⊕ ℚ(x₁ + ⋯ + x_n)`, `R_n = R̄_n ⊗ ℚ[x₁ + ⋯ + x_n]` with the second factor central and
`W`-invariant, so
`HHH(β) ≅ HHH̄(β) ⊗ HH(ℚ[x₁ + ⋯ + x_n])` and the Poincaré series differ by the factor `U`.

*Needs:* §§3.3, 6.1.

**Check.** The trivial braid on `n` strands: `F^H(1) = R_n`, `HHH = HH(R_n)`, Poincaré series
`U^n`, the `n`-component unlink.

### 6.3 Invariance

- **Conjugation.** `HHH(αβα⁻¹) ≅ HHH(β)` for `α, β ∈ B_n`, from
  `F^H(αβα⁻¹) ≃ F^H(α) F^H(β) F^H(α)⁻¹` and the trace property of §6.1 applied termwise.
- **Stabilization over `ℤ`** (Hogancamp, Proposition 3.10 (c), (d), with Definition 3.5,
  Proposition 3.6 and Lemma 3.8). Let `I : K^b(SBim_n) → K^b(SBim_{n+1})` be extension of scalars
  along `R_n → R_{n+1}` (adding the strand `n + 1`), and `Tr` Hogancamp's partial trace, the total
  complex of `N → N` (multiplication by `x_{n+1} − y_{n+1}`, internal degree `2`). Then
  `Tr(F^H(σ_n)) ≃ R_n` and `Tr(F^H(σ_n⁻¹)) ≃ R_n` with internal degree lowered by `4` and
  Hochschild and cohomological degrees raised by `1`; with the adjunction (Proposition 3.6) and
  bilinearity (Lemma 3.8) of `Tr`, for every `C ∈ K^b(SBim_n)`,
  `HHH(I(C) ⊗ F^H(σ_n)) ≅ HHH(C)` and `HHH(I(C) ⊗ F^H(σ_n⁻¹)) ≅ HHH(C)` shifted as above; on
  Poincaré series, `P_{βσ_n} = P_β` and `P_{βσ_n⁻¹} = q⁻⁴at · P_β` (Hogancamp, the displayed
  Markov moves before Proposition 3.10, and Corollary 3.13). Hogancamp's proof of (c) and (d)
  takes the existence of the equivalences up to shift from Khovanov–Rozansky's Reidemeister I
  invariance and computes the shift from (a) and (b); Krasner, §4 (Reidemeister I, with the
  integral comparison Claim 7), proves Reidemeister I over `ℤ` directly. Write out the
  equivalences over `ℤ` by Gaussian elimination, following Hogancamp's proof of (d).
- **Base change to `k`.** The functor `k ⊗_ℤ −` sends `R_{n,ℤ}`, `F^H(β)_ℤ` and `I` over `ℤ` to
  the same objects over `k` (§3.3), commutes with `Tr` (a cone of a multiplication map), and, as an
  additive functor applied termwise, sends homotopy equivalences to homotopy equivalences. The
  equivalences of the stabilization bullet live in the homotopy category of complexes over the
  derived category of graded `R^e`-modules (Hogancamp §3.1); since every object involved is a
  complex of `R^e`-modules free over `ℤ`, `k ⊗_ℤ −` agrees there with the derived functor
  `k ⊗^L_ℤ −`, which is triangulated, so it carries these equivalences to equivalences over `k`.
  The adjunction and bilinearity of `Tr` hold over `k` with Hogancamp's proofs, which use only
  that `R_{n+1}^e/(x_{n+1} − y_{n+1})` is free over `R_n^e`. Hence both stabilization isomorphisms,
  with the same shifts, hold over every commutative ring `k`.
- **Braid invariance** is §3.3. Together with Markov's theorem (GeometricTopology §4.2, with Tau
  Ceti's `TauCeti.MarkovEquiv`), `HHH(β)` up to the shift of §6.5 depends only on the closure of
  `β` (Krasner, Theorem 9, over `ℤ`; Khovanov, Theorem 1, over `ℚ`; Hogancamp, Corollary 3.13).

*Needs:* §§3.3, 6.1–6.2; GeometricTopology §4.2; Tau Ceti `TauCeti.MarkovBraid`,
`TauCeti.MarkovEquiv`; EquivariantGlNLinkHomology §1.5 (Gaussian elimination).

**Check.** Applying `Tr` termwise with the values of §6.1 (Hogancamp, Proposition 3.10 (a), (b)):
`F^H(σ₁) = (B_s(−1) → R)` in degrees `−1, 0` has Euler characteristic
`U · ((1 + q⁻²a) − q(q + q⁻³a))/(1 − q²) = U`, and `F^H(σ₁⁻¹) = (R → B_s(1))` in degrees `0, 1`
has `U · ((1 + q⁻²a) − q⁻¹(q + q⁻³a))/(1 − q²) = −q⁻⁴a U`; these are the values `t = −1` of
`P_{σ₁} = U` and `P_{σ₁⁻¹} = q⁻⁴at U` (both braids close to the unknot, whose series is `U`).

### 6.4 The Euler characteristic

In this subsection `k` is a field. Let `χ(β) = P_β(q, a, −1) ∈ ℤ[a, a⁻¹]((q))` be the Euler
characteristic of `HHH(β)` (Conventions 8); it is the alternating sum over cohomological degree of
the series of the terms of `HH(F^H(β))`. The Theorem below shows that it does not depend on the
field. In this ring
`1 − q²` and `1 + q⁻²a = q⁻²a(1 + a⁻¹q²)` are units.

- **Markov trace.** For `h ∈ H_n` in the image of `ch` (the Hecke algebra of `S_n`, Conventions 5
  with `v ↦ q⁻¹`), let `τ_HH(h)` be the Euler characteristic of `HH(B)` for `B ∈ SBim_n` with
  `ch(B) = h`, extended linearly; it is well defined because `HH` is additive and `ch` is injective
  on the split Grothendieck group (§1.4 over an infinite field of characteristic `≠ 2`; in general
  apply the functor `ℱ` of §2.2 to `Kar(𝒟)`, whose split Grothendieck group is `H` by §2.4).
  Then `χ(β) = τ_HH(ch F^H(β)) = (−q)^w τ_HH(γ_n(β))`, where `w` is the writhe and `γ_n` is Tau
  Ceti's `TauCeti.InfiniteTypeAHeckeAlgebra.braidHom`. The trace property gives
  `τ_HH(hh′) = τ_HH(h′h)`, `τ_HH(1) = U^n`, and positive stabilization (§6.3) gives
  `τ_HH(xT_n) = −q⁻¹ τ_HH(x)` for `x` in the image of `B_n`, which spans `H_n`.
- **Theorem.** With `z = −q⁻¹(1 − q²)/(1 + q⁻²a)`,
  `χ(β) = (−q)^w U^n · ocneanuTrace(z)(γ_n(β))`, where `ocneanuTrace` is
  `TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace (LaurentSeries (LaurentPolynomial ℤ)) q z`.
  Route: `U^{−n} τ_HH` is a Markov trace with parameter `−q⁻¹/U = z` (TypeAHeckeAlgebras
  Conventions 3), hence the Ocneanu trace by
  `TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace`.
- **Stabilization constants.** With
  `b = z − (q − q⁻¹)` (TypeAHeckeAlgebras §2.3), `U z = −q⁻¹` and `U b = q⁻³a`. So positive
  stabilization multiplies `χ` by `(−q) U z = 1` and negative stabilization by
  `(−q)⁻¹ U b = −q⁻⁴a`, matching §6.3.

This normalization is the one of Hogancamp (Corollary 3.13 and the displayed Markov moves before
Proposition 3.10); the expression through the Ocneanu trace is computed here, and the Checks below
verify it against Hogancamp's values.

*Needs:* §§1.4, 2.4, 6.1–6.3; TypeAHeckeAlgebras §2.1 (the Ocneanu trace) and Conventions 1–3;
Tau Ceti `TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace`,
`TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace`,
`TauCeti.InfiniteTypeAHeckeAlgebra.braidHom`; Mathlib `LaurentSeries`, `LaurentPolynomial`.

**Checks.**

- Unknot `β = 1 ∈ B_1`: `χ = U`, Hogancamp's unknot series at `t = −1`.
- `β = σ₁ ∈ B_2`: `(−q) U² z = U`, and `β = σ₁⁻¹`: `(−q)⁻¹ U² b = −q⁻⁴a U`, the values of §6.3's
  Check.
- Hopf link `β = σ₁² ∈ B_2`. Directly: `ch F^H(σ₁)² = (1 − q b_s)² = 1 + (q³ − q) b_s` (using
  `b_s² = (q + q⁻¹) b_s`), so by §6.1
  `χ = U² + (q³ − q) · U(q + q⁻³a)/(1 − q²) = U(U − q² − q⁻²a)`. By the Theorem, since
  `T₁² = (q − q⁻¹)T₁ + 1`, `χ = q²U²((q − q⁻¹)z + 1)`. Both equal
  `(a + q²)(a + q⁴ − q² + 1)/(q²(1 − q²)²)`.

### 6.5 The normalized link invariant

- **Normalization** (Hogancamp, Corollary 3.13). For `β ∈ B_n` with writhe `w`, the series
  `(t^{1/2} a^{1/2} q⁻²)^{w − n} P_β` depends only on the closure of `β`. Correspondingly, shift
  `HHH(β)` by `−2(w − n)` in internal degree and by `(w − n)/2` in Hochschild and in cohomological
  degree, with gradings in `½ℤ`; the result `HHH(L)` depends only on the closure `L` of `β`, i.e.
  it is constant on `TauCeti.MarkovEquiv` classes (from §6.3: positive stabilization changes
  neither `w − n` nor `P`, and negative stabilization lowers `w − n` by `2` and multiplies `P` by
  `q⁻⁴at`).
- **Euler characteristic.** Let `S` be `ℤ[a, a⁻¹]((q))` with a square root `ν` of `−a` adjoined
  (Mathlib `AdjoinRoot`); `ν` is a unit. In Hogancamp's variable `𝔞 = t^{1/2}a^{1/2}q⁻¹`,
  specialized at `t = −1`, `𝔞 = νq⁻¹`. The normalized Euler characteristic is
  `χ̂(L) = (νq⁻²)^{w − n} χ(β) ∈ S`. Then `χ̂(L) = C · P(L)`, where `P` is Tau Ceti's
  `TauCeti.heckeBraidInvariant` for the Ocneanu trace with parameter `z` (§6.4), `l = −𝔞 = −νq⁻¹`
  and `C = q²ν⁻¹U = q𝔞⁻¹U`: indeed `(νq⁻²)^{w−n} (−q)^w U^n = C^n l^w`, and the normalization
  equations hold, `C l z = q²ν⁻¹U · (−νq⁻¹) · (−q⁻¹U⁻¹) = 1` and
  `C l⁻¹ b = q²ν⁻¹U · (−ν⁻¹q) · q⁻³aU⁻¹ = −ν⁻²a = 1`. Hence `χ̂` takes the value `C` on the
  unknot, which in Hogancamp's variables is `(𝔞⁻¹ − 𝔞)/(q⁻¹ − q)` (his unknot value
  `(𝔞⁻¹ + 𝔞/t)/(q⁻¹ − q)` at `t = −1`), and satisfies
  `−𝔞⁻¹ χ̂(L₊) + 𝔞 χ̂(L₋) = (q − q⁻¹) χ̂(L₀)` (`TauCeti.MarkovBraid.heckeTrace_skein`): it is the
  unnormalized HOMFLYPT polynomial in Hogancamp's variables `𝔞, q`.
- **Reduced homology.** Normalize `HHH̄(β)` (§6.2) with the exponent `w − n + 1` in place of
  `w − n`: shift it by `−2(w − n + 1)` in internal degree and by `(w − n + 1)/2` in Hochschild and
  in cohomological degree, which multiplies its series by `(t^{1/2} a^{1/2} q⁻²)^{w − n + 1}`. The
  result `HHH̄(L)` depends only on `L`, and its Euler characteristic is `P(L)`: by §6.2 the Euler
  characteristic of `HHH̄(β)` is `χ(β)/U`, so the normalized one is `νq⁻² · C · P(L)/U = P(L)`.
  Normalized with the exponent `w − n` it would be `q²ν⁻¹ P(L)`. It is Khovanov–Rozansky's reduced
  triply graded homology up to regrading (Khovanov, Theorem 1). The comparison with the matrix
  factorization definition is outside the roadmap (Scope).

*Needs:* §§6.3–6.4; TypeAHeckeAlgebras §2.3; GeometricTopology §§4.2, 4.6; Tau Ceti
`TauCeti.heckeBraidInvariant`, `TauCeti.MarkovBraid.heckeTrace`,
`TauCeti.MarkovEquiv.heckeTrace_eq`,
`TauCeti.MarkovBraid.heckeTrace_skein`; Mathlib `AdjoinRoot`, `LaurentSeries`.

**Checks.**

- Unknot from `B_1` (`n = 1`, `w = 0`): `χ̂ = (νq⁻²)⁻¹ U = C`. From `σ₁ ∈ B_2` (`w = 1`):
  `χ̂ = (νq⁻²)⁻¹ U = C`. From `σ₁⁻¹` (`w = −1`): `χ̂ = (νq⁻²)⁻³ (−q⁻⁴a U) = C`, using
  `ν² = −a`.
- Two-component unlink (`1 ∈ B_2`): `χ̂ = (νq⁻²)⁻² U² = C²`.
- Hopf link (`σ₁²`, `w = n = 2`): `χ̂ = χ(σ₁²) = U(U − q² − q⁻²a)`. With `a = −𝔞²q²` this is
  `C · 𝔞(q⁻² − 1 + q² − 𝔞²)/(q⁻¹ − q)`, and the skein relation with `L₊` the Hopf link, `L₋` the
  two-component unlink and `L₀` the unknot reads
  `−𝔞⁻¹ χ̂(Hopf) + 𝔞 C² = (q − q⁻¹) C`, which holds.
- Reduced unknot (`1 ∈ B_1`): `X̄ = 0`, so `R̄_1 = ℚ` and `HHH̄` is `ℚ` in degree `(0, 0, 0)`; the
  exponent `w − n + 1` is `0`, and the Euler characteristic is `1 = P(unknot)`. With the exponent
  `w − n` of `HHH(L)` it would be `(νq⁻²)⁻¹ = q²ν⁻¹`.

## Scope and ownership

**Owned here.** Realizations at the generality of Elias–Williamson and Hazi, their conditions
(Demazure surjectivity, reflection faithfulness, the Abe condition, balance) and Demazure operators
on `Sym_k(X)` (Layer 0); two-colored Temperley–Lieb algebras and two-colored Jones–Wenzl projectors
(§0.5); the Hecke algebra of an arbitrary Coxeter system in Soergel's normalization with its bar
involution, standard form and Kazhdan–Lusztig basis as elements of Tau Ceti's
`CoxeterMatrix.HeckeAlgebra` (§1.1); Bott–Samelson
and Soergel bimodules, standard filtrations, characters and Soergel's theorems (§§1.2–1.4); the
diagrammatic Hecke category, double leaves, its Karoubi envelope, Krull–Schmidt over complete local
rings, the diagrammatic character and the equivalence with Soergel bimodules (Layer 2); the
monoidal structure on bounded homotopy categories of additive monoidal categories (§3.1); Rouquier
complexes and the braid group action, Rouquier's formula and faithfulness in finite type
(Layer 3, §5.2); Hodge theory of Soergel bimodules, Soergel's conjecture and Kazhdan–Lusztig
positivity (Layer 4); the `p`-canonical basis (§5.1); triply graded homology from Soergel bimodules,
its invariance, normalization and Euler characteristic (Layer 6).

**Supplied by other roadmaps.**

- KazhdanLusztigCombinatorics owns the Kazhdan–Lusztig, inverse Kazhdan–Lusztig and R-polynomials
  of a Coxeter system and the Hecke bar involution in its normalization; §1.1 transports them.
  Positivity of their coefficients is proved here (§§4.3–4.4) and feeds back as a theorem about
  that roadmap's polynomials, without that roadmap importing this one.
- SpringerResolutionAndCharacteristicCycles §11.3 owns, for a finite Weyl group, the
  equal-parameter Hecke algebra with its bar involution and Kazhdan–Lusztig basis and the
  nonnegativity of its Kazhdan–Lusztig polynomials; §1.1 identifies that basis with the one built
  here for every Coxeter system, and §4.3 is the general-Coxeter positivity theorem, which agrees
  with that section's for finite Weyl groups through this identification.
- TwoKacMoodyAlgebras owns presented linear 2-categories, additive and Karoubi envelopes, graded
  Krull–Schmidt over a field and split Grothendieck groups; this roadmap uses their one-object
  case, and adds Krull–Schmidt over complete local rings (§2.4) beside it.
- TemperleyLieb owns the one-colored algebras and projectors (via Tau Ceti), and cellular algebras.
- HochschildHomologyAndHKR owns Hochschild homology and cohomology, their `Tor` and `Ext`
  descriptions and the Koszul resolution of polynomial algebras, without internal gradings; the
  internal grading of that resolution for `R_n` with `deg x_i = 2`, and the bigrading it puts on
  Hochschild cohomology, are stated here (§6.1).
- TypeAHeckeAlgebras owns the Ocneanu trace and the normalized braid-closure invariant;
  GeometricTopology owns links, Markov's theorem and the skein-theoretic HOMFLYPT polynomial.
- EquivariantGlNLinkHomology owns Gaussian elimination for complexes in additive categories (§1.5).
- KacMoody owns generalized Cartan matrices, their rational realizations and their weight and
  coweight lattices (§§0.1–0.3), which §0.2 turns into realizations in the present sense.

**Consumers.** BGGCategoryO consumes Soergel bimodules for the Cartan realization of a
finite Weyl group over a field of characteristic `0`, their characters and Hom formula (§§1.2–1.4)
and Soergel's conjecture in that setting (§4.5); its Endomorphismensatz, Struktursatz and
Kazhdan–Lusztig conjecture are owned there and are not consumed here. EquivariantGlNLinkHomology's
"Outside" item on triply graded homology refers to Layer 6.

**Outside the roadmap.**

- The `H₃` Zamolodchikov relation, and hence the diagrammatic category for Coxeter systems with an
  `H₃` parabolic: not known in closed form (Elias–Williamson, Soergel calculus, Remark 5.3; Hazi
  Remark 5.3).
- Abe's bimodule category and its equivalence with `𝒟` (Hazi Corollary D): Abe's papers are the
  source and are not constructed here.
- Soergel's theorems for realizations that are not reflection faithful, such as the geometric
  representation of an infinite Coxeter group (Libedinsky's extension, cited by Elias–Williamson,
  Hodge theory Remark 3.1), and with them Rouquier's formula for that representation, which
  Libedinsky–Williamson (Remark 3) deduce from §3.4's setting through that extension.
- Braid relations for Rouquier complexes of a general realization beyond the settings listed in
  §3.3 (Rouquier's setting; type `A` over fields of characteristic `≠ 2`, over `ℤ`, and over any
  `k` by the base change written out there): not sourced, and not a target here. The integral
  type `A` input rests on Krasner §4, whose `ℤ`-linear diagrammatic foundations Elias–Krasner §5.2
  sketch without complete proofs.
- Matrix factorizations, the Khovanov–Rozansky definition of triply graded homology, its comparison
  with Layer 6 (Krasner, Claim 7), and Rasmussen's spectral sequences to `sl(N)` homology: they rest
  on a theory of graded matrix factorizations, which no roadmap owns; a roadmap for it would own
  them.
- Functoriality of Rouquier complexes under braid cobordisms (Elias–Krasner, Theorem 1.1): it needs
  a category of braid cobordisms.
- Singular Soergel bimodules, colored HOMFLYPT homology, annular HOMFLYPT homology (outside
  AnnularKhovanovHomology as well) and the `y`-ified and derived traces.
- Category `O` and the Kazhdan–Lusztig conjecture (BGGCategoryO; the multiplicity theorem for the
  principal block is SpringerResolutionAndCharacteristicCycles §11.3), and the geometric
  (parity sheaf, intersection cohomology) interpretation of Soergel bimodules and of the
  `p`-canonical basis.

## Exact supplier contracts

### From Mathlib

`CoxeterMatrix`, `CoxeterSystem`, `CoxeterMatrix.IsLiftable`, `CoxeterSystem.lift`,
`CoxeterSystem.length`, `CoxeterSystem.IsReduced`, `CoxeterSystem.IsRightDescent`,
`CoxeterSystem.IsReflection`, `CoxeterMatrix.A`, `Module.Dual`, `Module.Free`, `Module.Finite`,
`SymmetricAlgebra`, `MvPolynomial`, `Polynomial`, `ExteriorAlgebra`, `LaurentPolynomial`,
`LaurentSeries`, `AdjoinRoot`, `FreeAlgebra`, `RingQuot`, `IsLeftRegular`, `IsLocalRing`,
`IsAdicComplete`, `RootDatum`, `RootPairing.Base`, `LinearMap.BilinForm`, `QuadraticMap.PosDef`,
`Matrix.PosDef`, `Matrix.rank`, `FractionRing`, `CategoryTheory.Mat_`,
`CategoryTheory.Idempotents.Karoubi`, `CategoryTheory.MonoidalPreadditive`,
`CategoryTheory.HasRightDual`,
`ObjectProperty.FullSubcategory`, `CochainComplex`,
`HomologicalComplex.monoidalCategory`, `HomologicalComplex.mapBifunctor`, `HomotopyCategory`,
`HomotopyEquiv`, `Real.cos`.

### From Tau Ceti

- Coxeter groups: `CoxeterMatrix.HeckeAlgebra`, `CoxeterMatrix.HeckeAlgebra.T`,
  `CoxeterMatrix.HeckeAlgebra.Tw`, `CoxeterMatrix.HeckeAlgebra.basisTw`,
  `CoxeterMatrix.HeckeAlgebra.lift`, `CoxeterMatrix.HeckeAlgebra.regularRep`,
  `CoxeterMatrix.HeckeAlgebra.reverse`, `CoxeterMatrix.HeckeAlgebra.reverse_Tw`,
  `CoxeterMatrix.HeckeAlgebra.unitT`, `CoxeterMatrix.HeckeAlgebra.Tw_wordProd`,
  `CoxeterMatrix.HeckeAlgebra.T_sub_algebraMap_mul_T_add_algebraMap_eq_zero`
  (`GroupTheory/Coxeter/Hecke/`); `CoxeterSystem.heckeLeftMul` (`Hecke/Operator.lean`);
  `CoxeterSystem.BruhatLE`; `TauCeti.matsumoto`; `CoxeterSystem.geometricRepresentation`,
  `CoxeterMatrix.geometricForm`, `CoxeterMatrix.isLiftable_geometricReflection`
  (`GroupTheory/Coxeter/Geometric/Basic.lean`); `TauCeti.ArtinGroup`, `TauCeti.ArtinGroup.gen`,
  `TauCeti.ArtinGroup.lift`, `TauCeti.ArtinGroup.exponentSum`, `TauCeti.ArtinGroup.toCoxeterGroup`
  (`GroupTheory/Coxeter/Artin.lean`); `TauCeti.BraidGroup`, `TauCeti.BraidGroup.sigma`.
- Symmetric algebras: `SymmetricAlgebra.dividedDifference`,
`SymmetricAlgebra.dividedDifference_mul`,
  `SymmetricAlgebra.dividedDifference_sq_zero`, `SymmetricAlgebra.dividedDifference_mul_of_map_eq`,
  `SymmetricAlgebra.dividedDifference_mem_homogeneousSubmodule`, `SymmetricAlgebra.isLeftRegular_ι`
  (`LinearAlgebra/SymmetricAlgebra/DividedDifference.lean`);
  `TauCeti.SymmetricAlgebra.gradedAlgebra`
  (`LinearAlgebra/SymmetricAlgebra/Grading.lean`).
- Graded modules: `TauCeti.InternalGrading`, `TauCeti.InternalGrading.ofDecomposition`,
  `TauCeti.GradedModuleCat`, `TauCeti.GradedBimoduleCat`, `TauCeti.GradedModuleCat.bimoduleTensor`,
  `TauCeti.GradedModuleCat.bimoduleMonoidalCategory`,
  `TauCeti.GradedModuleCat.bimoduleTensorShiftIso`, `TauCeti.KhovanovSeidelRelations`
  (`Algebra/Category/GradedModuleCat/`).
- Categories: `CategoryTheory.Mat_.instMonoidalCategory`,
  `CategoryTheory.Idempotents.Karoubi.instMonoidalCategory` (`CategoryTheory/Monoidal/Envelope/`),
  `TauCeti.SplitK0`, `TauCeti.LaurentK0`, `TauCeti.exists_equiv_iso_of_iso_biproduct`,
  `Homotopy.ofHom_whiskerLeft_comp_ofHomotopy`
  (`Algebra/Homology/HomotopyCategory/HomComplex/Tensor.lean`).
- Temperley–Lieb: `TauCeti.TemperleyLieb`, `TauCeti.TemperleyLieb.jonesWenzl`,
  `TauCeti.TemperleyLieb.existsUnique_jonesWenzl`.
- Knots and Hecke traces: `TauCeti.MarkovBraid`, `TauCeti.MarkovEquiv`,
  `TauCeti.MarkovBraid.heckeTrace`, `TauCeti.MarkovEquiv.heckeTrace_eq`,
  `TauCeti.MarkovBraid.heckeTrace_skein`, `TauCeti.heckeBraidInvariant`,
  `TauCeti.InfiniteTypeAHeckeAlgebra.ocneanuTrace`,
  `TauCeti.InfiniteTypeAHeckeAlgebra.existsUnique_isMarkovTrace`,
  `TauCeti.InfiniteTypeAHeckeAlgebra.braidHom`.

### From the KazhdanLusztigCombinatorics roadmap

§1.1 (finite Bruhat intervals), §1.2 (the R-polynomials and the bar involution on the algebra
generated by `CoxeterSystem.heckeLeftMul` at `c = v − v⁻¹`), §1.3 (existence, uniqueness and
recursion of the Kazhdan–Lusztig polynomials `P`), §1.4 (inverse Kazhdan–Lusztig polynomials).

### From the TwoKacMoodyAlgebras roadmap

§0.2 (the free graded linear 2-category on a computad and its universal property), §0.3
(presentations), §0.4 (additive and Karoubi envelopes, graded Krull–Schmidt over a field), §0.5
(split Grothendieck groups of graded categories), all in the one-object case.

### From the TemperleyLieb roadmap

Layer 2 (Temperley–Lieb diagrams), §5.1 (cellular algebras), Layer 6 (Jones–Wenzl projections).

### From the HochschildHomologyAndHKR roadmap

§1.2 (the Hochschild cochain complex with bimodule coefficients), §4.4 (Hochschild cohomology as
`Ext` over the enveloping algebra), §4.5 (Hochschild homology as `Tor` over the enveloping
algebra), §8.2 (the Koszul bimodule resolution of a polynomial algebra), §8.4 (Hochschild homology
and cohomology of polynomial algebras).

### From the TypeAHeckeAlgebras roadmap

Conventions 1–3 (the quadratic relation `(T − q)(T + q⁻¹) = 0` and Markov traces), §2.1 (the
Ocneanu trace and its uniqueness), §2.3 (the normalized braid-closure invariant, the stabilization
constants `a = z`, `b = z − (q − q⁻¹)` and the choice of `λ` and `C`).

### From the GeometricTopology roadmap

§4.2 (braid closures and Markov's theorem), §4.6 (the HOMFLYPT polynomial of links).

### From the EquivariantGlNLinkHomology roadmap

§1.5 (Gaussian elimination in additive categories, as a Tau Ceti contraction).

### From the KacMoody roadmap

§0.1 (generalized Cartan matrices), §0.2 (rational realizations of generalized Cartan matrices),
§0.3 (the lattices `P ⊂ H_Q*` and `Y ⊂ H_Q` in perfect pairing, containing the roots and the
coroots), §2.1 (the Weyl group as a Coxeter group).

### From the SpringerResolutionAndCharacteristicCycles roadmap

§11.3 (for a finite Weyl group, the equal-parameter Hecke algebra over `ℤ[v, v⁻¹]` with generators
satisfying `(T_s − v)(T_s + v⁻¹) = 0`, its bar involution and Kazhdan–Lusztig basis), used in §1.1
for the comparison only.

## References

- [Abe] N. Abe, *A bimodule description of the Hecke category*, Compos. Math. 157 (2021) (Abe's
  category, through Hazi, Corollary D).
- [Abe-BS] N. Abe, *A homomorphism between Bott–Samelson bimodules*, arXiv:2012.09414, cited in
  the numbering of arXiv v2 (Assumption 1.1; Theorems 1.2, 3.9; §3.4; Lemma 3.14).
- [Elias] B. Elias, *The two-color Soergel calculus*, Compos. Math. 152 (2016),
  arXiv:1308.6611 (Claims 3.25, A.7; Remark 3.26; Proposition 3.27; Definition A.4; §§3–4;
  Appendix A).
- [EK] B. Elias and M. Khovanov, *Diagrammatics for Soergel categories*, Int. J. Math. Math. Sci.
  (2010), Art. ID 978635, arXiv:0902.4700 (Theorem 1; Proposition 2.11; §2.3, Rouquier complexes).
- [EKr] B. Elias and D. Krasner, *Rouquier complexes are functorial over braid cobordisms*, Homology
  Homotopy Appl. 12 (2010), arXiv:0906.4761 (Theorem 1; §5.1, §5.2).
- [EW-Hodge] B. Elias and G. Williamson, *The Hodge theory of Soergel bimodules*, Ann. of Math. 180
  (2014), arXiv:1212.0791 (Theorems 1.1, 1.3, 1.4; Corollary 1.2; §§1.2.2, 1.2.5; §§3.1–3.3;
  Remark 3.1, Remark 3.2; Theorem 3.6; Lemma 3.7; Corollary 4.3; Lemmas 6.4, 6.5;
  Proposition 6.8; Theorem 6.9; Remark 6.10; Theorems 6.19–6.21).
- [EW-Loc] B. Elias and G. Williamson, *Localized calculus for the Hecke category*, Ann. Math.
  Blaise Pascal 30 (2023), arXiv:2011.05432, cited in the numbering of arXiv v2 (Theorem 1.6;
  §§1, 2, 2.5; Lemma 2.11; §§5, 5.2, 5.3, 7.3).
- [EW-SC] B. Elias and G. Williamson, *Soergel calculus*, Represent. Theory 20 (2016),
  arXiv:1309.0865, cited in the numbering of arXiv v1, which the published version does not
  share (Theorem 2.3; Lemma 2.10; Remark 2.13; Definitions 3.1, 3.5, 3.6, 3.8;
  Example 3.2; Assumption 3.7; Claim 3.9; Remarks 3.10, 3.12; Theorems 3.14, 3.15;
  Conjecture 3.16; Remark 3.17; Definitions 5.2, 5.12; Remark 5.3; Claim 5.13; §5.4;
  Propositions 6.6, 6.9; Theorem 6.11; Corollary 6.13; Proposition 6.22; Definition 6.23;
  Lemma 6.24; Theorem 6.25; Corollaries 6.8, 6.26, 6.27; Theorem 6.28; Remark 6.29; §6.5; §7).
- [Hazi] A. Hazi, *Existence and rotatability of the two-colored Jones–Wenzl projector*,
  Bull. Lond. Math. Soc. 56 (2024), arXiv:2302.14476v3, cited in the numbering of arXiv v3
  (Theorems A, B; Corollaries C, D; relations (1)–(4); the recursion (5); Theorem 3.8; (15);
  Definition 5.1; Remark 5.3; §§1–2, 5).
- [Hog] M. Hogancamp, *Categorified Young symmetrizers and stable homology of torus links*, Geom.
  Topol. 22 (2018), arXiv:1505.08148 (§1.6; §2.5; Definition 2.19; §3.1;
  Definitions 3.1, 3.3, 3.5; Proposition 3.6; Corollary 3.7; Lemma 3.8; Proposition 3.10;
  Corollary 3.13).
- [Jensen] L. T. Jensen, *The 2-braid group and Garside normal form*, Math. Z. 286 (2017),
  arXiv:1505.05353 (Theorem 1.9; Lemma 1.12; §3; Theorem 5.18; Corollary 5.19, arXiv numbering).
- [JW] L. T. Jensen and G. Williamson, *The p-canonical basis for Hecke algebras*, in
Categorification
  and higher representation theory, Contemp. Math. 683 (2017), arXiv:1510.01556
  (Definitions 3.2, 3.3; Lemma 3.4; Lemma 4.1; Proposition 4.2; Lemma 4.3).
- [Kh] M. Khovanov, *Triply-graded link homology and Hochschild homology of Soergel bimodules*,
  Int. J. Math. 18 (2007), arXiv:math/0510265 (Proposition 1; Theorem 1).
- [Kr] D. Krasner, *Integral HOMFLY-PT and sl(n)-link homology*, Int. J. Math. Math. Sci. (2010),
  Art. ID 896879, arXiv:0910.1790 (Claim 7; Lemma 8; Theorem 9, arXiv numbering; §2.3; §4).
- [LW] N. Libedinsky and G. Williamson, *Standard objects in 2-braid groups*, Proc. Lond. Math. Soc.
  109 (2014), arXiv:1205.4206 (Theorem 1.1; §2.2; Remark 3).
- [Rou] R. Rouquier, *Categorification of the braid groups*, arXiv:math/0409593 (§3: Proposition
3.2,
  Lemma 3.3, Proposition 3.4, Theorems 3.5, 3.7, Conjecture 3.8, Remark 3.9).
- [Soe] W. Soergel, *Kazhdan–Lusztig-Polynome und unzerlegbare Bimoduln über Polynomringen*, J.
Inst.
  Math. Jussieu 6 (2007), arXiv:math/0403496 (Definitions 1.5, 1.7; Beispiel 1.8;
  Theorem 1.10; Vermutung 1.13; Proposition 2.1; Theorem 5.3; Propositions 5.7, 5.9;
  Theorem 5.15; Satz 6.14; Bemerkung 6.16; arXiv numbering).

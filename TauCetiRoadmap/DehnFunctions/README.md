# Roadmap: Dehn functions

**Summary.** In a group given by generators and relators, a word represents the identity exactly
when it is, in the free group on the generators, a product of conjugates of relators and of their
inverses. The least number of conjugates needed is the *area* of the word, and the *Dehn function*
of a finite presentation sends `n` to the largest area of a word of length at most `n` that
represents the identity. It measures how hard the word problem is, and it is a geometric
invariant: the group-theoretic counterpart of the area needed to fill a loop of given length.
This roadmap builds the Dehn function, proves that it depends only on the group, up to a standard
equivalence of functions, and only on its quasi-isometry class, and computes it in the first
examples. Its main source is Office Hour 8 of *Office Hours with a Geometric Group Theorist*.

Write `f ≼ g` for functions `ℕ → ℕ` when `f(n) ≤ C · g(Cn + C) + Cn + C` for some `C` and all
`n`, and `f ≃ g` when `f ≼ g` and `g ≼ f`. The headline theorems are these.

- *Independence of the presentation.* Any two finite presentations of one group have equivalent
  Dehn functions.
- *Quasi-isometry invariance.* If two finitely generated groups are quasi-isometric and one of
  them is finitely presented, so is the other, and their Dehn functions are equivalent.
- *A lower bound without diagrams.* Let `f` be a 1-cocycle on the free group with values in a
  module over the group, and suppose that a family `(c_r)` of elements of the integral group ring,
  indexed by the relators, is determined by `∑_r c_r · f(r)`. If a word `w` represents the
  identity and `f(w) = ∑_r c_r · f(r)`, then the area of `w` is at least the sum of the absolute
  values of the coefficients of the `c_r`.
- *Examples.* A presentation without relators has Dehn function `0`. Every finite presentation of
  a finite group has `δ ≼ n`. The presentation `⟨a, b | aba⁻¹b⁻¹⟩` of `ℤ²` has
  `area([aⁿ, bⁿ]) = n²` and `δ ≃ n²`. The presentation `⟨a, s | s⁻¹as = a²⟩` of the
  Baumslag–Solitar group `BS(1, 2)` has `δ ≃ 2ⁿ`.
- *The word problem.* For a finite presentation, the set of words representing the identity is
  recursive if and only if the Dehn function is a recursive function, and if and only if it is
  bounded by a recursive function.

Neighbours:
- **Mathlib** supplies presentations as data (`Group.Presentation`) and finitely presented
  groups. The definitions of area and of the Dehn function are those of a Mathlib pull request
  adding the file `Mathlib/Geometry/Group/DehnFunction.lean`, which this roadmap follows name for
  name.
- **CoarseGeometryOfGroupsDictionary** supplies quasi-isometries with their coarse inverses,
  word metrics, change of generators and quasi-isometry of finitely generated groups.
- **Tau Ceti's group cohomology** supplies 1-cocycles on free groups with prescribed values on
  the generators, which are Fox's free derivatives; Layer 4 turns them into lower bounds for area.
- **Tau Ceti's graphs of groups** have the Baumslag–Solitar relator over `Bool`
  (`TauCeti.GraphOfGroups.baumslagSolitarRelator`); §5.4 says how its presentation over `Fin 2`
  relates to it.
- **FreeGroupsAndLimitGroups** specified the primitive recursive operations on words that Tau
  Ceti has; Layer 6 uses them for the word problem.
- **HyperbolicGroups** proves that hyperbolic groups have `δ ≼ n`, on the definitions of Layers 1
  to 3.

How to read the build: Layer 1 is area and the Dehn function of a presentation. Layer 2 is the
comparison of functions. Layer 3 is invariance under change of presentation and under
quasi-isometry. Layer 4 is the cocycle lower bound. Layer 5 holds the examples. Layer 6 is the
word problem. Layers 4 and 6 are independent of Layer 3, and of each other.

## Conventions

- **Presentations.** `P : Group.Presentation G α` is Mathlib's structure: a generating family
  `P.val : α → G`, a set `P.rel : Set (FreeGroup α)` of relators, and the equation
  `P.lift.ker = Subgroup.normalClosure P.rel`. A presentation is *finite* when `α` is finite and
  `P.rel` is a finite set. Finiteness is stated where it is used.
- **Words are elements of the free group.** Area is a function on `FreeGroup α`, and the length
  of a word is Mathlib's `FreeGroup.norm`, the length of the reduced word. A word in the letters
  and their inverses that is not reduced has the area of its reduction.
- **Area takes values in `ℕ∞`.** It is `⊤` exactly on the words that do not represent the
  identity, as Mathlib's `SimpleGraph.edist` is `⊤` between vertices that are not joined.
- **Inverse relators count.** A decomposition is a product of conjugates of elements of
  `P.rel ∪ P.rel⁻¹`. Relators are not assumed cyclically reduced, and `P.rel` is not assumed
  closed under inverses or cyclic permutations.
- **The Dehn function** `P.dehn : ℕ → ℕ` is defined for every presentation with decidable
  equality on `α` and is meaningful when `α` is finite; every lemma about it assumes `Finite α`,
  except the case without relators (§5.1), which holds for every `α`.
- **Comparison.** `f ≼ g` and `f ≃ g` are as in the summary, with one constant `C : ℕ`. The
  relation `≼` is reflexive and transitive on monotone functions, which Dehn functions are, and
  neither on all functions; §2.1 says exactly what is proved.
- **Cocycles.** A 1-cocycle of a group `Γ` for a representation `ρ` on `V` is a function `f` with
  `f (g * h) = ρ g (f h) + f g`, Mathlib's `groupCohomology.cocycles₁`.
- **Names.** `symmRel`, `IsConjRelDecomp`, `area`, `kerBall` and `dehn`, in the namespace
  `Group.Presentation`, and the lemmas named in §§1.1–1.2, are the names of a Mathlib pull request
  adding the file `Mathlib/Geometry/Group/DehnFunction.lean` (References); a lemma of those
  sections that is stated without a name takes the one it has there, if any. A name in code font
  is in Mathlib or Tau Ceti or is declared in `Suggested.lean`, with two exceptions, each marked as
  a proposed name where it is introduced: `Group.Generators.presentationOfNormLE` (§3.2) and
  `BaumslagSolitar` (§5.4). Every other target is described in words. The dot form of this text
  (`P.area w`) is the intended one; `Suggested.lean` declares its names inside the roadmap
  namespace, where a name whose first explicit argument has a Mathlib or Tau Ceti type is applied
  as a function (`area P w`).
- **Quasi-isometries.** Finitely generated groups are quasi-isometric in the sense of
  CoarseGeometryOfGroupsDictionary §1.4: the word metrics of some, equivalently all, finite
  generating families are quasi-isometric. A quasi-isometry is that of
  CoarseGeometryOfGroupsDictionary §1.2, a coarse Lipschitz map with a coarse Lipschitz coarse
  inverse.

## Layer 1: area and the Dehn function

### 1.1 Decompositions and area

For `P : Group.Presentation G α` define
- `P.symmRel = P.rel ∪ P.rel⁻¹`;
- `P.IsConjRelDecomp w l`, for `w : FreeGroup α` and `l : List (FreeGroup α)`: every entry of `l`
  lies in `Group.conjugatesOfSet P.symmRel`, and `l.prod = w`;
- `P.area w : ℕ∞`, the infimum of `l.length` over the decompositions `l` of `w`.

Prove:
- `w` has a decomposition iff `w ∈ P.lift.ker`; hence `P.area w ≠ ⊤` iff `w ∈ P.lift.ker`
  (`area_ne_top_iff`), and `P.area w = ⊤` iff `w ∉ P.lift.ker`;
- the infimum is attained: every `w ∈ P.lift.ker` has a decomposition of length `P.area w`;
- `P.area w = 0` iff `w = 1`;
- area is subadditive (`area_mul_le`), and invariant under conjugation by any element of the free
  group (`area_conj`) and under inversion;
- relators, inverse relators and their conjugates have area at most `1`; conversely
  `P.area w ≤ 1` iff `w = 1` or `w` is a conjugate of an element of `P.symmRel`;
- `P.area (w ^ k) ≤ k * P.area w` for `k : ℕ`.

*Needs:* Mathlib `Group.Presentation`, `Group.Presentation.ker_lift`, `Group.conjugatesOfSet`,
`Subgroup.normalClosure`.

**Checks.**

- For the presentation `⟨a | ⟩` of `ℤ` every nontrivial word has area `⊤`.
- For the presentation `⟨a, b | b⟩` of `ℤ`: `area(bⁿ) = n`, `area(a b a⁻¹) = 1` and
  `area(a) = ⊤`. The lower bound `n` holds because the exponent sum of `b` in a product of `N`
  conjugates of `b` and `b⁻¹` lies between `−N` and `N`.
- Inverse relators are needed: in `⟨a, b | b⟩` the word `b⁻¹` represents the identity and is not
  a product of conjugates of `b`.
- In `⟨a | a², a³⟩`, a presentation of the trivial group, `area(a) = 2`: `a = a³ · (a²)⁻¹`, and
  `a` is not a conjugate of `a^{±2}` or `a^{±3}`.

### 1.2 The Dehn function

For `P` with decidable equality on `α` define
- `P.kerBall n = {w | w ∈ P.lift.ker ∧ FreeGroup.norm w ≤ n}`;
- `P.dehn n = (sSup (P.area '' P.kerBall n)).toNat`.

Prove that `kerBall` is monotone, contains `1`, is closed under inverses, and satisfies
`kerBall m * kerBall n ⊆ kerBall (m + n)`. For finite `α` prove that `kerBall n` is finite, that
the supremum is finite, so that `P.dehn n` cast to `ℕ∞` is equal to it, and
- `P.area w ≤ P.dehn n` for `w ∈ P.kerBall n`;
- `dehn_le_iff`: `P.dehn n ≤ m` iff `P.area w ≤ m` for all `w ∈ P.kerBall n`;
- `P.dehn 0 = 0`, and `P.dehn` is monotone (`dehn_mono`).

A function `g` with `P.area w ≤ g (FreeGroup.norm w)` for all `w ∈ P.lift.ker` is an
*isoperimetric function* of `P`; by `dehn_le_iff` the Dehn function is the least monotone one.

*Needs:* §1.1; Mathlib `FreeGroup.norm`, `FreeGroup.norm_mul_le`, `FreeGroup.norm_inv_eq`.

**Checks.**

- For `⟨a, b | b⟩`: `dehn n = n`. For `⟨a | ⟩`: `dehn n = 0`. These are two presentations of `ℤ`,
  which is why the comparison of §2.1 has the term `Cn + C` (clayMargalit17, Office Hour 8, §8.4).
- For `⟨a | a²⟩`, a presentation of `ℤ/2`: `dehn n = ⌊n / 2⌋`.
- With `α` infinite the definition can return junk. In the presentation of the trivial group
  with generators `aₖ`, `k : ℕ`, and relators `aₖ^(2k+1)` and `aₖ^(2k+3)`, the word `aₖ` has area
  `2k + 1`: its exponent sum `1` is `x (2k+1) + y (2k+3)` only with `|x| + |y| ≥ 2k + 1`. The
  areas of the words of length `1` are unbounded, and `dehn 1 = 0` because
  `(⊤ : ℕ∞).toNat = 0`.

### 1.3 Presentations of a presented group and transport of area

For `rels : Set (FreeGroup α)` define the *standard presentation* of `PresentedGroup rels`, a
`Group.Presentation (PresentedGroup rels) α` with generators `PresentedGroup.of` and relators
`rels`. Prove:
- **more relators**: if `P` and `Q` are presentations of `G` with the same generating family and
  `P.rel ⊆ Q.rel`, then `Q.area w ≤ P.area w`;
- **transport of area**: let `P : Group.Presentation G α`, `Q : Group.Presentation H β` and
  `φ : FreeGroup α →* FreeGroup β` with `Q.area (φ r) ≤ M` for all `r ∈ P.rel`, `M : ℕ`. Then
  `Q.area (φ w) ≤ M * P.area w` for all `w ∈ P.lift.ker`;
- **transport of length**: if `FreeGroup.norm (φ (FreeGroup.of a)) ≤ K` for all `a`, then
  `FreeGroup.norm (φ w) ≤ K * FreeGroup.norm w`.

*Needs:* §1.1; Mathlib `PresentedGroup`, `PresentedGroup.of`, `FreeGroup.lift`, `FreeGroup.norm`.

**Checks.**

- The inequality for more relators can be strict: adding the relator `a⁵` to `⟨a | a², a³⟩`
  lowers the area of `a⁵` from `2` to `1`.
- In the transport of area the hypothesis is on relators only: for `φ = id` it reads
  `Q.area r ≤ M`.
- The transport of area is false outside the kernel when `M = 0`: for `P = Q = ⟨a | ⟩` and
  `φ = id`, the word `a` has `Q.area a = ⊤` and `0 * P.area a = 0` in `ℕ∞`.

### Dependencies

Mathlib `Group.Presentation`, `FreeGroup.norm`, `PresentedGroup`.

## Layer 2: comparison of functions

### 2.1 The relations `≼` and `≃`

For `f g : ℕ → ℕ` define
- `Group.DehnLE f g`: there is `C : ℕ` with `f n ≤ C * g (C * n + C) + C * n + C` for all `n`;
- `Group.DehnEquiv f g`: `DehnLE f g` and `DehnLE g f`.

Prove:
- `DehnLE f f` for monotone `f`; `f ≤ g` pointwise implies `DehnLE f g` when `f` or `g` is
  monotone;
- for monotone `g`, the set of constants `C` that work is upward closed;
- transitivity (`DehnLE.trans`): `DehnLE f g` and `DehnLE g h` imply `DehnLE f h` when `h` is
  monotone;
- hence `DehnEquiv` is an equivalence relation on monotone functions;
- `DehnLE f 0` iff `f n ≤ C * n + C` for some `C` and all `n`; hence all functions of at most
  linear growth are equivalent to each other and to `0` (clayMargalit17, Office Hour 8,
  Exercise 11);
- if `g` is monotone and `f n ≤ C * g (C * n + C) + C * n + C` for all `n ≥ n₀`, then
  `DehnLE f g`.

*Needs:* Mathlib `Monotone`.

**Checks.**

- `n ↦ n` and `n ↦ 0` are equivalent; `n ↦ n ^ 2` and `n ↦ n` are not.
- `n ↦ n ^ 2 + 5 * n` and `n ↦ 3 * n ^ 2` are equivalent.
- Reflexivity needs monotonicity. Let `f n = n ^ 2` for odd `n` and `f n = 0` for even `n`. For
  odd `n` the number `C * n + C` is even, so the inequality of `DehnLE f f` reads
  `n ^ 2 ≤ C * n + C`, which fails for odd `n > C + 1`. So `DehnLE f f` is false.
- Transitivity needs the last function to be monotone; a monotone middle function is not
  enough. Let `g 0 = 0` and `g m = k * k !` for `k ! ≤ m < (k + 1) !`, let
  `f n = g (n + 1) + n + 1`, and let `h m = g (m - 1) - m` with truncated subtraction. Then `f`
  and `g` are monotone, and `DehnLE f g` and `DehnLE g h` hold with `C = 1`. For every `C` the
  inequality of `DehnLE f h` fails at `n = C ! - 1`: there `h (C * n + C) = 0`, so the right
  side is `C * C !`, while `f n = (C + 1) !` for `C ≥ 1` and `f 0 = 2` for `C = 0`.

### 2.2 Polynomials and exponentials

Prove:
- for natural numbers `a, b ≥ 1`: `DehnLE (· ^ a) (· ^ b)` iff `a ≤ b`;
- for natural numbers `a, b ≥ 2`: `DehnEquiv (a ^ ·) (b ^ ·)`;
- for every `k`: `DehnLE (· ^ k) (2 ^ ·)`, and not `DehnLE (2 ^ ·) (· ^ k)`;
- `DehnEquiv (fun n ↦ n ^ 2 * 2 ^ n) (2 ^ ·)`.

*Needs:* §2.1.

**Checks.**

- `n ↦ n ^ 0 = 1` and `n ↦ n` are equivalent, so the first item needs `a, b ≥ 1`.
- `3 ^ n ≤ 2 ^ (2 * n)` gives `DehnLE (3 ^ ·) (2 ^ ·)` with `C = 2`.

### Dependencies

None beyond Mathlib's order on `ℕ`.

## Layer 3: invariance

### 3.1 Change of presentation

Prove the **comparison lemma** (`dehn_dehnLE_of_hom`). Let `P : Group.Presentation G α` and
`Q : Group.Presentation H β` with `α`, `β` finite and `P.rel` finite, and let
`φ : FreeGroup β →* FreeGroup α`, `ψ : FreeGroup α →* FreeGroup β` satisfy
- `φ w ∈ P.lift.ker` for `w ∈ Q.lift.ker`, and `ψ r ∈ Q.lift.ker` for `r ∈ P.rel`;
- `(FreeGroup.of b)⁻¹ * ψ (φ (FreeGroup.of b)) ∈ Q.lift.ker` for all `b : β`.

Then `Group.DehnLE Q.dehn P.dehn`.

Deduce:
- **Independence** (`dehnEquiv_dehn`). Two finite presentations of the same group have equivalent
  Dehn functions (clayMargalit17, Theorem 8.6).
- **Retracts.** If `i : H →* G` and `p : G →* H` satisfy `p ∘ i = id`, then for finite
  presentations `Q` of `H` and `P` of `G`, `Group.DehnLE Q.dehn P.dehn`.
- **Isomorphism.** Finite presentations of isomorphic groups have equivalent Dehn functions.

Define `Group.IsDehnFunction G f`, for a group `G` and `f : ℕ → ℕ`: there are `n`, a presentation
`P : Group.Presentation G (Fin n)` with `P.rel` finite, and `Group.DehnEquiv P.dehn f`. Prove,
for monotone `f`, that it then holds for every finite presentation of `G`, and that it depends on
`f` only up to `DehnEquiv` among monotone functions.

*Proof sketch of the lemma.* Put `M₁ = max_{r ∈ P.rel} Q.area (ψ r)`,
`M₂ = max_b Q.area ((of b)⁻¹ * ψ (φ (of b)))` and `K = max_b norm (φ (of b))`, a maximum over the
empty set being `0`. For `w ∈ Q.kerBall n` write `w = (w * (ψ (φ w))⁻¹) * ψ (φ w)`. By induction
on the reduced word of `w`, using invariance of area under conjugation,
`Q.area (w * (ψ (φ w))⁻¹) ≤ M₂ * norm w`. By §1.3,
`Q.area (ψ (φ w)) ≤ M₁ * P.area (φ w) ≤ M₁ * P.dehn (K * n)`.

*Needs:* §§1.2–1.3, 2.1; Mathlib
`Group.Presentation.isFinitelyPresented_iff_exists_finite_presentation`.

**Checks.**

- For `P = ⟨a | ⟩` and `Q = ⟨a, b | b⟩`: `P.dehn = 0`, `Q.dehn n = n`, and the two are equivalent.
- `Group.IsDehnFunction G f` implies that `G` is finitely presented.
- The trivial group is a retract of every group, and its Dehn functions are the functions of at
  most linear growth.

### 3.2 Short relators

For a generating family `P : Group.Generators G α` with `α` finite prove that `G` is finitely
presented iff there is `k` such that `P.lift.ker` is the normal closure of
`{w ∈ P.lift.ker | FreeGroup.norm w ≤ k}`, and that the presentation with these relators,
`Group.Generators.presentationOfNormLE P k` (a proposed name), is then finite.

*Needs:* Mathlib `Group.Generators`, `Group.Presentation`, `Group.IsFinitelyPresented`,
`FreeGroup.norm`; Tau Ceti `Group.IsFinitelyPresented.isFinitelyNormallyGenerated_ker`.

**Checks.**

- For `ℤ²` with its standard generating family, `k = 4` works and `k = 3` does not: the kernel
  contains no nontrivial reduced word of length less than `4`.

### 3.3 Quasi-isometry invariance

Prove: if `G` and `H` are finitely generated groups that are quasi-isometric in the sense of
CoarseGeometryOfGroupsDictionary §1.4, and `G` is finitely presented, then `H` is finitely
presented, and `Group.IsDehnFunction G f` implies `Group.IsDehnFunction H f` for monotone `f`
(clayMargalit17, Theorem 8.7; alonso90).

*Proof sketch.* Let `P`, `Q` be finite generating families of `G`, `H`, let `u : H → G` be a
quasi-isometry of the word metrics with coarse inverse `v`, and fix for each pair `g, g'` of `G` a
`P`-geodesic word `γ(g, g')` for `g⁻¹ g'`, with `γ(g', g) = γ(g, g')⁻¹`. The *transfer* of a word
`b₁ ⋯ bₙ` in the letters of `Q`, read from `h ∈ H`, is the product of the words
`γ(u(h b₁ ⋯ bᵢ₋₁), u(h b₁ ⋯ bᵢ))`. It is unchanged by free reduction, so it is a function
`T_h : FreeGroup β → FreeGroup α`, with `T_h (w * w') = T_h w * T_{h · w} w'`; it maps
`Q.lift.ker` to `P.lift.ker`, multiplicatively, and maps a conjugate `x * r * x⁻¹` of
`r ∈ Q.lift.ker` to a conjugate of `T_{h · x} r`. If `A` bounds the distance from `u h` to `u h'`
for `h`, `h'` at distance at most `1`, the norm of `T_h w` is at most `A * norm w`. Define the
transfer `T'` from `G` to `H` in the same way with `v`, with constant `B`. By §3.2 take for the
relators of `P` the elements of its kernel of norm at most some `k`. Then for `w ∈ Q.lift.ker` the
word `T'_{u 1} (T_1 w)` is a product of `area (T_1 w)` conjugates of elements of `Q.lift.ker` of
norm at most `B * k`, for `B` does not depend on where a relator is read from. Let `D` bound the
distance from `h` to `v (u h)`, and let `p_h` be a word of norm at most `D` for `h⁻¹ * v (u h)`. For
a letter `b`, a generator or its inverse, the word `b * p_{h · b} * (T'_{u h} (T_h b))⁻¹ * p_h⁻¹` is
in `Q.lift.ker` and has norm at most `1 + 2 * D + A * B`. Take these words along `w`, from the last
letter to the first, each conjugated by the prefix of `w` before its letter: their product is
`w * (p_1 * T'_{u 1} (T_1 w) * p_1⁻¹)⁻¹`. So the elements of `Q.lift.ker` of norm at most
`max (B * k) (1 + 2 * D + A * B)` normally generate it, `H` is finitely presented, and with these
relators `Q.dehn n ≤ n + P.dehn (A * n)`. Exchanging `G` and `H` gives the other comparison, and
§3.1 passes to every finite presentation.

*Needs:* §§3.1–3.2; CoarseGeometryOfGroupsDictionary §§1.2, 1.4.

**Checks.**

- A finite-index subgroup of a finitely presented group is finitely presented, with an equivalent
  Dehn function (QuasiIsometries §5.2).
- `ℤ` and `ℤ²` have the inequivalent Dehn functions `0` and `n²` (§§5.1, 5.3), so they are not
  quasi-isometric.

### Dependencies

Layers 1–2; CoarseGeometryOfGroupsDictionary §§1.2, 1.4; Mathlib `Group.Generators`,
`Group.IsFinitelyPresented`; Tau Ceti `Group.IsFinitelyPresented.isFinitelyNormallyGenerated_ker`.

## Layer 4: lower bounds from cocycles

Throughout, `P : Group.Presentation G α`, `ρ : Representation ℤ G V`, and `f : FreeGroup α → V` is
a 1-cocycle for the representation `w ↦ ρ (P.lift w)` of the free group. For `c` in the group ring
`MonoidAlgebra ℤ G` write `c • v` for `ρ.asAlgebraHom c v`, and `‖c‖₁` for the sum of the absolute
values of the coefficients of `c` (of `c.coeff`, a finitely supported function `G →₀ ℤ`).

### 4.1 Cocycles on the kernel and chains

Prove:
- for `w, w' ∈ P.lift.ker`: `f (w * w') = f w + f w'` and `f w⁻¹ = -f w`;
- for `w ∈ P.lift.ker` and every `u`: `f (u * w * u⁻¹) = ρ (P.lift u) (f w)`;
- **chains**: if `P.IsConjRelDecomp w l`, there is a finitely supported
  `c : P.rel →₀ MonoidAlgebra ℤ G` with `∑ r, ‖c r‖₁ ≤ l.length` and `f w = ∑ r, c r • f r`. The
  family `c` is obtained from a choice, for each entry of `l`, of a relator `r`, a sign `ε` and a
  conjugating element `u`: the entry contributes `ε` times the group element `P.lift u` to `c r`.
  In particular `c` does not depend on `V`, `ρ` or `f`.

*Needs:* §1.1; Mathlib `groupCohomology.cocycles₁`, `Representation.asAlgebraHom`,
`MonoidAlgebra`.

**Checks.**

- For the trivial representation on `ℤ` and the presentation `⟨a, b | b⟩`, the cocycle with
  `f a = 0`, `f b = 1` is the exponent sum of `b`, and the chain identity is the bound of §1.1.
- Two decompositions of one word can have different chains: in `⟨a | a², a³⟩`,
  `a⁶ = (a²)³ = (a³)²`.

### 4.2 The injectivity criterion

Prove (`le_area_of_injective`): suppose the map `(P.rel →₀ MonoidAlgebra ℤ G) → V`,
`c ↦ ∑ r, c r • f r`, is injective. If `w ∈ P.lift.ker` and `f w = ∑ r, c r • f r`, then
`∑ r, ‖c r‖₁ ≤ P.area w`. `Suggested.lean` states it with the representation given as a
`DistribMulAction G V`, the cocycle identity written out, and `MonoidAlgebra ℤ G` unfolded to
`G →₀ ℤ`, so that `c r • f r` is the sum of the `c r g • g • f r` over `g`.

Define the **Fox cocycle** of `P` at `x`, for `x : α`: the 1-cocycle with values in
`MonoidAlgebra ℤ G`, for left multiplication through `P.lift`, taking the value `1` at
`FreeGroup.of x` and `0` at the other generators; it is Tau Ceti's `Representation.freeCocycle`
for Mathlib's `Representation.leftRegular`. In Fox's notation it is the image of `∂w/∂x` in the
group ring. Prove that right multiplication by `g - 1` on `MonoidAlgebra ℤ G` is injective when
`g` has infinite order.

(gersten92, where `‖·‖₁` of the chain is the abelianized isoperimetric function; fox53.)

*Needs:* §4.1; Mathlib `Representation.leftRegular`; Tau Ceti `Representation.freeCocycle`,
`Representation.freeCocycle_mul`, `Representation.freeCocycle_of`.

**Checks.**

- The Fox cocycle at `a` has the value `1 - [a b a⁻¹]` at `a b a⁻¹ b⁻¹`, the group element being
  the image in `G`.
- Injectivity is needed: for `⟨a | a², a³⟩` every cocycle has `f(a⁶) = 3 f(a²) = 2 f(a³)`. The
  family with `3` at the relator `a²` satisfies the equation, and `3 > area(a⁶) = 2`.
- In a group with an element `g ≠ 1` of finite order `m`, `(1 + g + ⋯ + g^(m-1)) (g - 1) = 0`.

### Dependencies

Layer 1; Mathlib `groupCohomology.cocycles₁`, `Representation`; Tau Ceti
`Representation.freeCocycle`.

## Layer 5: examples

### 5.1 Presentations without relators

Prove that a presentation `P` with `P.rel = ∅` has `P.area w = ⊤` for `w ≠ 1` and `P.dehn = 0`
(`dehn_eq_zero_of_rel_eq_empty`), for every index type `α`, finite or not, and that
`Group.IsDehnFunction (FreeGroup (Fin n)) 0` for every `n`.

*Needs:* §§1.2, 3.1.

**Checks.**

- `Group.IsDehnFunction ℤ f` holds for multiplicative `ℤ` iff `f` has at most linear growth. No
  hypothesis on `f` is needed: by §2.1 the functions of at most linear growth are equivalent to
  each other, and `DehnLE f g` with `g` of at most linear growth gives the same for `f`.

### 5.2 Finite groups

Prove that for a finite group `G` the presentation with generators the elements of `G` and
relators `of g * of h * (of (g * h))⁻¹` is a presentation of `G` through Mathlib's
`FreeGroup.prod`, with `dehn n ≤ 3 * n`. Deduce `Group.IsDehnFunction G 0`
(`isDehnFunction_zero_of_finite`; clayMargalit17, Office Hour 8, Exercise 3).

*Proof sketch.* Replacing a letter `(of g)⁻¹` by `of g⁻¹` costs two relators, one of them the
relator `of 1 * of 1 * (of 1)⁻¹`; a word of `n` letters `of gᵢ` is then merged to `of 1` by
`n - 1` relators, and `of 1` has area `1`.

*Needs:* §§1.2, 3.1; Mathlib `FreeGroup.prod`.

**Checks.**

- For the trivial group this is the presentation `⟨e | e⟩`, with `dehn n = n`.

### 5.3 The free abelian group of rank two

Let `P` be the presentation of `Multiplicative (ℤ × ℤ)` with generators `a ↦ (1, 0)`,
`b ↦ (0, 1)`, indexed by `Fin 2`, and the relator `a * b * a⁻¹ * b⁻¹`. Prove:
- it is a presentation: the kernel of `FreeGroup (Fin 2) →* Multiplicative (ℤ × ℤ)` is the normal
  closure of the commutator of the generators;
- `P.area (aⁿ * bⁿ * a⁻ⁿ * b⁻ⁿ) = n ^ 2` (`area_commutator_pow`);
- `P.dehn n ≤ n ^ 2 / 4`, and `k ^ 2 ≤ P.dehn (4 * k)`;
- `Group.IsDehnFunction (Multiplicative (ℤ × ℤ)) (· ^ 2)`.

`Suggested.lean` states the second item and `Group.DehnEquiv P.dehn (· ^ 2)`
(`dehnEquiv_dehn_sq`) for every `P : Group.Presentation G (Fin 2)` with
`P.rel = {a * b * a⁻¹ * b⁻¹}`, where `a` and `b` are the generators `0` and `1` of the free group;
with the first item this gives the last.

*Proof sketch.* For the lower bound apply §4.2 to the Fox cocycle at `a`: its value at the relator
is `1 - b`, right multiplication by which is injective, and its value at `aⁿ bⁿ a⁻ⁿ b⁻ⁿ` is
`(1 + a + ⋯ + aⁿ⁻¹)(1 - bⁿ) = c (1 - b)` with `c = ∑_{i, j < n} aⁱ bʲ`, of norm `n²`. For the upper
bounds, exchanging two adjacent letters `a^{±1}`, `b^{±1}` multiplies by one conjugate of the
relator or of its inverse; a word of length `n` in the kernel has `p` letters `a^{±1}` and `q`
letters `b^{±1}` with `p + q ≤ n`, and is sorted by at most `p q ≤ n²/4` exchanges, after which
it is freely trivial. (clayMargalit17, Office Hour 8, §8.2 and Exercise 5.)

*Needs:* §§1.2, 3.1, 4.2; Mathlib `Group.Abelianization`, `FreeGroup.lift`.

**Checks.**

- `area(a b a⁻¹ b⁻¹) = 1` and `area(a² b a⁻² b⁻¹) = 2`.
- `dehn 4 = 1`: the reduced words of length at most `4` in the kernel are `1` and the eight
  conjugates and inverses of the relator of length `4`.

### 5.4 The Baumslag–Solitar group `BS(1, 2)`

Define `BaumslagSolitar m n` (a proposed name), for integers `m, n`, as the group presented by
generators `a`, `s`, indexed by `Fin 2`, and the relator `s⁻¹ * a ^ m * s * a ^ (-n)`, with its
standard presentation (§1.3). Tau Ceti has the relator
`TauCeti.GraphOfGroups.baumslagSolitarRelator m n : FreeGroup Bool`, the word
`t * a ^ n * t⁻¹ * a ^ (-m)` with `a = false` and `t = true`, and results on the group it
presents. With `s` for `t`, the relator here is a conjugate of the inverse of that one, so the
two presentations have the same normal closure and the same areas; the copy over `Fin 2` is the
index type that `Group.IsDehnFunction` asks for. For `(m, n) = (1, 2)` prove:
- there is a homomorphism to `GL (Fin 2) ℚ` with `a ↦ !![1, 1; 0, 1]` and `s ↦ !![1/2, 0; 0, 1]`;
  hence `a` has infinite order and the elements `aⁱ * s⁻ʲ`, for `i : ℤ` and `j : ℕ`, are pairwise
  distinct;
- for `wₖ = [s⁻ᵏ a sᵏ, a]`, of norm `4k + 4` for `k ≥ 1`: `2 ^ (k + 1) - 2 ≤ area wₖ`;
- `dehn n ≤ n ^ 2 * 2 ^ n`;
- `Group.IsDehnFunction (BaumslagSolitar 1 2) (2 ^ ·)` (clayMargalit17, Theorem 8.8).

`Suggested.lean` states `Group.DehnEquiv P.dehn (2 ^ ·)` (`dehnEquiv_dehn_two_pow`) for every
`P : Group.Presentation G (Fin 2)` with `P.rel = {s⁻¹ * a * s * a⁻²}`, where `a` and `s` are the
generators `0` and `1` of the free group; for the standard presentation of `BaumslagSolitar 1 2`
this gives the last item.

*Proof sketch.* Lower bound: apply §4.2 to the Fox cocycle at `s`. Its value at the relator is
`s⁻¹ a - s⁻¹ = s⁻¹ (a - 1)`, and right multiplication by it is injective because `a` has infinite
order. With `eₖ` defined by `e₀ = 0` and `eₖ = s^{-(k-1)} + (1 + a^(2^(k-1))) eₖ₋₁`, the value at
`s⁻ᵏ a sᵏ a^(-2ᵏ)` is `eₖ s⁻¹ (a - 1)` and the value at `wₖ` is `(1 - a) eₖ s⁻¹ (a - 1)`; `eₖ` is a
sum of `2ᵏ - 1` distinct elements `aⁱ s⁻ʲ` with `i` even, and `a eₖ` is a sum of as many with `i`
odd. Upper bound: `a s = s a²` and `s⁻¹ a = a² s⁻¹` each cost one relator. Moving every `s` to the
left and every `s⁻¹` to the right of the letters `a^{±1}`, cancelling `s⁻¹ s`, doubles each letter
`a^{±1}` at most once for each of the at most `n` letters `s^{±1}`, and ends with `sᵖ a^M s⁻ᵖ`,
where `M = 0` because `a` has infinite order.

*Needs:* §§1.2–1.3, 2.2, 3.1, 4.2; Mathlib `PresentedGroup`, `Matrix.GeneralLinearGroup`.

**Checks.**

- `w₁ = [s⁻¹ a s, a]` has norm `8` and area at least `2`; it equals
  `r * (a r⁻¹ a⁻¹)` for the relator `r = s⁻¹ a s a⁻²`, so its area is `2`.
- In `BaumslagSolitar 1 1`, which is `ℤ²`, the words `wₖ` have area `2k`, not exponential:
  `s⁻ᵏ a sᵏ = a` there.

### Dependencies

Layers 1–4; Mathlib `FreeGroup.prod`, `PresentedGroup`, `Matrix.GeneralLinearGroup`.

## Layer 6: the word problem

### 6.1 Bounded conjugating elements

Prove (`exists_isConjRelDecomp_norm_le`): let `P` have relators of norm at most `M`. If
`w ∈ P.lift.ker` and `P.area w = N`, then `w` is a product of at most `N` elements
`u * r * u⁻¹`, with `r ∈ P.symmRel` and `FreeGroup.norm u ≤ M * N + FreeGroup.norm w`.

This is the algebraic content of van Kampen's lemma: a product of `N` conjugates of relators is
the boundary word of a planar diagram with at most `N` faces and at most `M N + norm w` edges, and
each face is reached from the base point by a path in the diagram (lyndonSchupp77, Chapter V,
§1; cornulierTessera17, Lemma 2.D.2, with the same bound; gersten93, where it is the inequality
between isodiametric and isoperimetric functions).

*Needs:* §1.1; Mathlib `FreeGroup.norm`.

**Checks.**

- The bound is on a suitable decomposition, not on every one: `u * r * u⁻¹ * (u * r * u⁻¹)⁻¹` is a
  decomposition of `1` with two entries for every `u`.
- For `⟨a, b | b⟩` and `w = aᵏ b a⁻ᵏ`: `N = 1`, `M = 1`, and the conjugating element `aᵏ` has norm
  `k ≤ 1 + (2k + 1)`.

### 6.2 Recursive Dehn functions

Let `P : Group.Presentation G (Fin k)` with `P.rel` finite. Prove that the following are
equivalent (`computablePred_wordProd_eq_one_tfae`; clayMargalit17, Theorem 8.2):
1. the word problem is decidable: `ComputablePred fun l : List (Fin k × Bool) ↦ P.wordProd l = 1`;
2. there is `g : ℕ → ℕ` with `Computable g` and `P.dehn n ≤ g n` for all `n`;
3. `Computable P.dehn`.

*Proof sketch.* (1) to (3): list the reduced words of length at most `n`, keep those representing
the identity, and for each such word `w` test `N = 0, 1, 2, …` in turn: whether `w` is the product
of a list of `N` elements `u * r * u⁻¹` with `r ∈ P.symmRel` and `norm u ≤ M * N + norm w`, where
`M` bounds the norms of the relators. Each test is a finite search, by §6.1 the first `N` that
passes is `P.area w`, and there is one because `w` represents the identity. (3) to (2) is
immediate. (2) to (1): a word `w` of length `n` represents the identity iff it is a product of at
most `g n` conjugates `u * r * u⁻¹` with `norm u ≤ M * g n + n`, by §6.1, and these are finitely
many products, listed by Tau Ceti's `FreeGroup.wordsOverOfLengthLE`.

*Needs:* §§1.2, 6.1; Mathlib `Computable`, `ComputablePred`, `Group.Generators.wordProd`; Tau
Ceti `FreeGroup.primrec_reduce`, `FreeGroup.primrecPred_mk_eq_one`,
`FreeGroup.wordsOverOfLengthLE`.

**Checks.**

- For `⟨a, b | a b a⁻¹ b⁻¹⟩` all three statements hold, with `g n = n ^ 2`.
- Statement 1 concerns arbitrary words, reduced or not; the predicate is invariant under free
  reduction, which is primitive recursive.

### Dependencies

Layer 1; Mathlib `Computable`, `ComputablePred`; Tau Ceti's primitive recursive operations on
free-group words.

## Downstream consumers

- **HyperbolicGroups**: area and the Dehn function (§§1.1, 1.2), change of presentation and
  presentations by short relators (§§3.1, 3.2), for the theorem that a hyperbolic group `G` has
  `Group.IsDehnFunction G 0`, and §6.2 for its word problem.
- **RightAngledArtinGroups** and **ThompsonGroupF**: `Group.IsDehnFunction` is the form in which
  a quadratic Dehn function would be stated; both leave it out of scope.

## Scope and ownership

- **Owned here.** Area and the Dehn function of a presentation (Layer 1); the relations `≼` and
  `≃` (Layer 2); independence of the presentation, retracts, short relators, quasi-isometry
  invariance of finite presentability and of the Dehn function (Layer 3); chains and the cocycle
  lower bound (Layer 4); the Dehn functions of free groups, finite groups, `ℤ²` and `BS(1, 2)`,
  and the Baumslag–Solitar groups as presented groups (Layer 5); bounded conjugating elements and
  the equivalence with the word problem (Layer 6).
- **Supplied by Mathlib at the pin.** Presentations as data, finitely presented groups, presented
  groups, the norm on free groups, 1-cocycles, representations and group rings, computable
  functions and predicates.
- **Supplied by Tau Ceti.** Free cocycles with prescribed values on generators; primitive
  recursive operations on free-group words; that the kernel of a homomorphism from a finitely
  generated group onto a finitely presented group is finitely normally generated.
- **Left to CoarseGeometryOfGroupsDictionary.** Word metrics, quasi-isometries with their coarse
  inverses, change of generators and quasi-isometry of finitely generated groups.
- **Left to QuasiIsometries.** That a subgroup of finite index is quasi-isometric to the group,
  used in a Check of §3.3.
- **Left to HyperbolicGroups.** Dehn presentations, and the linear bound on the area in a
  hyperbolic group.
- **Not in scope.** Van Kampen diagrams as planar complexes, and the Cayley 2-complex
  (clayMargalit17, Lemmas 8.1 and 8.3, Theorem 8.4); the definitions here are the algebraic ones
  that those results identify with the diagrammatic ones, and §6.1 is the one consequence of
  diagrams that is used. The filling theorem for Riemannian manifolds (Theorem 8.5). The sharp
  bound `n²/16` for `ℤ²`. Dehn functions of nilpotent groups, of free abelian groups of higher
  rank, of the iterated Baumslag–Solitar groups and of Baumslag's group (Theorems 8.9–8.11), and
  the hydra groups. The gap between linear and quadratic Dehn functions, and that a group with a
  linear Dehn function is hyperbolic. Isodiametric and filling
  length functions beyond §6.1. Normal forms in Baumslag–Solitar groups and their description as
  HNN extensions.

## Exact supplier contracts

### From Mathlib

- `Group.Presentation`, `Group.Presentation.rel`, `Group.Presentation.ker_lift`,
  `Group.Presentation.lift_rel_eq_one`, `Group.Presentation.presentedGroupEquiv`,
  `Group.Presentation.isFinitelyPresented_iff_exists_finite_presentation`
  (`Mathlib/GroupTheory/Presentation.lean`).
- `Group.Generators`, `Group.Generators.lift` (`Mathlib/GroupTheory/Generators.lean`);
  `Group.Generators.wordProd` (`Mathlib/Geometry/Group/WordProd.lean`).
- `Group.IsFinitelyPresented`, `Subgroup.IsFinitelyNormallyGenerated`
  (`Mathlib/GroupTheory/FinitelyPresentedGroup.lean`).
- `PresentedGroup`, `PresentedGroup.of`, `PresentedGroup.mk`
  (`Mathlib/GroupTheory/PresentedGroup.lean`).
- `FreeGroup.norm`, `FreeGroup.norm_mul_le`, `FreeGroup.norm_inv_eq`
  (`Mathlib/GroupTheory/FreeGroup/Reduce.lean`); `FreeGroup.prod`.
- `Group.conjugatesOfSet`, `Subgroup.normalClosure`
  (`Mathlib/Algebra/Group/Subgroup/Basic.lean`).
- `groupCohomology.cocycles₁`, `groupCohomology.mem_cocycles₁_iff`
  (`Mathlib/RepresentationTheory/Homological/GroupCohomology/LowDegree.lean`);
  `Representation.asAlgebraHom`, `Representation.leftRegular`
  (`Mathlib/RepresentationTheory/Basic.lean`); `MonoidAlgebra`.
- `Computable` (`Mathlib/Computability/Partrec.lean`), `ComputablePred`
  (`Mathlib/Computability/RE.lean`).
- `Matrix.GeneralLinearGroup` (`Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean`).

### From Tau Ceti

- `Representation.freeCocycle`, `Representation.freeCocycle_mul`, `Representation.freeCocycle_of`
  (`TauCeti/RepresentationTheory/Homological/GroupCohomology/PresentedGroup.lean`).
- `Group.IsFinitelyPresented.isFinitelyNormallyGenerated_ker`
  (`TauCeti/GroupTheory/FinitelyPresentedGroup.lean`).
- `FreeGroup.primrec_reduce`, `FreeGroup.primrecPred_mk_eq_one`, `FreeGroup.wordsOverOfLengthLE`
  (`TauCeti/GroupTheory/FreeGroup/Computability.lean`).

### From CoarseGeometryOfGroupsDictionary

- §1.2: quasi-isometries, as coarse Lipschitz maps with a coarse Lipschitz coarse inverse.
- §1.4: the word metric of a generating family; the change of generators, which bounds the word
  length for one family by a multiple of that for a finite one; quasi-isometry of finitely
  generated groups, which does not depend on the finite families.

Both are consumed in §3.3.

### From other roadmaps

- **QuasiIsometries**, §5.2: a subgroup of finite index is quasi-isometric to the group; cited in
  a Check of §3.3.

## References

- **clayMargalit17.** M. Clay and D. Margalit (eds.), *Office Hours with a Geometric Group
  Theorist*, Princeton University Press (2017). Office Hour 8 (T. Riley, *Dehn functions*):
  Theorems 8.2, 8.6, 8.7 and 8.8, Exercises 3, 5 and 11.
- **alonso90.** J. M. Alonso, *Inégalités isopérimétriques et quasi-isométries*, C. R. Acad. Sci.
  Paris Sér. I Math. 311 (1990), 761–764.
- **cornulierTessera17.** Y. Cornulier and R. Tessera, *Geometric presentations of Lie groups and
  their Dehn functions*, Publ. Math. Inst. Hautes Études Sci. 125 (2017), 79–219
  (<https://arxiv.org/abs/1310.5373>); numbered as in the version at
  <https://www.normalesup.org/~cornulier/liedehn.pdf>.
- **fox53.** R. H. Fox, *Free differential calculus. I. Derivation in the free group ring*, Ann.
  of Math. 57 (1953), 547–560.
- **gersten92.** S. M. Gersten, *Dehn functions and `l₁`-norms of finite presentations*, in
  *Algorithms and Classification in Combinatorial Group Theory*, MSRI Publ. 23, Springer (1992),
  195–224.
- **gersten93.** S. M. Gersten, *Isoperimetric and isodiametric functions of finite
  presentations*, in *Geometric Group Theory, Vol. 1*, London Math. Soc. Lecture Note Ser. 181,
  Cambridge University Press (1993), 79–96.
- **lyndonSchupp77.** R. C. Lyndon and P. E. Schupp, *Combinatorial Group Theory*, Springer
  (1977), Chapter V, §1 (diagrams).
- **Existing formalization.** H. L. Su and J. Springer,
  `Mathlib/Geometry/Group/DehnFunction.lean`, in a Mathlib pull request
  (<https://github.com/leanprover-community/mathlib4/pull/42005>): the definitions and lemmas of
  §§1.1–1.2.

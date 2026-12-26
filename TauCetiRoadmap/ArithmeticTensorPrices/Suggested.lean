module

public import Mathlib.Analysis.SpecialFunctions.Log.Base
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.NumberTheory.NumberField.Completion.FinitePlace
public import Mathlib.NumberTheory.NumberField.Completion.InfinitePlace
public import Mathlib.NumberTheory.NumberField.Discriminant.Defs
public import Mathlib.NumberTheory.Zsqrtd.GaussianInt
public import TauCeti.Algebra.Module.ZLattice.Dual
public import TauCeti.LinearAlgebra.CoordTensor.Basic
public import TauCeti.NumberTheory.NumberField.Global.Places.Basic

/-!
# Arithmetic tensor prices: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need.

Tensors are Tau Ceti's coordinate tensors `TauCeti.CoordTensor K ι` (Kronecker product `*`). As in
SpectralPointsOfPlacedTensors, a tensor on a finite set `S` of sites is a coordinate tensor whose
parties are the points of `S`: a placed tensor with its legs grouped at their sites. A function of
placed tensors (a flexible or local price, README 8.3–8.4) is therefore a family of functions on
the tensors on the finite sets of sites, invariant under padding, and the block families of
README 8.2 are read on the grouped indices. A matrix at two sites `a ≠ b` is `ofMatrix`.
`IsNonzero`, `pad` and `flatRank` restate the definitions of SpectralPointsOfPlacedTensors 1.1 and
AsymptoticSpectra 3.2, which a roadmap file cannot import.

At a finite place `v` of a number field the statements use Tau Ceti's degree-normalised absolute
value `TauCeti.GlobalNumberFields.normAbs`, which is `|·|_v ^ n_v` in the notation of the README.
A sample at exponent `t` in the README (`u ∘ ι = |·|_v ^ t`) is an `IsSample` at exponent
`e = t / n_v`, and a bound `|y|_v ≤ 2^(n a_v)` of the README is `normAbs v y ≤ 2^(n b_v)` with
`b_v = n_v a_v`. At the finite places of the adelic covering the radii are read in the normalised
absolute value of the completion, `|·|_v ^ (n_v [K : ℚ])`.

Stated here:

* transference for additive subgroups (README 1.2, `exists_mem_norm_sub_le_of_forall_dual`);
* the adelic covering (README 2.5, `exists_mem_closedBalls`);
* ranks under two errors (README 3.3(a), `le_rank_of_add_add_eq_one`);
* the modularity of flattening ranks (README 4.2, `flatRank_le_of_dyadicLE`);
* the cut prices are local prices (README 8.4, `isLocalPrice_cutPrice`);
* forced values on matrices (README 10.2(a), `IsLocalPrice.apply_ofMatrix`);
* the archimedean obstruction and the height inequality on matrices (README 11.2(b),
  `IsLocalPrice.hasArchObstruction_ofMatrix`, `IsLocalPrice.heightInequality_ofMatrix`);
* the cut samples (README 12.1, `exists_isSample_cutPrice`);
* the lower bound for every choice of samples on matrices (README 12.2,
  `sum_div_add_arch_ge_of_isSample`).

Every headline theorem of the roadmap is statable at the pins and is stated. The other targets of
the README (among them the forms of 1.3–1.5 and 2.1–2.4, the crossing rule of Layer 5, tables and
block discounts, the laws of Layer 9, the statements on geometric prices, the cases of 11.2(a),
11.2(c) and 11.3, the bullets of 12.2 other than the one on matrices, and 12.3) are not restated
here.
-/

@[expose] public section

noncomputable section

open TauCeti Filter IsDedekindDomain NumberField
open scoped RealInnerProductSpace NumberField Matrix

namespace TauCetiRoadmap.ArithmeticTensorPrices

/-! ## Layer 1: Transference for additive subgroups -/

/-- README 1.2, transference for subgroups: let `E` be a real inner product space of dimension
`n ≥ 1`, `Γ ⊆ E` an additive subgroup (neither discrete nor spanning in general), `x ∈ E` and
`H > 0`. If `⟪y, x⟫` lies within `1/8` of an integer for every `y` in the dual group `Γ*` with
`‖y‖ ≤ H`, then some `z ∈ Γ` has `‖x - z‖ ≤ n² / H`. -/
theorem exists_mem_norm_sub_le_of_forall_dual {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] (hE : 1 ≤ Module.finrank ℝ E)
    (Γ : Submodule ℤ E) (x : E) {H : ℝ} (hH : 0 < H)
    (h : ∀ y ∈ ZLattice.dual Γ, ‖y‖ ≤ H → ∃ k : ℤ, |⟪y, x⟫ - k| ≤ 1 / 8) :
    ∃ z ∈ Γ, ‖x - z‖ ≤ (Module.finrank ℝ E : ℝ) ^ 2 / H := by
  sorry

/-! ## Layer 2: Places and heights in the degree normalisation -/

/-- README 2.5, covering by adelic balls: let `K` be a number field of degree `r`. Take at every
finite place `v` a closed ball of `K_v` of centre `c v` and radius `R v`, a nonzero value of the
normalised absolute value of `K_v`, the ball being the ring of integers of `K_v` (`R v = 1` and
`‖c v‖ ≤ 1`) at almost all `v`, and at every infinite place `w` a closed ball of `K_w` of centre
`c' w` and radius `R' w > 0`. If `r^r · |d_K| ≤ ∏_v R v · ∏_w (R' w)^(mult w)`, some `y ∈ K` lies
in every ball. With `2^(ρ_v)` the radius in the absolute value `|·|_v` extending that of `ℚ_p`
or `ℝ`, the hypothesis is `Σ_v n_v ρ_v ≥ log₂ (r · |d_K|^(1/r))`. -/
theorem exists_mem_closedBalls {K : Type*} [Field K] [NumberField K]
    (c : ∀ v : HeightOneSpectrum (𝓞 K), v.adicCompletion K)
    (c' : ∀ w : InfinitePlace K, w.Completion)
    (R : HeightOneSpectrum (𝓞 K) → ℝ) (R' : InfinitePlace K → ℝ)
    (hR : ∀ v, ∃ y : v.adicCompletion K, y ≠ 0 ∧ ‖y‖ = R v) (hR' : ∀ w, 0 < R' w)
    (hcof : ∀ᶠ v in cofinite, R v = 1 ∧ ‖c v‖ ≤ 1)
    (hρ : (Module.finrank ℚ K : ℝ) ^ Module.finrank ℚ K * |(discr K : ℝ)| ≤
      (∏ᶠ v, R v) * ∏ w, R' w ^ w.mult) :
    ∃ y : K, (∀ v, ‖(y : v.adicCompletion K) - c v‖ ≤ R v) ∧
      ∀ w, ‖(y : w.Completion) - c' w‖ ≤ R' w := by
  sorry

/-! ## Layer 3: Integral determinants under two errors -/

/-- README 3.1: for an integer `P ≥ 0`, complex numbers `x` and `y` are `P`-close if
`x - y = 2^P g + e` with `g` a Gaussian integer and `|e| ≤ 2^(-P)`. -/
def IsPClose (P : ℕ) (x y : ℂ) : Prop :=
  ∃ (g : GaussianInt) (e : ℂ), x - y = 2 ^ P * GaussianInt.toComplex g + e ∧
    ‖e‖ ≤ (2 : ℝ) ^ (-(P : ℝ))

/-- README 3.1: a rational number is dyadic if its denominator is a power of `2`. -/
def IsDyadic (x : ℚ) : Prop :=
  ∃ k : ℕ, x.den = 2 ^ k

/-- README 3.1: a dyadic rational has height at most `h` if its denominator and its absolute value
are at most `2^h`. -/
def IsDyadicOfHeight (h : ℝ) (x : ℚ) : Prop :=
  IsDyadic x ∧ (x.den : ℝ) ≤ 2 ^ h ∧ |(x : ℝ)| ≤ 2 ^ h

/-- README 3.3(a), the rank under a small and a divisible error: let `p ≥ 2`, `N ≥ 0`, `b ≥ 0`
and `q ≥ 1` be integers and `I_N = Z + G + E` with `Z ∈ p^(-b) · M_N(ℤ)`, `G ∈ p^q · M_N(ℤ)` and
`ε₁ = Σ_(i,j) |E_ij| < 1`. Then `rank Z ≥ (q N - ε₁ log_p e) / (q + b)`. -/
theorem le_rank_of_add_add_eq_one {p N b q : ℕ} (hp : 2 ≤ p) (hq : 1 ≤ q)
    {Z G E : Matrix (Fin N) (Fin N) ℝ} (hsum : Z + G + E = 1)
    (hZ : ∀ i j, ∃ k : ℤ, Z i j = k / (p : ℝ) ^ b)
    (hG : ∀ i j, ∃ k : ℤ, G i j = (p : ℝ) ^ q * k)
    (hE : ∑ i, ∑ j, |E i j| < 1) :
    ((q : ℝ) * N - (∑ i, ∑ j, |E i j|) * Real.logb p (Real.exp 1)) / (q + b) ≤ Z.rank := by
  sorry

/-! ## Layer 4: The two-error comparison -/

/-- The flattening rank of AsymptoticSpectra 3.2, restated: the rank of the matrix whose rows are
indexed by the indices of the parties in `S`, whose columns are indexed by those of the other
parties, and whose entries are the coordinates of `t`. -/
def flatRank {F ι : Type*} [Field F] [DecidableEq ι] (S : Finset ι) (t : CoordTensor F ι) :
    ℕ :=
  (Matrix.of fun (x : ∀ p : {p // p ∈ S}, Fin (t.dim p))
      (y : ∀ p : {p // p ∉ S}, Fin (t.dim p)) =>
    t.coeff ((Equiv.piEquivPiSubtypeProd (· ∈ S) (fun p => Fin (t.dim p))).symm (x, y))).rank

/-- README 4.1, the comparison `X ⪯₂ Y` of tensors with dyadic entries: for every `ε > 0` and
every integer `c ≥ 1` there is `C` such that, for all large `n`, `X^⊗n` is `(c n)`-close to an
ordinary sum of at most `2^(ε n)` restrictions of `Y^⊗n` by matrices with dyadic entries of height
at most `C n`, one matrix per party. -/
def DyadicLE {J : Type*} [Fintype J] [DecidableEq J] (X Y : CoordTensor ℚ J) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ c : ℕ, 1 ≤ c → ∃ C : ℝ, ∀ᶠ n : ℕ in atTop,
    ∃ (m : ℕ) (A : Fin m → ∀ p,
        Matrix (Fin ((npowRec n X).dim p)) (Fin ((npowRec n Y).dim p)) ℚ),
      (m : ℝ) ≤ 2 ^ (ε * n) ∧ (∀ k p i j, IsDyadicOfHeight (C * n) (A k p i j)) ∧
      ∀ x, IsPClose (c * n) ((npowRec n X).coeff x)
        (∑ k, (Matrix.kroneckerPi (A k) *ᵥ (npowRec n Y).coeff) x)

/-- README 4.2, modularity of flattening ranks: if `X ⪯₂ Y` for tensors with dyadic entries, then
across every nonempty proper set `A` of parties the flattening rank of `X` is at most that of `Y`
(OpenAI 2026, Arithmetic tensor geometry, Lemma 5.2, last clause). -/
theorem flatRank_le_of_dyadicLE {J : Type*} [Fintype J] [DecidableEq J]
    {X Y : CoordTensor ℚ J} (hX : ∀ x, IsDyadic (X.coeff x)) (hY : ∀ y, IsDyadic (Y.coeff y))
    (hXY : DyadicLE X Y) {A : Finset J} (hA : A.Nonempty) (hA' : A ≠ Finset.univ) :
    flatRank A X ≤ flatRank A Y := by
  sorry

/-! ## Layer 8: Prices over a valued field -/

section ValuedField

variable {K : Type*} [Field K] {X : Type*} [DecidableEq X]

/-- A tensor is nonzero when some coordinate is nonzero (SpectralPointsOfPlacedTensors,
Conventions, restated). -/
def IsNonzero {ι : Type*} (T : CoordTensor K ι) : Prop :=
  ∃ x, T.coeff x ≠ 0

/-- Padding a tensor on a finite set `S` of sites to a larger finite set `S'`, the new sites
getting dimension `1` (SpectralPointsOfPlacedTensors 1.1, restated). -/
def pad {S S' : Finset X} (h : S ⊆ S') (T : CoordTensor K S) : CoordTensor K S' where
  dim s := if hs : (s : X) ∈ S then T.dim ⟨s, hs⟩ else 1
  coeff x := T.coeff fun s => Fin.cast (by simp [s.2]) (x ⟨s, h s.2⟩)

/-- README 8.1, the soft maximum `soft_w` of a finite family in `ℝ ∪ {-∞}`: for `w > 0` it is
`w · log₂ Σ_i 2^(c_i / w)`, an entry `-∞` contributing `0`, and `-∞` when every entry is `-∞`; for
`w = 0` it is the maximum, `-∞` for the empty family. (Negative `w`, which no width function takes
on a nonempty set, is read as `0`.) -/
def softMax (w : ℝ) {m : ℕ} (c : Fin m → WithBot ℝ) : WithBot ℝ :=
  if 0 < w then
    if ∑ i, ((c i).map fun a => (2 : ℝ) ^ (a / w)).unbotD 0 = 0 then ⊥
    else ((w * Real.logb 2 (∑ i, ((c i).map fun a => (2 : ℝ) ^ (a / w)).unbotD 0) : ℝ) :
      WithBot ℝ)
  else Finset.univ.sup c

/-- README, Conventions: `U` is an `O_v`-restriction of `T`, for the valuation ring
`O_v = {x : v x ≤ 1}`, when `U = (⊗_s A_s) · T` with one matrix `A_s` over `O_v` at each site. -/
def IsIntegralRestriction (v : AbsoluteValue K ℝ) {ι : Type*} [Fintype ι] [DecidableEq ι]
    (U T : CoordTensor K ι) : Prop :=
  ∃ A : ∀ p, Matrix (Fin (U.dim p)) (Fin (T.dim p)) K,
    (∀ p i j, v (A p i j) ≤ 1) ∧ U.coeff = Matrix.kroneckerPi A *ᵥ T.coeff

/-- README 8.2, block families, on the grouped indices: tensors `f₁, …, f_m` of one format on the
sites of `S` form a block family when, at every site, the indices occurring in the supports of two
different members are disjoint. -/
def IsBlockFamily {ι : Type*} {d : ι → ℕ} {m : ℕ} (f : Fin m → (∀ s, Fin (d s)) → K) : Prop :=
  ∀ i j, i ≠ j → ∀ x y, f i x ≠ 0 → f j y ≠ 0 → ∀ s, x s ≠ y s

/-- README 8.3, a flexible price for a nonarchimedean absolute value `v` on the set `X` of sites:
a value in `ℝ ∪ {-∞}` for every tensor on every finite set of sites, `-∞` exactly at zero tensors,
additive under `⊗`, moving by `log₂ v(c)` under scaling by `c ≠ 0`, not increased by
`O_v`-restrictions, and unchanged by padding. -/
structure IsFlexiblePrice (v : AbsoluteValue K ℝ)
    (F : (S : Finset X) → CoordTensor K S → WithBot ℝ) : Prop where
  /-- The absolute value is nonarchimedean. -/
  nonarchimedean : IsNonarchimedean v
  /-- The value `-∞` is taken exactly at zero tensors. -/
  eq_bot_iff : ∀ (S : Finset X) (T : CoordTensor K S), F S T = ⊥ ↔ ¬ IsNonzero T
  /-- Additivity under the Kronecker product. -/
  map_mul : ∀ (S : Finset X) (T U : CoordTensor K S), F S (T * U) = F S T + F S U
  /-- Scaling by `c ≠ 0` adds `log₂ v(c)`. -/
  map_smul : ∀ (S : Finset X) (T : CoordTensor K S) (c : K), c ≠ 0 →
    F S ⟨T.dim, c • T.coeff⟩ = ((Real.logb 2 (v c) : ℝ) : WithBot ℝ) + F S T
  /-- Monotonicity under `O_v`-restrictions. -/
  mono : ∀ (S : Finset X) (U T : CoordTensor K S), IsIntegralRestriction v U T → F S U ≤ F S T
  /-- Invariance under padding. -/
  map_pad : ∀ {S S' : Finset X} (h : S ⊆ S') (T : CoordTensor K S), F S' (pad h T) = F S T

/-- README 8.4, a local price for `v` at the width function `W` (`W S ≥ 0` for nonempty `S`,
`W {a} = 0`): a flexible price with the exact direct-sum law
`F(T₁ + ⋯ + T_m) = soft_(W S)(F T₁, …, F T_m)` for every block family on every nonempty finite
`S`. -/
structure IsLocalPrice (v : AbsoluteValue K ℝ) (W : Finset X → ℝ)
    (F : (S : Finset X) → CoordTensor K S → WithBot ℝ) : Prop extends IsFlexiblePrice v F where
  /-- The width function is nonnegative on nonempty sets. -/
  width_nonneg : ∀ S : Finset X, S.Nonempty → 0 ≤ W S
  /-- The width function vanishes on single points. -/
  width_singleton : ∀ a : X, W {a} = 0
  /-- The exact direct-sum law for block families. -/
  map_sum : ∀ S : Finset X, S.Nonempty → ∀ (d : S → ℕ) (m : ℕ)
    (f : Fin m → (∀ s, Fin (d s)) → K), IsBlockFamily f →
      F S ⟨d, ∑ i, f i⟩ = softMax (W S) fun i => F S ⟨d, f i⟩

/-- README 8.4, the cut width of `A ⊆ X` with value `g`: `g` on the finite sets that meet both
`A` and its complement, `0` on the others. -/
def cutWidth (A : Set X) (g : ℝ) (S : Finset X) : ℝ := by
  classical exact if (∃ a ∈ S, a ∈ A) ∧ ∃ b ∈ S, b ∉ A then g else 0

/-- README 8.4, the cut price across `A ⊆ X` with value `g`: `g · log₂` of the flattening rank
across `A` of a nonzero tensor, and `-∞` at zero tensors. -/
def cutPrice (A : Set X) (g : ℝ) (S : Finset X) (T : CoordTensor K S) : WithBot ℝ := by
  classical exact
    if IsNonzero T then
      ((g * Real.logb 2 (flatRank (Finset.univ.filter fun s : S => (s : X) ∈ A) T) : ℝ) :
        WithBot ℝ)
    else ⊥

/-- README 8.4: for `A ⊆ X` and `g ≥ 0`, the cut price across `A` is a local price for the trivial
absolute value at the cut width. -/
theorem isLocalPrice_cutPrice [DecidableEq K] (A : Set X) {g : ℝ} (hg : 0 ≤ g) :
    IsLocalPrice (AbsoluteValue.trivial : AbsoluteValue K ℝ) (cutWidth A g)
      (cutPrice (K := K) A g) := by
  sorry

/-! ## Layer 10: Elementary divisors and forced values -/

/-- README, Conventions: the `m × n` matrix `M` as a tensor at the two sites `a ≠ b`, its rows
being the indices at `a` and its columns those at `b`. -/
def ofMatrix {a b : X} (hab : a ≠ b) {m n : ℕ} (M : Matrix (Fin m) (Fin n) K) :
    CoordTensor K ({a, b} : Finset X) where
  dim s := if (s : X) = a then m else n
  coeff x := M (Fin.cast (by simp) (x ⟨a, by simp⟩))
    (Fin.cast (by simp [hab.symm]) (x ⟨b, by simp⟩))

/-- README 10.1: the `m × n` matrix with diagonal `(d₁, …, d_r, 0, …, 0)` and zeros elsewhere. -/
def rectDiagonal (m n : ℕ) {r : ℕ} (d : Fin r → K) : Matrix (Fin m) (Fin n) K :=
  Matrix.of fun i j => if h : (i : ℕ) = j ∧ (i : ℕ) < r then d ⟨i, h.2⟩ else 0

/-- README 10.2(a), forced values: let `F` be a local price for the (nonarchimedean) absolute
value `v` of `K` at width `W`. If `M = U · D · V` with `U ∈ GL_m(O_v)`, `V ∈ GL_n(O_v)` and `D`
the `m × n` matrix with diagonal `(d₁, …, d_r, 0, …, 0)`, `d_i ≠ 0`, then the matrix `M` at two
sites `a ≠ b` has `F(M) = soft_g(log₂ v(d₁), …, log₂ v(d_r))` with `g = W {a, b}`. -/
theorem IsLocalPrice.apply_ofMatrix {v : AbsoluteValue K ℝ} {W : Finset X → ℝ}
    {F : (S : Finset X) → CoordTensor K S → WithBot ℝ} (hF : IsLocalPrice v W F) {a b : X}
    (hab : a ≠ b) {m n r : ℕ} (hrm : r ≤ m) (hrn : r ≤ n)
    (U : Matrix (Fin m) (Fin m) K) (V : Matrix (Fin n) (Fin n) K) (d : Fin r → K)
    (hU : (∀ i j, v (U i j) ≤ 1) ∧ v U.det = 1) (hV : (∀ i j, v (V i j) ≤ 1) ∧ v V.det = 1)
    (hd : ∀ i, d i ≠ 0) :
    F {a, b} (ofMatrix hab (U * rectDiagonal m n d * V)) =
      softMax (W {a, b}) fun i => ((Real.logb 2 (v (d i)) : ℝ) : WithBot ℝ) := by
  sorry

end ValuedField

/-! ## Layer 11: The archimedean obstruction and the height inequality -/

section NumberField

variable {K : Type*} [Field K] [NumberField K] {X : Type*} [DecidableEq X]

/-- README, Conventions: at an infinite place `w`, the Euclidean norm `‖f‖_w` of a finite family
of elements of `K` under an embedding inducing `w`. -/
def archNorm (w : InfinitePlace K) {κ : Type*} [Fintype κ] (f : κ → K) : ℝ :=
  √(∑ x, w (f x) ^ 2)

/-- README, Conventions: `arch(f) = Σ_(w | ∞) n_w log₂ ‖f‖_w`, with `n_w = mult w / [K : ℚ]`. -/
def arch {κ : Type*} [Fintype κ] (f : κ → K) : ℝ :=
  ∑ w : InfinitePlace K, (w.mult : ℝ) / Module.finrank ℚ K * Real.logb 2 (archNorm w f)

/-- README 11.1: `H` has the archimedean obstruction at the tensor `T` at rates `(α, γ)` when it
is not the case that every power `T^⊗k` is `E + Z` with `‖E‖_w ≤ 2^(-α k)` at every infinite place
`w` and `H(Z) ≤ k (H(T) - γ)`. -/
def HasArchObstruction (H : (S : Finset X) → CoordTensor K S → WithBot ℝ) (S : Finset X)
    (T : CoordTensor K S) (α γ : ℝ) : Prop :=
  ¬ ∀ k : ℕ, ∃ E Z : (∀ s, Fin ((npowRec k T).dim s)) → K,
    (npowRec k T).coeff = E + Z ∧ (∀ w : InfinitePlace K, archNorm w E ≤ 2 ^ (-(α * k))) ∧
      H S ⟨_, Z⟩ + ((k * γ : ℝ) : WithBot ℝ) ≤ k • H S T

/-- README 11.1: `H` satisfies the height inequality at `T` with bound `c` when, for every finite
set `s` of finite places, all reals `β_v` and every `δ > 0`, if for infinitely many `k` and every
`v ∈ s` some `Z_v` has `H(Z_v) ≤ k (H(T) - δ)` and `normAbs v ((T^⊗k - Z_v)_x) ≤ 2^(k β_v)` at
every entry, then `Σ_(v ∈ s) β_v + arch(T) ≥ c`. In the notation of the README `β_v = n_v a_v`;
the height inequality is the bound `0`. -/
def HeightInequality (H : (S : Finset X) → CoordTensor K S → WithBot ℝ) (S : Finset X)
    (T : CoordTensor K S) (c : ℝ) : Prop :=
  ∀ (s : Finset (HeightOneSpectrum (𝓞 K))) (β : HeightOneSpectrum (𝓞 K) → ℝ) (δ : ℝ), 0 < δ →
    (∃ᶠ k in atTop, ∀ v ∈ s, ∃ Z : (∀ s, Fin ((npowRec k T).dim s)) → K,
      H S ⟨_, Z⟩ + ((k * δ : ℝ) : WithBot ℝ) ≤ k • H S T ∧
        ∀ x, GlobalNumberFields.normAbs (Sum.inl v) ((npowRec k T).coeff x - Z x) ≤
          2 ^ (k * β v)) →
    c ≤ ∑ v ∈ s, β v + arch T.coeff

/-- README 11.2(b), first half: a local price `H` for the trivial absolute value of a number field
`K` has the archimedean obstruction, at all rates, at every nonzero integral matrix at two sites
`a ≠ b`. -/
theorem IsLocalPrice.hasArchObstruction_ofMatrix [DecidableEq K] {W : Finset X → ℝ}
    {H : (S : Finset X) → CoordTensor K S → WithBot ℝ}
    (hH : IsLocalPrice AbsoluteValue.trivial W H) {a b : X} (hab : a ≠ b) {m n : ℕ}
    (M : Matrix (Fin m) (Fin n) K) (hMi : ∀ i j, IsIntegral ℤ (M i j)) (hM : M ≠ 0)
    {α γ : ℝ} (hα : 0 < α) (hγ : 0 < γ) :
    HasArchObstruction H {a, b} (ofMatrix hab M) α γ := by
  sorry

/-- README 11.2(b), second half: a local price `H` for the trivial absolute value of a number field
`K` satisfies the height inequality at every nonzero integral matrix `M` of rank `r` at two sites
`a ≠ b` with the bound `(1/2) log₂ r`. -/
theorem IsLocalPrice.heightInequality_ofMatrix [DecidableEq K] {W : Finset X → ℝ}
    {H : (S : Finset X) → CoordTensor K S → WithBot ℝ}
    (hH : IsLocalPrice AbsoluteValue.trivial W H) {a b : X} (hab : a ≠ b) {m n : ℕ}
    (M : Matrix (Fin m) (Fin n) K) (hMi : ∀ i j, IsIntegral ℤ (M i j)) (hM : M ≠ 0) :
    HeightInequality H {a, b} (ofMatrix hab M) (1 / 2 * Real.logb 2 M.rank) := by
  sorry

/-! ## Layer 12: Samples and the product formula -/

/-- README 12.1: a sample of `H` (a function of tensors over a field `A` containing `K` through
`ι`) at the finite place `v` and the exponent `e`: an absolute value `u` on `A` with
`u(ι x) = normAbs v x ^ e` for `x ∈ K`, and a local price `P` for `u` at the width `W` with
`P(T) ≤ H(T)` for every tensor `T` whose entries have `u ≤ 1`. In the README's normalisation this
is a sample at `(ι, t, v)` with `t = n_v e`. -/
structure IsSample {A : Type*} [Field A] (ι : K →+* A)
    (H : (S : Finset X) → CoordTensor A S → WithBot ℝ) (W : Finset X → ℝ)
    (v : HeightOneSpectrum (𝓞 K)) (e : ℝ) (u : AbsoluteValue A ℝ)
    (P : (S : Finset X) → CoordTensor A S → WithBot ℝ) : Prop where
  /-- `u` restricts to `normAbs v ^ e` on `K`. -/
  map_apply : ∀ x : K, u (ι x) = GlobalNumberFields.normAbs (Sum.inl v) x ^ e
  /-- `P` is a local price for `u` at the width `W`. -/
  isLocalPrice : IsLocalPrice u W P
  /-- `P` is at most `H` on `u`-integral tensors. -/
  le : ∀ (S : Finset X) (T : CoordTensor A S), (∀ x, u (T.coeff x) ≤ 1) → P S T ≤ H S T

/-- README 12.1, cut samples: for the cut price across `Y ⊆ X` with value `g ≥ 0` over a field `A`
containing `K`, every absolute value `u` on `A` with `u(ι x) = normAbs v x ^ e` carries a sample.
The README's witness `P` is `soft_g` of `log₂ u` of the elementary divisors of the flattening
across `Y`. -/
theorem exists_isSample_cutPrice {A : Type*} [Field A] (ι : K →+* A) (Y : Set X) {g : ℝ}
    (hg : 0 ≤ g) (v : HeightOneSpectrum (𝓞 K)) {e : ℝ} (he : 0 < e) (u : AbsoluteValue A ℝ)
    (hu : ∀ x, u (ι x) = GlobalNumberFields.normAbs (Sum.inl v) x ^ e) :
    ∃ P, IsSample ι (cutPrice Y g) (cutWidth Y g) v e u P := by
  sorry

/-- README 12.2, the lower bound for every choice of samples on matrices: let `H` be a local
price for the trivial absolute value of a field `A` containing `K`, `s` a finite set of finite
places and `P_v` a sample of `H` at `v` and exponent `e_v > 0` for each `v ∈ s`. For a nonzero
integral matrix `M` over `K` of rank `r` at two sites `a ≠ b`,
`Σ_(v ∈ s) (P_v(ι M) - H(ι M)) / e_v + arch(M) ≥ (1/2) log₂ r`. With all samples at one exponent
`t` of the README (`e_v = t / n_v`) this is `Σ_v n_v (P_v(ι M) - H(ι M)) + t arch(M) ≥ (t/2) log₂ r`
after multiplication by `t`. The values of `P_v` and `H` at `ι M` lie in `WithBot ℝ`; they are
read as the reals `p v` and `h` through the hypotheses `hp` and `hh` (both are finite, since
`ι M ≠ 0`). -/
theorem sum_div_add_arch_ge_of_isSample {A : Type*} [Field A] [DecidableEq A] (ι : K →+* A)
    {W : Finset X → ℝ} {H : (S : Finset X) → CoordTensor A S → WithBot ℝ}
    (hH : IsLocalPrice AbsoluteValue.trivial W H) (s : Finset (HeightOneSpectrum (𝓞 K)))
    (e : HeightOneSpectrum (𝓞 K) → ℝ) (he : ∀ v ∈ s, 0 < e v)
    (u : HeightOneSpectrum (𝓞 K) → AbsoluteValue A ℝ)
    (P : HeightOneSpectrum (𝓞 K) → (S : Finset X) → CoordTensor A S → WithBot ℝ)
    (hP : ∀ v ∈ s, IsSample ι H W v (e v) (u v) (P v)) {a b : X} (hab : a ≠ b) {m n : ℕ}
    (M : Matrix (Fin m) (Fin n) K) (hMi : ∀ i j, IsIntegral ℤ (M i j)) (hM : M ≠ 0)
    (p : HeightOneSpectrum (𝓞 K) → ℝ) (h : ℝ)
    (hp : ∀ v ∈ s, P v {a, b} (ofMatrix hab (M.map ι)) = p v)
    (hh : H {a, b} (ofMatrix hab (M.map ι)) = h) :
    1 / 2 * Real.logb 2 M.rank ≤ ∑ v ∈ s, (p v - h) / e v + arch (ofMatrix hab M).coeff := by
  sorry

end NumberField

end TauCetiRoadmap.ArithmeticTensorPrices

/-- README 11.4: `H` has the adelic height inequality at the tensor `T` when, for every finite set
`s` of places of `K` containing the infinite places, all reals `β_v` and every `δ > 0`, if for
infinitely many `k` every `v ∈ s` has some `Z_v` with `H(Z_v) ≤ k (H(T) - δ)` and an error
`T^⊗k - Z_v` with `normAbs v ≤ 2^(k β_v)` at every entry when `v` is finite, and with
`‖·‖_w ^ n_w ≤ 2^(k β_w)` when `v = w` is infinite, then `Σ_(v ∈ s) β_v ≥ 0`. In the notation of
the README `β_v = n_v a_v`. -/
def TauCetiRoadmap.ArithmeticTensorPrices.AdelicHeightInequality {K : Type*} [Field K]
    [NumberField K] {X : Type*} [DecidableEq X]
    (H : (S : Finset X) → CoordTensor K S → WithBot ℝ) (S : Finset X) (T : CoordTensor K S) :
    Prop :=
  ∀ (s : Finset (GlobalNumberFields.Place K)) (β : GlobalNumberFields.Place K → ℝ) (δ : ℝ),
    (∀ w : InfinitePlace K, Sum.inr w ∈ s) → 0 < δ →
    (∃ᶠ k in atTop, ∀ v ∈ s, ∃ Z : (∀ s, Fin ((npowRec k T).dim s)) → K,
      H S ⟨_, Z⟩ + ((k * δ : ℝ) : WithBot ℝ) ≤ k • H S T ∧
        match v with
        | .inl u => ∀ x, GlobalNumberFields.normAbs (Sum.inl u) ((npowRec k T).coeff x - Z x) ≤
            2 ^ (k * β (Sum.inl u))
        | .inr w => TauCetiRoadmap.ArithmeticTensorPrices.archNorm w ((npowRec k T).coeff - Z) ^
            ((w.mult : ℝ) / Module.finrank ℚ K) ≤ 2 ^ (k * β (Sum.inr w))) →
    0 ≤ ∑ v ∈ s, β v

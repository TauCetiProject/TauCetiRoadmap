module

public import Mathlib.Algebra.Order.Module.Archimedean
public import Mathlib.Analysis.Real.Hyperreal
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RingTheory.AlgebraicIndependent.Basic
public import Mathlib.RingTheory.PowerSeries.Basic
public import TauCeti.FieldTheory.Frobenius.PBasis
import Mathlib.Tactic.Bound
import Mathlib.Tactic.Monotonicity.Lemmas

/-!
# Resolution in positive characteristic, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the definitions needed to
state them. Every headline theorem of the roadmap is statable at the pins and is stated below:

* ultralimits of log valuations with hyperreal values, with the transfer of comparisons of
  piecewise-linear expressions in their values, `exists_ultralimit` (README 1.6);
* Abhyankar valuations are those with an orthogonal p-basis, which can then be taken in a
  finitely generated model, `isAbhyankar_iff_exists_orthogonal_pBasis` (README 2.3);
* the finite orthogonality test, given the named statement (AC),
  `exists_finite_orthogonality_test` (README 4.4);
* simultaneous refinement, given the named statement (AC), `exists_refinement` (README 5.4), the
  first named input of ResolutionInPositiveCharacteristicPartII.

The named statement (AC)_k, *Abhyankar equality from the coarsening* (README 4.2), is the
proposition `AbhyankarFromCoarsening k`. It is defined here and never asserted: the two theorems
that use it take it as a hypothesis. It is made for every complement of `O(R)`; by README 4.2(a),
one complement for each `R > 0` gives it for all.

The value field is Mathlib's `Hyperreal`. A log valuation with values in a linearly ordered
abelian group `Γ` (README, Conventions) is read multiplicatively, as a Mathlib `Valuation` with
values in `WithZero (Multiplicative Γ)`, written `Γᵐ⁰`: the log value of a nonzero element `f` is
`WithZero.log (v f)`, sums of log values are products, `−∞` is `0`, and `v(f) ≤ 0` reads `v f ≤ 1`.
Statements for log valuations with values in any linearly ordered abelian group are stated for
Mathlib valuations with values in any linearly ordered commutative group with zero, which is the
same generality. "Of characteristic `p`" is stated on `K` as `CharP K p`, which is the same as for
its subfield `k`.

The Abhyankar condition (README 1.2) compares the transcendence degree of the graded ring of a
valuation with that of the ring. The graded ring is not constructed here: by README 1.2(d), its
transcendence degree is the largest number of elements with algebraically independent principal
symbols, and independence of symbols is the absence of cancellation among the values of monomials
(`HasIndependentSymbols`). `IsAbhyankar` is stated in that form.

A roadmap file cannot import another, so the notions of ResolutionInPositiveCharacteristicPartV
that the statements use are restated here under their names in this roadmap: the Cartier
coefficients `cartierCoeff`, Cartier frames `CartierFrame` with `CartierFrame.IsOrthogonal` and
`CartierFrame.IsAdapted` (its §2.1), and the tropical bound pairs `TropicalBound` (its §2.2).

The other targets of the README (among them the scales 1.4 as theorems, log volume 2.4, shifts 3.2
and 3.3, orbit valuations 3.4, the symbol height 3.5, chains of valuations 3.6, the rank induction
4.3, uniform cutoffs 5.1 and frames carried back along orbits 5.2) are not restated here.
-/

@[expose] public section

noncomputable section

open scoped WithZero

namespace TauCetiRoadmap.ResolutionInPositiveCharacteristicPartIII

universe u

/-! ## Layer 1: Log valuations with values in the hyperreals -/

section Values

/-- The *value* of a log valuation at `f` (README 1.1): `v(f)` when `v(f) ≠ −∞`, and `0`
otherwise. In the multiplicative carrier it is `WithZero.log (v f)`, which is `0` at `v f = 0`. -/
def value {R Γ : Type*} [Ring R] [AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ]
    (v : Valuation R Γᵐ⁰) (f : R) : Γ :=
  WithZero.log (v f)

/-- The *piecewise-linear functions* in a set `P` of parameters on `s ⊆ X` (README 1.5): the
least set of functions `X → V` containing `0` and `P`, closed under pointwise sums, maxima and
rational multiples, and containing every function that agrees on `s` with one of its members. -/
inductive IsPL {X V : Type*} [AddCommGroup V] [LinearOrder V] [Module ℚ V] (s : Set X)
    (P : Set (X → V)) : (X → V) → Prop
  | zero : IsPL s P 0
  | param {q : X → V} : q ∈ P → IsPL s P q
  | add {f g : X → V} : IsPL s P f → IsPL s P g → IsPL s P (f + g)
  | max {f g : X → V} : IsPL s P f → IsPL s P g → IsPL s P (f ⊔ g)
  | smul {f : X → V} (a : ℚ) : IsPL s P f → IsPL s P (a • f)
  | congr {f g : X → V} : IsPL s P f → Set.EqOn f g s → IsPL s P g

/-- The *value functions* `P_K` (README 1.5): on the log valuations of `K` with hyperreal values,
the maps `v ↦ value_v(f)`, `f ∈ K`. -/
def valueFunctions (K : Type*) [Field K] : Set (Valuation K ℝ*ᵐ⁰ → ℝ*) :=
  Set.range fun (f : K) (v : Valuation K ℝ*ᵐ⁰) ↦ value v f

/-- **Ultralimits of log valuations** (README 1.6). Let `K` be essentially of finite type over
`k`, `(v_i)_(i ∈ I)` log valuations of `K` with hyperreal values, trivial on `k`, and `U` an
ultrafilter on `I`. There is a log valuation `w` of `K`, trivial on `k`, such that for all
piecewise-linear `a`, `b` in the value functions on all log valuations, `a(w) ≤ b(w)` holds
exactly when `a(v_i) ≤ b(v_i)` for `U`-almost all `i`. -/
theorem exists_ultralimit {k K : Type*} [Field k] [Field K] [Algebra k K]
    [Algebra.EssFiniteType k K] {I : Type*} (v : I → Valuation K ℝ*ᵐ⁰)
    (hv : ∀ i, (v i).IsTrivialOn k) (U : Ultrafilter I) :
    ∃ w : Valuation K ℝ*ᵐ⁰, w.IsTrivialOn k ∧
      ∀ a b : Valuation K ℝ*ᵐ⁰ → ℝ*, IsPL Set.univ (valueFunctions K) a →
        IsPL Set.univ (valueFunctions K) b →
          (a w ≤ b w ↔ ∀ᶠ i in (U : Filter I), a (v i) ≤ b (v i)) := by
  sorry

/-- Elements `x_1, …, x_r` of a `k`-algebra `B` have *algebraically independent principal
symbols* for a valuation `v` trivial on `k` (README 1.2(d)): no `x_i` has value `−∞`, and for
every nonzero `P ∈ k[X_1, …, X_r]` and every exponent `α` in its support,
`v(x^α) ≤ v(P(x))`. -/
def HasIndependentSymbols (k : Type*) {B Γ₀ : Type*} [Field k] [CommRing B] [Algebra k B]
    [LinearOrderedCommGroupWithZero Γ₀] (v : Valuation B Γ₀) {r : ℕ} (x : Fin r → B) : Prop :=
  (∀ i, v (x i) ≠ 0) ∧
    ∀ P : MvPolynomial (Fin r) k, P ≠ 0 → ∀ α ∈ P.support,
      v (MvPolynomial.aeval x (MvPolynomial.monomial α 1)) ≤ v (MvPolynomial.aeval x P)

/-- The transcendence degree over `k` of the graded ring of a valuation `v` trivial on `k`
(README 1.2(d)): the supremum, in `ℕ ∪ {∞}`, of the numbers of elements with algebraically
independent principal symbols. -/
def symbolTrdeg (k : Type*) {B Γ₀ : Type*} [Field k] [CommRing B] [Algebra k B]
    [LinearOrderedCommGroupWithZero Γ₀] (v : Valuation B Γ₀) : ℕ∞ :=
  ⨆ (r : ℕ) (x : Fin r → B) (_ : HasIndependentSymbols k v x), (r : ℕ∞)

/-- A valuation `v` of a `k`-algebra `B`, trivial on `k`, is *Abhyankar* (README 1.2) when the
transcendence degree of its graded ring over `k` equals `trdeg_k B` in `ℕ ∪ {∞}`; the former is
read through README 1.2(d). -/
def IsAbhyankar (k : Type*) {B Γ₀ : Type*} [Field k] [CommRing B] [Algebra k B]
    [LinearOrderedCommGroupWithZero Γ₀] (v : Valuation B Γ₀) : Prop :=
  symbolTrdeg k v = Cardinal.toENat (Algebra.trdeg k B)

end Values

/-! ## Layer 2: p-bases, Cartier frames and log volume -/

section PBases

variable {K : Type*} [Field K]

/-- The map `(c_e) ↦ Σ_e c_e^p · x^e` over the exponents `e` with `0 ≤ e_i < p` (README 2.1;
ResolutionInPositiveCharacteristicPartV §2.1). -/
def pSum (p : ℕ) {N : ℕ} (x : Fin N → K) (c : (Fin N → Fin p) → K) : K :=
  ∑ e, c e ^ p * ∏ i, x i ^ (e i : ℕ)

/-- A finite family `x` has *orthogonal p-monomials* for a valuation `v` (README 2.1):
`v(c_e^p · x^e) ≤ v(Σ_e′ c_e′^p · x^e′)` for every family `(c_e)` and every `e`. -/
def HasOrthogonalPMonomials (p : ℕ) {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀]
    (v : Valuation K Γ₀) {N : ℕ} (x : Fin N → K) : Prop :=
  ∀ (c : (Fin N → Fin p) → K) (e : Fin N → Fin p),
    v (c e ^ p * ∏ i, x i ^ (e i : ℕ)) ≤ v (pSum p x c)

/-- The *Cartier coefficients* `C_e(f)` of a finite p-basis `x` of `K` (README 2.1;
ResolutionInPositiveCharacteristicPartV §2.1): the `p`-th root of the coordinate of `f` at `x^e` in
the basis of `K` over `K^p` formed by the p-monomials, so that `f = Σ_e C_e(f)^p · x^e`. -/
def cartierCoeff (p : ℕ) [Fact p.Prime] [ExpChar K p] {N : ℕ} {x : Fin N → K}
    (hx : TauCeti.IsPBasis p x) (f : K) (e : Fin N → Fin p) : K :=
  (frobenius K p).rangeRestrictFieldEquiv.symm (hx.fintypeBasis.repr f e)

end PBases

/-- **Abhyankar valuations are those with an orthogonal p-basis** (README 2.3(ii′)). Let `k` be a
perfect field of characteristic `p > 0`, `K` a field over `k` and `A ⊆ K` a finitely generated
`k`-subalgebra with fraction field `K`. A valuation `v` of `K` trivial on `k`, with values in any
linearly ordered commutative group with zero, is Abhyankar exactly when some finite p-basis of `K`
has orthogonal p-monomials for `v`; and then some such p-basis has `trdeg(K/k)` elements, all in
`A`. -/
theorem isAbhyankar_iff_exists_orthogonal_pBasis {k K : Type*} [Field k] [Field K] [Algebra k K]
    (p : ℕ) [Fact p.Prime] [CharP K p] [PerfectField k] (A : Subalgebra k K)
    [Algebra.FiniteType k A] [IsFractionRing A K] {Γ₀ : Type*}
    [LinearOrderedCommGroupWithZero Γ₀] (v : Valuation K Γ₀) (hv : v.IsTrivialOn k) :
    (IsAbhyankar k v ↔
        ∃ (N : ℕ) (x : Fin N → K), TauCeti.IsPBasis p x ∧ HasOrthogonalPMonomials p v x) ∧
      (IsAbhyankar k v →
        ∃ (n : ℕ) (x : Fin n → K), (n : Cardinal) = Algebra.trdeg k K ∧ (∀ i, x i ∈ A) ∧
          TauCeti.IsPBasis p x ∧ HasOrthogonalPMonomials p v x) := by
  sorry

section Frames

variable {k K : Type*} [Field k] [Field K] [Algebra k K]

variable (k) in
/-- A *Cartier frame* of a `k`-subalgebra `A ⊆ K` (README 2.2;
ResolutionInPositiveCharacteristicPartV §2.1): `x_1, …, x_n ∈ A` forming a p-basis of `K`, with
`n = trdeg(K/k)`, and a nonzero denominator `d ∈ A` with `d · C_e(f) ∈ A` for every `f ∈ A` and
every `e`. -/
structure CartierFrame (A : Subalgebra k K) (p : ℕ) [Fact p.Prime] [ExpChar K p] where
  /-- The number of coordinates. -/
  r : ℕ
  /-- It is the transcendence degree. -/
  card_eq : (r : Cardinal) = Algebra.trdeg k K
  /-- The coordinates. -/
  x : Fin r → K
  /-- The coordinates lie in `A`. -/
  x_mem : ∀ i, x i ∈ A
  /-- They form a p-basis of `K`. -/
  isPBasis : TauCeti.IsPBasis p x
  /-- The denominator. -/
  d : K
  /-- The denominator lies in `A`. -/
  d_mem : d ∈ A
  /-- The denominator is nonzero. -/
  d_ne_zero : d ≠ 0
  /-- The denominator clears the Cartier coefficients of elements of `A`. -/
  d_mul_mem : ∀ f ∈ A, ∀ e, d * cartierCoeff p isPBasis f e ∈ A

namespace CartierFrame

variable {A : Subalgebra k K} {p : ℕ} [Fact p.Prime] [ExpChar K p]

/-- The frame is *orthogonal* for a valuation `g` (README 2.2): its p-basis has orthogonal
p-monomials for `g`. -/
def IsOrthogonal (F : CartierFrame k A p) {Γ₀ : Type*} [LinearOrderedCommGroupWithZero Γ₀]
    (g : Valuation K Γ₀) : Prop :=
  HasOrthogonalPMonomials p g F.x

/-- A pair `(m, g)` of log valuations is *adapted* to the frame (README 2.2): the frame is
orthogonal for `g`, and `m(d) = g(d)` at the denominator. -/
def IsAdapted (F : CartierFrame k A p) (m g : Valuation K ℝ*ᵐ⁰) : Prop :=
  F.IsOrthogonal g ∧ m F.d = g F.d

end CartierFrame

end Frames

/-! ## Layer 3: Formal motions, orbits and symbols -/

section Motions

variable {k K : Type*} [Field k] [Field K] [Algebra k K]

/-- A *formal motion* of a `k`-subalgebra `A ⊆ K` (README 3.1): a `k`-algebra map
`σ : K → K⟦T⟧` with constant term the identity whose coefficient maps `σ_j` send `A` into `A`. -/
structure FormalMotion (A : Subalgebra k K) where
  /-- The map `f ↦ Σ_j σ_j(f) T^j`. -/
  toAlgHom : K →ₐ[k] PowerSeries K
  /-- Its constant term is the identity. -/
  constantCoeff_apply : ∀ f, PowerSeries.constantCoeff (toAlgHom f) = f
  /-- Every coefficient map preserves `A`. -/
  coeff_mem : ∀ (j : ℕ), ∀ a ∈ A, PowerSeries.coeff j (toAlgHom a) ∈ A

namespace FormalMotion

variable {A : Subalgebra k K}

/-- The coefficient map `σ_j` of a formal motion (README 3.1). -/
def coeffMap (σ : FormalMotion A) (j : ℕ) (f : K) : K :=
  PowerSeries.coeff j (σ.toAlgHom f)

/-- `σ` *contracts* `m` at the cost `c` (README 3.1): `m(σ_j f) + j·c ≤ m(f)` for all `j` and
`f`. -/
def Contracts (σ : FormalMotion A) {Γ : Type*} [AddCommGroup Γ] [LinearOrder Γ]
    [IsOrderedAddMonoid Γ] (m : Valuation K Γᵐ⁰) (c : Γ) : Prop :=
  ∀ (j : ℕ) (f : K), m (σ.coeffMap j f) * WithZero.exp (j • c) ≤ m f

/-- `σ` is *algebraic* (README 3.1): `K` is algebraic over the `k`-subalgebra generated by the
`f` with `σ_j(f) = 0` for all large `j`. -/
def IsAlgebraic (σ : FormalMotion A) : Prop :=
  Algebra.IsAlgebraic (Algebra.adjoin k {f : K | ∃ N : ℕ, ∀ j, N < j → σ.coeffMap j f = 0}) K

/-- `σ` *has a cutoff* on `s ⊆ X` at `(m, c)` for `L ⊆ K` (README 3.1): for every finite tuple
`f_1, …, f_r` of `A` there is `N` such that, for every `x ∈ s`, every log valuation `u` with
`m_x ≤ u` on `A` and `u = m_x` on `L`, and every `j > N`, some `b_0, …, b_N ∈ K` satisfy
`u(b_t) + j·c_x ≤ t·c_x` for every `t` and `σ_j(f_l) = Σ_t b_t·σ_t(f_l)` for every `l`. -/
def HasCutoff (σ : FormalMotion A) {X Γ : Type*} [AddCommGroup Γ] [LinearOrder Γ]
    [IsOrderedAddMonoid Γ] (s : Set X) (m : X → Valuation K Γᵐ⁰) (c : X → Γ) (L : Set K) :
    Prop :=
  ∀ (r : ℕ) (f : Fin r → K), (∀ l, f l ∈ A) → ∃ N : ℕ, ∀ x ∈ s, ∀ u : Valuation K Γᵐ⁰,
    (∀ a ∈ A, m x a ≤ u a) → (∀ a ∈ L, u a = m x a) → ∀ j : ℕ, N < j →
      ∃ b : Fin (N + 1) → K,
        (∀ t : Fin (N + 1), u (b t) * WithZero.exp (j • c x) ≤ WithZero.exp ((t : ℕ) • c x)) ∧
          ∀ l, σ.coeffMap j (f l) = ∑ t : Fin (N + 1), b t * σ.coeffMap t (f l)

end FormalMotion

end Motions

/-! ## Layer 4: The finite orthogonality test -/

section Capped

variable {k K : Type*} [Field k] [Field K] [Algebra k K]

/-- A *capped motion* for `M ⊆ K` (README 4.1): a formal motion `σ` of `A` with a cost function
`c`, piecewise-linear in the value functions on all log valuations, such that `σ` is algebraic,
has a cutoff on the log valuations trivial on `k` at `(v ↦ v, c)` for `L = K`, and satisfies
`v(σ_j f) + j·c(v) ≤ v(f)` for every `v` trivial on `k`, every `f ∈ M` and every `j`. -/
structure CappedMotion (A : Subalgebra k K) (M : Set K) where
  /-- The motion. -/
  motion : FormalMotion A
  /-- The cost function. -/
  cost : Valuation K ℝ*ᵐ⁰ → ℝ*
  /-- The cost is piecewise-linear in the value functions. -/
  isPL : IsPL Set.univ (valueFunctions K) cost
  /-- The motion is algebraic. -/
  isAlgebraic : motion.IsAlgebraic
  /-- The cutoff. -/
  hasCutoff : motion.HasCutoff {v : Valuation K ℝ*ᵐ⁰ | v.IsTrivialOn k} id cost Set.univ
  /-- The bound on the marks. -/
  marks : ∀ v : Valuation K ℝ*ᵐ⁰, v.IsTrivialOn k → ∀ f ∈ M, ∀ j : ℕ,
    v (motion.coeffMap j f) * WithZero.exp (j • cost v) ≤ v f

end Capped

section Scales

/-- The hyperreals as an ℝ-algebra through the inclusion `ℝ ⊆ ℝ*` (Mathlib `Hyperreal.coeRingHom`),
the ℝ-vector space structure in which the scales of README 1.4 are ℝ-linear. -/
instance : Algebra ℝ ℝ* :=
  (Hyperreal.coeRingHom : ℝ →+* ℝ*).toAlgebra

/-- Multiplication by a nonnegative real is monotone on `ℝ*`, as Mathlib's Archimedean balls
require. -/
instance : PosSMulMono ℝ ℝ* where
  smul_le_smul_of_nonneg_left r hr a b hab := by
    show (r : ℝ*) * a ≤ (r : ℝ*) * b
    exact mul_le_mul_of_nonneg_left hab (Hyperreal.coe_nonneg.2 hr)

/-- The ℝ-subspace `O(R) = {x : |x| ≤ m·|R| for some m ∈ ℕ}` of the hyperreals (README 1.4):
`{0}` for `R = 0`, and otherwise Mathlib's closed ball at the finite Archimedean class of `R`. -/
def bigO (R : ℝ*) : Submodule ℝ ℝ* :=
  if h : R = 0 then ⊥ else FiniteArchimedeanClass.closedBall ℝ (FiniteArchimedeanClass.mk R h)

/-- The scale `α_R` (README 1.4), for an ℝ-linear complement `C` of `O(R)`: the projection of `ℝ*`
onto `C` along `O(R)`. -/
def aboveScale (R : ℝ*) {C : Submodule ℝ ℝ*} (hC : IsCompl (bigO R) C) : ℝ* →ₗ[ℝ] ℝ* :=
  C.subtype ∘ₗ Submodule.projectionOnto C (bigO R) hC.symm

/-- The coefficient `s_R(x)` (README 1.4): the standard part of `(x − α_R(x))/R` for `R ≠ 0`,
and `0` for `R = 0`. -/
def scaleCoefficient (R : ℝ*) {C : Submodule ℝ ℝ*} (hC : IsCompl (bigO R) C) (x : ℝ*) : ℝ :=
  if R = 0 then 0 else ArchimedeanClass.stdPart ((x - aboveScale R hC x) / R)

/-- The scale `β_R(x) = α_R(x) + s_R(x)·R` (README 1.4). -/
def atScale (R : ℝ*) {C : Submodule ℝ ℝ*} (hC : IsCompl (bigO R) C) (x : ℝ*) : ℝ* :=
  aboveScale R hC x + (scaleCoefficient R hC x : ℝ*) * R

end Scales

/-- The named statement **(AC)_k**, *Abhyankar equality from the coarsening* (README 4.2), a
proposition defined here and never asserted. For every field `K` over `k` in the universe of `k`,
every finitely generated `k`-subalgebra `A ⊆ K` with fraction field `K` and every finite
`M ⊆ K`: if a log valuation `v` of `K` with hyperreal values, trivial on `k`, is contracted by
every capped motion for `M` at its cost, and `R > 0` and a complement of `O(R)` (README 1.4) give
`β_R(value_v(f)) = value_v(f)` for every `f ∈ K`, then `v` is Abhyankar as soon as the coarsening
`α_R ∘ v` is. The coarsening is the log valuation `u` with `u = α_R ∘ v`, which exists by README
1.4(a). The statement is made for every choice of the complement; by README 4.2(a) it holds for
every complement of `O(R)` as soon as it holds, for each `R > 0`, for one of them, which is the form
the formal development proves. It is used for `k` perfect of characteristic `p > 0`. -/
def AbhyankarFromCoarsening (k : Type u) [Field k] : Prop :=
  ∀ (K : Type u) [Field K] [Algebra k K] (A : Subalgebra k K) [Algebra.FiniteType k A]
    [IsFractionRing A K] (M : Set K), M.Finite →
    ∀ v : Valuation K ℝ*ᵐ⁰, v.IsTrivialOn k →
      (∀ σ : CappedMotion A M, σ.motion.Contracts v (σ.cost v)) →
      ∀ R : ℝ*, 0 < R → ∀ (C : Submodule ℝ ℝ*) (hC : IsCompl (bigO R) C),
      (∀ f : K, atScale R hC (value v f) = value v f) →
      ∀ u : Valuation K ℝ*ᵐ⁰,
        (∀ f : K, u f =
          WithZero.map' (AddMonoidHom.toMultiplicative (aboveScale R hC).toAddMonoidHom) (v f)) →
        IsAbhyankar k u → IsAbhyankar k v

/-- **The finite orthogonality test**, given (AC) (README 4.4). Let `k` be a perfect field of
characteristic `p > 0`, `K` a field over `k` in its universe, `A ⊆ K` a finitely generated
`k`-subalgebra with fraction field `K`, and `M ⊆ K` finite. Assume (AC)_k. There are a finite set
`S` of capped motions for `M` and a finite set `Z` of Cartier frames of `A` such that every log
valuation `v` of `K` with hyperreal values, trivial on `k`, that every member of `S` contracts at
its cost has a frame in `Z` orthogonal for `v`. -/
theorem exists_finite_orthogonality_test {k K : Type u} [Field k] [Field K] [Algebra k K]
    (hAC : AbhyankarFromCoarsening k) (p : ℕ) [Fact p.Prime] [CharP K p] [PerfectField k]
    (A : Subalgebra k K) [Algebra.FiniteType k A] [IsFractionRing A K] (M : Set K)
    (hM : M.Finite) :
    ∃ S : Set (CappedMotion A M), S.Finite ∧ ∃ Z : Set (CartierFrame k A p), Z.Finite ∧
      ∀ v : Valuation K ℝ*ᵐ⁰, v.IsTrivialOn k → (∀ σ ∈ S, σ.motion.Contracts v (σ.cost v)) →
        ∃ F ∈ Z, F.IsOrthogonal v := by
  sorry

/-! ## Layer 5: Simultaneous refinement -/

/-- The *tropical bound pairs* on `Y ⊆ X` (README 1.5; ResolutionInPositiveCharacteristicPartV
§2.2), for parameters `P` and entries `E`: the least relation on pairs of functions `X → Γ`
containing `(0, 0)`, `(q, q)` for `q ∈ P` and the entries, closed under sums, maxima,
multiplication by nonnegative rationals, negation of coincident pairs, and weakening on `Y`. A
function `f` has a *common-maximum formula* when `(f, f)` is a tropical bound pair. -/
inductive TropicalBound {X Γ : Type*} [AddCommGroup Γ] [LinearOrder Γ] [Module ℚ Γ]
    (Y : Set X) (P : Set (X → Γ)) (E : Set ((X → Γ) × (X → Γ))) :
    (X → Γ) → (X → Γ) → Prop
  | zero : TropicalBound Y P E 0 0
  | param {q : X → Γ} : q ∈ P → TropicalBound Y P E q q
  | entry {m g : X → Γ} : (m, g) ∈ E → TropicalBound Y P E m g
  | add {f f' h h' : X → Γ} : TropicalBound Y P E f f' → TropicalBound Y P E h h' →
      TropicalBound Y P E (f + h) (f' + h')
  | max {f f' h h' : X → Γ} : TropicalBound Y P E f f' → TropicalBound Y P E h h' →
      TropicalBound Y P E (f ⊔ h) (f' ⊔ h')
  | smul {f f' : X → Γ} (a : ℚ) : 0 ≤ a → TropicalBound Y P E f f' →
      TropicalBound Y P E (a • f) (a • f')
  | neg {f : X → Γ} : TropicalBound Y P E f f → TropicalBound Y P E (-f) (-f)
  | weaken {f f' h h' : X → Γ} : TropicalBound Y P E f f' → (∀ y ∈ Y, h y ≤ f y) →
      (∀ y ∈ Y, f' y ≤ h' y) → TropicalBound Y P E h h'

section Refinement

variable {k K : Type*} [Field k] [Field K] [Algebra k K]

/-- The *entries* of a pair of families `(m, g)` of log valuations on `A` (README 1.5): the pairs
`(x ↦ value_(m_x)(h), x ↦ value_(g_x)(h))`, `h ∈ A`. -/
def entries {X : Type*} (A : Subalgebra k K) (m g : X → Valuation K ℝ*ᵐ⁰) :
    Set ((X → ℝ*) × (X → ℝ*)) :=
  {E | ∃ h ∈ A, E = (fun x ↦ value (m x) h, fun x ↦ value (g x) h)}

/-- *Extension data* (README 5.3): log valuations `v_x` of `K` with hyperreal values, trivial on
`k` (`x ∈ X`), a finite set `M ⊆ A` of marks, formal motions `σ_i` of `A` (`i ∈ ι`) and costs
`c_(x,i)`, such that every `σ_i` contracts every `v_x` at `c_(x,i)`, is algebraic, and has a cutoff
on `X` at `(v, c_(·,i))` for `M`. -/
structure ExtensionData (A : Subalgebra k K) (ι X : Type*) where
  /-- The valuations. -/
  v : X → Valuation K ℝ*ᵐ⁰
  /-- They are trivial on `k`. -/
  isTrivialOn : ∀ x, (v x).IsTrivialOn k
  /-- The marks. -/
  M : Set K
  /-- The marks are finitely many. -/
  M_finite : M.Finite
  /-- The marks lie in `A`. -/
  M_subset : ∀ f ∈ M, f ∈ A
  /-- The motions. -/
  σ : ι → FormalMotion A
  /-- The costs. -/
  c : X → ι → ℝ*
  /-- Every motion contracts every valuation at its cost. -/
  contracts : ∀ i x, (σ i).Contracts (v x) (c x i)
  /-- Every motion is algebraic. -/
  isAlgebraic : ∀ i, (σ i).IsAlgebraic
  /-- Every motion has a cutoff on `X` for the marks. -/
  hasCutoff : ∀ i, (σ i).HasCutoff Set.univ v (fun x ↦ c x i) M

/-- Log valuations `g_x` *refine* extension data (README 5.3): `v_x ≤ g_x` on `A`, `v_x = g_x`
on the marks, every `σ_i` contracts `g_x` at `c_(x,i)`, and for every `f ∈ A` the function
`x ↦ value_(g_x)(f)` has a common-maximum formula on `X` with parameters the functions
`x ↦ c_(x,i)` and the entries of `(v, g)` on `A`. -/
def ExtensionData.Refines {A : Subalgebra k K} {ι X : Type*} (D : ExtensionData A ι X)
    (g : X → Valuation K ℝ*ᵐ⁰) : Prop :=
  (∀ x, ∀ a ∈ A, D.v x a ≤ g x a) ∧ (∀ x, ∀ a ∈ D.M, D.v x a = g x a) ∧
    (∀ i x, (D.σ i).Contracts (g x) (D.c x i)) ∧
    ∀ f ∈ A, TropicalBound Set.univ (Set.range fun i x ↦ D.c x i) (entries A D.v g)
      (fun x ↦ value (g x) f) (fun x ↦ value (g x) f)

end Refinement

/-- **Simultaneous refinement**, given (AC) (README 5.4). Let `k` be a perfect field of
characteristic `p > 0`, `K` a field over `k`, essentially of finite type over `k`, `A ⊆ K` a
finitely generated `k`-subalgebra with fraction field `K`, `ι` finite and `X` any set, all in one
universe, and assume (AC)_k. For all extension data there are log valuations `g_x` refining them
and a finite set `Z` of Cartier frames of `A` such that, for every `x`, some `F ∈ Z` is adapted to
`(v_x, g_x)`: `F` is orthogonal for `g_x` and `v_x(d_F) = g_x(d_F)`. -/
theorem exists_refinement {k K : Type u} [Field k] [Field K] [Algebra k K]
    (hAC : AbhyankarFromCoarsening k) (p : ℕ) [Fact p.Prime] [CharP K p] [PerfectField k]
    [Algebra.EssFiniteType k K] (A : Subalgebra k K) [Algebra.FiniteType k A]
    [IsFractionRing A K] {ι X : Type u} [Finite ι] (D : ExtensionData A ι X) :
    ∃ g : X → Valuation K ℝ*ᵐ⁰, D.Refines g ∧
      ∃ Z : Set (CartierFrame k A p), Z.Finite ∧ ∀ x, ∃ F ∈ Z, F.IsAdapted (D.v x) (g x) := by
  sorry

end TauCetiRoadmap.ResolutionInPositiveCharacteristicPartIII

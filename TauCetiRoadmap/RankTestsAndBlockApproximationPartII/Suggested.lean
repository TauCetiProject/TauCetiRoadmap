module

public import Mathlib.Basic.Real.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.Order.CompletePartialOrder

/-!
# Rank tests and block approximation, Part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the simple definitions
they need.

Stated here:

* common complements of finitely many subspaces (README 1.1,
  `exists_submodule_forall_bijective`);
* free corners: a corner of the right size is free over `k[x, t]/(x^m, t^B)`, read as the
  bijectivity of every synthesis map from a section of the head (README 2.3(a),
  `Corner.Size.synth_bijective`), and its quotients by staircases and tails have the dimensions
  and the opposite-monomial tests of README 2.4 (`Corner.Size.stair_spec`,
  `Corner.Size.tail_spec`);
* goodness: from layers (README 4.1, `Code.Size.good_of_layered`), for extensions obeying the
  laws (README 4.2, `Code.ShortExact.good`), for finite products (README 4.3, `Code.Good.pi`) and
  for iterated extensions (README 4.4, `Code.Iter.good`);
* the extraction theorem over every field with at least `2d` elements, infinite fields included
  (README 6.4, `exists_extractor`), with two of its consequences for any extractor (README 6.5(a),
  `Extractor.near_of_siteInjective`, and the second claim of README 6.5(c),
  `Extractor.approx_of_copies`). README 6.5(b) follows directly from the definitions of an
  extractor and of approximability, by the product rule and then the near rule, and the first
  claim of README 6.5(c) is 6.5(b) for a constant family; neither is restated.

Every headline theorem of the README is statable at the pins. Strips, frames and the tuple of a
frame (README Layer 5) and the descent of tuples (README 6.1–6.3) are the route of README 6.4 and
are not restated. Tuples, nearness, short exact sequences, repertoires and approximability are
those of RankTestsAndBlockApproximation §§1.1–1.3, restated here under their names there, since a
roadmap file imports no other. The freeness of a corner over `k[x, t]/(x^m, t^B)` is stated
through its synthesis maps, which are the maps that a basis of the head gives, read in the box
basis of that ring.
-/

@[expose] public section

noncomputable section

open Module

namespace TauCetiRoadmap.RankTestsAndBlockApproximationPartII

/-! ## Layer 1: Common complements and transport along equal kernels -/

/-- README 1.1, common complements: surjective linear maps `f i : X → Z i`, `i` in a finite type
with fewer elements than the field, onto spaces of one finite dimension `n`, are all bijective on
some subspace `U` of `X`. Over an infinite field the bound on the number of maps always holds. -/
theorem exists_submodule_forall_bijective {K X : Type*} [Field K] [AddCommGroup X] [Module K X]
    {I : Type*} [Fintype I] {Z : I → Type*} [∀ i, AddCommGroup (Z i)] [∀ i, Module K (Z i)]
    [∀ i, FiniteDimensional K (Z i)] {n : ℕ} (hZ : ∀ i, finrank K (Z i) = n)
    (f : (i : I) → X →ₗ[K] Z i) (hf : ∀ i, Function.Surjective (f i))
    (hI : (Fintype.card I : ℕ∞) < ENat.card K) :
    ∃ U : Submodule K X, ∀ i, Function.Bijective ((f i).domRestrict U) := by
  sorry

/-! ## Layer 2: Corners -/

/-- README 2.1: a corner over `k`, a vector space `J` with two endomorphisms `x` and `t`. -/
structure Corner (k : Type) [Field k] : Type 1 where
  /-- The space of the corner. -/
  J : Type
  [instAddCommGroup : AddCommGroup J]
  [instModule : Module k J]
  /-- The first endomorphism. -/
  x : Module.End k J
  /-- The second endomorphism. -/
  t : Module.End k J

namespace Corner

variable {k : Type} [Field k]

/-- The space of a corner is an additive group. -/
instance (A : Corner k) : AddCommGroup A.J := A.instAddCommGroup

/-- The space of a corner is a `k`-vector space. -/
instance (A : Corner k) : Module k A.J := A.instModule

/-- README 2.1: the monomial `x^i t^j` of a corner. -/
def mon (A : Corner k) (i j : ℕ) : Module.End k A.J :=
  A.x ^ i * A.t ^ j

/-- README 2.1: the tail `x^n J + t^n J`; `tail 1` is `𝔪J = xJ + tJ`. -/
def tail (A : Corner k) (n : ℕ) : Submodule k A.J :=
  LinearMap.range (A.x ^ n) ⊔ LinearMap.range (A.t ^ n)

/-- README 2.1: the quotient map `sq_n : J → J / tail_n`. -/
def square (A : Corner k) (n : ℕ) : A.J →ₗ[k] A.J ⧸ A.tail n :=
  (A.tail n).mkQ

/-- README 2.1: the staircase `Σ_(i<m) x^i t^(κ i) J` of `κ : [m] → ℕ`. -/
def stair (A : Corner k) {m : ℕ} (κ : Fin m → ℕ) : Submodule k A.J :=
  ⨆ i : Fin m, LinearMap.range (A.mon (i : ℕ) (κ i))

/-- README 2.1: the corner obeys the laws `(m, B)`: `x` and `t` commute, `x^m = 0` and
`t^B = 0`. -/
structure Laws (A : Corner k) (m B : ℕ) : Prop where
  commute : Commute A.x A.t
  x_pow : A.x ^ m = 0
  t_pow : A.t ^ B = 0

/-- README 2.1: the corner has size `(m, B, r)`: it is finite-dimensional of dimension `r·m·B`,
and `J / 𝔪J` has dimension at most `r`. -/
structure Size (A : Corner k) (m B r : ℕ) : Prop where
  finiteDimensional : FiniteDimensional k A.J
  finrank_eq : finrank k A.J = r * m * B
  finrank_head_le : finrank k (A.J ⧸ A.tail 1) ≤ r

/-- README 2.1: a morphism of corners, a linear map commuting with `x` and with `t`. -/
structure Hom (A D : Corner k) where
  /-- The linear map. -/
  f : A.J →ₗ[k] D.J
  comm_x : f ∘ₗ A.x = D.x ∘ₗ f
  comm_t : f ∘ₗ A.t = D.t ∘ₗ f

/-- README 2.1: the synthesis map of a linear map `f : V → J`, sending a family `z` indexed by
`[m] × [B]` to `Σ x^i t^j f(z (i, j))`. -/
def synth (A : Corner k) (m B : ℕ) {V : Type} [AddCommGroup V] [Module k V] (f : V →ₗ[k] A.J) :
    (Fin m × Fin B → V) →ₗ[k] A.J :=
  ∑ p : Fin m × Fin B, A.mon (p.1 : ℕ) (p.2 : ℕ) ∘ₗ f ∘ₗ LinearMap.proj p

end Corner

/-- README 2.4: the hull of `κ : [m] → ℕ` below `B`, `i ↦ min(B, min_(i' ≤ i) κ i')`. -/
def hull (B : ℕ) {m : ℕ} (κ : Fin m → ℕ) (i : Fin m) : ℕ :=
  min B ((Finset.Iic i).inf' Finset.nonempty_Iic κ)

namespace Corner

variable {k : Type} [Field k]

/-- README 2.3(a), free corners: a corner obeying the laws `(m, B)` with `mB > 0` and of size
`(m, B, r)` has a head `J / 𝔪J` of dimension exactly `r`, and the synthesis map of every linear
section of `J → J / 𝔪J` is bijective; so `J` is free of rank `r` over `k[x, t]/(x^m, t^B)`. -/
theorem Size.synth_bijective {A : Corner k} {m B r : ℕ} (hl : A.Laws m B) (hs : A.Size m B r)
    (hmB : 0 < m * B) :
    finrank k (A.J ⧸ A.tail 1) = r ∧
      ∀ f : (A.J ⧸ A.tail 1) →ₗ[k] A.J, A.square 1 ∘ₗ f = LinearMap.id →
        Function.Bijective (A.synth m B f) := by
  sorry

/-- README 2.4(a), staircases: for a corner obeying the laws `(m, B)` with `mB > 0` and of size
`(m, B, r)`, and every `κ : [m] → ℕ`, the quotient by the staircase of `κ` has dimension
`r·Σ_i hull B κ i`, and an element lies in the staircase exactly when the opposite monomials
`x^(m−1−i) t^(B−1−j)` of the positions `(i, j)` with `j < hull B κ i` all kill it. -/
theorem Size.stair_spec {A : Corner k} {m B r : ℕ} (hl : A.Laws m B) (hs : A.Size m B r)
    (hmB : 0 < m * B) (κ : Fin m → ℕ) :
    finrank k (A.J ⧸ A.stair κ) = r * ∑ i, hull B κ i ∧
      ∀ v : A.J, v ∈ A.stair κ ↔
        ∀ (i : Fin m) (j : ℕ), j < hull B κ i → A.mon (m - 1 - (i : ℕ)) (B - 1 - j) v = 0 := by
  sorry

/-- README 2.4(b), tails: for a corner obeying the laws `(m, B)` with `mB > 0` and of size
`(m, B, r)`, and every `n`, the quotient by `tail_n` has dimension `r·min(n, m)·min(n, B)`, and an
element lies in `tail_n` exactly when the opposite monomials of the positions `(i, j)` with
`i < min(n, m)` and `j < min(n, B)` all kill it. -/
theorem Size.tail_spec {A : Corner k} {m B r : ℕ} (hl : A.Laws m B) (hs : A.Size m B r)
    (hmB : 0 < m * B) (n : ℕ) :
    finrank k (A.J ⧸ A.tail n) = r * min n m * min n B ∧
      ∀ v : A.J, v ∈ A.tail n ↔
        ∀ i j : ℕ, i < min n m → j < min n B → A.mon (m - 1 - i) (B - 1 - j) v = 0 := by
  sorry

end Corner

/-! ## Layer 3: Setups and codes -/

/-- README 3.1: a setup for `d ≥ 2`: naturals `c, h, L, N, b` with `h ≥ 1`, `L ≥ d(h + 6)`,
`N ≥ 1` and `b ≥ (2ch + 2)(1 + dhL)N`. -/
structure Setup (d : ℕ) where
  /-- The slack `c`. -/
  c : ℕ
  /-- The height `h`. -/
  h : ℕ
  /-- The length `L`. -/
  L : ℕ
  /-- The precision `N`. -/
  N : ℕ
  /-- The block size `b`. -/
  b : ℕ
  two_le : 2 ≤ d
  h_pos : 0 < h
  L_ge : d * (h + 6) ≤ L
  N_pos : 0 < N
  b_ge : (2 * c * h + 2) * (1 + d * h * L) * N ≤ b

namespace Setup

variable {d : ℕ}

/-- README 3.1: `P = b²`. -/
def P (q : Setup d) : ℕ := q.b ^ 2

/-- README 3.1: `m = hP`. -/
def m (q : Setup d) : ℕ := q.h * q.P

/-- README 3.1: `B = LP`. -/
def B (q : Setup d) : ℕ := q.L * q.P

/-- README 3.1: `s = (h + 6)P`. -/
def s (q : Setup d) : ℕ := (q.h + 6) * q.P

/-- README 3.1: the letters `[d] × [h] × [L]`. -/
abbrev Letter (q : Setup d) : Type := Fin d × Fin q.h × Fin q.L

end Setup

/-- README 3.1: the `2d` sites, `Y i = (false, i)` and `W i = (true, i)`. -/
abbrev Site (d : ℕ) : Type := Bool × Fin d

/-- README 3.1: the site `Y_i`. -/
abbrev Y {d : ℕ} (i : Fin d) : Site d := (false, i)

/-- README 3.1: the site `W_i`. -/
abbrev W {d : ℕ} (i : Fin d) : Site d := (true, i)

/-- README 3.1: a family of cutoffs `κ σ : [m] → ℕ`, one for each site, is allowed if each is
antitone and `Σ_σ κ σ j ≤ d(s − j) − c` for every `j < m`. -/
structure Setup.Allowed {d : ℕ} (q : Setup d) (κ : Site d → Fin q.m → ℕ) : Prop where
  antitone : ∀ σ, Antitone (κ σ)
  sum_le : ∀ j : Fin q.m, ∑ σ, κ σ j ≤ d * (q.s - (j : ℕ)) - q.c

/-- README 3.2: a code over `k` for `d`: a corner at each site, a space of sections and linear
evaluations into the corners. -/
structure Code (k : Type) [Field k] (d : ℕ) : Type 1 where
  /-- The corner at each site. -/
  corner : Site d → Corner k
  /-- The space of sections. -/
  S : Type
  [instAddCommGroup : AddCommGroup S]
  [instModule : Module k S]
  /-- The evaluation at each site. -/
  ev : (σ : Site d) → S →ₗ[k] (corner σ).J

namespace Code

variable {k : Type} [Field k] {d : ℕ}

/-- The space of sections of a code is an additive group. -/
instance (A : Code k d) : AddCommGroup A.S := A.instAddCommGroup

/-- The space of sections of a code is a `k`-vector space. -/
instance (A : Code k d) : Module k A.S := A.instModule

/-- README 3.2: the code obeys the laws of `q`: every corner obeys the laws `(m, B)`. -/
def Laws (A : Code k d) (q : Setup d) : Prop :=
  ∀ σ, (A.corner σ).Laws q.m q.B

/-- README 3.2: the code has size `(q, r)`: it obeys the laws of `q`, every corner has size
`(m, B, r)`, and the sections form a finite-dimensional space of dimension at most
`r·Σ_(j<m) (d(s − j) + c)`. -/
structure Size (A : Code k d) (q : Setup d) (r : ℕ) : Prop where
  laws : A.Laws q
  corner_size : ∀ σ, (A.corner σ).Size q.m q.B r
  finiteDimensional : FiniteDimensional k A.S
  finrank_le : finrank k A.S ≤ r * ∑ j ∈ Finset.range q.m, (d * (q.s - j) + q.c)

/-- README 3.2: the code is layered for `q`: for every `j < m`, every `κ : sites → ℕ` with
`Σ κ ≤ d(s − j) − c` and every family `v` of values, some section `u` has
`ev σ u − x^j (v σ) ∈ x^(j+1) J + x^j t^(κ σ) J` at every site. -/
def Layered (A : Code k d) (q : Setup d) : Prop :=
  ∀ j < q.m, ∀ κ : Site d → ℕ, ∑ σ, κ σ ≤ d * (q.s - j) - q.c →
    ∀ v : (σ : Site d) → (A.corner σ).J, ∃ u : A.S, ∀ σ,
      A.ev σ u - ((A.corner σ).x ^ j) (v σ) ∈
        LinearMap.range ((A.corner σ).x ^ (j + 1)) ⊔ LinearMap.range ((A.corner σ).mon j (κ σ))

/-- README 3.2: the code is good of rank `r` for `q`: it has size `(q, r)`, and for every allowed
family `κ` and every family `v` of values, some section `u` has `ev σ u − v σ` in the staircase of
`κ σ` at every site. -/
structure Good (A : Code k d) (q : Setup d) (r : ℕ) : Prop extends A.Size q r where
  interpolate : ∀ κ : Site d → Fin q.m → ℕ, q.Allowed κ →
    ∀ v : (σ : Site d) → (A.corner σ).J, ∃ u : A.S, ∀ σ,
      A.ev σ u - v σ ∈ (A.corner σ).stair (κ σ)

/-- README 3.3: a morphism of codes: a linear map of sections and a corner morphism at each site,
compatible with the evaluations. -/
structure Hom (A D : Code k d) where
  /-- The map of sections. -/
  s : A.S →ₗ[k] D.S
  /-- The corner morphism at each site. -/
  cor : (σ : Site d) → (A.corner σ).Hom (D.corner σ)
  ev_comm : ∀ σ v, (cor σ).f (A.ev σ v) = D.ev σ (s v)

/-- README 3.3: a morphism of codes is an isomorphism if it is bijective on sections and at every
corner. -/
def Hom.IsIso {A D : Code k d} (φ : A.Hom D) : Prop :=
  Function.Bijective φ.s ∧ ∀ σ, Function.Bijective (φ.cor σ).f

/-- README 3.3: a morphism of codes is site-injective if it is injective at every corner. -/
def Hom.SiteInjective {A D : Code k d} (φ : A.Hom D) : Prop :=
  ∀ σ, Function.Injective (φ.cor σ).f

/-- README 3.3: `D` is an extension of `E` by `A`: morphisms `A → D → E` that are short exact on
sections and at every corner. -/
def ShortExact (A D E : Code k d) : Prop :=
  ∃ (f : A.Hom D) (g : D.Hom E),
    (Function.Injective f.s ∧ Function.Surjective g.s ∧ Function.Exact f.s g.s) ∧
      ∀ σ, Function.Injective (f.cor σ).f ∧ Function.Surjective (g.cor σ).f ∧
        Function.Exact (f.cor σ).f (g.cor σ).f

/-- README 3.3: `Iter A q n D`, `D` is an iterated extension of `n` copies of `A` for `q`: the
least relation holding when some morphism `A → D` is an isomorphism (with `n = 1`), and for an
extension `D` of `R` by `L`, obeying the laws of `q`, with `Iter A q n' L` and `Iter A q n'' R`
(with `n = n' + n''`). -/
inductive Iter (A : Code k d) (q : Setup d) : ℕ → Code k d → Prop
  | one {D : Code k d} (φ : A.Hom D) (hφ : φ.IsIso) : Iter A q 1 D
  | add {n' n'' : ℕ} {L D R : Code k d} (hL : Iter A q n' L) (hR : Iter A q n'' R)
      (hD : ShortExact L D R) (laws : D.Laws q) : Iter A q (n' + n'') D

/-- README 3.3: the product of a family of codes over any index type, with corners, sections and
evaluations taken componentwise. -/
def pi {I : Type} (A : I → Code k d) : Code k d where
  corner σ :=
    { J := (i : I) → ((A i).corner σ).J
      x := LinearMap.pi fun i => ((A i).corner σ).x ∘ₗ LinearMap.proj i
      t := LinearMap.pi fun i => ((A i).corner σ).t ∘ₗ LinearMap.proj i }
  S := (i : I) → (A i).S
  ev σ := LinearMap.pi fun i => (A i).ev σ ∘ₗ LinearMap.proj i

/-- README 3.3: the product `A^I` of copies of a code. -/
def copies (A : Code k d) (I : Type) : Code k d :=
  pi fun _ : I => A

end Code

/-! ### Tuples (RankTestsAndBlockApproximation §§1.1–1.3, restated under their names there) -/

/-- RankTestsAndBlockApproximation §1.1: a tuple on the alphabet `Λ` over `k`, a
finite-dimensional vector space with an endomorphism for each letter. -/
structure Tuple (k : Type) [Field k] (Λ : Type) : Type 1 where
  /-- The space of the tuple. -/
  V : Type
  [instAddCommGroup : AddCommGroup V]
  [instModule : Module k V]
  [instFiniteDimensional : FiniteDimensional k V]
  /-- The operator of each letter. -/
  op : Λ → V →ₗ[k] V

namespace Tuple

variable {k : Type} [Field k] {Λ : Type}

/-- The space of a tuple is an additive group. -/
instance (t : Tuple k Λ) : AddCommGroup t.V := t.instAddCommGroup

/-- The space of a tuple is a `k`-vector space. -/
instance (t : Tuple k Λ) : Module k t.V := t.instModule

/-- The space of a tuple is finite-dimensional. -/
instance (t : Tuple k Λ) : FiniteDimensional k t.V := t.instFiniteDimensional

/-- RankTestsAndBlockApproximation §1.1: the product of a finite family of tuples, the operators
acting coordinatewise. -/
def pi {ι : Type} [Fintype ι] (t : ι → Tuple k Λ) : Tuple k Λ where
  V := (i : ι) → (t i).V
  op a := LinearMap.pi fun i => (t i).op a ∘ₗ LinearMap.proj i

/-- RankTestsAndBlockApproximation §1.1: the product `t × u` of two tuples. -/
def prod (t u : Tuple k Λ) : Tuple k Λ where
  V := t.V × u.V
  op a := (t.op a).prodMap (u.op a)

/-- RankTestsAndBlockApproximation §1.1: the product `t^I` of copies of `t` over a finite set. -/
def copies (t : Tuple k Λ) (I : Type) [Fintype I] : Tuple k Λ :=
  pi fun _ : I => t

/-- RankTestsAndBlockApproximation §1.2: `t` is `δ`-near `u` when a linear isomorphism `f`
intertwines the operators on a subspace `S`, not necessarily invariant, with
`dim t ≤ dim S + δ · dim t`. -/
def Near (t u : Tuple k Λ) (δ : ℝ) : Prop :=
  ∃ (f : t.V ≃ₗ[k] u.V) (S : Submodule k t.V),
    (∀ a, ∀ v ∈ S, f (t.op a v) = u.op a (f v)) ∧
      (finrank k t.V : ℝ) ≤ finrank k S + δ * finrank k t.V

/-- RankTestsAndBlockApproximation §1.1: a short exact sequence `t → u → v` of tuples. -/
def ShortExact (t u v : Tuple k Λ) : Prop :=
  ∃ (f : t.V →ₗ[k] u.V) (g : u.V →ₗ[k] v.V),
    (∀ a, f ∘ₗ t.op a = u.op a ∘ₗ f) ∧ (∀ a, g ∘ₗ u.op a = v.op a ∘ₗ g) ∧
      Function.Injective f ∧ Function.Surjective g ∧ Function.Exact f g

end Tuple

/-- RankTestsAndBlockApproximation §1.1: a repertoire, a finite family of tuples, its
templates. -/
structure Repertoire (k : Type) [Field k] (Λ : Type) : Type 1 where
  /-- The number of templates. -/
  card : ℕ
  /-- The templates. -/
  template : Fin card → Tuple k Λ

/-- RankTestsAndBlockApproximation §1.3: approximability over a repertoire `C` with error `e`,
the least relation closed under the five rules: templates with error `0`, finite products, passing
from copies `t^I` (`I` nonempty) to `t`, nearness (adding its error), and splitting a short exact
sequence into the product of its ends. -/
inductive Approx {k : Type} [Field k] {Λ : Type} (C : Repertoire k Λ) : Tuple k Λ → ℝ → Prop
  | template (i : Fin C.card) : Approx C (C.template i) 0
  | pi {ι : Type} [Fintype ι] {t : ι → Tuple k Λ} {e : ℝ} (h : ∀ i, Approx C (t i) e) :
      Approx C (Tuple.pi t) e
  | of_copies {I : Type} [Fintype I] [Nonempty I] {t : Tuple k Λ} {e : ℝ}
      (h : Approx C (t.copies I) e) : Approx C t e
  | near {t u : Tuple k Λ} {e δ e' : ℝ} (h : Approx C t e) (hn : t.Near u δ) (he : e + δ ≤ e') :
      Approx C u e'
  | ses {t u v : Tuple k Λ} {e : ℝ} (hs : Tuple.ShortExact t u v) (h : Approx C u e) :
      Approx C (t.prod v) e

namespace Code

variable {k : Type} [Field k] {d : ℕ}

/-- README 3.4(a): the code `A` frames the tuple `τ` on the letters of `q`: linear maps
`H, V : V_τ → S` such that `sq_P ∘ ev ∘ H` is bijective at every `W i`, `sq_P ∘ ev ∘ V` is
bijective at every `Y i`, `ev_(Y i) (H v) = Σ_(a<h, b<L) x^(aP) t^(bP) ev_(Y i) (V (op (i, a, b) v))`,
and `op (i, a, b) = 0` whenever `a + b < h`. -/
def Frames (A : Code k d) (q : Setup d) (τ : Tuple k q.Letter) : Prop :=
  ∃ H V : τ.V →ₗ[k] A.S,
    (∀ i, Function.Bijective ((A.corner (W i)).square q.P ∘ₗ A.ev (W i) ∘ₗ H)) ∧
    (∀ i, Function.Bijective ((A.corner (Y i)).square q.P ∘ₗ A.ev (Y i) ∘ₗ V)) ∧
    (∀ i v, A.ev (Y i) (H v) = ∑ a : Fin q.h, ∑ b : Fin q.L,
      (A.corner (Y i)).mon ((a : ℕ) * q.P) ((b : ℕ) * q.P) (A.ev (Y i) (V (τ.op (i, a, b) v)))) ∧
    (∀ i (a : Fin q.h) (b : Fin q.L), (a : ℕ) + b < q.h → τ.op (i, a, b) = 0)

/-- README 3.4(b): `A` agrees with `D` at rank `r`: a space `S'` with linear maps `f : S' → S_A` and
`g : S' → S_D` such that `dim S_A ≤ dim f(S') + r` and, at every site and for every family
`(u_ab)` indexed by `[m] × [B]`, `Σ x^a t^b ev_A (f u_ab) = 0` exactly when
`Σ x^a t^b ev_D (g u_ab) = 0`. -/
def Agrees (A : Code k d) (q : Setup d) (r : ℕ) (D : Code k d) : Prop :=
  ∃ (S' : Type) (_ : AddCommGroup S') (_ : Module k S') (f : S' →ₗ[k] A.S) (g : S' →ₗ[k] D.S),
    finrank k A.S ≤ finrank k (LinearMap.range f) + r ∧
    ∀ σ (u : Fin q.m → Fin q.B → S'),
      (∑ a : Fin q.m, ∑ b : Fin q.B, (A.corner σ).mon a.val b.val (A.ev σ (f (u a b))) = 0 ↔
        ∑ a : Fin q.m, ∑ b : Fin q.B, (D.corner σ).mon a.val b.val (D.ev σ (g (u a b))) = 0)

end Code

/-- README 3.5: an extractor for `k` and `q`: a map `out` from codes to tuples on the letters of
`q` that sends a code good of rank `r` to a tuple of dimension `rP²` that it frames, codes good of
rank `r` that agree at rank `r` to `(1/N)`-near tuples, a finite product of good codes to a tuple
`(1/N)`-near the product of the values, and that passes approximability from an iterated extension
of copies of a good code to the code, at the cost `1/N`. -/
structure Extractor (k : Type) [Field k] {d : ℕ} (q : Setup d) : Type 1 where
  /-- The tuple extracted from a code. -/
  out : Code k d → Tuple k q.Letter
  dim : ∀ {A : Code k d} {r : ℕ}, A.Good q r → finrank k (out A).V = r * q.P ^ 2
  frames : ∀ {A : Code k d} {r : ℕ}, A.Good q r → A.Frames q (out A)
  agree : ∀ {A D : Code k d} {r : ℕ}, A.Good q r → D.Good q r → A.Agrees q r D →
    (out A).Near (out D) (1 / q.N)
  pi : ∀ {I : Type} [Fintype I] {A : I → Code k d} {r : I → ℕ}, (∀ i, (A i).Good q (r i)) →
    (Tuple.pi fun i => out (A i)).Near (out (Code.pi A)) (1 / q.N)
  descent : ∀ {A D : Code k d} {r n : ℕ} {C : Repertoire k q.Letter} {e : ℝ}, A.Good q r →
    A.Iter q n D → Approx C (out D) e → Approx C (out A) (e + 1 / q.N)

/-! ## Layer 4: Goodness -/

namespace Code

variable {k : Type} [Field k] {d : ℕ}

/-- README 4.1, goodness from layers: a code of size `(q, r)` that is layered for `q` is good of
rank `r`. -/
theorem Size.good_of_layered {A : Code k d} {q : Setup d} {r : ℕ} (hs : A.Size q r)
    (hl : A.Layered q) : A.Good q r := by
  sorry

/-- README 4.2, extensions: if `A` is good of rank `r`, `E` is good of rank `t`, `D` is an
extension of `E` by `A` and `D` obeys the laws of `q`, then `D` is good of rank `r + t`. -/
theorem ShortExact.good {A D E : Code k d} {q : Setup d} {r t : ℕ} (hA : A.Good q r)
    (hE : E.Good q t) (hx : ShortExact A D E) (hD : D.Laws q) : D.Good q (r + t) := by
  sorry

/-- README 4.3, finite products: the product of a finite family of codes good of ranks `r i` is
good of rank `Σ r i`. -/
theorem Good.pi {I : Type} [Fintype I] {A : I → Code k d} {q : Setup d} {r : I → ℕ}
    (h : ∀ i, (A i).Good q (r i)) : (Code.pi A).Good q (∑ i, r i) := by
  sorry

/-- README 4.4, iterated extensions: if `A` is good of rank `r` and `D` is an iterated extension
of `n` copies of `A`, then `D` is good of rank `n·r`. -/
theorem Iter.good {A D : Code k d} {q : Setup d} {r n : ℕ} (hA : A.Good q r)
    (hi : A.Iter q n D) : D.Good q (n * r) := by
  sorry

end Code

/-! ## Layer 6: Extraction -/

/-- README 6.4, the extraction theorem: over a field with at least `2d` elements, in particular
over every infinite field, an extractor exists for every setup. -/
theorem exists_extractor (k : Type) [Field k] {d : ℕ} (q : Setup d)
    (hk : ((2 * d : ℕ) : ℕ∞) ≤ ENat.card k) : Nonempty (Extractor k q) := by
  sorry

namespace Extractor

variable {k : Type} [Field k] {d : ℕ} {q : Setup d}

/-- README 6.5(a): an extractor sends codes good of rank `r` joined by a site-injective morphism
to `(1/N)`-near tuples. -/
theorem near_of_siteInjective (E : Extractor k q) {A D : Code k d} {r : ℕ} (hA : A.Good q r)
    (hD : D.Good q r) (φ : A.Hom D) (hφ : φ.SiteInjective) :
    (E.out A).Near (E.out D) (1 / q.N) := by
  sorry

/-- README 6.5(c), second claim: if the value of an extractor on a nonempty finite number of
copies of a good code is approximable with error `e`, its value on the code is approximable with
error `e + 1/N`. -/
theorem approx_of_copies (E : Extractor k q) {A : Code k d} {r : ℕ} (hA : A.Good q r)
    {C : Repertoire k q.Letter} {e : ℝ} {I : Type} [Fintype I] [Nonempty I]
    (ha : Approx C (E.out (A.copies I)) e) : Approx C (E.out A) (e + 1 / q.N) := by
  sorry

end Extractor

end TauCetiRoadmap.RankTestsAndBlockApproximationPartII

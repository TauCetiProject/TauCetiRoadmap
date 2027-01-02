module

public import Mathlib.Analysis.Convex.Basic
public import Mathlib.Analysis.Normed.Group.AddTorsor
public import Mathlib.Analysis.Normed.Ring.Basic
public import Mathlib.Topology.Algebra.ContinuousAffineMap

/-!
# Simultaneous near minimizers: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the headline theorems of the roadmap that are statable there,
together with the few definitions their statements need. Every definition has a real body.

Stated below:

* The sparse obstruction (README §1.8(c)): in a challenge game with budget `(e, M, n, R)` and a
  natural `T` with `2M < (1 + e)^T`, some set of at most `R^(2+20T)` rows has no cost table with
  values in `[1, M]` claiming at all of them. A finite-support measure on the candidates is read,
  as in HyperfiniteLengthCategoriesPartII §4.10(e), as a finitely supported function `C →₀ ℝ`
  with nonnegative values.
* The selection lemma (README §2.12(a)): on a compact convex desk in a real vector space carrying
  a topology, a ledger of closed convex cells feasible through `R^(7+20T)` in which every cost
  query is forced into `[1, M]` by `2R` cells admits one candidate per task whose comparison cells
  keep the ledger feasible through `R`.
* Trees of local responses (README §3.14(a)): for a good clock, a ledger feasible through
  `reach(r₀ + k)` has prefix-monotone extensions, feasible through `3`, that respond at tier `r₀`
  to every query bundle below `N` of every list of length at most `k`.

The coordinate forms of the two theorems above on desks (README §§2.12(b) and 3.14(b)) are these
statements for the space `X → ℝ` with the coordinate queries; they are README targets.

Headline theorem of the README that is not statable at the pins:

* Readiness of the selection oracle (README §4.21(b), and its form at an admissible clock,
  §4.21(a)). Its statement lives in the bounded universe of HyperfiniteLengthCategories (internal
  types `αˢ`, the quotation `★` and transfer, the collection's samples and stages) and uses the
  observers, nearness, specification and proposition ready of HyperfiniteLengthCategoriesPartV
  §1.2, built on that roadmap's tickets, readers, menus and fitting sets (§1.1). Neither Mathlib nor
  Tau Ceti has that universe or those observers at the pins. The same holds for the supporting
  statements of Layer 4 (the shelf queue, trails and the observer of a trail, §§4.17–4.20).
-/

@[expose] public section

namespace TauCetiRoadmap.SimultaneousNearMinimizers

open Finset

/-! ## Layer 1: the challenge game and its sparse obstruction -/

/-- A *budget* `(e, M, n, R)` (README §1.2(a)): `0 < e ≤ 1`, `1 ≤ M`, `2 ≤ R`, `n ≤ R` and
`16·n·M ≤ e·R`. -/
structure IsBudget (e M : ℝ) (n R : ℕ) : Prop where
  pos : 0 < e
  le_one : e ≤ 1
  one_le : 1 ≤ M
  two_le : 2 ≤ R
  le : n ≤ R
  mul_le : 16 * (n : ℝ) * M ≤ e * R

/-- A *challenge game* (README §1.2(b)) on a finite type `I` of tasks and a type `C` of
candidates: reals `e`, `M` and a natural `R` with `(e, M, #I, R)` a budget, and for every row
`a : I → C` and task `i` a finite-support measure `ch a i` on `C` (nonnegative weights), the
challenge, with at most `R` support points, the masses of the challenges of a row summing to `1`.
The last condition forces `I` to be nonempty. -/
structure ChallengeGame (I C : Type*) [Fintype I] where
  /-- The improvement factor is `1 + e`. -/
  e : ℝ
  /-- The upper end of the range of costs. -/
  M : ℝ
  /-- The width of the game. -/
  R : ℕ
  isBudget : IsBudget e M (Fintype.card I) R
  /-- The challenge of task `i` at row `a`. -/
  ch : (I → C) → I → C →₀ ℝ
  nonneg : ∀ a i c, 0 ≤ ch a i c
  card_support_le : ∀ a i, #(ch a i).support ≤ R
  sum_mass : ∀ a, ∑ i, (ch a i).sum (fun _ m ↦ m) = 1

namespace ChallengeGame

variable {I C : Type*} [Fintype I]

/-- The *incurred cost* `inc(w, a) = Σ_i hit(i, a)·w(i, a_i)` of a cost table `w` at a row `a`,
where `hit(i, a)` is the mass of the challenge `ch a i` (README §1.2(b)). -/
noncomputable def inc (G : ChallengeGame I C) (w : I → C → ℝ) (a : I → C) : ℝ :=
  ∑ i, ((G.ch a i).sum fun _ m ↦ m) * w i (a i)

/-- The *rival cost* `riv(w, a) = Σ_i E_(ch(a,i))[w(i, ·)]` of a cost table `w` at a row `a`
(README §1.2(b)). -/
noncomputable def riv (G : ChallengeGame I C) (w : I → C → ℝ) (a : I → C) : ℝ :=
  ∑ i, (G.ch a i).sum fun c m ↦ m * w i c

/-- A cost table is *in range* if all its values lie in `[1, M]` (README §1.2(b)). -/
def InRange (G : ChallengeGame I C) (w : I → C → ℝ) : Prop :=
  ∀ i c, w i c ∈ Set.Icc 1 G.M

/-- A cost table `w` *claims at* a row `a` if `(1 + e)·riv(w, a) ≤ inc(w, a)`: the row costs at
least `1 + e` times what its challengers cost (README §1.2(b)). -/
def Claims (G : ChallengeGame I C) (w : I → C → ℝ) (a : I → C) : Prop :=
  (1 + G.e) * G.riv w a ≤ G.inc w a

/-- **The sparse obstruction** (README §1.8(c); OAI26lib, `EllipticRank/Particle/Round.lean`,
obstruct). In a challenge game with a nonempty set of candidates, if `2M < (1 + e)^T`, some docket of at most
`R^(2+20T)` rows has no cost table in range claiming at all of its rows. Neither the number of
tasks nor the number of candidates enters the bound. -/
theorem exists_sparse_obstruction [Nonempty C] (G : ChallengeGame I C) {T : ℕ}
    (hT : 2 * G.M < (1 + G.e) ^ T) :
    ∃ d : Finset (I → C), #d ≤ G.R ^ (2 + 20 * T) ∧
      ∀ w, G.InRange w → ¬ ∀ a ∈ d, G.Claims w a := by
  sorry

end ChallengeGame

/-! ## Layer 2: feasible systems and the selection lemma -/

section Desk

variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]

/-- A *ledger* is a set of *cells*, closed convex subsets of `E` (README §2.9(a)). -/
def IsLedger (L : Set (Set E)) : Prop :=
  ∀ c ∈ L, IsClosed c ∧ Convex ℝ c

/-- `L` *deduces* `P` on the desk `Ω` with `n` cells, `L ⊢_n P` (README §2.9(a)): some at most
`n` cells of `L` force `P` at every point of `Ω` lying in all of them. -/
def Deduces (Ω : Set E) (L : Set (Set E)) (n : ℕ) (P : E → Prop) : Prop :=
  ∃ s : Finset (Set E), (s : Set (Set E)) ⊆ L ∧ #s ≤ n ∧ ∀ x ∈ Ω, (∀ c ∈ s, x ∈ c) → P x

/-- `L` is *feasible through* `n` on `Ω` if it does not deduce `False` with `n` cells, that is,
any at most `n` cells of `L` meet inside `Ω` (README §2.9(a)). -/
def FeasibleThrough (Ω : Set E) (L : Set (Set E)) (n : ℕ) : Prop :=
  ¬ Deduces Ω L n fun _ ↦ False

/-- The *comparison cell* `cmp_e(f, g) = {x | f(x) ≤ (1 + e)·g(x)}` of two queries (README
§2.12). -/
def comparisonCell (e : ℝ) (f g : E →ᴬ[ℝ] ℝ) : Set E :=
  {x | f x ≤ (1 + e) * g x}

/-- **The selection lemma** (README §2.12(a); coordinate form OAI26lib,
`EllipticRank/Particle/Picks.lean`, picks).
Let `Ω` be a compact convex subset of a real vector space `E` carrying a topology, `L` a ledger
of closed convex cells, `I` a finite set of tasks, `C` a nonempty set of candidates and
`key i c` a continuous affine cost query for each task and candidate. If `(e, M, #I, R)` is a
budget, `2M < (1 + e)^T`, `L` is feasible through `R^(7+20T)` and every cost `key i c` is forced
into `[1, M]` by `2R` cells of `L`, then for some choice `a : I → C` the ledger `L` with all the
comparison cells `cmp_e(key i (a i), key i c)` adjoined is feasible through `R`. -/
theorem exists_selection {Ω : Set E} (hΩ : IsCompact Ω) (hΩc : Convex ℝ Ω)
    {L : Set (Set E)} (hL : IsLedger L) {I C : Type*} [Fintype I] [Nonempty C]
    (key : I → C → E →ᴬ[ℝ] ℝ) {e M : ℝ} {R T : ℕ}
    (hB : IsBudget e M (Fintype.card I) R) (hT : 2 * M < (1 + e) ^ T)
    (hfeas : FeasibleThrough Ω L (R ^ (7 + 20 * T)))
    (hbox : ∀ i c, Deduces Ω L (2 * R) fun x ↦ key i c x ∈ Set.Icc 1 M) :
    ∃ a : I → C, FeasibleThrough Ω
      (L ∪ Set.range fun p : I × C ↦ comparisonCell e (key p.1 (a p.1)) (key p.1 p.2)) R := by
  sorry

/-! ## Layer 3: responses and the schedule -/

/-- A *clock* `(e, M, T, N, r)` (README §3.13(a)). -/
structure Clock where
  /-- The improvement factor is `1 + e`. -/
  e : ℝ
  /-- The upper end of the range of costs. -/
  M : ℝ
  /-- The number of rounds. -/
  T : ℕ
  /-- The bound on the sizes of query bundles. -/
  N : ℕ
  /-- The base of the reaches. -/
  r : ℕ

/-- A clock is *good* if `(e, M, N, r)` is a budget, `r ≥ 3` and `2M < (1 + e)^T` (README
§3.13(a)). -/
def Clock.Good (c : Clock) : Prop :=
  IsBudget c.e c.M c.N c.r ∧ 3 ≤ c.r ∧ 2 * c.M < (1 + c.e) ^ c.T

/-- The *reach* `reach(n) = r^((9+20T)^n)` of a clock (README §3.13(a)). -/
def Clock.reach (c : Clock) (n : ℕ) : ℕ :=
  c.r ^ ((9 + 20 * c.T) ^ n)

/-- A *query bundle* (README §3.13(b)): a finite set of queries whose values are asked for, and
a finite set of menus, each a set of queries, in which a near-minimal choice is asked for. -/
structure QueryBundle (E : Type*) [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] where
  /-- The queries whose values are asked for. -/
  queries : Finset (E →ᴬ[ℝ] ℝ)
  /-- The menus. -/
  menus : Finset (Set (E →ᴬ[ℝ] ℝ))

/-- A query bundle is *below* `n` if it has at most `n` queries and at most `n` menus (README
§3.13(b)). -/
def QueryBundle.Below (q : QueryBundle E) (n : ℕ) : Prop :=
  #q.queries ≤ n ∧ #q.menus ≤ n

/-- `L` *pins* the finite set `s` of queries at `v` if one cell of `L` forces `q(x) = v(q)` for
every `q ∈ s` (README §2.10). -/
def Pins (Ω : Set E) (L : Set (Set E)) (s : Finset (E →ᴬ[ℝ] ℝ)) (v : (E →ᴬ[ℝ] ℝ) → ℝ) :
    Prop :=
  Deduces Ω L 1 fun x ↦ ∀ q ∈ s, q x = v q

/-- A menu `μ` is *answered* in `L` if some `a ∈ μ` has `L ⊢_1 a(x) ≤ (1 + e)·f(x)` for every
`f ∈ μ` (README §3.13(b)). -/
def Answered (Ω : Set E) (L : Set (Set E)) (e : ℝ) (μ : Set (E →ᴬ[ℝ] ℝ)) : Prop :=
  ∃ a ∈ μ, ∀ f ∈ μ, Deduces Ω L 1 fun x ↦ a x ≤ (1 + e) * f x

/-- A menu `μ` is *broken* in `L` if some `f ∈ μ` has `L ⊢_1 ¬(1 < f(x) < M)` (README
§3.13(b)). -/
def Broken (Ω : Set E) (L : Set (Set E)) (M : ℝ) (μ : Set (E →ᴬ[ℝ] ℝ)) : Prop :=
  ∃ f ∈ μ, Deduces Ω L 1 fun x ↦ ¬ (1 < f x ∧ f x < M)

/-- `L` *responds at tier* `n` to the query bundle `q` over `Base`, for the clock `c` (README
§3.13(b)): for some values `v`, `L` pins the queries of `q` at `v`, and every nonempty menu of
`q` is answered in `L` or broken in some ledger `B ⊇ Base` that is feasible through `reach(n)`
and pins the queries of `q` at `v`. -/
def RespondsAt (Ω : Set E) (c : Clock) (Base L : Set (Set E)) (n : ℕ) (q : QueryBundle E) :
    Prop :=
  ∃ v, Pins Ω L q.queries v ∧ ∀ μ ∈ q.menus, μ.Nonempty →
    Answered Ω L c.e μ ∨ ∃ B : Set (Set E), IsLedger B ∧ Base ⊆ B ∧
      FeasibleThrough Ω B (c.reach n) ∧ Pins Ω B q.queries v ∧ Broken Ω B c.M μ

/-- **Trees of responses** (README §3.14(a); coordinate form OAI26lib,
`EllipticRank/Particle/Tree.lean`, tree).
Let `Ω` be a compact convex subset of a real vector space carrying a topology, `c` a good
clock, `Base ⊆ L` with `L` a ledger feasible through `reach(r₀ + k)`. There is a map `F` from
finite lists of query bundles to ledgers containing `L`, increasing along prefixes, such that for
every list `l` of length at most `k` the ledger `F l` is feasible through `3` and responds at tier
`r₀` over `Base` to every query bundle of `l` that is below `N`. -/
theorem exists_responseTree {Ω : Set E} (hΩ : IsCompact Ω) (hΩc : Convex ℝ Ω)
    {c : Clock} (hc : c.Good) {Base L : Set (Set E)} (hL : IsLedger L) (hBase : Base ⊆ L)
    {r₀ k : ℕ} (hfeas : FeasibleThrough Ω L (c.reach (r₀ + k))) :
    ∃ F : List (QueryBundle E) → Set (Set E),
      (∀ l, IsLedger (F l) ∧ L ⊆ F l) ∧ (∀ l l', l <+: l' → F l ⊆ F l') ∧
      ∀ l, l.length ≤ k → FeasibleThrough Ω (F l) 3 ∧
        ∀ q ∈ l, q.Below c.N → RespondsAt Ω c Base (F l) r₀ q := by
  sorry

end Desk

end TauCetiRoadmap.SimultaneousNearMinimizers

module

public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.NumberTheory.Zsqrtd.GaussianInt
public import Mathlib.Order.Filter.AtTopBot.Defs

/-!
# No patch rule by diagonalization, part VI: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, with the simple definitions they need.
Tau Ceti has none of these objects, so nothing is imported from it.

Stated here:

* the step from the crossing rule to the patch rule in the dyadic reading, with `M = 12000 K + 3`
  and at most `2 ^ w + 2 (M w + 1) ≤ 2 ^ (2 w)` pieces (README 5.4(b),
  `crossingRule_imp_patchRule`); and its form for legs that are any distinct darts and all `L, H`
  (README 5.4(c), `crossingRule_imp_patchRule_darts`). Its form for the two-error crossing rule of
  ArithmeticTensorPrices §5.1 (README 5.4(d)) is the composition of README 1.1(a) and 5.4(b), and
  is not stated again;
* the comparison of the crossing rule on labels with the rule of ArithmeticTensorPrices §5.1
  (README 1.1(a), `crossingRule_iff_twoErrorCrossingRule`);
* straightening: under the crossing rule, every small polygon has an approximation by at most
  `2 ^ w` pieces at precision `A w` (README 5.2(c), `Polygon.straighten`);
* the decoder of a small polygon without fat crossings, in the form of thinness at depth `100 w`
  (README 4.2(b) with 2.4(e), `Polygon.isThin_eval`).

Every headline of the README is statable at the pins and is stated. The objects of
NoPatchRuleByDiagonalization §§2.1 and 3.2 that these statements use (port maps, connectedness,
flows, areas, disks, local rules and their smallness, partition functions and pieces), the
`P`-closeness of ArithmeticTensorPrices §3.1 and the words, square terms and two-error crossing
rule of its §5.1 are restated here as those sections define them, since a roadmap file imports no
other. Not restated: networks, grafting, boxes and decoders (README 2.2–2.4), signed families and
interval trees (README Layer 3), webs as objects of their own, tags, the initial polygon, quads,
spots and children (README 4.1, 4.3, 4.4), the calculus of closeness, the depth lemma, clipping
and masks (README 5.1–5.3, 5.4(a)), and the Checks: they are README targets, and none of the
statements above needs them.
-/

@[expose] public section

noncomputable section

open Classical Filter

namespace TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVI

/-! ## Layer 1: The crossing rule on labels -/

/-- A `d`-label (Conventions): a number in `{0, …, 2 ^ d - 1}`. -/
abbrev Label (d : ℕ) : Type := Fin (2 ^ d)

/-- A term at width `w` (README 1.1): widths `u, v` with `u + v ≤ w`, four integral tables on
`(w-labels) × (u-labels) × (v-labels)` and an integer exponent. -/
structure Term (w : ℕ) where
  /-- The width of the sides `12` and `34`. -/
  u : ℕ
  /-- The width of the sides `23` and `41`. -/
  v : ℕ
  load_le : u + v ≤ w
  /-- The table at the party `1`. -/
  t₁ : Label w → Label u → Label v → ℤ
  /-- The table at the party `2`. -/
  t₂ : Label w → Label u → Label v → ℤ
  /-- The table at the party `3`. -/
  t₃ : Label w → Label u → Label v → ℤ
  /-- The table at the party `4`. -/
  t₄ : Label w → Label u → Label v → ℤ
  /-- The exponent. -/
  exponent : ℤ

namespace Term

/-- The contraction of a term around the square `1, 2, 3, 4` (README 1.1):
`Σ_{i,j} Σ_{a,b} t₁(x₁, i, b) t₂(x₂, i, a) t₃(x₃, j, a) t₄(x₄, j, b)`, with `i, j` over the
`u`-labels and `a, b` over the `v`-labels. -/
def contract {w : ℕ} (τ : Term w) (x₁ x₂ x₃ x₄ : Label w) : ℤ :=
  ∑ i : Label τ.u, ∑ j : Label τ.u, ∑ a : Label τ.v, ∑ b : Label τ.v,
    τ.t₁ x₁ i b * τ.t₂ x₂ i a * τ.t₃ x₃ j a * τ.t₄ x₄ j b

/-- A term at width `w` has height `C` (README 1.1) when `|e| ≤ C w` and every entry of its four
tables has absolute value at most `2 ^ (C w)`. -/
def HasHeight {w : ℕ} (τ : Term w) (C : ℕ) : Prop :=
  |τ.exponent| ≤ ((C * w : ℕ) : ℤ) ∧
    ∀ x i a, |τ.t₁ x i a| ≤ 2 ^ (C * w) ∧ |τ.t₂ x i a| ≤ 2 ^ (C * w) ∧
      |τ.t₃ x i a| ≤ 2 ^ (C * w) ∧ |τ.t₄ x i a| ≤ 2 ^ (C * w)

end Term

/-- **The crossing rule** CR (README 1.1): for all `A, D` with `D ≥ 1` there is `C` such that for
all large `w` some `r ≤ 2 ^ ⌊w / D⌋` terms at width `w` of height `C` have, at all `w`-labels
`x₁, …, x₄`, an integer `z` with
`|[x₁ = x₃ ∧ x₂ = x₄] - Σ_i 2 ^ (e_i) c_i(x₁, x₂, x₃, x₄) - 2 ^ (A w) z| ≤ 2 ^ (-A w)`. -/
def CrossingRule : Prop :=
  ∀ A D : ℕ, 1 ≤ D → ∃ C : ℕ, ∀ᶠ w in atTop,
    ∃ (r : ℕ) (τ : Fin r → Term w), r ≤ 2 ^ (w / D) ∧ (∀ i, (τ i).HasHeight C) ∧
      ∀ x₁ x₂ x₃ x₄ : Label w, ∃ z : ℤ,
        |(if x₁ = x₃ ∧ x₂ = x₄ then 1 else 0 : ℝ) -
            ∑ i, (2 : ℝ) ^ (τ i).exponent * ((τ i).contract x₁ x₂ x₃ x₄ : ℝ) -
            (2 : ℝ) ^ (A * w) * z| ≤ (2 : ℝ) ^ (-((A * w : ℕ) : ℤ))

/-- `P`-closeness of complex numbers (ArithmeticTensorPrices §3.1, restated): `x - y = 2 ^ P g + e`
with `g` a Gaussian integer and `|e| ≤ 2 ^ (-P)`. -/
def IsPClose (P : ℕ) (x y : ℂ) : Prop :=
  ∃ (g : GaussianInt) (e : ℂ), x - y = 2 ^ P * GaussianInt.toComplex g + e ∧
    ‖e‖ ≤ (2 : ℝ) ^ (-(P : ℝ))

/-- A word of length `n`: an element of `{0, 1} ^ n`, the index set of a party in
ArithmeticTensorPrices §5.1. -/
abbrev Word (n : ℕ) : Type := Fin n → Bool

/-- A square term of widths `(u, v)` and load `u + v ≤ w` (ArithmeticTensorPrices §5.1,
restated): four integral tables on `{0, 1} ^ w × {0, 1} ^ u × {0, 1} ^ v`. -/
structure SquareTerm (w : ℕ) where
  /-- The width of the sides `12` and `34`. -/
  u : ℕ
  /-- The width of the sides `23` and `41`. -/
  v : ℕ
  load_le : u + v ≤ w
  /-- The table at the party `1`. -/
  t₁ : Word w → Word u → Word v → ℤ
  /-- The table at the party `2`. -/
  t₂ : Word w → Word u → Word v → ℤ
  /-- The table at the party `3`. -/
  t₃ : Word w → Word u → Word v → ℤ
  /-- The table at the party `4`. -/
  t₄ : Word w → Word u → Word v → ℤ

/-- The coordinate of a square term at the words `x₁, …, x₄` (ArithmeticTensorPrices §5.1):
`Σ t₁(x₁, i, b) t₂(x₂, i, a) t₃(x₃, j, a) t₄(x₄, j, b)` over `u`-bit words `i, j` and `v`-bit
words `a, b`. -/
def SquareTerm.contract {w : ℕ} (τ : SquareTerm w) (x₁ x₂ x₃ x₄ : Word w) : ℤ :=
  ∑ i : Word τ.u, ∑ j : Word τ.u, ∑ a : Word τ.v, ∑ b : Word τ.v,
    τ.t₁ x₁ i b * τ.t₂ x₂ i a * τ.t₃ x₃ j a * τ.t₄ x₄ j b

/-- **The two-error crossing rule** of ArithmeticTensorPrices §5.1, restated on words: for all
integers `A ≥ 0` and `D ≥ 1` there is an integer `C` such that for all large `w` the crossing
tensor `X_w`, with coordinate `[x₁ = x₃ ∧ x₂ = x₄]`, is `(A w)`-close to a sum of at most
`2 ^ ⌊w / D⌋` terms `2 ^ e τ` of height `C` at width `w`: `τ` a square term of load at most `w`
whose tables are bounded by `2 ^ (C w)` in absolute value, and `|e| ≤ C w`.
ArithmeticTensorPricesPartII states the same rule on coordinate tensors under the name
CrossingRule of its own namespace; in this file that name is the rule on labels of README 1.1,
equivalent to this one by README 1.1(a). -/
def TwoErrorCrossingRule : Prop :=
  ∀ A D : ℕ, 1 ≤ D → ∃ C : ℤ, ∀ᶠ w in atTop,
    ∃ (r : ℕ) (τ : Fin r → SquareTerm w) (e : Fin r → ℤ), r ≤ 2 ^ (w / D) ∧
      (∀ i, |e i| ≤ C * w ∧ ∀ x a b,
        ((|(τ i).t₁ x a b| : ℤ) : ℝ) ≤ (2 : ℝ) ^ (C * w) ∧
          ((|(τ i).t₂ x a b| : ℤ) : ℝ) ≤ (2 : ℝ) ^ (C * w) ∧
          ((|(τ i).t₃ x a b| : ℤ) : ℝ) ≤ (2 : ℝ) ^ (C * w) ∧
          ((|(τ i).t₄ x a b| : ℤ) : ℝ) ≤ (2 : ℝ) ^ (C * w)) ∧
      ∀ x₁ x₂ x₃ x₄ : Word w,
        IsPClose (A * w) (if x₁ = x₃ ∧ x₂ = x₄ then 1 else 0)
          (∑ i, (2 : ℂ) ^ e i * ((τ i).contract x₁ x₂ x₃ x₄ : ℂ))

/-- **Comparison** (README 1.1(a)). The crossing rule on labels holds if and only if the two-error
crossing rule of ArithmeticTensorPrices §5.1 holds. -/
theorem crossingRule_iff_twoErrorCrossingRule : CrossingRule ↔ TwoErrorCrossingRule := by
  sorry

/-! ## Layer 2: Networks, decoders and decodable tables -/

/-- A port map on `V` (NoPatchRuleByDiagonalization §2.1, restated): an involution of the darts
`V × {0, 1, 2, 3}`; a dart it fixes is a stub. -/
structure PortMap (V : Type*) where
  /-- The partner of a dart. -/
  partner : V × Fin 4 → V × Fin 4
  involutive : Function.Involutive partner

namespace PortMap

/-- Connectedness (NoPatchRuleByDiagonalization §2.1): any two vertices are joined by a chain of
vertices, each holding a dart whose partner lies at the next. -/
def Connected {V : Type*} (G : PortMap V) : Prop :=
  ∀ v v' : V, Relation.ReflTransGen (fun a b => ∃ i, (G.partner (a, i)).1 = b) v v'

/-- A flow exposed on a list `l` of darts with values in `ℚ²` (NoPatchRuleByDiagonalization §2.1):
the four values at every vertex sum to `0`, and `u(d') = -u(d)` for every dart `d` not in `l`
with partner `d'`. -/
def IsFlow {V : Type*} (G : PortMap V) (l : List (V × Fin 4)) (u : V × Fin 4 → ℚ × ℚ) : Prop :=
  (∀ v, ∑ i, u (v, i) = 0) ∧ ∀ d, d ∉ l → u (G.partner d) = -u d

end PortMap

/-- `wedge(x, y) = x₁ y₂ - x₂ y₁` (Conventions). -/
def wedge (x y : ℚ × ℚ) : ℚ := x.1 * y.2 - x.2 * y.1

/-- `area(p₁, …, p_r) = Σ_{i < j} wedge(p_i, p_j)` (Conventions). -/
def area : List (ℚ × ℚ) → ℚ
  | [] => 0
  | p :: l => (l.map (wedge p)).sum + area l

/-- The total area of an assignment of vectors to the darts of a finite set: the sum over the
vertices of the area of the four values in port order. -/
def totalArea {V : Type*} [Fintype V] (u : V × Fin 4 → ℚ × ℚ) : ℚ :=
  ∑ v, area [u (v, 0), u (v, 1), u (v, 2), u (v, 3)]

/-- `G` is a disk along `l` (NoPatchRuleByDiagonalization §2.1): every flow exposed on `l` has
total area the area of its list of values along `l`. -/
def PortMap.IsDisk {V : Type*} [Fintype V] (G : PortMap V) (l : List (V × Fin 4)) : Prop :=
  ∀ u, G.IsFlow l u → totalArea u = area (l.map u)

/-- A local rule (NoPatchRuleByDiagonalization §3.2, restated): finitely many states, a message
(a pair of natural numbers) for every state and port, and an integer weight for every state. -/
structure LocalRule where
  /-- The states. -/
  State : Type
  [fintype : Fintype State]
  /-- The message of a state at a port. -/
  message : State → Fin 4 → ℕ × ℕ
  /-- The weight of a state. -/
  weight : State → ℤ

attribute [instance] LocalRule.fintype

/-- Smallness at width `w` (NoPatchRuleByDiagonalization §3.2): at most `2 ^ w` states, both
numbers of every message below `2 ^ w`, and every weight in `{-1, 0, 1}`. -/
def LocalRule.Small (ρ : LocalRule) (w : ℕ) : Prop :=
  Fintype.card ρ.State ≤ 2 ^ w ∧
    (∀ y i, (ρ.message y i).1 < 2 ^ w ∧ (ρ.message y i).2 < 2 ^ w) ∧
      ∀ y, ρ.weight y ∈ ({-1, 0, 1} : Set ℤ)

/-- The partition function at the legs `leg` and the values `x` (NoPatchRuleByDiagonalization
§3.2, and README 2.2 for legs that are distinct darts): the sum of the products of the weights over
the choices of a state at every vertex such that the message at the partner of every dart other
than a leg is the swap of the message at the dart, and the message at the `i`-th leg is `x i`. -/
def PortMap.partitionFunction {V : Type*} [Fintype V] (G : PortMap V) (ρ : V → LocalRule)
    {s : ℕ} (leg : Fin s → V × Fin 4) (x : Fin s → ℕ × ℕ) : ℤ :=
  ∑ y : (∀ v, (ρ v).State),
    if (∀ d, d ∉ Set.range leg →
          (ρ (G.partner d).1).message (y (G.partner d).1) (G.partner d).2 =
            ((ρ d.1).message (y d.1) d.2).swap) ∧
        ∀ i, (ρ (leg i).1).message (y (leg i).1) (leg i).2 = x i
    then ∏ v, (ρ v).weight (y v) else 0

/-- A piece for `s` legs (NoPatchRuleByDiagonalization §3.2, restated): a connected patch on at
most `3 s` vertices whose legs are `s` distinct stubs along which it is a disk, with an integer
exponent. -/
structure Piece (s : ℕ) where
  /-- The number of vertices. -/
  card : ℕ
  card_le : card ≤ 3 * s
  /-- The port map. -/
  map : PortMap (Fin card)
  /-- The local rules. -/
  rule : Fin card → LocalRule
  /-- The legs. -/
  leg : Fin s → Fin card × Fin 4
  leg_injective : Function.Injective leg
  leg_stub : ∀ i, map.partner (leg i) = leg i
  connected : map.Connected
  disk : map.IsDisk (List.ofFn leg)
  /-- The exponent. -/
  exponent : ℤ

/-- The partition function `Z_P` of a piece at the values `x` of its legs. -/
def Piece.value {s : ℕ} (P : Piece s) (x : Fin s → ℕ × ℕ) : ℤ :=
  P.map.partitionFunction P.rule P.leg x

/-- A boundary value for `s` legs at width `w` (Conventions): a `w`-message, a pair of
`w`-labels, at each of the positions `0, …, s - 1`. -/
abbrev BoundaryValue (w s : ℕ) : Type := Fin s → Label w × Label w

/-- A boundary value read as an element of `(ℕ²) ^ s`. -/
def BoundaryValue.toSignals {w s : ℕ} (x : BoundaryValue w s) : Fin s → ℕ × ℕ :=
  fun i => ((x i).1.val, (x i).2.val)

/-- Thinness at depth `d` (PlanarPricesInPositiveCharacteristic §2.3; README 2.4(e)): boundary
values `ρ_i` and integers `M(x, i)`, `i` a `d`-label, with `τ(x) = Σ_i τ(ρ_i) M(x, i)` for every
`x`, such that for every `g ∈ {-1, 0, 1} ^ (d-labels)` and every integer `e` some piece with
exponent `e` and rules small at width `3 d + 2 w` has partition function `Σ_i g_i M(x, i)` at every
boundary value `x`. -/
def IsThin {w s : ℕ} (τ : BoundaryValue w s → ℤ) (d : ℕ) : Prop :=
  ∃ (ρ : Label d → BoundaryValue w s) (M : BoundaryValue w s → Label d → ℤ),
    (∀ x, τ x = ∑ i, τ (ρ i) * M x i) ∧
      ∀ g : Label d → ℤ, (∀ i, |g i| ≤ 1) → ∀ e : ℤ,
        ∃ P : Piece s, P.exponent = e ∧ (∀ v, (P.rule v).Small (3 * d + 2 * w)) ∧
          ∀ x, P.value x.toSignals = ∑ i, g i * M x i

/-! ## Layer 3: Signed representatives and interval trees -/

/-- A relation `χ` on `ℕ`, its pairs read as chords, is non-crossing (README 3.2) when no
`a < i < b < j` has `χ a b` and `χ i j`. -/
def Noncrossing (χ : ℕ → ℕ → Prop) : Prop :=
  ∀ a i b j : ℕ, a < i → i < b → b < j → χ a b → ¬ χ i j

/-! ## Layer 4: Webs, polygons and uncrossing -/

/-- A mixing on a type (README 4.1): for every set `S` of sites a map `mix_S` with
`mix_S(mix_S(x, y), mix_S(y, x)) = x`. -/
structure Mixing (Ω : Type*) where
  /-- The mixing along a set of sites. -/
  mix : Set ℕ → Ω → Ω → Ω
  mix_mix : ∀ S x y, mix S (mix S x y) (mix S y x) = x

namespace Mixing

/-- A function `f` on a mixing space is local at the site `i` (README 4.1) when
`f(mix_S(x, y))` is `f(x)` for `i ∈ S` and `f(y)` otherwise. -/
def IsLocal {Ω β : Type*} (X : Mixing Ω) (i : ℕ) (f : Ω → β) : Prop :=
  ∀ S x y, f (X.mix S x y) = if i ∈ S then f x else f y

/-- An integer function `g` is separable (README 4.1) when
`g(mix_S(x, y)) g(mix_S(y, x)) = g(x) g(y)` for every set of sites `S` and all `x, y`. -/
def IsSeparable {Ω : Type*} (X : Mixing Ω) (g : Ω → ℤ) : Prop :=
  ∀ S x y, g (X.mix S x y) * g (X.mix S y x) = g x * g y

/-- The joint space of a polygon (README 4.2): boundary values, the position `i` placed at the
site `i`, times a mixing space, mixed componentwise. -/
def joint {Ω : Type*} (X : Mixing Ω) (w s : ℕ) : Mixing (BoundaryValue w s × Ω) where
  mix S z z' := (fun i => if (i : ℕ) ∈ S then z.1 i else z'.1 i, X.mix S z.2 z'.2)
  mix_mix S z z' := by
    refine Prod.ext (funext fun i => ?_) (X.mix_mix S z.2 z'.2)
    by_cases h : (i : ℕ) ∈ S <;> simp [h]

end Mixing

/-- An edge among `N` sites (README 4.1): a pair `src ≤ tgt < N`, loops allowed. -/
abbrev Edge (N : ℕ) : Type := {e : Fin N × Fin N // e.1 ≤ e.2}

/-- The source of an edge. -/
def Edge.src {N : ℕ} (e : Edge N) : ℕ := e.1.1

/-- The target of an edge. -/
def Edge.tgt {N : ℕ} (e : Edge N) : ℕ := e.1.2

/-- A polygon with `N` sites, width `w` and `s` terminals (README 4.2): a finite mixing space, a
web on the joint space (on every edge a strand of some width `d_e`, two `d_e`-label valued maps
local at the source and at the target), and a separable integer kernel on the joint space. -/
structure Polygon (N w s : ℕ) where
  /-- The internal states. -/
  State : Type
  [fintype : Fintype State]
  /-- The mixing of the internal states. -/
  mixing : Mixing State
  /-- The width of the strand on each edge. -/
  width : Edge N → ℕ
  /-- The label read at the source of each strand. -/
  α : (e : Edge N) → BoundaryValue w s × State → Label (width e)
  /-- The label read at the target of each strand. -/
  β : (e : Edge N) → BoundaryValue w s × State → Label (width e)
  α_local : ∀ e, (mixing.joint w s).IsLocal e.src (α e)
  β_local : ∀ e, (mixing.joint w s).IsLocal e.tgt (β e)
  /-- The kernel. -/
  kernel : BoundaryValue w s × State → ℤ
  kernel_separable : (mixing.joint w s).IsSeparable kernel

attribute [instance] Polygon.fintype

namespace Polygon

variable {N w s : ℕ}

/-- The web of a polygon holds at a point of the joint space when every strand reads equal labels
at its two ends. -/
def Holds (P : Polygon N w s) (z : BoundaryValue w s × P.State) : Prop :=
  ∀ e, P.α e z = P.β e z

/-- The evaluation (README 4.2): `eval(x) = Σ_y [the web holds at (x, y)] g(x, y)`. -/
def eval (P : Polygon N w s) (x : BoundaryValue w s) : ℤ :=
  ∑ y : P.State, if P.Holds (x, y) then P.kernel (x, y) else 0

/-- The load at a site `i` (README 4.1): `Σ_e d_e ([i = src] + [i = tgt])`, a loop counting
twice. -/
def load (P : Polygon N w s) (i : ℕ) : ℕ :=
  ∑ e : Edge N, P.width e * ((if i = e.src then 1 else 0) + (if i = e.tgt then 1 else 0))

/-- Smallness with constant `C` (README 4.2): at most `2 ^ (C w)` internal states, kernel of
absolute value at most `2 ^ (C w)`, and every load at most `32 w`. -/
def Small (P : Polygon N w s) (C : ℕ) : Prop :=
  Fintype.card P.State ≤ 2 ^ (C * w) ∧ (∀ z, |P.kernel z| ≤ 2 ^ (C * w)) ∧
    ∀ i, P.load i ≤ 32 * w

/-- `Fat_k` (README 4.1): some strand from the site `a` to the site `b` has width at least `k`. -/
def Fat (P : Polygon N w s) (k a b : ℕ) : Prop :=
  ∃ e : Edge N, e.src = a ∧ e.tgt = b ∧ k ≤ P.width e

/-- **Decoders without fat crossings** (README 4.2(b), its second clause, in the form of 2.4(e);
PlanarPricesInPositiveCharacteristic §2.3(c)). Let a polygon with `N` sites, width `w` and
`1 ≤ s ≤ N` terminals be small with constant `C`, with `N² k ≤ w` and
`2 C w + 100 w + 2 ≤ 2 ^ (35 w)`. If no two strands of width at least `k` cross, its evaluation is
thin at depth `100 w`. -/
theorem isThin_eval {C k : ℕ} (P : Polygon N w s) (hP : P.Small C) (hk : N ^ 2 * k ≤ w)
    (hC : 2 * C * w + 100 * w + 2 ≤ 2 ^ (35 * w)) (hs : 1 ≤ s) (hsN : s ≤ N)
    (hnc : Noncrossing (P.Fat k)) : IsThin P.eval (100 * w) := by
  sorry

end Polygon

/-! ## Layer 5: Approximation, straightening and the patch rule -/

/-- Closeness on real numbers (Conventions; ArithmeticTensorPrices §3.1 at `P = m`, read on real
numbers): `x` is `m`-close to `y` when `x - y = 2 ^ m g + e` with `g ∈ ℤ` and `|e| ≤ 2 ^ (-m)`. -/
def IsClose (m : ℕ) (x y : ℝ) : Prop :=
  ∃ g : ℤ, |x - y - (2 : ℝ) ^ m * g| ≤ (2 : ℝ) ^ (-(m : ℤ))

/-- An approximation `(n, d)` of a polygon (README 5.1): at most `2 ^ d` pieces for `s` legs, with
rules small at width `1000 w` and any exponents `e_j`, such that at every boundary value `x` the
evaluation is `n`-close to `Σ_j 2 ^ (e_j) Z_j(x)`. -/
def Polygon.HasApprox {N w s : ℕ} (P : Polygon N w s) (n d : ℕ) : Prop :=
  ∃ (c : ℕ) (Q : Fin c → Piece s), c ≤ 2 ^ d ∧ (∀ j v, ((Q j).rule v).Small (1000 * w)) ∧
    ∀ x, IsClose n (P.eval x) (∑ j, (2 : ℝ) ^ (Q j).exponent * ((Q j).value x.toSignals : ℝ))

/-- **Straightening** (README 5.2(c)). Assume the crossing rule. For all `N, C, A`, for all large
`w`, every polygon with `N` sites, width `w` and `1 ≤ s ≤ N` terminals, small with constant `C`, has
an approximation `(A w, w)`. -/
theorem Polygon.straighten (hCR : CrossingRule) (N C A : ℕ) :
    ∀ᶠ w in atTop, ∀ s : ℕ, 1 ≤ s → s ≤ N → ∀ P : Polygon N w s, P.Small C →
      P.HasApprox (A * w) w := by
  sorry

/-- A piece meets the bounds `(K, M, L, H, w)` (README 5.3; the bounds of the patch rule of
NoPatchRuleByDiagonalization §3.2 and ArithmeticTensorPricesPartII §8.1): its exponent `e` has
`-L w ≤ e ≤ (H + M) w`, its rules are small at width `1000 (K + 1) w`, and they are small at width
`1000 w` when `(-L + M) w < e < H w`. -/
def Piece.MeetsBounds {s : ℕ} (P : Piece s) (K M L H w : ℕ) : Prop :=
  -(L : ℤ) * w ≤ P.exponent ∧ P.exponent ≤ ((H : ℤ) + M) * w ∧
    (∀ v, (P.rule v).Small (1000 * (K + 1) * w)) ∧
    ((-(L : ℤ) + M) * w < P.exponent → P.exponent < (H : ℤ) * w →
      ∀ v, (P.rule v).Small (1000 * w))

/-- The partition function of a patch is, at every value `x ∈ (ℕ²) ^ s` of its legs, the sum
`Σ_j 2 ^ (e_j) Z_j(x)` in `ℝ` over at most `2 ^ w + 2 (M w + 1)` pieces `P_j`, a count at most
`2 ^ (2 w)`, each meeting the bounds `(K, M, L, H, w)` (README 5.4(b), (c)). -/
def ExpandsByPieces (K M L H w : ℕ) {V : Type} [Fintype V] (G : PortMap V)
    (ρ : V → LocalRule) {s : ℕ} (leg : Fin s → V × Fin 4) : Prop :=
  ∃ (c : ℕ) (P : Fin c → Piece s), c ≤ 2 ^ w + 2 * (M * w + 1) ∧ c ≤ 2 ^ (2 * w) ∧
    (∀ j, (P j).MeetsBounds K M L H w) ∧
    ∀ x : Fin s → ℕ × ℕ,
      (G.partitionFunction ρ leg x : ℝ) = ∑ j, (2 : ℝ) ^ (P j).exponent * ((P j).value x : ℝ)

/-- **The crossing rule implies the patch rule** (README 5.4(b); ArithmeticTensorPricesPartII
§8.1(b)). Assume the crossing rule and put `M = 12000 K + 3`. For all `L, H > 2 M` and all large
`w`, every patch with at most `K` vertices, rules small at width `w` and `s ≥ 1` distinct stubs as
legs has partition function `Σ_j 2 ^ (e_j) Z_j` in `ℝ` at every value of the legs, over at most
`2 ^ w + 2 (M w + 1) ≤ 2 ^ (2 w)` pieces meeting the bounds `(K, M, L, H, w)`: the patch rule of
NoPatchRuleByDiagonalization §3.2 in the dyadic reading, with this `M`. It is the case of
`crossingRule_imp_patchRule_darts` for legs that are stubs and `L, H > 2 M`, kept as the form the
patch rule asks for. -/
theorem crossingRule_imp_patchRule (hCR : CrossingRule) (K L H : ℕ)
    (hL : 2 * (12000 * K + 3) < L) (hH : 2 * (12000 * K + 3) < H) :
    ∀ᶠ w in atTop, ∀ (V : Type) [Fintype V], Fintype.card V ≤ K →
      ∀ (G : PortMap V) (ρ : V → LocalRule), (∀ v, (ρ v).Small w) →
        ∀ (s : ℕ), 0 < s → ∀ leg : Fin s → V × Fin 4, Function.Injective leg →
          (∀ i, G.partner (leg i) = leg i) →
          ExpandsByPieces K (12000 * K + 3) L H w G ρ leg := by
  sorry

/-- **General form** (README 5.4(c)). Assume the crossing rule and put `M = 12000 K + 3`. For all
`L, H ∈ ℕ` and all large `w`, every patch with at most `K` vertices, rules small at width `w` and
`s ≥ 1` legs that are any distinct darts has partition function `Σ_j 2 ^ (e_j) Z_j` in `ℝ` at every
value of the legs, over at most `2 ^ w + 2 (M w + 1) ≤ 2 ^ (2 w)` pieces meeting the bounds
`(K, M, L, H, w)`. -/
theorem crossingRule_imp_patchRule_darts (hCR : CrossingRule) (K L H : ℕ) :
    ∀ᶠ w in atTop, ∀ (V : Type) [Fintype V], Fintype.card V ≤ K →
      ∀ (G : PortMap V) (ρ : V → LocalRule), (∀ v, (ρ v).Small w) →
        ∀ (s : ℕ), 0 < s → ∀ leg : Fin s → V × Fin 4, Function.Injective leg →
          ExpandsByPieces K (12000 * K + 3) L H w G ρ leg := by
  sorry

end TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVI

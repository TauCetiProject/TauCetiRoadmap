module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Data.Set.Card
public import Mathlib.Tactic.DeriveFintype

/-!
# Obstruction to mixing: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, together with the simple definitions
those statements need. Every other target, API item, Check and worked example is in the README.

Stated here:

* the packing inequality for relative ranks of an isotone valuation with values in a linearly
  ordered abelian group (README 0.29), the general form behind the cube obstruction;
* exact price reciprocity for a move of a shape (README 1.3(d)), the factorisation of the price
  ratio into tolls and taxes (README 1.5(a)) and the fog drop (README 1.6(c));
* the injectivity of the one-bit step: the tile assignment and the final register state of the
  two-register coder determine the pass and the tile index, with the count of final states
  (README 3.17(c));
* the lane count for every medium of a stage (README 5.26(d), (e)).

Not statable at the pins:

* the cube obstruction (README 2.12(c)) and the stencil inequality behind it (README 2.12(d)).
  Both are statements about length categories at a scale: they need internal types, transfer
  and legality (HyperfiniteLengthCategories), scales with the residue field `R_G` and residue
  sums (HyperfiniteLengthCategoriesPartII), and length categories with their lattices of
  subobjects, dimensions in `R_G`, leakage and hyperfinite products
  (HyperfiniteLengthCategoriesPartIII). Neither the pinned Mathlib nor the pinned Tau Ceti has
  these carriers.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.ObstructionToMixing

/-! ## Layer 0: Logarithmic comparison and packing by relative rank -/

/-- **Packing by relative rank** (README 0.29). Let `v` be an isotone valuation on a lattice
with a least element, with values in a linearly ordered abelian group: it satisfies the
modular law `v (a ⊔ b) + v (a ⊓ b) = v a + v b` and is monotone. Let `X i ≤ D` for every index
of a finite type with `n` elements, and let `r` and `e ≥ 0` bound the relative ranks
`rel(a, b) = v a − v (a ⊓ b)` by `r ≤ rel(X i, Y i)` and `rel(X j, Y i) ≤ e` for `i ≠ j`. Then
`n • r − (n choose 2) • e ≤ v D − v ⊥`, and hence `n • (r − n • e) ≤ v D − v ⊥`. -/
theorem packing_by_relative_rank {L Γ ι : Type*} [Lattice L] [OrderBot L]
    [AddCommGroup Γ] [LinearOrder Γ] [IsOrderedAddMonoid Γ] [Fintype ι]
    (v : L → Γ) (hmod : ∀ a b, v (a ⊔ b) + v (a ⊓ b) = v a + v b) (hmono : Monotone v)
    (D : L) (X Y : ι → L) (hXD : ∀ i, X i ≤ D) (r e : Γ) (he : 0 ≤ e)
    (hdiag : ∀ i, r ≤ v (X i) - v (X i ⊓ Y i))
    (hoff : ∀ i j, i ≠ j → v (X j) - v (X j ⊓ Y i) ≤ e) :
    Fintype.card ι • r - (Fintype.card ι).choose 2 • e ≤ v D - v ⊥ ∧
      Fintype.card ι • (r - Fintype.card ι • e) ≤ v D - v ⊥ := by
  sorry

/-! ## Layer 1: Stages, shapes and prices -/

/-- A stage (README 1.1): a power of two `n ≥ 2^40`, a natural `half` and a real `L` with
`(n^500)^10000 ≤ L ≤ e^n` and `1 ≤ half ≤ L`. -/
structure MixingStage where
  /-- The primary size. -/
  n : ℕ
  /-- A natural number between `1` and `L`. -/
  half : ℕ
  /-- The auxiliary real parameter. -/
  L : ℝ
  two_pow_forty_le : 2 ^ 40 ≤ n
  isPowTwo : ∃ k : ℕ, n = 2 ^ k
  lower : ((n : ℝ) ^ 500) ^ 10000 ≤ L
  upper : L ≤ Real.exp n
  one_le_half : 1 ≤ half
  half_le : (half : ℝ) ≤ L

/-- `N = n` as a real number (README 1.1). -/
def MixingStage.realN (p : MixingStage) : ℝ := p.n

/-- `A = n^500` (README 1.1). -/
def MixingStage.bigA (p : MixingStage) : ℕ := p.n ^ 500

/-- The dimension `d = n^200` of the stage's environment (README 1.1). -/
def MixingStage.dim (p : MixingStage) : ℕ := p.n ^ 200

/-- `w = n^100`, the capacity of red (README 1.1). -/
def MixingStage.wUnit (p : MixingStage) : ℕ := p.n ^ 100

/-- `marker = n^120`, the capacity of mark (README 1.1). -/
def MixingStage.markCap (p : MixingStage) : ℕ := p.n ^ 120

/-- `spec = n^140`, the capacity of fog (README 1.1). -/
def MixingStage.fogCap (p : MixingStage) : ℕ := p.n ^ 140

/-- `cat = n^90`, the width of a catalyst register (README 1.1). -/
def MixingStage.catWidth (p : MixingStage) : ℕ := p.n ^ 90

/-- The tolerance `s = exp(−N^40)` of the stage's environment (README 1.1). -/
def MixingStage.sEnv (p : MixingStage) : ℝ := Real.exp (-(p.realN ^ 40))

/-- The four hues (README Conventions, 1.2). -/
inductive MixingHue where
  | red
  | blue
  | mark
  | fog
  deriving DecidableEq, Fintype

/-- The capacities `full(red) = w`, `full(blue) = 47 w`, `full(mark) = marker` and
`full(fog) = spec` (README Conventions). -/
def MixingStage.capacity (p : MixingStage) : MixingHue → ℕ
  | .red => p.wUnit
  | .blue => 47 * p.wUnit
  | .mark => p.markCap
  | .fog => p.fogCap

/-- A shape (README 1.2): counts below the capacities, some non-fog hue full. -/
structure CountShape (p : MixingStage) where
  /-- The count at each hue. -/
  cnt : MixingHue → ℕ
  cnt_le : ∀ i, cnt i ≤ p.capacity i
  exists_full : ∃ i, i ≠ MixingHue.fog ∧ cnt i = p.capacity i

/-- The bits of a shape, `Σ_i n_i − w` (README 1.2). -/
def CountShape.bitCount {p : MixingStage} (s : CountShape p) : ℕ := (∑ i, s.cnt i) - p.wUnit

/-- A move `s → t` along the hue `i` by `k` (README 1.2): `t` adds `k` to the count of `s` at `i`
and agrees with `s` elsewhere. -/
def CountShape.IsMove {p : MixingStage} (s t : CountShape p) (i : MixingHue) (k : ℕ) : Prop :=
  t.cnt i = s.cnt i + k ∧ ∀ j, j ≠ i → t.cnt j = s.cnt j

open Classical in
/-- `erase_i` (README 1.2): set the count at `i` to `0` if the result is a shape, and change
nothing otherwise. -/
def CountShape.eraseAt {p : MixingStage} (s : CountShape p) (i : MixingHue) : CountShape p :=
  if h : ∃ j, j ≠ MixingHue.fog ∧ Function.update s.cnt i 0 j = p.capacity j then
    { cnt := Function.update s.cnt i 0
      cnt_le := fun j => by
        by_cases hj : j = i
        · subst hj; simp
        · rw [Function.update_of_ne hj]; exact s.cnt_le j
      exists_full := h }
  else s

/-- `chip = log 2 / d` (README 1.3). -/
def MixingStage.chipLen (p : MixingStage) : ℝ := Real.log 2 / p.dim

/-- `path(k) = k · chip` (README 1.3). -/
def MixingStage.pathLen (p : MixingStage) (k : ℕ) : ℝ := k * p.chipLen

/-- `q(k) = e^(path k)` (README 1.3). -/
def MixingStage.qFactor (p : MixingStage) (k : ℕ) : ℝ := Real.exp (p.pathLen k)

/-- `x(k) = q(k) − 1` (README 1.3). -/
def MixingStage.xRise (p : MixingStage) (k : ℕ) : ℝ := p.qFactor k - 1

/-- `y(k) = 1 − e^(−path k)` (README 1.3). -/
def MixingStage.yFall (p : MixingStage) (k : ℕ) : ℝ := 1 - Real.exp (-p.pathLen k)

/-- The offset `ox = path(w) − 20 · path(cat)` (README 1.3). -/
def MixingStage.xOffset (p : MixingStage) : ℝ := p.pathLen p.wUnit - 20 * p.pathLen p.catWidth

/-- `bias = 2 · path(w) · path(marker) + N^(−186)` (README 1.3). -/
def MixingStage.biasTerm (p : MixingStage) : ℝ :=
  2 * p.pathLen p.wUnit * p.pathLen p.markCap + 1 / p.realN ^ 186

/-- The offset `oy = ox − bias` (README 1.3). -/
def MixingStage.yOffset (p : MixingStage) : ℝ := p.xOffset - p.biasTerm

/-- The dial `P = 2 + (Σ_i x(n_i) − ox)` of a shape (README 1.3). -/
def CountShape.dialP {p : MixingStage} (s : CountShape p) : ℝ :=
  2 + ((∑ i, p.xRise (s.cnt i)) - p.xOffset)

/-- The dial `B = 2 − (Σ_i y(n_i) − oy)` of a shape (README 1.3). -/
def CountShape.dialB {p : MixingStage} (s : CountShape p) : ℝ :=
  2 - ((∑ i, p.yFall (s.cnt i)) - p.yOffset)

/-- `defect = 1 − (P − 1)(B − 1)` (README 1.3). -/
def CountShape.defectOf {p : MixingStage} (s : CountShape p) : ℝ :=
  1 - (s.dialP - 1) * (s.dialB - 1)

/-- **Exact price reciprocity** (README 1.3(d)). For every move `s → t` along `i` by `k`,
`P(t) B(s) − q(k) P(s) B(t) = x(k) · defect(erase_i s)`. -/
theorem CountShape.IsMove.dial_reciprocity {p : MixingStage} {s t : CountShape p}
    {i : MixingHue} {k : ℕ} (h : s.IsMove t i k) :
    t.dialP * s.dialB - p.qFactor k * s.dialP * t.dialB = p.xRise k * (s.eraseAt i).defectOf := by
  sorry

/-- The number `lanes = 2^(bits + 4 cat)` of a shape (README 1.5). -/
def CountShape.laneCount {p : MixingStage} (s : CountShape p) : ℕ :=
  2 ^ (s.bitCount + 4 * p.catWidth)

/-- `price = lanes · B^d / P^(d+8)` (README 1.5). -/
def CountShape.priceOf {p : MixingStage} (s : CountShape p) : ℝ :=
  (s.laneCount : ℝ) * s.dialB ^ p.dim / s.dialP ^ (p.dim + 8)

/-- The toll `x(k) · defect(erase_i s) / (P(t) B(s))` of a move `s → t` (README 1.5). -/
def CountShape.tollOf {p : MixingStage} (s t : CountShape p) (i : MixingHue) (k : ℕ) : ℝ :=
  p.xRise k * (s.eraseAt i).defectOf / (t.dialP * s.dialB)

/-- The tax `q(s_i) x(k) / P(t)` of a move `s → t` (README 1.5). -/
def CountShape.taxOf {p : MixingStage} (s t : CountShape p) (i : MixingHue) (k : ℕ) : ℝ :=
  p.qFactor (s.cnt i) * p.xRise k / t.dialP

/-- **The price ratio of a move** (README 1.5(a)). For every move `s → t` along `i` by `k`,
`price(t)/price(s) = (1 − toll)^d (1 − tax)^8`, the toll and the tax lie in `[0, 1]`, and the
price does not rise. -/
theorem CountShape.IsMove.price_ratio_eq {p : MixingStage} {s t : CountShape p}
    {i : MixingHue} {k : ℕ} (h : s.IsMove t i k) :
    t.priceOf / s.priceOf = (1 - s.tollOf t i k) ^ p.dim * (1 - s.taxOf t i k) ^ 8 ∧
      s.tollOf t i k ∈ Set.Icc (0 : ℝ) 1 ∧ s.taxOf t i k ∈ Set.Icc (0 : ℝ) 1 ∧
      t.priceOf ≤ s.priceOf := by
  sorry

/-- The shape `clear` with every non-fog hue full and no fog (README 1.6). -/
def MixingStage.clearShape (p : MixingStage) : CountShape p where
  cnt := Function.update p.capacity MixingHue.fog 0
  cnt_le := fun j => by
    by_cases hj : j = MixingHue.fog
    · subst hj; simp
    · rw [Function.update_of_ne hj]
  exists_full := ⟨MixingHue.red, by decide, Function.update_of_ne (by decide) _ _⟩

/-- `unit = price(clear)` (README 1.6). -/
def MixingStage.unitPrice (p : MixingStage) : ℝ := p.clearShape.priceOf

/-- `signal = (log 2)^3 / (2 N^40)` (README 1.6). -/
def MixingStage.signalLevel (p : MixingStage) : ℝ := Real.log 2 ^ 3 / (2 * p.realN ^ 40)

/-- `count = 1 + ((n_red + n_blue − w)/w) · (n_mark/marker)`, computed in `ℝ` (README 1.6). -/
def CountShape.countRatio {p : MixingStage} (s : CountShape p) : ℝ :=
  1 + (((s.cnt .red : ℝ) + s.cnt .blue - p.wUnit) / p.wUnit) * ((s.cnt .mark : ℝ) / p.markCap)

/-- **Filling the fog costs the third-order signal** (README 1.6(c)). For every shape with a
full fog, `|1 − price/unit − signal · count| ≤ N^(−43)`. -/
theorem CountShape.fog_drop {p : MixingStage} (s : CountShape p)
    (hs : s.cnt .fog = p.fogCap) :
    |1 - s.priceOf / p.unitPrice - p.signalLevel * s.countRatio| ≤ 1 / p.realN ^ 43 := by
  sorry

/-! ## Layer 2: Boards, cubes and the cube obstruction

Only the glyphs and boards of README 2.8 are defined here; the cubes and the cube obstruction
need length categories at a scale (module docstring). -/

/-- Glyphs, the elements of `(Fin 16)³` (README 2.8). -/
abbrev GlyphTriple := Fin 16 × Fin 16 × Fin 16

/-- `cross(a, b)`, the number of coordinates at which two glyphs agree (README 2.8). -/
def GlyphTriple.agreement (a b : GlyphTriple) : ℕ :=
  (if a.1 = b.1 then 1 else 0) + (if a.2.1 = b.2.1 then 1 else 0) +
    (if a.2.2 = b.2.2 then 1 else 0)

/-- Glyphs are orthogonal when they agree at no coordinate or at exactly two (README 2.8). -/
def GlyphTriple.IsOrthogonal (a b : GlyphTriple) : Prop :=
  a.agreement b = 0 ∨ a.agreement b = 2

/-- `Compat(i, a, j, b)` (README 2.8): exactly one of `i, j` is fog; or `{i, j}` is
`{red, mark}` and the glyphs are orthogonal; or `{i, j}` is `{red, blue}` or `{blue, mark}` and
the glyphs are equal. -/
def HueCompat (i : MixingHue) (a : GlyphTriple) (j : MixingHue) (b : GlyphTriple) : Prop :=
  if i = MixingHue.fog ∨ j = MixingHue.fog then i ≠ j
  else if (i = MixingHue.red ∧ j = MixingHue.mark) ∨ (i = MixingHue.mark ∧ j = MixingHue.red) then
    a.IsOrthogonal b
  else i ≠ j ∧ a = b

/-- A board (README 2.8): a shape with a glyph at each hue, the default glyph at the full hues
and at fog, and compatible glyphs at any two distinct pending hues. -/
structure GlyphBoard (p : MixingStage) extends CountShape p where
  /-- The glyph at each hue. -/
  glyph : MixingHue → GlyphTriple
  glyph_full : ∀ i, cnt i = p.capacity i → glyph i = default
  glyph_fog : glyph MixingHue.fog = default
  compat : ∀ i j, cnt i < p.capacity i → cnt j < p.capacity j → i ≠ j →
    HueCompat i (glyph i) j (glyph j)

/-! ## Layer 3: The one-bit step as a convolution of boxes -/

/-- `width(b) = 2^(cat + b)` (README 3.13). -/
def MixingStage.laneWidth (p : MixingStage) (b : ℕ) : ℕ := 2 ^ (p.catWidth + b)

/-- A rise (README 3.13): a move `src → dst` along a hue by one. -/
structure OneBitRise (p : MixingStage) where
  /-- The source shape. -/
  src : CountShape p
  /-- The target shape. -/
  dst : CountShape p
  /-- The hue of the move. -/
  hue : MixingHue
  isMove : src.IsMove dst hue 1

/-- `bit`, the count of the source at the hue of the rise (README 3.13). -/
def OneBitRise.bitIdx {p : MixingStage} (r : OneBitRise p) : ℕ := r.src.cnt r.hue

/-- `t = q(bit) x(1) / P(src)` (README 3.13). -/
def OneBitRise.relRise {p : MixingStage} (r : OneBitRise p) : ℝ :=
  p.qFactor r.bitIdx * p.xRise 1 / r.src.dialP

/-- `u = y(1) / (q(bit) B(src))` (README 3.13). -/
def OneBitRise.relFall {p : MixingStage} (r : OneBitRise p) : ℝ :=
  p.yFall 1 / (p.qFactor r.bitIdx * r.src.dialB)

/-- `I = width(bit)` (README 3.13). -/
def OneBitRise.palette {p : MixingStage} (r : OneBitRise p) : ℕ := p.laneWidth r.bitIdx

/-- `K = A^500` (README 3.14). -/
def MixingStage.zCount (p : MixingStage) : ℕ := p.bigA ^ 500

/-- `band = 1 − A^(−200)` (README 3.14). -/
def MixingStage.bandFactor (p : MixingStage) : ℝ := 1 - 1 / (p.bigA : ℝ) ^ 200

/-- `span = t · side`, where `side = row/(1 + t)`, `row = zone/K` and `zone = band · (1 − u)`
(README 3.14). -/
def OneBitRise.ySpan {p : MixingStage} (r : OneBitRise p) : ℝ :=
  r.relRise * (p.bandFactor * (1 - r.relFall) / p.zCount / (1 + r.relRise))

/-- `T = ⌊band · u / span⌋` (README 3.14). -/
def OneBitRise.yCount {p : MixingStage} (r : OneBitRise p) : ℕ :=
  ⌊p.bandFactor * r.relFall / r.ySpan⌋₊

/-- `rate = K / T` (README 3.14). -/
def OneBitRise.rateOf {p : MixingStage} (r : OneBitRise p) : ℝ := p.zCount / (r.yCount : ℝ)

/-- `bypass = ⌊lanes(src) / I⌋` (README 3.14). -/
def OneBitRise.bypassCount {p : MixingStage} (r : OneBitRise p) : ℕ :=
  r.src.laneCount / r.palette

/-- The three turns of the coder (README 3.16). -/
inductive RegisterTurn where
  | take
  | keep
  | emit

/-- `buckets(m) = ⌈rate · m⌉` (README 3.16). -/
def OneBitRise.bucketCount {p : MixingStage} (r : OneBitRise p) (m : ℕ) : ℕ :=
  ⌈r.rateOf * m⌉₊

/-- `turn(m)`: take below `A` buckets, emit above `4A`, keep otherwise (README 3.16). -/
def OneBitRise.turnAt {p : MixingStage} (r : OneBitRise p) (m : ℕ) : RegisterTurn :=
  if r.bucketCount m < p.bigA then .take
  else if 4 * p.bigA < r.bucketCount m then .emit
  else .keep

/-- `main(τ, m)`: `2m`, `m` or `⌊(m + 1)/2⌋` (README 3.16). -/
def RegisterTurn.mainSize : RegisterTurn → ℕ → ℕ
  | .take, m => 2 * m
  | .keep, m => m
  | .emit, m => (m + 1) / 2

/-- The widths of the schedule: `width(0) = A`, `width(i + 1) = main(turn(width i),
buckets(width i))` (README 3.16). -/
def OneBitRise.mainWidth {p : MixingStage} (r : OneBitRise p) : ℕ → ℕ
  | 0 => p.bigA
  | i + 1 => (r.turnAt (r.mainWidth i)).mainSize (r.bucketCount (r.mainWidth i))

/-- `mode(i) = turn(width i)` (README 3.16). -/
def OneBitRise.modeAt {p : MixingStage} (r : OneBitRise p) (i : ℕ) : RegisterTurn :=
  r.turnAt (r.mainWidth i)

/-- The next main register: `2g + b`, `g` or `⌊g/2⌋` (README 3.16). -/
def RegisterTurn.nextMain : RegisterTurn → ℕ → ℕ → ℕ
  | .take, g, b => 2 * g + b
  | .keep, g, _ => g
  | .emit, g, _ => g / 2

/-- The next extra register: `⌊a/2⌋`, `a` or `2a + (g mod 2)` (README 3.16). -/
def RegisterTurn.nextExtra : RegisterTurn → ℕ → ℕ → ℕ
  | .take, a, _ => a / 2
  | .keep, a, _ => a
  | .emit, a, g => 2 * a + g % 2

/-- `pair(τ, a, g) = (next main(τ, g, a mod 2), next extra(τ, a, g))` (README 3.16). -/
def RegisterTurn.regPair (τ : RegisterTurn) (a g : ℕ) : ℕ × ℕ :=
  (τ.nextMain g (a % 2), τ.nextExtra a g)

/-- `ticket(i, σ, k) = k · width(i) + σ` (README 3.16). -/
def OneBitRise.ticketOf {p : MixingStage} (r : OneBitRise p) (i σ k : ℕ) : ℕ :=
  k * r.mainWidth i + σ

/-- `send(i, σ, k) = min(⌊ticket / divby⌋, T − 1)` with `divby(i) = rate · width(i)`
(README 3.16). -/
def OneBitRise.sendOf {p : MixingStage} (r : OneBitRise p) (i σ k : ℕ) : ℕ :=
  min ⌊(r.ticketOf i σ k : ℝ) / (r.rateOf * r.mainWidth i)⌋₊ (r.yCount - 1)

/-- `digit(i, σ, k) = ticket mod buckets(width i)` (README 3.16). -/
def OneBitRise.digitOf {p : MixingStage} (r : OneBitRise p) (i σ k : ℕ) : ℕ :=
  r.ticketOf i σ k % r.bucketCount (r.mainWidth i)

/-- `step(i, (m, e), k) = pair(mode i, e, digit(i, m, k))` (README 3.16). -/
def OneBitRise.regStep {p : MixingStage} (r : OneBitRise p) (i : ℕ) (v : ℕ × ℕ) (k : ℕ) :
    ℕ × ℕ :=
  (r.modeAt i).regPair v.2 (r.digitOf i v.1 k)

/-- The registers `reg(a, j, i)`: `reg(a, j, 0) = (0, a)` and
`reg(a, j, i + 1) = step(i, reg(a, j, i), j_i)`, with `j_i = 0` for `i ≥ d` (README 3.17). -/
def OneBitRise.regAt {p : MixingStage} (r : OneBitRise p) (a : ℕ) (j : Fin p.dim → Fin p.zCount) :
    ℕ → ℕ × ℕ
  | 0 => (0, a)
  | i + 1 => r.regStep i (r.regAt a j i) (if h : i < p.dim then (j ⟨i, h⟩ : ℕ) else 0)

/-- The tile assignment `assign(a, j)_i = send(i, state(a, j, i), j_i)`, `state` being the
first register (README 3.17). -/
def OneBitRise.assignTile {p : MixingStage} (r : OneBitRise p) (a : ℕ)
    (j : Fin p.dim → Fin p.zCount) : Fin p.dim → ℕ :=
  fun i => r.sendOf i (r.regAt a j i).1 (j i)

/-- The final register state `tail(a, j) = reg(a, j, d)` (README 3.17). -/
def OneBitRise.tailOf {p : MixingStage} (r : OneBitRise p) (a : ℕ)
    (j : Fin p.dim → Fin p.zCount) : ℕ × ℕ :=
  r.regAt a j p.dim

/-- **The one-bit step is injective** (README 3.17(c)). For passes `a, b < bypass` and tile
indices `j, j′ ∈ [0, K)^d`, equal assignments and equal final register states force `a = b`
and `j = j′`. -/
theorem OneBitRise.assign_tail_injective {p : MixingStage} (r : OneBitRise p) {a b : ℕ}
    (ha : a < r.bypassCount) (hb : b < r.bypassCount) {j j' : Fin p.dim → Fin p.zCount}
    (hassign : r.assignTile a j = r.assignTile b j') (htail : r.tailOf a j = r.tailOf b j') :
    a = b ∧ j = j' := by
  sorry

/-- **The count of final states** (README 3.17(c)): there are at most `s^80000 · I` tails. -/
theorem OneBitRise.ncard_tails_le {p : MixingStage} (r : OneBitRise p) :
    (({v : ℕ × ℕ | ∃ a < r.bypassCount, ∃ j, r.tailOf a j = v}.ncard : ℕ) : ℝ) ≤
      p.sEnv ^ 80000 * r.palette := by
  sorry

/-! ## Layer 5: Idempotent splittings, tapes, lanes and steps -/

/-- A block, a hue with a glyph (README 5.24). -/
abbrev HueBlock := MixingHue × GlyphTriple

/-- The rank `width(full_i) = 2^(cat + full_i)` of a block `(i, a)` (README 5.24). -/
def MixingStage.blockRank (p : MixingStage) (a : HueBlock) : ℕ := p.laneWidth (p.capacity a.1)

/-- `block(s, i) = (i, g_i(s))` (README 5.24). -/
def GlyphBoard.blockAt {p : MixingStage} (s : GlyphBoard p) (i : MixingHue) : HueBlock :=
  (i, s.glyph i)

/-- The board `blank` with every hue full and the default glyph everywhere (README 5.25). -/
def MixingStage.blankBoard (p : MixingStage) : GlyphBoard p where
  cnt := p.capacity
  cnt_le := fun _ => le_rfl
  exists_full := ⟨MixingHue.red, by decide, rfl⟩
  glyph := fun _ => default
  glyph_full := fun _ _ => rfl
  glyph_fog := rfl
  compat := fun i _ hi _ _ => absurd hi (lt_irrefl _)

/-- A medium of a stage (README 5.26): a finite type of tapes of cardinality `lanes(blank)`, with
a read map and write maps for every block, such that reads stay below the rank, a write is read
back, writing what is read changes nothing, a second write overrides the first, and the reads
and writes of compatible blocks do not interfere. -/
structure TapeMedium (p : MixingStage) where
  /-- The tapes. -/
  Tape : Type
  [fintype : Fintype Tape]
  /-- The read map of a block. -/
  read : HueBlock → Tape → ℕ
  /-- The write map of a block. -/
  write : HueBlock → ℕ → Tape → Tape
  card_eq : Fintype.card Tape = p.blankBoard.laneCount
  read_lt : ∀ a x, read a x < p.blockRank a
  read_write : ∀ a k x, k < p.blockRank a → read a (write a k x) = k
  write_read : ∀ a x, write a (read a x) x = x
  write_write : ∀ a k l x, write a k (write a l x) = write a k x
  read_write_of_compat : ∀ a b : HueBlock, HueCompat a.1 a.2 b.1 b.2 →
    ∀ l x, read a (write b l x) = read a x
  write_comm_of_compat : ∀ a b : HueBlock, HueCompat a.1 a.2 b.1 b.2 →
    ∀ k l x, write a k (write b l x) = write b l (write a k x)

attribute [instance] TapeMedium.fintype

/-- `On(s, x)` (README 5.26): the reads of the tape `x` at the blocks of the pending hues of the
board `s` stay below `width(n_i)`. -/
def TapeMedium.IsOn {p : MixingStage} (M : TapeMedium p) (s : GlyphBoard p) (x : M.Tape) :
    Prop :=
  ∀ i, s.cnt i < p.capacity i → M.read (s.blockAt i) x < p.laneWidth (s.cnt i)

/-- **The lane count** (README 5.26(d), (e)). For every medium of a stage and every board `s`,
the tapes `x` with `On(s, x)` number exactly `lanes(s) = 2^(bits(s) + 4 cat)`. -/
theorem TapeMedium.card_lanes {p : MixingStage} (M : TapeMedium p) (s : GlyphBoard p) :
    Nat.card {x : M.Tape // M.IsOn s x} = s.laneCount := by
  sorry

end TauCetiRoadmap.ObstructionToMixing

module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.GroupTheory.Nilpotent
public import TauCeti.Analysis.Fourier.BooleanCube.Walsh

/-!
# Arithmetic tensor product formula, part VI: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need.

Bits are `ZMod 2`, and `𝔽₂^k` is `Fin k → ZMod 2`. A port of a direction set `D` is `Sum.inl d`,
the port `(d, out)`, or `Sum.inr d`, the port `(d, in)`; a role is a port or `none`, the role `∗`.
The lanes of a fabric that carries pack bits are `Y × (Fin k → ZMod 2)`, the last factor holding
the `k` pack bits. A class of pseudometrics is given, as in ArithmeticTensorPricesPartII 6.2, by a
set `C I` of real functions of pairs on each nonempty finite type `I`; `IsBusemannConvex`,
`SatisfiesCrossingInequality` and `IsPseudometricClass` restate the two laws of
ArithmeticTensorPricesPartII 6.1 and the hypotheses of its 6.2, which a roadmap file cannot import.

Stated here:

* the short deck of mixers (README 2.5(iii), `exists_laneMixer_deck`);
* the mixed repacking (README 2.7(v), `isMixed_repack_of_bank_le`);
* the waist, for every class of pseudometrics (README 5.2(e), `dist_le_of_far_pair`).

Not statable at the pins:

* certificates, the bound on the potential of an outcome and the soundness of a move with a bill
  (README 4.2(i) and 4.3(ii)), and strategies from meshes (README 7.4(iv)). Each quantifies over
  moves: a market and a shape with a stencil, whose rule turns the window at a base into layouts,
  owner maps, the frames, pulls and routes of two plans; over the validity of the resulting
  pattern, with its hosting maps; over quotes against a pseudometric family, fair fees and
  outcomes (README Layer 3). Neither Mathlib nor Tau Ceti has these carriers, and they are a
  library's worth of data structures, not a few definitions;
* the family's case for dual-test prices over `ℚ`: the waist for prices (README 5.2(e′)) and
  strategies for the class of their wire pseudometrics under the mesh hypothesis (README 7.4(iv′)).
  A dual-test price (ArithmeticTensorPricesPartII 8.4) is a function on placed tensors subject to
  the transaction law, which quantifies over asymptotic spans defined by dual tests at a precision
  and an entropy; neither Mathlib nor Tau Ceti defines these.

The other targets of the README are not restated here.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.ArithmeticTensorProductFormulaPartVI

open Finset

/-! ## Layer 1: packets and lane fabrics -/

section Packets

/-- README 1.1: `τ_u(x)`, the vector `x` with its coordinates of index below `u` set to `0`: the
head of the packet of level `u` that contains `x`. -/
def dyadicHead (k u : ℕ) (x : Fin k → ZMod 2) : Fin k → ZMod 2 :=
  fun j => if (j : ℕ) < u then 0 else x j

/-- README 1.1: the heads of level `u`, `H_u = {r : τ_u(r) = r}`. -/
def dyadicHeads (k u : ℕ) : Finset (Fin k → ZMod 2) :=
  univ.filter fun r => dyadicHead k u r = r

/-- README 1.1: the packet of level `u` with head `r`, `P_u(r) = {x : τ_u(x) = r}`. -/
def dyadicPacket (k u : ℕ) (r : Fin k → ZMod 2) : Finset (Fin k → ZMod 2) :=
  univ.filter fun x => dyadicHead k u x = r

end Packets

section Fabrics

/-- README 1.2: a frame with directions `D`, bases `B` and lanes `X`. To each base `b` and port `p`
it assigns a base and a lane; the port `p` moves the position `(b, x)` to
`(base b p, lane b p + x)`. -/
structure PortFrame (D B X : Type*) where
  /-- The base reached from `b` along the port `p`. -/
  base : B → D ⊕ D → B
  /-- The lane added along the port `p` at the base `b`. -/
  lane : B → D ⊕ D → X

/-- README 1.2: a fabric: a frame with a natural width at each position and port. -/
structure LaneFabric (D B X : Type*) extends PortFrame D B X where
  /-- The width of the port `p` at the position `z`. -/
  width : B × X → D ⊕ D → ℕ

namespace LaneFabric

/-- README 1.3: the volume of a role at a position: the load `Σ_p w(z, p)` for the role `∗`
(`none`), and the width `w(z, p)` for the port `p`. -/
def vol {D B X : Type*} [Fintype D] (f : LaneFabric D B X) (z : B × X)
    (ρ : Option (D ⊕ D)) : ℝ :=
  ρ.elim (∑ p, (f.width z p : ℝ)) fun p => (f.width z p : ℝ)

/-- README 1.3: the rate of a role at a base, the mean of its volume over the lanes:
`rate(b, p) = mean(b, p)` and `rate(b, ∗) = Σ_p mean(b, p)`. -/
def rate {D B X : Type*} [Fintype D] [Fintype X] (f : LaneFabric D B X) (b : B)
    (ρ : Option (D ⊕ D)) : ℝ :=
  (∑ x, f.vol (b, x) ρ) / Fintype.card X

/-- README 1.3: the energy, the sum over the positions of the squared loads. -/
def energy {D B X : Type*} [Fintype D] [Fintype B] [Fintype X] (f : LaneFabric D B X) : ℝ :=
  ∑ z, f.vol z none ^ 2

/-- README 1.4: the packet error `Δ(b, ρ, u, y, r) = Σ_(i ∈ P_u(r)) (vol((b, y, i), ρ) − rate(b, ρ))`
of a fabric on the lanes `Y × 𝔽₂^k`. -/
def packetError {D B Y : Type*} [Fintype D] [Fintype Y] {k : ℕ}
    (f : LaneFabric D B (Y × (Fin k → ZMod 2))) (b : B) (ρ : Option (D ⊕ D)) (u : ℕ) (y : Y)
    (r : Fin k → ZMod 2) : ℝ :=
  ∑ i ∈ dyadicPacket k u r, (f.vol (b, (y, i)) ρ - f.rate b ρ)

/-- README 1.4: the loss, the sum of the squared packet errors over the bases, the roles, the
levels `u = 0, …, k`, the lanes `y ∈ Y` and the heads `r ∈ H_u`. -/
def loss {D B Y : Type*} [Fintype D] [Fintype B] [Fintype Y] {k : ℕ}
    (f : LaneFabric D B (Y × (Fin k → ZMod 2))) : ℝ :=
  ∑ b, ∑ ρ, ∑ u ∈ range (k + 1), ∑ y, ∑ r ∈ dyadicHeads k u, f.packetError b ρ u y r ^ 2

/-- README 1.4: a fabric on the lanes `Y × 𝔽₂^k` is mixed if `loss ≤ 8 (k + 1) · energy`. -/
def IsMixed {D B Y : Type*} [Fintype D] [Fintype B] [Fintype Y] {k : ℕ}
    (f : LaneFabric D B (Y × (Fin k → ZMod 2))) : Prop :=
  f.loss ≤ 8 * (k + 1) * f.energy

/-- README 1.5: the fabric `f` repacked along an additive bijection `σ : X' → X`: the lane `x'`
that the frame of `f` assigns becomes `σ⁻¹(x')`, and `w'((b, x), p) = w((b, σ(x)), p)`. -/
def repack {D B X X' : Type*} [AddCommGroup X] [AddCommGroup X'] (f : LaneFabric D B X)
    (σ : X' ≃+ X) : LaneFabric D B X' where
  base := f.base
  lane b p := σ.symm (f.lane b p)
  width z p := f.width (z.1, σ z.2) p

end LaneFabric

end Fabrics

/-! ## Layer 2: Walsh sums and linear mixers -/

section Mixers

/-- README 2.1: the character `χ_w(x) = (−1)^(w·x)` of `𝔽₂^n × 𝔽₂^l`, the dot product taken on
both factors: Tau Ceti's Walsh character `TauCeti.walsh` of the support of `w`, the two factors read
as the cube on `Fin n ⊕ Fin l` through `Equiv.sumArrowEquivProdArrow`. -/
def laneCharacter {n l : ℕ} (w x : (Fin n → ZMod 2) × (Fin l → ZMod 2)) : ℝ :=
  TauCeti.walsh (univ.filter fun i => (Equiv.sumArrowEquivProdArrow _ _ _).symm w i ≠ 0)
    ((Equiv.sumArrowEquivProdArrow _ _ _).symm x)

/-- README 2.3: a mixer of type `(n, h, k, l)`: an additive bijection
`(𝔽₂^h × 𝔽₂^l) × 𝔽₂^k → 𝔽₂^n × 𝔽₂^l` that fixes the low part, `((0, s), 0) ↦ (0, s)`. -/
structure LaneMixer (n h k l : ℕ) where
  /-- The additive bijection. -/
  toAddEquiv :
    ((Fin h → ZMod 2) × (Fin l → ZMod 2)) × (Fin k → ZMod 2) ≃+
      (Fin n → ZMod 2) × (Fin l → ZMod 2)
  /-- It fixes the low part. -/
  map_low : ∀ s : Fin l → ZMod 2, toAddEquiv ((0, s), 0) = (0, s)

/-- README 2.3: the penalty `L(μ, w) = Σ_(u ≤ k) Σ_(i ∈ P_u(0)) χ_w(μ((0, 0), i))` of a mixer at a
character `w`. -/
def LaneMixer.penalty {n h k l : ℕ} (μ : LaneMixer n h k l)
    (w : (Fin n → ZMod 2) × (Fin l → ZMod 2)) : ℝ :=
  ∑ u ∈ range (k + 1), ∑ i ∈ dyadicPacket k u 0, laneCharacter w (μ.toAddEquiv ((0, 0), i))

/-- README 2.5: a deck of type `(n, h, k, l)`: `N = (n + l + 1) 2^k` mixers whose penalties sum to
at most `4 N (k + 1)` at every nonzero character. -/
def IsMixerDeck {n h k l : ℕ} (μs : Fin ((n + l + 1) * 2 ^ k) → LaneMixer n h k l) : Prop :=
  ∀ w : (Fin n → ZMod 2) × (Fin l → ZMod 2), w ≠ 0 →
    ∑ t, (μs t).penalty w ≤ 4 * ((n + l + 1) * 2 ^ k : ℕ) * (k + 1)

/-- README 2.5(iii), the short deck: for `n = h + k` there are `(n + l + 1) 2^k` mixers of type
`(n, h, k, l)` forming a deck. -/
theorem exists_laneMixer_deck {n h k l : ℕ} (hn : n = h + k) :
    ∃ μs : Fin ((n + l + 1) * 2 ^ k) → LaneMixer n h k l, IsMixerDeck μs := by
  sorry

/-- README 2.7: the score of the widths `q` of one pack (slots `𝔽₂^k`), the sum over the roles,
the levels `u ≤ k` and the heads `r ∈ H_u` of the squared packet sums, the role `∗` reading the sum
over the ports. -/
def packScore {D : Type*} [Fintype D] {k : ℕ} (q : (Fin k → ZMod 2) → D ⊕ D → ℕ) : ℕ :=
  ∑ ρ : Option (D ⊕ D), ∑ u ∈ range (k + 1), ∑ r ∈ dyadicHeads k u,
    (∑ i ∈ dyadicPacket k u r, ρ.elim (∑ p, q i p) (q i)) ^ 2

/-- README 2.7: the bank of a mixer `μ` at a base `b` of a fabric on the lanes `𝔽₂^n × 𝔽₂^l`:
`Σ_y` of the score of the pack `i ↦ w((b, μ(y, i)), ·)`. -/
def LaneMixer.bank {n h k l : ℕ} {D B : Type*} [Fintype D] (μ : LaneMixer n h k l)
    (f : LaneFabric D B ((Fin n → ZMod 2) × (Fin l → ZMod 2))) (b : B) : ℕ :=
  ∑ y, packScore fun i p => f.width (b, μ.toAddEquiv (y, i)) p

/-- README 2.7(v), the mixed repacking: let `f` be a fabric on the lanes `𝔽₂^n × 𝔽₂^l` and `μ` a
mixer, in the deck or not, whose total bank is at most that of every member of a deck. Then `f`
repacked by `μ`, a fabric on the lanes `(𝔽₂^h × 𝔽₂^l) × 𝔽₂^k`, is mixed. -/
theorem isMixed_repack_of_bank_le {n h k l : ℕ} {D B : Type*} [Fintype D] [Fintype B]
    (μs : Fin ((n + l + 1) * 2 ^ k) → LaneMixer n h k l) (hμs : IsMixerDeck μs)
    (μ : LaneMixer n h k l) (f : LaneFabric D B ((Fin n → ZMod 2) × (Fin l → ZMod 2)))
    (hμ : ∀ t, ∑ b, μ.bank f b ≤ ∑ b, (μs t).bank f b) :
    (f.repack μ.toAddEquiv).IsMixed := by
  sorry

end Mixers

/-! ## Layer 5: shrinking by a midpoint discount -/

section Waist

/-- ArithmeticTensorPricesPartII 6.1, restated: `d` is Busemann convex when, for `t ∈ [0, 1]`,
points `z` and `z'` at the fraction `t` of the way from `a` to `b` and from `a'` to `b'` satisfy
`d(z, z') ≤ (1 − t) d(a, a') + t d(b, b')`. -/
def IsBusemannConvex {I : Type*} (d : I → I → ℝ) : Prop :=
  ∀ (a b z a' b' z' : I) (t : ℝ), 0 ≤ t → t ≤ 1 →
    d a z = t * d a b → d z b = (1 - t) * d a b →
    d a' z' = t * d a' b' → d z' b' = (1 - t) * d a' b' →
    d z z' ≤ (1 - t) * d a a' + t * d b b'

/-- ArithmeticTensorPricesPartII 6.1, restated, the crossing inequality: for reals `t, u > 0` and
`δ` with `|δ| < t² + u²`, and points `x, y, z, w, p, p', m, m'`, `t d(x, y) + u d(z, w)` is at most
the larger of `t (d(x, p) + d(y, p')) + u (d(z, p) + d(w, p')) + √(t² + u² + δ) d(p, p')` and
`t (d(x, m) + d(y, m')) + u (d(w, m) + d(z, m')) + √(t² + u² − δ) d(m, m')`. -/
def SatisfiesCrossingInequality {I : Type*} (d : I → I → ℝ) : Prop :=
  ∀ (t u δ : ℝ), 0 < t → 0 < u → |δ| < t ^ 2 + u ^ 2 → ∀ x y z w p p' m m' : I,
    t * d x y + u * d z w ≤
      max (t * (d x p + d y p') + u * (d z p + d w p') + √(t ^ 2 + u ^ 2 + δ) * d p p')
        (t * (d x m + d y m') + u * (d w m + d z m') + √(t ^ 2 + u ^ 2 - δ) * d m m')

/-- README Conventions, a class of pseudometrics, restating the hypotheses of
ArithmeticTensorPricesPartII 6.2: its members are pseudometrics with the two laws of
ArithmeticTensorPricesPartII 6.1; it is closed in each space `ℝ^(I × I)`, stable under pull-back
along maps of nonempty finite types and under multiplication by positive reals; and it allows a
point to be inserted at any fraction `t ∈ [0, 1]` of a segment. -/
structure IsPseudometricClass (C : ∀ I : Type, Set (I → I → ℝ)) : Prop where
  /-- Members are pseudometrics. -/
  pseudometric : ∀ (I : Type) [Finite I] [Nonempty I], ∀ d ∈ C I,
    (∀ a, d a a = 0) ∧ (∀ a b, d a b = d b a) ∧ ∀ a b c, d a c ≤ d a b + d b c
  /-- Members are Busemann convex. -/
  isBusemannConvex : ∀ (I : Type) [Finite I] [Nonempty I], ∀ d ∈ C I, IsBusemannConvex d
  /-- Members satisfy the crossing inequality. -/
  crossing : ∀ (I : Type) [Finite I] [Nonempty I], ∀ d ∈ C I, SatisfiesCrossingInequality d
  /-- The class is closed in each space of matrices. -/
  isClosed : ∀ (I : Type) [Finite I] [Nonempty I], IsClosed (C I)
  /-- Stability under pull-back along maps of nonempty finite types. -/
  comap_mem : ∀ (I J : Type) [Finite I] [Nonempty I] [Finite J] [Nonempty J] (f : I → J),
    ∀ d ∈ C J, (fun x y => d (f x) (f y)) ∈ C I
  /-- Stability under positive multiples. -/
  smul_mem : ∀ (I : Type) [Finite I] [Nonempty I] (s : ℝ), 0 < s → ∀ d ∈ C I, s • d ∈ C I
  /-- Insertion of a point at the fraction `t` of the way from `a` to `b`. -/
  exists_insert : ∀ (I : Type) [Finite I] [Nonempty I], ∀ d ∈ C I, ∀ (a b : I) (t : ℝ),
    0 ≤ t → t ≤ 1 → ∃ d' ∈ C (Option I), (∀ x y, d' (some x) (some y) = d x y) ∧
      d' (some a) none = t * d a b ∧ d' none (some b) = (1 - t) * d a b

/-- README 5.2(e), the waist: let `d ≤ 1` be a member of a class of pseudometrics on a nonempty
finite type, and `a, b, c` points with `d(a, b) ≥ 999/1000`, `d(a, c) ≤ 1/2` and `d(b, c) ≤ 1/2`.
Then `d(c, y) ≤ 99/100` for every point `y`. -/
theorem dist_le_of_far_pair {C : ∀ I : Type, Set (I → I → ℝ)} (hC : IsPseudometricClass C)
    {I : Type} [Finite I] [Nonempty I] {d : I → I → ℝ} (hd : d ∈ C I) (hd₁ : ∀ x y, d x y ≤ 1)
    {a b c : I} (hab : 999 / 1000 ≤ d a b) (hac : d a c ≤ 1 / 2) (hbc : d b c ≤ 1 / 2) (y : I) :
    d c y ≤ 99 / 100 := by
  sorry

end Waist

end TauCetiRoadmap.ArithmeticTensorProductFormulaPartVI

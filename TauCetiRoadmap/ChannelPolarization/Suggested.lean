import Mathlib

/-!
# Channel polarization: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib, each with `sorry`, together with the definitions they need;
every definition has a real body.

A binary-input channel with a finite output alphabet `B` is a matrix `W : Fin 2 → B → ℝ` with
nonnegative entries and rows summing to `1` (`IsChannel W`). Its symmetric capacity is the mutual
information of input and output for the uniform input law, in nats, and its Bhattacharyya
parameter is `∑ y, √(W 0 y) * √(W 1 y)`. The definitions `labelEntropy`,
`finiteMutualInformation`, `IsChannel`, `jointMeasure`, `channelMutualInformation`,
`productChannel`, `ChannelCode`, `errorProb` and `avgErrorProb` are copied verbatim from the
roadmap ChannelCoding (its 1.1, 1.4 and 2.1; the first two put into Lean the definitions stated
in prose in ProbabilisticAndMetricNumberTheory §5.1a and §5.2), because a roadmap's Lean file does not import
another roadmap's module. The routes of the README use ChannelCoding's
`channelMutualInformation_eq_sum` (its 1.1), which is not restated here.

The two channels obtained from two independent copies of `W` are `polarMinus W`, with input
`u₁` and output `(y₁, y₂)`, and `polarPlus W`, with input `u₂` and output `((y₁, y₂), u₁)`.
Iterating along a list of signs (`false` for minus, `true` for plus, the head applied first)
changes the output alphabet at every step, so the iteration is carried out on the bundled
structure `BinaryInputChannel`.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Finset Filter Topology

namespace TauCetiRoadmap.ChannelPolarization

/-! ## Layer 1: one step of channel combining and splitting -/

/-- 1.1 (copied verbatim from ChannelCoding 1.1) The entropy, in nats, of a label
`X : Ω → A` into a finite type: `∑ a, negMulLog (μ (X = a))`. -/
def labelEntropy {Ω A : Type*} [MeasurableSpace Ω] [Fintype A] (μ : Measure Ω) (X : Ω → A) :
    ℝ :=
  ∑ a, Real.negMulLog (μ.real (X ⁻¹' {a}))

/-- 1.1 (copied verbatim from ChannelCoding 1.1) The finite mutual information
`I(X, Y) = H(X) + H(Y) - H((X, Y))` of two labels into finite types. -/
def finiteMutualInformation {Ω A B : Type*} [MeasurableSpace Ω] [Fintype A] [Fintype B]
    (μ : Measure Ω) (X : Ω → A) (Y : Ω → B) : ℝ :=
  labelEntropy μ X + labelEntropy μ Y - labelEntropy μ (fun ω => (X ω, Y ω))

/-- 1.1 (copied verbatim from ChannelCoding 1.1) A channel from `A` to `B`: a matrix with
nonnegative entries whose rows sum to `1`; `W a b` is the probability of the output `b` when the
input is `a`. -/
def IsChannel {A B : Type*} [Fintype B] (W : A → B → ℝ) : Prop :=
  (∀ a b, 0 ≤ W a b) ∧ ∀ a, ∑ b, W a b = 1

/-- 1.1 (copied verbatim from ChannelCoding 1.1) The joint law on `A × B` of an input drawn
from `p` and the output of the channel `W`: the point mass at `(a, b)` carries `p a * W a b`. -/
def jointMeasure {A B : Type*} [Fintype A] [Fintype B] [MeasurableSpace A] [MeasurableSpace B]
    (p : A → ℝ) (W : A → B → ℝ) : Measure (A × B) :=
  ∑ x : A × B, ENNReal.ofReal (p x.1 * W x.1 x.2) • Measure.dirac x

/-- 1.1 (copied verbatim from ChannelCoding 1.1) The mutual information `I(p, W)` of the input
and the output of the channel `W` with input law `p`: the finite mutual information of the two
coordinates under `jointMeasure p W`. -/
def channelMutualInformation {A B : Type*} [Fintype A] [Fintype B] [MeasurableSpace A]
    [MeasurableSpace B] (p : A → ℝ) (W : A → B → ℝ) : ℝ :=
  finiteMutualInformation (jointMeasure p W) Prod.fst Prod.snd

/-- 1.1 The symmetric capacity `I(W)` of a binary-input channel, in nats: the mutual information
of input and output when the input is uniform on `Fin 2`. -/
def symmetricCapacity {B : Type*} [Fintype B] [MeasurableSpace B] (W : Fin 2 → B → ℝ) : ℝ :=
  channelMutualInformation (fun _ => (1 / 2 : ℝ)) W

/-- 1.1 The Bhattacharyya parameter `Z(W) = ∑ y, √(W 0 y) √(W 1 y)` of a binary-input
channel. -/
def bhattacharyya {B : Type*} [Fintype B] (W : Fin 2 → B → ℝ) : ℝ :=
  ∑ y, Real.sqrt (W 0 y) * Real.sqrt (W 1 y)

/-- 1.1 The worse channel `W⁻` of one combining and splitting step:
`W⁻ (y₁, y₂) given u₁` is `∑ u₂, W (u₁ + u₂) y₁ * W u₂ y₂ / 2` (addition in `Fin 2` is
addition mod `2`). -/
def polarMinus {B : Type*} (W : Fin 2 → B → ℝ) : Fin 2 → B × B → ℝ :=
  fun u₁ y => ∑ u₂ : Fin 2, W (u₁ + u₂) y.1 * W u₂ y.2 / 2

/-- 1.1 The better channel `W⁺` of one combining and splitting step: its output is the pair
`(y₁, y₂)` together with the first input `u₁`, and
`W⁺ ((y₁, y₂), u₁) given u₂` is `W (u₁ + u₂) y₁ * W u₂ y₂ / 2`. -/
def polarPlus {B : Type*} (W : Fin 2 → B → ℝ) : Fin 2 → (B × B) × Fin 2 → ℝ :=
  fun u₂ z => W (z.2 + u₂) z.1.1 * W u₂ z.1.2 / 2

/-- 1.1 `W` is a binary erasure channel with erasure probability `ε`: every output is either
seen under at most one input (`W 0 y * W 1 y = 0`) or is an erasure (`W 0 y = W 1 y`), and the
erasures together have probability `ε`. -/
def IsBinaryErasure {B : Type*} [Fintype B] (W : Fin 2 → B → ℝ) (ε : ℝ) : Prop :=
  (∀ y, W 0 y * W 1 y = 0 ∨ W 0 y = W 1 y) ∧ ∑ y with W 0 y = W 1 y, W 0 y = ε

/-- 1.2 One step preserves the symmetric capacity: `I(W⁻) + I(W⁺) = 2 I(W)`. -/
theorem symmetricCapacity_polarMinus_add_polarPlus {B : Type*} [Fintype B] [MeasurableSpace B]
    [MeasurableSingletonClass B] {W : Fin 2 → B → ℝ} (hW : IsChannel W) :
    symmetricCapacity (polarMinus W) + symmetricCapacity (polarPlus W) =
      2 * symmetricCapacity W := by
  sorry

/-- 1.3 One step moves the symmetric capacity apart: `I(W⁻) ≤ I(W) ≤ I(W⁺)`. -/
theorem symmetricCapacity_polarMinus_le {B : Type*} [Fintype B] [MeasurableSpace B]
    [MeasurableSingletonClass B] {W : Fin 2 → B → ℝ} (hW : IsChannel W) :
    symmetricCapacity (polarMinus W) ≤ symmetricCapacity W ∧
      symmetricCapacity W ≤ symmetricCapacity (polarPlus W) := by
  sorry

/-- 1.4 The Bhattacharyya parameter under one step: `Z(W⁺) = Z(W)²` and
`Z(W) ≤ Z(W⁻) ≤ 2 Z(W) - Z(W)²`. -/
theorem bhattacharyya_polarPlus_and_polarMinus {B : Type*} [Fintype B] {W : Fin 2 → B → ℝ}
    (hW : IsChannel W) :
    bhattacharyya (polarPlus W) = bhattacharyya W ^ 2 ∧
      bhattacharyya W ≤ bhattacharyya (polarMinus W) ∧
      bhattacharyya (polarMinus W) ≤ 2 * bhattacharyya W - bhattacharyya W ^ 2 := by
  sorry

/-- 1.5 One step maps a binary erasure channel with erasure probability `ε` to binary erasure
channels with erasure probabilities `2ε - ε²` (minus) and `ε²` (plus). -/
theorem isBinaryErasure_polarMinus_polarPlus {B : Type*} [Fintype B] {W : Fin 2 → B → ℝ}
    {ε : ℝ} (hW : IsChannel W) (hε : IsBinaryErasure W ε) :
    IsBinaryErasure (polarMinus W) (2 * ε - ε ^ 2) ∧ IsBinaryErasure (polarPlus W) (ε ^ 2) := by
  sorry

/-- 1.6 A binary erasure channel with erasure probability `ε` has symmetric capacity
`(1 - ε) log 2` and Bhattacharyya parameter `ε`. -/
theorem symmetricCapacity_bhattacharyya_of_isBinaryErasure {B : Type*} [Fintype B]
    [MeasurableSpace B] [MeasurableSingletonClass B] {W : Fin 2 → B → ℝ} {ε : ℝ}
    (hW : IsChannel W) (hε : IsBinaryErasure W ε) :
    symmetricCapacity W = (1 - ε) * Real.log 2 ∧ bhattacharyya W = ε := by
  sorry

/-- 1.7 Rate and reliability: `log (2 / (1 + Z(W))) ≤ I(W) ≤ log 2 * √(1 - Z(W)²)`. -/
theorem log_two_div_le_symmetricCapacity_le {B : Type*} [Fintype B] [MeasurableSpace B]
    [MeasurableSingletonClass B] {W : Fin 2 → B → ℝ} (hW : IsChannel W) :
    Real.log (2 / (1 + bhattacharyya W)) ≤ symmetricCapacity W ∧
      symmetricCapacity W ≤ Real.log 2 * Real.sqrt (1 - bhattacharyya W ^ 2) := by
  sorry

/-! ## Layer 2: polarization -/

/-- 2.1 A binary-input channel bundled with its finite output alphabet, so that the output
alphabet may change from step to step. -/
structure BinaryInputChannel where
  /-- The output alphabet. -/
  Out : Type
  /-- The output alphabet is finite. -/
  [instFintype : Fintype Out]
  /-- The σ-algebra on the output alphabet. -/
  [instMeasurableSpace : MeasurableSpace Out]
  /-- Singletons of the output alphabet are measurable. -/
  [instMeasurableSingletonClass : MeasurableSingletonClass Out]
  /-- The transition matrix: `W a y` is the probability of the output `y` given the input
  `a`. -/
  W : Fin 2 → Out → ℝ

attribute [instance] BinaryInputChannel.instFintype BinaryInputChannel.instMeasurableSpace
  BinaryInputChannel.instMeasurableSingletonClass

/-- 2.1 One step of the recursion: `false` gives `W⁻`, `true` gives `W⁺`. -/
def BinaryInputChannel.step (V : BinaryInputChannel) : Bool → BinaryInputChannel
  | false => ⟨V.Out × V.Out, polarMinus V.W⟩
  | true => ⟨(V.Out × V.Out) × Fin 2, polarPlus V.W⟩

/-- 2.1 The channel `W_s` reached from `V` along the list of signs `s`, the head of the list
applied first. -/
def BinaryInputChannel.along : BinaryInputChannel → List Bool → BinaryInputChannel
  | V, [] => V
  | V, b :: s => (V.step b).along s

/-- 2.2 Polarization (Arıkan): for `0 < δ < log 2`, the fraction of the `2ⁿ` sign sequences
`s` of length `n` with `I(W_s) > log 2 - δ` tends to `I(W) / log 2`, and the fraction with
`I(W_s) < δ` tends to `1 - I(W) / log 2`. -/
theorem tendsto_card_symmetricCapacity_along {B : Type} [Fintype B] [MeasurableSpace B]
    [MeasurableSingletonClass B] {W : Fin 2 → B → ℝ} (hW : IsChannel W) {δ : ℝ} (hδ₀ : 0 < δ)
    (hδ : δ < Real.log 2) :
    Tendsto (fun n : ℕ => (#{s : Fin n → Bool |
        Real.log 2 - δ < symmetricCapacity ((BinaryInputChannel.mk B W).along (List.ofFn s)).W} :
          ℝ) / 2 ^ n) atTop (𝓝 (symmetricCapacity W / Real.log 2)) ∧
      Tendsto (fun n : ℕ => (#{s : Fin n → Bool |
        symmetricCapacity ((BinaryInputChannel.mk B W).along (List.ofFn s)).W < δ} : ℝ) / 2 ^ n)
        atTop (𝓝 (1 - symmetricCapacity W / Real.log 2)) := by
  sorry

/-- 2.3 Rate of polarization (Arıkan–Telatar): for `0 ≤ β < 1/2`, the fraction of the sign
sequences `s` of length `n` with `Z(W_s) ≤ 2 ^ (-2 ^ (n β))` tends to `I(W) / log 2`. -/
theorem tendsto_card_bhattacharyya_along_le {B : Type} [Fintype B] [MeasurableSpace B]
    [MeasurableSingletonClass B] {W : Fin 2 → B → ℝ} (hW : IsChannel W) {β : ℝ}
    (hβ₀ : 0 ≤ β) (hβ : β < 1 / 2) :
    Tendsto (fun n : ℕ => (#{s : Fin n → Bool |
        bhattacharyya ((BinaryInputChannel.mk B W).along (List.ofFn s)).W ≤
          (2 : ℝ) ^ (-(2 : ℝ) ^ ((n : ℝ) * β))} : ℝ) / 2 ^ n)
      atTop (𝓝 (symmetricCapacity W / Real.log 2)) := by
  sorry

/-- 2.4 The exponent `1/2` is sharp (Arıkan–Telatar): if `I(W) < log 2` and `β > 1/2`, the
fraction of the sign sequences `s` of length `n` with `Z(W_s) ≥ 2 ^ (-2 ^ (n β))` tends to
`1`. -/
theorem tendsto_card_le_bhattacharyya_along {B : Type} [Fintype B] [MeasurableSpace B]
    [MeasurableSingletonClass B] {W : Fin 2 → B → ℝ} (hW : IsChannel W)
    (hI : symmetricCapacity W < Real.log 2) {β : ℝ} (hβ : 1 / 2 < β) :
    Tendsto (fun n : ℕ => (#{s : Fin n → Bool |
        (2 : ℝ) ^ (-(2 : ℝ) ^ ((n : ℝ) * β)) ≤
          bhattacharyya ((BinaryInputChannel.mk B W).along (List.ofFn s)).W} : ℝ) / 2 ^ n)
      atTop (𝓝 1) := by
  sorry

/-- 2.5 Erasure channels have the best trade-off (Arıkan): `I(W) ≥ (1 - Z(W)) log 2`. -/
theorem one_sub_bhattacharyya_mul_log_two_le {B : Type} [Fintype B] [MeasurableSpace B]
    [MeasurableSingletonClass B] {W : Fin 2 → B → ℝ} (hW : IsChannel W) :
    (1 - bhattacharyya W) * Real.log 2 ≤ symmetricCapacity W := by
  sorry

/-! ## Layer 3: polar codes -/

/-- 3.1 (copied verbatim from ChannelCoding 1.4) The memoryless use of `W` on words of length
`n`: the probability of the output word `y` for the input word `x` is `∏ i, W (x i) (y i)`. -/
def productChannel {A B : Type*} (W : A → B → ℝ) (n : ℕ) : (Fin n → A) → (Fin n → B) → ℝ :=
  fun x y => ∏ i, W (x i) (y i)

/-- 3.1 (copied verbatim from ChannelCoding 2.1) A code with `M` messages for a channel from
`X` to `Y`: an encoder sending each message to a codeword and a decoder sending each output to a
message. -/
structure ChannelCode (M : ℕ) (X Y : Type*) where
  /-- The codeword of each message. -/
  enc : Fin M → X
  /-- The message decoded from each output. -/
  dec : Y → Fin M

/-- 3.1 (copied verbatim from ChannelCoding 2.1) The probability that the message `m` is
decoded wrongly: the probability under the row `V (c.enc m)` of the outputs that `c.dec` does
not send to `m`. -/
def errorProb {M : ℕ} {X Y : Type*} [Fintype Y] (V : X → Y → ℝ) (c : ChannelCode M X Y)
    (m : Fin M) : ℝ :=
  ∑ y with c.dec y ≠ m, V (c.enc m) y

/-- 3.1 (copied verbatim from ChannelCoding 2.1) The average error probability
`M⁻¹ ∑ m, errorProb V c m` (equally likely messages). -/
def avgErrorProb {M : ℕ} {X Y : Type*} [Fintype Y] (V : X → Y → ℝ) (c : ChannelCode M X Y) :
    ℝ :=
  (M : ℝ)⁻¹ * ∑ m, errorProb V c m

/-- 3.1 The polar transform `x = u F^{⊗n}` of a word `u` of length `N = 2ⁿ` over `Fin 2`, with
`F` the matrix with rows `(1, 0)` and `(1, 1)`: `x j` is the sum mod `2` of the `u i` over the
indices `i` whose binary digits contain those of `j` (`i.val &&& j.val = j.val`). -/
def polarEncode (n : ℕ) (u : Fin (2 ^ n) → Fin 2) : Fin (2 ^ n) → Fin 2 :=
  fun j => ∑ i : Fin (2 ^ n) with i.val &&& j.val = j.val, u i

/-- 3.1 The synthesized channel `W_N^(i)` for the bit `u i`, `N = 2ⁿ`: its output is the
received word `y` together with the earlier bits `u 0, …, u (i - 1)`, and its transition
probability is `2^(-(N - 1))` times the sum of `∏ k, W (x k) (y k)`, `x = polarEncode n u`, over
the words `u` with the given bit `i` and the given earlier bits. -/
def synthesizedChannel {B : Type*} [Fintype B] (W : Fin 2 → B → ℝ) (n : ℕ) (i : Fin (2 ^ n)) :
    Fin 2 → (Fin (2 ^ n) → B) × (Fin i → Fin 2) → ℝ :=
  fun a z => ((2 : ℝ) ^ (2 ^ n - 1))⁻¹ *
    ∑ u with u i = a ∧ ∀ k : Fin i, u (Fin.castLE i.isLt.le k) = z.2 k,
      productChannel W (2 ^ n) (polarEncode n u) z.1

/-- 3.1 The sign sequence of the index `i < 2ⁿ`: its binary digits, the most significant first,
`true` for a digit `1`. -/
def signsOfIndex (n : ℕ) (i : Fin (2 ^ n)) : List Bool :=
  List.ofFn fun k : Fin n => (i : ℕ).testBit (n - 1 - k)

/-- 3.2 The synthesized channels are the channels of the recursion (Arıkan): `W_N^(i)` has the
same symmetric capacity and the same Bhattacharyya parameter as `W_s`, where `s` lists the
binary digits of `i`, the most significant first. -/
theorem synthesizedChannel_eq_along {B : Type} [Fintype B] [MeasurableSpace B]
    [MeasurableSingletonClass B] {W : Fin 2 → B → ℝ} (hW : IsChannel W) (n : ℕ)
    (i : Fin (2 ^ n)) :
    symmetricCapacity (synthesizedChannel W n i) =
        symmetricCapacity ((BinaryInputChannel.mk B W).along (signsOfIndex n i)).W ∧
      bhattacharyya (synthesizedChannel W n i) =
        bhattacharyya ((BinaryInputChannel.mk B W).along (signsOfIndex n i)).W := by
  sorry

/-- 3.3 Polar codes achieve the symmetric capacity (Arıkan; Arıkan–Telatar): for `R < I(W)`
and `β < 1/2`, for all large `n` there are an information set `A` of indices below `N = 2ⁿ`
with `2^|A| ≥ exp (N R)`, frozen bits `f` and a code with `2^|A|` messages whose codewords are
the distinct polar transforms of the words agreeing with `f` off `A`, with average error
probability at most `2 ^ (-N ^ β)` on the memoryless use of `W`. -/
theorem eventually_exists_polarCode {B : Type} [Fintype B] [MeasurableSpace B]
    [MeasurableSingletonClass B] {W : Fin 2 → B → ℝ} (hW : IsChannel W) {R : ℝ}
    (hR : R < symmetricCapacity W) {β : ℝ} (hβ : β < 1 / 2) :
    ∀ᶠ n : ℕ in atTop, ∃ A : Finset (Fin (2 ^ n)), Real.exp (2 ^ n * R) ≤ 2 ^ #A ∧
      ∃ f : Fin (2 ^ n) → Fin 2, ∃ c : ChannelCode (2 ^ #A) (Fin (2 ^ n) → Fin 2) (Fin (2 ^ n) → B),
        Function.Injective c.enc ∧
        (∀ m, ∃ u : Fin (2 ^ n) → Fin 2, (∀ i ∉ A, u i = f i) ∧ c.enc m = polarEncode n u) ∧
        avgErrorProb (productChannel W (2 ^ n)) c ≤ (2 : ℝ) ^ (-(2 : ℝ) ^ ((n : ℝ) * β)) := by
  sorry

end TauCetiRoadmap.ChannelPolarization

import Mathlib
import TauCeti.Combinatorics.Network.Walk

/-!
# Network coding and multicast: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body.

A network is an arrow family `Q : V → V → Type*` in the sense of Tau Ceti's directed networks:
parallel arrows are distinct arrows, and an arrow is an element of the total arrow type
`Σ x y, Q x y`, whose components `a.1` and `a.2.1` are its tail and its head. Walks, paths and
reachability after deleting a set of arrows (`TauCeti.ReachableWithout`) are Tau Ceti's. A network
is acyclic when it carries a rank `r : V → ℕ` increasing along every arrow (`IsRanked`).

A network code with message set `M` and arrow alphabet `A` assigns to every arrow the symbol it
carries as a function of the message; at every vertex other than the source the outgoing symbols
are functions of the incoming ones (`IsNetworkCode`). A sink decodes when its incoming symbols
determine the message (`Decodes`). A scalar linear code of dimension `h` over a commutative ring is
given by its local coefficients, a valuation of the index type `CoeffIndex Q h`; its global kernel
is `B (1 - K)⁻¹`, with `B` the source coefficients and `K` the arrow-to-arrow coefficients
(`globalKernel`), and the symbol on an arrow is the message times the kernel column
(`linearCode`). Routing schemes send `ℓ` symbols per arrow, each a copy of a message symbol
(`IsRoutingScheme`).
-/

noncomputable section

open Finset Matrix TauCeti

namespace TauCetiRoadmap.NetworkCodingAndMulticast

/-! ## Layer 1: network codes and the cut-set bound -/

section Codes

variable {V : Type*} {Q : V → V → Type*}

/-- 1.1: the arrow family is acyclic in the strong sense that some rank `r : V → ℕ` increases
strictly along every arrow. -/
def IsRanked (Q : V → V → Type*) : Prop :=
  ∃ r : V → ℕ, ∀ ⦃x y : V⦄, Q x y → r x < r y

/-- 1.1: `φ` is a network code with source `s`: `φ a m` is the symbol carried by the arrow `a`
when the message is `m`, and at every tail other than `s` it is a function of the symbols on the
arrows entering that tail. -/
def IsNetworkCode {M A : Type*} (s : V) (φ : (Σ x y, Q x y) → M → A) : Prop :=
  ∀ a : Σ x y, Q x y, a.1 ≠ s → ∀ m m' : M,
    (∀ d : Σ x y, Q x y, d.2.1 = a.1 → φ d m = φ d m') → φ a m = φ a m'

/-- 1.1: the vertex `t` decodes the code `φ`: the symbols on the arrows entering `t` determine the
message. -/
def Decodes {M A : Type*} (φ : (Σ x y, Q x y) → M → A) (t : V) : Prop :=
  ∀ m m' : M, (∀ d : Σ x y, Q x y, d.2.1 = t → φ d m = φ d m') → m = m'

/-- 1.1: a routing scheme with source `s`, `ℓ` slots per arrow and `h` message symbols: slot `j`
of arrow `a` is empty or carries a copy of message symbol `i`, and an arrow whose tail is not `s`
carries only symbols that arrive at its tail on some arrow. -/
def IsRoutingScheme (s : V) {ℓ h : ℕ} (σ : (Σ x y, Q x y) → Fin ℓ → Option (Fin h)) : Prop :=
  ∀ (a : Σ x y, Q x y) (j : Fin ℓ) (i : Fin h), σ a j = some i → a.1 ≠ s →
    ∃ (d : Σ x y, Q x y) (j' : Fin ℓ), d.2.1 = a.1 ∧ σ d j' = some i

/-- 1.1: the routing scheme `σ` delivers every message symbol to `t`. -/
def RoutesTo {ℓ h : ℕ} (σ : (Σ x y, Q x y) → Fin ℓ → Option (Fin h)) (t : V) : Prop :=
  ∀ i : Fin h, ∃ (d : Σ x y, Q x y) (j : Fin ℓ), d.2.1 = t ∧ σ d j = some i

/-- 1.1 **Cut-set bound.** In an acyclic network, if `t` decodes a network code with finite
message set `M` and finite alphabet `A`, and the arrows of `F` separate `t` from the source, then
`|M| ≤ |A| ^ |F|`. -/
theorem card_le_pow_card_of_not_reachableWithout {M A : Type*} [Fintype M] [Fintype A]
    (hQ : IsRanked Q) {s t : V} {φ : (Σ x y, Q x y) → M → A} (hφ : IsNetworkCode s φ)
    (ht : Decodes φ t) {F : Finset (Σ x y, Q x y)}
    (hF : ¬ReachableWithout (F : Set (Σ x y, Q x y)) s t) :
    Fintype.card M ≤ Fintype.card A ^ #F := by
  sorry

end Codes

/-! ## Layer 2: linear codes and transfer matrices -/

section Linear

variable {V : Type*} [Fintype V] [DecidableEq V] {Q : V → V → Type*}
  [∀ x y, Fintype (Q x y)] [∀ x y, DecidableEq (Q x y)]

/-- 2.1: the index type of the local coefficients of a scalar linear code of dimension `h`: a
source coefficient `(i, e)` for message symbol `i` and arrow `e`, and an arrow-to-arrow
coefficient `(d, e)`. Only source coefficients of arrows leaving the source, and coefficients
`(d, e)` with `d` entering the tail of `e` and that tail not the source, are used. -/
abbrev CoeffIndex (Q : V → V → Type*) (h : ℕ) :=
  (Fin h × (Σ x y, Q x y)) ⊕ ((Σ x y, Q x y) × (Σ x y, Q x y))

variable {R : Type*} [CommRing R] {h : ℕ}

/-- 2.1: the `h × arrows` source matrix of a coefficient valuation `v`: the entry `(i, e)` is the
coefficient of message symbol `i` on `e` when `e` leaves `s`, and `0` otherwise. -/
def sourceMatrix (s : V) (v : CoeffIndex Q h → R) : Matrix (Fin h) (Σ x y, Q x y) R :=
  fun i e ↦ if e.1 = s then v (.inl (i, e)) else 0

/-- 2.1: the arrow-to-arrow transfer matrix of a coefficient valuation `v`: the entry `(d, e)` is
the coefficient of the symbol on `d` in the symbol on `e` when `d` enters the tail of `e` and that
tail is not `s`, and `0` otherwise. -/
def transferMatrix (s : V) (v : CoeffIndex Q h → R) :
    Matrix (Σ x y, Q x y) (Σ x y, Q x y) R :=
  fun d e ↦ if d.2.1 = e.1 ∧ e.1 ≠ s then v (.inr (d, e)) else 0

/-- 2.1: the global kernel `B (1 - K)⁻¹` of the coefficient valuation `v`, an `h × arrows`
matrix whose column `e` is the global encoding vector of `e`. -/
def globalKernel (s : V) (v : CoeffIndex Q h → R) : Matrix (Fin h) (Σ x y, Q x y) R :=
  sourceMatrix s v * (1 - transferMatrix s v)⁻¹

/-- 2.1: the scalar linear code of the coefficient valuation `v`: the symbol on the arrow `e` for
the message `x : Fin h → R` is the entry `e` of `x ᵥ* globalKernel s v`. -/
def linearCode (s : V) (v : CoeffIndex Q h → R) : (Σ x y, Q x y) → (Fin h → R) → R :=
  fun e x ↦ (x ᵥ* globalKernel s v) e

/-- 2.2: the generic global kernel over a field `F`: the global kernel of the valuation sending
every coefficient to its own indeterminate in `MvPolynomial (CoeffIndex Q h) F`. -/
def genericKernel (F : Type*) [Field F] (s : V) :
    Matrix (Fin h) (Σ x y, Q x y) (MvPolynomial (CoeffIndex Q h) F) :=
  globalKernel s MvPolynomial.X

/-- 2.1 **Linear codes.** In a finite acyclic network, for every coefficient valuation over a
field the global kernel `G` satisfies `G = B + G K`, the linear code is a network code, and a
vertex `t` decodes it exactly when the columns of `G` on the arrows entering `t` have rank `h`. -/
theorem linearCode_spec {F : Type*} [Field F] (hQ : IsRanked Q) (s : V)
    (v : CoeffIndex Q h → F) :
    globalKernel s v = sourceMatrix s v + globalKernel s v * transferMatrix s v ∧
      IsNetworkCode s (linearCode s v) ∧
      ∀ t : V, Decodes (linearCode s v) t ↔
        ((globalKernel s v).submatrix id
          (Subtype.val : {e : Σ x y, Q x y // e.2.1 = t} → Σ x y, Q x y)).rank = h := by
  sorry

/-- 2.2 **Koetter–Médard transfer determinants.** Over a field `F`, take the coefficients as
indeterminates. Every `h × h` minor of the generic global kernel evaluates at a valuation `v` to
the same minor of the global kernel of `v`; and if every set of fewer than `h` arrows leaves `t`
reachable from `s ≠ t`, then some minor on arrows entering `t` is a nonzero polynomial. -/
theorem det_genericKernel {F : Type*} [Field F] (hQ : IsRanked Q) {s t : V} :
    (∀ (v : CoeffIndex Q h → F) (g : Fin h → Σ x y, Q x y),
      MvPolynomial.eval v
          (((genericKernel F s : Matrix (Fin h) _ _).submatrix
            id g).det) =
        ((globalKernel s v).submatrix id g).det) ∧
    (s ≠ t → (∀ C : Finset (Σ x y, Q x y), #C < h → ReachableWithout (C : Set (Σ x y, Q x y)) s t) →
      ∃ g : Fin h → Σ x y, Q x y, (∀ i, (g i).2.1 = t) ∧
        ((genericKernel F s : Matrix (Fin h) _ _).submatrix
          id g).det ≠ 0) := by
  sorry

/-! ## Layer 3: existence of linear multicast codes -/

/-- 3.1 **Linear multicast over every large enough field** (Sanders–Egner–Tolhuizen; Jaggi et al.).
In a finite acyclic network, if every sink `t ∈ T`, none of them the source, stays reachable from
`s` after deleting any fewer than `h` arrows, then over every field with at least `|T|` elements
some scalar linear code of dimension `h` is decoded by every sink. -/
theorem exists_linearCode_decodes {F : Type*} [Field F] (hQ : IsRanked Q) {s : V} {T : Finset V}
    (hsT : s ∉ T) (hTF : (#T : ℕ∞) ≤ ENat.card F)
    (hcut : ∀ t ∈ T, ∀ C : Finset (Σ x y, Q x y), #C < h →
      ReachableWithout (C : Set (Σ x y, Q x y)) s t) :
    ∃ v : CoeffIndex Q h → F, ∀ t ∈ T, Decodes (linearCode s v) t := by
  sorry

/-- 3.2 **Random linear network coding** (Ho et al.). Under the hypotheses of 3.1 over a finite
field with `q ≥ |T|` elements, at least the fraction `(1 - |T|/q) ^ η` of all coefficient
valuations gives a code decoded by every sink, where `η` is the number of arrows. -/
theorem card_decodes_ge {F : Type*} [Field F] [Finite F] (hQ : IsRanked Q) {s : V}
    {T : Finset V} (hsT : s ∉ T) (hTF : #T ≤ Nat.card F)
    (hcut : ∀ t ∈ T, ∀ C : Finset (Σ x y, Q x y), #C < h →
      ReachableWithout (C : Set (Σ x y, Q x y)) s t) :
    (1 - (#T : ℝ) / Nat.card F) ^ Fintype.card (Σ x y, Q x y) *
        (Nat.card F : ℝ) ^ Fintype.card (CoeffIndex Q h) ≤
      Nat.card {v : CoeffIndex Q h → F // ∀ t ∈ T, Decodes (linearCode s v) t} := by
  sorry

/-- 3.3 **Max-flow min-cut theorem for multicast** (Ahlswede–Cai–Li–Yeung). In a finite acyclic
network with source `s` and sinks `T ∌ s`, over a finite field with at least `|T|` elements, the
following are equivalent: some network code with message set `F ^ h` and alphabet `F` is decoded
by every sink; some scalar linear code of dimension `h` is; every sink is joined to `s` by `h`
arrow-disjoint paths. -/
theorem multicast_tfae {F : Type*} [Field F] [Finite F] (hQ : IsRanked Q) {s : V}
    {T : Finset V} (hsT : s ∉ T) (hTF : #T ≤ Nat.card F) :
    List.TFAE
      [∃ φ : (Σ x y, Q x y) → (Fin h → F) → F, IsNetworkCode s φ ∧ ∀ t ∈ T, Decodes φ t,
        ∃ v : CoeffIndex Q h → F, ∀ t ∈ T, Decodes (linearCode s v) t,
        ∀ t ∈ T, ∃ P : Fin h → ArrowWalk Q s t, (∀ i, (P i).IsPath) ∧
          Pairwise fun i j ↦ (P i).arrows.Disjoint (P j).arrows] := by
  sorry

end Linear

/-! ## Layer 4: the butterfly and combination networks -/

section Butterfly

/-- 4.1: the nine arrows of the butterfly network on the vertices `0, …, 6`: the source `0`, the
relays `1, 2`, the bottleneck `3 → 4`, and the sinks `5, 6`. -/
def butterflyArrows : Finset (Fin 7 × Fin 7) :=
  {(0, 1), (0, 2), (1, 3), (2, 3), (3, 4), (1, 5), (4, 5), (2, 6), (4, 6)}

/-- 4.1: the butterfly network as an arrow family: one arrow `x → y` for each pair of
`butterflyArrows`. -/
abbrev butterflyHom (x y : Fin 7) : Type := {_u : Unit // (x, y) ∈ butterflyArrows}

/-- 4.1 **Butterfly network, routing.** Every routing scheme of the butterfly network that
delivers `h` symbols to both sinks with `ℓ` slots per arrow has `2 h ≤ 3 ℓ`, and `h = 3`,
`ℓ = 2` is attained. -/
theorem butterfly_routing :
    (∀ (ℓ h : ℕ) (σ : (Σ x y, butterflyHom x y) → Fin ℓ → Option (Fin h)),
      IsRoutingScheme 0 σ → RoutesTo σ 5 → RoutesTo σ 6 → 2 * h ≤ 3 * ℓ) ∧
    ∃ σ : (Σ x y, butterflyHom x y) → Fin 2 → Option (Fin 3),
      IsRoutingScheme 0 σ ∧ RoutesTo σ 5 ∧ RoutesTo σ 6 := by
  sorry

/-- 4.2 **Butterfly network, coding.** Over every field some scalar linear code of dimension `2`
on the butterfly network is decoded by both sinks. -/
theorem butterfly_coding (F : Type*) [Field F] :
    ∃ v : CoeffIndex butterflyHom 2 → F,
      Decodes (linearCode 0 v) 5 ∧ Decodes (linearCode 0 v) 6 := by
  sorry

end Butterfly

section Combination

/-- 4.3: the adjacency of the combination network `C(n, k)` on the vertices
`Option (Fin n ⊕ Finset (Fin n))`: the source `none` has an arrow to every relay `some (inl i)`,
and the relay `i` has an arrow to the sink `some (inr S)` for every `k`-subset `S` containing
`i`. -/
def combinationAdj (n k : ℕ) : Option (Fin n ⊕ Finset (Fin n)) → Option (Fin n ⊕ Finset (Fin n)) →
    Prop
  | none, some (.inl _) => True
  | some (.inl i), some (.inr S) => i ∈ S ∧ #S = k
  | _, _ => False

/-- 4.3: adjacency in the combination network is decidable. -/
instance (n k : ℕ) : DecidableRel (combinationAdj n k) := fun x y ↦ by
  unfold combinationAdj; split <;> infer_instance

/-- 4.3: the combination network `C(n, k)` as an arrow family: one arrow for each adjacent pair. -/
abbrev combinationHom (n k : ℕ) (x y : Option (Fin n ⊕ Finset (Fin n))) : Type :=
  {_u : Unit // combinationAdj n k x y}

/-- 4.3 **Combination network, routing.** For `k ≤ n`, every routing scheme of `C(n, k)` that
delivers `h` symbols to every sink with `ℓ` slots per arrow has `h (n - k + 1) ≤ n ℓ`. -/
theorem combination_routing {n k : ℕ} (hkn : k ≤ n) {ℓ h : ℕ}
    {σ : (Σ x y, combinationHom n k x y) → Fin ℓ → Option (Fin h)} (hσ : IsRoutingScheme none σ)
    (hT : ∀ S : Finset (Fin n), #S = k → RoutesTo σ (some (.inr S))) :
    h * (n - k + 1) ≤ n * ℓ := by
  sorry

/-- 4.4 **Combination network, coding.** For `k ≤ n` and every field `F` with `n ≤ |F| + 1`,
some scalar linear code of dimension `k` on `C(n, k)` is decoded by every sink. -/
theorem combination_coding {n k : ℕ} (hkn : k ≤ n) (F : Type*) [Field F]
    (hnF : (n : ℕ∞) ≤ ENat.card F + 1) :
    ∃ v : CoeffIndex (combinationHom n k) k → F,
      ∀ S : Finset (Fin n), #S = k → Decodes (linearCode none v) (some (.inr S)) := by
  sorry

/-- 4.5 **Field size lower bound.** If some scalar linear code of dimension `2` over a finite
field `F` on `C(n, 2)` is decoded by every sink, then `n ≤ |F| + 1`. -/
theorem le_card_add_one_of_combination_coding {n : ℕ} {F : Type*} [Field F] [Finite F]
    (hv : ∃ v : CoeffIndex (combinationHom n 2) 2 → F,
      ∀ S : Finset (Fin n), #S = 2 → Decodes (linearCode none v) (some (.inr S))) :
    n ≤ Nat.card F + 1 := by
  sorry

end Combination

end TauCetiRoadmap.NetworkCodingAndMulticast

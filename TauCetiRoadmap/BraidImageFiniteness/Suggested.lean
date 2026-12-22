module

public import Mathlib

/-!
# BraidImageFiniteness: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. The statements here suggest Lean forms for particular milestones;
discharging them finishes neither a layer nor the roadmap.

Three results are statable against the pinned libraries:

* §0.2: the linear automorphisms of `I → k` that send each standard basis vector `eᵢ` to
  `zᵢ e_{π i}`, with `π` a permutation and `zᵢ ^ s = 1`, form a finite set of cardinality at
  most `s ^ |I| · |I|!` (`IsMonomialPhase`, `finite_isMonomialPhase_card_le`);
* §1.1: over an algebraically closed field, every normalized multiplicative `kˣ`-valued
  3-cocycle of a finite group `G` becomes `|G|`-torsion after multiplication by the
  coboundary of a normalized 2-cochain (`exists_normalized_cochain_pow_card_eq_one`);
* §2.2: automorphisms of a finite group stabilising a terminating normal filtration with
  elementary abelian `p`-factors, and acting trivially on the factors, form a `p`-group
  (`isPGroup_of_stabilizes_filtration`).

The headline theorems are not statable at the pins: finite braid images for every
finite-dimensional `D^ω(G)`-module (§1.2), property F for braided group-theoretical fusion
categories (§2.1) and finite `p`-group pure images (§2.2). The pinned Tau Ceti has
`TauCeti.BraidGroup`, `TauCeti.BraidGroup.lift`, `TauCeti.BraidGroup.permHom` and
`TauCeti.BraidGroup.pureSubgroup`, but neither the twisted double `D^ω(G)` nor the
tensor-power representation `ρ_{X,n}` of §0.1. A definition of `ρ_{X,n}` carries the proof of
the Artin relations and is a README target, not a simple definition.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.BraidImageFiniteness

/-- §0.2. A linear automorphism of `I → k` is monomial with phases in `μ_s(k)` if it sends
each standard basis vector `eᵢ` to `zᵢ e_{π i}` for a permutation `π` of `I` and phases `zᵢ`
with `zᵢ ^ s = 1`. -/
def IsMonomialPhase {I k : Type*} [DecidableEq I] [Field k] (s : ℕ)
    (f : (I → k) ≃ₗ[k] (I → k)) : Prop :=
  ∃ (π : Equiv.Perm I) (z : I → k), (∀ i, z i ^ s = 1) ∧
    ∀ i, f (Pi.single i 1) = Pi.single (π i) (z i)

/-- §0.2. For finite `I` and `s ≥ 1`, the monomial automorphisms of `I → k` with phases in
`μ_s(k)` form a finite set of cardinality at most `s ^ |I| · |I|!`. -/
theorem finite_isMonomialPhase_card_le {I k : Type*} [Fintype I] [DecidableEq I] [Field k]
    {s : ℕ} (hs : 1 ≤ s) :
    Finite {f : (I → k) ≃ₗ[k] (I → k) // IsMonomialPhase s f} ∧
      Nat.card {f : (I → k) ≃ₗ[k] (I → k) // IsMonomialPhase s f} ≤
        s ^ Fintype.card I * (Fintype.card I).factorial := by
  sorry

/-- §1.1 (ERW Lemma 4.3 in degree 3). Over an algebraically closed field `k`, let
`ω : G → G → G → kˣ` be a normalized multiplicative 3-cocycle of a finite group `G` with
trivial action. Then there is a normalized 2-cochain `γ` such that `ω · δγ` takes values in
the `|G|`-th roots of unity, where
`(δγ)(g, h, l) = γ(h, l) γ(gh, l)⁻¹ γ(g, hl) γ(g, h)⁻¹`. -/
theorem exists_normalized_cochain_pow_card_eq_one {G k : Type*} [Group G] [Finite G]
    [Field k] [IsAlgClosed k] (ω : G → G → G → kˣ)
    (hcocycle : ∀ g₁ g₂ g₃ g₄ : G,
      ω g₂ g₃ g₄ * ω g₁ (g₂ * g₃) g₄ * ω g₁ g₂ g₃ = ω (g₁ * g₂) g₃ g₄ * ω g₁ g₂ (g₃ * g₄))
    (hnorm : ∀ g h : G, ω 1 g h = 1 ∧ ω g 1 h = 1 ∧ ω g h 1 = 1) :
    ∃ γ : G → G → kˣ, (∀ g : G, γ 1 g = 1 ∧ γ g 1 = 1) ∧
      ∀ g h l : G,
        (ω g h l * (γ h l * (γ (g * h) l)⁻¹ * γ g (h * l) * (γ g h)⁻¹)) ^ Nat.card G = 1 := by
  sorry

/-- §2.2, the finite `p`-group filtration lemma. Let `H` be a finite group with a terminating
filtration `H = N 0 ≥ N 1 ≥ ⋯ ≥ N n = 1` by normal subgroups whose factors `N i / N (i + 1)`
are elementary abelian `p`-groups. A subgroup of `MulAut H` whose elements preserve each
`N i` and act trivially on each factor is a `p`-group. -/
theorem isPGroup_of_stabilizes_filtration {H : Type*} [Group H] [Finite H] {p : ℕ}
    [Fact p.Prime] (N : ℕ → Subgroup H) (n : ℕ) (h_top : N 0 = ⊤) (h_bot : N n = ⊥)
    (h_anti : ∀ i, N (i + 1) ≤ N i) (h_normal : ∀ i, (N i).Normal)
    (h_pow : ∀ i, ∀ x ∈ N i, x ^ p ∈ N (i + 1))
    (h_comm : ∀ i, ∀ x ∈ N i, ∀ y ∈ N i, x * y * x⁻¹ * y⁻¹ ∈ N (i + 1))
    (A : Subgroup (MulAut H))
    (h_map : ∀ a ∈ A, ∀ i, (N i).map (a : H →* H) = N i)
    (h_triv : ∀ a ∈ A, ∀ i, ∀ x ∈ N i, a x * x⁻¹ ∈ N (i + 1)) :
    IsPGroup p A := by
  sorry

end TauCetiRoadmap.BraidImageFiniteness

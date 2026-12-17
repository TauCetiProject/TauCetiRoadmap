module

public import Mathlib
public import TauCetiRoadmap.HigherLocalClassFieldTheory.Suggested
public import TauCeti.RingTheory.WittVector.ArtinSchreier.Quotient

/-!
# Higher local class field theory, part II: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. This file states some of the roadmap's headline theorems against the pinned APIs;
discharging them finishes neither a layer nor the roadmap.

The file states, for a field `k` of characteristic `p`, the `p`-part `H^{r+1}_{p^i}(k)` of Kato's
group by its presentation through Witt vectors (README §0.1), its identification in degree one
with the Artin–Schreier–Witt cokernel of the pinned Tau Ceti (§0.1, Checks), its vanishing above the `p`-dimension (§0.4), and the
existence of the invariant `H^{n+1}_{p^i}(F) ≅ ℤ/p^i` for an `n`-dimensional local field `F` of
characteristic `p` (§1.4). That last statement takes `IsHigherLocalField` from
HigherLocalClassFieldTheory's `Suggested.lean`, added in the same pull request: the predicate is
that roadmap's §0.1 and has no declaration at the pins.

The remaining headlines are README targets and are not stated here. Kato's groups away from the
characteristic are Galois cohomology of the finite Tate twists `ℤ/m(j)`, which have no carrier at
the pins. Milnor K-groups are at the pins (`TauCeti.MilnorK`, with its graded pieces, symbols,
residues and the Bass–Tate sequence), but the reciprocity map, the isomorphism theorem and the
existence theorem also need Kato's norm `N_{L/F}` (K2SymbolsBrauer §10.24) and the groups `H^q`
away from `p`, which are not. Kato's openness needs the categories `F_n` of Layer 3.
-/

@[expose] public section

open scoped TensorProduct

namespace TauCetiRoadmap.HigherLocalClassFieldTheoryPartII

open TauCetiRoadmap.HigherLocalClassFieldTheory

variable (p : ℕ) [Fact p.Prime] (i r : ℕ) (k : Type) [Field k] [CharP k p]

/-- The group `W_i(k) ⊗ (kˣ)^{⊗r}` that presents `H^{r+1}_{p^i}(k)`, the unit factors written
additively. -/
abbrev KatoPre : Type :=
  TruncatedWittVector p i k ⊗[ℤ] TensorPower ℤ r (Additive kˣ)

variable {p i r k} in
/-- The generator `w ⊗ b_1 ⊗ ⋯ ⊗ b_r`. -/
noncomputable def katoTmul (w : TruncatedWittVector p i k) (b : Fin r → kˣ) :
    KatoPre p i r k :=
  w ⊗ₜ PiTensorProduct.tprod ℤ (fun j => Additive.ofMul (b j))

/-- The relations `J` of README §0.1: a repeated unit; `V^s[a] ⊗ ⋯ ⊗ a ⊗ ⋯`, the Witt vector
with `a` in position `s` against a unit factor equal to `a`; and `(F − 1)w ⊗ ⋯`. The README puts
`a` in the first unit factor; modulo the first family, which makes the presentation alternating,
any factor gives the same subgroup. -/
noncomputable def katoRel : AddSubgroup (KatoPre p i r k) :=
  AddSubgroup.closure
    ({x | ∃ (w : TruncatedWittVector p i k) (b : Fin r → kˣ) (j l : Fin r),
          j ≠ l ∧ b j = b l ∧ x = katoTmul w b} ∪
     {x | ∃ (b : Fin r → kˣ) (j : Fin r) (s : Fin i),
          x = katoTmul (TruncatedWittVector.mk p (fun t => if t = s then (b j : k) else 0)) b} ∪
     {x | ∃ (w : WittVector p k) (b : Fin r → kˣ),
          x = katoTmul (WittVector.truncate i (WittVector.frobenius w - w)) b})

/-- **Kato's group** `H^{r+1}_{p^i}(k)` for a field of characteristic `p` (README §0.1). -/
abbrev KatoHp : Type :=
  KatoPre p i r k ⧸ katoRel p i r k

/-- README §0.1 Check: with no unit factors, Kato's presentation is the cokernel
`W_i(k)/℘W_i(k)` of the truncated Artin–Schreier–Witt operator, through `w ↦ w`. Its
identification with the continuous characters `G_k → ℤ/p^i` (README §0.3) is FunctionFieldArithmetic
§3.1's. -/
noncomputable def katoHpZeroEquiv :
    KatoHp p i 0 k ≃+
      TruncatedWittVector p i k ⧸ (TauCeti.truncatedArtinSchreierWitt p i k).range :=
  sorry

/-- The equivalence `katoHpZeroEquiv` sends the class of `w ⊗ 1` to the class of `w`. -/
theorem katoHpZeroEquiv_mk (w : TruncatedWittVector p i k) :
    katoHpZeroEquiv p i k (QuotientAddGroup.mk (katoTmul w Fin.elim0)) =
      QuotientAddGroup.mk w :=
  sorry

/-- README §0.4: if `Ω¹_k` has dimension `d` over `k`, that is `[k : k^p] = p^d`, then
`H^{r+1}_{p^i}(k) = 0` for `r > d`. -/
theorem katoHp_subsingleton_of_rank_lt {d : ℕ} (hd : Module.rank k (Ω[k⁄ℤ]) = d)
    (hr : d < r) : Subsingleton (KatoHp p i r k) :=
  sorry

/-- README §1.4, characteristic `p`: for an `n`-dimensional local field `F` of characteristic `p`,
`H^{n+1}_{p^i}(F) ≅ ℤ/p^i`. Only the existence of an isomorphism is stated; the README pins it
by the residue normalization. -/
theorem nonempty_katoHp_top_equiv {F : Type} [Field F] [ValuativeRel F] [CharP F p] {n : ℕ}
    (h : IsHigherLocalField n F) : Nonempty (KatoHp p i n F ≃+ ZMod (p ^ i)) :=
  sorry

end TauCetiRoadmap.HigherLocalClassFieldTheoryPartII

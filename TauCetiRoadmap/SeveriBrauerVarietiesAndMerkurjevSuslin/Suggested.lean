import Mathlib
import TauCeti.RingTheory.MilnorK.Grading
import TauCeti.Algebra.BrauerGroup.Group

/-!
# Severi–Brauer varieties and the Merkurjev–Suslin theorem: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the headline theorems of
Layer 3 that are statable against the pinned APIs, each with `sorry`: the Merkurjev–Suslin
theorem over a field containing the `m`-th roots of unity, in its Brauer group form with the
cyclic symbol algebra as the value on a symbol, and the description of the `m`-torsion of `K₂`
of such a field.

The remaining targets of `README.md` are not statable at the pins. Severi–Brauer varieties need
Grassmannians and twisted forms of schemes over a field; the Galois symbol in every degree needs
the Tate twists `μ_m^{⊗n}` as discrete Galois modules and the graded cup product on their
cohomology; Hilbert's Theorem 90 for `K₂` needs the norm map on Milnor K-groups; the Gersten
complexes need Milnor K-groups of residue fields of a scheme with their residue maps; and the
reduced norm criterion needs the reduced norm of a central simple algebra.
-/

universe u

namespace TauCetiRoadmap.SeveriBrauerVarietiesAndMerkurjevSuslin

open TauCeti

/-! ## The cyclic symbol algebra -/

/-- The three defining relations of the cyclic symbol algebra on the free algebra on two
generators `X = ι 0` and `Y = ι 1`: `X ^ m = a`, `Y ^ m = b` and `Y * X = ζ * (X * Y)`. This is
the presentation of K2SymbolsBrauerPartII §2.1, restated so that this file stands alone. -/
inductive SymbolRel (F : Type u) [Field F] (m : ℕ) (ζ a b : F) :
    FreeAlgebra F (Fin 2) → FreeAlgebra F (Fin 2) → Prop
  | xpow : SymbolRel F m ζ a b (FreeAlgebra.ι F 0 ^ m) (algebraMap F _ a)
  | ypow : SymbolRel F m ζ a b (FreeAlgebra.ι F 1 ^ m) (algebraMap F _ b)
  | comm : SymbolRel F m ζ a b (FreeAlgebra.ι F 1 * FreeAlgebra.ι F 0)
      (algebraMap F _ ζ * (FreeAlgebra.ι F 0 * FreeAlgebra.ι F 1))

/-- The cyclic symbol algebra `A_ζ(a,b)`: the `F`-algebra presented by `SymbolRel`. For `m`
invertible in `F`, `ζ` a primitive `m`-th root of unity and `a`, `b` nonzero it is central simple
of degree `m` (K2SymbolsBrauerPartII §2.2). -/
abbrev SymbolAlgebra (F : Type u) [Field F] (m : ℕ) (ζ a b : F) : Type u :=
  RingQuot (SymbolRel F m ζ a b)

/-! ## Layer 3: the Merkurjev–Suslin theorem -/

/-- README §§1.5, 3.2: the Merkurjev–Suslin theorem over a field `F` containing a primitive
`m`-th root of unity `ζ`, with `m` invertible in `F`. There is a homomorphism from `K₂(F)`, the
degree-two part of the Milnor K-ring, to the Brauer group of `F` which sends the symbol `{a, b}`
to the class of the cyclic symbol algebra `A_ζ(a,b)`; its kernel is `m K₂(F)` and its image is the
`m`-torsion subgroup of the Brauer group. Thus `K₂(F)/m ≅ Br(F)[m]`
(Gille–Szamuely, Theorem 8.6.5 with Proposition 4.7.1). -/
theorem merkurjevSuslin_symbolAlgebra {F : Type u} [Field F] (m : ℕ) (hm : 2 ≤ m)
    (hmF : IsUnit (m : F)) {ζ : F} (hζ : IsPrimitiveRoot ζ m) :
    ∃ h : MilnorK.degree F 2 →+ Additive (BrauerGroup.{u, u} F),
      (∀ (a b : Fˣ) (x : MilnorK.degree F 2),
          (x : MilnorK F) = MilnorK.ofUnit a * MilnorK.ofUnit b →
          ∃ A : CSA.{u, u} F, Nonempty (A ≃ₐ[F] SymbolAlgebra F m ζ a b) ∧
            h x = Additive.ofMul (Quotient.mk (Brauer.CSA_Setoid F) A)) ∧
      (∀ x : MilnorK.degree F 2, h x = 0 ↔ ∃ y : MilnorK.degree F 2, x = m • y) ∧
      (∀ β : BrauerGroup.{u, u} F, β ^ m = 1 ↔
          ∃ x : MilnorK.degree F 2, h x = Additive.ofMul β) := by
  sorry

/-- README §3.3: cyclic algebras generate the torsion of the Brauer group. Over a field `F`
containing a primitive `m`-th root of unity `ζ`, with `m` invertible in `F`, every Brauer class
killed by `m` is a product of classes of cyclic symbol algebras `A_ζ(a,b)`. -/
theorem brauer_torsion_mem_closure_symbolAlgebra {F : Type u} [Field F] (m : ℕ) (hm : 2 ≤ m)
    (hmF : IsUnit (m : F)) {ζ : F} (hζ : IsPrimitiveRoot ζ m)
    (β : BrauerGroup.{u, u} F) (hβ : β ^ m = 1) :
    β ∈ Subgroup.closure {γ : BrauerGroup.{u, u} F | ∃ (a b : Fˣ) (A : CSA.{u, u} F),
      Nonempty (A ≃ₐ[F] SymbolAlgebra F m ζ a b) ∧
        γ = Quotient.mk (Brauer.CSA_Setoid F) A} := by
  sorry

/-- README §3.3: the `m`-torsion of `K₂`. Over a field `F` containing a primitive `m`-th root
of unity `ζ`, with `m` invertible in `F`, every element of `K₂(F)` killed by `m` is a symbol
`{ζ, b}` with `b` a unit of `F` (Gille–Szamuely, Theorem 8.4.7). -/
theorem milnorK_two_torsion_eq_symbol {F : Type u} [Field F] (m : ℕ) (hm : 2 ≤ m)
    (hmF : IsUnit (m : F)) {ζ : Fˣ} (hζ : IsPrimitiveRoot ζ m)
    (x : MilnorK.degree F 2) (hx : m • x = 0) :
    ∃ b : Fˣ, (x : MilnorK F) = MilnorK.ofUnit ζ * MilnorK.ofUnit b := by
  sorry

/-- README §3.3: a field of characteristic `p > 0` has no `p`-torsion in `K₂`
(Gille–Szamuely, Theorem 8.4.8). -/
theorem milnorK_two_no_char_torsion {F : Type u} [Field F] (p : ℕ) [Fact p.Prime] [CharP F p]
    (x : MilnorK.degree F 2) (hx : p • x = 0) : x = 0 := by
  sorry

end TauCetiRoadmap.SeveriBrauerVarietiesAndMerkurjevSuslin

module

public import Mathlib
public import TauCeti.Combinatorics.SimpleGraph.Cayley.ConnectionSet
public import TauCeti.RepresentationTheory.CharacterTable.Table
public import TauCeti.Analysis.Fourier.BooleanCube.Walsh

/-!
# Babai invariant groups

The accompanying README.md is the definitive roadmap. This file suggests
signatures for selected milestones and is not an exhaustive checklist.

The graph and character interfaces come from Mathlib and Tau Ceti. The final
test uses all ordered complements and retains all nonprincipal characters,
as in the formal verification note of https://zenodo.org/records/25377265.
-/

@[expose] public section
open scoped Classical
noncomputable section

namespace TauCetiRoadmap.BabaiInvariantGroups

variable {G H : Type*} [Group G] [Group H]

/-- Character sums in a given degree, with each distinct value counted once. -/
def degreeSums (S : Set G) [Fintype G] (d : ℕ) : Set ℂ :=
  {z | ∃ χ ∈ TauCeti.irreducibleCharacters ℂ G,
    χ 1 = (d : ℂ) ∧ ∑ g ∈ S.toFinset, χ g = z}

/-- No generation condition and no restriction on the graph isomorphism. -/
def IsBabaiInvariant (G : Type*) [Group G] [Fintype G] : Prop :=
  ∀ S T : Set G, 1 ∉ S → 1 ∉ T →
    (∀ g ∈ S, g⁻¹ ∈ S) → (∀ g ∈ T, g⁻¹ ∈ T) →
    Nonempty (SimpleGraph.mulCayley S ≃g SimpleGraph.mulCayley T) →
    ∀ d : ℕ, 0 < d → degreeSums S d = degreeSums T d

/-- Reading the regular action at the identity recovers the original labels. -/
theorem recover (S : Set G) (h1 : 1 ∉ S) (hi : ∀ g ∈ S, g⁻¹ ∈ S) :
    TauCeti.cayleySet G (SimpleGraph.mulCayley S) 1 = S := by
  ext g
  rw [SimpleGraph.mem_cayleySet_iff, smul_eq_mul, mul_one, SimpleGraph.mulCayley_adj]
  simp only [mul_one, inv_one, one_mul]
  exact ⟨fun h => h.2.elim (fun h' => by simpa using hi _ h') id,
    fun h => ⟨fun e => h1 (e ▸ h), Or.inr h⟩⟩

/-- An irreducible row of the given degree other than the constant one. -/
abbrev Row (G : Type*) [Group G] (d : ℕ) :=
  {χ : TauCeti.irreducibleCharacters ℂ G // χ.val 1 = (d : ℂ) ∧ χ.val ≠ fun _ => 1}

theorem finite_row (G : Type*) [Group G] [Fintype G] (d : ℕ) : Finite (Row G d) := by
  let : Invertible (Nat.card G : ℂ) := invertibleOfNonzero (Nat.cast_ne_zero.mpr Nat.card_pos.ne')
  unfold Row
  infer_instance

section Coefficients

variable {I J : Type*} [Fintype I]

/-- Coefficients in a product of linear forms modulo the relations eᵢ² = 1. -/
def coeff (A : J → I → ℂ) : List J → Finset I → ℂ
  | [], U => if U = ∅ then 1 else 0
  | j :: l, U => ∑ i, A j i * coeff A l (if i ∈ U then U.erase i else insert i U)

/-- Evaluation in the existing Walsh basis, after extending scalars to ℂ. -/
theorem eval_coeff (A : J → I → ℂ) (l : List J) (x : I → ZMod 2) :
    ∑ U : Finset I, coeff A l U * (TauCeti.walsh U x : ℂ) =
      (l.map fun j => ∑ i, A j i * (TauCeti.walsh {i} x : ℂ)).prod := by
  sorry

/-- Traverse each row once. The result is independent of the enumeration. -/
def Vanishes (A : J → I → ℂ) : Prop :=
  ∀ l : List J, l.Nodup → (∀ j, j ∈ l) →
    ∀ U : Finset I, U.card ≤ l.length → U.card % 2 = l.length % 2 → coeff A l U = 0

/-- Vanishing means that every point is a zero of at least one factor. -/
theorem vanishes_iff [Finite J] (A : J → I → ℂ) :
    Vanishes A ↔ ∀ x : I → ZMod 2, ∃ j, (∑ i, A j i * (TauCeti.walsh {i} x : ℂ)) = 0 := by
  sorry

end Coefficients

/-- Inverse-paired double coset, including the zero-contribution class L. -/
def pair (L : Subgroup H) (x : H) : Set H :=
  DoubleCoset.doubleCoset x L L ∪ DoubleCoset.doubleCoset x⁻¹ L L

/-- The nonidentity terms in one bin, read through one of the embeddings. -/
def total [Fintype G] (L : Subgroup H) (r : G →* H) (χ : G → ℂ)
    (t : Set.range (pair L)) : ℂ :=
  ∑ g : G, if g ≠ 1 ∧ pair L (r g) = t.val then χ g else 0

/-- Coefficient condition for all pairs of complements of a core-free subgroup. -/
def FactorCriterion (G : Type) [Group G] [Fintype G] : Prop :=
  ∀ (H : Type) [Group H] [Fintype H], Fintype.card H ≤ (Fintype.card G).factorial →
    ∀ L : Subgroup H, L.normalCore = ⊥ → L.index = Fintype.card G →
    ∀ r s : G →* H, Function.Injective r → Function.Injective s →
    r.range.IsComplement' L → s.range.IsComplement' L →
    ∀ (d : ℕ) (χ : Row G d), Vanishes (fun (ψ : Row G d) (t : Set.range (pair L)) =>
      total L r χ.val.val t - total L s ψ.val.val t)

/-- Theorem 7.1, with all ordered complements and all nonprincipal rows. -/
theorem isBabaiInvariant_iff_factorCriterion (G : Type) [Group G] [Fintype G] :
    IsBabaiInvariant G ↔ FactorCriterion G := by
  sorry

end TauCetiRoadmap.BabaiInvariantGroups

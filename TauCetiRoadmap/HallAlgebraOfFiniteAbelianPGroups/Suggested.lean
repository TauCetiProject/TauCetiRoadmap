import Mathlib
import TauCeti.Combinatorics.Young.VerticalStrip

/-!
# Hall algebra of finite abelian p-groups: suggested statements

**This file is not the roadmap.** The definitive document is `README.md`; these are suggested Lean
forms of its targets.

A class `A : FinAbPGroupClass` is a pair `⟨n, λ⟩` with `λ` a partition of `n`; for a prime `p` its
representative `A.toGroup p` is the product of the cyclic groups `ZMod (p ^ λᵢ)`. The Hall number
`hallCoeff p λ μ ν` counts the subgroups `H` of the representative of `λ` with `H` isomorphic to
the representative of `ν` and quotient isomorphic to the representative of `μ` (Macdonald's
`G^λ_{μν}(p)`). Conjugate partitions are read off Mathlib's Young diagrams:
`(YoungDiagram.ofPartition λ.2).colLen j` is `λ'_{j+1}`, and `rowLen 0` is the largest part.
-/

noncomputable section
open scoped BigOperators
open Finset

namespace TauCetiRoadmap.HallAlgebraOfFiniteAbelianPGroups

section CopiedFromArithmeticStatisticsPartIV

/-- 1.2 Partition classes of finite abelian p-groups, including the empty partition (copied
verbatim from ArithmeticStatisticsPartIV §3.3). -/
abbrev FinAbPGroupClass := Σ n, Nat.Partition n

/-- 1.2 The native finite cyclic factors of the partition representative (copied verbatim from
ArithmeticStatisticsPartIV §3.3). -/
abbrev FinAbPGroupClass.toGroup (p : ℕ) (A : FinAbPGroupClass) :=
  (i : Fin (A.2.parts.sort (· ≥ ·)).length) → ZMod (p ^ (A.2.parts.sort (· ≥ ·))[i])

end CopiedFromArithmeticStatisticsPartIV

/-- 1.1 The Hall number of a group `G` with respect to `A` and `B`: the number of subgroups `H` of
`G` with `G ⧸ H ≃+ A` and `H ≃+ B` (zero when there are infinitely many). -/
def hallNumber (G A B : Type*) [AddCommGroup G] [AddCommGroup A] [AddCommGroup B] : ℕ :=
  Nat.card {H : AddSubgroup G // Nonempty ((G ⧸ H) ≃+ A) ∧ Nonempty (H ≃+ B)}

/-- 1.2 Macdonald's `G^λ_{μν}(p)`: subgroups of type `ν` and cotype `μ` in the group of type `λ`. -/
def hallCoeff (p : ℕ) (lam mu nu : FinAbPGroupClass) : ℕ :=
  hallNumber (lam.toGroup p) (mu.toGroup p) (nu.toGroup p)

/-- 2.2 Macdonald's `n(λ) = ∑ᵢ (i - 1) λᵢ`, with the parts in decreasing order. -/
def partitionN (A : FinAbPGroupClass) : ℕ :=
  ((A.2.parts.sort (· ≥ ·)).mapIdx fun i a => i * a).sum

/-- 2.2 The class of the elementary abelian group of rank `r`, type `(1^r)`. -/
def columnClass (r : ℕ) : FinAbPGroupClass := ⟨r, TauCeti.Nat.Partition.ones r⟩

/-- 3.1 The class of the trivial group. -/
def unitClass : FinAbPGroupClass := ⟨0, Nat.Partition.indiscrete 0⟩

/-- 1.1 The Hall number is symmetric in the quotient and the subgroup: for a finite abelian group
`G`, as many subgroups `H` have `G ⧸ H ≃+ A` and `H ≃+ B` as have `G ⧸ H ≃+ B` and `H ≃+ A`. -/
theorem hallNumber_comm (G A B : Type*) [AddCommGroup G] [AddCommGroup A] [AddCommGroup B]
    [Finite G] : hallNumber G A B = hallNumber G B A := by
  sorry

/-- 1.2 Associativity of the Hall numbers. -/
theorem hallCoeff_assoc {p : ℕ} (hp : p.Prime) (lam mu nu rho : FinAbPGroupClass) :
    ∑ β : Nat.Partition (mu.1 + nu.1),
        hallCoeff p ⟨_, β⟩ mu nu * hallCoeff p lam ⟨_, β⟩ rho =
      ∑ γ : Nat.Partition (nu.1 + rho.1),
        hallCoeff p lam mu ⟨_, γ⟩ * hallCoeff p ⟨_, γ⟩ nu rho := by
  sorry

/-- 2.1 The number of subgroups of type `ν` in the group of type `λ`, for `ν ⊆ λ`. -/
theorem card_addSubgroup_of_type {p : ℕ} (hp : p.Prime) (lam nu : FinAbPGroupClass)
    (hsub : YoungDiagram.ofPartition nu.2 ≤ YoungDiagram.ofPartition lam.2) :
    (Nat.card {H : AddSubgroup (lam.toGroup p) // Nonempty (H ≃+ nu.toGroup p)} : ℚ) =
      ∏ j ∈ range ((YoungDiagram.ofPartition lam.2).rowLen 0),
        (p : ℚ) ^ (((YoungDiagram.ofPartition lam.2).colLen j -
            (YoungDiagram.ofPartition nu.2).colLen j) *
            (YoungDiagram.ofPartition nu.2).colLen (j + 1)) *
          ((∏ i ∈ range ((YoungDiagram.ofPartition nu.2).colLen j -
                (YoungDiagram.ofPartition nu.2).colLen (j + 1)),
              ((p : ℚ) ^ ((YoungDiagram.ofPartition lam.2).colLen j -
                (YoungDiagram.ofPartition nu.2).colLen (j + 1) - i) - 1)) /
            ∏ i ∈ range ((YoungDiagram.ofPartition nu.2).colLen j -
                (YoungDiagram.ofPartition nu.2).colLen (j + 1)),
              ((p : ℚ) ^ (i + 1) - 1)) := by
  sorry

/-- 2.2 Hall numbers with an elementary abelian subgroup: `G^λ_{μ(1^m)}(p)` vanishes unless
`λ / μ` is a vertical strip of `m` cells, and is then a power of `p` times a product of Gaussian
binomial coefficients at `p⁻¹`. -/
theorem hallCoeff_columnClass {p : ℕ} (hp : p.Prime) (lam mu : FinAbPGroupClass) (m : ℕ) :
    ((¬ ((YoungDiagram.ofPartition lam.2).IsVerticalStrip (YoungDiagram.ofPartition mu.2) ∧
          lam.1 = mu.1 + m)) → hallCoeff p lam mu (columnClass m) = 0) ∧
      ((YoungDiagram.ofPartition lam.2).IsVerticalStrip (YoungDiagram.ofPartition mu.2) →
        lam.1 = mu.1 + m →
        (hallCoeff p lam mu (columnClass m) : ℚ) =
          (p : ℚ) ^ ((partitionN lam : ℤ) - partitionN mu - (m * (m - 1) / 2 : ℕ)) *
            ∏ j ∈ range ((YoungDiagram.ofPartition lam.2).rowLen 0),
              ((∏ i ∈ range ((YoungDiagram.ofPartition lam.2).colLen j -
                    (YoungDiagram.ofPartition mu.2).colLen j),
                  ((p : ℚ)⁻¹ ^ ((YoungDiagram.ofPartition lam.2).colLen j -
                    (YoungDiagram.ofPartition lam.2).colLen (j + 1) - i) - 1)) /
                ∏ i ∈ range ((YoungDiagram.ofPartition lam.2).colLen j -
                    (YoungDiagram.ofPartition mu.2).colLen j),
                  ((p : ℚ)⁻¹ ^ (i + 1) - 1))) := by
  sorry

/-- 3.1 The Hall product on finitely supported integer functions of classes:
`u_μ u_ν = ∑_λ G^λ_{μν}(p) u_λ`. -/
def hallMul (p : ℕ) (f g : FinAbPGroupClass →₀ ℤ) : FinAbPGroupClass →₀ ℤ :=
  f.sum fun mu a => g.sum fun nu b =>
    ∑ β : Nat.Partition (mu.1 + nu.1), Finsupp.single ⟨_, β⟩ (a * b * hallCoeff p ⟨_, β⟩ mu nu)

/-- 3.1 The product `u_{(1^{λ'_1})} u_{(1^{λ'_2})} ⋯` of the elementary classes along the columns
of `λ`, multiplied from the left in increasing column order. -/
def elementaryProduct (p : ℕ) (A : FinAbPGroupClass) : FinAbPGroupClass →₀ ℤ :=
  ((List.range ((YoungDiagram.ofPartition A.2).rowLen 0)).map fun j =>
      Finsupp.single (columnClass ((YoungDiagram.ofPartition A.2).colLen j)) (1 : ℤ)).foldl
    (hallMul p) (Finsupp.single unitClass 1)

/-- 3.2 The monomial `∏ X_r^{s_r}` sent to the ordered Hall product of the `u_{(1^{r+1})}`. -/
def monomialProduct (p : ℕ) (s : ℕ →₀ ℕ) : FinAbPGroupClass →₀ ℤ :=
  ((s.toMultiset.sort (· ≤ ·)).map fun r => Finsupp.single (columnClass (r + 1)) (1 : ℤ)).foldl
    (hallMul p) (Finsupp.single unitClass 1)

/-- 3.2 Steinitz's map from the integer polynomial ring in `X_0, X_1, …` to the Hall algebra,
`X_r ↦ u_{(1^{r+1})}`, extended additively over monomials. -/
def steinitzMap (p : ℕ) (f : MvPolynomial ℕ ℤ) : FinAbPGroupClass →₀ ℤ :=
  ∑ s ∈ f.support, f.coeff s • monomialProduct p s

/-- 3.1 Unitriangularity: the product along the columns of `λ` is `u_λ` plus classes of the same
order dominated by `λ`. -/
theorem elementaryProduct_unitriangular {p : ℕ} (hp : p.Prime) (A : FinAbPGroupClass) :
    elementaryProduct p A A = 1 ∧
      ∀ B : FinAbPGroupClass, elementaryProduct p A B ≠ 0 →
        ∃ h : B.1 = A.1, A.2.Dominates (h ▸ B.2) := by
  sorry

/-- 3.2 Steinitz–Hall: the Hall algebra is the integer polynomial ring on the classes
`u_{(1^r)}`, `r ≥ 1`. -/
theorem steinitzMap_bijective_mul {p : ℕ} (hp : p.Prime) :
    Function.Bijective (steinitzMap p) ∧
      ∀ f g : MvPolynomial ℕ ℤ,
        steinitzMap p (f * g) = hallMul p (steinitzMap p f) (steinitzMap p g) := by
  sorry

/-- 4.1 Existence and uniqueness of the Hall polynomial: one integer polynomial gives
`G^λ_{μν}(p)` at every prime `p`. -/
theorem existsUnique_hallPolynomial (lam mu nu : FinAbPGroupClass) :
    ∃! g : Polynomial ℤ, ∀ p : ℕ, p.Prime → (hallCoeff p lam mu nu : ℤ) = g.eval (p : ℤ) := by
  sorry

end TauCetiRoadmap.HallAlgebraOfFiniteAbelianPGroups

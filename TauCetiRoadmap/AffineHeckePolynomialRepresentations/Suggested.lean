import Mathlib

/-! Bernstein generator data and actual Demazure–Lusztig polynomial operators.
The universal algebra and PBW basis are consumed from SR.1.5; there is
no assumed opaque affine-Hecke carrier here. `sorry` is an unproved goal. -/
universe u
namespace TauCetiRoadmap.AffineHeckePolynomialRepresentations
noncomputable section

structure GeneratorData (k A : Type u) [Field k] [Ring A] [Algebra k A]
    (t : kˣ) (n : ℕ) where
  X : Fin (n + 1) → Aˣ
  T : Fin n → Aˣ
  x_comm : ∀ i j, X i * X j = X j * X i
  quadratic : ∀ i, (T i : A) * (T i : A) =
    algebraMap k A ((t : k) - 1) * (T i : A) + algebraMap k A (t : k)
  braid : ∀ i j, i.val + 1 = j.val → T i * T j * T i = T j * T i * T j
  distant : ∀ i j, i.val + 1 < j.val → T i * T j = T j * T i
  cross : ∀ i, (T i : A) * (X i.castSucc : A) * (T i : A) =
    algebraMap k A (t : k) * (X i.succ : A)
  cross_distant : ∀ i j, j ≠ i.castSucc → j ≠ i.succ →
    (T i : A) * (X j : A) = (X j : A) * (T i : A)

variable {k : Type u} [Field k] {n : ℕ}
abbrev Poly (k : Type u) [Field k] (n : ℕ) := MvPolynomial (Fin (n + 1)) k
abbrev Rat (k : Type u) [Field k] (n : ℕ) := FractionRing (Poly k n)
def x (i : Fin (n + 1)) : Rat k n :=
  algebraMap (Poly k n) (Rat k n) (MvPolynomial.X i)
def demazure (t : k) (i : Fin n) (f : Poly k n) : Rat k n :=
  let swap := Equiv.swap i.castSucc i.succ
  let sf := MvPolynomial.rename swap f
  algebraMap k (Rat k n) t * algebraMap (Poly k n) (Rat k n) f +
    (algebraMap k (Rat k n) t * x i.castSucc - x i.succ) /
      (x i.castSucc - x i.succ) *
      (algebraMap (Poly k n) (Rat k n) sf - algebraMap (Poly k n) (Rat k n) f)

/-- The divided difference has a polynomial value even on nonsymmetric f. -/
theorem demazure_preserves (t : k) (i : Fin n) (f : Poly k n) :
    ∃ g : Poly k n,
      algebraMap (Poly k n) (Rat k n) g = demazure t i f := by
  sorry

/-- The quadratic relation in the (t,-1) normalization, stated using polynomial lifts. -/
theorem demazure_quadratic (t : k) (i : Fin n) (f g : Poly k n)
    (hg : algebraMap (Poly k n) (Rat k n) g = demazure t i f) :
    demazure t i g = algebraMap k (Rat k n) (t - 1) * demazure t i f +
      algebraMap k (Rat k n) t * algebraMap (Poly k n) (Rat k n) f := by
  sorry

/-- Explicit finite-generator adapter; the finite supplier uses eigenvalues v,-v⁻¹. -/
theorem rescale_quadratic {A : Type u} [Ring A] [Algebra k A]
    (v : kˣ) (U : A)
    (h : U * U = algebraMap k A ((v : k) - ↑(v⁻¹)) * U + 1) :
    let T := algebraMap k A (v : k) * U
    T * T = algebraMap k A ((v : k)^2 - 1) * T + algebraMap k A ((v : k)^2) := by
  sorry
end
end TauCetiRoadmap.AffineHeckePolynomialRepresentations

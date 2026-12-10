import Mathlib

/-! The README is the roadmap; this file defines its polynomial operators and
states preservation, quadratic, cross and braid relations on native carriers.
The affine algebra, faithfulness as a representation of that algebra, its centre,
principal series and localized intertwiners need the SR.1.5 affine quotient,
which is not implemented at these pins. The native polynomial model is over
a field. Extend it to the existing Laurent ring by localization at the symmetric
product of all coordinates, which commutes with the operators (README §1.3).
The action extension and universal integral specialization are pending targets.
`sorry` goals are specifications. -/
universe u
namespace TauCetiRoadmap.AffineHeckePolynomialRepresentations
noncomputable section

variable {k : Type u} [Field k] {n : ℕ}
/-- Polynomials in N=n+1 coordinates over the coefficient field. -/
abbrev PolynomialSpace (k : Type u) [Field k] (n : ℕ) := MvPolynomial (Fin (n + 1)) k
/-- Fraction field of the native multivariate polynomial ring. -/
abbrev RatFun (k : Type u) [Field k] (n : ℕ) := FractionRing (PolynomialSpace k n)
/-- Coordinate viewed in the fraction field. -/
def coordinate (i : Fin (n + 1)) : RatFun k n :=
  algebraMap (PolynomialSpace k n) (RatFun k n) (MvPolynomial.X i)
/-- Demazure–Lusztig operator with X_i=theta_(-e_i) and eigenvalues t,-1. -/
def demazure (t : k) (i : Fin n) (f : PolynomialSpace k n) : RatFun k n :=
  let swap := Equiv.swap i.castSucc i.succ
  let sf := MvPolynomial.rename swap f
  algebraMap k (RatFun k n) t * algebraMap (PolynomialSpace k n) (RatFun k n) f +
    (algebraMap k (RatFun k n) t * coordinate i.castSucc - coordinate i.succ) /
      (coordinate i.castSucc - coordinate i.succ) *
      (algebraMap (PolynomialSpace k n) (RatFun k n) sf -
        algebraMap (PolynomialSpace k n) (RatFun k n) f)

/-- The divided difference has a polynomial value even on nonsymmetric f. -/
theorem demazure_preserves (t : k) (i : Fin n) (f : PolynomialSpace k n) :
    ∃ g : PolynomialSpace k n,
      algebraMap (PolynomialSpace k n) (RatFun k n) g = demazure t i f := by
  sorry

/-- The quadratic relation in the (t,-1) normalization, stated using polynomial lifts. -/
theorem demazure_quadratic (t : k) (i : Fin n) (f g : PolynomialSpace k n)
    (hg : algebraMap (PolynomialSpace k n) (RatFun k n) g = demazure t i f) :
    demazure t i g = algebraMap k (RatFun k n) (t - 1) * demazure t i f +
      algebraMap k (RatFun k n) t * algebraMap (PolynomialSpace k n) (RatFun k n) f := by
  sorry

/-- The cross relation T_i X_i T_i = t X_(i+1), using polynomial lifts. -/
theorem demazure_cross (t : k) (i : Fin n) (f g h : PolynomialSpace k n)
    (hg : algebraMap (PolynomialSpace k n) (RatFun k n) g = demazure t i f)
    (hh : algebraMap (PolynomialSpace k n) (RatFun k n) h =
      demazure t i (MvPolynomial.X i.castSucc * g)) :
    h = MvPolynomial.C t * MvPolynomial.X i.succ * f := by
  sorry

/-- Adjacent Demazure–Lusztig operators satisfy the braid relation. -/
theorem demazure_braid (t : k) (i j : Fin n) (hij : i.val + 1 = j.val)
    (f a b c a' b' c' : PolynomialSpace k n)
    (ha : algebraMap (PolynomialSpace k n) (RatFun k n) a = demazure t i f)
    (hb : algebraMap (PolynomialSpace k n) (RatFun k n) b = demazure t j a)
    (hc : algebraMap (PolynomialSpace k n) (RatFun k n) c = demazure t i b)
    (ha' : algebraMap (PolynomialSpace k n) (RatFun k n) a' = demazure t j f)
    (hb' : algebraMap (PolynomialSpace k n) (RatFun k n) b' = demazure t i a')
    (hc' : algebraMap (PolynomialSpace k n) (RatFun k n) c' = demazure t j b') :
    c = c' := by
  sorry

/-- Scalar sanity check for T=vU; not a theorem on the finite Hecke carrier. -/
theorem rescale_quadratic {A : Type u} [Ring A] [Algebra k A]
    (v : kˣ) (U : A)
    (h : U * U = algebraMap k A ((v : k) - ↑(v⁻¹)) * U + 1) :
    let T := algebraMap k A (v : k) * U
    T * T = algebraMap k A ((v : k)^2 - 1) * T + algebraMap k A ((v : k)^2) := by
  sorry
end
end TauCetiRoadmap.AffineHeckePolynomialRepresentations

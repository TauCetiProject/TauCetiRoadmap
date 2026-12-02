import Mathlib

/-!
# Descent by 1 − ζ on cyclic covers: suggested signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the affine ring, the automorphism ζ, `1 − ζ` on ideal classes and the descent theorem
on native Mathlib carriers. The Jacobian comparison of §0.2 and the Selmer statements of Layer 3
use JacobianChallenge and SelmerIwasawaCohomology objects and are stated in the README only.
-/

namespace TauCetiRoadmap.CyclicCoverDescent

/-- The affine ring `K[x][y]/(y^p − f(x))`. -/
abbrev CoordRing (K : Type*) [Field K] (p : ℕ) (f : Polynomial K) : Type _ :=
  AdjoinRoot (Polynomial.X ^ p - Polynomial.C f : Polynomial (Polynomial K))

variable (K : Type*) [Field K] [CharZero K] (p : ℕ) [hp : Fact p.Prime] (f : Polynomial K)
  [hf : Fact f.Separable] [hd : Fact (¬ p ∣ f.natDegree)]

/-- The affine ring is a Dedekind domain (README §0.1). -/
instance isDedekindDomain_coordRing : IsDedekindDomain (CoordRing K p f) := by
  sorry

instance : Module.Finite (Polynomial K) (CoordRing K p f) :=
  (AdjoinRoot.powerBasis' (Polynomial.monic_X_pow_sub_C f hp.out.ne_zero)).finite

instance : Module.Free (Polynomial K) (CoordRing K p f) :=
  .of_basis (AdjoinRoot.powerBasis' (Polynomial.monic_X_pow_sub_C f hp.out.ne_zero)).basis

/-- The automorphism `y ↦ ζ y` over `K[x]`. -/
noncomputable def zetaHom (ζ : K) (hζ : ζ ^ p = 1) :
    CoordRing K p f →ₐ[Polynomial K] CoordRing K p f :=
  AdjoinRoot.liftAlgHom _ (Algebra.ofId _ _)
    (algebraMap K (CoordRing K p f) ζ * AdjoinRoot.root _) (by sorry)

/-- `1 − ζ` on ideal classes, written additively. -/
noncomputable def oneSubZeta (ζ : K) (hζ : IsPrimitiveRoot ζ p) :
    Additive (ClassGroup (CoordRing K p f)) →+ Additive (ClassGroup (CoordRing K p f)) :=
  AddMonoidHom.id _ -
    (ClassGroup.mulEquiv (AlgEquiv.ofBijective (zetaHom K p f ζ hζ.pow_eq_one)
      (by sorry)).toRingEquiv).toAdditive.toAddMonoidHom

/-- The descent theorem (README §2.2): the `(x − T)` map, determined by its values on ideals
coprime to `y`, has kernel exactly `(1 − ζ)` of the class group. `p` is odd: for `p = 2` the norm
of `y − c` is `c² − f`, whose image `−c²` in `AdjoinRoot f` need not be a square. -/
theorem descent_injective (hp2 : p ≠ 2) (hmon : f.Monic) (ζ : K) (hζ : IsPrimitiveRoot ζ p) :
    ∃ F : Additive (ClassGroup (CoordRing K p f)) →+
        Additive ((AdjoinRoot f)ˣ ⧸ (powMonoidHom p : (AdjoinRoot f)ˣ →* (AdjoinRoot f)ˣ).range),
      (∀ (𝔞 : Ideal (CoordRing K p f)) (h𝔞 : 𝔞 ∈ nonZeroDivisors (Ideal (CoordRing K p f)))
          (g : Polynomial K) (u : (AdjoinRoot f)ˣ), g.Monic →
          Ideal.relNorm (Polynomial K) 𝔞 = Ideal.span {g} → (u : AdjoinRoot f) = AdjoinRoot.mk f g →
          F (Additive.ofMul (ClassGroup.mk0 ⟨𝔞, h𝔞⟩)) = Additive.ofMul (QuotientGroup.mk u)) ∧
      F.ker = (oneSubZeta K p f ζ hζ).range := by
  sorry

end TauCetiRoadmap.CyclicCoverDescent

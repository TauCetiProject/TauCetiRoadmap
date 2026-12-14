import Mathlib

/-!
# Descent by 1 − ζ on cyclic covers: suggested signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the affine ring, the automorphism ζ, `1 − ζ` on ideal classes and the descent theorem
on native Mathlib carriers. The Jacobian comparison of §0.2 and the Selmer statements of Layer 3
use JacobianChallenge and SelmerIwasawaCohomology objects and are stated in the README only.

Every declaration carries its own hypotheses. The Dedekind property of §0.1 is a theorem, and the
descent theorem takes it as an instance argument, so no instance or definition here rests on an
admitted proof.
-/

namespace TauCetiRoadmap.CyclicCoverDescent

/-- The affine ring `K[x][y]/(y^p − f(x))`. -/
abbrev CoordRing (K : Type*) [Field K] (p : ℕ) (f : Polynomial K) : Type _ :=
  AdjoinRoot (Polynomial.X ^ p - Polynomial.C f : Polynomial (Polynomial K))

/-- The affine ring is a Dedekind domain (README §0.1). The hypotheses are needed: for `p = 0`,
`f = 1` the ring is `K[x][y]`, and for `p = 2`, `f = x²` it is not a domain. -/
theorem isDedekindDomain_coordRing (K : Type*) [Field K] [CharZero K] (p : ℕ) [Fact p.Prime]
    (f : Polynomial K) (hf : f.Separable) (hd : ¬ p ∣ f.natDegree) :
    IsDedekindDomain (CoordRing K p f) := by
  sorry

instance (K : Type*) [Field K] (p : ℕ) [hp : Fact p.Prime] (f : Polynomial K) :
    Module.Finite (Polynomial K) (CoordRing K p f) :=
  (AdjoinRoot.powerBasis' (Polynomial.monic_X_pow_sub_C f hp.out.ne_zero)).finite

instance (K : Type*) [Field K] (p : ℕ) [hp : Fact p.Prime] (f : Polynomial K) :
    Module.Free (Polynomial K) (CoordRing K p f) :=
  .of_basis (AdjoinRoot.powerBasis' (Polynomial.monic_X_pow_sub_C f hp.out.ne_zero)).basis

/-- The automorphism `y ↦ ζ y` over `K[x]` exists (README, Conventions). It is unique, since `y`
generates the affine ring over `K[x]`; its inverse is `y ↦ ζ^(p−1) y`. -/
theorem exists_zetaAlgEquiv (K : Type*) [Field K] (p : ℕ) [Fact p.Prime] (f : Polynomial K)
    (ζ : K) (hζ : IsPrimitiveRoot ζ p) :
    ∃ σ : CoordRing K p f ≃ₐ[Polynomial K] CoordRing K p f,
      σ (AdjoinRoot.root _ : CoordRing K p f) =
        algebraMap K (CoordRing K p f) ζ * AdjoinRoot.root _ := by
  sorry

/-- The descent theorem (README §2.2). `σ` is the automorphism `y ↦ ζ y` of
`exists_zetaAlgEquiv`, acting on ideal classes by pushing ideals forward. The `(x − T)` map `F`,
determined by its values on ideals coprime to `y`, has kernel exactly `(1 − σ)` of the class
group. `p` is odd: for `p = 2` the norm of `y − c` with `2·deg c < deg f` has monic generator
`f − c²`, whose image `−c²` in `AdjoinRoot f` need not be a square. -/
theorem descent_injective (K : Type*) [Field K] [CharZero K] (p : ℕ) [Fact p.Prime]
    (f : Polynomial K) (hf : f.Separable) (hd : ¬ p ∣ f.natDegree) (hp2 : p ≠ 2) (hmon : f.Monic)
    [IsDedekindDomain (CoordRing K p f)] (ζ : K) (hζ : IsPrimitiveRoot ζ p)
    (σ : CoordRing K p f ≃ₐ[Polynomial K] CoordRing K p f)
    (hσ : σ (AdjoinRoot.root _ : CoordRing K p f) =
      algebraMap K (CoordRing K p f) ζ * AdjoinRoot.root _) :
    ∃ F : Additive (ClassGroup (CoordRing K p f)) →+
        Additive ((AdjoinRoot f)ˣ ⧸ (powMonoidHom p : (AdjoinRoot f)ˣ →* (AdjoinRoot f)ˣ).range),
      (∀ (𝔞 : Ideal (CoordRing K p f)) (h𝔞 : 𝔞 ∈ nonZeroDivisors (Ideal (CoordRing K p f)))
          (g : Polynomial K) (u : (AdjoinRoot f)ˣ), g.Monic →
          Ideal.relNorm (Polynomial K) 𝔞 = Ideal.span {g} → (u : AdjoinRoot f) = AdjoinRoot.mk f g →
          F (Additive.ofMul (ClassGroup.mk0 ⟨𝔞, h𝔞⟩)) = Additive.ofMul (QuotientGroup.mk u)) ∧
      F.ker = (AddMonoidHom.id (Additive (ClassGroup (CoordRing K p f))) -
        (ClassGroup.mulEquiv σ.toRingEquiv).toAdditive.toAddMonoidHom).range := by
  sorry

end TauCetiRoadmap.CyclicCoverDescent

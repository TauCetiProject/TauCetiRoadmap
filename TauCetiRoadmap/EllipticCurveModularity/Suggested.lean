import Mathlib
import TauCeti.NumberTheory.ModularForms.Newforms.Newform
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.Point.Galois.Basic
import TauCeti.AlgebraicGeometry.EllipticCurve.Affine.Point.Galois.Representation
import TauCeti.RepresentationTheory.Irreducible.Absolute
import TauCeti.AlgebraicGeometry.EllipticCurve.TateModule.Galois
import TauCeti.AlgebraicGeometry.AbelianVariety.End.Basic

/-!
# Modularity of elliptic curves over ℚ: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti APIs.

The statements cover rational endomorphisms
and the rational 3-, 5- and 15-isogeny classifications
(R29.1), rationality of attached newforms (R29.3), every local factor and Dirichlet
coefficient (R29.4), the j-invariants of curves with a rational pair of lines at one of the
primes 3 and 5 and a rational subgroup at the other, and the seven j-invariants of curves whose
3-torsion and 5-torsion both fail to be absolutely irreducible over the corresponding
cyclotomic fields (R29.7), and unconditional modularity, absolute irreducibility of the
rational Tate representation, number-field coefficient summability and the completed functional
equation (R29.6). The conditional analytic comparison takes an attached form directly.
All elliptic statements include curves with geometric complex multiplication.
The small-isogeny conclusions use native j-invariants and geometric point subgroups;
they require no modular-curve carrier in their statements.

At Mathlib `1b1ccf4` and Tau Ceti `2fd255d`, the Artin conductor of a two-dimensional
ℓ-adic or residual Galois representation and the residual
attachment API are absent; Tau Ceti has Artin conductor exponents only for characters of
finite Galois extensions of local fields. Its `WeierstrassCurve.algorithmicConductor`,
computed by Tate's algorithm, is not identified there with the conductor `N_E` of the
README. Thus the exact-conductor refinements and R29.2's residual attachment cannot be
stated here. Modularity and
completion use a positive newform level; R29.4 specifies its identification with the
conductor.

The rational modular curves X₀(N), their Jacobians, modular quotient abelian varieties
and quotient Tate realizations are also absent. Consequently the newform Tate
comparison, the isogeny and parametrisation theorems of R29.5, and R29.6's exhaustive
Jacobian decomposition and geometric converse have no signatures here. Their full
statements, including arbitrary positive geometric levels, remain in the README.
-/

noncomputable section

open Polynomial
open scoped Classical

namespace TauCetiRoadmap.EllipticCurveModularity

open HeckeRing.GL2 (Newform)

/-- The absolute Galois group, as automorphisms acting on native geometric points. -/
abbrev GQ : Type := AlgebraicClosure ℚ ≃ₐ[ℚ] AlgebraicClosure ℚ

/-- The integer Dirichlet coefficient of the elliptic L-function. -/
def lCoeff (E : WeierstrassCurve ℚ) (n : ℕ) : ℤ := E.LFunction n

/-- A finite cyclic subgroup of geometric points of order p, stable under Galois. -/
def HasRationalCyclicSubgroup (E : WeierstrassCurve ℚ) [E.IsElliptic] (p : ℕ) : Prop :=
  ∃ C : AddSubgroup (E.baseChange (AlgebraicClosure ℚ)).toAffine.Point,
    IsAddCyclic C ∧ Finite C ∧ Nat.card C = p ∧
      ∀ σ : GQ, C.map
        ((Multiplicative.toAdd (E.pointGaloisAction σ)).toAddMonoidHom) = C

/-- Fourier coefficients at infinity, with q = exp(2πiz). -/
def coeff {N : ℕ} [NeZero N] {k : ℤ} (F : Newform N k) (n : ℕ) : ℂ :=
  (UpperHalfPlane.qExpansion 1 F.toCuspForm).coeff n

/-- Attachment at any positive level: trivial character and agreement at almost all primes. -/
def IsNewformOf (E : WeierstrassCurve ℚ) {M : ℕ} [NeZero M] (F : Newform M 2) : Prop :=
  F.χ = 1 ∧ ∀ᶠ ℓ : ℕ in Filter.cofinite, ℓ.Prime → coeff F ℓ = (lCoeff E ℓ : ℂ)

/-! ## Layer R29.1: rational endomorphisms and rational isogenies -/

/-- Every endomorphism over ℚ of a dimension-one abelian variety is integer multiplication:
the canonical ring map `n ↦ [n]` from ℤ is bijective.
The ring statement includes elliptic curves with geometric complex multiplication. -/
theorem rationalEndomorphisms_eq_int
    (A : TauCeti.AlgebraicGeometry.AbelianVariety ℚ) (hA : A.dim = 1) :
    Function.Bijective (Int.castRingHom (TauCeti.AlgebraicGeometry.AbelianVariety.End A)) :=
  sorry

/-- A rational cyclic 3-isogeny gives a noncuspidal rational Hauptmodul parameter.
Barrios, Theorem 2.3 and Table 1, arXiv:2208.05603v1. -/
theorem three_isogeny_j (E : WeierstrassCurve ℚ) [E.IsElliptic]
    (h3 : HasRationalCyclicSubgroup E 3) :
    ∃ u : ℚ, u ≠ 0 ∧ E.j * u = (u + 27) * (u + 3) ^ 3 := sorry

/-- A rational cyclic 5-isogeny gives a noncuspidal rational Hauptmodul parameter.
Barrios, Theorem 2.3 and Table 1, arXiv:2208.05603v1. -/
theorem five_isogeny_j (E : WeierstrassCurve ℚ) [E.IsElliptic]
    (h5 : HasRationalCyclicSubgroup E 5) :
    ∃ v : ℚ, v ≠ 0 ∧ E.j * v = (v ^ 2 + 10 * v + 5) ^ 3 := sorry

/-- The four j-invariants of elliptic curves over ℚ with rational cyclic 15-isogenies.
The coprime stable kernels of orders 3 and 5 generate the cyclic kernel of order 15. -/
theorem fifteen_isogeny_j (E : WeierstrassCurve ℚ) [E.IsElliptic]
    (h3 : HasRationalCyclicSubgroup E 3) (h5 : HasRationalCyclicSubgroup E 5) :
    E.j ∈ ({-25 / 2, -349938025 / 8, -121945 / 32, 46969655 / 32768} : Finset ℚ) := sorry

/-! ## Layer R29.7: rational pairs of lines at three and five -/

/-- Two distinct subgroups of order `p` of the geometric points, each Galois automorphism
either fixing both or exchanging them. For `p` prime they are two lines of the `p`-torsion;
neither is required to be stable by itself. -/
def HasRationalSubgroupPair (E : WeierstrassCurve ℚ) [E.IsElliptic] (p : ℕ) : Prop :=
  ∃ L₁ L₂ : AddSubgroup (E.baseChange (AlgebraicClosure ℚ)).toAffine.Point,
    Nat.card L₁ = p ∧ Nat.card L₂ = p ∧ L₁ ≠ L₂ ∧
      ∀ σ : GQ,
        (L₁.map ((Multiplicative.toAdd (E.pointGaloisAction σ)).toAddMonoidHom) = L₁ ∧
          L₂.map ((Multiplicative.toAdd (E.pointGaloisAction σ)).toAddMonoidHom) = L₂) ∨
        (L₁.map ((Multiplicative.toAdd (E.pointGaloisAction σ)).toAddMonoidHom) = L₂ ∧
          L₂.map ((Multiplicative.toAdd (E.pointGaloisAction σ)).toAddMonoidHom) = L₁)

/-- A rational pair of lines at 3 gives a noncuspidal rational parameter on the curve of the
normalizer of a split Cartan subgroup. Zywina, arXiv:1508.07660, Theorem 1.2, the function `J₂`,
for curves without complex multiplication; for the others, the moduli interpretation of that
curve (ModularCurvesPartII §9.7). -/
theorem three_pair_j (E : WeierstrassCurve ℚ) [E.IsElliptic]
    (h3 : HasRationalSubgroupPair E 3) :
    ∃ t : ℚ, t ≠ 0 ∧ E.j * t ^ 3 = 27 * (t + 1) ^ 3 * (t - 3) ^ 3 := sorry

/-- The two j-invariants of elliptic curves over ℚ with a rational subgroup of order 5 and a
rational pair of lines at 3: `11³/2³` and `−29³·41³/2¹⁵`. These are the noncuspidal rational
points of `X₀(45)/w₉`. -/
theorem five_isogeny_three_pair_j (E : WeierstrassCurve ℚ) [E.IsElliptic]
    (h5 : HasRationalCyclicSubgroup E 5) (h3 : HasRationalSubgroupPair E 3) :
    E.j ∈ ({1331 / 8, -1680914269 / 32768} : Finset ℚ) := sorry

/-- An elliptic curve over ℚ with a rational subgroup of order 3 and a rational pair of lines
at 5 has j-invariant 0: the only noncuspidal rational point of `X₀(75)/w₂₅`. -/
theorem three_isogeny_five_pair_j (E : WeierstrassCurve ℚ) [E.IsElliptic]
    (h3 : HasRationalCyclicSubgroup E 3) (h5 : HasRationalSubgroupPair E 5) :
    E.j = 0 := sorry

/-- The absolute Galois group of `ℚ(ζ_p)`: the automorphisms of `ℚ̄` fixing the `p`-th roots
of unity. -/
def cyclotomicSubgroup (p : ℕ) : Subgroup GQ :=
  (IntermediateField.adjoin ℚ {x : AlgebraicClosure ℚ | x ^ p = 1}).fixingSubgroup

/-- 5 is prime, so that `ZMod 5` is a field and the mod 5 representation can be asked to be
absolutely irreducible. -/
instance fact_prime_five : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩

/-- The seven exceptional j-invariants: if `E[3]` is not absolutely irreducible as a
representation of the absolute Galois group of `ℚ(ζ₃)`, and `E[5]` is not absolutely irreducible
as a representation of that of `ℚ(ζ₅)`, then `j_E` is `0`, `11³/2³`, `−29³·41³/2¹⁵`, or one of
the four j-invariants of curves with a rational cyclic 15-isogeny. Absolute irreducibility is
Burnside's criterion: the image spans every endomorphism. Conrad–Diamond–Taylor, Lemma 7.2.3 and
its proof, which name one j-invariant of each isogeny class. -/
theorem seven_exceptional_j (E : WeierstrassCurve ℚ) [E.IsElliptic]
    (h3 : ¬ Representation.IsAbsolutelyIrreducible
      ((E.torsionGaloisRepresentation (AlgebraicClosure ℚ) 3).comp
        (cyclotomicSubgroup 3).subtype))
    (h5 : ¬ Representation.IsAbsolutelyIrreducible
      ((E.torsionGaloisRepresentation (AlgebraicClosure ℚ) 5).comp
        (cyclotomicSubgroup 5).subtype)) :
    E.j ∈ ({0, 1331 / 8, -1680914269 / 32768, -25 / 2, -349938025 / 8, -121945 / 32,
      46969655 / 32768} : Finset ℚ) := sorry

/-! ## Layer R29.3: rationality of attached newforms -/

/-- `EllipticCurveModularity:R29.3/rational-coefficient-field`: every coefficient of a newform attached to `E` is
a rational integer. -/
theorem IsNewformOf.coeff_int (E : WeierstrassCurve ℚ) [E.IsElliptic] {M : ℕ} [NeZero M] {F : Newform M 2} (h : IsNewformOf E F) (n : ℕ) :
    ∃ m : ℤ, coeff F n = m := sorry

/-! ## Layer R29.4: every local factor and coefficient -/

/-- `EllipticCurveModularity:R29.4/bad-euler-factors`: every local factor of `E`, in Mathlib's convention, is the
Euler factor of a newform `F` attached to `E`. -/
theorem IsNewformOf.localPolynomial_eq (E : WeierstrassCurve ℚ) [E.IsElliptic] {M : ℕ} [NeZero M] {F : Newform M 2} (h : IsNewformOf E F) (ℓ : ℕ)
    [Fact ℓ.Prime] :
    ∃ a : ℤ, coeff F ℓ = a ∧ (E.baseChange ℚ_[ℓ]).localPolynomial ℤ_[ℓ] =
      1 - C a * X + (if ℓ ∣ M then 0 else C (ℓ : ℤ) * X ^ 2) := sorry

/-- All coefficients agree: `a_n(F) = a_n(E)` for every `n`, bad primes included. -/
theorem IsNewformOf.coeff_eq (E : WeierstrassCurve ℚ) [E.IsElliptic] {M : ℕ} [NeZero M] {F : Newform M 2} (h : IsNewformOf E F) (n : ℕ) :
    coeff F n = (lCoeff E n : ℂ) := sorry

/-! ## Layer R29.6: modularity and analytic continuation -/

/-- The rational Galois image spans every endomorphism, including for geometric CM.
The action is scalar extension of the supplied integral representation. -/
theorem span_range_rationalTateRep (E : WeierstrassCurve ℚ) [E.IsElliptic]
    (r : ℕ) [Fact r.Prime] :
    Submodule.span ℚ_[r] (Set.range (fun σ : GQ => LinearMap.baseChange ℚ_[r]
      (E.tateModuleGaloisRepresentation (K := AlgebraicClosure ℚ) r σ))) = ⊤ := sorry

/-- Over every number field the native elliptic Dirichlet series is absolutely summable
for `Re s > 3/2`. Hasse's bound gives an ideal-divisor majorant, grouped by ideal norm. -/
theorem LFunction_LSeriesSummable {K : Type*} [Field K] [NumberField K]
    (W : WeierstrassCurve K) [W.IsElliptic] (s : ℂ) (hs : 3 / 2 < s.re) :
    LSeriesSummable (fun n => (W.LFunction n : ℂ)) s := sorry

/-- An attached form supplies an entire completed L-series with its own level M.
It agrees with the literal series for `Re s > 3/2` using elliptic summability
and holomorphic extension of the Mellin comparison. The README identifies M
with the conductor. -/
theorem IsNewformOf.exists_entire_completed_LSeries
    (E : WeierstrassCurve ℚ) [E.IsElliptic]
    {M : ℕ} [NeZero M] {F : Newform M 2} (h : IsNewformOf E F) :
    ∃ Λ : ℂ → ℂ, Differentiable ℂ Λ ∧
      (∀ s : ℂ, 3 / 2 < s.re →
        Λ s = (M : ℂ) ^ (s / 2) * (2 * Real.pi : ℂ) ^ (-s) * Complex.Gamma s * E.LSeries s) ∧
      ∃ w : ℤ, (w = 1 ∨ w = -1) ∧ ∀ s : ℂ, Λ s = w * Λ (2 - s) := sorry

/-- Every elliptic curve over ℚ has an attached weight-two newform of trivial character
at a positive level, with every Fourier coefficient equal to the corresponding `a_n(E)`.
The exact-conductor comparison identifies its level with the conductor. -/
theorem modularity (E : WeierstrassCurve ℚ) [E.IsElliptic] :
    ∃ (N : ℕ) (_ : NeZero N) (F : Newform N 2),
      IsNewformOf E F ∧ ∀ n : ℕ, coeff F n = (lCoeff E n : ℂ) := sorry

/-- Every elliptic curve over ℚ has an entire completed L-series with sign ±1.
The positive level is shared with its attached form and equals the conductor through
R29.4's conductor comparison. Agreement uses the literal series only for Re s > 3/2. -/
theorem exists_entire_completed_LSeries (E : WeierstrassCurve ℚ) [E.IsElliptic] :
    ∃ (N : ℕ) (_ : NeZero N) (F : Newform N 2), IsNewformOf E F ∧
      ∃ Λ : ℂ → ℂ, Differentiable ℂ Λ ∧
        (∀ s : ℂ, 3 / 2 < s.re →
          Λ s = (N : ℂ) ^ (s / 2) * (2 * Real.pi : ℂ) ^ (-s) * Complex.Gamma s * E.LSeries s) ∧
        ∃ w : ℤ, (w = 1 ∨ w = -1) ∧ ∀ s : ℂ, Λ s = w * Λ (2 - s) := sorry

end TauCetiRoadmap.EllipticCurveModularity

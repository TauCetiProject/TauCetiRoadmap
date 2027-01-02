module

public import Mathlib
public import TauCeti.RingTheory.FormalGroup.LazardRing.Hurewicz
public import TauCeti.RingTheory.FormalGroup.LazardRing.HeightIdeal
public import TauCeti.RingTheory.FormalGroup.LazardRing.Polynomial

/-!
# Algebraic cobordism and degree formulas: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib and
Tau Ceti, the targets of the roadmap that are statements about the Lazard ring alone, each with
`sorry`, together with the three definitions those statements need: the characteristic number
`s_d` as a homomorphism on the Lazard ring (README 3.2), the homomorphisms of height `n` from the
Lazard ring to `𝔽_ℓ[v]` (README 3.3), and the numbers `t_{d,r}` (README 3.3). These three have
real bodies. The facts of README 3.2 and 3.3 that the pinned Tau Ceti gives in a few lines (`ℓ`
divides `s_d` and `s_d / ℓ` is onto `ℤ` when `d + 1 = ℓ ^ ν`, `s_d` vanishes on products of
elements of positive degree, and a homomorphism of height `n` kills `I_n`) are cited there with the
library declarations and are not restated here.

The other headline statements of the roadmap are not statable at the pins:

- the fundamental theorems of algebraic cobordism `Ω_*` (README Layers 0 to 2), the general and
  the higher degree formulas (README 3.1 and 3.3) and the realization isomorphism (README 4.1):
  neither library has an oriented cohomology theory, an oriented Borel–Moore functor or `Ω_*`;
- Rost's degree formula and the divisibility of `s_d(X)` (README 3.2), which are statements about
  smooth projective varieties: the pinned Chow groups have proper push-forward, flat pull-back and
  the degree of zero-cycles, but no Chern classes of vector bundles, so `s_d(T_X)` cannot be formed;
- the statements about manifolds of README 4.1 to 4.3 (Chern numbers of stably complex manifolds,
  fixed-point-free actions of `(ℤ/ℓ)^n`, fixed point equivalence): neither library has the complex
  bordism ring of closed stably complex manifolds.

Under the isomorphism `𝕃 ≅ Ω_*(k)` of README 2.4 the declarations below are the algebraic halves of
README 3.2 and 3.3.

The Lazard ring `TauCeti.LazardRing` is graded topologically: `𝕃_m` of the README is
`TauCeti.LazardRing.grading (2 * m)`.
-/

@[expose] public section

namespace TauCetiRoadmap.AlgebraicCobordismAndDegreeFormulas

open TauCeti Polynomial

/-! ## Layer 3: the characteristic number `s_d` -/

/-- The characteristic number `s_d` as a homomorphism on the Lazard ring (README 3.2): minus the
coefficient of `b_d` under the Hurewicz homomorphism `𝕃 → ℤ[b₁, b₂, …]`. The sign makes
`s_d [X] = deg s_d(T_X)` for a smooth projective variety `X` of dimension `d`. -/
noncomputable def sNumber (d : ℕ+) : LazardRing →+ ℤ :=
  -((MvPolynomial.lcoeff ℤ (Finsupp.single d 1)).toAddMonoidHom.comp
    (LazardRing.hurewicz : LazardRing →+* MvPolynomial ℕ+ ℤ).toAddMonoidHom)

/-! ## Layer 3: homomorphisms of height `n` and the numbers `t_{d,r}` -/

/-- A homomorphism of height `n` (README 3.3): a ring homomorphism `ψ : 𝕃 → 𝔽_ℓ[v]` that is
graded for `v` in degree `ℓ ^ n - 1`, and such that the `ℓ`-series of the image of the universal
formal group law has lowest term in degree `ℓ ^ n`. -/
structure HeightHom (ℓ n : ℕ) where
  /-- The underlying ring homomorphism. -/
  toRingHom : LazardRing →+* (ZMod ℓ)[X]
  /-- `ψ` carries `𝕃_m` into the multiples of `v ^ r` with `m = r (ℓ ^ n - 1)`. -/
  map_grading : ∀ (m : ℕ) (x : LazardRing), x ∈ LazardRing.grading (2 * m) →
    ∀ r : ℕ, (toRingHom x).coeff r ≠ 0 → m = r * (ℓ ^ n - 1)
  /-- The `ℓ`-series of the image of the universal law has order `ℓ ^ n`. -/
  order_nsmulSeries :
    ((LazardRing.formalGroup.map toRingHom).nsmulSeries ℓ).order = ((ℓ ^ n : ℕ) : ℕ∞)

/-- The number `t_{d,r}` of a homomorphism of height `n`, with `d = ℓ ^ n - 1` (README 3.3): the
coefficient of `v ^ r` in `ψ x`. -/
noncomputable def HeightHom.tNumber {ℓ n : ℕ} (ψ : HeightHom ℓ n) (r : ℕ) :
    LazardRing →+ ZMod ℓ :=
  (Polynomial.lcoeff (ZMod ℓ) r).toAddMonoidHom.comp ψ.toRingHom.toAddMonoidHom

/-- Homomorphisms of height `n` exist for every prime `ℓ` and every `n ≥ 1` (README 3.3). -/
theorem nonempty_heightHom {ℓ : ℕ} (hℓ : ℓ.Prime) {n : ℕ} (hn : 1 ≤ n) :
    Nonempty (HeightHom ℓ n) := sorry

/-- `t_{d,1}` is nonzero on `𝕃_d` (README 3.3, property 1). -/
theorem HeightHom.exists_tNumber_one_ne_zero {ℓ n : ℕ} (hℓ : ℓ.Prime) (hn : 1 ≤ n)
    (ψ : HeightHom ℓ n) : ∃ x ∈ LazardRing.grading (2 * (ℓ ^ n - 1)), ψ.tNumber 1 x ≠ 0 := sorry

/-- The numbers `t_{d,r}` are multiplicative on homogeneous elements (README 3.3). -/
theorem HeightHom.tNumber_mul {ℓ n : ℕ} (hℓ : ℓ.Prime) (hn : 1 ≤ n) (ψ : HeightHom ℓ n)
    {i j : ℕ} {x y : LazardRing} (hx : x ∈ LazardRing.grading (2 * (i * (ℓ ^ n - 1))))
    (hy : y ∈ LazardRing.grading (2 * (j * (ℓ ^ n - 1)))) :
    ψ.tNumber (i + j) (x * y) = ψ.tNumber i x * ψ.tNumber j y := sorry

/-- `t_{d,1}` is a unit multiple of `s_d / ℓ` modulo `ℓ` on `𝕃_d` (README 3.3, property 3). -/
theorem HeightHom.exists_unit_tNumber_one_eq {ℓ n : ℕ} (hℓ : ℓ.Prime) (hn : 1 ≤ n)
    (ψ : HeightHom ℓ n) (d : ℕ+) (hd : (d : ℕ) + 1 = ℓ ^ n) :
    ∃ u : (ZMod ℓ)ˣ, ∀ x ∈ LazardRing.grading (2 * d),
      ψ.tNumber 1 x = u * ((sNumber d x / (ℓ : ℤ) : ℤ) : ZMod ℓ) := sorry

/-- Two homomorphisms of height `n` have proportional `t_{d,1}` (README 3.3, property 4). -/
theorem HeightHom.exists_unit_tNumber_one_eq_tNumber_one {ℓ n : ℕ} (hℓ : ℓ.Prime) (hn : 1 ≤ n)
    (ψ ψ' : HeightHom ℓ n) :
    ∃ u : (ZMod ℓ)ˣ, ∀ x ∈ LazardRing.grading (2 * (ℓ ^ n - 1)),
      ψ'.tNumber 1 x = u * ψ.tNumber 1 x := sorry

end TauCetiRoadmap.AlgebraicCobordismAndDegreeFormulas
